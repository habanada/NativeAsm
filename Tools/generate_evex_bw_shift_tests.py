from __future__ import annotations

import argparse
import json
import subprocess
import tempfile
from pathlib import Path
from encoding_reference import assemble, pascal_operand, require, statement, tool

ROOT = Path(__file__).resolve().parents[1]
SPECS = (('vpsllw', 6), ('vpsrlw', 2), ('vpsraw', 4), ('vpsllvw', None), ('vpsrlvw', None), ('vpsravw', None))
GROUPS = ('BwShiftAllForms', 'BwShiftRegisterBanks', 'BwShiftMasks', 'BwShiftTupleBoundaries', 'BwShiftAddresses', 'BwShiftImmediateValues', 'BwShiftAliases')
FIRST = 1893


def specs():
    items = json.loads((ROOT/'Tools/evex_db.json').read_bytes())['instructions']
    require(tuple(item['mnemonic'] for item in items[246:252]) == tuple(name for name,_ in SPECS), 'BW shift mnemonic IDs changed')
    return [(name, 246+n, FIRST+6*n, fixed) for n,(name,fixed) in enumerate(SPECS)]


def asm(name, bits, kind, *, imm=17, dest=17, left=18, right=31, mask=1, zero=False, address='r13+r12*4+64'):
    v={128:'xmm',256:'ymm',512:'zmm'}[bits]
    m={128:'xmmword',256:'ymmword',512:'zmmword'}[bits]
    dst=f'{v}{dest}'+(f'{{k{mask}}}' if mask else '')+('{z}' if zero else '')
    rm=f'{v}{right}' if kind==0 else f'{m} ptr [{address}]'
    rest=f'{rm}, {imm}' if name in ('vpsllw','vpsrlw','vpsraw') else f'{v}{left}, {rm}'
    return f'{{evex}} {name} {dst}, {rest}'


def positives():
    groups={name:[] for name in GROUPS}
    for name,_,first,fixed in specs():
        for wi,bits in enumerate((128,256,512)):
            for kind in (0,1):
                form=first+wi*2+kind
                groups['BwShiftAllForms'].extend((asm(name,bits,kind,mask=m),form) for m in (0,1,7))
                if kind==1:
                    scale=bits//8
                    for disp in (-129*scale,-128*scale,127*scale,128*scale,scale+1,-scale-1):
                        address='r13'+(f'+{disp}' if disp>=0 else str(disp))
                        groups['BwShiftTupleBoundaries'].append((asm(name,bits,1,address=address),form))
                    for address in ('rax','rip+64','r12*8+508','r13+r12*4+252'):
                        groups['BwShiftAddresses'].append((asm(name,bits,1,address=address),form))
            for dst,rm in ((0,1),(7,15),(16,31),(31,16),(17,17)):
                groups['BwShiftRegisterBanks'].append((asm(name,bits,0,dest=dst,right=rm),first+wi*2))
            for mask,zero in ((0,False),(1,False),(7,False),(1,True),(7,True)):
                groups['BwShiftMasks'].append((asm(name,bits,0,mask=mask,zero=zero),first+wi*2))
            for dest,left,right in ((0,0,0),(17,17,17),(31,31,31)):
                groups['BwShiftAliases'].append((asm(name,bits,0,dest=dest,left=left,right=right),first+wi*2))
            if fixed is not None:
                groups['BwShiftImmediateValues'].extend((asm(name,bits,0,imm=v),first+wi*2) for v in (0,1,15,16,31,32,63,127,128,255))
    return groups


def negatives():
    cases=[]
    for name,_,_,fixed in specs():
        if fixed is not None:
            wrong=[('bad_imm_high',f'{{evex}} {name} zmm1{{k2}}, zmm3, 256'),('bad_imm_low',f'{{evex}} {name} zmm1{{k2}}, zmm3, -129'),('missing_imm',f'{{evex}} {name} zmm1{{k2}}, zmm3'),('gpr',f'{{evex}} {name} zmm1{{k2}}, rax, 7'),('broadcast',f'{{evex}} {name} zmm1{{k2}}, word ptr [rax]{{1to32}}, 7'),('sae',f'{{evex}} {name} zmm1{{k2}}, zmm3, {{sae}}, 7'),('er',f'{{evex}} {name} zmm1{{k2}}, zmm3, {{rn-sae}}, 7'),('wrong_rm',f'{{evex}} {name} zmm1{{k2}}, ymm3, 7'),('wrong_mem',f'{{evex}} {name} zmm1{{k2}}, xmmword ptr [rax], 7')]
        else:
            wrong=[('gpr',f'{{evex}} {name} zmm1{{k2}}, zmm3, rax'),('missing_source',f'{{evex}} {name} zmm1{{k2}}, zmm3'),('broadcast',f'{{evex}} {name} zmm1{{k2}}, zmm3, word ptr [rax]{{1to32}}'),('sae',f'{{evex}} {name} zmm1{{k2}}, zmm3, zmm4, {{sae}}'),('er',f'{{evex}} {name} zmm1{{k2}}, zmm3, zmm4, {{rn-sae}}'),('wrong_left',f'{{evex}} {name} zmm1{{k2}}, ymm3, zmm4'),('wrong_right',f'{{evex}} {name} zmm1{{k2}}, zmm3, ymm4'),('wrong_mem',f'{{evex}} {name} zmm1{{k2}}, zmm3, xmmword ptr [rax]'),('imm_instead',f'{{evex}} {name} zmm1{{k2}}, zmm3, 7')]
        cases.extend({'name':name+'_'+label,'asm':text} for label,text in wrong)
    return cases


