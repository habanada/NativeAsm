import argparse
import json
from pathlib import Path

ROOT=Path(__file__).resolve().parent.parent
GOLDEN=ROOT/'Tools/disasm_x86_32_extended_golden.json'
NEGATIVE=ROOT/'Tools/disasm_x86_32_extended_negative.json'
FIXTURE=ROOT/'Tests/DUnitX/NativeAsm.Tests.Disassembler.X86_32_Extended.pas'
cases=json.loads(GOLDEN.read_text(encoding='utf-8'))['cases']
known={c['hex'] for c in cases}
new_valid={c['hex'] for c in json.loads((ROOT/'Tools/disasm_x86_32_system_golden.json').read_text(encoding='utf-8'))['cases']}
invalid=[]
seen=set()

def neg(code, reason):
    code=' '.join(code.lower().split())
    if code not in known and code not in new_valid and code not in seen:
        seen.add(code)
        invalid.append({'id':len(invalid),'hex':code,'reason':reason})

for op in ('00','01'):
    groups=(6,7) if op=='00' else (5,)
    for g in groups:
        for rm in range(8):
            neg(f'0f {op} {0xc0|(g<<3)|rm:02x}','unsupported_group')
            neg(f'0f {op} {0x40|(g<<3)|rm:02x} 07','unsupported_group')
for g in (0,1,2,3,7):
    for rm in range(8):neg(f'0f 01 {0xc0|(g<<3)|rm:02x}','memory_only_system')
for op in ('18','c7'):
    for rm in range(8):neg(f'0f {op} {0xc0|(1<<3)|rm:02x}','memory_only')
for op in ('20','21','22','23'):
    for rm in range(8):neg(f'0f {op} {0x00|rm:02x}','register_only_control')
for g in (4,5,6):
    for rm in range(8):
        neg(f'0f ae {0x00|(g<<3)|rm:02x}','unsupported_fx_group')
for rm in list(range(0xc0,0xe8))+list(range(0xe9,0xf0)):
    neg(f'0f ae {rm:02x}','reserved_fx_register')
for op in ('d9','da','db','dd','de','df'):
    for rm in range(0xc0,0x100):
        if op=='d9' and rm in list(range(0xd1,0xe0))+[0xe2,0xe3,0xe6,0xe7,0xef]: neg(f'{op} {rm:02x}','reserved_x87')
        if op=='da' and rm in range(0xe0,0x100) and rm!=0xe9:neg(f'{op} {rm:02x}','reserved_x87')
        if op=='db' and rm in range(0xe0,0xe8) and rm not in (0xe2,0xe3): neg(f'{op} {rm:02x}','reserved_x87')
        if op=='dd' and rm in range(0xc8,0xd0):neg(f'{op} {rm:02x}','reserved_x87')
        if op=='de' and rm in range(0xd0,0xe0) and rm!=0xd9:neg(f'{op} {rm:02x}','reserved_x87')
        if op=='df' and rm in list(range(0xc0,0xe0))+list(range(0xe1,0xe8))+list(range(0xf8,0x100)):neg(f'{op} {rm:02x}','reserved_x87')
for c in cases[::17]:
    code=c['hex'].split()
    if len(code)>1:neg(' '.join(code[:-1]),'truncated')
for c in cases[::23]:
    if c['name']!='cmpxchg8b':neg('f0 '+c['hex'],'lock_unsupported')
for c in cases[::31]:
    if c['hex'] == '0f bc 00': neg('f3 0f bc','truncated_tzcnt')
    else: neg('f3 '+c['hex'],'rep_unsupported')
for c in cases[::47]:
    if c['name'].startswith('f') and c['name'] not in ('fxsave','fxrstor'): neg('66 '+c['hex'],'unsupported_operand_prefix')
