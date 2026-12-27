from pathlib import Path
import argparse,json,re,subprocess,tempfile
ROOT=Path(__file__).resolve().parent.parent
SELECTORS=[('pi2fw',0x0c),('pi2fd',0x0d),('pf2iw',0x1c),('pf2id',0x1d),('pfnacc',0x8a),('pfpnacc',0x8e),('pfcmpge',0x90),('pfmin',0x94),('pfrcp',0x96),('pfrsqrt',0x97),('pfsub',0x9a),('pfadd',0x9e),('pfcmpgt',0xa0),('pfmax',0xa4),('pfrcpit1',0xa6),('pfrsqit1',0xa7),('pfsubr',0xaa),('pfacc',0xae),('pfcmpeq',0xb0),('pfmul',0xb4),('pfrcpit2',0xb6),('pmulhrw',0xb7),('pswapd',0xbb),('pavgusb',0xbf)]
SOURCES=[('ca','mm1, mm2'),('f8','mm7, mm0'),('50 10','mm2, QWORD PTR [eax+0x10]'),('5c 8b 20','mm3, QWORD PTR [ebx+ecx*4+0x20]'),('6d f0','mm5, QWORD PTR [ebp-0x10]'),('74 c2 24','mm6, QWORD PTR [edx+eax*8+0x24]')]
PREFS=[('',''),('64','fs:')]
CASES=[]
def add(mode,mnem,hextext,asm,operands):
    raw=bytes.fromhex(hextext)
    assert 1<=len(raw)<=15
    CASES.append(dict(id=len(CASES),mode=mode,mnemonic=mnem,hex=raw.hex(' '),asm=asm,operands=operands,extension=('RTM' if mode==64 else 'XOP' if raw[0]==0x8f else '3DNow')))
for name,sel in SELECTORS:
    for data,oper in SOURCES:
        add(32,name,f'0f 0f {data} {sel:02x}',f'{name} {oper}',oper.lower().replace('qword ptr','qword ptr'))
    add(32,name,f'64 0f 0f 50 10 {sel:02x}',f'{name} mm2, QWORD PTR fs:[eax+0x10]','mm2, qword ptr fs:[eax+$10]')
    add(32,name,f'67 0f 0f 40 20 {sel:02x}',f'{name} mm0, QWORD PTR [bx+si+0x20]','mm0, qword ptr [bx+si+$20]')
    add(32,name,f'67 0f 0f 43 f0 {sel:02x}',f'{name} mm0, QWORD PTR [bp+di-0x10]','mm0, qword ptr [bp+di-$10]')
for name,base in [('prefetch',0x00),('prefetchw',0x08),('prefetchwt1',0x10)]:
    for data,asm in [('00','[eax]'),('45 10','[ebp+0x10]'),('44 8b 20','[ebx+ecx*4+0x20]')]:
        mod=bytes.fromhex(data)
        r=bytes([mod[0]+base])+mod[1:]
        add(32,name,'0f 0d '+r.hex(' '),f'{name} BYTE PTR {asm}',asm.replace('0x10','$10').replace('0x20','$20'))
    add(32,name,f'67 0f 0d {0x40+base:02x} 20',f'{name} BYTE PTR [bx+si+0x20]','[bx+si+$20]')
add(32,'femms','0f 0e','femms','')
for name,opcode,oper in [('prefetchwt1','0f 0d 10','BYTE PTR [rax]'),('prefetchwt1','0f 0d 50 10','BYTE PTR [rax+0x10]')]:
    add(64,name,opcode,f'{name} {oper}','')
for imm in [0,1,0x7f,0x80,0xff]:
    add(64,'xabort',f'c6 f8 {imm:02x}',f'xabort {imm}',f'${imm:02X}')
for disp in [0,1,-1,0x1234,-0x1234]:
    for width in [2,4]:
        if width==2:
            raw=b'\x66\xc7\xf8'+(disp&0xffff).to_bytes(2,'little')
            asm='.byte '+','.join(hex(x) for x in raw)
        else:
            raw=b'\xc7\xf8'+(disp&0xffffffff).to_bytes(4,'little')
            asm='.byte '+','.join(hex(x) for x in raw)
        add(64,'xbegin',raw.hex(' '),asm,'')

