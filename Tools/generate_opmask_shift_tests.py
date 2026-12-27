from __future__ import annotations

import argparse
import json
import subprocess
import tempfile
from pathlib import Path
from encoding_reference import assemble, pascal_operand, require, statement, tool
import generate_opmask_db as db

ROOT = Path(__file__).resolve().parents[1]
OUTPUT = ROOT / 'Tests/References/opmask_shift_reference.json'
INCLUDE = ROOT / 'Tests/DUnitX/NativeAsm.Tests.Opmask.Shift.Golden.inc'
IMM = (0, 1, 7, 8, 15, 16, 31, 32, 63, 64, 127, 128, 255)
PAIRS = ((0,0),(0,7),(7,0),(7,7),(1,2),(2,1),(3,4),(5,6),(6,5),(4,4),(2,7),(7,1))


def cases():
    forms = db.parse_source(db.SOURCE.read_bytes())
    result = []
    for i in range(59, len(forms)):
        form = forms[i]
        require(form['operands']==['k','k','imm8'], 'Unexpected shift operand layout')
        for d,s in PAIRS:
            for imm in IMM:
                result.append((i,f"{form['mnemonic']} k{d}, k{s}, {imm}"))
    return result


def negatives():
    forms = db.parse_source(db.SOURCE.read_bytes())
    result = []
    for form in forms[59:]:
        m=form['mnemonic']
        result += [f'{m} k1,k2,256',f'{m} k1,k2,-129',f'{m} k1,k2',f'{m} k1,k2,1,2',f'{m} k1,eax,3',f'{m} eax,k2,3',f'{m} k1,k2,xmm0',f'{m} k1,k2,word ptr [rax]',f'{m} k1,word ptr [rax],3']
    return result


def check_negative():
    invalid = negatives()
    with tempfile.TemporaryDirectory(prefix='nativeasm-kshift-negative-') as name:
        folder=Path(name)
        for entry in invalid:
            src=folder/'invalid.s';src.write_text('.intel_syntax noprefix\n.text\n'+entry+'\n')
            for kind in ('as','clang'):
                cmd=[tool('as'),'--64','--fatal-warnings',str(src),'-o',str(folder/'invalid.o')] if kind=='as' else [tool('clang'),'-c','-x','assembler',str(src),'-o',str(folder/'invalid.o')]
                proc=subprocess.run(cmd,capture_output=True,text=True)
                require(proc.returncode!=0 and proc.stderr.strip(),f'{kind} accepted invalid shift operand: {entry}')
    print(f'{len(invalid)} KSHIFT assembler negatives rejected by GNU as and Clang')


def generate():
    items=cases()
    with tempfile.TemporaryDirectory(prefix='nativeasm-kshift-') as name:
        values=assemble([asm for _,asm in items],Path(name),'opmask_shift')
    return outputs(items, values)


def outputs(items, values):
    rows=[dict(form=f,asm=s,hex=b.hex()) for (f,s),b in zip(items,values)]
    result=(json.dumps(dict(version=1,cases=rows),indent=2)+'\n').encode()
    lines=[]
    for c in rows:
        _,name,ops,_=statement(c['asm'])
        lines.append(f"  Check({c['form']}, '{name}', [{', '.join(pascal_operand(op) for op in ops)}], [{', '.join('$'+format(v,'02X') for v in bytes.fromhex(c['hex']))}]);")
    inc=('\r\n'.join(lines)+'\r\n').encode()
    return result,inc,rows


def main():
    parser=argparse.ArgumentParser();parser.add_argument('--check',action='store_true');args=parser.parse_args()
    reference,inc,rows=generate()
    if args.check:
        require(OUTPUT.read_bytes()==reference and INCLUDE.read_bytes()==inc,'KSHIFT references changed')
    else:
        OUTPUT.write_bytes(reference);INCLUDE.write_bytes(inc)
    check_negative()
    print(f'KSHIFT: {len(rows)} goldens, {sum(len(bytes.fromhex(c["hex"])) for c in rows)} bytes, 8 forms')


if __name__=='__main__':main()
