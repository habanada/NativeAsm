from __future__ import annotations

import argparse
import json
import re
import tempfile
from pathlib import Path

from encoding_reference import assemble, pascal_operand, require, statement

ROOT = Path(__file__).resolve().parents[1]
FIRST_GOLDEN = 27006
WIDTHS = (128, 256, 512)
SPECS = (
    ('vcmpps', 150, 1260, True, 32, True), ('vcmppd', 151, 1269, True, 64, True),
    ('vpcmpd', 152, 1278, True, 32, False), ('vpcmpq', 153, 1287, True, 64, False),
    ('vpcmpud', 154, 1296, True, 32, False), ('vpcmpuq', 155, 1305, True, 64, False),
    ('vpcmpeqd', 156, 1314, False, 32, False), ('vpcmpeqq', 157, 1323, False, 64, False),
    ('vpcmpgtd', 158, 1332, False, 32, False), ('vpcmpgtq', 159, 1341, False, 64, False),
    ('vptestmd', 160, 1350, False, 32, False), ('vptestmq', 161, 1359, False, 64, False),
    ('vptestnmd', 162, 1368, False, 32, False), ('vptestnmq', 163, 1377, False, 64, False))
GROUPS = ('CompareAllForms', 'CompareRegisterBanks', 'CompareMasks', 'CompareTupleBoundaries', 'CompareAddresses', 'CompareImmediateValues', 'CompareAliases', 'CompareSae')


def form_index(n: int, width_index: int, kind: int) -> int:
    return SPECS[n][2] + width_index * 3 + kind


def reg(bits: int, index: int) -> str:
    return {128:'xmm',256:'ymm',512:'zmm'}[bits] + str(index)


def ptr(bits: int) -> str:
    return {128:'xmmword',256:'ymmword',512:'zmmword'}[bits]


def decorate(dest: int, mask: int) -> str:
    return f'k{dest}' + (f'{{k{mask}}}' if mask else '')


def asm(n: int, width_index: int, kind: int, imm: int = 5, dest: int = 5, src1: int = 17, rm: int = 31, mask: int = 1, address: str = 'r13+r12*4+64', sae: bool = False) -> str:
    name, _, _, has_imm, element, supports_sae = SPECS[n]
    bits = WIDTHS[width_index]
    d = decorate(dest, mask)
    left = reg(bits, src1)
    if kind == 0:
        right = reg(bits, rm)
    elif kind == 1:
        right = f'{ptr(bits)} ptr [{address}]'
    else:
        right = f'{"dword" if element == 32 else "qword"} ptr [{address}]{{1to{bits//element}}}'
    ops = [d, left, right]
    if sae:
        require(supports_sae and width_index == 2 and kind == 0, 'Invalid SAE compare reference')
        ops.append('{sae}')
    if has_imm:
        ops.append(str(imm))
    return '{evex} ' + name + ' ' + ', '.join(ops)


def positive_cases() -> dict[str, list[tuple[str,int]]]:
    groups = {name: [] for name in GROUPS}
    for n, spec in enumerate(SPECS):
        for w in range(3):
            for kind in range(3):
                groups['CompareAllForms'].append((asm(n,w,kind), form_index(n,w,kind)))
            for s1,r in ((0,1),(7,15),(16,31),(31,16)):
                groups['CompareRegisterBanks'].append((asm(n,w,0,5,5,s1,r,1), form_index(n,w,0)))
            for dest,mask in ((0,0),(1,0),(7,0),(0,1),(1,2),(7,7)):
                groups['CompareMasks'].append((asm(n,w,0,3,dest,17,31,mask), form_index(n,w,0)))
            groups['CompareAliases'].append((asm(n,w,0,6,5,17,17,1), form_index(n,w,0)))
            for kind in (1,2):
                scale = WIDTHS[w]//8 if kind == 1 else spec[4]//8
                for disp in (127*scale,128*scale,-128*scale,-129*scale):
                    addr = f'r13+{disp}' if disp >= 0 else f'r13-{abs(disp)}'
                    groups['CompareTupleBoundaries'].append((asm(n,w,kind,2,5,17,31,1,addr), form_index(n,w,kind)))
                for address in ('rax','r13+r12*4+64','r12*8+4660','rip+256'):
                    groups['CompareAddresses'].append((asm(n,w,kind,4,5,17,31,1,address), form_index(n,w,kind)))
        if spec[3]:
            for w in range(3):
                for imm in (0,1,7,8,15,31,32,127,128,255):
                    groups['CompareImmediateValues'].append((asm(n,w,0,imm), form_index(n,w,0)))
        if spec[5]:
            for dest,mask in ((0,0),(1,0),(5,1),(7,7)):
                groups['CompareSae'].append((asm(n,2,0,7,dest,17,31,mask,sae=True), form_index(n,2,0)))
    return groups


