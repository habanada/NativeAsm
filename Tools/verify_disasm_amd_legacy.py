#!/usr/bin/env python3
import argparse
import json
import re
import subprocess
import tempfile
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
GOLDEN = ROOT / 'Tools/disasm_amd_legacy_golden.json'
NEGATIVE = ROOT / 'Tools/disasm_amd_legacy_negative.json'
UNIT = ROOT / 'Tests/DUnitX/NativeAsm.Tests.Disassembler.AmdLegacy.pas'


def check_static():
    golden = json.loads(GOLDEN.read_text(encoding='utf-8'))['cases']
    negative = json.loads(NEGATIVE.read_text(encoding='utf-8'))['cases']
    assert len(golden) == 407 and len(negative) == 127
    assert [x['id'] for x in golden] == list(range(len(golden)))
    assert [x['id'] for x in negative] == list(range(len(negative)))
    assert len({x['asm'] for x in golden}) == len(golden)
    assert len({x['hex'] for x in negative}) == len(negative)
    assert len({x['name'] for x in golden}) == 72
    assert sum(x['group'] == '3DNow' for x in golden) == 147
    assert sum(x['group'].startswith('XOP') for x in golden) == 260
    code = UNIT.read_text(encoding='utf-8-sig')
    positive = re.findall(r"Check\('([0-9a-f ]+)', '([a-z0-9]+)', '(Core|DecodeOnly)'\);", code)
    rejects = re.findall(r"CheckInvalid\('([0-9a-f ]+)'\);", code)
    assert len(positive) == 407 and len(rejects) == 127
    ordered = [x for group in ['3DNow', 'XOP2', 'XOP4', 'XOPi', 'XOPv', 'XOPfrcz'] for x in golden if x['group'] == group]
    assert positive == [(x['hex'], x['name'], x['database']) for x in ordered]
    assert rejects == [x['hex'] for x in negative]
    assert code.count('[Test] procedure ') == 20
    assert sum(x['database'] == 'Core' for x in golden) == 1
    for name in ['Tests/NativeAsmDUnitXTests.dpr', 'Tests/NativeAsmDUnitXTests.dproj']:
        text = (ROOT / name).read_text(encoding='utf-8-sig')
        assert text.count('NativeAsm.Tests.Disassembler.AmdLegacy') == 2 if name.endswith('.dpr') else text.count('NativeAsm.Tests.Disassembler.AmdLegacy') == 1
        assert 'NativeAsm.Tests.Disassembler.LegacyModern' in text
        assert 'NativeAsm.Tests.Disassembler.Isa' in text
    decoder = (ROOT / 'Source/NativeAsm.Disassembler.pas').read_text(encoding='utf-8-sig')
    assert decoder.count('function TryDecodeOnlyAMD(') == 1
    assert decoder.count('Result := TryDecodeOnlyAMD(Code, BaseAddress, Offset, Info)') == 1
    assert 'TryDecodeOnlyCET' in decoder and 'TryDecodeOnlyX87' in decoder
    print(f'static: {len(golden)} positive, {len(negative)} negative, 20 methods, 72 mnemonics, project integration')
    return golden


def check_assembler(golden, tool):
    with tempfile.TemporaryDirectory() as temp:
        path = Path(temp)
        source = '.intel_syntax noprefix\n.text\n' + ''.join(f'case_{i}:\n  {case["asm"]}\n' for i, case in enumerate(golden)) + f'case_{len(golden)}:\n'
        (path / 'cases.s').write_text(source, encoding='ascii')
        command = ['as', '--64'] if tool == 'gas' else ['clang', '-c', '-x', 'assembler']
        subprocess.run(command + ['-o', str(path / 'cases.o'), str(path / 'cases.s')], check=True, capture_output=True)
        subprocess.run(['objcopy', '-O', 'binary', '--only-section=.text', str(path / 'cases.o'), str(path / 'cases.bin')], check=True, capture_output=True)
        symbols = subprocess.run(['nm', '-n', str(path / 'cases.o')], check=True, capture_output=True, text=True).stdout
        offsets = {int(i): int(addr, 16) for addr, i in re.findall(r'^([0-9a-f]+)\s+\w\s+case_(\d+)\s*$', symbols, re.M)}
        blob = (path / 'cases.bin').read_bytes()
        assert len(offsets) == len(golden) + 1
        for i, case in enumerate(golden):
            assert blob[offsets[i]:offsets[i + 1]] == bytes.fromhex(case['hex']), (tool, i, case['asm'])
        print(f'{tool}: {len(golden)}/{len(golden)} identical encodings, {len(blob)} bytes')


if __name__ == '__main__':
    parser = argparse.ArgumentParser()
    parser.add_argument('--external', action='store_true')
    args = parser.parse_args()
    golden = check_static()
    if args.external:
        check_assembler(golden, 'gas')
        check_assembler(golden, 'clang')
