from __future__ import annotations
import argparse
import hashlib
import json
import re
import subprocess
import tempfile
from pathlib import Path
from verify_decoder_oracle import check as verify_oracle

ROOT = Path(__file__).resolve().parent.parent
TOOLS = ROOT / 'Tools'
GOLD = TOOLS / 'disasm_x86_32_db_golden.json'
NEG = TOOLS / 'disasm_x86_32_db_negative.json'
UNIT = ROOT / 'Tests/DUnitX/NativeAsm.Tests.Disassembler.X86_32_Database.pas'
GEN = TOOLS / 'generate_disasm_db32_fixture.py'
CORPUS = TOOLS / 'decoder_oracle_corpus.tsv'
OLD_SHA = '7a02c78b5c3fec7def7602bb0da893fb69c6fd9f6a23a0b0e15bc8e8fd96100e'


def verify(external: bool) -> None:
    positives = json.loads(GOLD.read_text(encoding='utf-8'))['cases']
    negatives = json.loads(NEG.read_text(encoding='utf-8'))['cases']
    assert len(positives) == 157 and len(negatives) == 13
    assert len({c['mnemonic'] for c in positives}) == 152
    assert {c['database'] for c in positives} == {'SIMD', 'AVX'}
    assert [c['id'] for c in positives] == list(range(157))
    assert [c['id'] for c in negatives] == list(range(13))
    pos_bytes = {bytes.fromhex(c['hex']) for c in positives}
    neg_bytes = {bytes.fromhex(c['hex']) for c in negatives}
    assert len(pos_bytes) == 157 and len(neg_bytes) == 13 and not (pos_bytes & neg_bytes)
    assert all(1 <= len(data) <= 15 for data in pos_bytes | neg_bytes)
    from generate_decoder_oracle_p1_migration import transform
    raw = transform(CORPUS.read_bytes(), reverse=True)
    lines = raw.decode('utf-8').splitlines(keepends=True)[:39385]
    previous = b''.join(s.encode('utf-8') for s in lines if '|x86_32_db|' not in s)
    assert hashlib.sha256(previous).hexdigest() == OLD_SHA
    assert raw.startswith(previous)
    assert verify_oracle()['cases'] == 39753
    assert len([s for s in lines if '|x86_32_db|' in s]) == 170
    assert 'if not TryDecodeDatabase32(Code, BaseAddress, Offset, Info) then SetDataFallback' not in (ROOT / 'Source/NativeAsm.Disassembler.pas').read_text(encoding='utf-8-sig')
    decoder = (ROOT / 'Source/NativeAsm.Disassembler.pas').read_text(encoding='utf-8-sig')
    assert decoder.count('function TryDecodeDatabase32(') == 1
    assert decoder.count('function DecodePrefixes32(') == 1
    assert decoder.count('function CoreForm32Allowed(') == 1
    assert decoder.count('function Parse32RM(') == 2
    assert 'VsibIndex: Boolean = False): Boolean; forward;' in decoder
    assert 'TryDecodeSimd(Code, Bucket[I], Prefix, Map, OpcodePos, C, True)' in decoder
    assert 'TryDecodeAvx(Code, Bucket[I], Vex, C, True, Prefix.Has67, Prefix.Segment)' in decoder
    assert 'TryDecodeCore(Code, Bucket[I], Prefix, Map, OpcodePos, C, True)' in decoder
    assert 'TryDecodeBmi(Code, Bucket[I], Vex, C, True, Prefix.Has67, Prefix.Segment)' in decoder
    entry = decoder.split('if Mode = dm32 then', 1)[1].split('Exit(True);', 3)[-1]
    assert 'not TryDecodeOnly32System(Code, BaseAddress, Offset, Info) and not TryDecodeDatabase32(Code, BaseAddress, Offset, Info)' in decoder
    assert decoder.index('not TryDecodeOnly32System(Code, BaseAddress, Offset, Info)') < decoder.index('not TryDecodeDatabase32(Code, BaseAddress, Offset, Info)')
    tests = UNIT.read_text(encoding='utf-8-sig')
    assert len(re.findall(r'\[Test\] procedure ', tests)) == 13
    assert tests.count('TDUnitX.RegisterTestFixture(TDisassemblerX8632DatabaseTests)') == 1
    assert len(re.findall(r"Check\('([a-f0-9 ]+)', '[a-z0-9]+'\);", tests)) == 157
    assert len(re.findall(r"CheckInvalid\('([a-f0-9 ]+)'\);", tests)) == 13
    assert 'ddbSimd' in tests and 'ddbAvx' in tests
    for file in (ROOT / 'Source/NativeAsm.Disassembler.pas', UNIT, ROOT / 'Tests/NativeAsmDUnitXTests.dpr', ROOT / 'Tests/NativeAsmDUnitXTests.dproj'):
        b = file.read_bytes()
        assert b'\r\n' in b and b'\n' not in b.replace(b'\r\n', b'')
        assert max(map(len, b.splitlines())) <= 1023
    assert 'NativeAsm.Tests.Disassembler.X86_32_Database' in (ROOT / 'Tests/NativeAsmDUnitXTests.dpr').read_text(encoding='utf-8-sig')
    assert 'NativeAsm.Tests.Disassembler.X86_32_Database.pas' in (ROOT / 'Tests/NativeAsmDUnitXTests.dproj').read_text(encoding='utf-8-sig')
    subprocess.run(['python', str(GEN), '--check'], check=True, capture_output=True, text=True)
    if external:
        with tempfile.TemporaryDirectory() as td:
            p = Path(td)
            source = '.intel_syntax noprefix\n.code32\n.text\n' + ''.join(f'case_{i}:\n  {c["asm"]}\n' for i, c in enumerate(positives)) + f'case_{len(positives)}:\n'
            (p / 'check.s').write_text(source, encoding='ascii')
            subprocess.run(['as', '--32', '-o', str(p / 'check.o'), str(p / 'check.s')], check=True, capture_output=True, text=True)
            subprocess.run(['objcopy', '-O', 'binary', '-j', '.text', str(p / 'check.o'), str(p / 'check.bin')], check=True)
            nm = subprocess.check_output(['nm', '-n', str(p / 'check.o')], text=True)
            offsets = {int(i): int(addr, 16) for addr, i in re.findall(r'^([0-9a-f]+)\s+\w\s+case_(\d+)\s*$', nm, re.M)}
            assert len(offsets) == 158
            blob = (p / 'check.bin').read_bytes()
            obj = subprocess.check_output(['objdump', '-d', '-Mintel', '-w', str(p / 'check.o')], text=True)
            found = {int(pos, 16): (bytes.fromhex(data), name) for pos, data, name in re.findall(r'^\s*([0-9a-f]+):\s+((?:[0-9a-f]{2}\s+)+)\s+([a-z][a-z0-9]*)\b', obj, re.M)}
            for i, c in enumerate(positives):
                expected = bytes.fromhex(c['hex'])
                assert blob[offsets[i]:offsets[i+1]] == expected, (i, c)
                assert found.get(offsets[i]) == (expected, c['mnemonic']), (i, c, found.get(offsets[i]))
    print('database32: 157 independent encodings, 152 different mnemonics, 13 negatives, 13 generated DUnitX methods, corpus preservation confirmed; GNU:', external)


if __name__ == '__main__':
    parser = argparse.ArgumentParser()
    parser.add_argument('--external', action='store_true')
    verify(parser.parse_args().external)
