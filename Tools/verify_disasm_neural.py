#!/usr/bin/env python3
import argparse
import json
import re
import subprocess
import tempfile
from collections import Counter
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
GOLDEN = ROOT / 'Tools/disasm_neural_golden.json'
NEGATIVE = ROOT / 'Tools/disasm_neural_negative.json'
TEST = ROOT / 'Tests/DUnitX/NativeAsm.Tests.Disassembler.Neural.pas'
EXPECTED_EXTENSIONS = {'vpdpbusd':'AVX512VNNI','vpdpbusds':'AVX512VNNI','vpdpwssd':'AVX512VNNI','vpdpwssds':'AVX512VNNI','vdpbf16ps':'AVX512BF16','vcvtne2ps2bf16':'AVX512BF16','vcvtneps2bf16':'AVX512BF16','vpmadd52luq':'AVX512IFMA','vpmadd52huq':'AVX512IFMA','vpmultishiftqb':'AVX512VBMI','vpopcntb':'AVX512BITALG','vpopcntw':'AVX512BITALG','vpopcntd':'AVX512VPOPCNTDQ','vpopcntq':'AVX512VPOPCNTDQ','vplzcntd':'AVX512CD','vplzcntq':'AVX512CD','vpshufbitqmb':'AVX512BITALG'}


def static_checks():
    golden = json.loads(GOLDEN.read_text(encoding='utf-8'))['cases']
    negative = json.loads(NEGATIVE.read_text(encoding='utf-8'))['cases']
    assert len(golden) == 583 and len(negative) == 1368
    assert [c['id'] for c in golden] == list(range(len(golden)))
    assert [c['id'] for c in negative] == list(range(len(negative)))
    assert len(set(c['asm'] for c in golden)) == len(golden)
    assert len(set(c['hex'] for c in negative)) == len(negative)
    assert set(c['name'] for c in golden) == set(EXPECTED_EXTENSIONS)
    assert Counter(c['encoding'] for c in golden) == {'EVEX': 543, 'VEX': 40}
    assert sum(len(bytes.fromhex(c['hex'])) for c in golden) == 4364
    assert all(0 < len(bytes.fromhex(c['hex'])) <= 15 for c in golden)
    fixture = TEST.read_text(encoding='utf-8-sig')
    positive = re.findall(r"Check\('([0-9a-f ]+)', '([a-z0-9]+)', '([A-Z0-9]+)'\);", fixture)
    bad = re.findall(r"CheckInvalid\('([0-9a-f ]+)'\);", fixture)
    expected = [(c['hex'], c['name'], 'AVXVNNI' if c['encoding'] == 'VEX' else EXPECTED_EXTENSIONS[c['name']]) for c in golden]
    assert positive == expected
    assert bad == [c['hex'] for c in negative]
    assert fixture.count('[Test] procedure ') == 49
    subprocess.run(['python3',str(ROOT/'Tools/generate_disasm_neural_negative_fixture.py'),'--check'],check=True,capture_output=True,text=True)
    assert fixture.count('CheckOperands(') == 21
    assert fixture.count('TNativeAsmDisassembler.DecodeAll(') == 1
    for filename, count in [('Tests/NativeAsmDUnitXTests.dpr', 2), ('Tests/NativeAsmDUnitXTests.dproj', 1)]:
        assert (ROOT / filename).read_text(encoding='utf-8-sig').count('NativeAsm.Tests.Disassembler.Neural') == count
    decoder = (ROOT / 'Source/NativeAsm.Disassembler.pas').read_text(encoding='utf-8-sig')
    assert decoder.count('function TryDecodeOnlyNeural(') == 1
    assert decoder.count('Result := TryDecodeOnlyNeural(Code, BaseAddress, Offset, Info)') == 1
    for name in ('TryDecodeOnlyAMD', 'TryDecodeOnlyCET', 'TryDecodeOnlyX87', 'TryDecodeOnlyVex', 'TryDecodeOnlyExtended'):
        assert name in decoder
    for name in ('verify_disasm_isa.py','verify_disasm_x87_cet.py','verify_disasm_amd_legacy.py'):
        assert (ROOT / 'Tools' / name).exists()
    print(f'static: 583 positive (4364 bytes), 1368 negative, 17 mnemonics, 49 test methods, existing verifiers preserved')
    return golden


def external_checks(golden, tool):
    with tempfile.TemporaryDirectory() as td:
        path = Path(td)
        assembly = '.intel_syntax noprefix\n.text\n' + ''.join(f'case_{i}:\n  {c["asm"]}\n' for i,c in enumerate(golden)) + f'case_{len(golden)}:\n'
        source = path / 'oracle.s'
        source.write_text(assembly, encoding='ascii')
        command = ['as','--64'] if tool == 'gas' else ['clang','-c','-x','assembler']
        subprocess.run(command + ['-o',str(path/'oracle.o'),str(source)],capture_output=True,check=True)
        subprocess.run(['objcopy','-O','binary','-j','.text',str(path/'oracle.o'),str(path/'oracle.bin')],capture_output=True,check=True)
        symbols = subprocess.run(['nm','-n',str(path/'oracle.o')],capture_output=True,text=True,check=True).stdout
        offsets = {int(i):int(a,16) for a,i in re.findall(r'^([0-9a-f]+)\s+\w\s+case_(\d+)\s*$',symbols,re.M)}
        data = (path/'oracle.bin').read_bytes()
        assert len(offsets) == len(golden)+1 and len(data) == 4364
        for i,c in enumerate(golden):
            assert data[offsets[i]:offsets[i+1]] == bytes.fromhex(c['hex']),(tool,i,c['asm'])
        print(f'{tool}: {len(golden)}/{len(golden)}, {len(data)} bytes')


if __name__ == '__main__':
    parser=argparse.ArgumentParser()
    parser.add_argument('--external',action='store_true')
    args=parser.parse_args()
    golden=static_checks()
    if args.external:
        external_checks(golden,'gas')
        external_checks(golden,'clang')
