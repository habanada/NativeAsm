import argparse
import json
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
GOLDEN = ROOT/'Tools/disasm_x86_32_simd_golden.json'
NEGATIVE = ROOT/'Tools/disasm_x86_32_simd_negative.json'
FIXTURE = ROOT/'Tests/DUnitX/NativeAsm.Tests.Disassembler.X86_32_SIMD.pas'


cases=json.loads(GOLDEN.read_text(encoding='utf-8'))['cases']
known={c['hex'] for c in cases}
invalid=[]
seen=set()


def neg(hex_bytes,reason):
    code=' '.join(hex_bytes.lower().split())
    if code not in known and code not in seen:
        seen.add(code)
        invalid.append({'id':len(invalid),'hex':code,'reason':reason})


for op in ('28','29','2b','50','2e','2f','54','55','56','57','c6','6c','6d','74','75','76','d1','d2','d3','d4','d5','d8','d9','da','db','dc','dd','de','df','e1','e2','e8','e9','ea','eb','ec','ed','ee','ef','f1','f2','f3','f4','f8','f9','fa','fb','fc','fd','fe'):
    for prefix in ('f2','f3'):
        neg(f'{prefix} 0f {op} c1','invalid_mandatory_prefix')
for op in ('6f','7f','60','61','62','63','64','65','66','67','68','69','6a','6b','6e','7e'):
    neg(f'f2 0f {op} c1','invalid_mandatory_prefix')
for op in ('50','2e','2f','2b','c6','28','29'):
    neg(f'f3 0f {op} c1','invalid_mandatory_prefix')
for op in ('50','2e','2f','2b','c6','28','29'):
    neg(f'f2 0f {op} c1','invalid_mandatory_prefix')
for op in ('2b',):
    for prefix in ('','66 '):
        for rm in range(0xc0,0x100): neg(f'{prefix}0f {op} {rm:02x}','movnt_register_forbidden')
for op in ('50',):
    for prefix in ('','66 '):
        for rm in range(0,0x40): neg(f'{prefix}0f {op} {rm:02x}','movmsk_memory_forbidden')
for op in ('71','72','73'):
    for prefix in ('','66 '):
        for rm in range(0,0x40): neg(f'{prefix}0f {op} {rm:02x} 04','shift_memory_forbidden')
        for group in (0,1,3,5,7):
            if op == '73' and prefix and group in (3,7): continue
            neg(f'{prefix}0f {op} {0xc0 | (group << 3):02x} 03','shift_group_reserved')
        if op=='73':
            for group in (4,): neg(f'{prefix}0f {op} {0xc0 | (group << 3):02x} 03','shift_group_reserved')
for c in cases[::29]:
    b=c['hex'].split()
    if len(b)>=3:
        neg(' '.join(b[:-1]),'truncated_operand')
for name in ('shufps','shufpd','cmpps','cmppd','cmpss','cmpsd','pshufw','pshufd','pshufhw','pshuflw','pslldq','psrldq'):
    for c in cases:
        if c['name']==name and len(c['hex'].split())<=6:
            neg(' '.join(c['hex'].split()[:-1]),'truncated_imm8')
            break
for c in cases[::53]:
    neg('f0 '+c['hex'],'lock_forbidden')
for pre in ('f2 66','f3 66','f2 f3','f3 f2'):
    for c in cases[::89]:
        b=c['hex'].split()
        while b and b[0] in ('67','66','f2','f3','64','65'):b.pop(0)
        if b and b[0]=='0f': neg(pre+' '+' '.join(b),'conflicting_prefixes')
for c in cases[::77]:
    neg(' '.join(['66']*14+c['hex'].split()),'overlong')

negative_bytes=(json.dumps({'version':1,'mode':'x86-32','family':'MMX/SSE/SSE2','cases':invalid},indent=2)+'\n').encode('utf-8')