XOP_MAP8_FOUR=[('vpmacssww',0x85),('vpmacsswd',0x86),('vpmacssdql',0x87),('vpmacssdd',0x8e),('vpmacssdqh',0x8f),('vpmacsww',0x95),('vpmacswd',0x96),('vpmacsdql',0x97),('vpmacsdd',0x9e),('vpmacsdqh',0x9f),('vpcmov',0xa2),('vpperm',0xa3),('vpmadcsswd',0xa6),('vpmadcswd',0xb6)]
XOP_MAP8_IMM=[('vprotb',0xc0),('vprotw',0xc1),('vprotd',0xc2),('vprotq',0xc3)]
XOP_MAP9_FRZ=[('vfrczps',0x80),('vfrczpd',0x81),('vfrczss',0x82),('vfrczsd',0x83)]
XOP_MAP9_VAR=[('vprotb',0x90),('vprotw',0x91),('vprotd',0x92),('vprotq',0x93),('vpshlb',0x94),('vpshlw',0x95),('vpshld',0x96),('vpshlq',0x97),('vpshab',0x98),('vpshaw',0x99),('vpshad',0x9a),('vpshaq',0x9b)]
XOP_MAP9_TWO=[('vphaddbw',0xc1),('vphaddbd',0xc2),('vphaddbq',0xc3),('vphaddwd',0xc6),('vphaddwq',0xc7),('vphadddq',0xcb),('vphaddubw',0xd1),('vphaddubd',0xd2),('vphaddubq',0xd3),('vphadduwd',0xd6),('vphadduwq',0xd7),('vphaddudq',0xdb),('vphsubbw',0xe1),('vphsubwd',0xe2),('vphsubdq',0xe3)]
for name,op in XOP_MAP8_FOUR:
    for hexrm,suffix in [('cb','xmm3'),('48 10','XMMWORD PTR [eax+0x10]')]:
        asm=f'{name} xmm1, xmm2, {suffix}, xmm4'
        add(32,name,f'8f e8 68 {op:02x} {hexrm} 40',asm,'')
for name,op in XOP_MAP8_IMM:
    for hexrm,suffix in [('ca','xmm2'),('48 10','XMMWORD PTR [eax+0x10]')]:
        add(32,name,f'8f e8 78 {op:02x} {hexrm} 07',f'{name} xmm1, {suffix}, 7','')
for name,op in XOP_MAP9_FRZ:
    for hexrm,suffix in [('ca','xmm2'),('48 10',('DWORD PTR' if op==0x82 else 'QWORD PTR' if op==0x83 else 'XMMWORD PTR')+' [eax+0x10]')]:
        add(32,name,f'8f e9 78 {op:02x} {hexrm}',f'{name} xmm1, {suffix}','')
for name,op in XOP_MAP9_VAR:
    for hexrm,suffix in [('ca','xmm2'),('48 10','XMMWORD PTR [eax+0x10]')]:
        add(32,name,f'8f e9 60 {op:02x} {hexrm}',f'{name} xmm1, {suffix}, xmm3','')
for name,op in XOP_MAP9_TWO:
    for hexrm,suffix in [('ca','xmm2'),('48 10','XMMWORD PTR [eax+0x10]')]:
        add(32,name,f'8f e9 78 {op:02x} {hexrm}',f'{name} xmm1, {suffix}','')
NEG=[]
def neg(mode,data):
    raw=bytes.fromhex(data)
    assert 0<len(raw)<=15
    NEG.append(dict(id=len(NEG),mode=mode,hex=raw.hex(' ')))
