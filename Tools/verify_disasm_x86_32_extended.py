import argparse
import json
import re
import subprocess
import tempfile
from pathlib import Path

ROOT=Path(__file__).resolve().parent.parent
GOLDEN=ROOT/'Tools/disasm_x86_32_extended_golden.json'
NEGATIVE=ROOT/'Tools/disasm_x86_32_extended_negative.json'
FIXTURE=ROOT/'Tests/DUnitX/NativeAsm.Tests.Disassembler.X86_32_Extended.pas'


def check_static():
    cases=json.loads(GOLDEN.read_text(encoding='utf-8'))['cases']
    negative=json.loads(NEGATIVE.read_text(encoding='utf-8'))['cases']
    assert len(cases)>=1400 and len(negative)>=500
    assert len({c['name'] for c in cases})>=110
    assert [c['id'] for c in cases]==list(range(len(cases)))
    assert [c['id'] for c in negative]==list(range(len(negative)))
    assert len({c['hex'] for c in cases})==len(cases)
    assert not {c['hex'] for c in cases}.intersection(c['hex'] for c in negative)
    assert all(1<=len(bytes.fromhex(c['hex']))<=15 for c in cases)
    assert not any(c['hex']=='f3 0f bc 00' for c in negative)
    assert any(c['hex']=='f3 0f bc' and c['reason']=='truncated_tzcnt' for c in negative)
    fixture=FIXTURE.read_text(encoding='utf-8-sig')
    assert re.findall(r"  Check\('([0-9a-f ]+)', '([a-z0-9]+)'\);",fixture)==[(c['hex'],c['name']) for c in cases]
    assert re.findall(r"  CheckInvalid\('([0-9a-f ]+)'\);",fixture)==[c['hex'] for c in negative]
    groups=(len(cases)+23)//24+(len(negative)+23)//24+4
    assert len(re.findall(r'\[Test\] procedure ',fixture))==groups
    assert fixture.count('TDUnitX.RegisterTestFixture(TDisassemblerX8632ExtendedTests)')==1
    source=(ROOT/'Source/NativeAsm.Disassembler.pas').read_text(encoding='utf-8-sig')
    assert source.count('function TryDecodeOnly32Extended(')==1
    assert source.index('and not TryDecodeOnly32Extended(Code, BaseAddress, Offset, Info)') < source.index('and not TryDecodeOnly32Simd(Code, BaseAddress, Offset, Info)')
    assert "if Result and PrefixLock then Info.Text := 'lock ' + Info.Text;" in source
    assert "PrefixLock and (Name <> 'cmpxchg8b')" in source
    dpr=(ROOT/'Tests/NativeAsmDUnitXTests.dpr').read_text(encoding='utf-8-sig')
    dproj=(ROOT/'Tests/NativeAsmDUnitXTests.dproj').read_text(encoding='utf-8-sig')
    assert dpr.count('NativeAsm.Tests.Disassembler.X86_32_Extended')==2
    assert dproj.count('NativeAsm.Tests.Disassembler.X86_32_Extended')==1
    for p in (ROOT/'Source/NativeAsm.Disassembler.pas',ROOT/'Tests/NativeAsmDUnitXTests.dpr',ROOT/'Tests/NativeAsmDUnitXTests.dproj',FIXTURE):
        raw=p.read_bytes()
        assert b'\r\n' in raw and b'\n' not in raw.replace(b'\r\n',b''),p
        assert max(map(len,raw.splitlines()))<=1023,p
    print('static:',len(cases),'positive',len(negative),'negative',len(set(c['name'] for c in cases)),'names',groups,'methods')
    return cases


def check_assembler(cases):
    with tempfile.TemporaryDirectory() as td:
        p=Path(td)
        source='.intel_syntax noprefix\n.code32\n.text\n'+''.join(f'case_{i}:\n{c["asm"]}\n' for i,c in enumerate(cases))+f'case_{len(cases)}:\n'
        (p/'ref.s').write_text(source,encoding='ascii')
        subprocess.run(['as','--32','-o',str(p/'ref.o'),str(p/'ref.s')],check=True,capture_output=True,text=True)
        subprocess.run(['objcopy','-O','binary','-j','.text',str(p/'ref.o'),str(p/'ref.bin')],check=True)
        sym=subprocess.run(['nm','-n',str(p/'ref.o')],check=True,capture_output=True,text=True).stdout
        positions={int(i):int(a,16) for a,i in re.findall(r'^([a-f0-9]+)\s+\w\s+case_(\d+)\s*$',sym,re.M)}
        assert len(positions)==len(cases)+1
        binary=(p/'ref.bin').read_bytes()
        listing=subprocess.run(['objdump','-w','-d','-Mintel',str(p/'ref.o')],check=True,capture_output=True,text=True).stdout
        names={int(a,16):n for a,n in re.findall(r'^\s*([0-9a-f]+):\s+(?:[0-9a-f]{2}\s+)+([a-z0-9]+)\b',listing,re.M)}
        aliases=0
        for i,c in enumerate(cases):
            assert binary[positions[i]:positions[i+1]]==bytes.fromhex(c['hex']),(i,c)
            expected=c['name']
            if expected in ('sgdt','sidt','lgdt','lidt'):
                expected+='d'
                aliases+=1
            assert names.get(positions[i])==expected,(i,c,names.get(positions[i]))
        print('GNU as --32:',len(cases),'byte matches; GNU objdump:',len(cases),'name matches;',aliases,'32-bit table aliases')


def check_capstone(cases,exe):
    r=subprocess.run([str(exe)],input='\n'.join(c['hex'] for c in cases)+'\n',check=True,text=True,capture_output=True)
    lines=r.stdout.splitlines()
    assert len(lines)==len(cases)
    aliases=0
    for c,l in zip(cases,lines):
        length,name,_=l.split('|',2)
        expected=c['name']
        if expected in ('fucomip','fcomip'):
            expected=expected.replace('ip','pi')
            aliases+=1
        assert (int(length),name)==(len(bytes.fromhex(c['hex'])),expected),(c,l)
    print('Capstone:',len(cases),'length/name matches;',aliases,'x87 aliases')


if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('--external',action='store_true');ap.add_argument('--capstone-exe',type=Path);args=ap.parse_args()
    cases=check_static()
    if args.external:check_assembler(cases)
    if args.capstone_exe:check_capstone(cases,args.capstone_exe)
