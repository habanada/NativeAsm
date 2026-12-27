from pathlib import Path
import json,math
ROOT=Path(__file__).resolve().parent.parent
valid=json.loads((ROOT/'Tools/disasm_x86_32_golden.json').read_text())['cases']
invalid=[]
new_valid={c['hex'] for c in json.loads((ROOT/'Tools/disasm_x86_32_system_golden.json').read_text(encoding='utf-8'))['cases']}
def neg(h,reason):
    h=' '.join(h.lower().split())
    if h and h not in new_valid and h not in {v['hex'] for v in valid} and h not in {v['hex'] for v in invalid}:
        invalid.append(dict(id=len(invalid),hex=h,reason=reason))
for modrm in ['c0','c8','d0','d8','e0','e8','f0','f8']:
    if modrm!='c0': neg(f'8f {modrm}','pop_group_reserved')
    neg(f'c6 {modrm} 00','mov_group_reserved') if modrm!='c0' else None
    neg(f'c7 {modrm} 00 00 00 00','mov_group_reserved') if modrm!='c0' else None
    neg(f'0f ba {modrm} 01','bit_group_reserved') if int(modrm,16) >>3 & 7 <4 else None
    neg(f'fe {modrm}','fe_group_reserved') if (int(modrm,16)>>3 &7)>1 else None
    if (int(modrm,16)>>3 &7) in [3,5,7]: neg(f'ff {modrm}','ff_invalid_reg')
for modrm in [f'{i:02x}' for i in range(0xc0,0x100)]:
    neg(f'62 {modrm}','bound_register')
    neg(f'c4 {modrm}','les_register')
    neg(f'c5 {modrm}','lds_register')
    if (int(modrm,16)>>3 &7)==1: neg(f'8e {modrm}','mov_cs_invalid')
for x in ['f0 d1 20','f0 d1 28','f0 d1 30','f0 d1 38','f0 d0 20','f0 d0 28','f0 c1 20 04','f0 c1 28 04','f0 c0 20 04','f0 c0 28 04','f0 d3 20','f0 d3 28']:
    neg(x,'lock_shift_forbidden')
for x in ['f0 90','f0 40','f0 89 c8','f0 3b 08','f0 8b 08','f0 01 c8','f0 83 c0 01','f0 0f a3 08','f0 ff c0','f0 f7 d0','f0 c7 00 01 00 00 00','f0 c3','f2 01 c8','f3 8b c0','f2 f3 c3']:
    neg(x,'invalid_or_unsupported_prefix')
for x in ['0f','0f 80','0f 84 00','0f b6','0f 1f','8b','8d','8f','62','c4','c5','c6','c7','81','83','ff','fe','f6','f7','d1','c1','69','6b','68','6a','e8','e9','eb','c2','ca','c8','cd','d4','d5','b8','b8 00 00 00','66 b8 00','67 8b 06 34','67 8b 40','8b 05 00 00 00','8b 04','8b 04 25 11 22 33','f0 01','66 0f 84 01','0f 8f 01 02 03','f3','66','67','64','2e','f0','66 67']:
    neg(x,'truncated')
for i in range(0,64):
    neg(' '.join(['66']*14+['8b',f'{i:02x}']),'overlong')
    neg(' '.join(['67']*14+['8b',f'{i:02x}']),'overlong')
for x in ['ff 38','ff 78 01','c7 c8 01 02 03 04','c6 c8 01','f6 c8 01','f7 c8 01 00 00 00','8d c0','67 8d c0','62 c0','c4 c1','c5 c1','0f ba c0 01','0f ba c8 01','0f ba d0 01','0f ba d8 01']:
    neg(x,'invalid_operand_shape')
(ROOT/'Tools/disasm_x86_32_negative.json').write_text(json.dumps({'version':1,'mode':'x86-32','cases':invalid},indent=2)+'\n')
print('valid',len(valid),'invalid',len(invalid))
# No inline comments for Pascal output
L=[]
def emit(x=''):L.append(x)
emit('unit NativeAsm.Tests.Disassembler.X86_32;')
emit('');emit('interface');emit('');emit('uses');emit('  System.SysUtils,');emit('  DUnitX.TestFramework,');emit('  NativeAsm.Disassembler;');emit('');emit('type');emit('  [TestFixture]');emit('  TDisassemblerX8632Tests = class');emit('  private');emit('    procedure Check(const Hex, Mnemonic: string);');emit('    procedure CheckInvalid(const Hex: string);');emit('    procedure CheckOperands(const Hex, Operands: string);');emit('  public')
valid_groups=[valid[i:i+24] for i in range(0,len(valid),24)]
invalid_groups=[invalid[i:i+24] for i in range(0,len(invalid),24)]
for i in range(len(valid_groups)): emit(f'    [Test] procedure PositiveGroup{i+1};')
for i in range(len(invalid_groups)):emit(f'    [Test] procedure NegativeGroup{i+1};')
for n in ['ModeContrast','Addressing','PrefixAndMetadata','MixedStream','TargetWrap','FallbackAndLength']:
    emit(f'    [Test] procedure {n};')
