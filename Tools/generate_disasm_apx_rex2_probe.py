from __future__ import annotations
import argparse
import json
import re
import subprocess
import tempfile
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
OUTPUT = ROOT / 'Tools/apx_rex2_probe_cases.json'


def descriptions():
    cases = []
    def add(family, asm): cases.append({'mode': 64, 'family': family, 'asm': asm, 'mnemonic': asm.split()[0]})
    for name in ('add', 'or', 'adc', 'sbb', 'and', 'sub', 'xor', 'cmp', 'mov', 'test', 'xchg'):
        for dest, src in (('r16', 'r17'), ('r24', 'r25'), ('r30d', 'r31d'), ('r20w', 'r21w'), ('r16b', 'r17b')):
            add('alu', f'{name} {dest}, {src}')
        for dest, src in (('r20', 'qword ptr [r16+r24*2+32]'), ('r24d', 'dword ptr fs:[rip+64]')):
            if name not in ('xchg',): add('memory', f'{name} {dest}, {src}')
    for asm in ('mov r16, qword ptr [r24]', 'mov qword ptr [r16+r24*2+32], r21', 'mov r20d, dword ptr [r23+r18*4+64]', 'mov r20w, word ptr gs:[r16+16]', 'mov r16b, byte ptr [r24+r20*2+8]', 'lea r20, [r16+r24*2+32]', 'lea r24d, [r18+r20*4+32]', 'movsxd r16, r17d'):
        add('memory', asm)
    for name in ('imul', 'movzx', 'movsx', 'cmpxchg', 'xadd', 'bt', 'bts', 'btr', 'btc'):
        if name in ('movzx', 'movsx'):
            for src in ('r17b', 'r17w', 'byte ptr [r24+16]', 'word ptr [r24+16]'):
                add('map0f', f'{name} r16, {src}')
        else:
            for args in ('r16, r17', 'r24, r25', 'r20d, r21d'):
                add('map0f', f'{name} {args}')
    for cond in ('o', 'no', 'b', 'ae', 'e', 'ne', 'be', 'a', 's', 'ns', 'p', 'np', 'l', 'ge', 'le', 'g'):
        add('condition', f'cmov{cond} r16, r17')
        add('condition', f'set{cond} r16b')
    for name in ('add', 'or', 'adc', 'sbb', 'and', 'sub', 'xor', 'cmp', 'test'):
        for imm in (1, 127, -1): add('immediate', f'{name} r20, {imm}')
    for asm in ('mov r16, 123456789012345', 'mov r24d, 1234567', 'mov r16w, 12345', 'push r16', 'pop r16', 'push r24', 'pop r24', 'inc r16', 'dec r24d', 'not r16', 'neg r24d', 'call r16', 'jmp r24', 'push qword ptr [r16]'):
        add('group', asm)
    return cases


def generate():
    cases = descriptions()
    with tempfile.TemporaryDirectory() as folder:
        root = Path(folder)
        source = root / 'apx.s'
        source.write_text('.intel_syntax noprefix\n.text\n' + ''.join(f'case_{i}:\n  {c["asm"]}\n' for i, c in enumerate(cases)) + f'case_{len(cases)}:\n', encoding='ascii')
        subprocess.run(['as', '--64', '-o', str(root / 'apx.o'), str(source)], check=True, capture_output=True, text=True)
        subprocess.run(['objcopy', '-O', 'binary', '-j', '.text', str(root / 'apx.o'), str(root / 'apx.bin')], check=True, capture_output=True)
        symbols = subprocess.run(['nm', '-n', str(root / 'apx.o')], check=True, capture_output=True, text=True).stdout
        labels = {int(i): int(a, 16) for a, i in re.findall(r'^([0-9a-f]+)\s+\w\s+case_(\d+)\s*$', symbols, re.M)}
        if len(labels) != len(cases) + 1: raise ValueError('GNU labels incomplete')
        disasm = subprocess.run(['objdump', '-w', '-d', '-Mintel', str(root / 'apx.o')], check=True, capture_output=True, text=True).stdout
        text = {int(a, 16): name for a, name in re.findall(r'^\s*([0-9a-f]+):\s+(?:[0-9a-f]{2}\s+)+([a-z0-9]+)\b', disasm, re.M)}
        blob = (root / 'apx.bin').read_bytes()
        positive = []
        for i, case in enumerate(cases):
            raw = blob[labels[i]:labels[i+1]]
            if not 3 <= len(raw) <= 15 or b'\xd5' not in (raw[:5]) or text.get(labels[i]) not in (case['mnemonic'], 'movabs' if case['mnemonic'] == 'mov' else ''):
                raise ValueError(f'Unverified {i}: {case["asm"]}, {raw.hex()}, {text.get(labels[i])}')
            positive.append({**case, 'hex': raw.hex(), 'size': len(raw)})
    seen, negative = set(), []
    for i, case in enumerate(positive):
        key = (64, case['hex'])
        if key in seen: raise ValueError(f'Duplicate {case}')
        seen.add(key)
    truncated = set()
    for i, case in enumerate(positive):
        raw = bytes.fromhex(case['hex'])[:-1].hex()
        if (64, raw) in seen: raise ValueError(f'Negative collides with positive {case}')
        if raw not in truncated:
            truncated.add(raw)
            negative.append({'mode': 64, 'family': case['family'], 'hex': raw, 'parent': i})
    return {'version': 1, 'positive': positive, 'negative': negative}


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('--check', action='store_true')
    args = parser.parse_args()
    data = generate()
    body = (json.dumps(data, indent=2, ensure_ascii=True) + '\n').encode('utf-8')
    if args.check:
        if not OUTPUT.is_file() or OUTPUT.read_bytes() != body: raise ValueError('APX REX2 reference mismatch')
    else: OUTPUT.write_bytes(body)
    print(f'APX REX2: {len(data["positive"])} valid GNU encodings, {len(data["negative"])} truncations, {len({c["mnemonic"] for c in data["positive"]})} mnemonics')


if __name__ == '__main__': main()
