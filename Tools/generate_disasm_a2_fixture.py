from __future__ import annotations
import argparse
import hashlib
import json
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
TOOLS = ROOT / 'Tools'
PROBE = TOOLS / 'a2_descriptor_probe_cases.json'
GOLD = TOOLS / 'disasm_x86_32_a2_golden.json'
NEG = TOOLS / 'disasm_x86_32_a2_negative.json'
UNIT = ROOT / 'Tests/DUnitX/NativeAsm.Tests.Disassembler.X86_32_A2.pas'
CORPUS = TOOLS / 'decoder_oracle_corpus.tsv'
BASE_SHA = 'bfab8ed3b403d0127b83ad5bf37daa14ce14d87bd34c00f020bb8461579d415f'
BASE_CASES = 39383


def references(data: dict) -> tuple[bytes, bytes, bytes, bytes]:
    positive, negative = data['positive'], data['negative']
    if data['version'] != 1 or data['mode'] != 'x86-32' or len(positive) != 206 or len(negative) != 164:
        raise ValueError('Unexpected A2 probe source')
    if [c['id'] for c in positive] != list(range(206)) or [c['id'] for c in negative] != list(range(164)):
        raise ValueError('A2 source IDs changed')
    if len({bytes.fromhex(c['hex']) for c in positive + negative}) != 370:
        raise ValueError('A2 source contains duplicate byte sequences')
    golden = json.dumps({'version': 1, 'mode': 'x86-32', 'family': 'a2', 'cases': positive}, indent=2, ensure_ascii=False) + '\n'
    invalid = json.dumps({'version': 1, 'mode': 'x86-32', 'family': 'a2', 'cases': negative}, indent=2, ensure_ascii=False) + '\n'
    rows = []
    for c in positive:
        raw = bytes.fromhex(c['hex'])
        if len(raw) != c['capstone_size'] or c['mnemonic'] != c['capstone_mnemonic']:
            raise ValueError('Unexpected A2 cached positive reference')
        rows.append(f"32|p|x86_32_a2|{raw.hex()}|{c['mnemonic']}|{c['capstone_size']}|{c['capstone_mnemonic']}|{c['capstone_operands']}")
    for c in negative:
        rows.append(f"32|n|x86_32_a2|{bytes.fromhex(c['hex']).hex()}|-|0|-|-")
    lines = []
    def emit(line: str = '') -> None:
        lines.append(line)
    emit('unit NativeAsm.Tests.Disassembler.X86_32_A2;');emit();emit('interface');emit();emit('uses');emit('  System.SysUtils,');emit('  DUnitX.TestFramework,');emit('  NativeAsm.Disassembler;');emit();emit('type');emit('  [TestFixture]');emit('  TDisassemblerX8632A2Tests = class');emit('  private');emit('    procedure Check(const Hex, Mnemonic: string);');emit('    procedure CheckInvalid(const Hex: string);');emit('  public')
    for i in range(0, len(positive), 16):
        emit(f'    [Test] procedure PositiveGroup{i // 16 + 1};')
    for i in range(0, len(negative), 16):
        emit(f'    [Test] procedure NegativeGroup{i // 16 + 1};')
    emit('  end;');emit();emit('implementation');emit()
    emit('function DecodeHex(const Hex: string): TBytes;');emit('var S: string; I: Integer;');emit('begin');emit("  S := StringReplace(Hex, ' ', '', [rfReplaceAll]);");emit('  SetLength(Result, Length(S) div 2);');emit("  for I := 0 to High(Result) do Result[I] := Byte(StrToInt('$' + Copy(S, I * 2 + 1, 2)));");emit('end;');emit()
    emit('procedure TDisassemblerX8632A2Tests.Check(const Hex, Mnemonic: string);');emit('var Info: TNativeAsmDisasmInstruction; Code: TBytes;');emit('begin');emit('  Code := DecodeHex(Hex);');emit('  Assert.IsTrue(TNativeAsmDisassembler.DecodeOne(Code, $400000, 0, Info, dm32));');emit('  Assert.IsFalse(Info.IsData);');emit('  Assert.AreEqual(Mnemonic, Info.Mnemonic);');emit('  Assert.AreEqual(Integer(Length(Code)), Info.Size);');emit('end;');emit()
    emit('procedure TDisassemblerX8632A2Tests.CheckInvalid(const Hex: string);');emit('var Info: TNativeAsmDisasmInstruction;');emit('begin');emit('  Assert.IsTrue(TNativeAsmDisassembler.DecodeOne(DecodeHex(Hex), $400000, 0, Info, dm32));');emit('  Assert.IsTrue(Info.IsData);');emit('  Assert.AreEqual(1, Info.Size);');emit('end;');emit()
    for i in range(0, len(positive), 16):
        emit(f'procedure TDisassemblerX8632A2Tests.PositiveGroup{i // 16 + 1};');emit('begin')
        for c in positive[i:i+16]:
            emit(f"  Check('{c['hex']}', '{c['mnemonic']}');")
        emit('end;');emit()
    for i in range(0, len(negative), 16):
        emit(f'procedure TDisassemblerX8632A2Tests.NegativeGroup{i // 16 + 1};');emit('begin')
        for c in negative[i:i+16]:
            emit(f"  CheckInvalid('{c['hex']}');")
        emit('end;');emit()
    emit('initialization');emit('  TDUnitX.RegisterTestFixture(TDisassemblerX8632A2Tests);');emit('end.')
    pas = ('\r\n'.join(lines) + '\r\n').encode('utf-8')
    return golden.encode('utf-8'), invalid.encode('utf-8'), pas, ('\n'.join(rows) + '\n').encode('utf-8')


def original() -> bytes:
    from generate_decoder_oracle_p1_migration import transform
    rows = transform(CORPUS.read_bytes(), reverse=True).splitlines(keepends=True)
    if len(rows) < BASE_CASES + 2:
        raise ValueError('Original A1 Oracle cases are missing')
    base = b''.join(rows[:BASE_CASES+2])
    if hashlib.sha256(base).hexdigest() != BASE_SHA:
        raise ValueError('Original Windows-tested A1 oracle prefix changed')
    return base


def main() -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument('--check', action='store_true')
    args = ap.parse_args()
    data = json.loads(PROBE.read_text(encoding='utf-8'))
    golden, invalid, pas, tail = references(data)
    from generate_decoder_oracle_p1_migration import transform
    expected = {GOLD: golden, NEG: invalid, UNIT: pas, CORPUS: transform(original() + tail, reverse=False)}
    if args.check:
        for path, content in expected.items():
            if not path.is_file() or path.read_bytes() != content:
                raise ValueError(f'A2 canonical fixture is stale: {path}')
    else:
        for path, content in expected.items():
            path.parent.mkdir(parents=True, exist_ok=True)
            path.write_bytes(content)
    print(f'A2 canonical: 206 positive, 164 negative, 24 DUnitX methods, 39753 Oracle records; check={args.check}')
    return 0


if __name__ == '__main__':
    raise SystemExit(main())
