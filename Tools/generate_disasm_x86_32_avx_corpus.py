import argparse
import json
import re
import subprocess
import tempfile
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
OUTPUT = ROOT / 'Tools/disasm_x86_32_avx_golden.json'
CASES = []
SEEN = set()


def add(name, operands='', width=''):
    asm = (name + ' ' + operands).strip()
    if asm not in SEEN:
        SEEN.add(asm)
        CASES.append({'asm': asm, 'name': name})


regpairs = [(0, 1, 2), (1, 6, 7), (3, 7, 0), (7, 0, 5), (5, 2, 4), (4, 3, 6), (6, 5, 1), (2, 4, 3)]
memories = ['[eax]', '[ebp+0x14]', '[ebx+ecx*4+0x38]', '[0x12345678]', '[esi+edi*2-0x10]', 'fs:[edx+eax*8+0x24]', '[bx+si+0x20]', '[bp+di-0x10]']
move = ['vmovups', 'vmovupd', 'vmovaps', 'vmovapd', 'vmovdqa', 'vmovdqu']
math = ['vaddps', 'vaddpd', 'vaddss', 'vaddsd', 'vmulps', 'vmulpd', 'vmulss', 'vmulsd', 'vsubps', 'vsubpd', 'vsubss', 'vsubsd', 'vdivps', 'vdivpd', 'vdivss', 'vdivsd', 'vminps', 'vminpd', 'vminss', 'vminsd', 'vmaxps', 'vmaxpd', 'vmaxss', 'vmaxsd', 'vandps', 'vandpd', 'vandnps', 'vandnpd', 'vorps', 'vorpd', 'vxorps', 'vxorpd', 'vsqrtss', 'vsqrtsd', 'vrsqrtss', 'vrcpss']
int_ops = ['vpunpcklbw', 'vpunpcklwd', 'vpunpckldq', 'vpacksswb', 'vpcmpgtb', 'vpcmpgtw', 'vpcmpgtd', 'vpackuswb', 'vpunpckhbw', 'vpunpckhwd', 'vpunpckhdq', 'vpackssdw', 'vpunpcklqdq', 'vpunpckhqdq', 'vpcmpeqb', 'vpcmpeqw', 'vpcmpeqd', 'vpsrlw', 'vpsrld', 'vpsrlq', 'vpaddq', 'vpmullw', 'vpsubusb', 'vpsubusw', 'vpminub', 'vpand', 'vpaddusb', 'vpaddusw', 'vpmaxub', 'vpandn', 'vpsraw', 'vpsrad', 'vpsubsb', 'vpsubsw', 'vpminsw', 'vpor', 'vpaddsb', 'vpaddsw', 'vpmaxsw', 'vpxor', 'vpsllw', 'vpslld', 'vpsllq', 'vpmuludq', 'vpsubb', 'vpsubw', 'vpsubd', 'vpsubq', 'vpaddb', 'vpaddw', 'vpaddd']
map2 = ['vpshufb', 'vpmulld', 'vpermd', 'vpermps']
ternary_imm = ['vshufps', 'vshufpd', 'vblendps', 'vblendpd', 'vpalignr', 'vperm2f128', 'vperm2i128', 'vroundss', 'vroundsd']
unary_imm = ['vpshufd', 'vpshufhw', 'vpshuflw', 'vroundps', 'vroundpd']
zero = ['vzeroupper', 'vzeroall']
for name in zero: add(name)
for bits in (128, 256):
    vec = 'xmm' if bits == 128 else 'ymm'
    size = 'xmmword' if bits == 128 else 'ymmword'
    for name in move:
        for a, b, c in regpairs: add(name, f'{vec}{a}, {vec}{b}')
        for a, mem in enumerate(memories):
            add(name, f'{vec}{a}, {size} ptr {mem}')
            add(name, f'{size} ptr {mem}, {vec}{a}')
    for name in ('vmovntps', 'vmovntpd'):
        for a, mem in enumerate(memories): add(name, f'{size} ptr {mem}, {vec}{a}')
    for name in math + int_ops + map2:
        if bits == 256 and name.endswith(('ss', 'sd')): continue
        if bits == 128 and name in ('vpermd', 'vpermps'): continue
        actual = 'xmm' if name.endswith(('ss','sd')) else vec
        countkind = 'xmm' if name in ('vpsrlw','vpsrld','vpsrlq','vpsraw','vpsrad','vpsllw','vpslld','vpsllq') else actual
        for a, b, c in regpairs: add(name, f'{actual}{a}, {actual}{b}, {countkind}{c}')
        for a, mem in enumerate(memories):
            sbits = 128 if name in ('vpsrlw','vpsrld','vpsrlq','vpsraw','vpsrad','vpsllw','vpslld','vpsllq') else 32 if name.endswith('ss') else 64 if name.endswith('sd') else bits
            srcsize = {32:'dword',64:'qword',128:'xmmword',256:'ymmword'}[sbits]
            add(name, f'{actual}{a}, {actual}{(a+2)%8}, {srcsize} ptr {mem}')
    for name in ('vsqrtps','vsqrtpd','vrsqrtps','vrcpps'):
        for a,b,c in regpairs: add(name, f'{vec}{a}, {vec}{b}')
        for a,mem in enumerate(memories): add(name, f'{vec}{a}, {size} ptr {mem}')
    for name in ternary_imm:
        if bits == 256 and name in ('vroundss','vroundsd'):continue
        if bits == 128 and name in ('vperm2f128','vperm2i128'): continue
        actual = 'xmm' if name.endswith(('ss','sd')) else vec
        for j,(a,b,c) in enumerate(regpairs): add(name, f'{actual}{a}, {actual}{b}, {actual}{c}, {j*31 & 255}')
        for a,mem in enumerate(memories):
            srcsize={32:'dword',64:'qword',128:'xmmword',256:'ymmword'}[32 if name.endswith('ss') else 64 if name.endswith('sd') else bits]
            add(name, f'{actual}{a}, {actual}{(a+2)%8}, {srcsize} ptr {mem}, {a*29 & 255}')
    for name in unary_imm:
        for j,(a,b,c) in enumerate(regpairs): add(name, f'{vec}{a}, {vec}{b}, {j*29 & 255}')
        for a,mem in enumerate(memories): add(name, f'{vec}{a}, {size} ptr {mem}, {a*23 & 255}')
    for name, srcsize in [('vpbroadcastd','dword'),('vpbroadcastb','byte'),('vpbroadcastw','word')]:
        for a,b,c in regpairs: add(name, f'{vec}{a}, xmm{b}')
        for a,mem in enumerate(memories): add(name, f'{vec}{a}, {srcsize} ptr {mem}')


