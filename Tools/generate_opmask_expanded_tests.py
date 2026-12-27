from __future__ import annotations

import argparse
import json
import subprocess
import tempfile
from pathlib import Path
from encoding_reference import assemble, pascal_operand, require, statement, tool
import generate_opmask_db as db

ROOT = Path(__file__).resolve().parents[1]
OUTPUT = ROOT / 'Tests/References/opmask_expanded_reference.json'
INCLUDE = ROOT / 'Tests/DUnitX/NativeAsm.Tests.Opmask.Expanded.Golden.inc'
FIRST = 13


def cases():
    result=[]
    forms=db.parse_source(db.SOURCE.read_bytes())
    for fid, f in enumerate(forms[FIRST:59],FIRST):
        name=f['mnemonic']; ops=f['operands']; values=[]
        if len(ops)==3:
            values=[f'{name} k{a}, k{b}, k{c}' for a,b,c in ((0,1,2),(7,7,7),(1,2,3),(6,5,4),(0,7,1),(7,0,6),(3,3,5),(5,1,5),(2,6,7),(4,4,4),(1,7,0),(0,0,0))]
        elif ops==['k','k']:
            values=[f'{name} k{a}, k{b}' for a,b in ((0,0),(1,7),(7,1),(2,6),(7,7),(0,3),(5,5),(6,0),(4,2),(3,4),(6,6),(2,2))]
        elif any(o.startswith('m') for o in ops):
            bits=int(next(o[1:] for o in ops if o.startswith('m')))
            size={8:'byte',16:'word',32:'dword',64:'qword'}[bits]
            for address in ('rax','r13+64','r12+r11*2+127','r8-128','rip+32','rsp+16','r9+r14*4+252','r12*8+508','rbp+0','r13-129','r13+r14*8-4096'):
                operand=f'{size} ptr [{address}]';args=['k7' if o=='k' else operand for o in ops];values.append(f"{name} {', '.join(args)}")
        else:
            gp=next(o for o in ops if o.startswith('r'))
            regs=['eax','ecx','edx','esp','r8d','r12d','r15d'] if gp=='r32' else ['rax','rcx','rsp','r8','r12','r15','rdi']
            for index,r in enumerate(regs):
                args=[f'k{(index+1)%8}' if o=='k' else r for o in ops];values.append(f"{name} {', '.join(args)}")
        result.extend((fid,item) for item in values)
    return result


def as_bytes(items):
    with tempfile.TemporaryDirectory(prefix='nativeasm-mask-expanded-') as folder:
        return assemble([asm for _,asm in items],Path(folder))


def outputs(items, values):
    rows=[dict(form=f,asm=asm,hex=b.hex()) for (f,asm),b in zip(items,values)]
    doc=json.dumps(dict(version=1,cases=rows),indent=2)+'\n'
    lines=[]
    for c in rows:
        _,name,ops,_=statement(c['asm'])
        seq=', '.join('$'+f'{b:02X}' for b in bytes.fromhex(c['hex']))
        lines.append(f"  Check({c['form']}, '{name}', [{', '.join(pascal_operand(op) for op in ops)}], [{seq}]);")
    return doc.encode(), ('\r\n'.join(lines)+'\r\n').encode(), rows


def check_negative():
    invalid=['kaddb k1,k2','kaddd k1,k2,k3,k4','kandq k1,k2,qword ptr [rax]', 'knotb k1,dword ptr [rax]', 'ktestw k1, word ptr [rax]',
             'kmovb k1,word ptr [rax]', 'kmovd k1,word ptr [rax]', 'kmovq k1,dword ptr [rax]', 'kmovq r8d,k1', 'kmovd rax,k1',
             'kmovb k1,rax', 'kmovq byte ptr [rax],k1', 'kunpckwd k1,k2,rax', 'kunpckdq k1,k2,word ptr [rax]', 'kaddq k1,k2,xmm0']
    with tempfile.TemporaryDirectory(prefix='nativeasm-mask-negative-') as temp:
        folder=Path(temp)
        for bad in invalid:
            src=folder/'invalid.s';src.write_text('.intel_syntax noprefix\n.text\n'+bad+'\n')
            for name in ('as','clang'):
                cmd=[tool('as'),'--64','--fatal-warnings',str(src),'-o',str(folder/'invalid.o')] if name=='as' else [tool('clang'),'-c','-x','assembler',str(src),'-o',str(folder/'invalid.o')]
                run=subprocess.run(cmd,capture_output=True,text=True)
                require(run.returncode!=0 and run.stderr.strip(),f'Unexpected accepted invalid by {name}: {bad}')
    print(f'{len(invalid)} negative Opmask inputs rejected by GNU as and Clang')


def main():
    parser=argparse.ArgumentParser();parser.add_argument('--check',action='store_true');args=parser.parse_args()
    items=cases();values=as_bytes(items);reference,include,rows=outputs(items,values)
    if args.check:
        require(OUTPUT.read_bytes()==reference and INCLUDE.read_bytes()==include,'Opmask expanded references are not reproducible')
    else:
        OUTPUT.write_bytes(reference);INCLUDE.write_bytes(include)
    check_negative()
    print(f'Opmask expanded: {len(rows)} cases, {sum(len(b) for b in values)} bytes, {len(set(f for f,_ in items))} new forms')

if __name__=='__main__':main()
