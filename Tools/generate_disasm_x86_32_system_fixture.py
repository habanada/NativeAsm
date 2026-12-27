from pathlib import Path
import argparse,json,hashlib,re,subprocess,tempfile
ROOT=Path(__file__).resolve().parent.parent
CASES=[]
NEG=[]
def add(name,h,asm,ext='SYSTEM',operands=''):
    raw=bytes.fromhex(h)
    assert 1<=len(raw)<=15 and (32,raw) not in {(32,bytes.fromhex(x['hex'])) for x in CASES}
    CASES.append({'id':len(CASES),'mode':32,'mnemonic':name,'hex':raw.hex(' '),'asm':asm,'operands':operands,'extension':ext})
def invalid(h):
    raw=bytes.fromhex(h)
    assert 1<=len(raw)<=15
    if (32,raw.hex(' ')) not in {(x['mode'],x['hex']) for x in NEG}:NEG.append({'id':len(NEG),'mode':32,'hex':raw.hex(' ')})
fixed=[('vmcall','0f 01 c1','VMX'),('vmlaunch','0f 01 c2','VMX'),('vmresume','0f 01 c3','VMX'),('vmxoff','0f 01 c4','VMX'),('monitor','0f 01 c8','MONITOR'),('mwait','0f 01 c9','MONITOR'),('clac','0f 01 ca','SMAP'),('stac','0f 01 cb','SMAP'),('xgetbv','0f 01 d0','XSAVE'),('xsetbv','0f 01 d1','XSAVE'),('xend','0f 01 d5','RTM'),('xtest','0f 01 d6','RTM'),('serialize','0f 01 e8','SERIALIZE'),('rdpkru','0f 01 ee','PKU'),('wrpkru','0f 01 ef','PKU'),('rdtscp','0f 01 f9','RDTSCP'),('clzero','0f 01 fc','CLZERO'),('syscall','0f 05','SYSCALL'),('sysret','0f 07','SYSCALL'),('wrmsr','0f 30','MSR'),('rdtsc','0f 31','TSC'),('rdmsr','0f 32','MSR'),('rdpmc','0f 33','PMC'),('sysenter','0f 34','SYSENTER'),('sysexit','0f 35','SYSENTER'),('getsec','0f 37','SMX'),('cpuid','0f a2','CPUID'),('rsm','0f aa','SMM'),('wbnoinvd','f3 0f 09','WBNOINVD'),('endbr32','f3 0f 1e fb','CET')]
for name,h,ext in fixed:add(name,h,name,ext)
reg32=['eax','ecx','edx','ebx','esp','ebp','esi','edi']
reg16=['ax','cx','dx','bx','sp','bp','si','di']
for name,sub,ext in [('rdrand',6,'RDRAND'),('rdseed',7,'RDSEED')]:
    for i in range(8):
        add(name,f'0f c7 {0xc0+sub*8+i:02x}',f'{name} {reg32[i]}',ext,reg32[i])
        add(name,f'66 0f c7 {0xc0+sub*8+i:02x}',f'{name} {reg16[i]}',ext,reg16[i])
for i in range(8):add('rdpid',f'f3 0f c7 {0xf8+i:02x}',f'rdpid {reg32[i]}','RDPID',reg32[i])
RM=[('00','[eax]'),('01','[ecx]'),('02','[edx]'),('03','[ebx]'),('04 24','[esp]'),('05 78 56 34 12','[0x12345678]'),('45 10','[ebp+0x10]'),('46 f0','[esi-0x10]'),('47 7f','[edi+0x7f]'),('44 8b 20','[ebx+ecx*4+0x20]'),('44 f2 c0','[edx+esi*8-0x40]'),('84 8b 34 12 00 00','[ebx+ecx*4+0x1234]')]
RM16=[('00','[bx+si]'),('01','[bx+di]'),('02','[bp+si]'),('03','[bp+di]'),('40 20','[bx+si+0x20]'),('43 f0','[bp+di-0x10]'),('06 78 56','[0x5678]')]
for name,op,group in [('xsave','ae',4),('xrstor','ae',5),('xsaveopt','ae',6),('xrstors','c7',3),('xsavec','c7',4),('xsaves','c7',5)]:
    for h,operand in RM:
        data=bytes.fromhex(h); mod=bytes([(data[0]+group*8)])+data[1:]
        add(name,'0f '+op+' '+mod.hex(' '),f'{name} {operand}','XSAVE',operand.replace('0x','$'))
    for h,operand in RM16:
        data=bytes.fromhex(h);mod=bytes([data[0]+group*8])+data[1:]
        add(name,'67 0f '+op+' '+mod.hex(' '),f'addr16 {name} {operand}','XSAVE',operand.replace('0x','$'))
    for seg,pre in [('fs','64'),('gs','65')]:
        add(name,f'{pre} 0f {op} {0x40+group*8:02x} 20',f'{name} {seg}:[eax+0x20]','XSAVE',f'{seg}:[eax+$20]')
