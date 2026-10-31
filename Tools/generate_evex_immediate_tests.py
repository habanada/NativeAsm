from __future__ import annotations

import argparse
import json
import tempfile
from pathlib import Path

from encoding_reference import assemble, require, statement
from generate_evex_integer_family_tests import pascal_op

ROOT = Path(__file__).resolve().parents[1]
FIRST_GOLDEN = 24540
SPECS = (
    ('valignd', 'rvmi', 129, 1053, 0, 32), ('valignq', 'rvmi', 130, 1062, 0, 64),
    ('vpshufd', 'rmi', 131, 1071, 0, 32), ('vpternlogd', 'rvmi', 132, 1080, 0, 32), ('vpternlogq', 'rvmi', 133, 1089, 0, 64),
    ('vshuff32x4', 'rvmi', 134, 1098, 1, 32), ('vshuff64x2', 'rvmi', 135, 1104, 1, 64),
    ('vshufi32x4', 'rvmi', 136, 1110, 1, 32), ('vshufi64x2', 'rvmi', 137, 1116, 1, 64),
    ('vshufps', 'rvmi', 138, 1122, 0, 32), ('vshufpd', 'rvmi', 139, 1131, 0, 64),
    ('vpermq', 'rmi', 116, 1140, 1, 64), ('vpermpd', 'rmi', 118, 1146, 1, 64),
    ('vpermilps', 'rmi', 119, 1152, 0, 32), ('vpermilpd', 'rmi', 120, 1161, 0, 64))
GROUPS = ('ImmediateAllForms', 'ImmediateRegisterBanks', 'ImmediateMasks', 'ImmediateTupleBoundaries', 'ImmediateAddresses', 'ImmediateValues', 'ImmediateAliases')
WIDTHS = (128, 256, 512)


def form_index(n: int, width_index: int, kind: int) -> int:
    return SPECS[n][3] + (width_index - SPECS[n][4]) * 3 + kind


def ptr(bits: int) -> str:
    return {128:'xmmword',256:'ymmword',512:'zmmword'}[bits]


def reg(bits: int, index: int) -> str:
    return {128:'xmm',256:'ymm',512:'zmm'}[bits] + str(index)


def decorate(mask: int, zero: bool) -> str:
    return (f'{{k{mask}}}' if mask else '') + ('{z}' if zero else '')


def asm(n: int, width_index: int, kind: int, imm: int = 27, dest: int = 17, src: int = 18, rm: int = 31, mask: int = 1, zero: bool = False, address: str = 'r13+r12*4+64') -> str:
    name, layout, _, _, _, element = SPECS[n]
    bits = WIDTHS[width_index]
    d = reg(bits, dest) + decorate(mask, zero)
    if kind == 0:
        r = reg(bits, rm)
    elif kind == 1:
        r = f'{ptr(bits)} ptr [{address}]'
    else:
        r = f'{"dword" if element == 32 else "qword"} ptr [{address}]{{1to{bits//element}}}'
    operands = [d]
    if layout == 'rvmi': operands.append(reg(bits, src))
    operands += [r, str(imm)]
    return '{evex} ' + name + ' ' + ', '.join(operands)


def positive_cases() -> dict[str, list[tuple[str,int]]]:
    groups = {name: [] for name in GROUPS}
    for n, spec in enumerate(SPECS):
        for w in range(spec[4], 3):
            for kind in range(3):
                groups['ImmediateAllForms'].append((asm(n,w,kind,27,17,18,31,0,False), form_index(n,w,kind)))
            for d,s,r in ((0,1,2),(7,8,15),(16,17,31),(31,30,16)):
                groups['ImmediateRegisterBanks'].append((asm(n,w,0,0x96,d,s,r,1,False), form_index(n,w,0)))
            for mask,zero in ((0,False),(1,False),(7,False),(1,True),(7,True)):
                groups['ImmediateMasks'].append((asm(n,w,0,0xE4,17,18,31,mask,zero), form_index(n,w,0)))
            for imm in (0,1,127,128,255):
                groups['ImmediateValues'].append((asm(n,w,0,imm,17,18,31,1,False), form_index(n,w,0)))
            groups['ImmediateAliases'].append((asm(n,w,0,0x1B,17,17,17,1,False), form_index(n,w,0)))
            scale = WIDTHS[w]//8
            for kind in (1,2):
                tuple_scale = scale if kind == 1 else spec[5]//8
                for disp in (127*tuple_scale,128*tuple_scale,-128*tuple_scale,-129*tuple_scale):
                    addr = f'r13+{disp}' if disp >= 0 else f'r13-{abs(disp)}'
                    groups['ImmediateTupleBoundaries'].append((asm(n,w,kind,0x39,17,18,31,1,False,addr), form_index(n,w,kind)))
                for address in ('rax','r13+r12*4+64','r12*8+4660','rip+256'):
                    groups['ImmediateAddresses'].append((asm(n,w,kind,0x4E,17,18,31,1,False,address), form_index(n,w,kind)))
    return groups


