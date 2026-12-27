unit NativeAsm.Tests.Disassembler.Structured;

interface

uses
  System.SysUtils,
  DUnitX.TestFramework,
  NativeAsm.Disassembler;

type
  [TestFixture]
  TDisassemblerStructuredTests = class
  public
    [Test] procedure EvexTypedOperands;
    [Test] procedure VmxPointerTypedOperands;
    [Test] procedure PtwriteTypedOperands;
  end;

implementation

function ReadHex(const Hex: string): TBytes;
var I: Integer;
begin
  SetLength(Result, Length(Hex) div 2);
  for I := 0 to High(Result) do Result[I] := Byte(StrToInt('$' + Copy(Hex, I * 2 + 1, 2)));
end;

procedure TDisassemblerStructuredTests.EvexTypedOperands;
var Info: TNativeAsmDisasmInstruction;
begin
  Assert.IsTrue(TNativeAsmDisassembler.DecodeOne(ReadHex('62f16cc958cb'), $400000, 0, Info, dm32));
  Assert.IsTrue(Info.OperandsComplete);
  Assert.IsTrue(Info.Encoding.Kind = dekEvex);
  Assert.AreEqual(512, Info.Encoding.VectorBits);
  Assert.AreEqual(1, Integer(Info.Encoding.MaskID));
  Assert.AreEqual(3, Integer(Length(Info.Operands)));
  Assert.IsTrue(Info.Operands[0].Kind = dokRegister);
  Assert.IsTrue(Info.Operands[0].RegisterValue.Kind = drkZmm);
  Assert.AreEqual(1, Info.Operands[0].RegisterValue.Index);
  Assert.AreEqual(2, Info.Operands[1].RegisterValue.Index);
  Assert.AreEqual(3, Info.Operands[2].RegisterValue.Index);
  Assert.AreEqual(1, Integer(Info.Operands[0].MaskID));
  Assert.IsTrue(Info.Operands[0].Zeroing);
  Assert.IsTrue(TNativeAsmDisassembler.DecodeOne(ReadHex('62f27dc9584c5008'), $400000, 0, Info, dm32));
  Assert.IsTrue(Info.OperandsComplete);
  Assert.IsTrue(Info.Operands[1].Kind = dokMemory);
  Assert.AreEqual(32, Info.Operands[1].Memory.WidthBits);
  Assert.AreEqual(32, Info.Operands[1].Memory.AddressBits);
  Assert.AreEqual(0, Info.Operands[1].Memory.Base.Index);
  Assert.AreEqual(2, Info.Operands[1].Memory.Index.Index);
  Assert.AreEqual(2, Info.Operands[1].Memory.Scale);
  Assert.AreEqual(Int64(32), Info.Operands[1].Memory.Displacement);
  Assert.AreEqual(0, Info.Operands[1].Memory.BroadcastCount);
  Assert.IsFalse(Info.Encoding.BBit);
  Assert.IsTrue(TNativeAsmDisassembler.DecodeOne(ReadHex('62f16cd9584b04'), $400000, 0, Info, dm32));
  Assert.IsTrue(Info.OperandsComplete);
  Assert.IsTrue(Info.Encoding.BBit);
  Assert.IsTrue(Info.Operands[2].Kind = dokMemory);
  Assert.AreEqual(32, Info.Operands[2].Memory.WidthBits);
  Assert.AreEqual(Int64(16), Info.Operands[2].Memory.Displacement);
  Assert.AreEqual(16, Info.Operands[2].Memory.BroadcastCount);
  Assert.IsTrue(TNativeAsmDisassembler.DecodeOne(ReadHex('62f3754b1fd204'), $400000, 0, Info, dm32));
  Assert.IsTrue(Info.OperandsComplete);
  Assert.AreEqual('vpcmpneqd', Info.Mnemonic);
  Assert.AreEqual(3, Integer(Length(Info.Operands)));
  Assert.IsTrue(Info.Operands[0].RegisterValue.Kind = drkMask);
  Assert.AreEqual(3, Integer(Info.Encoding.MaskID));
  Assert.IsTrue(TNativeAsmDisassembler.DecodeOne(ReadHex('0fe0ca'), $400000, 0, Info, dm32));
  Assert.IsFalse(Info.OperandsComplete);
  Assert.IsTrue(TNativeAsmDisassembler.DecodeOne(ReadHex('62f16cc958'), $400000, 0, Info, dm32));
  Assert.IsTrue(Info.IsData);
  Assert.IsFalse(Info.OperandsComplete);
end;

