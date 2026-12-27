#!/usr/bin/env python3
import argparse
import json
import re
import subprocess
import tempfile
from collections import Counter
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
GOLDEN = ROOT / 'Tools/disasm_fp16_conversion_golden.json'
NEGATIVE = ROOT / 'Tools/disasm_fp16_conversion_negative.json'
TEST = ROOT / 'Tests/DUnitX/NativeAsm.Tests.Disassembler.FP16Conversion.pas'


def static_checks():
    positive = json.loads(GOLDEN.read_text(encoding='utf-8'))['cases']
    negative = json.loads(NEGATIVE.read_text(encoding='utf-8'))['cases']
    assert len(positive) == 836 and len(negative) == 2627
    assert len(set(c['name'] for c in positive)) == 24
    assert [c['id'] for c in positive] == list(range(len(positive)))
    assert [c['id'] for c in negative] == list(range(len(negative)))
    assert len(set(c['asm'] for c in positive)) == len(positive)
    assert len(set(c['hex'] for c in negative)) == len(negative)
    assert sum(len(bytes.fromhex(c['hex'])) for c in positive) == 6077
    assert all(0 < len(bytes.fromhex(c['hex'])) <= 15 for c in positive)
    assert set(c['kind'] for c in positive) == {'int16','to32','from32','to64','from64','compare','compare_s','class','class_s'}
    assert set(c['reason'] for c in negative) == {'evex_p0_reserved','evex_p1_reserved','reserved_ll','truncated','zero_mask0','reserved_vvvv'}
    fixture = TEST.read_text(encoding='utf-8-sig')
    observed = re.findall(r"  Check\('([0-9a-f ]+)', '([a-z0-9]+)'\);", fixture)
    observed_bad = re.findall(r"  CheckInvalid\('([0-9a-f ]+)'\);", fixture)
    assert observed == [(c['hex'], c['name']) for c in positive]
    assert observed_bad == [c['hex'] for c in negative]
    assert fixture.count('[Test] procedure ') == 84
    assert fixture.count('  CheckOperands(') == 35
    assert fixture.count('TNativeAsmDisassembler.DecodeAll(') == 1
    for path,count in [('Tests/NativeAsmDUnitXTests.dpr',2),('Tests/NativeAsmDUnitXTests.dproj',1)]:
        assert (ROOT/path).read_text(encoding='utf-8-sig').count('NativeAsm.Tests.Disassembler.FP16Conversion') == count
    decoder = (ROOT/'Source/NativeAsm.Disassembler.pas').read_text(encoding='utf-8-sig')
    assert decoder.count('function TryDecodeOnlyFP16Convert(') == 1
    assert decoder.count('Result := TryDecodeOnlyFP16Convert(Code, BaseAddress, Offset, Info)') == 1
    for name in ('TryDecodeOnlyFP16','TryDecodeOnlyNeural','TryDecodeOnlyAMD','TryDecodeOnlyCET','TryDecodeOnlyX87','TryDecodeOnlyVex','TryDecodeOnlyExtended'):
        assert 'function '+name+'(' in decoder
    for family in ('isa', 'x87_cet', 'amd_legacy', 'neural', 'fp16'):
        assert (ROOT/f'Tools/verify_disasm_{family}.py').is_file()
        assert (ROOT/f'Tools/disasm_{family}_golden.json').is_file()
        assert (ROOT/f'Tools/disasm_{family}_negative.json').is_file()
    assert all(c['encoding']=='EVEX' for c in positive)
    print(f'static: {len(positive)} positive (6077 bytes), {len(negative)} negative, 24 mnemonics, 84 test methods')
    return positive,negative


def external_checks(golden, assembler):
    with tempfile.TemporaryDirectory() as td:
        d=Path(td)
        source=d/'reference.s'
        source.write_text('.intel_syntax noprefix\n.text\n'+''.join(f'case_{i}:\n  {c["asm"]}\n' for i,c in enumerate(golden))+f'case_{len(golden)}:\n',encoding='ascii')
        command=['as','--64'] if assembler=='gas' else ['clang','-c','-x','assembler']
        subprocess.run(command+['-o',str(d/'ref.o'),str(source)],check=True,capture_output=True)
        subprocess.run(['objcopy','-O','binary','-j','.text',str(d/'ref.o'),str(d/'ref.bin')],check=True,capture_output=True)
        symbols=subprocess.run(['nm','-n',str(d/'ref.o')],check=True,capture_output=True,text=True).stdout
        offsets={int(i):int(a,16) for a,i in re.findall(r'^([0-9a-f]+)\s+\w\s+case_(\d+)\s*$',symbols,re.M)}
        data=(d/'ref.bin').read_bytes()
        assert len(offsets)==len(golden)+1 and len(data)==6077
        for i,c in enumerate(golden):
            assert data[offsets[i]:offsets[i+1]]==bytes.fromhex(c['hex']),(assembler,i,c['asm'])
        print(f'{assembler}: {len(golden)}/{len(golden)}, {len(data)} bytes')


def decoder_checks(golden,negative,exe):
    with tempfile.TemporaryDirectory() as td:
        d=Path(td)
        for kind,cases in [('positive',golden),('negative',negative)]:
            source=d/(kind+'.hex')
            source.write_text('\n'.join(c['hex'] for c in cases)+'\n',encoding='ascii')
            run=subprocess.run([str(exe),str(source)],capture_output=True,text=True,check=True)
            lines=run.stdout.splitlines()
            assert len(lines)==len(cases),(kind,len(lines),len(cases))
            for i,(case,line) in enumerate(zip(cases,lines)):
                a=line.split('|')
                if kind=='positive':
                    assert (int(a[1]),a[2],a[4],a[5],a[6])==(len(bytes.fromhex(case['hex'])),case['name'],'DecodeOnly','0','-1'),(i,line)
                else:
                    assert (a[1],a[2],a[4],a[5],a[6])==('1','db','Data','1','-1'),(i,line)
            print(f'decoder: {len(cases)}/{len(cases)} {kind}')


if __name__=='__main__':
    ap=argparse.ArgumentParser()
    ap.add_argument('--external',action='store_true')
    ap.add_argument('--decoder-exe',type=Path)
    args=ap.parse_args()
    gold,neg=static_checks()
    if args.external:
        external_checks(gold,'gas')
        external_checks(gold,'clang')
    if args.decoder_exe:
        decoder_checks(gold,neg,args.decoder_exe)
