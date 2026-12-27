import argparse
import json
import re
import subprocess
import tempfile
from collections import Counter
from pathlib import Path

ROOT=Path(__file__).resolve().parent.parent
FAMILIES=[('legacy','NativeAsm.Tests.Disassembler.X86_32_Modern_Legacy','TDisassemblerX8632ModernLegacyTests'),('vex','NativeAsm.Tests.Disassembler.X86_32_Modern_Vex','TDisassemblerX8632ModernVexTests')]


def validate():
    source=(ROOT/'Source/NativeAsm.Disassembler.pas').read_text(encoding='utf-8-sig')
    dispatch='if not TryDecodeOnly32ModernVex(Code, BaseAddress, Offset, Info) and not TryDecodeOnly32ModernLegacy(Code, BaseAddress, Offset, Info) and not TryDecodeOnly32Avx(Code, BaseAddress, Offset, Info)'
    assert dispatch in source
    assert source.count('function TryDecodeOnly32ModernLegacy(')==1
    assert source.count('function TryDecodeOnly32ModernVex(')==1
    assert 'if Mode = dm32 then' in source
    assert 'Vex.R or Vex.X or Vex.B then Exit' in source
    dpr=(ROOT/'Tests/NativeAsmDUnitXTests.dpr').read_text(encoding='utf-8-sig')
    dproj=(ROOT/'Tests/NativeAsmDUnitXTests.dproj').read_text(encoding='utf-8-sig')
    for suffix,unit,cls in FAMILIES:
        gname=f'disasm_x86_32_modern_{suffix}_golden.json' if suffix=='vex' else 'disasm_x86_32_modern_golden.json'
        nname=f'disasm_x86_32_modern_{suffix}_negative.json' if suffix=='vex' else 'disasm_x86_32_modern_negative.json'
        cases=json.loads((ROOT/'Tools'/gname).read_text())['cases']
        negative=json.loads((ROOT/'Tools'/nname).read_text())['cases']
        fixture=ROOT/'Tests/DUnitX'/(unit+'.pas')
        text=fixture.read_text(encoding='utf-8-sig')
        assert len(cases)>1000 and len(negative)>500
        assert [c['id'] for c in cases]==list(range(len(cases)))
        assert [c['id'] for c in negative]==list(range(len(negative)))
        assert not {c['hex'] for c in cases}.intersection(c['hex'] for c in negative)
        assert len({c['hex'] for c in cases})==len(cases)
        assert all(3<=len(bytes.fromhex(c['hex']))<=15 for c in cases)
        assert len(set(c['reason'] for c in negative))>=4
        assert re.findall(r"  Check\('([0-9a-f ]+)', '([a-z0-9]+)', '([a-zA-Z0-9.]+)'\);",text)==[(c['hex'],c['name'],c['extension']) for c in cases]
        assert re.findall(r"  CheckInvalid\('([0-9a-f ]+)'\);",text)==[c['hex'] for c in negative]
        count=(len(cases)+23)//24+(len(negative)+23)//24+3
        assert text.count('[Test] procedure ')==count
        assert text.count('TDUnitX.RegisterTestFixture('+cls+')')==1
        assert dpr.count(unit)==2
        assert dproj.count(unit)==1
        assert text.count('CheckOperands(')>=6
        if suffix=='legacy':
            old=[c for c in cases if c['name']=='pextrw' and c['hex'].startswith('66 0f c5 ')]
            new=[c for c in cases if c['name']=='pextrw' and '0f 3a 15' in c['hex']]
            assert len(old)==8 and all(c['extension']=='SSE2' for c in old)
            assert len(new)>=8 and all(c['extension']=='SSE4.1' for c in new)
            assert "Assert.AreEqual('tzcnt', Info.Mnemonic);" in text
            assert "Assert.AreEqual('BMI1', Info.Extension);" in text
        else:
            high=[c for c in negative if c['reason']=='invalid_extended_register']
            assert len(high)==84
            for c in high:
                raw=bytes.fromhex(c['hex'])
                start=raw.index(0xc4)
                assert (raw[start+1]&0xe0)==0xc0
            assert "2: Name := 'sarx';" in source and "3: Name := 'shrx';" in source
            assert "Assert.AreEqual('les', Info.Mnemonic);" in text
            assert "Assert.AreEqual(4, Info.Size);" in text
        for p in (fixture,ROOT/'Source/NativeAsm.Disassembler.pas',ROOT/'Tests/NativeAsmDUnitXTests.dpr',ROOT/'Tests/NativeAsmDUnitXTests.dproj'):
            data=p.read_bytes()
            assert b'\r\n' in data and b'\n' not in data.replace(b'\r\n',b''),p
            assert max(map(len,data.splitlines()))<=1023,p
        print(suffix,len(cases),'positive',len(negative),'negative',len(set(c['name'] for c in cases)),'mnemonics',count,'DUnitX methods',dict(Counter(c['reason'] for c in negative)))
    return True