def negatives() -> dict:
    cases = []
    for n,spec in enumerate(SPECS):
        base = asm(n,0,0,5,1,2,3,2)
        cases.append(dict(name=spec[0]+'_vector_dest', asm=base.replace('k1{k2}', 'xmm1{k2}', 1)))
        cases.append(dict(name=spec[0]+'_wrong_src1_width', asm=base.replace('xmm2', 'ymm2', 1)))
        cases.append(dict(name=spec[0]+'_wrong_rm_width', asm=base.replace('xmm3', 'ymm3', 1)))
        cases.append(dict(name=spec[0]+'_zeroing', asm=base.replace('k1{k2}', 'k1{k2}{z}', 1)))
        wrong_scalar = 'qword' if spec[4] == 32 else 'dword'
        memory = asm(n,0,2,5,1,2,3,2)
        cases.append(dict(name=spec[0]+'_wrong_broadcast_width', asm=memory.replace('dword ptr' if spec[4] == 32 else 'qword ptr', wrong_scalar+' ptr', 1)))
        cases.append(dict(name=spec[0]+'_explicit_k0_mask', asm=base.replace('k1{k2}', 'k1{k0}', 1)))
        if spec[3]:
            cases.append(dict(name=spec[0]+'_imm_256', asm=base.rsplit(',',1)[0]+', 256'))
            cases.append(dict(name=spec[0]+'_imm_neg129', asm=base.rsplit(',',1)[0]+', -129'))
        else:
            cases.append(dict(name=spec[0]+'_extra_imm', asm=base+', 1'))
        if not spec[5]:
            parts = base.rsplit(',',1) if spec[3] else (base,'')
            text = parts[0] + ', {sae}' + (','+parts[1] if spec[3] else '')
            cases.append(dict(name=spec[0]+'_sae', asm=text))
    for n in (0,1):
        base = asm(n,2,1,7,1,2,3,2)
        head, imm = base.rsplit(',', 1)
        cases.append(dict(name=SPECS[n][0]+'_sae_memory', asm=head+', {sae},'+imm))
    return {'version':1,'cases':cases}


def pascal_op(token: str) -> str:
    value = pascal_operand(token)
    value = re.sub(r'TX86Operand.RegOp\(TX86RegisterRef.Vec\((\d+), (xrw\d+)\)\)', r'V(\1, \2)', value)
    value = re.sub(r'TX86Operand.RegOp\(TX86RegisterRef.Mask\((\d+)\)\)', r'K(\1)', value)
    if value.startswith('TX86Operand.MemOp(TX86MemoryOperand.Create('):
        value = 'M(' + value[len('TX86Operand.MemOp(TX86MemoryOperand.Create('):-2] + ')'
    return value


def outputs(folder: Path) -> dict[Path,bytes]:
    groups = positive_cases()
    statements = [text for rows in groups.values() for text,_ in rows]
    codes = iter(assemble(statements, folder, 'compare'))
    metadata = [
        f"  CompareNames: array[0..{len(SPECS)-1}] of string = ({', '.join(repr(s[0]) for s in SPECS)});",
        f"  CompareMnemonicIds: array[0..{len(SPECS)-1}] of Integer = ({', '.join(str(s[1]) for s in SPECS)});",
        f"  CompareFirstForms: array[0..{len(SPECS)-1}] of Integer = ({', '.join(str(s[2]) for s in SPECS)});",
        f"  CompareHasImmediate: array[0..{len(SPECS)-1}] of Boolean = ({', '.join(str(s[3]) for s in SPECS)});",
        f"  CompareElementBits: array[0..{len(SPECS)-1}] of Integer = ({', '.join(str(s[4]) for s in SPECS)});",
        f"  CompareSupportsSae: array[0..{len(SPECS)-1}] of Boolean = ({', '.join(str(s[5]) for s in SPECS)});",
        "  CompareWidths: array[0..2] of TX86RegisterWidth = (xrw128, xrw256, xrw512);",
        "  CompareLengths: array[0..2] of TDbVectorLength = (dbvl128, dbvl256, dbvl512);",
        "  CompareSizes: array[0..2] of TX86MemorySize = (xms128, xms256, xms512);"
    ]
    golden = []
    for group,rows in groups.items():
        golden.append(f'procedure TEvexCompareTests.{group};')
        parts = (len(rows)+127)//128
        for i,(text,index) in enumerate(rows):
            if i%128 == 0: golden += [f'  procedure Part{i//128};','  begin']
            _,name,ops,o = statement(text)
            value = next(codes)
            options = f"O({o['mask']}, False, {o['broadcast']})"
            sae = ', erNone, True' if o['sae'] else ''
            golden.append(f"    CheckBytes([{', '.join(f'${b:02X}' for b in value)}], Encode({index}, '{name}', [{', '.join(pascal_op(op) for op in ops)}], {options}{sae}));")
            if i%128 == 127 or i == len(rows)-1: golden += ['  end;','']
        golden += ['begin',*(f'  Part{i};' for i in range(parts)),'end;','']
    reference = '.intel_syntax noprefix\n.text\n' + ''.join(f'evex_{FIRST_GOLDEN+i}:\n  {s}\n' for i,s in enumerate(statements))
    def pas(lines): return ('\r\n'.join(lines).rstrip('\r\n')+'\r\n').encode()
    return {
        ROOT/'Tests/DUnitX/NativeAsm.Tests.EvexCompare.Data.inc':pas(metadata),
        ROOT/'Tests/DUnitX/NativeAsm.Tests.EvexCompare.Golden.inc':pas(golden),
        ROOT/'Tests/References/evex_compare_reference.s':reference.encode('ascii'),
        ROOT/'Tests/References/evex_compare_invalid.json':(json.dumps(negatives(),indent=2)+'\n').encode()
    }


def main() -> int:
    ap = argparse.ArgumentParser(); ap.add_argument('--check',action='store_true'); args = ap.parse_args()
    with tempfile.TemporaryDirectory(prefix='nativeasm-compare-') as temp:
        result = outputs(Path(temp))
        for path,data in result.items():
            if args.check: require(path.exists() and path.read_bytes()==data,'Stale compare artifact: '+str(path))
            else: path.write_bytes(data)
    print(f'Compare-to-mask tests: {len(SPECS)} encodings, {sum(map(len,positive_cases().values()))} positive references, {len(negatives()["cases"])} external negatives; '+('reproducible' if args.check else 'generated'))
    return 0

if __name__ == '__main__': raise SystemExit(main())
