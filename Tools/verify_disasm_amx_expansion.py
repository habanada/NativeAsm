#!/usr/bin/env python3
import argparse
import json
import re
import subprocess
import tempfile
from collections import Counter
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
GOLDEN = ROOT / 'Tools/disasm_amx_expansion_golden.json'
NEGATIVE = ROOT / 'Tools/disasm_amx_expansion_negative.json'
FIXTURE = ROOT / 'Tests/DUnitX/NativeAsm.Tests.Disassembler.AMXExpansion.pas'
FAMILIES = {'AMX-COMPLEX': 64, 'AMX-FP8': 128, 'AMX-MOVRS': 192, 'AMX-AVX512': 384}


def static_checks():
    positive = json.loads(GOLDEN.read_text(encoding='utf-8'))['cases']
    negative = json.loads(NEGATIVE.read_text(encoding='utf-8'))['cases']
    assert len(positive) == 768 and len(negative) == 3919
    assert [c['id'] for c in positive] == list(range(len(positive)))
    assert [c['id'] for c in negative] == list(range(len(negative)))
    assert Counter(c['family'] for c in positive) == FAMILIES
    assert len(set(c['name'] for c in positive)) == 14
    assert len({c['hex'] for c in positive}) == len(positive)
    assert len({c['hex'] for c in negative}) == len(negative)
    assert not {c['hex'] for c in positive}.intersection(c['hex'] for c in negative)
    assert all(5 <= len(bytes.fromhex(c['hex'])) <= 15 for c in positive)
    assert all(4 <= len(bytes.fromhex(c['hex'])) <= 15 for c in negative)
    assert set(c['kind'] for c in positive) == {'vexreg', 'vexmem', 'evexreg', 'eveximm'}
    assert all(c['extension'] == c['family'] for c in positive)
    assert all(c['asm'].split()[0].lower() == c['name'] or c['asm'].startswith('addr32 ' + c['name']) for c in positive)
    assert all(0 <= c['source_id'] < len(positive) for c in negative)
    assert set(c['reason'] for c in negative) >= {'W1', 'L1', 'R_extension', 'LL0', 'LL1', 'LL3', 'mask1', 'zeroing', 'bbit', 'V4', 'tile_high', 'truncated', 'missing_sib'}
    fixture = FIXTURE.read_text(encoding='utf-8-sig')
    assert re.findall(r"  Check\('([0-9a-f ]+)', '([a-z0-9]+)', '([A-Z0-9-]+)'\);", fixture) == [(c['hex'], c['name'], c['extension']) for c in positive]
    assert re.findall(r"  CheckInvalid\('([0-9a-f ]+)'\);", fixture) == [c['hex'] for c in negative]
    assert len(re.findall(r"  CheckOperands\('([0-9a-f ]+)', '([^']+)'\);", fixture)) == 52
    assert fixture.count('[Test] procedure ') == 197
    assert fixture.count('TNativeAsmDisassembler.DecodeOne(') == 3
    assert fixture.count('TDUnitX.RegisterTestFixture(TDisassemblerAMXExpansionTests)') == 1
    for path, count in [('Tests/NativeAsmDUnitXTests.dpr', 2), ('Tests/NativeAsmDUnitXTests.dproj', 1)]:
        assert (ROOT / path).read_text(encoding='utf-8-sig').count('NativeAsm.Tests.Disassembler.AMXExpansion') == count
    source = (ROOT / 'Source/NativeAsm.Disassembler.pas').read_text(encoding='utf-8-sig')
    assert source.count('function TryDecodeOnlyAMXRow(') == 1
    assert source.count('Result := TryDecodeOnlyAMXRow(') == 1
    row = source.split('function TryDecodeOnlyAMXRow(', 1)[1].split('function TryDecodeOnlyNeural(', 1)[0]
    dispatch = row.split('if Evex.Map = 2 then', 1)[1].split("if Name = '' then Exit;", 1)[0]
    map2, map3 = dispatch.split('\n  else\n  begin', 1)
    actual = {}
    for opcode_map, block in ((2, map2), (3, map3)):
        for opcode, body in re.findall(r'\$([0-9A-Fa-f]{2}):\s*case Evex.PP of\s*(.*?)\s*end;', block, re.S):
            for pp, mnemonic in re.findall(r"(\d): Name := '([a-z0-9]+)';", body):
                actual[(opcode_map, int(pp), int(opcode, 16))] = mnemonic
    expected = {(bytes.fromhex(c['hex'])[1] & 7, bytes.fromhex(c['hex'])[2] & 3, bytes.fromhex(c['hex'])[4]): c['name'] for c in positive if c['family'] == 'AMX-AVX512'}
    assert len(expected) == 12 and actual == expected, (actual, expected)
    assert 'if not (Vex.Map in [1, 2, 3, 5]) then Exit;' in source
    assert 'if Vex.Map in [1, 2, 3] then' in source
    assert all(f"Name := '{name}'" in source for name in set(c['name'] for c in positive))
    for family in ('isa', 'x87_cet', 'amd_legacy', 'neural', 'fp16', 'fp16_conversion', 'fp16_scalar', 'fp16_rounding'):
        assert (ROOT / f'Tools/verify_disasm_{family}.py').is_file()
    print(f'static: {len(positive)} positive, {len(negative)} negative, {len(set(c["name"] for c in positive))} mnemonics, 197 DUnitX methods')
    return positive, negative