def references(external,clang,capstone_exe):
    for suffix,unit,cls in FAMILIES:
        gname=f'disasm_x86_32_modern_{suffix}_golden.json' if suffix=='vex' else 'disasm_x86_32_modern_golden.json'
        cases=json.loads((ROOT/'Tools'/gname).read_text())['cases']
        if external:
            with tempfile.TemporaryDirectory() as td:
                p=Path(td)
                body='.intel_syntax noprefix\n.code32\n.text\n'+''.join(f'case_{i}:\n  {c["asm"]}\n' for i,c in enumerate(cases))+f'case_{len(cases)}:\n'
                (p/'cases.s').write_text(body,encoding='ascii')
                subprocess.run(['as','--32','-o',str(p/'cases.o'),str(p/'cases.s')],check=True,capture_output=True,text=True)
                subprocess.run(['objcopy','-O','binary','-j','.text',str(p/'cases.o'),str(p/'cases.bin')],check=True)
                symbols=subprocess.run(['nm','-n',str(p/'cases.o')],check=True,capture_output=True,text=True).stdout
                pos={int(i):int(a,16) for a,i in re.findall(r'^([0-9a-f]+)\s+\w\s+case_(\d+)\s*$',symbols,re.M)}
                assert len(pos)==len(cases)+1
                raw=(p/'cases.bin').read_bytes()
                listing=subprocess.run(['objdump','-w','-d','-Mintel',str(p/'cases.o')],check=True,capture_output=True,text=True).stdout
                names={int(a,16):name for a,name in re.findall(r'^\s*([0-9a-f]+):\s+(?:[0-9a-f]{2}\s+)+([a-z0-9]+)\b',listing,re.M)}
                for i,c in enumerate(cases):
                    assert raw[pos[i]:pos[i+1]]==bytes.fromhex(c['hex']),(i,c)
                    assert names.get(pos[i])==c['name'],(i,c,names.get(pos[i]))
                print(suffix,'GNU as+objdump',len(cases),'byte/length/mnemonic matches')
                if clang:
                    subprocess.run(['clang','--target=i386-linux-gnu','-c','-x','assembler',str(p/'cases.s'),'-o',str(p/'clang.o')],check=True,capture_output=True,text=True)
                    subprocess.run(['objcopy','-O','binary','-j','.text',str(p/'clang.o'),str(p/'clang.bin')],check=True)
                    symbol=subprocess.run(['nm','-n',str(p/'clang.o')],check=True,capture_output=True,text=True).stdout
                    offsets={int(i):int(a,16) for a,i in re.findall(r'^([0-9a-f]+)\s+\w\s+case_(\d+)\s*$',symbol,re.M)}
                    cb=(p/'clang.bin').read_bytes()
                    for i,c in enumerate(cases):assert cb[offsets[i]:offsets[i+1]]==bytes.fromhex(c['hex']),(i,c)
                    print(suffix,'Clang i386',len(cases),'byte matches')
        if capstone_exe:
            out=subprocess.run([str(capstone_exe)],input='\n'.join(c['hex'] for c in cases)+'\n',capture_output=True,text=True,check=True).stdout.splitlines()
            assert len(out)==len(cases)
            unsupported=0
            for c,row in zip(cases,out):
                size,name,_=row.split('|',2)
                if size=='0' and name=='':
                    assert suffix=='legacy' and c['hex'].startswith(('67 f2 ', '67 f3 ')),(c,row)
                    unsupported+=1
                    continue
                assert (int(size),name)==(len(bytes.fromhex(c['hex'])),c['name']),(c,row)
            print(suffix,'Capstone',len(cases)-unsupported,'/',len(cases),'matches',unsupported,'67/F2/F3 exceptions')


def check_mode_oracles():
    cases=[('c4 e2 6a f7 c1','sarx',5),('c4 e2 6b f7 c1','shrx',5),('c4 62 71 98 c2','les',3),('67 c4 62 71 98 c2','les',4),('66 0f c5 c1 00','pextrw',5),('f3 0f bc 00','tzcnt',4)]
    with tempfile.TemporaryDirectory() as td:
        path=Path(td)/'case.bin'
        for raw,name,size in cases:
            path.write_bytes(bytes.fromhex(raw))
            out=subprocess.run(['objdump','-D','-b','binary','-m','i386','-M','intel',str(path)],capture_output=True,text=True,check=True).stdout
            match=re.search(r'^\s*0:\s+((?:[0-9a-f]{2}\s+)+)([a-z0-9]+)\b',out,re.M)
            assert match is not None,(raw,out)
            assert len(match.group(1).split())==size and match.group(2)==name,(raw,out)
    print('GNU objdump x86-32 mode disambiguation:',len(cases),'cases')


if __name__=='__main__':
    ap=argparse.ArgumentParser()
    ap.add_argument('--external',action='store_true')
    ap.add_argument('--clang',action='store_true')
    ap.add_argument('--capstone-exe',type=Path)
    args=ap.parse_args()
    validate()
    references(args.external,args.clang,args.capstone_exe)
    if args.external:check_mode_oracles()
