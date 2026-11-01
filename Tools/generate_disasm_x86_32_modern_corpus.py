import argparse
import json
import re
import subprocess
import tempfile
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
OUTPUT = ROOT / 'Tools/disasm_x86_32_modern_golden.json'
cases = []
seen = set()


def add(name, operands, extension):
    asm = (name + ' ' + operands).strip()
    if asm not in seen:
        seen.add(asm)
        cases.append({'asm': asm, 'name': name, 'extension': extension})


memories = ['[eax]', '[ebp+0x14]', '[ebx+ecx*4+0x38]', '[0x12345678]', '[esi+edi*2-0x10]', 'fs:[edx+eax*8+0x24]', '[bx+si+0x20]', '[bp+di-0x10]']
pairs = [(0, 1), (1, 6), (3, 7), (7, 0), (5, 2), (4, 3), (6, 5), (2, 4)]
sse3 = ['movddup', 'movsldup', 'movshdup', 'lddqu', 'addsubps', 'addsubpd', 'haddps', 'haddpd', 'hsubps', 'hsubpd']
ssse3 = ['pshufb', 'phaddw', 'phaddd', 'phaddsw', 'pmaddubsw', 'phsubw', 'phsubd', 'phsubsw', 'psignb', 'psignw', 'psignd', 'pmulhrsw', 'pabsb', 'pabsw', 'pabsd', 'palignr']
sse41 = ['pblendvb', 'blendvps', 'blendvpd', 'ptest', 'pmovsxbw', 'pmovsxbd', 'pmovsxbq', 'pmovsxwd', 'pmovsxwq', 'pmovsxdq', 'pmuldq', 'pcmpeqq', 'packusdw', 'pmovzxbw', 'pmovzxbd', 'pmovzxbq', 'pmovzxwd', 'pmovzxwq', 'pmovzxdq', 'pminsb', 'pminsd', 'pminuw', 'pminud', 'pmaxsb', 'pmaxsd', 'pmaxuw', 'pmaxud', 'pmulld', 'phminposuw', 'roundps', 'roundpd', 'roundss', 'roundsd', 'blendps', 'blendpd', 'pblendw', 'pextrb', 'pextrw', 'pextrd', 'pinsrb', 'pinsrd', 'insertps', 'dpps', 'dppd', 'mpsadbw']
sse42 = ['pcmpgtq', 'pcmpestrm', 'pcmpestri', 'pcmpistrm', 'pcmpistri']
imm = set(['palignr', 'roundps', 'roundpd', 'roundss', 'roundsd', 'blendps', 'blendpd', 'pblendw', 'pextrb', 'pextrw', 'pextrd', 'pinsrb', 'pinsrd', 'insertps', 'dpps', 'dppd', 'mpsadbw', 'pcmpestrm', 'pcmpestri', 'pcmpistrm', 'pcmpistri'])
width = dict.fromkeys(['pmovsxbw', 'pmovsxwd', 'pmovsxdq', 'pmovzxbw', 'pmovzxwd', 'pmovzxdq'], 'qword')
width.update(dict.fromkeys(['pmovsxbd', 'pmovsxwq', 'pmovzxbd', 'pmovzxwq'], 'dword'))
width.update(dict.fromkeys(['pmovsxbq', 'pmovzxbq'], 'word'))
width.update({'movddup': 'qword', 'roundss': 'dword', 'roundsd': 'qword', 'pinsrb': 'byte', 'pinsrd': 'dword', 'insertps': 'dword'})

