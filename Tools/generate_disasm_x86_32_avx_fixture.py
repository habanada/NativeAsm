import argparse
import json
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
GOLDEN = ROOT / 'Tools/disasm_x86_32_avx_golden.json'
NEGATIVE = ROOT / 'Tools/disasm_x86_32_avx_negative.json'
FIXTURE = ROOT / 'Tests/DUnitX/NativeAsm.Tests.Disassembler.X86_32_AVX.pas'
cases = json.loads(GOLDEN.read_text(encoding='utf-8'))['cases']
known = {c['hex'] for c in cases}
invalid = []
seen = set()


def neg(code, reason):
    val = ' '.join(code.lower().split())
    if val not in known and val not in seen:
        seen.add(val)
        invalid.append({'id':len(invalid),'hex':val,'reason':reason})


def vex_pos(code):
    i=0
    while code[i] in (0x67,0x64,0x65,0x26,0x2e,0x36,0x3e):i+=1
    return i


for c in cases[::7]:
    neg('f0 ' + c['hex'], 'forbidden_lock')
for c in cases[::9]:
    neg('66 ' + c['hex'], 'legacy_mandatory_prefix')
for c in cases[::11]:
    neg('f2 ' + c['hex'], 'legacy_rep_prefix')
for c in cases[::13]:
    neg(' '.join(c['hex'].split()[:-1]), 'truncation')
for c in cases[::19]:
    neg(' '.join(['67']*14+c['hex'].split()), 'overlong')
for c in cases:
    if c['name'] in ('vaddss','vaddsd','vmulss','vmulsd','vsubss','vsubsd','vdivss','vdivsd','vminss','vminsd','vmaxss','vmaxsd','vsqrtss','vsqrtsd','vrcpss','vrsqrtss','vroundss','vroundsd'):
        b=bytearray.fromhex(c['hex']);i=vex_pos(b);k=i+1 if b[i]==0xc5 else i+2
        b[k]|=4
        neg(b.hex(' '),'scalar_l1')
for c in cases[::27]:
    if c['name'] not in ('vzeroupper','vzeroall'):
        b=bytearray.fromhex(c['hex']);i=vex_pos(b);k=i+1 if b[i]==0xc5 else i+2
        b[k]=(b[k]&0x87)|(14<<3)
        if c['name'] in ('vmovups','vmovupd','vmovaps','vmovapd','vmovdqa','vmovdqu','vmovntps','vmovntpd','vsqrtps','vsqrtpd','vrsqrtps','vrcpps','vpshufd','vpshufhw','vpshuflw','vroundps','vroundpd','vpbroadcastb','vpbroadcastw','vpbroadcastd'):
            neg(b.hex(' '),'reserved_vvvv')
for c in cases[::29]:
    if c['name'].startswith('vp'):
        b=bytearray.fromhex(c['hex']);i=vex_pos(b)
        if b[i] == 0xc5:
            b[i+1]=(b[i+1]&0xfc)|3
            neg(b.hex(' '),'invalid_pp')
        else:
            b[i+2]=(b[i+2]&0xfc)|0
            neg(b.hex(' '),'invalid_pp')
for c in cases:
    if c['name'] in ('vmovntps','vmovntpd'):
        b=bytearray.fromhex(c['hex']);i=vex_pos(b)
        op=i+(2 if b[i]==0xc5 else 3)
        neg(bytes(b[:op+1]+bytearray([0xc0|(b[op+1]&0x38)])).hex(' '),'movnt_register_forbidden')
for c in cases[::97]:
    b=bytearray.fromhex(c['hex']);i=vex_pos(b)
    if b[i] == 0xc4:
        b[i+1]=(b[i+1]&0xe0)|0
        neg(b.hex(' '),'unsupported_vex_map')
for c in cases[::101]:
    b=bytearray.fromhex(c['hex']);i=vex_pos(b)
    b[i+ (2 if b[i]==0xc5 else 3)] = 0xff
    neg(b.hex(' '),'unsupported_opcode')
negative_data=(json.dumps({'version':1,'mode':'x86-32','family':'AVX/AVX2','cases':invalid},indent=2)+'\n').encode('utf-8')

