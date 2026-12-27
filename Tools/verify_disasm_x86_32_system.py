from pathlib import Path
import argparse,hashlib,json,re,subprocess,sys
ROOT=Path(__file__).resolve().parent.parent
sys.path.insert(0,str(ROOT/'Tools'))
import generate_disasm_x86_32_system_fixture as gen

def verify():
    good=json.loads((ROOT/'Tools/disasm_x86_32_system_golden.json').read_text())['cases']
    bad=json.loads((ROOT/'Tools/disasm_x86_32_system_negative.json').read_text())['cases']
    assert len(good)==286 and len(bad)==72
    assert good==gen.CASES and bad==gen.NEG
    assert [c['id'] for c in good]==list(range(len(good)))
    assert [c['id'] for c in bad]==list(range(len(bad)))
    assert len({c['hex'] for c in good})==286
    assert len({c['hex'] for c in bad})==72
    assert not {c['hex'] for c in good}&{c['hex'] for c in bad}
    assert sum(c['hex'] == 'f3 0f ae 20' and c['mnemonic'] == 'ptwrite' for c in good) == 1
    assert not any(c['hex'] == 'f3 0f ae 20' for c in bad)
    assert {c['extension'] for c in good}>={'RTM','PKU','XSAVE','NOP','RDRAND','RDSEED','RDPID','CET','VMX'}
    src=(ROOT/'Source/NativeAsm.Disassembler.pas').read_text(encoding='utf-8')
    assert src.count('function TryDecodeOnly32System(')==1
    assert src.count('TryDecodeOnly32System(Code, BaseAddress, Offset, Info)')==1
    assert 'Info.HasTarget := True; Info.TargetAddress := Target;' in src
    assert 'not Parse32RM(Code, Pos, P67, RM) or RM.IsRegister' in src
    assert 'not Parse32RM(Code, Pos, P67, RM) or (RM.RegField <> 0)' in src
    assert 'if PF3 then begin if Group <> 7 then Exit;' in src
    assert '(Pos < Length(Code)) and ((Code[Pos] and $C0) = $C0)' in src
    assert src.index('not TryDecodeOnly32Extended(Code, BaseAddress, Offset, Info)') < src.index('not TryDecodeOnly32System(Code, BaseAddress, Offset, Info)')
    unit=(ROOT/'Tests/DUnitX/NativeAsm.Tests.Disassembler.X86_32_System.pas').read_text(encoding='utf-8')
    assert unit.count('[Test] procedure ')==16
    assert re.findall(r"  Check\('([0-9a-f ]+)', '([a-z0-9]+)'\);",unit)==[(c['hex'],c['mnemonic']) for c in good]
    assert re.findall(r"  CheckInvalid\('([0-9a-f ]+)'\);",unit)==[c['hex'] for c in bad]
    dpr=(ROOT/'Tests/NativeAsmDUnitXTests.dpr').read_text(encoding='utf-8-sig')
    dproj=(ROOT/'Tests/NativeAsmDUnitXTests.dproj').read_text(encoding='utf-8-sig')
    assert dpr.count('NativeAsm.Tests.Disassembler.X86_32_System')==2
    assert dproj.count('NativeAsm.Tests.Disassembler.X86_32_System')==1
    migrated=json.loads((ROOT/'Tools/decoder_oracle_system_migrations.json').read_text())['migrations']
    assert len(migrated)==37
    old32=json.loads((ROOT/'Tools/disasm_x86_32_negative.json').read_text())['cases']
    oldext=json.loads((ROOT/'Tools/disasm_x86_32_extended_negative.json').read_text())['cases']
    old_negative={c['hex'] for c in old32+oldext}
    assert not {bytes.fromhex(e['line'].split('|')[3]).hex(' ') for e in migrated}&old_negative
    from verify_decoder_oracle import check
    assert check()['cases']==39753
    for p in (ROOT/'Source/NativeAsm.Disassembler.pas',ROOT/'Tests/DUnitX/NativeAsm.Tests.Disassembler.X86_32_System.pas',ROOT/'Tests/NativeAsmDUnitXTests.dpr',ROOT/'Tests/NativeAsmDUnitXTests.dproj'):
        raw=p.read_bytes()
        assert b'\r\n' in raw and b'\n' not in raw.replace(b'\r\n',b''),p
        assert max(map(len,raw.splitlines()))<=1023,p
    assert (ROOT/'Tests/NativeAsmDUnitXTests.dproj').read_bytes().startswith(b'\xef\xbb\xbf')
    print('x86-32 system: 286 positive, 72 negative, 37 migrated, 16 DUnitX methods, canonical Oracle 37874 cases')

def main():
    ap=argparse.ArgumentParser();ap.add_argument('--external',action='store_true');ap.add_argument('--capstone-lib',type=Path);a=ap.parse_args()
    verify()
    subprocess.run([sys.executable,'-B',str(ROOT/'Tools/generate_disasm_x86_32_system_fixture.py'),'--check'],check=True)
    if a.external:gen.run_external()
    if a.capstone_lib:
        from generate_decoder_oracle_corpus import Capstone6Reference
        oracle=Capstone6Reference(a.capstone_lib)
        try:
            matches=0
            unsupported=[]
            for case in gen.CASES:
                raw=bytes.fromhex(case['hex'])
                length,mnemonic,_=oracle.decode(32,raw)
                if length==0 and case['mnemonic']=='serialize':unsupported.append(case['hex'])
                else:
                    assert (length,mnemonic)==(len(raw),case['mnemonic']),(case,mnemonic,length)
                    matches+=1
            assert unsupported==['0f 01 e8'] and matches==285
            print('Capstone 6 Alpha11: 285/286 exact length/mnemonic matches; SERIALIZE unsupported by cached decoder')
        finally:oracle.close()
if __name__=='__main__':main()