for name,group in [('xsave',4),('xrstor',5),('xsaveopt',6)]:
    for rm,operand in ((6,'esi'),(7,'edi')):
        add(name,f'0f ae {group*8+rm:02x}',f'{name} [{operand}]','XSAVE',f'[{operand}]')
for h,operand in RM+RM16:
    for pref,typ in [('', 'DWORD'),('66', 'WORD')]:
        data=bytes.fromhex(h);mod=bytes([data[0]])+data[1:]
        addr16=(h,operand) in RM16
        hpre=(('67 ' if addr16 else '')+('66 ' if pref else ''))
        add('nop',hpre+'0f 1f '+mod.hex(' '),f'{"addr16 " if addr16 else ""}nop {typ} PTR {operand}','NOP',f'{typ.lower()} ptr {operand}')
for i in range(8):
    for pref,bits in [('',32),('66',16)]:
        add('nop',(pref+' ' if pref else '')+f'0f 1f {0xc0+i:02x}',f'nop {reg16[i] if bits==16 else reg32[i]}','NOP')
for imm in (0,1,7,0x7f,0x80,0xfe,0xff):add('xabort',f'c6 f8 {imm:02x}',f'xabort {imm}','RTM',f'${imm:02X}')
for width in (2,4):
    for delta in (0,1,2,7,0x7f,0x80,0x1234,-1,-2,-7,-0x80,-0x1234,0x7fff,-0x8000):
        h=('66 ' if width==2 else '')+'c7 f8 '+(delta&((1<<(width*8))-1)).to_bytes(width,'little').hex(' ')
        add('xbegin',h,'.byte '+','.join(hex(x) for x in bytes.fromhex(h)),'RTM')
add('vmptrld','0f c7 30','vmptrld qword ptr [eax]','VMX','qword ptr [eax]')
add('vmptrst','0f c7 38','vmptrst qword ptr [eax]','VMX','qword ptr [eax]')
add('ptwrite','f3 0f ae 20','ptwrite dword ptr [eax]','PTWRITE','dword ptr [eax]')
for h in ['0f','0f 01','c6','c6 f8','c7','c7 f8','66 c7 f8','66 c7 f8 00','c7 f8 00 00 00','f0 c6 f8 01','f3 c6 f8 01','66 c6 f8 01','67 c6 f8 01','f2 c6 f8 01','67 c7 f8 00 00 00 00','f3 c7 f8 00 00 00 00','f0 c7 f8 00 00 00 00','f0 0f 01 ee','f3 0f 01 ee','66 0f 01 ee','f2 0f 01 ee','f0 0f 01 d5','66 0f 01 d5','f3 0f 01 d5','f0 0f 01 d6','f3 0f 01 d6','66 0f 01 d6','f0 0f c7 f0','f3 0f c7 f0','66 f3 0f c7 f8','0f ae e0','66 0f ae 20','f0 0f ae 20','0f 1f','0f 1f 08','0f 1f 10','0f 1f 18','0f 1f 20','0f 1f 28','0f 1f 30','0f 1f 38','f0 0f 1f 00','f3 0f 1f 00','0f 1e fb','f3 0f 1e fa','66 f3 0f 1e fb']:
    invalid(h)
for op in ('ae','c7'):
    for grp in ((4,5,6) if op=='ae' else (3,4,5)):
        for idx in range(8):invalid('0f '+op+f' {0xc0+grp*8+idx:02x}')