def check_negatives(cases,folder):
    for assembler in ('as','clang'):
        for case in cases:
            path=folder/'invalid.s';path.write_text('.intel_syntax noprefix\n.text\n'+case['asm']+'\n')
            cmd=[tool('as'),'--64','--fatal-warnings',str(path),'-o',str(folder/'invalid.o')] if assembler=='as' else [tool('clang'),'-c','-x','assembler',str(path),'-o',str(folder/'invalid.o')]
            result=subprocess.run(cmd,capture_output=True,text=True)
            require(result.returncode!=0,f'{assembler} accepted invalid {case["name"]}: {case["asm"]}')


def outputs(folder):
    groups=positives();rows=[item for group in groups.values() for item in group]
    codes=iter(assemble([name for name,_ in rows],folder,'evex_bw_shift'))
    meta=[f"  BwShiftNames: array[0..5] of string = ({', '.join(repr(name) for name,_,_,_ in specs())});",f"  BwShiftIds: array[0..5] of Integer = ({', '.join(str(i) for _,i,_,_ in specs())});",f"  BwShiftFirst: array[0..5] of Integer = ({', '.join(str(i) for _,_,i,_ in specs())});",f"  BwShiftFixed: array[0..5] of Integer = ({', '.join(str(-1 if v is None else v) for _,_,_,v in specs())});"]
    golden=[]
    for group,items in groups.items():
        golden.append(f'procedure TEvexBwShiftTests.{group};')
        for index,(src,form) in enumerate(items):
            if index%128==0: golden.extend((f'  procedure Part{index//128};','  begin'))
            _,name,operands,opts=statement(src);code=next(codes)
            golden.append(f"    CheckBytes([{', '.join(f'${b:02X}' for b in code)}], Encode({form}, '{name}', [{', '.join(pascal_operand(op) for op in operands)}], O({opts['mask']}, {'True' if opts['zero'] else 'False'})));" )
            if index%128==127 or index==len(items)-1: golden.extend(('  end;',''))
        golden.extend(('begin',*(f'  Part{i};' for i in range((len(items)+127)//128)),'end;',''))
    invalid={'version':1,'cases':negatives()};check_negatives(invalid['cases'],folder)
    def crlf(lines):return ('\r\n'.join(lines).rstrip('\r\n')+'\r\n').encode()
    reference=('.intel_syntax noprefix\n.text\n'+''.join(f'bws_{i:05d}:\n  {name}\n' for i,(name,_) in enumerate(rows))).encode('ascii')
    return {ROOT/'Tests/DUnitX/NativeAsm.Tests.EvexBwShift.Data.inc':crlf(meta),ROOT/'Tests/DUnitX/NativeAsm.Tests.EvexBwShift.Golden.inc':crlf(golden),ROOT/'Tests/References/evex_bw_shift_reference.s':reference,ROOT/'Tests/References/evex_bw_shift_invalid.json':(json.dumps(invalid,indent=2)+'\n').encode('ascii')}


def main():
    p=argparse.ArgumentParser();p.add_argument('--check',action='store_true');args=p.parse_args()
    with tempfile.TemporaryDirectory(prefix='nativeasm-bwshift-') as tmp:
        for path,data in outputs(Path(tmp)).items():
            if args.check:require(path.exists() and path.read_bytes()==data,'Stale BW shift artifact: '+str(path))
            else:path.write_bytes(data)
    print(f'BW shifts: {len(SPECS)} mnemonics / {len(SPECS)*6} forms / {sum(map(len,positives().values()))} positive / {len(negatives())} negative; '+('reproducible' if args.check else 'generated'))

if __name__=='__main__':main()
