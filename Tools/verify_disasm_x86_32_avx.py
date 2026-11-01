import argparse
import json
import re
import subprocess
import tempfile
from collections import Counter
from pathlib import Path

ROOT=Path(__file__).resolve().parent.parent
GOLDEN=ROOT/'Tools/disasm_x86_32_avx_golden.json'
NEGATIVE=ROOT/'Tools/disasm_x86_32_avx_negative.json'
FIXTURE=ROOT/'Tests/DUnitX/NativeAsm.Tests.Disassembler.X86_32_AVX.pas'


def check_static():
    cases=json.loads(GOLDEN.read_text(encoding='utf-8'))['cases']
    negatives=json.loads(NEGATIVE.read_text(encoding='utf-8'))['cases']
    assert len(cases)>=3500 and len(negatives)>=2000
    assert len({c['name'] for c in cases})>=120
    assert [c['id'] for c in cases]==list(range(len(cases)))
    assert [c['id'] for c in negatives]==list(range(len(negatives)))
    assert len({c['hex'] for c in cases})==len(cases)
    assert not {c['hex'] for c in cases}.intersection(c['hex'] for c in negatives)
    assert all(3<=len(bytes.fromhex(c['hex']))<=15 for c in cases)
    assert all(len(bytes.fromhex(c['hex']))>0 for c in negatives)
    assert len(set(c['reason'] for c in negatives))>=8
    assert sum('67' in c['hex'].split()[:2] for c in cases)>=200
    assert sum('c4' in c['hex'].split()[:3] for c in cases)>=100
    assert sum('c5' in c['hex'].split()[:3] for c in cases)>=100
    text=FIXTURE.read_text(encoding='utf-8-sig')
    assert re.findall(r"  Check\('([0-9a-f ]+)', '([a-z0-9]+)', '(AVX2?)'\);",text)==[(c['hex'],c['name'],c['extension']) for c in cases]
    assert re.findall(r"  CheckInvalid\('([0-9a-f ]+)'\);",text)==[c['hex'] for c in negatives]
    count=(len(cases)+23)//24+(len(negatives)+23)//24+5
    assert len(re.findall(r'\[Test\] procedure ',text))==count
    assert text.count('TDUnitX.RegisterTestFixture(TDisassemblerX8632AVXTests)')==1
    assert "Assert.AreEqual('les', Info.Mnemonic)" in text
    assert "Assert.AreEqual('lds', Info.Mnemonic)" in text
    assert 'Assert.AreEqual(4, Integer(Length(Items)))' in text
    assert len(re.findall(r"  CheckOperands\('([0-9a-f ]+)', '([^']*)'\);",text))>=100
    assert "CheckOperands('64 c5 f9 70 6c c2 24 73', 'xmm5, xmmword ptr fs:[edx+eax*8+$24], $73');" in text
    assert "CheckOperands('67 c4 e3 7d 06 70 20 ae', 'ymm6, ymm0, ymmword ptr [bx+si+$20], $AE');" in text
    source=(ROOT/'Source/NativeAsm.Disassembler.pas').read_text(encoding='utf-8-sig')
    assert source.count('function TryDecodeOnly32Avx(')==1
    assert source.index('and not TryDecodeOnly32Avx(Code, BaseAddress, Offset, Info)')<source.index('and not TryDecodeOnly32Extended(Code, BaseAddress, Offset, Info)')
    assert '((Code[Pos + 1] and $C0) <> $C0)' in source
    assert 'not Parse32RM(Code, Vex.OpcodePos + 1, Address16, RM)' in source
    assert 'if MemoryOnly and RM.IsRegister then Exit;' in source
    assert 'if (Kind = 1) and (Vex.EncodedVvvv <> 15) then Exit;' in source
    assert "Name := 'vzeroupper'" in source and "Name := 'vzeroall'" in source
    assert "if Op = $C4 then Name := 'les' else if Op = $C5 then Name := 'lds'" in source
    dpr=(ROOT/'Tests/NativeAsmDUnitXTests.dpr').read_text(encoding='utf-8-sig')
    proj=(ROOT/'Tests/NativeAsmDUnitXTests.dproj').read_text(encoding='utf-8-sig')
    assert dpr.count('NativeAsm.Tests.Disassembler.X86_32_AVX')==2
    assert proj.count('NativeAsm.Tests.Disassembler.X86_32_AVX')==1
    for path in (FIXTURE,ROOT/'Source/NativeAsm.Disassembler.pas',ROOT/'Tests/NativeAsmDUnitXTests.dpr',ROOT/'Tests/NativeAsmDUnitXTests.dproj'):
        data=path.read_bytes()
        assert b'\r\n' in data and b'\n' not in data.replace(b'\r\n',b''),path
        assert max(map(len,data.splitlines()))<=1023,path
    counts=Counter(c['reason'] for c in negatives)
    print('Static:',len(cases),'positive',len(negatives),'negative',len(set(c['name'] for c in cases)),'mnemonics',count,'DUnitX methods')
    print('Negative classes:',dict(counts))
    return cases