for name in sse3 + ssse3 + sse41 + sse42:
    extension = 'SSE3' if name in sse3 else 'SSSE3' if name in ssse3 else 'SSE4.2' if name in sse42 else 'SSE4.1'
    modes = ['xmm', 'mm'] if name in ssse3 else ['xmm']
    for kind in modes:
        for i, (a, b) in enumerate(pairs):
            if name == 'lddqu': continue
            target = f'{kind}{a}'
            src = f'{kind}{b}'
            suffix = f', {i * 31 & 255}' if name in imm else ''
            if name in ('pextrb', 'pextrw', 'pextrd'):
                add(name, f'{["eax", "ecx", "edx", "ebx", "esp", "ebp", "esi", "edi"][a]}, {src}{suffix}', extension)
            elif name in ('pinsrb', 'pinsrd'):
                add(name, f'{target}, {["eax", "ecx", "edx", "ebx", "esp", "ebp", "esi", "edi"][b]}{suffix}', extension)
            else:
                add(name, f'{target}, {src}{suffix}', extension)
        for i, m in enumerate(memories):
            if name in ('pextrb', 'pextrw', 'pextrd'):
                size = {'pextrb': 'byte', 'pextrw': 'word', 'pextrd': 'dword'}[name]
                add(name, f'{size} ptr {m}, xmm{i}{", " + str(i * 29 & 255)}', extension)
            else:
                size = width.get(name, 'qword' if kind == 'mm' else 'xmmword')
                suffix = f', {i * 29 & 255}' if name in imm else ''
                add(name, f'{kind}{i}, {size} ptr {m}{suffix}', extension)

for name, ex in [('popcnt','POPCNT'), ('tzcnt','BMI1'), ('lzcnt','ABM')]:
    for i,(a,b) in enumerate(pairs):
        add(name, f'{["eax","ecx","edx","ebx","esp","ebp","esi","edi"][a]}, {["eax","ecx","edx","ebx","esp","ebp","esi","edi"][b]}', ex)
    for i,m in enumerate(memories): add(name, f'{["eax","ecx","edx","ebx","esp","ebp","esi","edi"][i]}, dword ptr {m}', ex)
for name in ['crc32']:
    for i, (a,b) in enumerate(pairs):
        add(name, f'{["eax","ecx","edx","ebx","esp","ebp","esi","edi"][a]}, {["al","cl","dl","bl","ah","ch","dh","bh"][b]}', 'SSE4.2')
        add(name, f'{["eax","ecx","edx","ebx","esp","ebp","esi","edi"][a]}, {["eax","ecx","edx","ebx","esp","ebp","esi","edi"][b]}', 'SSE4.2')
    for i,m in enumerate(memories):
        add(name, f'{["eax","ecx","edx","ebx","esp","ebp","esi","edi"][i]}, byte ptr {m}', 'SSE4.2')
        add(name, f'{["eax","ecx","edx","ebx","esp","ebp","esi","edi"][i]}, dword ptr {m}', 'SSE4.2')


def generate():
    with tempfile.TemporaryDirectory() as td:
        p = Path(td)
        body = '.intel_syntax noprefix\n.code32\n.text\n' + ''.join(f'case_{i}:\n  {c["asm"]}\n' for i,c in enumerate(cases)) + f'case_{len(cases)}:\n'
        (p/'cases.s').write_text(body, encoding='ascii')
        r = subprocess.run(['as','--32','-o',str(p/'cases.o'),str(p/'cases.s')], capture_output=True, text=True)
        if r.returncode: raise RuntimeError(r.stderr[:10000])
        subprocess.run(['objcopy','-O','binary','-j','.text',str(p/'cases.o'),str(p/'cases.bin')], check=True)
        syms = subprocess.run(['nm','-n',str(p/'cases.o')], capture_output=True, text=True, check=True).stdout
        pos = {int(i): int(a,16) for a,i in re.findall(r'^([0-9a-f]+)\s+\w\s+case_(\d+)\s*$', syms, re.M)}
        assert len(pos) == len(cases)+1
        raw = (p/'cases.bin').read_bytes()
        for i,c in enumerate(cases):
            b = raw[pos[i]:pos[i+1]]
            assert 3 <= len(b) <= 15, (i,c)
            c['id'] = i
            c['hex'] = b.hex(' ')
            if c['name'] == 'pextrw' and b[:3] == bytes.fromhex('66 0f c5'):
                c['extension'] = 'SSE2'
    return (json.dumps({'version':1,'mode':'x86-32','family':'SSE3/SSSE3/SSE4/bit','assembler':'GNU as --32','cases':cases},indent=2)+'\n').encode()


if __name__ == '__main__':
    ap = argparse.ArgumentParser(); ap.add_argument('--check',action='store_true'); args = ap.parse_args()
    data = generate()
    if args.check: assert OUTPUT.read_bytes() == data
    else: OUTPUT.write_bytes(data)
    print('x86-32 modern legacy positive:',len(cases),'mnemonics:',len(set(c['name'] for c in cases)))
