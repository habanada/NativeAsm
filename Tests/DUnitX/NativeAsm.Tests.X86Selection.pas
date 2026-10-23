unit NativeAsm.Tests.X86Selection;

interface

uses
  System.SysUtils,
  DUnitX.TestFramework,
  NativeAsm.InstructionDB,
  NativeAsm.X86.Model,
  NativeAsm.X86.Selection,
  NativeAsm.X86.Encoding;

type
  [TestFixture]
  TX86SelectionTests = class
  private
    procedure CheckBytes(const Expected: array of Byte; const Actual: TBytes);
  public
    [Test] procedure SelectsLegacyCanonicalRegisterForm;
    [Test] procedure RejectsLegacyFormForApxRegisters;
    [Test] procedure SelectsRex2Pushp;
    [Test] procedure SelectsApxNddWidths;
    [Test] procedure SelectsEvexVectorWidths;
    [Test] procedure SelectsEvexExtendedMemoryForm;
    [Test] procedure RejectsVectorWidthMismatch;
    [Test] procedure MatchesImmediateRanges;
    [Test] procedure HandlesImplicitOperands;
    [Test] procedure RejectsAmbiguousUnsizedMemory;
    [Test] procedure TypedMemoryDisambiguates;
    [Test] procedure RejectsInvalidAddressWidth;
    [Test] procedure RejectsHigh8WhenRexIsRequired;
  end;

implementation

procedure TX86SelectionTests.CheckBytes(const Expected: array of Byte; const Actual: TBytes);
var
  I: Integer;
begin
  Assert.AreEqual(Length(Expected), Length(Actual));
  for I := 0 to High(Expected) do Assert.AreEqual(Expected[I], Actual[I], Format('byte %d', [I]));
end;

procedure TX86SelectionTests.SelectsLegacyCanonicalRegisterForm;
var
  O: array[0..1] of TX86Operand;
  F: Integer;
begin
  O[0] := TX86Operand.RegOp(TX86RegisterRef.Gp(0, xrw64));
  O[1] := TX86Operand.RegOp(TX86RegisterRef.Gp(3, xrw64));
  F := TX86FormSelector.SelectForm('add', O);
  Assert.AreEqual(37, F);
  CheckBytes([$48, $03, $C3], TX86FormEncoder.EncodeForm(F, O));
end;

procedure TX86SelectionTests.RejectsLegacyFormForApxRegisters;
var
  O: array[0..1] of TX86Operand;
begin
  O[0] := TX86Operand.RegOp(TX86RegisterRef.Gp(16, xrw64));
  O[1] := TX86Operand.RegOp(TX86RegisterRef.Gp(17, xrw64));
  Assert.AreEqual(-1, TX86FormSelector.SelectForm('add', O));
end;

procedure TX86SelectionTests.SelectsRex2Pushp;
var
  O: array[0..0] of TX86Operand;
  F: Integer;
begin
  O[0] := TX86Operand.RegOp(TX86RegisterRef.Gp(16, xrw64));
  F := TX86FormSelector.SelectForm('pushp', O);
  Assert.AreEqual(613, F);
  CheckBytes([$D5, $18, $50], TX86FormEncoder.EncodeForm(F, O));
end;

procedure TX86SelectionTests.SelectsApxNddWidths;
var
  O: array[0..2] of TX86Operand;
  F: Integer;
begin
  O[0] := TX86Operand.RegOp(TX86RegisterRef.Gp(16, xrw32));
  O[1] := TX86Operand.RegOp(TX86RegisterRef.Gp(17, xrw32));
  O[2] := TX86Operand.RegOp(TX86RegisterRef.Gp(18, xrw32));
  F := TX86FormSelector.SelectForm('adcx', O);
  Assert.AreEqual(614, F);
  CheckBytes([$62, $EC, $7D, $10, $66, $CA], TX86FormEncoder.EncodeForm(F, O));
  O[0] := TX86Operand.RegOp(TX86RegisterRef.Gp(16, xrw64));
  O[1] := TX86Operand.RegOp(TX86RegisterRef.Gp(17, xrw64));
  O[2] := TX86Operand.RegOp(TX86RegisterRef.Gp(18, xrw64));
  F := TX86FormSelector.SelectForm('adcx', O);
  Assert.AreEqual(615, F);
  CheckBytes([$62, $EC, $FD, $10, $66, $CA], TX86FormEncoder.EncodeForm(F, O));
end;

procedure TX86SelectionTests.SelectsEvexVectorWidths;
var
  O: array[0..2] of TX86Operand;
