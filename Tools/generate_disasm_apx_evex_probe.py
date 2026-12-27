from __future__ import annotations
import argparse
import json
import re
import subprocess
import tempfile
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
OUTPUT = ROOT / 'Tools/apx_evex_probe_cases.json'


def descriptions():
    forms = []
    def add(family, asm):
        if asm not in {x['asm'] for x in forms}:
            parts = asm.split()
            forms.append({'mode': 64, 'family': family, 'asm': asm, 'mnemonic': parts[1] if parts[0] == '{nf}' else parts[0], 'nf': parts[0] == '{nf}'})
    names = ('add', 'or', 'adc', 'sbb', 'and', 'sub', 'xor')
    registers = (('r16', 'r17', 'r18'), ('r24', 'r25', 'r26'), ('r30', 'r31', 'r20'), ('rax', 'r17', 'rdx'), ('r16d', 'r17d', 'r18d'), ('r24d', 'r25d', 'r26d'), ('r16w', 'r17w', 'r18w'), ('r16b', 'r17b', 'r18b'))
    for name in names:
        for dest, first, second in registers:
            add('arithmetic', f'{name} {dest}, {first}, {second}')
            if name not in ('adc', 'sbb'): add('nf', f'{{nf}} {name} {dest}, {first}, {second}')
        for dest, first, memory in (('r16', 'r17', 'qword ptr [r18+r19*2+32]'), ('r24d', 'r25d', 'dword ptr [r26+r27*4+64]'), ('r16', 'r17', 'qword ptr fs:[rip+64]')):
            add('memory', f'{name} {dest}, {first}, {memory}')
            add('memory', f'{name} {dest}, {memory}, {first}')
            if name not in ('adc', 'sbb'): add('memory', f'{{nf}} {name} {dest}, {first}, {memory}')
        for dest, first, imm in (('r20', 'r21', '1'), ('r24', 'r25', '-1'), ('r16', 'r17', '100000'), ('r20d', 'r21d', '127'), ('r24d', 'r25d', '-17'), ('r20w', 'r21w', '127'), ('r20b', 'r21b', '7')):
            add('immediate', f'{name} {dest}, {first}, {imm}')
            if name not in ('adc', 'sbb'): add('immediate', f'{{nf}} {name} {dest}, {first}, {imm}')
    for name in ('inc', 'dec', 'neg', 'not'):
        for dest, source in (('r16', 'r17'), ('r24', 'r25'), ('r30d', 'r31d'), ('r16w', 'r17w'), ('r16b', 'r17b')):
            add('unary', f'{name} {dest}, {source}')
            if name != 'not': add('unary', f'{{nf}} {name} {dest}, {source}')
        add('memory', f'{name} r16, qword ptr [r18+r19*2+32]')
    for name in ('shl', 'shr', 'sar', 'rol', 'ror'):
        for dest, first, count in (('r16', 'r17', '1'), ('r24', 'r25', 'cl'), ('r20d', 'r21d', '7'), ('r16w', 'r17w', '3'), ('r16b', 'r17b', '1')):
            add('shift', f'{name} {dest}, {first}, {count}')
            add('shift', f'{{nf}} {name} {dest}, {first}, {count}')
    for dest, first, second in (('r16', 'r17', 'r18'), ('r24', 'r25', 'r26'), ('r30d', 'r31d', 'r20d'), ('r16w', 'r17w', 'r18w'), ('r16', 'r17', 'qword ptr [r18+r19*2+32]')):
        add('multiply', f'imul {dest}, {first}, {second}')
        add('multiply', f'{{nf}} imul {dest}, {first}, {second}')
    return forms


def generate():
    cases = descriptions()
    with tempfile.TemporaryDirectory() as folder:
        tmp = Path(folder)
        source = tmp / 'a6.s'
        source.write_text('.intel_syntax noprefix\n.text\n' + ''.join(f'case_{i}:\n  {c["asm"]}\n' for i, c in enumerate(cases)) + f'case_{len(cases)}:\n', encoding='ascii')
        run = subprocess.run(['as', '--64', '-o', str(tmp / 'a6.o'), str(source)], capture_output=True, text=True)
        if run.returncode: raise ValueError(run.stderr)
        subprocess.run(['objcopy', '-O', 'binary', '-j', '.text', str(tmp / 'a6.o'), str(tmp / 'a6.bin')], check=True, capture_output=True)
        symbols = subprocess.run(['nm', '-n', str(tmp / 'a6.o')], check=True, capture_output=True, text=True).stdout
        labels = {int(i): int(a, 16) for a, i in re.findall(r'^([0-9a-f]+)\s+\w\s+case_(\d+)\s*$', symbols, re.M)}
        if len(labels) != len(cases) + 1: raise ValueError('Incomplete GNU labels')
        output = subprocess.run(['objdump', '-w', '-d', '-Mintel', str(tmp / 'a6.o')], check=True, capture_output=True, text=True).stdout
        decoded = {int(a, 16): (bool(nf), name) for a, nf, name in re.findall(r'^\s*([0-9a-f]+):\s+(?:[0-9a-f]{2}\s+)+(\{nf\}\s+)?([a-z0-9]+)\b', output, re.M)}
        blob = (tmp / 'a6.bin').read_bytes()
        positive = []
        seen = set()
        for i, case in enumerate(cases):
            raw = blob[labels[i]:labels[i + 1]]
            if not (6 <= len(raw) <= 15) or (case['nf'], case['mnemonic']) != decoded.get(labels[i]): raise ValueError(f'Unverified APX-EVEX form: {case}, {raw.hex()}, {decoded.get(labels[i])}')
            prefix = 0
            while prefix < len(raw) and raw[prefix] in (0x64, 0x65, 0x67): prefix += 1
            if raw[prefix] != 0x62 or (raw[prefix + 1] & 7) != 4 or not (raw[prefix + 3] & 0x10) or ((raw[prefix + 3] & 4) != 0) != case['nf']:
                raise ValueError(f'Not NDD/NF map4: {case}, {raw.hex()}')
            if raw in seen: raise ValueError(f'Duplicate encoding {case}')
            seen.add(raw)
            positive.append({**case, 'hex': raw.hex(), 'size': len(raw)})
    negative, neg_seen = [], set()
    for i, case in enumerate(positive):
        raw = bytes.fromhex(case['hex'])[:-1]
        if raw in seen: raise ValueError('Truncation collides with positive')
        if raw not in neg_seen:
            neg_seen.add(raw)
            negative.append({'mode': 64, 'family': case['family'], 'hex': raw.hex(), 'parent': i})
    return {'version': 1, 'positive': positive, 'negative': negative}


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('--check', action='store_true')
    args = parser.parse_args()
    data = generate()
    body = (json.dumps(data, indent=2, ensure_ascii=True) + '\n').encode('utf-8')
    if args.check:
        if not OUTPUT.is_file() or OUTPUT.read_bytes() != body: raise ValueError('APX EVEX reference mismatch')
    else: OUTPUT.write_bytes(body)
    print(f'APX-EVEX: {len(data["positive"])} GNU-valid positive, {len(data["negative"])} truncated, {len({c["mnemonic"] for c in data["positive"]})} mnemonics')


if __name__ == '__main__': main()
