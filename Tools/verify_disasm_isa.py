#!/usr/bin/env python3
import argparse
import json
import re
import subprocess
import tempfile
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
GOLDEN = ROOT / 'Tools/disasm_isa_golden.json'
NEGATIVE = ROOT / 'Tools/disasm_isa_negative.json'
UNIT = ROOT / 'Tests/DUnitX/NativeAsm.Tests.Disassembler.Isa.pas'


def check_static():
    golden = json.loads(GOLDEN.read_text(encoding='utf-8'))['cases']
    negative = json.loads(NEGATIVE.read_text(encoding='utf-8'))['cases']
    assert len(golden) == 242 and len(negative) == 43
    assert next(x["hex"] for x in negative if x["name"] == "rdrand_rep_lock_invalid") == "f0 f3 0f c7 f0"
    code = UNIT.read_text(encoding='utf-8-sig')
    p = re.findall(r"Check\('([0-9a-f ]+)', '([a-z0-9]+)', ddb(\w+), (\d+)\);", code)
    n = re.findall(r"CheckInvalid\('([0-9a-f ]+)'\);", code)
    assert len(p) == 242 and len(n) == 43
    for a, b in zip(p, golden):
        h, mnemonic, database, size = a
        assert h == b['hex'] and mnemonic == b['mnemonic'] and database == b['database']
        assert int(size) == len(bytes.fromhex(h))
        assert b['asm'].split()[0].lower() == mnemonic
    assert sorted(n) == sorted(x['hex'] for x in negative)
    assert len(set(x['name'] for x in golden)) == len(golden)
    assert len(set(x['name'] for x in negative)) == len(negative)
    sources = [ROOT / 'Tests/NativeAsmDUnitXTests.dpr', ROOT / 'Tests/NativeAsmDUnitXTests.dproj']
    for src in sources:
        text = src.read_text(encoding='utf-8-sig')
        assert 'NativeAsm.Tests.Disassembler.Extended' in text
        assert 'NativeAsm.Tests.Disassembler.Isa' in text
    print(f'static: {len(golden)} positive, {len(negative)} negative, {code.count("[Test] procedure")} test methods')
    return golden


def check_assembler(golden, command):
    with tempfile.TemporaryDirectory() as temp:
        path = Path(temp)
        source = '.intel_syntax noprefix\n.text\nisa_cases:\n'
        for i, case in enumerate(golden):
            source += f'case_{i}:\n  {case["asm"]}\n'
        source += f'case_{len(golden)}:\n'
        (path / 'cases.s').write_text(source, encoding='ascii')
        if command == 'gas':
            compiler = ['as', '--64', '-o', str(path / 'cases.o'), str(path / 'cases.s')]
        else:
            compiler = ['clang', '-c', '-x', 'assembler', '-o', str(path / 'cases.o'), str(path / 'cases.s')]
        subprocess.run(compiler, check=True, capture_output=True, text=True)
        subprocess.run(['objcopy', '-O', 'binary', '--only-section=.text', str(path / 'cases.o'), str(path / 'cases.bin')], check=True)
        nm = subprocess.run(['nm', '-n', str(path / 'cases.o')], check=True, capture_output=True, text=True).stdout
        offsets = {int(i): int(addr, 16) for addr, i in re.findall(r'^([0-9a-f]+)\s+\w\s+case_(\d+)\s*$', nm, re.M)}
        blob = (path / 'cases.bin').read_bytes()
        assert len(offsets) == len(golden) + 1
        for i, case in enumerate(golden):
            assert blob[offsets[i]:offsets[i + 1]] == bytes.fromhex(case['hex']), (command, i, case['name'])
        print(f'{command}: {len(golden)} identical encodings, {len(blob)} bytes')


if __name__ == '__main__':
    parser = argparse.ArgumentParser()
    parser.add_argument('--external', action='store_true')
    args = parser.parse_args()
    cases = check_static()
    if args.external:
        check_assembler(cases, 'gas')
        check_assembler(cases, 'clang')
