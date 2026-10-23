unit NativeAsm.Tests.X86Encoding;

interface

uses
  System.SysUtils,
  DUnitX.TestFramework,
  NativeAsm.InstructionDB,
  NativeAsm.X86.Model,
  NativeAsm.X86.Encoding;

type
  TEncodingProc = reference to procedure;

  [TestFixture]
  TX86EncodingPipelineTests = class
  private
    procedure ExpectEncodingError(const Proc: TEncodingProc);
    procedure CheckBytes(const Expected: array of Byte; const Actual: TBytes);
    function FindAddForm(AWidth: Byte): Integer;
    function FindEncodedForm(const Mnemonic: string; APrefix: TDbEffectivePrefix; AW: TDbEncodingW; ALength: TDbVectorLength): Integer;
    function Form(AOpcode: Byte; AOperandCount, ARegIndex, ARmIndex: Integer): TEncodingDescriptor;
  public
    [Test] procedure CurrentDbLegacyRegisterForm;
    [Test] procedure CurrentDbLegacyMemoryForm;
    [Test] procedure LegacyAddressAndOperandSizePrefixes;
    [Test] procedure Rex2MapZeroEndToEnd;
    [Test] procedure Rex2MapOneEndToEnd;
    [Test] procedure VexRegisterFormEndToEnd;
    [Test] procedure VexMemoryFormEndToEnd;
    [Test] procedure EvexRegisterFormEndToEnd;
    [Test] procedure EvexCompressedMemoryFormEndToEnd;
    [Test] procedure ApxLegacyNddEndToEnd;
    [Test] procedure ApxPromotedVexEndToEnd;
    [Test] procedure RealDbCountsAndLegacyOrdinals;
    [Test] procedure RealDbRex2PushpEndToEnd;
    [Test] procedure RealDbApxAdcxEndToEnd;
    [Test] procedure RealDbEvexVpsadbwEndToEnd;
    [Test] procedure RejectsDescriptorOperandMismatch;
    [Test] procedure RejectsUnsupportedImmediateAndFixup;
  end;

implementation

procedure TX86EncodingPipelineTests.ExpectEncodingError(const Proc: TEncodingProc);
var
  Raised: Boolean;
begin
  Raised := False;
  try
    Proc;
  except
    on EX86EncodingError do Raised := True;
  end;
  Assert.IsTrue(Raised, 'EX86EncodingError expected');
end;

procedure TX86EncodingPipelineTests.CheckBytes(const Expected: array of Byte; const Actual: TBytes);
var
  I: Integer;
begin
  Assert.AreEqual(Length(Expected), Length(Actual));
  for I := 0 to High(Expected) do Assert.AreEqual(Expected[I], Actual[I], Format('byte %d', [I]));
end;

function TX86EncodingPipelineTests.FindAddForm(AWidth: Byte): Integer;
var
  M, I, F: Integer;
  D: PEncodingDescriptor;
begin
  M := TInstructionDb.MnemonicIndexOf('add');
  for I := 0 to TInstructionDb.MnemonicFormCount(M) - 1 do
  begin
    F := TInstructionDb.MnemonicFormIndex(M, I);
    D := TInstructionDb.Form(F);
    if (D^.Opcode = $01) and (D^.ExpandedWidth = AWidth) and (D^.ModRMKind = mkFromOperands) and (D^.ModRegOperandIdx = 1) and (D^.ModRmOperandIdx = 0) then Exit(F);
  end;
  raise Exception.CreateFmt('ADD form width %d not found', [AWidth]);
end;

function TX86EncodingPipelineTests.FindEncodedForm(const Mnemonic: string; APrefix: TDbEffectivePrefix; AW: TDbEncodingW; ALength: TDbVectorLength): Integer;
var
  M, I, F: Integer;
  E: TDbEncodingInfo;
begin
  M := TInstructionDb.MnemonicIndexOf(Mnemonic);
  if M < 0 then raise Exception.CreateFmt('%s mnemonic not found', [Mnemonic]);
  for I := 0 to TInstructionDb.MnemonicFormCount(M) - 1 do
  begin
    F := TInstructionDb.MnemonicFormIndex(M, I);
    E := TInstructionDb.EncodingInfo(F);
    if (E.EffectivePrefix = APrefix) and (E.W = AW) and (E.VectorLength = ALength) then Exit(F);
  end;
  raise Exception.CreateFmt('%s encoded form not found', [Mnemonic]);
