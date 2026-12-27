from __future__ import annotations

import argparse
import json
import re
import subprocess
import tempfile
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
OUTPUT = ROOT / 'Tools/vmx_ptwrite_probe_cases.json'
FORMS = {
    64: [
        ('vmx', 'vmptrld qword ptr [rax]'),
        ('vmx', 'vmptrst qword ptr [rax]'),
        ('vmx', 'vmptrld qword ptr [r8]'),
        ('vmx', 'vmptrst qword ptr [r12+r9*4+32]'),
        ('vmx', 'vmptrld qword ptr fs:[rip+64]'),
        ('vmx', 'vmptrst qword ptr gs:[rip+64]'),
        ('vmx', 'vmptrld qword ptr [rax+rbx*4]'),
        ('vmx', 'vmptrst qword ptr [rbp-8]'),
        ('vmx', 'addr32 vmptrld qword ptr [eax+12]'),
        ('ptwrite', 'ptwrite eax'),
        ('ptwrite', 'ptwrite rax'),
        ('ptwrite', 'ptwrite r9d'),
        ('ptwrite', 'ptwrite r10'),
        ('ptwrite', 'ptwrite dword ptr [rax]'),
        ('ptwrite', 'ptwrite qword ptr [rax]'),
        ('ptwrite', 'ptwrite dword ptr fs:[rip+16]'),
        ('ptwrite', 'ptwrite qword ptr gs:[r12+r9*2+32]'),
        ('ptwrite', 'addr32 ptwrite dword ptr [eax]'),
    ],
    32: [
        ('vmx', 'vmptrld qword ptr [eax]'),
        ('vmx', 'vmptrst qword ptr [eax]'),
        ('vmx', 'vmptrld qword ptr [eax+ecx*4+16]'),
        ('vmx', 'vmptrst qword ptr fs:[ebx+20]'),
        ('vmx', 'addr16 vmptrld qword ptr [bx+si]'),
        ('ptwrite', 'ptwrite eax'),
        ('ptwrite', 'ptwrite ecx'),
        ('ptwrite', 'ptwrite dword ptr [ebx]'),
        ('ptwrite', 'ptwrite dword ptr fs:[esi+32]'),
        ('ptwrite', 'addr16 ptwrite dword ptr [bx+si]'),
    ],
}


def generate():
    positive = []
    for mode, forms in FORMS.items():
        with tempfile.TemporaryDirectory() as folder:
            tmp = Path(folder)
            source = '.intel_syntax noprefix\n.text\n' + (' .code64\n' if mode == 64 else ' .code32\n')
            source += ''.join(f'case_{i}:\n  {asm}\n' for i, (_, asm) in enumerate(forms))
            source += f'case_{len(forms)}:\n'
            (tmp / 'source.s').write_text(source, encoding='ascii')
            a = subprocess.run(['as', f'--{mode}', '-o', str(tmp / 'source.o'), str(tmp / 'source.s')], capture_output=True, text=True)
            if a.returncode: raise ValueError(a.stderr)
            subprocess.run(['objcopy', '-O', 'binary', '-j', '.text', str(tmp / 'source.o'), str(tmp / 'source.bin')], check=True, capture_output=True)
            labels_out = subprocess.run(['nm', '-n', str(tmp / 'source.o')], check=True, capture_output=True, text=True).stdout
            labels = {int(i): int(addr, 16) for addr, i in re.findall(r'^([0-9a-f]+)\s+\w\s+case_(\d+)\s*$', labels_out, re.M)}
            if len(labels) != len(forms) + 1: raise ValueError('Incomplete assembler labels')
            disassembly = subprocess.run(['objdump', '-w', '-d', '-Mintel', str(tmp / 'source.o')], check=True, capture_output=True, text=True).stdout
            names = {int(addr, 16): name for addr, name in re.findall(r'^\s*([0-9a-f]+):\s+(?:[0-9a-f]{2}\s+)+([a-z0-9]+)\b', disassembly, re.M)}
            blob = (tmp / 'source.bin').read_bytes()
            for i, (family, asm) in enumerate(forms):
                raw = blob[labels[i]:labels[i + 1]]
                expected = 'vmptrld' if 'vmptrld ' in asm else 'vmptrst' if 'vmptrst ' in asm else 'ptwrite'
                if not 3 <= len(raw) <= 15 or names.get(labels[i]) != expected:
                    raise ValueError(f'Unverified GNU bytes: {mode}, {asm}, {raw.hex()}, {names.get(labels[i])}')
                positive.append({'mode': mode, 'family': family, 'asm': asm, 'mnemonic': expected, 'hex': raw.hex(), 'size': len(raw)})
    if len({(c['mode'], c['hex']) for c in positive}) != len(positive):
        raise ValueError('Duplicate positive encoding')
    negative = []
    seen = {(c['mode'], c['hex']) for c in positive}
    for i, case in enumerate(positive):
        raw = bytes.fromhex(case['hex'])[:-1]
        key = (case['mode'], raw.hex())
        if key not in seen:
            seen.add(key)
            negative.append({'mode': case['mode'], 'family': case['family'], 'hex': raw.hex(), 'parent': i})
    return {'version': 1, 'positive': positive, 'negative': negative}


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--check', action='store_true')
    args = ap.parse_args()
    data = generate()
    content = (json.dumps(data, indent=2) + '\n').encode('utf-8')
    if args.check:
        if OUTPUT.read_bytes() != content: raise ValueError('P1 GNU references changed')
    else:
        OUTPUT.write_bytes(content)
    print(f'P1 GNU positive={len(data["positive"])} truncated={len(data["negative"])}')


if __name__ == '__main__':
    main()
