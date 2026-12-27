from __future__ import annotations
import argparse
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
UNIT = ROOT / 'Tests/DUnitX/NativeAsm.Tests.Disassembler.Structured.pas'
DPR = ROOT / 'Tests/NativeAsmDUnitXTests.dpr'
DPROJ = ROOT / 'Tests/NativeAsmDUnitXTests.dproj'
NAME = 'NativeAsm.Tests.Disassembler.Structured'


def render() -> bytes:
    lines = [
        f'unit {NAME};', '', 'interface', '', 'uses', '  System.SysUtils,', '  DUnitX.TestFramework,', '  NativeAsm.Disassembler;', '',
        'type', '  [TestFixture]', '  TDisassemblerStructuredTests = class', '  public', '    [Test] procedure EvexTypedOperands;', '  end;', '',
        'implementation', '',
        'function ReadHex(const Hex: string): TBytes;', 'var I: Integer;', 'begin', '  SetLength(Result, Length(Hex) div 2);',
        "  for I := 0 to High(Result) do Result[I] := Byte(StrToInt('$' + Copy(Hex, I * 2 + 1, 2)));", 'end;', '',
        'procedure TDisassemblerStructuredTests.EvexTypedOperands;', 'var Info: TNativeAsmDisasmInstruction;', 'begin',
        "  Assert.IsTrue(TNativeAsmDisassembler.DecodeOne(ReadHex('62f16cc958cb'), $400000, 0, Info, dm32));",
        '  Assert.IsTrue(Info.OperandsComplete);', '  Assert.IsTrue(Info.Encoding.Kind = dekEvex);',
        '  Assert.AreEqual(512, Info.Encoding.VectorBits);', '  Assert.AreEqual(1, Integer(Info.Encoding.MaskID));',
        '  Assert.AreEqual(3, Integer(Length(Info.Operands)));', '  Assert.IsTrue(Info.Operands[0].Kind = dokRegister);',
        '  Assert.IsTrue(Info.Operands[0].RegisterValue.Kind = drkZmm);',
        '  Assert.AreEqual(1, Info.Operands[0].RegisterValue.Index);',
        '  Assert.AreEqual(2, Info.Operands[1].RegisterValue.Index);',
        '  Assert.AreEqual(3, Info.Operands[2].RegisterValue.Index);',
        '  Assert.AreEqual(1, Integer(Info.Operands[0].MaskID));', '  Assert.IsTrue(Info.Operands[0].Zeroing);',
        "  Assert.IsTrue(TNativeAsmDisassembler.DecodeOne(ReadHex('62f27dc9584c5008'), $400000, 0, Info, dm32));",
        '  Assert.IsTrue(Info.OperandsComplete);', '  Assert.IsTrue(Info.Operands[1].Kind = dokMemory);',
        '  Assert.AreEqual(32, Info.Operands[1].Memory.WidthBits);',
        '  Assert.AreEqual(32, Info.Operands[1].Memory.AddressBits);',
        '  Assert.AreEqual(0, Info.Operands[1].Memory.Base.Index);',
        '  Assert.AreEqual(2, Info.Operands[1].Memory.Index.Index);',
        '  Assert.AreEqual(2, Info.Operands[1].Memory.Scale);',
        '  Assert.AreEqual(Int64(32), Info.Operands[1].Memory.Displacement);',
        '  Assert.AreEqual(0, Info.Operands[1].Memory.BroadcastCount);',
        '  Assert.IsFalse(Info.Encoding.BBit);',
        "  Assert.IsTrue(TNativeAsmDisassembler.DecodeOne(ReadHex('62f16cd9584b04'), $400000, 0, Info, dm32));",
        '  Assert.IsTrue(Info.OperandsComplete);', '  Assert.IsTrue(Info.Encoding.BBit);',
        '  Assert.IsTrue(Info.Operands[2].Kind = dokMemory);',
        '  Assert.AreEqual(32, Info.Operands[2].Memory.WidthBits);',
        '  Assert.AreEqual(Int64(16), Info.Operands[2].Memory.Displacement);',
        '  Assert.AreEqual(16, Info.Operands[2].Memory.BroadcastCount);',
        "  Assert.IsTrue(TNativeAsmDisassembler.DecodeOne(ReadHex('62f3754b1fd204'), $400000, 0, Info, dm32));",
        '  Assert.IsTrue(Info.OperandsComplete);', "  Assert.AreEqual('vpcmpneqd', Info.Mnemonic);",
        '  Assert.AreEqual(3, Integer(Length(Info.Operands)));', '  Assert.IsTrue(Info.Operands[0].RegisterValue.Kind = drkMask);',
        '  Assert.AreEqual(3, Integer(Info.Encoding.MaskID));',
        "  Assert.IsTrue(TNativeAsmDisassembler.DecodeOne(ReadHex('0fe0ca'), $400000, 0, Info, dm32));",
        '  Assert.IsFalse(Info.OperandsComplete);',
        "  Assert.IsTrue(TNativeAsmDisassembler.DecodeOne(ReadHex('62f16cc958'), $400000, 0, Info, dm32));",
        '  Assert.IsTrue(Info.IsData);', '  Assert.IsFalse(Info.OperandsComplete);',
        'end;', '', 'initialization', '  TDUnitX.RegisterTestFixture(TDisassemblerStructuredTests);', 'end.'
    ]
    return ('\r\n'.join(lines) + '\r\n').encode('utf-8')


def main() -> None:
    ap = argparse.ArgumentParser()
    ap.add_argument('--check', action='store_true')
    args = ap.parse_args()
    unit = render()
    use = f"  {NAME} in 'DUnitX\\{NAME}.pas',"
    ref = f'<DCCReference Include="DUnitX\\{NAME}.pas"/>'
    if args.check:
        if UNIT.read_bytes() != unit or use not in DPR.read_text(encoding='utf-8') or ref not in DPROJ.read_text(encoding='utf-8'):
            raise ValueError('Structured fixture or project registration is stale')
    else:
        UNIT.write_bytes(unit)
        dpr = DPR.read_text(encoding='utf-8')
        dproj = DPROJ.read_text(encoding='utf-8')
        if use not in dpr:
            marker = "  NativeAsm.Tests.Disassembler.Neural in 'DUnitX\\NativeAsm.Tests.Disassembler.Neural.pas',"
            if dpr.count(marker) != 1:
                raise ValueError('DPR insertion marker changed')
            dpr = dpr.replace(marker, use + '\n' + marker)
            DPR.write_bytes(dpr.replace('\n', '\r\n').encode('utf-8'))
        if ref not in dproj:
            marker = '<DCCReference Include="DUnitX\\NativeAsm.Tests.Disassembler.Neural.pas"/>'
            if dproj.count(marker) != 1:
                raise ValueError('DPROJ insertion marker changed')
            dproj = dproj.replace(marker, ref + '\n        ' + marker)
            DPROJ.write_bytes(dproj.replace('\n', '\r\n').encode('utf-8-sig') if DPROJ.read_bytes().startswith(b'\xef\xbb\xbf') else dproj.replace('\n', '\r\n').encode('utf-8'))
    print('Structured fixture: one DUnitX method, register/memory/mask/alias/fallback coverage, check=' + str(args.check))


if __name__ == '__main__':
    main()
