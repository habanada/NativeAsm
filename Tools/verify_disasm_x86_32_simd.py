import argparse
import json
import re
import subprocess
import tempfile
from collections import Counter
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
GOLDEN = ROOT/'Tools/disasm_x86_32_simd_golden.json'
NEGATIVE = ROOT/'Tools/disasm_x86_32_simd_negative.json'
FIXTURE = ROOT/'Tests/DUnitX/NativeAsm.Tests.Disassembler.X86_32_SIMD.pas'


def static_checks():
    cases = json.loads(GOLDEN.read_text(encoding='utf-8'))['cases']
    negatives = json.loads(NEGATIVE.read_text(encoding='utf-8'))['cases']
    assert len(cases) >= 3000 and len(negatives) >= 1000
    assert len({c['name'] for c in cases}) >= 120
    assert [c['id'] for c in cases] == list(range(len(cases)))
    assert [c['id'] for c in negatives] == list(range(len(negatives)))
    assert not {c['hex'] for c in cases}.intersection(c['hex'] for c in negatives)
    assert all(1 <= len(bytes.fromhex(c['hex'])) <= 15 for c in cases)
    assert all(len(bytes.fromhex(c['hex'])) > 0 for c in negatives)
    assert Counter(c['reason'] for c in negatives)['movnt_register_forbidden'] == 128
    fixture = FIXTURE.read_text(encoding='utf-8-sig')
    assert re.findall(r"  Check\('([0-9a-f ]+)', '([a-z0-9]+)'\);", fixture) == [(c['hex'],c['name']) for c in cases]
    assert re.findall(r"  CheckInvalid\('([0-9a-f ]+)'\);", fixture) == [c['hex'] for c in negatives]
    count = (len(cases)+23)//24 + (len(negatives)+23)//24 + 4
    assert len(re.findall(r'\[Test\] procedure ',fixture)) == count
    assert fixture.count('TDUnitX.RegisterTestFixture(TDisassemblerX8632SIMDTests)') == 1
    for needle in ("CheckOperands('0f 58 c1', 'xmm0, xmm1')", "CheckOperands('67 f3 0f 58 40 10', 'xmm0, dword ptr [bx+si+$10]')", "Assert.IsTrue(A.IsData);"):
        assert needle in fixture
    for op in ('60','61','62'):
        for code in (f'0f {op} 00',f'64 0f {op} 6c c2 24',f'67 0f {op} 70 20',f'0f {op} c1',f'66 0f {op} 00'):
            assert f"  CheckOperands('{code}', " in fixture,code
    source=(ROOT/'Source/NativeAsm.Disassembler.pas').read_text(encoding='utf-8-sig')
    assert "if Op in [$60..$62] then SourceWidth := 32;" in source
    assert source.count('function TryDecodeOnly32Simd(')==1
    assert 'if not TryDecodeOnly32ModernVex(Code, BaseAddress, Offset, Info) and not TryDecodeOnly32ModernLegacy(Code, BaseAddress, Offset, Info) and not TryDecodeOnly32Avx(Code, BaseAddress, Offset, Info) and not TryDecodeOnly32Extended(Code, BaseAddress, Offset, Info) and not TryDecodeOnly32Simd(Code, BaseAddress, Offset, Info) and not TryDecodeOnly32(Code, BaseAddress, Offset, Info)' in source
    assert source.count('function TryDecodeOnly32(')==1
    assert 'if Mode = dm32 then' in source
    assert 'case PP of' in source
    assert "Name := 'psrldq'" in source and "Name := 'pslldq'" in source
    assert 'if PrefixLock or (Pos + 2 > Length(Code))' in source
    project=(ROOT/'Tests/NativeAsmDUnitXTests.dpr').read_text(encoding='utf-8-sig')
    dproj=(ROOT/'Tests/NativeAsmDUnitXTests.dproj').read_text(encoding='utf-8-sig')
    assert project.count('NativeAsm.Tests.Disassembler.X86_32_SIMD')==2
    assert dproj.count('NativeAsm.Tests.Disassembler.X86_32_SIMD')==1
    for p in (FIXTURE, ROOT/'Source/NativeAsm.Disassembler.pas', ROOT/'Tests/NativeAsmDUnitXTests.dpr', ROOT/'Tests/NativeAsmDUnitXTests.dproj'):
        raw=p.read_bytes()
        assert b'\r\n' in raw and b'\n' not in raw.replace(b'\r\n',b''),p
        assert max(map(len,raw.splitlines())) <= 1023,p
    print(f'static: {len(cases)} positive, {len(negatives)} negative, {len(set(c["name"] for c in cases))} mnemonics, {count} fixture methods')
    return cases


