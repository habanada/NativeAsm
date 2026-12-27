#!/usr/bin/env python3
import argparse
import json
import re
import subprocess
import tempfile
from collections import Counter
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
GOLDEN = ROOT / 'Tools/disasm_fp16_golden.json'
NEGATIVE = ROOT / 'Tools/disasm_fp16_negative.json'
TEST = ROOT / 'Tests/DUnitX/NativeAsm.Tests.Disassembler.FP16.pas'


def static_checks():
    gold = json.loads(GOLDEN.read_text(encoding='utf-8'))['cases']
    neg = json.loads(NEGATIVE.read_text(encoding='utf-8'))['cases']
    assert len(gold) == 1350 and len(neg) == 2529
    assert len(set(c['name'] for c in gold)) == 60
    assert [c['id'] for c in gold] == list(range(len(gold)))
    assert [c['id'] for c in neg] == list(range(len(neg)))
    assert len(set(c['asm'] for c in gold)) == len(gold)
    assert len(set(c['hex'] for c in neg)) == len(neg)
    assert sum(len(bytes.fromhex(c['hex'])) for c in gold) == 10126
    assert all(0 < len(bytes.fromhex(c['hex'])) <= 15 for c in gold)
    assert set(c['group'] for c in gold) == {'three','unary','unaryimm','scalar','scalarimm','wide','narrow'}
    assert set(c['reason'] for c in neg) == {'evex_p0_reserved','evex_p1_reserved','wrong_w','reserved_ll','zero_mask0','truncated','unary_vvvv'}
    fixture = TEST.read_text(encoding='utf-8-sig')
    positive = re.findall(r"  Check\('([0-9a-f ]+)', '([a-z0-9]+)'\);", fixture)
    bad = re.findall(r"  CheckInvalid\('([0-9a-f ]+)'\);", fixture)
    assert positive == [(c['hex'], c['name']) for c in gold]
    assert bad == [c['hex'] for c in neg]
    assert fixture.count('[Test] procedure ') == 98
    assert fixture.count('  CheckOperands(') == 23
    assert fixture.count('TNativeAsmDisassembler.DecodeAll(') == 1
    for path, count in [('Tests/NativeAsmDUnitXTests.dpr', 2),('Tests/NativeAsmDUnitXTests.dproj', 1)]:
        assert len(re.findall(r'NativeAsm\.Tests\.Disassembler\.FP16(?![A-Za-z0-9_])', (ROOT / path).read_text(encoding='utf-8-sig'))) == count
    decoder = (ROOT / 'Source/NativeAsm.Disassembler.pas').read_text(encoding='utf-8-sig')
    assert decoder.count('function TryDecodeOnlyFP16(') == 1
    assert decoder.count('Result := TryDecodeOnlyFP16(Code, BaseAddress, Offset, Info)') == 1
    assert 'Evex.Map in [1, 2, 3, 5, 6]' in decoder
    assert 'Evex.Map in [1, 2, 3] then Bucket := GEvexDecodeIndex' in decoder
    for name in ('TryDecodeOnlyNeural','TryDecodeOnlyAMD','TryDecodeOnlyCET','TryDecodeOnlyX87','TryDecodeOnlyVex','TryDecodeOnlyExtended'):
        assert name in decoder
    for family in ('isa', 'x87_cet', 'amd_legacy', 'neural'):
        assert (ROOT / f'Tools/verify_disasm_{family}.py').is_file()
        assert (ROOT / f'Tools/disasm_{family}_golden.json').is_file()
        assert (ROOT / f'Tools/disasm_{family}_negative.json').is_file()
    print(f'static: {len(gold)} goldens (10126 bytes), {len(neg)} negative, 60 mnemonics, 98 new test methods')
    return gold, neg


def external_checks(gold, assembler):
    with tempfile.TemporaryDirectory() as td:
        d = Path(td)
        source = d / 'reference.s'
        source.write_text('.intel_syntax noprefix\n.text\n' + ''.join(f'case_{i}:\n  {c["asm"]}\n' for i,c in enumerate(gold)) + f'case_{len(gold)}:\n', encoding='ascii')
        cmd = ['as','--64'] if assembler == 'gas' else ['clang','-c','-x','assembler']
        subprocess.run(cmd + ['-o',str(d/'ref.o'),str(source)], check=True, capture_output=True)
        subprocess.run(['objcopy','-O','binary','-j','.text',str(d/'ref.o'),str(d/'ref.bin')],check=True,capture_output=True)
        symbols = subprocess.run(['nm','-n',str(d/'ref.o')],check=True,capture_output=True,text=True).stdout
        offsets = {int(i):int(a,16) for a,i in re.findall(r'^([0-9a-f]+)\s+\w\s+case_(\d+)\s*$',symbols,re.M)}
        data = (d/'ref.bin').read_bytes()
        assert len(offsets) == len(gold)+1 and len(data) == 10126
        for i,c in enumerate(gold):
            assert data[offsets[i]:offsets[i+1]] == bytes.fromhex(c['hex']),(assembler,i,c['asm'])
        print(f'{assembler}: {len(gold)}/{len(gold)}, {len(data)} bytes')


def decoder_checks(gold, neg, executable):
    with tempfile.TemporaryDirectory() as td:
        d = Path(td)
        for kind, cases in [('positive',gold),('negative',neg)]:
            source = d / f'{kind}.hex'
            source.write_text('\n'.join(c['hex'] for c in cases)+'\n',encoding='ascii')
            run = subprocess.run([str(executable),str(source)],check=True,capture_output=True,text=True)
            lines = run.stdout.splitlines()
            assert len(lines) == len(cases)
            for i,(c,line) in enumerate(zip(cases,lines)):
                fields = line.split('|')
                if kind == 'positive':
                    assert (int(fields[1]),fields[2],fields[4],fields[5],fields[6]) == (len(bytes.fromhex(c['hex'])),c['name'],'DecodeOnly','0','-1'),(i,line)
                else:
                    assert (fields[1],fields[2],fields[4],fields[5],fields[6]) == ('1','db','Data','1','-1'),(i,line)
            print(f'decoder: {len(cases)}/{len(cases)} {kind}')


if __name__ == '__main__':
    parser = argparse.ArgumentParser()
    parser.add_argument('--external',action='store_true')
    parser.add_argument('--decoder-exe',type=Path)
    args = parser.parse_args()
    golden, negative = static_checks()
    if args.external:
        external_checks(golden,'gas')
        external_checks(golden,'clang')
    if args.decoder_exe:
        decoder_checks(golden,negative,args.decoder_exe)
