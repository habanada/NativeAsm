from __future__ import annotations
import argparse
import json
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
GOLDEN = ROOT / 'Tools/disasm_x86_32_db_golden.json'
NEGATIVE = ROOT / 'Tools/disasm_x86_32_db_negative.json'
UNIT = ROOT / 'Tests/DUnitX/NativeAsm.Tests.Disassembler.X86_32_Database.pas'

def render() -> bytes:
    positives = json.loads(GOLDEN.read_text(encoding='utf-8'))['cases']
    negatives = json.loads(NEGATIVE.read_text(encoding='utf-8'))['cases']
    lines = []
    def emit(s: str = '') -> None:
        lines.append(s)
    emit('unit NativeAsm.Tests.Disassembler.X86_32_Database;');emit();emit('interface');emit();emit('uses');emit('  System.SysUtils,');emit('  DUnitX.TestFramework,');emit('  NativeAsm.Disassembler;');emit();emit('type');emit('  [TestFixture]');emit('  TDisassemblerX8632DatabaseTests = class');emit('  private');emit('    procedure Check(const Hex, Mnemonic: string);');emit('    procedure CheckInvalid(const Hex: string);');emit('    procedure CheckOperands(const Hex, Expected: string);');emit('  public')
    for i in range(0,len(positives),16):emit(f'    [Test] procedure PositiveGroup{i//16+1};')
    for i in range(0,len(negatives),16):emit(f'    [Test] procedure NegativeGroup{i//16+1};')
    emit('    [Test] procedure DatabaseMetadata;');emit('    [Test] procedure MemoryAddressing;');emit('  end;');emit();emit('implementation');emit()
    emit('function DecodeHex(const Hex: string): TBytes;');emit('var S: string; I: Integer;');emit('begin');emit("  S := StringReplace(Hex, ' ', '', [rfReplaceAll]);");emit('  SetLength(Result, Length(S) div 2);');emit("  for I := 0 to High(Result) do Result[I] := Byte(StrToInt('$' + Copy(S, I * 2 + 1, 2)));");emit('end;');emit()
    emit('procedure TDisassemblerX8632DatabaseTests.Check(const Hex, Mnemonic: string);');emit('var Info: TNativeAsmDisasmInstruction; Code: TBytes;');emit('begin');emit('  Code := DecodeHex(Hex);');emit('  Assert.IsTrue(TNativeAsmDisassembler.DecodeOne(Code, $400000, 0, Info, dm32));');emit('  Assert.IsFalse(Info.IsData);');emit('  Assert.AreEqual(Mnemonic, Info.Mnemonic);');emit('  Assert.AreEqual(Integer(Length(Code)), Info.Size);');emit('end;');emit()
    emit('procedure TDisassemblerX8632DatabaseTests.CheckInvalid(const Hex: string);');emit('var Info: TNativeAsmDisasmInstruction;');emit('begin');emit('  Assert.IsTrue(TNativeAsmDisassembler.DecodeOne(DecodeHex(Hex), $400000, 0, Info, dm32));');emit('  Assert.IsTrue(Info.IsData);');emit('  Assert.AreEqual(1, Info.Size);');emit('end;');emit()
    emit('procedure TDisassemblerX8632DatabaseTests.CheckOperands(const Hex, Expected: string);');emit('var Info: TNativeAsmDisasmInstruction;');emit('begin');emit('  Assert.IsTrue(TNativeAsmDisassembler.DecodeOne(DecodeHex(Hex), $400000, 0, Info, dm32));');emit('  Assert.IsFalse(Info.IsData);');emit('  Assert.AreEqual(Expected, Info.OperandText);');emit('end;');emit()
    for i in range(0,len(positives),16):
        emit(f'procedure TDisassemblerX8632DatabaseTests.PositiveGroup{i//16+1};');emit('begin')
        for c in positives[i:i+16]:emit(f"  Check('{c['hex']}', '{c['mnemonic']}');")
        emit('end;');emit()
    for i in range(0,len(negatives),16):
        emit(f'procedure TDisassemblerX8632DatabaseTests.NegativeGroup{i//16+1};');emit('begin')
        for c in negatives[i:i+16]:emit(f"  CheckInvalid('{c['hex']}');")
        emit('end;');emit()
    emit('procedure TDisassemblerX8632DatabaseTests.DatabaseMetadata;');emit('var Info: TNativeAsmDisasmInstruction;');emit('begin')
    for name,db in [('aesenc','ddbSimd'),('sha1msg1','ddbSimd'),('movntdq','ddbSimd'),('vblendvps','ddbAvx'),('vpackusdw','ddbAvx'),('vgatherdps','ddbAvx')]:
        c=next(c for c in positives if c['mnemonic']==name)
        emit(f"  Assert.IsTrue(TNativeAsmDisassembler.DecodeOne(DecodeHex('{c['hex']}'), $400000, 0, Info, dm32));")
        emit('  Assert.IsFalse(Info.IsData);')
        emit(f'  Assert.IsTrue(Info.Database = {db});')
        emit('  Assert.IsTrue(Info.FormIndex >= 0);')
        emit('  Assert.IsTrue(Info.SourceSignature <> \'\');')
    emit('end;');emit()
    emit('procedure TDisassemblerX8632DatabaseTests.MemoryAddressing;');emit('begin')
    for asm, expected in [('movntdq xmmword ptr fs:[eax+ecx*4+0x20], xmm3','xmmword ptr fs:[eax+ecx*4+$20], xmm3'),('aesenc xmm1, xmmword ptr fs:[eax+edx*4+0x20]','xmm1, xmmword ptr fs:[eax+edx*4+$20]'),('aesenc xmm1, xmmword ptr [bx+si+0x10]','xmm1, xmmword ptr [bx+si+$10]')]:
        c=next(c for c in positives if c['asm']==asm)
        emit(f"  CheckOperands('{c['hex']}', '{expected}');")
    emit('end;');emit();emit('initialization');emit('  TDUnitX.RegisterTestFixture(TDisassemblerX8632DatabaseTests);');emit('end.')
    return ('\r\n'.join(lines)+'\r\n').encode('utf-8')

def main() -> int:
    a=argparse.ArgumentParser();a.add_argument('--check',action='store_true');args=a.parse_args()
    output=render()
    if args.check:
        if not UNIT.is_file() or UNIT.read_bytes()!=output:raise SystemExit('Database32 DUnitX fixture is stale')
        print('Database32 fixture reproducible')
    else:
        UNIT.parent.mkdir(parents=True,exist_ok=True);UNIT.write_bytes(output);print('Wrote',UNIT)
    return 0

if __name__ == '__main__':raise SystemExit(main())