end;

function TX86EncodingPipelineTests.Form(AOpcode: Byte; AOperandCount, ARegIndex, ARmIndex: Integer): TEncodingDescriptor;
begin
  Result := Default(TEncodingDescriptor);
  Result.Opcode := AOpcode;
  Result.ModRMKind := mkFromOperands;
  Result.ModRegOperandIdx := ARegIndex;
  Result.ModRmOperandIdx := ARmIndex;
  Result.OperandCount := AOperandCount;
end;

procedure TX86EncodingPipelineTests.CurrentDbLegacyRegisterForm;
var
  O: array[0..1] of TX86Operand;
  B: TBytes;
begin
  O[0] := TX86Operand.RegOp(TX86RegisterRef.Gp(0, xrw64));
  O[1] := TX86Operand.RegOp(TX86RegisterRef.Gp(3, xrw64));
  B := TX86FormEncoder.EncodeForm(FindAddForm(64), O);
  CheckBytes([$48, $01, $D8], B);
end;

procedure TX86EncodingPipelineTests.CurrentDbLegacyMemoryForm;
var
  O: array[0..1] of TX86Operand;
  B: TBytes;
begin
  O[0] := TX86Operand.MemOp(TX86MemoryOperand.Create(TX86Address.BaseIndex(TX86RegisterRef.Gp(12, xrw64), TX86RegisterRef.Gp(13, xrw64), xs4, $80), xms64));
  O[1] := TX86Operand.RegOp(TX86RegisterRef.Gp(9, xrw64));
  B := TX86FormEncoder.EncodeForm(FindAddForm(64), O);
  CheckBytes([$4F, $01, $8C, $AC, $80, $00, $00, $00], B);
end;

procedure TX86EncodingPipelineTests.LegacyAddressAndOperandSizePrefixes;
var
  O: array[0..1] of TX86Operand;
  B: TBytes;
begin
  O[0] := TX86Operand.MemOp(TX86MemoryOperand.Create(TX86Address.BaseIndex(TX86RegisterRef.Gp(0, xrw32), TX86RegisterRef.Gp(1, xrw32), xs2, $10, xas32), xms16));
  O[1] := TX86Operand.RegOp(TX86RegisterRef.Gp(2, xrw16));
  B := TX86FormEncoder.EncodeForm(FindAddForm(16), O);
  CheckBytes([$67, $66, $01, $54, $48, $10], B);
end;

procedure TX86EncodingPipelineTests.Rex2MapZeroEndToEnd;
var
  D: TEncodingDescriptor;
  E: TDbEncodingInfo;
  O: array[0..1] of TX86Operand;
begin
  D := Form($01, 2, 1, 0);
  E := TDbEncodingInfo.Rex2(dbom0, mpNone, dbw1);
  O[0] := TX86Operand.RegOp(TX86RegisterRef.Gp(16, xrw64));
  O[1] := TX86Operand.RegOp(TX86RegisterRef.Gp(17, xrw64));
  CheckBytes([$D5, $58, $01, $C8], TX86FormEncoder.EncodeSelected(D, E, O));
end;

procedure TX86EncodingPipelineTests.Rex2MapOneEndToEnd;
var
  D: TEncodingDescriptor;
  E: TDbEncodingInfo;
  O: array[0..1] of TX86Operand;
begin
  D := Form($AF, 2, 0, 1);
  E := TDbEncodingInfo.Rex2(dbom1, mpNone, dbw1);
  O[0] := TX86Operand.RegOp(TX86RegisterRef.Gp(16, xrw64));
  O[1] := TX86Operand.RegOp(TX86RegisterRef.Gp(17, xrw64));
  CheckBytes([$D5, $D8, $AF, $C1], TX86FormEncoder.EncodeSelected(D, E, O));
end;

procedure TX86EncodingPipelineTests.VexRegisterFormEndToEnd;
var
  D: TEncodingDescriptor;
  E: TDbEncodingInfo;
  O: array[0..2] of TX86Operand;
