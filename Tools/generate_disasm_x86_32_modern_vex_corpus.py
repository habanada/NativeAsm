import argparse
import json
import re
import subprocess
import tempfile
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
OUTPUT = ROOT / 'Tools/disasm_x86_32_modern_vex_golden.json'
cases = []
seen = set()


def add(name, operands, extension):
    asm = (name + ' ' + operands).strip()
    if asm not in seen:
        seen.add(asm)
        cases.append({'asm': asm, 'name': name, 'extension': extension})


mem = ['[eax]', '[ebp+0x14]', '[ebx+ecx*4+0x38]', '[0x12345678]', '[esi+edi*2-0x10]', 'fs:[edx+eax*8+0x24]', '[bx+si+0x20]', '[bp+di-0x10]']
regs = ['eax','ecx','edx','ebx','esp','ebp','esi','edi']
pairs = [(0, 1, 2), (1, 6, 7), (3, 7, 0), (7, 0, 5), (5, 2, 4), (4, 3, 6), (6, 5, 1), (2, 4, 3)]
for base in ('vfmadd','vfmsub','vfnmadd','vfnmsub'):
    for order in ('132','213','231'):
        for suffix in ('ps','pd','ss','sd'):
            name = base+order+suffix
            scalar = suffix in ('ss','sd')
            for bits in ((128,) if scalar else (128,256)):
                kind = 'xmm' if bits == 128 else 'ymm'
                for a,b,c in pairs: add(name,f'{kind}{a}, {kind}{b}, {kind}{c}', 'FMA3')
                for a,m in enumerate(mem):
                    size = 'dword' if suffix == 'ss' else 'qword' if suffix == 'sd' else 'xmmword' if bits == 128 else 'ymmword'
                    add(name,f'{kind}{a}, {kind}{(a+2)%8}, {size} ptr {m}', 'FMA3')
for bits in (128,256):
    dst = 'xmm' if bits == 128 else 'ymm'
    memsrc = 'qword' if bits == 128 else 'xmmword'
    for a,b,c in pairs:
        add('vcvtph2ps',f'{dst}{a}, xmm{b}','F16C')
        add('vcvtps2ph',f'xmm{a}, {dst}{b}, {a*23 & 255}','F16C')
    for a,m in enumerate(mem):
        add('vcvtph2ps',f'{dst}{a}, {memsrc} ptr {m}','F16C')
        add('vcvtps2ph',f'{memsrc} ptr {m}, {dst}{a}, {a*19 & 255}','F16C')
for name in ('andn','bextr','bzhi','mulx','pdep','pext','sarx','shlx','shrx'):
    ex = 'BMI1' if name in ('andn','bextr') else 'BMI2'
    for a,b,c in pairs:
        add(name, f'{regs[a]}, {regs[b]}, {regs[c]}', ex)
    for a,m in enumerate(mem):
        add(name, f'{regs[a]}, {regs[(a+3)%8]}, dword ptr {m}' if name in ('andn','mulx','pdep','pext') else f'{regs[a]}, dword ptr {m}, {regs[(a+3)%8]}', ex)
for name in ('blsi','blsmsk','blsr','rorx'):
    ex = 'BMI1' if name != 'rorx' else 'BMI2'
    for a,b,c in pairs:
        add(name,f'{regs[a]}, {regs[b]}'+(f', {a*17 & 255}' if name == 'rorx' else ''),ex)
    for a,m in enumerate(mem):
        add(name,f'{regs[a]}, dword ptr {m}'+(f', {a*19 & 255}' if name == 'rorx' else ''),ex)


def generate():
    with tempfile.TemporaryDirectory() as td:
        p=Path(td)
        body='.intel_syntax noprefix\n.code32\n.text\n'+''.join(f'case_{i}:\n  {c["asm"]}\n' for i,c in enumerate(cases))+f'case_{len(cases)}:\n'
        (p/'cases.s').write_text(body,encoding='ascii')
        r=subprocess.run(['as','--32','-o',str(p/'cases.o'),str(p/'cases.s')],capture_output=True,text=True)
        if r.returncode: raise RuntimeError(r.stderr[:15000])
        subprocess.run(['objcopy','-O','binary','-j','.text',str(p/'cases.o'),str(p/'cases.bin')],check=True)
        syms=subprocess.run(['nm','-n',str(p/'cases.o')],capture_output=True,text=True,check=True).stdout
        pos={int(i):int(a,16) for a,i in re.findall(r'^([0-9a-f]+)\s+\w\s+case_(\d+)\s*$',syms,re.M)}
        assert len(pos)==len(cases)+1
        raw=(p/'cases.bin').read_bytes()
        for i,c in enumerate(cases):
            b=raw[pos[i]:pos[i+1]]
            assert 4<=len(b)<=15,(i,c)
            c['id']=i
            c['hex']=b.hex(' ')
    return (json.dumps({'version':1,'mode':'x86-32','family':'FMA3/F16C/BMI','assembler':'GNU as --32','cases':cases},indent=2)+'\n').encode()


if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('--check',action='store_true');args=ap.parse_args()
    body=generate()
    if args.check: assert OUTPUT.read_bytes()==body
    else: OUTPUT.write_bytes(body)
    print('x86-32 modern VEX positive:',len(cases),'mnemonics:',len(set(c['name'] for c in cases)))
