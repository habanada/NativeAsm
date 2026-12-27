from __future__ import annotations

import argparse
import json
import tempfile
from pathlib import Path

from encoding_reference import assemble, require, statement
from generate_evex_integer_family_tests import pascal_op

ROOT = Path(__file__).resolve().parents[1]
FIRST_GOLDEN = 25866
SPECS = (
    ('vpslld', 140, 1170, 6, 32), ('vpsllq', 141, 1179, 6, 64),
    ('vpsrld', 142, 1188, 2, 32), ('vpsrlq', 143, 1197, 2, 64),
    ('vpsrad', 144, 1206, 4, 32), ('vpsraq', 145, 1215, 4, 64),
    ('vprold', 146, 1224, 1, 32), ('vprolq', 147, 1233, 1, 64),
    ('vprord', 148, 1242, 0, 32), ('vprorq', 149, 1251, 0, 64))
GROUPS = ('FixedImmediateAllForms', 'FixedImmediateRegisterBanks', 'FixedImmediateMasks', 'FixedImmediateTupleBoundaries', 'FixedImmediateAddresses', 'FixedImmediateValues', 'FixedImmediateAliases')
WIDTHS = (128, 256, 512)


def form_index(n: int, width_index: int, kind: int) -> int:
    return SPECS[n][2] + width_index * 3 + kind


def ptr(bits: int) -> str:
    return {128:'xmmword',256:'ymmword',512:'zmmword'}[bits]


def reg(bits: int, index: int) -> str:
    return {128:'xmm',256:'ymm',512:'zmm'}[bits] + str(index)


def decorate(mask: int, zero: bool) -> str:
    return (f'{{k{mask}}}' if mask else '') + ('{z}' if zero else '')


def asm(n: int, width_index: int, kind: int, imm: int = 27, dest: int = 17, rm: int = 31, mask: int = 1, zero: bool = False, address: str = 'r13+r12*4+64') -> str:
    name, _, _, _, element = SPECS[n]
    bits = WIDTHS[width_index]
    d = reg(bits, dest) + decorate(mask, zero)
    if kind == 0:
        r = reg(bits, rm)
    elif kind == 1:
        r = f'{ptr(bits)} ptr [{address}]'
    else:
        r = f'{"dword" if element == 32 else "qword"} ptr [{address}]{{1to{bits//element}}}'
    return '{evex} ' + name + ' ' + ', '.join([d, r, str(imm)])


def positive_cases() -> dict[str, list[tuple[str,int]]]:
    groups = {name: [] for name in GROUPS}
    for n, spec in enumerate(SPECS):
        for w in range(3):
            for kind in range(3):
                groups['FixedImmediateAllForms'].append((asm(n,w,kind,27,17,31,0,False), form_index(n,w,kind)))
            for d,r in ((0,1),(7,15),(16,31),(31,16)):
                groups['FixedImmediateRegisterBanks'].append((asm(n,w,0,0x96,d,r,1,False), form_index(n,w,0)))
            for mask,zero in ((0,False),(1,False),(7,False),(1,True),(7,True)):
                groups['FixedImmediateMasks'].append((asm(n,w,0,0xE4,17,31,mask,zero), form_index(n,w,0)))
            for imm in (0,1,31,32,63,64,127,128,255):
                groups['FixedImmediateValues'].append((asm(n,w,0,imm,17,31,1,False), form_index(n,w,0)))
            groups['FixedImmediateAliases'].append((asm(n,w,0,0x1B,17,17,1,False), form_index(n,w,0)))
            scale = WIDTHS[w]//8
            for kind in (1,2):
                tuple_scale = scale if kind == 1 else spec[4]//8
                for disp in (127*tuple_scale,128*tuple_scale,-128*tuple_scale,-129*tuple_scale):
                    addr = f'r13+{disp}' if disp >= 0 else f'r13-{abs(disp)}'
                    groups['FixedImmediateTupleBoundaries'].append((asm(n,w,kind,0x39,17,31,1,False,addr), form_index(n,w,kind)))
                for address in ('rax','r13+r12*4+64','r12*8+4660','rip+256'):
                    groups['FixedImmediateAddresses'].append((asm(n,w,kind,0x4E,17,31,1,False,address), form_index(n,w,kind)))
    return groups