for suffix in ['00','01','02','03','04','05','06','07','08','09','0a','0b','0e','0f','10','11','12','13','14','15','16','17','18','19','1a','1b','1e','1f','20','21','22','23','24','25','26','27','28','29','2a','2b','2c','2d','2e','2f','30','31','32','33','34','35','36','37','38','39','3a','3b','3c','3d','3e','3f','40','41','42','43','44','45','46','47','48','49','4a','4b','4c','4d','4e','4f','50','51','52','53','54','55','56','57','58','59','5a','5b','5c','5d','5e','5f','60','61','62','63','64','65','66','67','68','69','6a','6b','6c','6d','6e','6f','70','71','72','73','74','75','76','77','78','79','7a','7b','7c','7d','7e','7f','80','81','82','83','84','85','86','87','88','89','8b','8c','8d','8f','91','92','93','95','98','99','9b','9c','9d','9f','a1','a2','a3','a5','a8','a9','ab','ac','ad','af','b1','b2','b3','b5','b8','b9','ba','bc','bd','be','c0','c1','c2','c3','c4','c5','c6','c7','c8','c9','cb','cc','cd','ce','cf','d0','d1','d2','d3','d4','d5','d6','d7','d8','d9','da','db','dc','dd','de','df','e0','e1','e2','e3','e4','e5','e6','e7','e8','e9','ea','eb','ec','ed','ee','ef','f0','f1','f2','f3','f4','f5','f6','f7','f8','f9','fa','fb','fc','fd','fe','ff']:
    neg(32,'0f 0f ca '+suffix)
for data in ['0f 0f ca','0f 0f 50 10','0f 0d','0f 0d c0','0f 0d c8','0f 0d 18','f0 0f 0e','f3 0f 0e','66 0f 0e','f0 0f 0f ca 9e','f3 0f 0f ca 9e','66 0f 0f ca 9e','f0 0f 0d 08','f2 0f 0d 08','67 0f 0f 40']:
    neg(32,data)
for data in ['c6','c6 f8','c7','c7 f8','c7 f8 00 00 00','66 c7 f8','66 c7 f8 00','f0 c6 f8 00','f3 c6 f8 00','66 c6 f8 00','f0 c7 f8 00 00 00 00','f3 c7 f8 00 00 00 00','67 c6 f8 00','67 c7 f8 00 00 00 00']:
    neg(64,data)