def external_checks(cases, assembler):
    subset = cases if assembler == 'gas' else [c for c in cases if c['family'] == 'AMX-COMPLEX']
    with tempfile.TemporaryDirectory() as td:
        d = Path(td)
        source = '.intel_syntax noprefix\n.text\n' + ''.join(f'case_{i}:\n  {c["asm"]}\n' for i, c in enumerate(subset)) + f'case_{len(subset)}:\n'
        (d / 'amx.s').write_text(source, encoding='ascii')
        cmd = ['as', '--64'] if assembler == 'gas' else ['clang', '-c', '-x', 'assembler']
        subprocess.run(cmd + ['-o', str(d / 'amx.o'), str(d / 'amx.s')], capture_output=True, check=True)
        subprocess.run(['objcopy', '-O', 'binary', '-j', '.text', str(d / 'amx.o'), str(d / 'amx.bin')], capture_output=True, check=True)
        symbols = subprocess.run(['nm', '-n', str(d / 'amx.o')], capture_output=True, text=True, check=True).stdout
        positions = {int(i): int(a, 16) for a, i in re.findall(r'^([0-9a-f]+)\s+\w\s+case_(\d+)\s*$', symbols, re.M)}
        data = (d / 'amx.bin').read_bytes()
        assert len(positions) == len(subset) + 1
        for i, c in enumerate(subset):
            assert data[positions[i]:positions[i + 1]] == bytes.fromhex(c['hex']), (assembler, i, c['asm'])
        if assembler == 'gas':
            listing = subprocess.run(['objdump', '-w', '-d', '-Mintel', str(d / 'amx.o')], check=True, capture_output=True, text=True).stdout
            decoded = {}
            for line in listing.splitlines():
                match = re.match(r'^\s*([0-9a-f]+):\s+(?:[0-9a-f]{2}\s+)+([a-z0-9]+)\b', line)
                if match:
                    decoded[int(match.group(1), 16)] = match.group(2)
            assert len(decoded) == len(subset), (len(decoded), len(subset))
            for i, c in enumerate(subset):
                assert decoded[positions[i]] == c['name'], (i, c['name'], decoded.get(positions[i]))
            print(f'objdump: {len(subset)}/{len(subset)} mnemonics')
        print(f'{assembler}: {len(subset)}/{len(subset)}, {len(data)} bytes')


def decoder_checks(positive, negative, executable):
    with tempfile.TemporaryDirectory() as td:
        d = Path(td)
        for group, cases in [('positive', positive), ('negative', negative)]:
            path = d / f'{group}.hex'
            path.write_text('\n'.join(c['hex'] for c in cases) + '\n', encoding='ascii')
            output = subprocess.run([str(executable), str(path)], check=True, text=True, capture_output=True).stdout.splitlines()
            assert len(output) == len(cases), (group, len(output), len(cases))
            for i, (case, line) in enumerate(zip(cases, output)):
                fields = line.split('|')
                if group == 'positive':
                    ok = (int(fields[1]), fields[2], fields[4], fields[5], fields[6]) == (len(bytes.fromhex(case['hex'])), case['name'], 'DecodeOnly', '0', '-1')
                else:
                    ok = (fields[1], fields[2], fields[4], fields[5], fields[6]) == ('1', 'db', 'Data', '1', '-1')
                assert ok, (group, i, line)
            print(f'decoder: {len(cases)}/{len(cases)} {group}')


if __name__ == '__main__':
    parser = argparse.ArgumentParser()
    parser.add_argument('--external', action='store_true')
    parser.add_argument('--decoder-exe', type=Path)
    args = parser.parse_args()
    gold, neg = static_checks()
    if args.external:
        external_checks(gold, 'gas')
        external_checks(gold, 'clang')
    if args.decoder_exe:
        decoder_checks(gold, neg, args.decoder_exe)