for c in cases[::41]:neg(' '.join(['66']*14+c['hex'].split()),'instruction_overlong')
for code in ('0f a4 c1','0f ac c1','0f c7 08','d8 44 8b','67 da 40','0f 01 45','0f ae 44 8b','0f 02','db','d9','66 0f a4 c1'):neg(code,'incomplete')
negatives=(json.dumps({'version':1,'mode':'x86-32','family':'x87/system/bit','cases':invalid},indent=2)+'\n').encode('utf-8')
out=[]
def emit(line=''):out.append(line)
emit('unit NativeAsm.Tests.Disassembler.X86_32_Extended;');emit();emit('interface');emit();emit('uses');emit('  System.SysUtils,');emit('  DUnitX.TestFramework,');emit('  NativeAsm.Disassembler;');emit();emit('type');emit('  [TestFixture]');emit('  TDisassemblerX8632ExtendedTests = class');emit('  private');emit('    procedure Check(const Hex, Mnemonic: string);');emit('    procedure CheckInvalid(const Hex: string);');emit('    procedure CheckOperands(const Hex, OperandText: string);');emit('  public')
valid_groups=[cases[i:i+24] for i in range(0,len(cases),24)]
invalid_groups=[invalid[i:i+24] for i in range(0,len(invalid),24)]
for i in range(len(valid_groups)):emit(f'    [Test] procedure ValidGroup{i+1};')
for i in range(len(invalid_groups)):emit(f'    [Test] procedure InvalidGroup{i+1};')
for method in ('OperandFormatting','ModeIsolation','InvalidBoundaries','MetadataAndLock'):emit(f'    [Test] procedure {method};')
emit('  end;');emit();emit('implementation');emit();emit('function ReadHex(const Hex: string): TBytes;');emit('var S: string; I: Integer;');emit('begin')
emit("  S := StringReplace(Hex, ' ', '', [rfReplaceAll]);")
emit('  SetLength(Result, Length(S) div 2);');emit("  for I := 0 to High(Result) do Result[I] := Byte(StrToInt('$' + Copy(S, I * 2 + 1, 2)));");emit('end;');emit()
emit('procedure TDisassemblerX8632ExtendedTests.Check(const Hex, Mnemonic: string);');emit('var Code: TBytes; Info: TNativeAsmDisasmInstruction; I: Integer;');emit('begin')
emit('  Code := ReadHex(Hex);')
emit('  Assert.IsTrue(TNativeAsmDisassembler.DecodeOne(Code, $10000000, 0, Info, dm32));')
emit('  Assert.IsFalse(Info.IsData);')
emit('  Assert.AreEqual(Mnemonic, Info.Mnemonic);')
emit('  Assert.AreEqual(Integer(Length(Code)), Info.Size);')
emit('  Assert.IsTrue(Info.Database = ddbDecodeOnly);')
emit('  Assert.AreEqual(-1, Info.FormIndex);')
emit("  Assert.AreEqual('decode-only', Info.SourceEncoding);")
emit("  Assert.AreEqual('X86-32', Info.Extension);")
emit('  Assert.AreEqual(Integer(Length(Code)), Integer(Length(Info.Bytes)));')
emit('  for I := 0 to High(Code) do Assert.AreEqual(Integer(Code[I]), Integer(Info.Bytes[I]));')
emit('end;');emit()
emit('procedure TDisassemblerX8632ExtendedTests.CheckInvalid(const Hex: string);');emit('var Info: TNativeAsmDisasmInstruction;');emit('begin')
emit('  Assert.IsTrue(TNativeAsmDisassembler.DecodeOne(ReadHex(Hex), 0, 0, Info, dm32));')
emit('  Assert.IsTrue(Info.IsData);')
emit('  Assert.AreEqual(1, Info.Size);')
emit("  Assert.AreEqual('db', Info.Mnemonic);")
emit('  Assert.IsTrue(Info.Database = ddbData);');emit('end;');emit()
emit('procedure TDisassemblerX8632ExtendedTests.CheckOperands(const Hex, OperandText: string);');emit('var Info: TNativeAsmDisasmInstruction;');emit('begin')
emit('  Assert.IsTrue(TNativeAsmDisassembler.DecodeOne(ReadHex(Hex), 0, 0, Info, dm32));')
emit('  Assert.IsFalse(Info.IsData);')
emit('  Assert.AreEqual(Integer(Length(ReadHex(Hex))), Info.Size);')
emit('  Assert.AreEqual(OperandText, Info.OperandText);');emit('end;');emit()
for i,group in enumerate(valid_groups,1):
    emit(f'procedure TDisassemblerX8632ExtendedTests.ValidGroup{i};');emit('begin')
    for c in group:emit(f"  Check('{c['hex']}', '{c['name']}');")
    emit('end;');emit()
for i,group in enumerate(invalid_groups,1):
    emit(f'procedure TDisassemblerX8632ExtendedTests.InvalidGroup{i};');emit('begin')
    for c in group:emit(f"  CheckInvalid('{c['hex']}');")
    emit('end;');emit()