emit('  end;');emit('');emit('implementation');emit('')
emit('function ParseHex(const Hex: string): TBytes;');emit('var I, Count: Integer; S: string;');emit('begin');emit("  S := StringReplace(Trim(Hex), ' ', '', [rfReplaceAll]);")
emit('  Assert.IsTrue((Length(S) > 0) and ((Length(S) and 1) = 0));');emit('  Count := Length(S) div 2;');emit('  SetLength(Result, Count);');emit("  for I := 0 to Count - 1 do Result[I] := Byte(StrToInt('$' + Copy(S, I * 2 + 1, 2)));");emit('end;');emit('')
emit('procedure TDisassemblerX8632Tests.Check(const Hex, Mnemonic: string);');emit('var Code: TBytes; Info: TNativeAsmDisasmInstruction; I: Integer;');emit('begin');emit('  Code := ParseHex(Hex);');emit('  Assert.IsTrue(TNativeAsmDisassembler.DecodeOne(Code, $10000000, 0, Info, dm32));');emit('  Assert.IsFalse(Info.IsData);');emit('  Assert.AreEqual(Mnemonic, Info.Mnemonic);');emit('  Assert.AreEqual(Integer(Length(Code)), Info.Size);');emit('  Assert.IsTrue(Info.Database = ddbDecodeOnly);');emit('  Assert.AreEqual(-1, Info.FormIndex);');emit("  Assert.AreEqual('decode-only', Info.SourceEncoding);");emit("  Assert.AreEqual('X86-32', Info.Extension);");emit('  Assert.AreEqual(Integer(Length(Code)), Integer(Length(Info.Bytes)));');emit('  for I := 0 to High(Code) do Assert.AreEqual(Integer(Code[I]), Integer(Info.Bytes[I]));');emit('end;');emit('')
emit('procedure TDisassemblerX8632Tests.CheckInvalid(const Hex: string);');emit('var Code: TBytes; Info: TNativeAsmDisasmInstruction;');emit('begin');emit('  Code := ParseHex(Hex);');emit('  Assert.IsTrue(TNativeAsmDisassembler.DecodeOne(Code, $10000000, 0, Info, dm32));');emit('  Assert.IsTrue(Info.IsData);');emit('  Assert.AreEqual(1, Info.Size);');emit("  Assert.AreEqual('db', Info.Mnemonic);");emit('  Assert.AreEqual(-1, Info.FormIndex);');emit('  Assert.IsTrue(Info.Database = ddbData);');emit('end;');emit('')
emit('procedure TDisassemblerX8632Tests.CheckOperands(const Hex, Operands: string);');emit('var Code: TBytes; Info: TNativeAsmDisasmInstruction;');emit('begin');emit('  Code := ParseHex(Hex);');emit('  Assert.IsTrue(TNativeAsmDisassembler.DecodeOne(Code, $10000000, 0, Info, dm32));');emit('  Assert.IsFalse(Info.IsData);');emit('  Assert.AreEqual(Operands, Info.OperandText);');emit('end;');emit('')
for i,group in enumerate(valid_groups,1):
    emit(f'procedure TDisassemblerX8632Tests.PositiveGroup{i};');emit('begin')
    for c in group: emit(f"  Check('{c['hex']}', '{c['name']}');")
    emit('end;');emit('')
for i,group in enumerate(invalid_groups,1):
    emit(f'procedure TDisassemblerX8632Tests.NegativeGroup{i};');emit('begin')
    for c in group: emit(f"  CheckInvalid('{c['hex']}');")
    emit('end;');emit('')
emit('procedure TDisassemblerX8632Tests.ModeContrast;');emit('var Code: TBytes; A, B: TNativeAsmDisasmInstruction;');emit('begin');emit("  Code := ParseHex('40');");emit('  Assert.IsTrue(TNativeAsmDisassembler.DecodeOne(Code, 0, 0, A, dm32));');emit("  Assert.AreEqual('inc', A.Mnemonic);");emit('  Assert.IsTrue(TNativeAsmDisassembler.DecodeOne(Code, 0, 0, B, dm64));');emit("  Assert.AreEqual('db', B.Mnemonic);");emit("  Code := ParseHex('8b 05 78 56 34 12');");emit('  Assert.IsTrue(TNativeAsmDisassembler.DecodeOne(Code, 0, 0, A, dm32));');emit('  Assert.IsTrue(TNativeAsmDisassembler.DecodeOne(Code, 0, 0, B, dm64));');emit("  Assert.IsTrue(Pos('[rip', B.OperandText) > 0);");emit("  Assert.IsTrue(Pos('[$12345678]', A.OperandText) > 0);");emit('end;');emit('')
emit('procedure TDisassemblerX8632Tests.Addressing;');emit('begin')
for h,t in [('40','eax'),('66 40','ax'),('8b 05 78 56 34 12','eax, dword ptr [$12345678]'),('67 8b 40 10','eax, dword ptr [bx+si+$10]'),('67 8b 06 34 12','eax, dword ptr [$1234]'),('8b 44 8d 10','eax, dword ptr [ebp+ecx*4+$10]'),('64 8b 43 10','eax, dword ptr fs:[ebx+$10]'),('66 8b 00','ax, word ptr [eax]'),('f0 01 08','dword ptr [eax], ecx'),('0f b6 c4','eax, ah'),('89 c8','eax, ecx'),('6a ff','-1'),('66 6a 80','-128'),('6a 7f','$7F'),('6b c0 ff','eax, eax, -1'),('66 6b c0 80','ax, ax, -128'),('6b c0 7f','eax, eax, $7F'),('83 c0 ff','eax, -1'),('66 83 c0 80','ax, -128'),('83 28 80','dword ptr [eax], -128'),('83 c0 7f','eax, $7F')]:
    emit(f"  CheckOperands('{h}', '{t}');")