begin
  D := Form($F2, 3, 0, 2);
  E := TDbEncodingInfo.Vex(dbom2, mpNone, dbw1, dbvl128, 1);
  O[0] := TX86Operand.RegOp(TX86RegisterRef.Gp(8, xrw64));
  O[1] := TX86Operand.RegOp(TX86RegisterRef.Gp(9, xrw64));
  O[2] := TX86Operand.RegOp(TX86RegisterRef.Gp(10, xrw64));
  CheckBytes([$C4, $42, $B0, $F2, $C2], TX86FormEncoder.EncodeSelected(D, E, O));
end;

procedure TX86EncodingPipelineTests.VexMemoryFormEndToEnd;
var
  D: TEncodingDescriptor;
  E: TDbEncodingInfo;
  O: array[0..2] of TX86Operand;
begin
  D := Form($58, 3, 0, 2);
  E := TDbEncodingInfo.Vex(dbom1, mpNone, dbw0, dbvl128, 1);
  O[0] := TX86Operand.RegOp(TX86RegisterRef.Vec(1, xrw128));
  O[1] := TX86Operand.RegOp(TX86RegisterRef.Vec(2, xrw128));
  O[2] := TX86Operand.MemOp(TX86MemoryOperand.Create(TX86Address.BaseIndex(TX86RegisterRef.Gp(12, xrw64), TX86RegisterRef.Gp(13, xrw64), xs4, $20), xms128));
  CheckBytes([$C4, $81, $68, $58, $4C, $AC, $20], TX86FormEncoder.EncodeSelected(D, E, O));
end;

procedure TX86EncodingPipelineTests.EvexRegisterFormEndToEnd;
var
  D: TEncodingDescriptor;
  E: TDbEncodingInfo;
  O: array[0..2] of TX86Operand;
begin
  D := Form($58, 3, 0, 2);
  E := TDbEncodingInfo.Evex(dbom1, mpNone, dbw0, dbvl512, 1);
  O[0] := TX86Operand.RegOp(TX86RegisterRef.Vec(16, xrw512));
  O[1] := TX86Operand.RegOp(TX86RegisterRef.Vec(17, xrw512));
  O[2] := TX86Operand.RegOp(TX86RegisterRef.Vec(18, xrw512));
  CheckBytes([$62, $A1, $74, $40, $58, $C2], TX86FormEncoder.EncodeSelected(D, E, O));
end;

procedure TX86EncodingPipelineTests.EvexCompressedMemoryFormEndToEnd;
var
  D: TEncodingDescriptor;
  E: TDbEncodingInfo;
  O: array[0..1] of TX86Operand;
begin
  D := Form($6F, 2, 0, 1);
  E := TDbEncodingInfo.Evex(dbom1, mpF3, dbw0, dbvl512, -1, -1, 64);
  O[0] := TX86Operand.RegOp(TX86RegisterRef.Vec(20, xrw512));
  O[1] := TX86Operand.MemOp(TX86MemoryOperand.Create(TX86Address.BaseIndex(TX86RegisterRef.Gp(28, xrw64), TX86RegisterRef.Gp(29, xrw64), xs4, 64), xms512));
  CheckBytes([$62, $89, $7A, $48, $6F, $64, $AC, $01], TX86FormEncoder.EncodeSelected(D, E, O));
end;

procedure TX86EncodingPipelineTests.ApxLegacyNddEndToEnd;
var
  D: TEncodingDescriptor;
  E: TDbEncodingInfo;
  O: array[0..2] of TX86Operand;
begin
  D := Form($01, 3, 2, 1);
  E := TDbEncodingInfo.Evex(dbom4, mpNone, dbw1, dbvlNone, 0, -1, 0, DB_EF_APX_LEGACY or DB_EF_EVEX_ND);
  O[0] := TX86Operand.RegOp(TX86RegisterRef.Gp(16, xrw64));
  O[1] := TX86Operand.RegOp(TX86RegisterRef.Gp(17, xrw64));
  O[2] := TX86Operand.RegOp(TX86RegisterRef.Gp(18, xrw64));
  CheckBytes([$62, $EC, $FC, $10, $01, $D1], TX86FormEncoder.EncodeSelected(D, E, O));