def check_external(cases,clang=False):
    with tempfile.TemporaryDirectory() as td:
        p=Path(td)
        body='.intel_syntax noprefix\n.code32\n.text\n'+''.join(f'case_{i}:\n  {c["asm"]}\n' for i,c in enumerate(cases))+f'case_{len(cases)}:\n'
        (p/'ref.s').write_text(body,encoding='ascii')
        subprocess.run(['as','--32','-o',str(p/'ref.o'),str(p/'ref.s')],check=True,text=True,capture_output=True)
        subprocess.run(['objcopy','-O','binary','-j','.text',str(p/'ref.o'),str(p/'ref.bin')],check=True)
        symbols=subprocess.run(['nm','-n',str(p/'ref.o')],check=True,text=True,capture_output=True).stdout
        pos={int(i):int(a,16) for a,i in re.findall(r'^([0-9a-f]+)\s+\w\s+case_(\d+)\s*$',symbols,re.M)}
        assert len(pos)==len(cases)+1
        data=(p/'ref.bin').read_bytes()
        listing=subprocess.run(['objdump','-w','-d','-Mintel',str(p/'ref.o')],check=True,text=True,capture_output=True).stdout
        names={int(a,16):name for a,name in re.findall(r'^\s*([0-9a-f]+):\s+(?:[0-9a-f]{2}\s+)+([a-z0-9]+)\b',listing,re.M)}
        mismatches=[]
        for i,c in enumerate(cases):
            assert data[pos[i]:pos[i+1]]==bytes.fromhex(c['hex']),(i,c)
            if names.get(pos[i])!=c['name']:mismatches.append((i,c['name'],names.get(pos[i])))
        assert not mismatches,mismatches[:15]
        print('GNU as --32:',len(cases),'byte matches; GNU objdump:',len(cases),'mnemonic matches')
        if clang:
            subprocess.run(['clang','--target=i386-linux-gnu','-c','-x','assembler',str(p/'ref.s'),'-o',str(p/'clang.o')],check=True,text=True,capture_output=True)
            subprocess.run(['objcopy','-O','binary','-j','.text',str(p/'clang.o'),str(p/'clang.bin')],check=True)
            clang_symbols=subprocess.run(['nm','-n',str(p/'clang.o')],check=True,text=True,capture_output=True).stdout
            clang_positions={int(i):int(a,16) for a,i in re.findall(r'^([0-9a-f]+)\s+\w\s+case_(\d+)\s*$',clang_symbols,re.M)}
            assert len(clang_positions)==len(cases)+1
            clang_bytes=(p/'clang.bin').read_bytes()
            for i,c in enumerate(cases):assert clang_bytes[clang_positions[i]:clang_positions[i+1]]==bytes.fromhex(c['hex']),(i,c)
            print('Clang i386:',len(cases),'byte matches')


def check_capstone(cases,exe):
    r=subprocess.run([str(exe)],input='\n'.join(c['hex'] for c in cases)+'\n',text=True,capture_output=True,check=True)
    lines=r.stdout.splitlines()
    assert len(lines)==len(cases)
    for c,l in zip(cases,lines):
        size,name,_=l.split('|',2)
        assert (int(size),name)==(len(bytes.fromhex(c['hex'])),c['name']),(c,l)
    print('Capstone:',len(cases),'length/mnemonic matches')


if __name__=='__main__':
    parser=argparse.ArgumentParser();parser.add_argument('--external',action='store_true');parser.add_argument('--clang',action='store_true');parser.add_argument('--capstone-exe',type=Path);args=parser.parse_args()
    cases=check_static()
    if args.external:check_external(cases,args.clang)
    if args.capstone_exe:check_capstone(cases,args.capstone_exe)
