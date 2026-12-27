import argparse
import json
import re
import subprocess
import tempfile
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
OUTPUT = ROOT / 'Tools/disasm_x86_32_simd_golden.json'
CASES = []
SEEN = set()


def add(mnemonic, operands):
    asm = f'{mnemonic} {operands}'
    if asm not in SEEN:
        SEEN.add(asm)
        CASES.append({'asm': asm, 'name': mnemonic})


regs = [(0, 1), (1, 6), (3, 7), (7, 0), (5, 2), (4, 3), (6, 5), (2, 4)]
memories = ['[eax]', '[ebp+0x14]', '[ebx+ecx*4+0x38]', '[0x12345678]', '[esi+edi*2-0x10]', 'fs:[edx+eax*8+0x24]', '[bx+si+0x20]', '[bp+di-0x10]']
for op in ['movups', 'movupd', 'movss', 'movsd', 'movaps', 'movapd']:
    for a, b in regs:
        add(op, f'xmm{a}, xmm{b}')
        add(op, f'xmm{b}, xmm{a}')
    for a, mem in enumerate(memories):
        bits = 32 if op == 'movss' else 64 if op == 'movsd' else 128
        size = {32: 'dword', 64: 'qword', 128: 'xmmword'}[bits]
        add(op, f'xmm{a}, {size} ptr {mem}')
        add(op, f'{size} ptr {mem}, xmm{a}')
for op in ['movntps', 'movntpd']:
    for a, mem in enumerate(memories):
        add(op, f'xmmword ptr {mem}, xmm{a}')
for op in ['comiss', 'ucomiss', 'comisd', 'ucomisd']:
    for a, b in regs: add(op, f'xmm{a}, xmm{b}')
    for a, mem in enumerate(memories):
        add(op, f'xmm{a}, {"qword" if op.endswith("d") else "dword"} ptr {mem}')
for op in ['movmskps', 'movmskpd']:
    for a, b in regs: add(op, f'{["eax","ecx","edx","ebx","esp","ebp","esi","edi"][a]}, xmm{b}')
math = ['sqrtps', 'sqrtpd', 'sqrtss', 'sqrtsd', 'rsqrtps', 'rsqrtss', 'rcpps', 'rcpss', 'andps', 'andpd', 'andnps', 'andnpd', 'orps', 'orpd', 'xorps', 'xorpd', 'addps', 'addpd', 'addss', 'addsd', 'mulps', 'mulpd', 'mulss', 'mulsd', 'subps', 'subpd', 'subss', 'subsd', 'minps', 'minpd', 'minss', 'minsd', 'divps', 'divpd', 'divss', 'divsd', 'maxps', 'maxpd', 'maxss', 'maxsd', 'cvtps2pd', 'cvtpd2ps', 'cvtss2sd', 'cvtsd2ss', 'cvtdq2ps', 'cvtps2dq', 'cvttps2dq']
for op in math:
    for a, b in regs: add(op, f'xmm{a}, xmm{b}')
    for a, mem in enumerate(memories):
        bits = 128
        if op in ['cvtss2sd'] or (op.endswith('ss') and op != 'cvtsd2ss'): bits = 32
        elif op.endswith('sd') or op == 'cvtsd2ss': bits = 64
        elif op == 'cvtps2pd': bits = 64
        add(op, f'xmm{a}, { {32:"dword",64:"qword",128:"xmmword"}[bits] } ptr {mem}')
for op in ['cmpps', 'cmppd', 'cmpss', 'cmpsd', 'shufps', 'shufpd']:
    for i, (a, b) in enumerate(regs): add(op, f'xmm{a}, xmm{b}, {i * 17 & 255}')
    for a, mem in enumerate(memories):
        bits = 32 if op == 'cmpss' else 64 if op == 'cmpsd' else 128
        add(op, f'xmm{a}, { {32:"dword",64:"qword",128:"xmmword"}[bits] } ptr {mem}, {a*31 & 255}')
for op in ['movq', 'movdqa', 'movdqu']:
    kind = 'mm' if op == 'movq' else 'xmm'
    size = 'qword' if op == 'movq' else 'xmmword'
    for a,b in regs:
        add(op, f'{kind}{a}, {kind}{b}')
    for a,mem in enumerate(memories):
        add(op, f'{kind}{a}, {size} ptr {mem}')
        add(op, f'{size} ptr {mem}, {kind}{a}')