procedure TDisassemblerStructuredTests.VmxPointerTypedOperands;
var Info: TNativeAsmDisasmInstruction;
begin
  Assert.IsTrue(TNativeAsmDisassembler.DecodeOne(ReadHex('0fc730'), $400000, 0, Info, dm64));
  Assert.AreEqual('vmptrld', Info.Mnemonic);
  Assert.AreEqual('qword ptr [rax]', Info.OperandText);
  Assert.IsTrue(Info.OperandsComplete);
  Assert.IsTrue(Info.Encoding.Kind = dekLegacy);
  Assert.IsTrue(Info.Encoding.HasModRM);
  Assert.AreEqual(1, Integer(Length(Info.Operands)));
  Assert.IsTrue(Info.Operands[0].Kind = dokMemory);
  Assert.AreEqual(64, Info.Operands[0].Memory.WidthBits);
  Assert.AreEqual(64, Info.Operands[0].Memory.AddressBits);
  Assert.AreEqual(0, Info.Operands[0].Memory.Base.Index);
  Assert.IsTrue(TNativeAsmDisassembler.DecodeOne(ReadHex('0fc738'), $400000, 0, Info, dm32));
  Assert.AreEqual('vmptrst', Info.Mnemonic);
  Assert.AreEqual('qword ptr [eax]', Info.OperandText);
  Assert.IsTrue(Info.OperandsComplete);
  Assert.AreEqual(32, Info.Operands[0].Memory.AddressBits);
  Assert.AreEqual(64, Info.Operands[0].Memory.WidthBits);
  Assert.IsTrue(TNativeAsmDisassembler.DecodeOne(ReadHex('640fc73540000000'), $400000, 0, Info, dm64));
  Assert.AreEqual('vmptrld', Info.Mnemonic);
  Assert.AreEqual(8, Info.Size);
  Assert.AreEqual('qword ptr fs:[rip+$40]', Info.OperandText);
  Assert.IsTrue(Info.OperandsComplete);
  Assert.IsTrue(Info.Operands[0].Memory.RipRelative);
  Assert.AreEqual('fs:', Info.Operands[0].Memory.Segment);
  Assert.IsTrue(Info.Operands[0].Memory.Displacement = 64);
  Assert.IsTrue(TNativeAsmDisassembler.DecodeOne(ReadHex('640fc735400000'), $400000, 0, Info, dm64));
  Assert.IsTrue(Info.IsData);
  Assert.IsTrue(TNativeAsmDisassembler.DecodeOne(ReadHex('0fc7f0'), $400000, 0, Info, dm64));
  Assert.AreEqual('rdrand', Info.Mnemonic);
end;

procedure TDisassemblerStructuredTests.PtwriteTypedOperands;
var Info: TNativeAsmDisasmInstruction;
begin
  Assert.IsTrue(TNativeAsmDisassembler.DecodeOne(ReadHex('f30faee0'), $400000, 0, Info, dm64));
  Assert.AreEqual('ptwrite', Info.Mnemonic);
  Assert.AreEqual('eax', Info.OperandText);
  Assert.IsTrue(Info.OperandsComplete);
  Assert.IsTrue(Info.Encoding.HasF3);
  Assert.AreEqual(1, Integer(Length(Info.Operands)));
  Assert.IsTrue(Info.Operands[0].Kind = dokRegister);
  Assert.AreEqual(32, Info.Operands[0].RegisterValue.WidthBits);
  Assert.AreEqual(0, Info.Operands[0].RegisterValue.Index);
  Assert.IsTrue(TNativeAsmDisassembler.DecodeOne(ReadHex('f3480faee0'), $400000, 0, Info, dm64));
  Assert.AreEqual('ptwrite', Info.Mnemonic);
  Assert.AreEqual('rax', Info.OperandText);
  Assert.AreEqual(64, Info.Operands[0].RegisterValue.WidthBits);
  Assert.IsTrue(TNativeAsmDisassembler.DecodeOne(ReadHex('f30faee0'), $400000, 0, Info, dm32));
  Assert.AreEqual('ptwrite', Info.Mnemonic);
  Assert.AreEqual('eax', Info.OperandText);
  Assert.IsTrue(TNativeAsmDisassembler.DecodeOne(ReadHex('64f30fae2510000000'), $400000, 0, Info, dm64));
  Assert.AreEqual('ptwrite', Info.Mnemonic);
  Assert.AreEqual(9, Info.Size);
  Assert.AreEqual('dword ptr fs:[rip+$10]', Info.OperandText);
  Assert.IsTrue(Info.OperandsComplete);
  Assert.IsTrue(Info.Operands[0].Memory.RipRelative);
  Assert.AreEqual('fs:', Info.Operands[0].Memory.Segment);
  Assert.IsTrue(TNativeAsmDisassembler.DecodeOne(ReadHex('64f30fae25100000'), $400000, 0, Info, dm64));
  Assert.IsTrue(Info.IsData);
  Assert.IsTrue(TNativeAsmDisassembler.DecodeOne(ReadHex('f30fae'), $400000, 0, Info, dm64));
  Assert.IsTrue(Info.IsData);
end;

initialization
  TDUnitX.RegisterTestFixture(TDisassemblerStructuredTests);
end.