def negatives() -> dict:
    cases=[]
    for n,spec in enumerate(SPECS):
        w=spec[4]
        base=asm(n,w,0,27,1,2,3,1,False)
        prefix=base.rsplit(',',1)[0]
        cases.append(dict(name=spec[0]+'_imm_256',asm=prefix+', 256'))
        cases.append(dict(name=spec[0]+'_imm_neg129',asm=prefix+', -129'))
        bits=WIDTHS[w]
        wrong=WIDTHS[(w+1)%3]
        if wrong != bits:
            text=base.replace(reg(bits,3),reg(wrong,3),1)
            cases.append(dict(name=spec[0]+'_wrong_rm_width',asm=text))
        if w==1:
            operands=asm(n,0,0,27,1,2,3,1,False)
            cases.append(dict(name=spec[0]+'_no_xmm',asm=operands))
    return {'version':1,'cases':cases}


def outputs(folder: Path) -> dict[Path,bytes]:
    groups=positive_cases(); statements=[s for rows in groups.values() for s,_ in rows]; codes=iter(assemble(statements,folder,'immediate'))
    metadata=[
        f"  ImmediateNames: array[0..{len(SPECS)-1}] of string = ({', '.join(repr(s[0]) for s in SPECS)});",
        f"  ImmediateLayouts: array[0..{len(SPECS)-1}] of TEvexOperandLayout = ({', '.join('eolRvmi' if s[1]=='rvmi' else 'eolRmi' for s in SPECS)});",
        f"  ImmediateMnemonicIds: array[0..{len(SPECS)-1}] of Integer = ({', '.join(str(s[2]) for s in SPECS)});",
        f"  ImmediateFirstForms: array[0..{len(SPECS)-1}] of Integer = ({', '.join(str(s[3]) for s in SPECS)});",
        f"  ImmediateMinWidths: array[0..{len(SPECS)-1}] of Integer = ({', '.join(str(s[4]) for s in SPECS)});",
        f"  ImmediateFormOffsets: array[0..{len(SPECS)-1}] of Integer = ({', '.join(str(6 if s[0] in ('vpermq','vpermpd') else 9 if s[0] in ('vpermilps','vpermilpd') else 0) for s in SPECS)});",
        f"  ImmediateElementBits: array[0..{len(SPECS)-1}] of Integer = ({', '.join(str(s[5]) for s in SPECS)});",
        "  ImmediateWidths: array[0..2] of TX86RegisterWidth = (xrw128, xrw256, xrw512);",
        "  ImmediateLengths: array[0..2] of TDbVectorLength = (dbvl128, dbvl256, dbvl512);",
        "  ImmediateSizes: array[0..2] of TX86MemorySize = (xms128, xms256, xms512);"
    ]
    golden=[]
    for group,rows in groups.items():
        golden.append(f'procedure TEvexImmediateTests.{group};')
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
      ROOT/'Tests/DUnitX/NativeAsm.Tests.EvexImmediate.Data.inc':pas(metadata),
      ROOT/'Tests/DUnitX/NativeAsm.Tests.EvexImmediate.Golden.inc':pas(golden),
      ROOT/'Tests/References/evex_immediate_reference.s':reference.encode('ascii'),
      ROOT/'Tests/References/evex_immediate_invalid.json':(json.dumps(negatives(),indent=2)+'\n').encode()
    }


def main() -> int:
    ap=argparse.ArgumentParser(); ap.add_argument('--check',action='store_true'); args=ap.parse_args()
    with tempfile.TemporaryDirectory(prefix='nativeasm-immediate-') as temp:
        result=outputs(Path(temp))
        for path,data in result.items():
            if args.check: require(path.exists() and path.read_bytes()==data,'Stale immediate artifact: '+str(path))
            else: path.write_bytes(data)
    print(f'Immediate family tests: {len(SPECS)} encodings, {sum(map(len,positive_cases().values()))} positive references, {len(negatives()["cases"])} external negatives; '+('reproducible' if args.check else 'generated'))
    return 0

if __name__=='__main__': raise SystemExit(main())