begin
  O[0] := TX86Operand.RegOp(TX86RegisterRef.Vec(16, xrw128));
  O[1] := TX86Operand.RegOp(TX86RegisterRef.Vec(17, xrw128));
  O[2] := TX86Operand.RegOp(TX86RegisterRef.Vec(18, xrw128));
  Assert.AreEqual(616, TX86FormSelector.SelectForm('vpsadbw', O));
  O[0] := TX86Operand.RegOp(TX86RegisterRef.Vec(16, xrw256));
  O[1] := TX86Operand.RegOp(TX86RegisterRef.Vec(17, xrw256));
  O[2] := TX86Operand.RegOp(TX86RegisterRef.Vec(18, xrw256));
  Assert.AreEqual(617, TX86FormSelector.SelectForm('vpsadbw', O));
  O[0] := TX86Operand.RegOp(TX86RegisterRef.Vec(31, xrw512));
  O[1] := TX86Operand.RegOp(TX86RegisterRef.Vec(30, xrw512));
  O[2] := TX86Operand.RegOp(TX86RegisterRef.Vec(29, xrw512));
  Assert.AreEqual(618, TX86FormSelector.SelectForm('vpsadbw', O));
end;

procedure TX86SelectionTests.SelectsEvexExtendedMemoryForm;
var
  O: array[0..2] of TX86Operand;
  F: Integer;
begin
  O[0] := TX86Operand.RegOp(TX86RegisterRef.Vec(20, xrw512));
  O[1] := TX86Operand.RegOp(TX86RegisterRef.Vec(21, xrw512));
  O[2] := TX86Operand.MemOp(TX86MemoryOperand.Create(TX86Address.BaseIndex(TX86RegisterRef.Gp(28, xrw64), TX86RegisterRef.Gp(29, xrw64), xs4, 64), xms512));
  F := TX86FormSelector.SelectForm('vpsadbw', O);
  Assert.AreEqual(618, F);
  CheckBytes([$62, $89, $51, $40, $F6, $64, $AC, $01], TX86FormEncoder.EncodeForm(F, O));
end;

procedure TX86SelectionTests.RejectsVectorWidthMismatch;
var
  O: array[0..2] of TX86Operand;
begin
  O[0] := TX86Operand.RegOp(TX86RegisterRef.Vec(16, xrw512));
  O[1] := TX86Operand.RegOp(TX86RegisterRef.Vec(17, xrw512));
  O[2] := TX86Operand.RegOp(TX86RegisterRef.Vec(18, xrw256));
  Assert.AreEqual(-1, TX86FormSelector.SelectForm('vpsadbw', O));
end;

procedure TX86SelectionTests.MatchesImmediateRanges;
var
  O: array[0..1] of TX86Operand;
begin
  O[0] := TX86Operand.RegOp(TX86RegisterRef.Gp(0, xrw64));
  O[1] := TX86Operand.ImmOp(127);
  Assert.AreEqual(30, TX86FormSelector.SelectForm('add', O));
  O[1] := TX86Operand.ImmOp(128);
  Assert.AreEqual(22, TX86FormSelector.SelectForm('add', O));
end;

procedure TX86SelectionTests.HandlesImplicitOperands;
begin
  Assert.AreEqual(502, TX86FormSelector.SelectForm('cpuid', []));
end;

procedure TX86SelectionTests.RejectsAmbiguousUnsizedMemory;
var
  O: array[0..0] of TX86Operand;
  Raised: Boolean;
begin
  O[0] := TX86Operand.MemOp(TX86MemoryOperand.Create(TX86Address.BaseDisp(TX86RegisterRef.Gp(0, xrw64)), xmsUnspecified));
  Raised := False;
  try
    TX86FormSelector.SelectForm('push', O);
  except
    on EX86SelectionError do Raised := True;
  end;
  Assert.IsTrue(Raised);
end;

procedure TX86SelectionTests.TypedMemoryDisambiguates;
var
  O: array[0..0] of TX86Operand;
begin
  O[0] := TX86Operand.MemOp(TX86MemoryOperand.Create(TX86Address.BaseDisp(TX86RegisterRef.Gp(0, xrw64)), xms64));
  Assert.AreEqual(283, TX86FormSelector.SelectForm('push', O));
end;

procedure TX86SelectionTests.RejectsInvalidAddressWidth;
var
  O: array[0..1] of TX86Operand;
begin
  O[0] := TX86Operand.MemOp(TX86MemoryOperand.Create(TX86Address.BaseDisp(TX86RegisterRef.Gp(0, xrw32), 0, xas64), xms64));
  O[1] := TX86Operand.RegOp(TX86RegisterRef.Gp(3, xrw64));
  Assert.AreEqual(-1, TX86FormSelector.SelectForm('add', O));
end;

procedure TX86SelectionTests.RejectsHigh8WhenRexIsRequired;
var
  O: array[0..1] of TX86Operand;
begin
  O[0] := TX86Operand.RegOp(TX86RegisterRef.Gp(0, xrw8High));
  O[1] := TX86Operand.RegOp(TX86RegisterRef.Gp(3, xrw8));
  Assert.AreEqual(34, TX86FormSelector.SelectForm('add', O));
  O[1] := TX86Operand.RegOp(TX86RegisterRef.Gp(8, xrw8));
  Assert.AreEqual(-1, TX86FormSelector.SelectForm('add', O));
end;

initialization
  TDUnitX.RegisterTestFixture(TX86SelectionTests);

end.