assert not set((x['mode'],x['hex']) for x in CASES)&set((x['mode'],x['hex']) for x in NEG)
GOLDEN32=ROOT/'Tools/disasm_x86_32_amd_golden.json'
NEGATIVE32=ROOT/'Tools/disasm_x86_32_amd_negative.json'
GOLDEN64=ROOT/'Tools/disasm_rtm64_golden.json'
NEGATIVE64=ROOT/'Tools/disasm_rtm64_negative.json'
UNIT=ROOT/'Tests/DUnitX/NativeAsm.Tests.Disassembler.Amd32Rtm64.pas'
def json_bytes(xs):return (json.dumps({'version':1,'cases':xs},indent=2)+'\n').encode('utf-8')
L=[]
def emit(s=''):L.append(s)
emit('unit NativeAsm.Tests.Disassembler.Amd32Rtm64;');emit();emit('interface');emit();emit('uses');emit('  System.SysUtils,');emit('  DUnitX.TestFramework,');emit('  NativeAsm.Disassembler;');emit();emit('type');emit('  [TestFixture]');emit('  TDisassemblerAmd32Rtm64Tests = class');emit('  private');emit('    procedure Check(const Hex, Mnemonic: string; Mode: TNativeAsmDisasmMode);');emit('    procedure CheckInvalid(const Hex: string; Mode: TNativeAsmDisasmMode);');emit('  public')
for i in range((len(CASES)+23)//24):emit(f'    [Test] procedure ValidGroup{i+1};')
for i in range((len(NEG)+31)//32):emit(f'    [Test] procedure InvalidGroup{i+1};')
emit('    [Test] procedure OperandsAndTargets;');emit('    [Test] procedure ModeIsolation;');emit('  end;');emit();emit('implementation');emit()
emit('function DecodeHex(const Hex: string): TBytes;');emit('var I: Integer; S: string;');emit('begin');emit("  S := StringReplace(Hex, ' ', '', [rfReplaceAll]);");emit('  SetLength(Result, Length(S) div 2);');emit("  for I := 0 to High(Result) do Result[I] := Byte(StrToInt('$' + Copy(S, I * 2 + 1, 2)));" );emit('end;');emit()
emit('procedure TDisassemblerAmd32Rtm64Tests.Check(const Hex, Mnemonic: string; Mode: TNativeAsmDisasmMode);');emit('var Info: TNativeAsmDisasmInstruction; Code: TBytes;');emit('begin');emit('  Code := DecodeHex(Hex);');emit('  Assert.IsTrue(TNativeAsmDisassembler.DecodeOne(Code, $400000, 0, Info, Mode));');emit('  Assert.IsFalse(Info.IsData);');emit('  Assert.AreEqual(Mnemonic, Info.Mnemonic);');emit('  Assert.AreEqual(Integer(Length(Code)), Info.Size);');emit("  if (Mode = dm64) and (Mnemonic = 'prefetchwt1') then");emit('  begin');emit('    Assert.IsTrue(Info.Database = ddbCore);');emit('    Assert.IsTrue(Info.FormIndex >= 0);');emit('    Assert.IsTrue(Info.HasNativeMetadata);');emit("    Assert.AreEqual('prefetchwt1 R:mem', Info.SourceSignature);");emit('  end');emit('  else');emit('  begin');emit('    Assert.IsTrue(Info.Database = ddbDecodeOnly);');emit('    Assert.AreEqual(-1, Info.FormIndex);');emit("    Assert.AreEqual('decode-only', Info.SourceEncoding);");emit("    Assert.IsTrue((Info.Extension = '3DNow') or (Info.Extension = 'XOP') or (Info.Extension = 'RTM'));");emit('  end;');emit('end;');emit()
emit('procedure TDisassemblerAmd32Rtm64Tests.CheckInvalid(const Hex: string; Mode: TNativeAsmDisasmMode);');emit('var Info: TNativeAsmDisasmInstruction;');emit('begin');emit('  Assert.IsTrue(TNativeAsmDisassembler.DecodeOne(DecodeHex(Hex), $400000, 0, Info, Mode));');emit('  Assert.IsTrue(Info.IsData);');emit('  Assert.AreEqual(1, Info.Size);');emit('end;');emit()
for i in range(0,len(CASES),24):
    emit(f'procedure TDisassemblerAmd32Rtm64Tests.ValidGroup{i//24+1};');emit('begin')
    for c in CASES[i:i+24]:emit(f"  Check('{c['hex']}', '{c['mnemonic']}', dm{c['mode']});")
    emit('end;');emit()
for i in range(0,len(NEG),32):
    emit(f'procedure TDisassemblerAmd32Rtm64Tests.InvalidGroup{i//32+1};');emit('begin')
    for c in NEG[i:i+32]:emit(f"  CheckInvalid('{c['hex']}', dm{c['mode']});")
    emit('end;');emit()
emit('procedure TDisassemblerAmd32Rtm64Tests.OperandsAndTargets;');emit('var Info: TNativeAsmDisasmInstruction;');emit('begin')
for h,mode,name,operand in [('0f 0f ca 9e',32,'pfadd','mm1, mm2'),('0f 0f 50 10 9e',32,'pfadd','mm2, qword ptr [eax+$10]'),('64 0f 0f 50 10 9e',32,'pfadd','mm2, qword ptr fs:[eax+$10]'),('67 0f 0f 40 20 9e',32,'pfadd','mm0, qword ptr [bx+si+$20]'),('c6 f8 7f',64,'xabort','$7F')]:
    emit(f"  Assert.IsTrue(TNativeAsmDisassembler.DecodeOne(DecodeHex('{h}'), $400000, 0, Info, dm{mode}));")
    emit(f"  Assert.AreEqual('{name}', Info.Mnemonic);")
    emit(f"  Assert.AreEqual('{operand}', Info.OperandText);")
for h,target,size in [('c7 f8 00 00 00 00','$400006',6),('c7 f8 ff ff ff ff','$400005',6),('66 c7 f8 00 00','$400005',5)]:
    emit(f"  Assert.IsTrue(TNativeAsmDisassembler.DecodeOne(DecodeHex('{h}'), $400000, 0, Info, dm64));")
    emit("  Assert.AreEqual('xbegin', Info.Mnemonic);")
    emit(f'  Assert.AreEqual({size}, Info.Size);')
    emit('  Assert.IsTrue(Info.HasTarget);')
    emit(f'  Assert.AreEqual(UInt64({target}), UInt64(Info.TargetAddress));')
emit('end;');emit()
emit('procedure TDisassemblerAmd32Rtm64Tests.ModeIsolation;');emit('var Info: TNativeAsmDisasmInstruction;');emit('begin');emit("  Assert.IsTrue(TNativeAsmDisassembler.DecodeOne(DecodeHex('0f 0f ca 9e'), 0, 0, Info, dm32));");emit("  Assert.AreEqual('pfadd', Info.Mnemonic);");emit("  Assert.IsTrue(TNativeAsmDisassembler.DecodeOne(DecodeHex('c7 f8 00 00 00 00'), 0, 0, Info, dm32));");emit('  Assert.IsFalse(Info.IsData);');emit("  Assert.AreEqual('xbegin', Info.Mnemonic);");emit('  Assert.IsTrue(Info.HasTarget);');emit('  Assert.AreEqual(UInt64(6), UInt64(Info.TargetAddress));');emit('end;');emit();emit('initialization');emit('  TDUnitX.RegisterTestFixture(TDisassemblerAmd32Rtm64Tests);');emit('end.')
PAS=('\r\n'.join(L)+'\r\n').encode('utf-8')
def run_external():
    for mode in (32,64):
        cases=[c for c in CASES if c['mode']==mode]
        asm='.intel_syntax noprefix\n.text\n'+('\n'.join(f'case_{i}:\n  {c["asm"]}' for i,c in enumerate(cases)))+f'\ncase_{len(cases)}:\n'
        with tempfile.TemporaryDirectory() as tmp:
            p=Path(tmp);(p/'a.s').write_text(asm)
            subprocess.run(['as',f'--{mode}','-o',str(p/'a.o'),str(p/'a.s')],check=True,capture_output=True)
            subprocess.run(['objcopy','-O','binary','--only-section=.text',str(p/'a.o'),str(p/'a.bin')],check=True,capture_output=True)
            sym=subprocess.check_output(['nm','-n',str(p/'a.o')],text=True)
            offsets={int(i):int(addr,16) for addr,i in re.findall(r'^([0-9a-f]+)\s+\w\s+case_(\d+)\s*$',sym,re.M)}
            assert len(offsets)==len(cases)+1
            blob=(p/'a.bin').read_bytes()
            for i,c in enumerate(cases):
                assert blob[offsets[i]:offsets[i+1]]==bytes.fromhex(c['hex']),(mode,i,c)
            print('GNU as',mode,len(cases),'exact bytes')
if __name__=='__main__':
    parser=argparse.ArgumentParser();parser.add_argument('--check',action='store_true');parser.add_argument('--external',action='store_true');args=parser.parse_args()
    contents={GOLDEN32:json_bytes([c for c in CASES if c['mode']==32]),NEGATIVE32:json_bytes([c for c in NEG if c['mode']==32]),GOLDEN64:json_bytes([c for c in CASES if c['mode']==64]),NEGATIVE64:json_bytes([c for c in NEG if c['mode']==64]),UNIT:PAS}
    for path,data in contents.items():
        if args.check:assert path.read_bytes()==data,path
        else:path.write_bytes(data)
    if args.external:run_external()
    print(len(CASES),'positive',len(NEG),'negative',len([x for x in L if '[Test] procedure' in x]),'DUnitX methods')