emit('procedure TDisassemblerX8632ExtendedTests.OperandFormatting;');emit('begin')
manual=[('d8 00','dword ptr [eax]'),('67 dc 40 20','qword ptr [bx+si+$20]'),('64 d8 44 c2 24','dword ptr fs:[edx+eax*8+$24]'),('d9 e0',''),('d8 c1','st(0), st(1)'),('dd d9','st(1)'),('df e0','ax'),('0f 20 c0','eax, cr0'),('0f 22 c0','cr0, eax'),('0f 01 10','fword ptr [eax]'),('0f 01 38','[eax]'),('0f c7 08','qword ptr [eax]'),('0f ae e8',''),('0f 02 c3','eax, bx'),('0f ae 10','dword ptr [eax]')]
for op, name, size32, size16 in (('d9 20','fldenv','m28byte ptr ','m14byte ptr '),('d9 30','fnstenv','m28byte ptr ','m14byte ptr '),('dd 20','frstor','m108byte ptr ','m94byte ptr '),('dd 30','fnsave','m108byte ptr ','m94byte ptr ')):
    code=bytes.fromhex(op)
    for prefixed, size in ((False,size32),(True,size16)):
        prefix='66 ' if prefixed else ''
        for extra, memory in (('', '[eax]'),('64 ', 'fs:[eax]'),('67 ', '[bx+si+$20]')):
            if extra=='67 ':
                body=f'{code[0]:02x} {code[1]+0x40:02x} 20'
            else:body=op
            text=extra+prefix+body
            manual.append((text,size+memory))
for h,t in manual:emit(f"  CheckOperands('{h}', '{t}');")
emit('end;');emit()
emit('procedure TDisassemblerX8632ExtendedTests.ModeIsolation;');emit('var A, B: TNativeAsmDisasmInstruction;');emit('begin')
emit("  Assert.IsTrue(TNativeAsmDisassembler.DecodeOne(ReadHex('d8 00'), 0, 0, A, dm32));")
emit("  Assert.AreEqual('fadd', A.Mnemonic);")
emit("  Assert.IsTrue(TNativeAsmDisassembler.DecodeOne(ReadHex('d8 00'), 0, 0, B, dm64));")
emit("  Assert.AreEqual('fadd', B.Mnemonic);")
emit("  Assert.IsTrue(TNativeAsmDisassembler.DecodeOne(ReadHex('40'), 0, 0, A, dm32));")
emit("  Assert.AreEqual('inc', A.Mnemonic);")
emit('end;');emit()
emit('procedure TDisassemblerX8632ExtendedTests.InvalidBoundaries;');emit('var A: TNativeAsmDisasmInstruction;');emit('begin')
for h in ('0f a4 c1','d8 44 8b','0f ae 44 8b','66 66 66 66 66 66 66 66 66 66 66 66 66 66 d8 00'):
    emit(f"  Assert.IsTrue(TNativeAsmDisassembler.DecodeOne(ReadHex('{h}'), 0, 0, A, dm32));")
    emit('  Assert.IsTrue(A.IsData);')
for h in ('66 d8 c1','66 d9 e8','66 dd d9','66 db 28'):
    emit(f"  Assert.IsTrue(TNativeAsmDisassembler.DecodeOne(ReadHex('{h}'), 0, 0, A, dm32));")
    emit('  Assert.IsTrue(A.IsData);')
emit('end;');emit()
emit('procedure TDisassemblerX8632ExtendedTests.MetadataAndLock;');emit('var A: TNativeAsmDisasmInstruction;');emit('begin')
emit("  Assert.IsTrue(TNativeAsmDisassembler.DecodeOne(ReadHex('f0 0f c7 08'), 0, 0, A, dm32));")
emit('  Assert.IsFalse(A.IsData);')
emit("  Assert.AreEqual('cmpxchg8b', A.Mnemonic);")
emit("  Assert.AreEqual('lock cmpxchg8b qword ptr [eax]', A.Text);")
emit("  Assert.AreEqual('X86-32', A.Extension);")
emit('  Assert.AreEqual(4, A.Size);');emit('end;');emit()
emit('initialization');emit('  TDUnitX.RegisterTestFixture(TDisassemblerX8632ExtendedTests);');emit('end.')
fixture= ('\r\n'.join(out)+'\r\n').encode('utf-8')
if __name__=='__main__':
    parser=argparse.ArgumentParser();parser.add_argument('--check',action='store_true');args=parser.parse_args()
    if args.check:
        assert NEGATIVE.read_bytes()==negatives
        assert FIXTURE.read_bytes()==fixture
    else:
        NEGATIVE.write_bytes(negatives)
        FIXTURE.write_bytes(fixture)
    print(len(cases),'positive',len(invalid),'negative',len(valid_groups)+len(invalid_groups)+4,'DUnitX methods')