def generate():
    with tempfile.TemporaryDirectory() as td:
        p = Path(td)
        body = '.intel_syntax noprefix\n.code32\n.text\n' + ''.join(f'case_{i}:\n  {c["asm"]}\n' for i,c in enumerate(CASES)) + f'case_{len(CASES)}:\n'
        (p/'cases.s').write_text(body, encoding='ascii')
        r = subprocess.run(['as','--32','-o',str(p/'cases.o'),str(p/'cases.s')],capture_output=True,text=True)
        if r.returncode: raise RuntimeError(r.stderr)
        subprocess.run(['objcopy','-O','binary','-j','.text',str(p/'cases.o'),str(p/'cases.bin')],check=True)
        symbols = subprocess.run(['nm','-n',str(p/'cases.o')],check=True,capture_output=True,text=True).stdout
        positions = {int(i):int(a,16) for a,i in re.findall(r'^([0-9a-f]+)\s+\w\s+case_(\d+)\s*$',symbols,re.M)}
        assert len(positions)==len(CASES)+1
        data = (p/'cases.bin').read_bytes()
        for i,c in enumerate(CASES):
            code = data[positions[i]:positions[i+1]]
            assert 3<=len(code)<=15,(i,c)
            c['id']=i
            c['hex']=code.hex(' ')
            j=0
            while code[j] not in (0xc4,0xc5): j+=1
            l=(code[j+1] if code[j]==0xc5 else code[j+2])>>2&1
            c['extension']='AVX2' if c['name'].startswith('vpbroadcast') or c['name'] in ('vpermd','vpermps','vperm2i128') or l and c['name'] in int_ops+['vpshufb','vpmulld','vpalignr'] else 'AVX'
            assert code.lstrip(b'\x67\x64\x65\x26\x2e\x36\x3e')[0] in (0xc4,0xc5),c
        return (json.dumps({'version':1,'mode':'x86-32','family':'AVX/AVX2','assembler':'GNU as --32','cases':CASES},indent=2)+'\n').encode()


if __name__ == '__main__':
    parser=argparse.ArgumentParser();parser.add_argument('--check',action='store_true');args=parser.parse_args()
    output=generate()
    if args.check: assert OUTPUT.read_bytes()==output
    else: OUTPUT.write_bytes(output)
    print('AVX/AVX2 positives:',len(CASES),'mnemonics:',len({c['name'] for c in CASES}))
