from __future__ import annotations
import argparse
import json
import re
import subprocess
import tempfile
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
OUTPUT = ROOT / 'Tools/modern_vector_probe_cases.json'


def descriptions(mode):
    regsets = [(1, 2, 3), (7, 4, 5)] if mode == 32 else [(1, 2, 3), (9, 10, 11)]
    mems = ['[eax+edx*2+32]', 'fs:[ebx+ecx*4+16]', '[bx+si+16]'] if mode == 32 else ['[rax+rcx*4+16]', '[r12+r9*2+64]', 'fs:[rip+64]']
    cases = []

    def add(family, asm, encoding='vex'):
        cases.append({'mode': mode, 'family': family, 'asm': '{' + encoding + '} ' + asm, 'mnemonic': asm.split()[0]})

    for mnemonic in ('vpmadd52luq', 'vpmadd52huq'):
        for vec in ('xmm', 'ymm'):
            for a, b, c in regsets:
                add('ifma', f'{mnemonic} {vec}{a}, {vec}{b}, {vec}{c}')
            for m in mems:
                add('ifma', f'{mnemonic} {vec}1, {vec}2, {vec}word ptr {m}')

    for mnemonic in ('vbcstnebf162ps', 'vbcstnesh2ps', 'vcvtneebf162ps', 'vcvtneeph2ps', 'vcvtneobf162ps', 'vcvtneoph2ps'):
        for vec in ('xmm', 'ymm'):
            size = 'word' if mnemonic.startswith('vbcst') else vec + 'word'
            for m in mems:
                add('ne_convert', f'{mnemonic} {vec}1, {size} ptr {m}')

    for vec in ('xmm', 'ymm'):
        for a, _, c in regsets:
            add('ne_convert', f'vcvtneps2bf16 xmm{a}, {vec}{c}')
        for m in mems:
            add('ne_convert', f'vcvtneps2bf16 xmm1, {vec}word ptr {m}')

    for a, b, c in regsets:
        add('sha512', f'vsha512msg1 ymm{a}, xmm{c}')
        add('sha512', f'vsha512msg2 ymm{a}, ymm{c}')
        add('sha512', f'vsha512rnds2 ymm{a}, ymm{b}, xmm{c}')

    for mnemonic in ('vsm3msg1', 'vsm3msg2', 'vsm3rnds2'):
        for a, b, c in regsets:
            asm = f'{mnemonic} xmm{a}, xmm{b}, xmm{c}'
            if mnemonic == 'vsm3rnds2': asm += ', 4'
            add('sm3', asm)
        for m in mems:
            asm = f'{mnemonic} xmm1, xmm2, xmmword ptr {m}'
            if mnemonic == 'vsm3rnds2': asm += ', 127'
            add('sm3', asm)

    for mnemonic in ('vsm4key4', 'vsm4rnds4'):
        for vec in ('xmm', 'ymm'):
            for a, b, c in regsets:
                add('sm4', f'{mnemonic} {vec}{a}, {vec}{b}, {vec}{c}')
            for m in mems:
                add('sm4', f'{mnemonic} {vec}1, {vec}2, {vec}word ptr {m}')
        for vec in ('xmm', 'ymm', 'zmm'):
            for a, b, c in regsets:
                add('sm4_evex', f'{mnemonic} {vec}{a}, {vec}{b}, {vec}{c}', 'evex')
            for m in mems:
                add('sm4_evex', f'{mnemonic} {vec}1, {vec}2, {vec}word ptr {m}', 'evex')
    return cases


def assemble(mode, cases):
    with tempfile.TemporaryDirectory() as directory:
        folder = Path(directory)
        script = '.intel_syntax noprefix\n.code' + str(mode) + '\n.text\n' + ''.join(f'case_{i}:\n  {case["asm"]}\n' for i, case in enumerate(cases)) + f'case_{len(cases)}:\n'
        source = folder / 'probe.s'
        source.write_text(script, encoding='ascii')
        subprocess.run(['as', '--' + str(mode), '-o', str(folder / 'probe.o'), str(source)], check=True, text=True, capture_output=True)
        subprocess.run(['objcopy', '-O', 'binary', '-j', '.text', str(folder / 'probe.o'), str(folder / 'probe.bin')], check=True, capture_output=True)
        symbols = subprocess.run(['nm', '-n', str(folder / 'probe.o')], check=True, capture_output=True, text=True).stdout
        pos = {int(i): int(a, 16) for a, i in re.findall(r'^([0-9a-f]+)\s+\w\s+case_(\d+)\s*$', symbols, re.M)}
        if len(pos) != len(cases) + 1: raise ValueError('Assembler labels incomplete')
        listing = subprocess.run(['objdump', '-w', '-d', '-Mintel', str(folder / 'probe.o')], check=True, capture_output=True, text=True).stdout
        names = {int(a, 16): name for a, name in re.findall(r'^\s*([0-9a-f]+):\s+(?:[0-9a-f]{2}\s+)+(?:(?:\{vex\}|\{evex\})\s+)?([a-z0-9]+)\b', listing, re.M)}
        blob = (folder / 'probe.bin').read_bytes()
        out = []
        for i, case in enumerate(cases):
            raw = blob[pos[i]:pos[i + 1]]
            if len(raw) < 4 or len(raw) > 15 or names.get(pos[i]) != case['mnemonic']:
                raise ValueError(f'Unexpected GNU encoding at {mode}/{i}: {case["asm"]}, {raw.hex()}, {names.get(pos[i])}')
            out.append({**case, 'hex': raw.hex(), 'size': len(raw)})
        return out


def generate():
    positive = []
    for mode in (32, 64): positive.extend(assemble(mode, descriptions(mode)))
    seen = set()
    for case in positive:
        key = (case['mode'], case['hex'])
        if key in seen: raise ValueError(f'Duplicate positive: {case}')
        seen.add(key)
    negative = []
    truncated = set()
    for i, case in enumerate(positive):
        raw = bytes.fromhex(case['hex'])
        key = (case['mode'], raw[:-1].hex())
        if key in seen: raise ValueError('Truncation collides with a positive')
        if key in truncated: continue
        truncated.add(key)
        negative.append({'mode': case['mode'], 'family': case['family'], 'hex': raw[:-1].hex(), 'parent': i})
    return {'version': 1, 'positive': positive, 'negative': negative}


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('--check', action='store_true')
    args = parser.parse_args()
    result = generate()
    rendered = (json.dumps(result, indent=2, ensure_ascii=True) + '\n').encode('utf-8')
    if args.check:
        if not OUTPUT.is_file() or OUTPUT.read_bytes() != rendered: raise ValueError('Modern vector probe not reproduced')
    else: OUTPUT.write_bytes(rendered)
    print(f'Modern vector: {len(result["positive"])} positive, {len(result["negative"])} truncated negative, {len({c["mnemonic"] for c in result["positive"]})} mnemonics')


if __name__ == '__main__': main()