for kind in ('mm', 'xmm'):
    for a, b in regs:
        gpr=['eax','ecx','edx','ebx','esp','ebp','esi','edi'][b]
        add('movd', f'{kind}{a}, {gpr}')
        add('movd', f'{gpr}, {kind}{a}')
    for a,mem in enumerate(memories):
        add('movd', f'{kind}{a}, dword ptr {mem}')
        add('movd', f'dword ptr {mem}, {kind}{a}')
packed = ['punpcklbw', 'punpcklwd', 'punpckldq', 'packsswb', 'pcmpgtb', 'pcmpgtw', 'pcmpgtd', 'packuswb', 'punpckhbw', 'punpckhwd', 'punpckhdq', 'packssdw', 'pcmpeqb', 'pcmpeqw', 'pcmpeqd', 'psrlw', 'psrld', 'psrlq', 'paddq', 'pmullw', 'psubusb', 'psubusw', 'pminub', 'pand', 'paddusb', 'paddusw', 'pmaxub', 'pandn', 'psraw', 'psrad', 'psubsb', 'psubsw', 'pminsw', 'por', 'paddsb', 'paddsw', 'pmaxsw', 'pxor', 'psllw', 'pslld', 'psllq', 'pmuludq', 'psubb', 'psubw', 'psubd', 'psubq', 'paddb', 'paddw', 'paddd']
for op in packed + ['punpcklqdq', 'punpckhqdq']:
    for kind in ('mm', 'xmm'):
        if kind == 'mm' and op in ('punpcklqdq', 'punpckhqdq'): continue
        for a,b in regs: add(op, f'{kind}{a}, {kind}{b}')
        for a,mem in enumerate(memories): add(op, f'{kind}{a}, {mem}' if kind == 'mm' else f'{kind}{a}, xmmword ptr {mem}')
for op in ['pshufw', 'pshufd', 'pshufhw', 'pshuflw']:
    kind = 'mm' if op == 'pshufw' else 'xmm'
    for i, (a,b) in enumerate(regs): add(op, f'{kind}{a}, {kind}{b}, {i*29 & 255}')
    for a,mem in enumerate(memories): add(op, f'{kind}{a}, {"qword" if kind=="mm" else "xmmword"} ptr {mem}, {a*29 & 255}')
for kind in ('mm', 'xmm'):
    for suffix in ('w','d','q'):
        for direction in ('psll','psrl') + (('psra',) if suffix!='q' else ()):
            for a in range(8): add(direction+suffix, f'{kind}{a}, {a*7 & 31}')
for op in ['pslldq','psrldq']:
    for a in range(8): add(op, f'xmm{a}, {a*7 & 31}')


def generate():
    with tempfile.TemporaryDirectory() as td:
        p = Path(td)
        source = '.intel_syntax noprefix\n.code32\n.text\n'
        for i,c in enumerate(CASES): source += f'case_{i}:\n  {c["asm"]}\n'
        source += f'case_{len(CASES)}:\n'
        (p/'cases.s').write_text(source,encoding='ascii')
        call = subprocess.run(['as','--32','-o',str(p/'cases.o'),str(p/'cases.s')],capture_output=True,text=True)
        if call.returncode: raise RuntimeError(call.stderr)
        subprocess.run(['objcopy','-O','binary','-j','.text',str(p/'cases.o'),str(p/'cases.bin')],check=True)
        symbols = subprocess.run(['nm','-n',str(p/'cases.o')],capture_output=True,text=True,check=True).stdout
        positions = {int(i):int(a,16) for a,i in re.findall(r'^([0-9a-f]+)\s+\w\s+case_(\d+)\s*$',symbols,re.M)}
        assert len(positions) == len(CASES) + 1
        data = (p/'cases.bin').read_bytes()
        for i,c in enumerate(CASES):
            code = data[positions[i]:positions[i+1]]
            assert 1 <= len(code) <= 15, (i,c)
            c['id'] = i
            c['hex'] = code.hex(' ')
        return (json.dumps({'version':1,'mode':'x86-32','family':'MMX/SSE/SSE2','assembler':'GNU as --32','cases':CASES},indent=2)+'\n').encode('utf-8')


if __name__ == '__main__':
    parser=argparse.ArgumentParser()
    parser.add_argument('--check',action='store_true')
    args=parser.parse_args()
    data=generate()
    if args.check:
        assert OUTPUT.exists() and OUTPUT.read_bytes()==data, 'SIMD corpus differs from generated output'
    else:
        OUTPUT.write_bytes(data)
    print('MMX/SSE/SSE2 reference cases:',len(CASES))