for width in (32,16):
    prefix='66 ' if width==16 else ''
    reg='ax' if width==16 else 'eax'
    for imm in (0,1,127,128,254,255):
        value=str(imm-256) if imm>=128 else '$'+format(imm,'X')
        emit(f"  CheckOperands('{prefix}6a {imm:02x}', '{value}');")
        emit(f"  CheckOperands('{prefix}6b c0 {imm:02x}', '{reg}, {reg}, {value}');")
        for group in range(8):
            emit(f"  CheckOperands('{prefix}83 {0xc0+group*8:02x} {imm:02x}', '{reg}, {value}');")
emit('end;');emit('')
emit('procedure TDisassemblerX8632Tests.PrefixAndMetadata;');emit('var A: TNativeAsmDisasmInstruction;');emit('begin');emit("  Assert.IsTrue(TNativeAsmDisassembler.DecodeOne(ParseHex('f0 01 08'), 0, 0, A, dm32));");emit("  Assert.AreEqual('add', A.Mnemonic);");emit("  Assert.IsTrue(Pos('lock add', A.Text) = 1);");emit("  Assert.IsTrue(TNativeAsmDisassembler.DecodeOne(ParseHex('f3 a5'), 0, 0, A, dm32));");emit("  Assert.AreEqual('movsd', A.Mnemonic);");emit("  Assert.IsTrue(Pos('rep movsd', A.Text) = 1);");emit('end;');emit('')
emit('procedure TDisassemblerX8632Tests.MixedStream;');emit('var Items: TArray<TNativeAsmDisasmInstruction>;');emit('begin');emit("  Items := TNativeAsmDisassembler.DecodeAll(ParseHex('40 66 41 8b 05 78 56 34 12 0f ff c3'), $10000000, dm32);");emit('  Assert.AreEqual(5, Integer(Length(Items)));');emit("  Assert.AreEqual('inc', Items[0].Mnemonic);");emit("  Assert.AreEqual('inc', Items[1].Mnemonic);");emit("  Assert.AreEqual('mov', Items[2].Mnemonic);");emit("  Assert.AreEqual('db', Items[3].Mnemonic);");emit("  Assert.AreEqual('inc', Items[4].Mnemonic);");emit('end;');emit('')
emit('procedure TDisassemblerX8632Tests.TargetWrap;');emit('var A: TNativeAsmDisasmInstruction;');emit('begin');emit("  Assert.IsTrue(TNativeAsmDisassembler.DecodeOne(ParseHex('eb fc'), $FFFFFFFE, 0, A, dm32));");emit('  Assert.IsTrue(A.HasTarget);');emit('  Assert.AreEqual(UInt64($FFFFFFFC), UInt64(A.TargetAddress));');emit("  Assert.AreEqual('$FFFFFFFC', A.OperandText);");emit('end;');emit('')
emit('procedure TDisassemblerX8632Tests.FallbackAndLength;');emit('var A: TNativeAsmDisasmInstruction;');emit('begin');emit("  Assert.IsTrue(TNativeAsmDisassembler.DecodeOne(ParseHex('f0 89 c8'), 0, 0, A, dm32));");emit('  Assert.IsTrue(A.IsData);');emit('  Assert.AreEqual(1, A.Size);');emit("  Assert.IsTrue(TNativeAsmDisassembler.DecodeOne(ParseHex('66 66 66 66 66 66 66 66 66 66 66 66 66 66 90'), 0, 0, A, dm32));");emit('  Assert.IsFalse(A.IsData);');emit('  Assert.AreEqual(15, A.Size);');emit("  Assert.IsTrue(TNativeAsmDisassembler.DecodeOne(ParseHex('66 66 66 66 66 66 66 66 66 66 66 66 66 66 66 90'), 0, 0, A, dm32));");emit('  Assert.IsTrue(A.IsData);');emit('  Assert.AreEqual(1, A.Size);');emit('end;');emit('')
emit('initialization');emit('  TDUnitX.RegisterTestFixture(TDisassemblerX8632Tests);');emit('end.')
out=ROOT/'Tests/DUnitX/NativeAsm.Tests.Disassembler.X86_32.pas'
out.write_bytes(('\r\n'.join(L)+'\r\n').encode('utf-8'))
print('methods',len(valid_groups)+len(invalid_groups)+6,'pascal lines',len(L),'max',max(map(len,L)))
