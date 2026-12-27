#!/usr/bin/env python3
import argparse
import json
import re
import subprocess
import tempfile
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
GOLDEN = ROOT / 'Tools/disasm_x87_cet_golden.json'
NEGATIVE = ROOT / 'Tools/disasm_x87_cet_negative.json'
UNIT = ROOT / 'Tests/DUnitX/NativeAsm.Tests.Disassembler.LegacyModern.pas'


def check_static():
    golden = json.loads(GOLDEN.read_text(encoding='utf-8'))['cases']
    negative = json.loads(NEGATIVE.read_text(encoding='utf-8'))['cases']
    assert len(golden) == 448 and len(negative) == 151
    assert sum(c['group'] == 'x87' for c in golden) == 389
    assert sum(c['group'] == 'CET-SS' for c in golden) == 58 and sum(c['group'] == 'PTWRITE' for c in golden) == 1
    assert [c['id'] for c in golden] == list(range(448))
    assert [c['id'] for c in negative] == list(range(151))
    assert len({c['asm'] for c in golden}) == 448
    assert len({c['hex'] for c in negative}) == 151
    unit = UNIT.read_text(encoding='utf-8-sig')
    positives = re.findall(r"Check\('([0-9a-f ]+)', '([a-z0-9]+)', '(x87|CET-SS|PTWRITE)'\);", unit)
    negatives = re.findall(r"CheckInvalid\('([0-9a-f ]+)'\);", unit)
    assert len(positives) == 448 + 24 and len(negatives) == 151 + 4
    for ref, case in zip(positives[:448], golden):
        assert ref == (case['hex'], case['name'], case['group']), case['id']
        assert len(bytes.fromhex(case['hex'])) <= 15
        assert case['asm'].split()[0].lower() == case['name']
    assert negatives[:151] == [case['hex'] for case in negative]
    assert unit.count('[Test] procedure ') == 16
    for mem_size in ('m14byte ptr ', 'm28byte ptr ', 'm94byte ptr ', 'm108byte ptr '):
        assert unit.count(mem_size) >= 6
    assert set(negatives[151:]) == {'66 d8 c1', '66 d9 e8', '66 dd d9', '66 db 28'}
    for name in ['Tests/NativeAsmDUnitXTests.dpr', 'Tests/NativeAsmDUnitXTests.dproj']:
        source = (ROOT / name).read_text(encoding='utf-8-sig')
        assert 'NativeAsm.Tests.Disassembler.Isa' in source
        assert 'NativeAsm.Tests.Disassembler.LegacyModern' in source
    decoder = (ROOT / 'Source/NativeAsm.Disassembler.pas').read_text(encoding='utf-8-sig')
    for text in ['TryDecodeOnlyX87', 'TryDecodeOnlyCET', "'x87'", "'CET-SS'", 'TryDecodeOnlyVex', 'TryDecodeOnlyExtended']:
        assert text in decoder
    assert 'Tools/disasm_isa_golden.json' not in [c['asm'] for c in golden]
    print(f'static: {len(golden)} positive, {len(negative)} negative, 16 test methods, project references intact')
    return golden


def check_assembler(golden, name):
    with tempfile.TemporaryDirectory() as temporary:
        path = Path(temporary)
        source = '.intel_syntax noprefix\n.text\nx87_cet_cases:\n'
        for i, case in enumerate(golden):
            source += f'case_{i}:\n  {case["asm"]}\n'
        source += f'case_{len(golden)}:\n'
        (path / 'cases.s').write_text(source, encoding='ascii')
        if name == 'gas':
            compiler = ['as', '--64', '-o', str(path / 'cases.o'), str(path / 'cases.s')]
        else:
            compiler = ['clang', '-c', '-x', 'assembler', '-o', str(path / 'cases.o'), str(path / 'cases.s')]
        subprocess.run(compiler, check=True, capture_output=True, text=True)
        subprocess.run(['objcopy', '-O', 'binary', '--only-section=.text', str(path / 'cases.o'), str(path / 'cases.bin')], check=True)
        symbols = subprocess.run(['nm', '-n', str(path / 'cases.o')], check=True, capture_output=True, text=True).stdout
        offsets = {int(i): int(address, 16) for address, i in re.findall(r'^([0-9a-f]+)\s+\w\s+case_(\d+)\s*$', symbols, re.M)}
        blob = (path / 'cases.bin').read_bytes()
        assert len(offsets) == len(golden) + 1
        for i, case in enumerate(golden):
            assert blob[offsets[i]:offsets[i + 1]] == bytes.fromhex(case['hex']), (name, i, case['asm'])
        print(f'{name}: {len(golden)} byte-identical encodings, {len(blob)} bytes')


if __name__ == '__main__':
    args = argparse.ArgumentParser()
    args.add_argument('--external', action='store_true')
    settings = args.parse_args()
    cases = check_static()
    if settings.external:
        check_assembler(cases, 'gas')
        check_assembler(cases, 'clang')