out=[]
def emit(t=''):out.append(t)
emit('unit NativeAsm.Tests.Disassembler.X86_32_SIMD;');emit('');emit('interface');emit('');emit('uses');emit('  System.SysUtils,');emit('  DUnitX.TestFramework,');emit('  NativeAsm.Disassembler;');emit('');emit('type');emit('  [TestFixture]');emit('  TDisassemblerX8632SIMDTests = class');emit('  private');emit('    procedure Check(const Hex, Mnemonic: string);');emit('    procedure CheckInvalid(const Hex: string);');emit('    procedure CheckOperands(const Hex, OperandText: string);');emit('  public')
valid_groups=[cases[i:i+24] for i in range(0,len(cases),24)]
invalid_groups=[invalid[i:i+24] for i in range(0,len(invalid),24)]
for i in range(len(valid_groups)):emit(f'    [Test] procedure ValidGroup{i+1};')
for i in range(len(invalid_groups)):emit(f'    [Test] procedure InvalidGroup{i+1};')
for t in ('OperandFormatting','ModeIsolation','InvalidBoundaries','PrefixMetadata'):emit(f'    [Test] procedure {t};')
emit('  end;');emit('');emit('implementation');emit('')
emit('function ReadHex(const Hex: string): TBytes;')
emit('var S: string; I: Integer;')
emit('begin')
emit("  S := StringReplace(Hex, ' ', '', [rfReplaceAll]);")
emit('  SetLength(Result, Length(S) div 2);')
emit("  for I := 0 to High(Result) do Result[I] := Byte(StrToInt('$' + Copy(S, I * 2 + 1, 2)));")
emit('end;');emit('')
emit('procedure TDisassemblerX8632SIMDTests.Check(const Hex, Mnemonic: string);')
emit('var Code: TBytes; Info: TNativeAsmDisasmInstruction; I: Integer;')
emit('begin')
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
emit('end;');emit('')
emit('procedure TDisassemblerX8632SIMDTests.CheckInvalid(const Hex: string);')
emit('var Info: TNativeAsmDisasmInstruction;')
emit('begin')
emit('  Assert.IsTrue(TNativeAsmDisassembler.DecodeOne(ReadHex(Hex), 0, 0, Info, dm32));')
emit('  Assert.IsTrue(Info.IsData);')
emit('  Assert.AreEqual(1, Info.Size);')
emit("  Assert.AreEqual('db', Info.Mnemonic);")
emit('  Assert.IsTrue(Info.Database = ddbData);')
emit('end;');emit('')
emit('procedure TDisassemblerX8632SIMDTests.CheckOperands(const Hex, OperandText: string);')
emit('var Info: TNativeAsmDisasmInstruction;')
emit('begin')
emit('  Assert.IsTrue(TNativeAsmDisassembler.DecodeOne(ReadHex(Hex), 0, 0, Info, dm32));')
emit('  Assert.IsFalse(Info.IsData);')
emit('  Assert.AreEqual(OperandText, Info.OperandText);')
emit('end;');emit('')
for i,group in enumerate(valid_groups,1):
    emit(f'procedure TDisassemblerX8632SIMDTests.ValidGroup{i};');emit('begin')
    for c in group:emit(f"  Check('{c['hex']}', '{c['name']}');")
    emit('end;');emit('')
for i,group in enumerate(invalid_groups,1):
    emit(f'procedure TDisassemblerX8632SIMDTests.InvalidGroup{i};');emit('begin')
    for c in group:emit(f"  CheckInvalid('{c['hex']}');")
    emit('end;');emit('')
emit('procedure TDisassemblerX8632SIMDTests.OperandFormatting;');emit('begin')
manual=[
 ('0f 58 c1','xmm0, xmm1'),('66 0f 58 c1','xmm0, xmm1'),('f3 0f 58 00','xmm0, dword ptr [eax]'),
 ('f2 0f 58 00','xmm0, qword ptr [eax]'),('0f 6f 00','mm0, qword ptr [eax]'),
 ('66 0f 6f 00','xmm0, xmmword ptr [eax]'),('f3 0f 6f 00','xmm0, xmmword ptr [eax]'),
 ('0f 7e c1','ecx, mm0'),('66 0f 7e c1','ecx, xmm0'),
 ('66 0f 70 c1 93','xmm0, xmm1, $93'),('0f 71 d0 05','mm0, $05'),
 ('66 0f 73 f8 04','xmm0, $04'),('0f 50 c1','eax, xmm1'),
 ('67 f3 0f 58 40 10','xmm0, dword ptr [bx+si+$10]'),
 ('64 66 0f 6f 44 8d 10','xmm0, xmmword ptr fs:[ebp+ecx*4+$10]')]