end;

procedure TX86EncodingPipelineTests.ApxPromotedVexEndToEnd;
var
  D: TEncodingDescriptor;
  E: TDbEncodingInfo;
  O: array[0..2] of TX86Operand;
begin
  D := Form($F2, 3, 0, 2);
  E := TDbEncodingInfo.Evex(dbom2, mpNone, dbw1, dbvl128, 1, -1, 0, DB_EF_APX_VEX);
  O[0] := TX86Operand.RegOp(TX86RegisterRef.Gp(16, xrw64));
  O[1] := TX86Operand.RegOp(TX86RegisterRef.Gp(17, xrw64));
  O[2] := TX86Operand.RegOp(TX86RegisterRef.Gp(18, xrw64));
  CheckBytes([$62, $EA, $F4, $00, $F2, $C2], TX86FormEncoder.EncodeSelected(D, E, O));
end;

procedure TX86EncodingPipelineTests.RealDbCountsAndLegacyOrdinals;
begin
  Assert.AreEqual(619, TInstructionDb.FormCount);
  Assert.AreEqual(187, TInstructionDb.MnemonicCount);
  Assert.AreEqual(184, TInstructionDb.MnemonicIndexOf('adcx'));
  Assert.AreEqual(185, TInstructionDb.MnemonicIndexOf('pushp'));
  Assert.AreEqual(186, TInstructionDb.MnemonicIndexOf('vpsadbw'));
  Assert.AreEqual(613, TInstructionDb.MnemonicFormIndex(185, 0));
  Assert.AreEqual(614, TInstructionDb.MnemonicFormIndex(184, 0));
  Assert.AreEqual(616, TInstructionDb.MnemonicFormIndex(186, 0));
end;

procedure TX86EncodingPipelineTests.RealDbRex2PushpEndToEnd;
var
  F: Integer;
  E: TDbEncodingInfo;
  O: array[0..0] of TX86Operand;
begin
  F := FindEncodedForm('pushp', dbpRex2, dbw1, dbvlNone);
  E := TInstructionDb.EncodingInfo(F);
  Assert.AreEqual(Integer(dbom0), Integer(E.OpcodeMap));
  Assert.AreEqual(Byte(1), TInstructionDb.Form(F)^.OperandCount);
  O[0] := TX86Operand.RegOp(TX86RegisterRef.Gp(16, xrw64));
  CheckBytes([$D5, $18, $50], TX86FormEncoder.EncodeForm(F, O));
end;

procedure TX86EncodingPipelineTests.RealDbApxAdcxEndToEnd;
var
  F: Integer;
  E: TDbEncodingInfo;
  O: array[0..2] of TX86Operand;
begin
  F := FindEncodedForm('adcx', dbpEvex, dbw0, dbvlNone);
  E := TInstructionDb.EncodingInfo(F);
  Assert.IsTrue(E.HasFlag(DB_EF_APX_LEGACY));
  Assert.IsTrue(E.HasFlag(DB_EF_EVEX_ND));
  Assert.AreEqual(0, Integer(E.VvvvOperandIdx));
  O[0] := TX86Operand.RegOp(TX86RegisterRef.Gp(16, xrw32));
  O[1] := TX86Operand.RegOp(TX86RegisterRef.Gp(17, xrw32));
  O[2] := TX86Operand.RegOp(TX86RegisterRef.Gp(18, xrw32));
  CheckBytes([$62, $EC, $7D, $10, $66, $CA], TX86FormEncoder.EncodeForm(F, O));
  F := FindEncodedForm('adcx', dbpEvex, dbw1, dbvlNone);
  O[0] := TX86Operand.RegOp(TX86RegisterRef.Gp(16, xrw64));
  O[1] := TX86Operand.RegOp(TX86RegisterRef.Gp(17, xrw64));
  O[2] := TX86Operand.RegOp(TX86RegisterRef.Gp(18, xrw64));
  CheckBytes([$62, $EC, $FD, $10, $66, $CA], TX86FormEncoder.EncodeForm(F, O));
end;

procedure TX86EncodingPipelineTests.RealDbEvexVpsadbwEndToEnd;
var
  F: Integer;
  E: TDbEncodingInfo;
  O: array[0..2] of TX86Operand;
