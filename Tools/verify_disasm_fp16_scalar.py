#!/usr/bin/env python3
import argparse
import json
import re
import subprocess
import tempfile
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
GOLDEN = ROOT / 'Tools/disasm_fp16_scalar_golden.json'
NEGATIVE = ROOT / 'Tools/disasm_fp16_scalar_negative.json'
TEST = ROOT / 'Tests/DUnitX/NativeAsm.Tests.Disassembler.FP16Scalar.pas'
EXTENDED = ROOT / 'Tests/DUnitX/NativeAsm.Tests.Disassembler.Extended.pas'
OPMASK = ROOT / 'Tools/opmask_db.json'


def static_checks():
    positive = json.loads(GOLDEN.read_text(encoding='utf-8'))['cases']
    negative = json.loads(NEGATIVE.read_text(encoding='utf-8'))['cases']
    assert len(positive) == 511 and len(negative) == 1821
    assert len(set(c['name'] for c in positive)) == 14
    assert sum(len(bytes.fromhex(c['hex'])) for c in positive) == 3894
    assert [c['id'] for c in positive] == list(range(len(positive)))
    assert [c['id'] for c in negative] == list(range(len(negative)))
    assert len(set(c['asm'] for c in positive)) == len(positive)
    assert len(set(c['hex'] for c in negative)) == len(negative)
    assert {c['group'] for c in positive} == {'rvm','gpr_from_half','gpr_to_half','compare','mov_reg','mov_load','mov_store','amx'}
    assert {c['reason'] for c in negative} == {'reserved_p0','reserved_p1','non_scalar_ll','truncated','zeroing_without_mask','reserved_vvvv','forbidden_mask'}
    s = TEST.read_text(encoding='utf-8-sig')
    assert re.findall(r"  Check\('([0-9a-f ]+)', '([a-z0-9]+)'\);",s) == [(c['hex'],c['name']) for c in positive]
    assert re.findall(r"  CheckInvalid\('([0-9a-f ]+)'\);",s) == [c['hex'] for c in negative]
    assert s.count('[Test] procedure ') == 76 and s.count('  CheckOperands(') == 12
    assert s.count('TNativeAsmDisassembler.DecodeAll(') == 1
    for p,n in [('Tests/NativeAsmDUnitXTests.dpr',2),('Tests/NativeAsmDUnitXTests.dproj',1)]:
        assert (ROOT/p).read_text(encoding='utf-8-sig').count('NativeAsm.Tests.Disassembler.FP16Scalar') == n
    source = (ROOT/'Source/NativeAsm.Disassembler.pas').read_text(encoding='utf-8-sig')
    assert source.count('function TryDecodeOnlyFP16Scalar(') == 1
    assert source.count('Result := TryDecodeOnlyFP16Scalar(Code, BaseAddress, Offset, Info)') == 1
    assert source.count("Name := 'tdpfp16ps'") == 1
    for name in ('TryDecodeOnlyFP16Convert','TryDecodeOnlyFP16','TryDecodeOnlyNeural','TryDecodeOnlyAMD','TryDecodeOnlyCET','TryDecodeOnlyX87','TryDecodeOnlyVex','TryDecodeOnlyExtended'):
        assert 'function '+name+'(' in source
    f = json.loads(OPMASK.read_text(encoding='utf-8'))['forms']
    assert len(f) == 67
    fixture = EXTENDED.read_text(encoding='utf-8-sig')
    assert fixture.count('[Test] procedure OpmaskFeatureMetadata;') == 1
    assert fixture.count('procedure TDisassemblerExtendedTests.OpmaskFeatureMetadata;') == 1
    expected = re.search(r'Expected: array\[0\.\.66\] of TEvexExtension = \((.*?)\);', fixture, re.S)
    assert expected
    observed = re.findall(r'eeAVX512\w+', expected.group(1))
    assert observed == ['ee'+x['extension'] for x in f]
    assert 'TOpmaskInstructionDb.RequiredExtensions(I) = [Expected[I]]' in fixture
    for family in ('isa', 'x87_cet', 'amd_legacy', 'neural', 'fp16', 'fp16_conversion'):
        assert (ROOT/f'Tools/verify_disasm_{family}.py').is_file()
        assert (ROOT/f'Tools/disasm_{family}_golden.json').is_file()
        assert (ROOT/f'Tools/disasm_{family}_negative.json').is_file()
    print('static: 511 positive, 1821 negative, 14 mnemonics, 76 new DUnitX methods, 67 opmask features')
    return positive, negative


def external_checks(golden, assembler):
    with tempfile.TemporaryDirectory() as td:
        d = Path(td)
        src = d/'oracle.s'
        src.write_text('.intel_syntax noprefix\n.text\n'+''.join(f'case_{i}:\n  {c["asm"]}\n' for i,c in enumerate(golden))+f'case_{len(golden)}:\n',encoding='ascii')
        cmd=['as','--64'] if assembler == 'gas' else ['clang','-c','-x','assembler']
        subprocess.run(cmd+['-o',str(d/'oracle.o'),str(src)],check=True,capture_output=True)
        subprocess.run(['objcopy','-O','binary','-j','.text',str(d/'oracle.o'),str(d/'oracle.bin')],check=True,capture_output=True)
        nm=subprocess.run(['nm','-n',str(d/'oracle.o')],check=True,text=True,capture_output=True).stdout
        positions={int(i):int(a,16) for a,i in re.findall(r'^([0-9a-f]+)\s+\w\s+case_(\d+)\s*$',nm,re.M)}
        blob=(d/'oracle.bin').read_bytes()
        assert len(positions)==len(golden)+1 and len(blob)==3894
        for i,c in enumerate(golden):assert blob[positions[i]:positions[i+1]]==bytes.fromhex(c['hex']),(assembler,i,c['asm'])
        print(f'{assembler}: {len(golden)}/{len(golden)}, {len(blob)} bytes')


def decoder_checks(golden,negative,exe):
    with tempfile.TemporaryDirectory() as td:
        d=Path(td)
        for kind,cases in [('positive',golden),('negative',negative)]:
            p=d/(kind+'.hex')
            p.write_text('\n'.join(c['hex'] for c in cases)+'\n',encoding='ascii')
            out=subprocess.run([str(exe),str(p)],check=True,text=True,capture_output=True).stdout.splitlines()
            assert len(out)==len(cases),(kind,len(out),len(cases))
            for i,(case,line) in enumerate(zip(cases,out)):
                a=line.split('|')
                if kind=='positive':ok=(int(a[1]),a[2],a[4],a[5],a[6])==(len(bytes.fromhex(case['hex'])),case['name'],'DecodeOnly','0','-1')
                else:ok=(a[1],a[2],a[4],a[5],a[6])==('1','db','Data','1','-1')
                assert ok,(kind,i,line)
            print(f'decoder: {len(cases)}/{len(cases)} {kind}')

if __name__=='__main__':
    ap=argparse.ArgumentParser()
    ap.add_argument('--external',action='store_true')
    ap.add_argument('--decoder-exe',type=Path)
    args=ap.parse_args()
    pos,neg=static_checks()
    if args.external:
        external_checks(pos,'gas')
        external_checks(pos,'clang')
    if args.decoder_exe:
        decoder_checks(pos,neg,args.decoder_exe)