manual.append(('0f 60 00', 'mm0, dword ptr [eax]'))
manual.append(('0f 60 4d 14', 'mm1, dword ptr [ebp+$14]'))
manual.append(('0f 60 54 8b 38', 'mm2, dword ptr [ebx+ecx*4+$38]'))
manual.append(('0f 60 1d 78 56 34 12', 'mm3, dword ptr [$12345678]'))
manual.append(('0f 60 64 7e f0', 'mm4, dword ptr [esi+edi*2-$10]'))
manual.append(('64 0f 60 6c c2 24', 'mm5, dword ptr fs:[edx+eax*8+$24]'))
manual.append(('67 0f 60 70 20', 'mm6, dword ptr [bx+si+$20]'))
manual.append(('67 0f 60 7b f0', 'mm7, dword ptr [bp+di-$10]'))
manual.append(('0f 60 c1', 'mm0, mm1'))
manual.append(('66 0f 60 00', 'xmm0, xmmword ptr [eax]'))
manual.append(('0f 61 00', 'mm0, dword ptr [eax]'))
manual.append(('0f 61 4d 14', 'mm1, dword ptr [ebp+$14]'))
manual.append(('0f 61 54 8b 38', 'mm2, dword ptr [ebx+ecx*4+$38]'))
manual.append(('0f 61 1d 78 56 34 12', 'mm3, dword ptr [$12345678]'))
manual.append(('0f 61 64 7e f0', 'mm4, dword ptr [esi+edi*2-$10]'))
manual.append(('64 0f 61 6c c2 24', 'mm5, dword ptr fs:[edx+eax*8+$24]'))
manual.append(('67 0f 61 70 20', 'mm6, dword ptr [bx+si+$20]'))
manual.append(('67 0f 61 7b f0', 'mm7, dword ptr [bp+di-$10]'))
manual.append(('0f 61 c1', 'mm0, mm1'))
manual.append(('66 0f 61 00', 'xmm0, xmmword ptr [eax]'))
manual.append(('0f 62 00', 'mm0, dword ptr [eax]'))
manual.append(('0f 62 4d 14', 'mm1, dword ptr [ebp+$14]'))
manual.append(('0f 62 54 8b 38', 'mm2, dword ptr [ebx+ecx*4+$38]'))
manual.append(('0f 62 1d 78 56 34 12', 'mm3, dword ptr [$12345678]'))
manual.append(('0f 62 64 7e f0', 'mm4, dword ptr [esi+edi*2-$10]'))
manual.append(('64 0f 62 6c c2 24', 'mm5, dword ptr fs:[edx+eax*8+$24]'))
manual.append(('67 0f 62 70 20', 'mm6, dword ptr [bx+si+$20]'))
manual.append(('67 0f 62 7b f0', 'mm7, dword ptr [bp+di-$10]'))
manual.append(('0f 62 c1', 'mm0, mm1'))
manual.append(('66 0f 62 00', 'xmm0, xmmword ptr [eax]'))
for h,t in manual:emit(f"  CheckOperands('{h}', '{t}');")
emit('end;');emit('')
emit('procedure TDisassemblerX8632SIMDTests.ModeIsolation;')
emit('var A, B: TNativeAsmDisasmInstruction;')
emit('begin')
emit("  Assert.IsTrue(TNativeAsmDisassembler.DecodeOne(ReadHex('0f 58 c1'), 0, 0, A, dm32));")
emit("  Assert.AreEqual('addps', A.Mnemonic);")
emit("  Assert.IsTrue(TNativeAsmDisassembler.DecodeOne(ReadHex('0f 58 c1'), 0, 0, B, dm64));")
emit("  Assert.AreEqual('addps', B.Mnemonic);")
emit("  Assert.IsTrue(TNativeAsmDisassembler.DecodeOne(ReadHex('40'), 0, 0, A, dm32));")
emit("  Assert.AreEqual('inc', A.Mnemonic);")
emit('end;');emit('')
emit('procedure TDisassemblerX8632SIMDTests.InvalidBoundaries;')
emit('var A: TNativeAsmDisasmInstruction;')
emit('begin')
emit("  Assert.IsTrue(TNativeAsmDisassembler.DecodeOne(ReadHex('f3 0f 58'), 0, 0, A, dm32));")
emit('  Assert.IsTrue(A.IsData);')
emit("  Assert.IsTrue(TNativeAsmDisassembler.DecodeOne(ReadHex('f0 0f 58 c1'), 0, 0, A, dm32));")
emit('  Assert.IsTrue(A.IsData);')
emit("  Assert.IsTrue(TNativeAsmDisassembler.DecodeOne(ReadHex('66 66 66 66 66 66 66 66 66 66 66 66 66 66 0f 58 c1'), 0, 0, A, dm32));")
emit('  Assert.IsTrue(A.IsData);');emit('end;');emit('')
emit('procedure TDisassemblerX8632SIMDTests.PrefixMetadata;')
emit('var A: TNativeAsmDisasmInstruction;')
emit('begin')
emit("  Assert.IsTrue(TNativeAsmDisassembler.DecodeOne(ReadHex('67 f3 0f 58 40 10'), 0, 0, A, dm32));")
emit("  Assert.AreEqual('addss', A.Mnemonic);")
emit("  Assert.AreEqual('xmm0, dword ptr [bx+si+$10]', A.OperandText);")
emit('  Assert.AreEqual(6, A.Size);')
emit("  Assert.AreEqual('X86-32', A.Extension);")
emit('end;');emit('')
emit('initialization');emit('  TDUnitX.RegisterTestFixture(TDisassemblerX8632SIMDTests);');emit('end.')
fixture_bytes=('\r\n'.join(out)+'\r\n').encode('utf-8')

if __name__=='__main__':
    parser=argparse.ArgumentParser()
    parser.add_argument('--check',action='store_true')
    args=parser.parse_args()
    if args.check:
        assert NEGATIVE.read_bytes()==negative_bytes
        assert FIXTURE.read_bytes()==fixture_bytes
    else:
        NEGATIVE.write_bytes(negative_bytes)
        FIXTURE.write_bytes(fixture_bytes)
    print(f'{len(cases)} valid, {len(invalid)} negative, {len(valid_groups)+len(invalid_groups)+4} fixture methods')