def negatives() -> dict:
    cases=[]
    for n,spec in enumerate(SPECS):
        base=asm(n,0,0,27,1,3,1,False)
        prefix=base.rsplit(',',1)[0]
        cases.append(dict(name=spec[0]+'_imm_256',asm=prefix+', 256'))
        cases.append(dict(name=spec[0]+'_imm_neg129',asm=prefix+', -129'))
        cases.append(dict(name=spec[0]+'_wrong_rm_width',asm=base.replace('xmm3','ymm3',1)))
        cases.append(dict(name=spec[0]+'_wrong_dest_width',asm=base.replace('xmm1{k1}','ymm1{k1}',1)))
        wrong_scalar='qword' if spec[4] == 32 else 'dword'
        cases.append(dict(name=spec[0]+'_wrong_broadcast_width',asm='{evex} '+spec[0]+' xmm1{k1}, '+wrong_scalar+' ptr [rax]{1to'+str(128//spec[4])+'}, 1'))
    return {'version':1,'cases':cases}


def outputs(folder: Path) -> dict[Path,bytes]:
    groups=positive_cases(); statements=[s for rows in groups.values() for s,_ in rows]; codes=iter(assemble(statements,folder,'fixed_immediate'))
    metadata=[
        f"  FixedImmediateNames: array[0..{len(SPECS)-1}] of string = ({', '.join(repr(s[0]) for s in SPECS)});",
        f"  FixedImmediateMnemonicIds: array[0..{len(SPECS)-1}] of Integer = ({', '.join(str(s[1]) for s in SPECS)});",
        f"  FixedImmediateFirstForms: array[0..{len(SPECS)-1}] of Integer = ({', '.join(str(s[2]) for s in SPECS)});",
        f"  FixedImmediateRegFields: array[0..{len(SPECS)-1}] of Integer = ({', '.join(str(s[3]) for s in SPECS)});",
        f"  FixedImmediateElementBits: array[0..{len(SPECS)-1}] of Integer = ({', '.join(str(s[4]) for s in SPECS)});",
        "  FixedImmediateWidths: array[0..2] of TX86RegisterWidth = (xrw128, xrw256, xrw512);",
        "  FixedImmediateLengths: array[0..2] of TDbVectorLength = (dbvl128, dbvl256, dbvl512);",
        "  FixedImmediateSizes: array[0..2] of TX86MemorySize = (xms128, xms256, xms512);"
    ]
    golden=[]
    for group,rows in groups.items():
        golden.append(f'procedure TEvexFixedImmediateTests.{group};')
        parts=(len(rows)+127)//128
        for i,(text,index) in enumerate(rows):
            if i%128==0: golden += [f'  procedure Part{i//128};','  begin']
            _,name,ops,o=statement(text)
            value=next(codes)
            golden.append(f"    CheckBytes([{', '.join(f'${b:02X}' for b in value)}], Encode({index}, '{name}', [{', '.join(pascal_op(op) for op in ops)}], O({o['mask']}, {o['zero']}, {o['broadcast']})));" )
            if i%128==127 or i==len(rows)-1: golden += ['  end;','']
        golden += ['begin',*(f'  Part{i};' for i in range(parts)),'end;','']
    reference='.intel_syntax noprefix\n.text\n'+''.join(f'evex_{FIRST_GOLDEN+i}:\n  {s}\n' for i,s in enumerate(statements))
    def pas(lines): return ('\r\n'.join(lines).rstrip('\r\n')+'\r\n').encode()
    return {
      ROOT/'Tests/DUnitX/NativeAsm.Tests.EvexFixedImmediate.Data.inc':pas(metadata),
      ROOT/'Tests/DUnitX/NativeAsm.Tests.EvexFixedImmediate.Golden.inc':pas(golden),
      ROOT/'Tests/References/evex_fixed_immediate_reference.s':reference.encode('ascii'),
      ROOT/'Tests/References/evex_fixed_immediate_invalid.json':(json.dumps(negatives(),indent=2)+'\n').encode()
    }


def main() -> int:
    ap=argparse.ArgumentParser(); ap.add_argument('--check',action='store_true'); args=ap.parse_args()
    with tempfile.TemporaryDirectory(prefix='nativeasm-fixed-immediate-') as temp:
        result=outputs(Path(temp))
        for path,data in result.items():
            if args.check: require(path.exists() and path.read_bytes()==data,'Stale fixed immediate artifact: '+str(path))
            else: path.write_bytes(data)
    print(f'Fixed immediate tests: {len(SPECS)} encodings, {sum(map(len,positive_cases().values()))} positive references, {len(negatives()["cases"])} external negatives; '+('reproducible' if args.check else 'generated'))
    return 0

if __name__=='__main__': raise SystemExit(main())