begin
  F := FindEncodedForm('vpsadbw', dbpEvex, dbwIgnored, dbvl128);
  E := TInstructionDb.EncodingInfo(F);
  Assert.AreEqual(16, Integer(E.TupleScale));
  O[0] := TX86Operand.RegOp(TX86RegisterRef.Vec(16, xrw128));
  O[1] := TX86Operand.RegOp(TX86RegisterRef.Vec(17, xrw128));
  O[2] := TX86Operand.RegOp(TX86RegisterRef.Vec(18, xrw128));
  CheckBytes([$62, $A1, $75, $00, $F6, $C2], TX86FormEncoder.EncodeForm(F, O));
  F := FindEncodedForm('vpsadbw', dbpEvex, dbwIgnored, dbvl256);
  O[0] := TX86Operand.RegOp(TX86RegisterRef.Vec(16, xrw256));
  O[1] := TX86Operand.RegOp(TX86RegisterRef.Vec(17, xrw256));
  O[2] := TX86Operand.RegOp(TX86RegisterRef.Vec(18, xrw256));
  CheckBytes([$62, $A1, $75, $20, $F6, $C2], TX86FormEncoder.EncodeForm(F, O));
  F := FindEncodedForm('vpsadbw', dbpEvex, dbwIgnored, dbvl512);
  E := TInstructionDb.EncodingInfo(F);
  Assert.AreEqual(64, Integer(E.TupleScale));
  O[0] := TX86Operand.RegOp(TX86RegisterRef.Vec(16, xrw512));
  O[1] := TX86Operand.RegOp(TX86RegisterRef.Vec(17, xrw512));
  O[2] := TX86Operand.RegOp(TX86RegisterRef.Vec(18, xrw512));
  CheckBytes([$62, $A1, $75, $40, $F6, $C2], TX86FormEncoder.EncodeForm(F, O));
  O[0] := TX86Operand.RegOp(TX86RegisterRef.Vec(20, xrw512));
  O[1] := TX86Operand.RegOp(TX86RegisterRef.Vec(21, xrw512));
  O[2] := TX86Operand.MemOp(TX86MemoryOperand.Create(TX86Address.BaseIndex(TX86RegisterRef.Gp(28, xrw64), TX86RegisterRef.Gp(29, xrw64), xs4, 64), xms512));
  CheckBytes([$62, $89, $51, $40, $F6, $64, $AC, $01], TX86FormEncoder.EncodeForm(F, O));
end;

procedure TX86EncodingPipelineTests.RejectsDescriptorOperandMismatch;
var
  D: TEncodingDescriptor;
  E: TDbEncodingInfo;
  O: array[0..0] of TX86Operand;
begin
  D := Form($01, 2, 1, 0);
  E := TDbEncodingInfo.Legacy(dbom0, mpNone, dbw1);
  O[0] := TX86Operand.RegOp(TX86RegisterRef.Gp(0, xrw64));
  ExpectEncodingError(procedure begin TX86FormEncoder.EncodeSelected(D, E, O); end);
end;

procedure TX86EncodingPipelineTests.RejectsUnsupportedImmediateAndFixup;
var
  D: TEncodingDescriptor;
  E: TDbEncodingInfo;
  O: array[0..0] of TX86Operand;
begin
  D := Default(TEncodingDescriptor);
  D.Opcode := $83;
  D.ModRMKind := mkFixedRegField;
  D.ModRmOperandIdx := 0;
  D.OperandCount := 1;
  D.ImmediateBytes := 1;
  E := TDbEncodingInfo.Legacy(dbom0, mpNone, dbw1);
  O[0] := TX86Operand.RegOp(TX86RegisterRef.Gp(0, xrw64));
  ExpectEncodingError(procedure begin TX86FormEncoder.EncodeSelected(D, E, O); end);
  D.ImmediateBytes := 0;
  D.HasFixup := True;
  ExpectEncodingError(procedure begin TX86FormEncoder.EncodeSelected(D, E, O); end);
end;

initialization
  TDUnitX.RegisterTestFixture(TX86EncodingPipelineTests);

end.
