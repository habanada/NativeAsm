#!/usr/bin/env python3
import argparse
import json
import re
import subprocess
import tempfile
from collections import Counter
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
GOLDEN = ROOT / 'Tools/disasm_fp16_rounding_golden.json'
NEGATIVE = ROOT / 'Tools/disasm_fp16_rounding_negative.json'
FIXTURE = ROOT / 'Tests/DUnitX/NativeAsm.Tests.Disassembler.FP16Rounding.pas'


def static_checks():
    positive = json.loads(GOLDEN.read_text(encoding='utf-8'))['cases']
    negative = json.loads(NEGATIVE.read_text(encoding='utf-8'))['cases']
    assert len(positive) == 296 and len(negative) == 692
    assert [c['id'] for c in positive] == list(range(len(positive)))
    assert [c['id'] for c in negative] == list(range(len(negative)))
    assert len({c['hex'] for c in positive}) == len(positive)
    assert len({c['hex'] for c in negative}) == len(negative)
    assert all(5 <= len(bytes.fromhex(c['hex'])) <= 15 for c in positive)
    assert all(4 <= len(bytes.fromhex(c['hex'])) <= 15 for c in negative)
    assert set(c['group'] for c in positive) == {'round', 'sae', 'high'}
    assert set(c['family'] for c in positive) == {'fp16', 'fp16_conversion', 'fp16_scalar'}
    assert Counter(c['family'] for c in positive) == {'fp16': 203, 'fp16_conversion': 61, 'fp16_scalar': 32}
    assert Counter(c['reason'] for c in negative) == {'zeroing_without_mask': 296, 'truncated': 296, 'll3_without_b': 62, 'scalar_memory_b': 31, 'forbidden_sae': 7}
    assert len(set(c['name'] for c in positive)) == 90
    for c in positive:
        assert c['hex'].startswith('62 ')
        assert '{sae}' in c['asm'] or any(x in c['asm'] for x in ('{rn-sae}', '{rd-sae}', '{ru-sae}', '{rz-sae}'))
        assert c['asm'].split()[0] == c['name']
        assert int(c['hex'].split()[3], 16) & 0x10
    fixture = FIXTURE.read_text(encoding='utf-8-sig')
    assert re.findall(r"  Check\('([0-9a-f ]+)', '([a-z0-9]+)'\);", fixture) == [(c['hex'], c['name']) for c in positive]
    assert re.findall(r"  CheckInvalid\('([0-9a-f ]+)'\);", fixture) == [c['hex'] for c in negative]
    assert len(re.findall(r"  CheckOperands\('([0-9a-f ]+)', '([^']+)'\);", fixture)) == 20
    assert fixture.count('[Test] procedure ') == 44
    assert fixture.count('TNativeAsmDisassembler.DecodeOne(') == 3
    for path, count in [('Tests/NativeAsmDUnitXTests.dpr', 2), ('Tests/NativeAsmDUnitXTests.dproj', 1)]:
        assert (ROOT / path).read_text(encoding='utf-8-sig').count('NativeAsm.Tests.Disassembler.FP16Rounding') == count
    source = (ROOT / 'Source/NativeAsm.Disassembler.pas').read_text(encoding='utf-8-sig')
    assert source.count('function FP16RoundingSuffix(') == 1
    assert source.count('FP16RoundingSuffix(Evex.LL, RoundKind = 2)') == 3
    assert source.count('function TryDecodeOnlyFP16Scalar(') == 1
    assert source.count('function TryDecodeOnlyFP16Convert(') == 1
    assert source.count('function TryDecodeOnlyFP16(') == 1
    assert 'if Evex.BBit and (not RM.IsRegister or (RoundKind = 0)) then Exit;' in source
    assert 'if Evex.BBit and RM.IsRegister and (RoundKind = 0) then Exit;' in source
    assert source.count('and not (Evex.BBit and RM.IsRegister and (RoundKind <> 0)) then Exit;') == 5
    for family in ('isa', 'x87_cet', 'amd_legacy', 'neural', 'fp16', 'fp16_conversion', 'fp16_scalar'):
        assert (ROOT / f'Tools/verify_disasm_{family}.py').is_file()
    print(f'static: {len(positive)} positive, {len(negative)} negative, {len(set(c["name"] for c in positive))} mnemonics, 44 DUnitX methods')
    return positive, negative


def external_checks(cases, assembler):
    subset = cases if assembler == 'gas' else [c for c in cases if c['name'] not in ('vcvtsi2sh', 'vcvtusi2sh')]
    with tempfile.TemporaryDirectory() as td:
        d = Path(td)
        src = d / 'rounding.s'
        src.write_text('.intel_syntax noprefix\n.text\n' + ''.join(f'case_{i}:\n  {c["asm"]}\n' for i, c in enumerate(subset)) + f'case_{len(subset)}:\n', encoding='ascii')
        command = ['as', '--64'] if assembler == 'gas' else ['clang', '-c', '-x', 'assembler']
        subprocess.run(command + ['-o', str(d / 'rounding.o'), str(src)], check=True, capture_output=True)
        subprocess.run(['objcopy', '-O', 'binary', '-j', '.text', str(d / 'rounding.o'), str(d / 'rounding.bin')], check=True, capture_output=True)
        symbols = subprocess.run(['nm', '-n', str(d / 'rounding.o')], check=True, capture_output=True, text=True).stdout
        addresses = {int(i): int(a, 16) for a, i in re.findall(r'^([0-9a-f]+)\s+\w\s+case_(\d+)\s*$', symbols, re.M)}
        binary = (d / 'rounding.bin').read_bytes()
        assert len(addresses) == len(subset) + 1
        for i, c in enumerate(subset):
            assert binary[addresses[i]:addresses[i+1]] == bytes.fromhex(c['hex']), (assembler, i, c['asm'])
        print(f'{assembler}: {len(subset)}/{len(subset)}, {len(binary)} bytes')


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