PREVIOUS_POSITIVES = frozenset({'0f 1f 00', '0f 34', '0f a2', '0f 31', '0f 35', '0f 30', '0f 32', '0f 33'})
PREVIOUS_NEGATIVES = frozenset({'0f ae e7', '0f ae e3', '0f ae e2', '0f ae e0', '0f ae e5', '0f ae e4', '0f ae ef', '0f 1f', '0f ae ed', '0f ae ee', 'c6', '0f ae e6', '0f ae e8', '0f ae ec', '0f ae f0', '0f ae e1', '0f ae eb', 'c7', '0f ae ea', '0f', '0f ae e9'})
CASES[:] = [x for x in CASES if x['hex'] not in PREVIOUS_POSITIVES]
NEG[:] = [x for x in NEG if x['hex'] not in PREVIOUS_NEGATIVES]
for i,c in enumerate(CASES):c['id']=i
for i,c in enumerate(NEG):c['id']=i
assert not {(x['mode'],x['hex']) for x in CASES}&{(x['mode'],x['hex']) for x in NEG}
G=ROOT/'Tools/disasm_x86_32_system_golden.json';N=ROOT/'Tools/disasm_x86_32_system_negative.json';T=ROOT/'Tests/DUnitX/NativeAsm.Tests.Disassembler.X86_32_System.pas'
def jsonb(c):return (json.dumps({'version':1,'cases':c},indent=2)+'\n').encode()
L=[]
def e(s=''):L.append(s)
e('unit NativeAsm.Tests.Disassembler.X86_32_System;');e();e('interface');e();e('uses');e('  System.SysUtils,');e('  DUnitX.TestFramework,');e('  NativeAsm.Disassembler;');e();e('type');e('  [TestFixture]');e('  TDisassemblerX86_32_SystemTests = class');e('  private');e('    procedure Check(const Hex, Mnemonic: string);');e('    procedure CheckInvalid(const Hex: string);');e('  public')
for i in range((len(CASES)+23)//24):e(f'    [Test] procedure ValidGroup{i+1};')
for i in range((len(NEG)+31)//32):e(f'    [Test] procedure InvalidGroup{i+1};')
e('    [Test] procedure TargetAndMetadata;');e('  end;');e();e('implementation');e();e('function DecodeHex(const Hex: string): TBytes;');e('var I: Integer; S: string;');e('begin');e("  S := StringReplace(Hex, ' ', '', [rfReplaceAll]);");e('  SetLength(Result, Length(S) div 2);');e("  for I := 0 to High(Result) do Result[I] := Byte(StrToInt('$' + Copy(S, I * 2 + 1, 2)));");e('end;');e()
e('procedure TDisassemblerX86_32_SystemTests.Check(const Hex, Mnemonic: string);');e('var Info: TNativeAsmDisasmInstruction; Code: TBytes;');e('begin');e('  Code := DecodeHex(Hex);');e('  Assert.IsTrue(TNativeAsmDisassembler.DecodeOne(Code, $400000, 0, Info, dm32));');e('  Assert.IsFalse(Info.IsData);');e('  Assert.AreEqual(Mnemonic, Info.Mnemonic);');e('  Assert.AreEqual(Integer(Length(Code)), Info.Size);');e('  Assert.AreEqual(-1, Info.FormIndex);');e('  Assert.AreEqual(Ord(ddbDecodeOnly), Ord(Info.Database));');e("  Assert.AreEqual('decode-only', Info.SourceEncoding);");e('end;');e()
e('procedure TDisassemblerX86_32_SystemTests.CheckInvalid(const Hex: string);');e('var Info: TNativeAsmDisasmInstruction;');e('begin');e('  Assert.IsTrue(TNativeAsmDisassembler.DecodeOne(DecodeHex(Hex), $400000, 0, Info, dm32));');e('  Assert.IsTrue(Info.IsData);');e('  Assert.AreEqual(1, Info.Size);');e('end;');e()
for i in range(0,len(CASES),24):
    e(f'procedure TDisassemblerX86_32_SystemTests.ValidGroup{i//24+1};');e('begin')
    for c in CASES[i:i+24]:e(f"  Check('{c['hex']}', '{c['mnemonic']}');")
    e('end;');e()
for i in range(0,len(NEG),32):
    e(f'procedure TDisassemblerX86_32_SystemTests.InvalidGroup{i//32+1};');e('begin')
    for c in NEG[i:i+32]:e(f"  CheckInvalid('{c['hex']}');")
    e('end;');e()
e('procedure TDisassemblerX86_32_SystemTests.TargetAndMetadata;');e('var Info: TNativeAsmDisasmInstruction;');e('begin')
for h,expected,sz in [('c7 f8 00 00 00 00','$400006',6),('c7 f8 ff ff ff ff','$400005',6),('66 c7 f8 00 00','$400005',5)]:
    e(f"  Assert.IsTrue(TNativeAsmDisassembler.DecodeOne(DecodeHex('{h}'), $400000, 0, Info, dm32));")
    e("  Assert.AreEqual('xbegin', Info.Mnemonic);")
    e('  Assert.IsTrue(Info.HasTarget);')
    e(f'  Assert.AreEqual(UInt64({expected}), UInt64(Info.TargetAddress));')
    e(f'  Assert.AreEqual({sz}, Info.Size);')
for h,operand in [('0f c7 f0','eax'),('66 0f c7 f1','cx'),('f3 0f c7 f8','eax'),('0f ae 20','[eax]'),('67 0f ae 20','[bx+si]'),('0f 1f c0','eax')]:
    e(f"  Assert.IsTrue(TNativeAsmDisassembler.DecodeOne(DecodeHex('{h}'), $400000, 0, Info, dm32));")
    e(f"  Assert.AreEqual('{operand}', Info.OperandText);")
e('end;');e();e('initialization');e('  TDUnitX.RegisterTestFixture(TDisassemblerX86_32_SystemTests);');e('end.')
PAS=('\r\n'.join(L)+'\r\n').encode()
def run_external():
    asm='.intel_syntax noprefix\n.code32\n.text\n'+'\n'.join(f'case_{i}:\n  {c["asm"]}' for i,c in enumerate(CASES))+f'\ncase_{len(CASES)}:\n'
    with tempfile.TemporaryDirectory() as tmp:
        p=Path(tmp);(p/'a.s').write_text(asm)
        r=subprocess.run(['as','--32','-o',str(p/'a.o'),str(p/'a.s')],capture_output=True,text=True)
        if r.returncode:raise ValueError(r.stderr)
        subprocess.run(['objcopy','-O','binary','--only-section=.text',str(p/'a.o'),str(p/'a.bin')],check=True,capture_output=True)
        sym=subprocess.check_output(['nm','-n',str(p/'a.o')],text=True)
        offs={int(i):int(addr,16) for addr,i in re.findall(r'^([0-9a-f]+)\s+\w\s+case_(\d+)\s*$',sym,re.M)}
        assert len(offs)==len(CASES)+1
        blob=(p/'a.bin').read_bytes()
        listing=subprocess.check_output(['objdump','-w','-d','-Mintel',str(p/'a.o')],text=True)
        names={int(addr,16):name for addr,name in re.findall(r'^\s*([0-9a-f]+):\s+(?:[0-9a-f]{2}\s+)+([a-z0-9]+)\b',listing,re.M)}
        for i,c in enumerate(CASES):
            actual=blob[offs[i]:offs[i+1]];expected=bytes.fromhex(c['hex'])
            assert actual==expected,(i,c['asm'],actual.hex(),expected.hex())
            name=names.get(offs[i])
            assert name==c['mnemonic'] or (c['mnemonic']=='xbegin' and name=='xbeginw'),(i,c['asm'],name)
    print('GNU as',len(CASES)-28,'assembled forms; GNU objdump',len(CASES),'matching boundaries/mnemonics; 28 fixed-displacement RTM encodings')
def main():
    p=argparse.ArgumentParser();p.add_argument('--check',action='store_true');p.add_argument('--external',action='store_true');a=p.parse_args()
    for path,data in {G:jsonb(CASES),N:jsonb(NEG),T:PAS}.items():
        if a.check:assert path.read_bytes()==data,path
        else:path.write_bytes(data)
    if a.external:run_external()
    print('Cases:',len(CASES),'positive',len(NEG),'negative',sum('[Test] procedure' in line for line in L),'methods')
if __name__=='__main__':main()