out=[]
def emit(x=''):out.append(x)
emit('unit NativeAsm.Tests.Disassembler.X86_32_AVX;');emit();emit('interface');emit();emit('uses');emit('  System.SysUtils,');emit('  DUnitX.TestFramework,');emit('  NativeAsm.Disassembler;');emit();emit('type');emit('  [TestFixture]');emit('  TDisassemblerX8632AVXTests = class');emit('  private');emit('    procedure Check(const Hex, Mnemonic, Extension: string);');emit('    procedure CheckInvalid(const Hex: string);');emit('    procedure CheckOperands(const Hex, OperandText: string);');emit('  public')
valid_groups=[cases[i:i+24] for i in range(0,len(cases),24)]
negative_groups=[invalid[i:i+24] for i in range(0,len(invalid),24)]
for i in range(len(valid_groups)):emit(f'    [Test] procedure ValidGroup{i+1};')
for i in range(len(negative_groups)):emit(f'    [Test] procedure InvalidGroup{i+1};')
for n in ('OperandFormatting','LegacyAmbiguity','ModeIsolation','TruncationAndMetadata','MixedStream'):emit(f'    [Test] procedure {n};')
emit('  end;');emit();emit('implementation');emit();emit('function ReadHex(const Hex: string): TBytes;');emit('var S: string; I: Integer;');emit('begin');emit("  S := StringReplace(Hex, ' ', '', [rfReplaceAll]);");emit('  SetLength(Result, Length(S) div 2);');emit("  for I := 0 to High(Result) do Result[I] := Byte(StrToInt('$' + Copy(S, I * 2 + 1, 2)));");emit('end;');emit()
emit('procedure TDisassemblerX8632AVXTests.Check(const Hex, Mnemonic, Extension: string);');emit('var Code: TBytes; Info: TNativeAsmDisasmInstruction; I: Integer;');emit('begin');emit('  Code := ReadHex(Hex);');emit('  Assert.IsTrue(TNativeAsmDisassembler.DecodeOne(Code, $10000000, 0, Info, dm32));');emit('  Assert.IsFalse(Info.IsData);');emit('  Assert.AreEqual(Mnemonic, Info.Mnemonic);');emit('  Assert.AreEqual(Integer(Length(Code)), Info.Size);');emit('  Assert.IsTrue(Info.Database = ddbDecodeOnly);');emit('  Assert.AreEqual(-1, Info.FormIndex);');emit("  Assert.AreEqual('decode-only', Info.SourceEncoding);");emit('  Assert.AreEqual(Extension, Info.Extension);');emit('  Assert.AreEqual(Integer(Length(Code)), Integer(Length(Info.Bytes)));');emit('  for I := 0 to High(Code) do Assert.AreEqual(Integer(Code[I]), Integer(Info.Bytes[I]));');emit('end;');emit()
emit('procedure TDisassemblerX8632AVXTests.CheckInvalid(const Hex: string);');emit('var Info: TNativeAsmDisasmInstruction;');emit('begin');emit('  Assert.IsTrue(TNativeAsmDisassembler.DecodeOne(ReadHex(Hex), 0, 0, Info, dm32));');emit('  Assert.IsTrue(Info.IsData);');emit('  Assert.AreEqual(1, Info.Size);');emit("  Assert.AreEqual('db', Info.Mnemonic);");emit('  Assert.IsTrue(Info.Database = ddbData);');emit('end;');emit()
emit('procedure TDisassemblerX8632AVXTests.CheckOperands(const Hex, OperandText: string);');emit('var Info: TNativeAsmDisasmInstruction;');emit('begin');emit('  Assert.IsTrue(TNativeAsmDisassembler.DecodeOne(ReadHex(Hex), 0, 0, Info, dm32));');emit('  Assert.IsFalse(Info.IsData);');emit('  Assert.AreEqual(OperandText, Info.OperandText);');emit('end;');emit()
for i,group in enumerate(valid_groups,1):
    emit(f'procedure TDisassemblerX8632AVXTests.ValidGroup{i};');emit('begin')
    for c in group:emit(f"  Check('{c['hex']}', '{c['name']}', '{c['extension']}');")
    emit('end;');emit()
for i,group in enumerate(negative_groups,1):
    emit(f'procedure TDisassemblerX8632AVXTests.InvalidGroup{i};');emit('begin')
    for c in group:emit(f"  CheckInvalid('{c['hex']}');")
    emit('end;');emit()
emit('procedure TDisassemblerX8632AVXTests.OperandFormatting;');emit('begin')
manual=[('c5 ec 58 cb','ymm1, ymm2, ymm3'),('c5 e9 58 cb','xmm1, xmm2, xmm3'),('c5 fc 10 4c 88 24','ymm1, ymmword ptr [eax+ecx*4+$24]'),('c4 e2 7d 58 4b 04','ymm1, dword ptr [ebx+$4]'),('c4 e3 6d 0f cb 07','ymm1, ymm2, ymm3, $07'),('c5 f8 77','')]
for code,operand in manual:emit(f"  CheckOperands('{code}', '{operand}');")
for c in cases[::19]:
    operands=c['asm'].partition(' ')[2]
    if operands and '[' not in operands and not operands.rsplit(',',1)[-1].strip().isdigit():
        emit(f"  CheckOperands('{c['hex']}', '{operands}');")
