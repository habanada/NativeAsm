from pathlib import Path
import argparse,json,re,subprocess,sys
ROOT=Path(__file__).resolve().parent.parent
sys.path.insert(0,str(ROOT/'Tools'))
import generate_disasm_amd32_rtm64_fixture as gen

def check():
    p32=json.loads((ROOT/'Tools/disasm_x86_32_amd_golden.json').read_text())['cases']
    n32=json.loads((ROOT/'Tools/disasm_x86_32_amd_negative.json').read_text())['cases']
    p64=json.loads((ROOT/'Tools/disasm_rtm64_golden.json').read_text())['cases']
    n64=json.loads((ROOT/'Tools/disasm_rtm64_negative.json').read_text())['cases']
    c=p32+p64
    n=n32+n64
    assert len(p32)==327 and len(p64)==17 and len(n32)==246 and len(n64)==14
    assert all(x['mode']==32 for x in p32+n32) and all(x['mode']==64 for x in p64+n64)
    assert not list((ROOT/'Tools').glob('competitive_*.json'))
    assert not (ROOT/'Tools/compare_univdisasm.py').exists()
    assert len(c)==344 and len(n)==260
    assert len([x for x in c if x['mode']==32])==327
    assert len([x for x in c if x['mode']==64])==17
    assert len(set((x['mode'],x['hex']) for x in c))==len(c)
    assert len(set((x['mode'],x['hex']) for x in n))==len(n)
    assert not set((x['mode'],x['hex']) for x in c)&set((x['mode'],x['hex']) for x in n)
    source=(ROOT/'Source/NativeAsm.Disassembler.pas').read_text(encoding='utf-8-sig')
    dpr=(ROOT/'Tests/NativeAsmDUnitXTests.dpr').read_text(encoding='utf-8-sig')
    proj=(ROOT/'Tests/NativeAsmDUnitXTests.dproj').read_text(encoding='utf-8-sig')
    test=(ROOT/'Tests/DUnitX/NativeAsm.Tests.Disassembler.Amd32Rtm64.pas').read_text(encoding='utf-8-sig')
    assert source.count('function ThreeDNowName(')==1
    assert source.count('function TryDecodeOnly32AMD(')==1
    assert source.count('function TryDecodeOnly32XOP(')==1
    assert 'if not TryDecodeOnly32XOP(Code, BaseAddress, Offset, Info) then' in source
    assert source.count('function TryDecodeOnlyRTM64(')==1
    assert "Name := ThreeDNowName(Code[RM.EndPos])" in source
    assert 'if not TryDecodeOnly32AMD(Code, BaseAddress, Offset, Info) then' in source
    assert 'Result := TryDecodeOnlyRTM64(Code, BaseAddress, Offset, Info)' in source
    assert 'Info.HasTarget := True;' in source and 'Info.TargetAddress := Target;' in source
    assert dpr.count('NativeAsm.Tests.Disassembler.Amd32Rtm64')==2
    assert proj.count('NativeAsm.Tests.Disassembler.Amd32Rtm64')==1
    assert test.count('[Test] procedure ')==26
    assert 'Assert.AreEqual(Integer(Length(Code)), Info.Size);' in test
    assert "if (Mode = dm64) and (Mnemonic = 'prefetchwt1') then" in test
    assert 'Assert.IsTrue(Info.Database = ddbCore);' in test
    assert "Assert.AreEqual('prefetchwt1 R:mem', Info.SourceSignature);" in test
    assert 'Assert.IsTrue(Info.Database = ddbDecodeOnly);' in test
    assert 'Assert.AreEqual(-1, Info.FormIndex);' in test
    assert len(re.findall(r"Check\('([0-9a-f ]+)', '[a-z0-9]+', dm(?:32|64)\);",test))==len(c)
    assert len(re.findall(r"CheckInvalid\('[0-9a-f ]+', dm(?:32|64)\);",test))==len(n)
    baseline=ROOT/'Tools/decoder_oracle_corpus.tsv'
    from verify_decoder_oracle import check as verify_corpus
    assert verify_corpus()['cases']==39753
    assert source.encode('utf-8').count(b'\r\n')==0
    assert (ROOT/'Source/NativeAsm.Disassembler.pas').read_bytes().count(b'\r\n')>5000
    assert (ROOT/'Tests/NativeAsmDUnitXTests.dproj').read_bytes().startswith(b'\xef\xbb\xbf')
    assert (ROOT/'Tests/NativeAsmDUnitXTests.dpr').read_bytes().count(b'\r\n')>30
    assert (ROOT/'Tests/DUnitX/NativeAsm.Tests.Disassembler.Amd32Rtm64.pas').read_bytes().count(b'\r\n')>600
    print('static: 344 positives, 260 negatives, 26 DUnitX methods, original AMD/RTM fixtures retained in expanded canonical Oracle')

def main():
    ap=argparse.ArgumentParser();ap.add_argument('--external',action='store_true');a=ap.parse_args()
    check()
    if a.external:gen.run_external()
    subprocess.run([sys.executable,str(ROOT/'Tools/generate_disasm_amd32_rtm64_fixture.py'),'--check'],check=True)
if __name__=='__main__':main()