def external_checks(cases):
    with tempfile.TemporaryDirectory() as td:
        p=Path(td)
        body='.intel_syntax noprefix\n.code32\n.text\n'+''.join(f'case_{i}:\n  {c["asm"]}\n' for i,c in enumerate(cases))+f'case_{len(cases)}:\n'
        (p/'ref.s').write_text(body,encoding='ascii')
        subprocess.run(['as','--32','-o',str(p/'ref.o'),str(p/'ref.s')],check=True,capture_output=True,text=True)
        subprocess.run(['objcopy','-O','binary','-j','.text',str(p/'ref.o'),str(p/'ref.bin')],check=True)
        symbols=subprocess.run(['nm','-n',str(p/'ref.o')],check=True,text=True,capture_output=True).stdout
        positions={int(i):int(a,16) for a,i in re.findall(r'^([0-9a-f]+)\s+\w\s+case_(\d+)\s*$',symbols,re.M)}
        assert len(positions)==len(cases)+1
        binary=(p/'ref.bin').read_bytes()
        listing=subprocess.run(['objdump','-w','-d','-Mintel',str(p/'ref.o')],check=True,text=True,capture_output=True).stdout
        decoded={int(a,16):name for a,name in re.findall(r'^\s*([0-9a-f]+):\s+(?:[0-9a-f]{2}\s+)+([a-z0-9]+)\b',listing,re.M)}
        widths={int(a,16):rest for a,rest in re.findall(r'^\s*([0-9a-f]+):\s+(?:[0-9a-f]{2}\s+)+[a-z0-9]+\s+([^\n]+)',listing,re.M)}
        mmx_width_count=0
        alias_count=0
        for i,c in enumerate(cases):
            assert binary[positions[i]:positions[i+1]]==bytes.fromhex(c['hex']),(i,c)
            mnemonic=decoded.get(positions[i])
            expected=c['name']
            if expected.startswith('cmp') and expected in ('cmpps','cmppd','cmpss','cmpsd') and c['asm'].endswith(', 0'):
                expected='cmpeq'+expected[3:]
                alias_count+=1
            if expected in ('punpcklbw','punpcklwd','punpckldq') and c['asm'].split(' ',1)[1].startswith('mm') and '[' in c['asm']:
                assert 'DWORD PTR' in widths[positions[i]].upper(),(i,c,widths.get(positions[i]))
                mmx_width_count+=1
            assert mnemonic==expected,(i,c,mnemonic,expected)
        assert mmx_width_count==24,mmx_width_count
        print(f'GNU as --32: {len(cases)}/{len(cases)} bytes; GNU objdump: {len(cases)}/{len(cases)} names ({alias_count} compare aliases); MMX low-unpack m32: {mmx_width_count}/24')


def capstone_checks(cases,exe):
    out=subprocess.run([str(exe)],input='\n'.join(c['hex'] for c in cases)+'\n',check=True,capture_output=True,text=True).stdout.splitlines()
    assert len(out)==len(cases)
    matched=unsupported=aliases=0
    for c,line in zip(cases,out):
        size,mnemonic,_=line.split('|',2)
        if size=='0' and mnemonic=='':
            assert c['hex'].startswith(('67 f2 ', '67 f3 ')),(c,line)
            unsupported+=1
            continue
        expected=c['name']
        if expected in ('cmpps','cmppd','cmpss','cmpsd') and c['asm'].endswith(', 0'):
            expected='cmpeq'+expected[3:]
            aliases+=1
        assert (int(size),mnemonic)==(len(bytes.fromhex(c['hex'])),expected),(c,line)
        matched+=1
    print(f'Capstone 6: {matched}/{len(cases)} decoded; {unsupported} unsupported 67+F2/F3 variants; {aliases} compare aliases')


if __name__=='__main__':
    parser=argparse.ArgumentParser()
    parser.add_argument('--external',action='store_true')
    parser.add_argument('--capstone-exe',type=Path)
    args=parser.parse_args()
    cases=static_checks()
    if args.external: external_checks(cases)
    if args.capstone_exe: capstone_checks(cases,args.capstone_exe)