for c in cases[::71]:
    operands=c['asm'].partition(' ')[2]
    if '[' in operands:
        expected=operands.replace('0x','$').replace('0X','$')
        parts=expected.rsplit(', ',1)
        if len(parts)==2 and parts[1].isdigit():expected=parts[0]+', $'+format(int(parts[1]),'02X')
        emit(f"  CheckOperands('{c['hex']}', '{expected}');")
emit('end;');emit()
emit('procedure TDisassemblerX8632AVXTests.LegacyAmbiguity;');emit('var Info: TNativeAsmDisasmInstruction;');emit('begin')
for h,n in [('c4 00','les'),('c5 00','lds'),('c5 ec 58 cb','vaddps')]:
    emit(f"  Assert.IsTrue(TNativeAsmDisassembler.DecodeOne(ReadHex('{h}'), 0, 0, Info, dm32));");emit(f"  Assert.AreEqual('{n}', Info.Mnemonic);")
emit('end;');emit()
emit('procedure TDisassemblerX8632AVXTests.ModeIsolation;');emit('var A, B: TNativeAsmDisasmInstruction;');emit('begin');emit("  Assert.IsTrue(TNativeAsmDisassembler.DecodeOne(ReadHex('c5 ec 58 cb'), 0, 0, A, dm32));");emit("  Assert.AreEqual('vaddps', A.Mnemonic);");emit("  Assert.IsTrue(TNativeAsmDisassembler.DecodeOne(ReadHex('c5 ec 58 cb'), 0, 0, B, dm64));");emit("  Assert.AreEqual('vaddps', B.Mnemonic);");emit('  Assert.AreEqual(4, B.Size);');emit('end;');emit()
emit('procedure TDisassemblerX8632AVXTests.TruncationAndMetadata;');emit('var A: TNativeAsmDisasmInstruction;');emit('begin')
for h in ('c5 ec 58','c4 e3 6d 0f cb','c4 e2 7d 58','66 c5 ec 58 cb','f0 c5 ec 58 cb','67 67 67 67 67 67 67 67 67 67 67 67 c5 ec 58 cb'):
    emit(f"  Assert.IsTrue(TNativeAsmDisassembler.DecodeOne(ReadHex('{h}'), 0, 0, A, dm32));");emit('  Assert.IsTrue(A.IsData);')
emit("  Assert.IsTrue(TNativeAsmDisassembler.DecodeOne(ReadHex('c5 f8 77'), 0, 0, A, dm32));");emit("  Assert.AreEqual('vzeroupper', A.Mnemonic);");emit('  Assert.AreEqual(3, A.Size);');emit('end;');emit()
emit('procedure TDisassemblerX8632AVXTests.MixedStream;');emit('var Items: TArray<TNativeAsmDisasmInstruction>;');emit('begin');emit("  Items := TNativeAsmDisassembler.DecodeAll(ReadHex('40 c5 ec 58 cb c5 f8 77 c4 00'), 0, dm32);");emit('  Assert.AreEqual(4, Integer(Length(Items)));');emit("  Assert.AreEqual('inc', Items[0].Mnemonic);");emit("  Assert.AreEqual('vaddps', Items[1].Mnemonic);");emit("  Assert.AreEqual('vzeroupper', Items[2].Mnemonic);");emit("  Assert.AreEqual('les', Items[3].Mnemonic);");emit('end;');emit()
emit('initialization');emit('  TDUnitX.RegisterTestFixture(TDisassemblerX8632AVXTests);');emit('end.')
fixture_data=('\r\n'.join(out)+'\r\n').encode('utf-8')
if __name__=='__main__':
    parser=argparse.ArgumentParser();parser.add_argument('--check',action='store_true');args=parser.parse_args()
    if args.check:assert NEGATIVE.read_bytes()==negative_data and FIXTURE.read_bytes()==fixture_data
    else:NEGATIVE.write_bytes(negative_data);FIXTURE.write_bytes(fixture_data)
    print(len(cases),'positive',len(invalid),'negative',len(valid_groups)+len(negative_groups)+5,'DUnitX methods')
