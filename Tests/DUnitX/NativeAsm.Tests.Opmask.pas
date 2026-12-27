unit NativeAsm.Tests.Opmask;

interface

uses
  System.SysUtils,
  DUnitX.TestFramework,
  NativeAsm.InstructionDB,
  NativeAsm.Evex.Db,
  NativeAsm.Opmask.Db,
  NativeAsm.Opmask.Encoder,
  NativeAsm.X86.Model,
  NativeAsm.X86.Prefixes;

type
  [TestFixture]
  TOpmaskTests = class
  private
    procedure CheckBytes(const Expected, Actual: array of Byte);
    procedure Check(FormIndex: Integer; const Mnemonic: string; const Operands: array of TX86Operand; const Expected: array of Byte);
    procedure Reject(const Mnemonic: string; const Operands: array of TX86Operand);
  public
    [Test] procedure DatabaseInventory;
    [Test] procedure DatabaseLookup;
    [Test] procedure FeatureAndFlagMetadata;
    [Test] procedure GoldenBytes;
    [Test] procedure ExpandedGoldenBytes;
    [Test] procedure ShiftGoldenBytes;
    [Test] procedure ShiftFeatureAndEncodingMetadata;
    [Test] procedure ShiftRejectOperands;
    [Test] procedure ShiftImmediateBoundaries;
    [Test] procedure ExpandedFeatureMetadata;
    [Test] procedure ExpandedRejectInvalidShapes;
    [Test] procedure AllMaskRegisterCombinations;
    [Test] procedure ExplicitFormsRejectCrossShapes;
    [Test] procedure RejectUnknownAndUnsupportedMnemonics;
    [Test] procedure RejectOperandCounts;
    [Test] procedure RejectGpWidthsAndExtendedRegisters;
    [Test] procedure RejectMalformedMaskRegisters;
    [Test] procedure RejectMemorySizes;
    [Test] procedure RejectMemoryInLogicalOperations;
    [Test] procedure RejectMemoryToMemory;
    [Test] procedure RejectVsibAddresses;
    [Test] procedure RejectApxAddresses;
    [Test] procedure RejectStackPointerIndex;
    [Test] procedure RejectAddressRegisterWidths;
    [Test] procedure RejectDisplacementOverflow;
    [Test] procedure RejectMalformedScale;
    [Test] procedure RejectInvalidDatabaseIndices;
    [Test] procedure RexStillRejectsMaskRegisters;
    [Test] procedure VexAcceptsMaskFieldsAndRejectsMalformedMasks;
  end;

implementation

function K(ID: Integer): TX86Operand;
begin
  Result := TX86Operand.RegOp(TX86RegisterRef.Mask(ID));
end;

function G(ID: Integer; Width: TX86RegisterWidth = xrw32): TX86Operand;
begin
  Result := TX86Operand.RegOp(TX86RegisterRef.Gp(ID, Width));
end;

function M(const Address: TX86Address; Size: TX86MemorySize = xms16): TX86Operand;
begin
  Result := TX86Operand.MemOp(TX86MemoryOperand.Create(Address, Size));
end;

procedure TOpmaskTests.CheckBytes(const Expected, Actual: array of Byte);
var
  I: Integer;
begin
  Assert.AreEqual(Integer(Length(Expected)), Integer(Length(Actual)));
  for I := 0 to High(Expected) do Assert.AreEqual(Byte(Expected[I]), Byte(Actual[I]));
end;

procedure TOpmaskTests.Check(FormIndex: Integer; const Mnemonic: string; const Operands: array of TX86Operand; const Expected: array of Byte);
begin
  Assert.AreEqual(FormIndex, TOpmaskInstructionEncoder.SelectForm(Mnemonic, Operands));
  Assert.AreEqual(FormIndex, TOpmaskInstructionEncoder.SelectForm(UpperCase(Mnemonic), Operands));
  CheckBytes(Expected, TOpmaskInstructionEncoder.Encode(Mnemonic, Operands));
  CheckBytes(Expected, TOpmaskInstructionEncoder.EncodeForm(FormIndex, Operands));
end;

procedure TOpmaskTests.Reject(const Mnemonic: string; const Operands: array of TX86Operand);
var
  Raised: Boolean;
begin
  Assert.AreEqual(Integer(-1), TOpmaskInstructionEncoder.SelectForm(Mnemonic, Operands));
  Raised := False;
  try
    TOpmaskInstructionEncoder.Encode(Mnemonic, Operands);
  except
    on EX86OpmaskError do Raised := True;
  end;
  Assert.IsTrue(Raised, 'Expected EX86OpmaskError');
end;

procedure TOpmaskTests.ExpandedGoldenBytes;
begin
  {$I NativeAsm.Tests.Opmask.Expanded.Golden.inc}
end;

procedure TOpmaskTests.ShiftGoldenBytes;
begin
  {$I NativeAsm.Tests.Opmask.Shift.Golden.inc}
end;

procedure TOpmaskTests.ShiftFeatureAndEncodingMetadata;
var
  I: Integer;
  F: POpmaskDbForm;
  Name: string;
  Feature: TEvexExtension;
begin
  for I := 59 to 66 do
  begin
    F := TOpmaskInstructionDb.Form(I);
    Name := TOpmaskInstructionDb.MnemonicName(F^.MnemonicIndex);
    if Name[8] = 'b' then Feature := eeAVX512DQ
    else if Name[8] = 'w' then Feature := eeAVX512F
    else Feature := eeAVX512BW;
    Assert.IsTrue(TOpmaskInstructionDb.RequiredExtensions(I) = [Feature]);
    Assert.AreEqual(Integer(Ord(dbom3)), Integer(Ord(F^.OpcodeMap)));
    Assert.AreEqual(Integer(Ord(mp66)), Integer(Ord(F^.MandatoryPrefix)));
    if CharInSet(Name[8], ['w','q']) then Assert.AreEqual(Integer(Ord(dbw1)), Integer(Ord(F^.W)))
    else Assert.AreEqual(Integer(Ord(dbw0)), Integer(Ord(F^.W)));
    Assert.IsFalse(F^.VexL);
    Assert.AreEqual(Integer(3), Integer(F^.OperandCount));
    Assert.AreEqual(Integer(Ord(ookImm8)), Integer(Ord(F^.Operands[2])));
    Assert.AreEqual(Integer(0), Integer(F^.RegOperand));
    Assert.AreEqual(Integer(1), Integer(F^.RmOperand));
    Assert.AreEqual(Integer(-1), Integer(F^.VvvvOperand));
    Assert.IsFalse(F^.WritesFlags);
  end;
end;

procedure TOpmaskTests.ShiftRejectOperands;
const
  Names: array[0..7] of string = ('kshiftlb','kshiftlw','kshiftld','kshiftlq','kshiftrb','kshiftrw','kshiftrd','kshiftrq');
var
  I: Integer;
  O: TX86Operand;
begin
  for I := 0 to High(Names) do
  begin
    Reject(Names[I], []);
    Reject(Names[I], [K(1), K(2)]);
    Reject(Names[I], [K(1), K(2), TX86Operand.ImmOp(1), K(3)]);
    Reject(Names[I], [K(1), G(2), TX86Operand.ImmOp(1)]);
    Reject(Names[I], [G(1), K(2), TX86Operand.ImmOp(1)]);
    Reject(Names[I], [K(1), K(2), G(0)]);
    Reject(Names[I], [K(1), K(2), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(0, xrw64)))]);
    Reject(Names[I], [K(1), K(2), TX86Operand.ImmOp(256)]);
    Reject(Names[I], [K(1), K(2), TX86Operand.ImmOp(-129)]);
    O := K(1);
    O.Reg.ID := 8;
    Reject(Names[I], [O, K(2), TX86Operand.ImmOp(1)]);
    Reject(Names[I], [K(1), O, TX86Operand.ImmOp(1)]);
  end;
end;

procedure TOpmaskTests.ShiftImmediateBoundaries;
const
  Names: array[0..7] of string = ('kshiftlb','kshiftlw','kshiftld','kshiftlq','kshiftrb','kshiftrw','kshiftrd','kshiftrq');
var
  I: Integer;
  A, B: TBytes;
begin
  for I := 0 to High(Names) do
  begin
    A := TOpmaskInstructionEncoder.Encode(Names[I], [K(7), K(0), TX86Operand.ImmOp(-1)]);
    B := TOpmaskInstructionEncoder.Encode(Names[I], [K(7), K(0), TX86Operand.ImmOp(255)]);
    CheckBytes(A, B);
    A := TOpmaskInstructionEncoder.Encode(Names[I], [K(1), K(7), TX86Operand.ImmOp(-128)]);
    B := TOpmaskInstructionEncoder.Encode(Names[I], [K(1), K(7), TX86Operand.ImmOp(128)]);
    CheckBytes(A, B);
    Assert.AreEqual(Integer(6), Integer(Length(B)));
  end;
end;

procedure TOpmaskTests.ExpandedFeatureMetadata;
var
  I: Integer;
  F: POpmaskDbForm;
  Ext: TEvexExtensions;
begin
  for I := 13 to 58 do
  begin
    F := TOpmaskInstructionDb.Form(I);
    Ext := TOpmaskInstructionDb.RequiredExtensions(I);
    Assert.IsTrue(F^.Extension in [eeAVX512F, eeAVX512BW, eeAVX512DQ]);
    Assert.IsTrue(F^.Extension in Ext);
    Assert.AreEqual(Integer(1), Integer(Ord(F^.Extension = eeAVX512F) + Ord(F^.Extension = eeAVX512DQ) + Ord(F^.Extension = eeAVX512BW)));
    Assert.IsTrue(F^.OperandCount in [2, 3]);
  end;
end;

procedure TOpmaskTests.ExpandedRejectInvalidShapes;
var
  I: Integer;
  F: POpmaskDbForm;
  Ops: TArray<TX86Operand>;
  J: Integer;
begin
  for I := 13 to 58 do
  begin
    F := TOpmaskInstructionDb.Form(I);
    SetLength(Ops, F^.OperandCount);
    for J := 0 to High(Ops) do Ops[J] := K(J + 1);
    Ops[0] := TX86Operand.ImmOp(1);
    Reject(TOpmaskInstructionDb.MnemonicName(F^.MnemonicIndex), Ops);
  end;
  Reject('kmovb', [K(1), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(0, xrw64), 0), xms16)]);
  Reject('kmovd', [K(1), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(0, xrw64), 0), xms16)]);
  Reject('kmovq', [K(1), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(0, xrw64), 0), xms32)]);
  Reject('kmovb', [K(1), G(0, xrw64)]);
  Reject('kmovq', [K(1), G(0, xrw32)]);
  Reject('kandd', [K(1), K(2), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(0, xrw64), 0), xms32)]);
end;

procedure TOpmaskTests.DatabaseInventory;
var
  I, J, F, Count: Integer;
  Seen: array[0..66] of Boolean;
begin
  Assert.AreEqual(Integer(67), TOpmaskInstructionDb.FormCount);
  Assert.AreEqual(Integer(51), TOpmaskInstructionDb.MnemonicCount);
  Assert.AreEqual(Integer(64), Length(TOpmaskInstructionDb.SourceSha256));
  FillChar(Seen, SizeOf(Seen), 0);
  Count := 0;
  for I := 0 to TOpmaskInstructionDb.MnemonicCount - 1 do
    for J := 0 to TOpmaskInstructionDb.MnemonicFormCount(I) - 1 do
    begin
      F := TOpmaskInstructionDb.MnemonicFormIndex(I, J);
      Assert.IsFalse(Seen[F]);
      Seen[F] := True;
      Inc(Count);
      Assert.AreEqual(I, Integer(TOpmaskInstructionDb.Form(F)^.MnemonicIndex));
    end;
  Assert.AreEqual(Integer(67), Count);
end;

procedure TOpmaskTests.DatabaseLookup;
var
  I: Integer;
  Name: string;
begin
  for I := 0 to TOpmaskInstructionDb.MnemonicCount - 1 do
  begin
    Name := TOpmaskInstructionDb.MnemonicName(I);
    Assert.AreEqual(I, TOpmaskInstructionDb.MnemonicIndexOf(Name));
    Assert.AreEqual(I, TOpmaskInstructionDb.MnemonicIndexOf(UpperCase(Name)));
  end;
  Assert.AreEqual(Integer(-1), TOpmaskInstructionDb.MnemonicIndexOf(''));
  Assert.AreEqual(Integer(-1), TOpmaskInstructionDb.MnemonicIndexOf('unknown'));
  Assert.AreEqual('kmovw k, r32', TOpmaskInstructionDb.SourceSignature(5));
  Assert.AreEqual('kmovw r32, k', TOpmaskInstructionDb.SourceSignature(6));
end;

procedure TOpmaskTests.FeatureAndFlagMetadata;
var
  I: Integer;
  F: POpmaskDbForm;
begin
  for I := 0 to 12 do
  begin
    F := TOpmaskInstructionDb.Form(I);
    Assert.IsTrue(TOpmaskInstructionDb.RequiredExtensions(I) = [eeAVX512F]);
    Assert.AreEqual(Integer(Ord(dbom1)), Integer(Ord(F^.OpcodeMap)));
    Assert.AreEqual(Integer(Ord(dbw0)), Integer(Ord(F^.W)));
    Assert.IsTrue(F^.VexL = (F^.OperandCount = 3));
    Assert.IsTrue(F^.WritesFlags = (I = 8));
  end;
end;

procedure TOpmaskTests.GoldenBytes;
begin
{$I NativeAsm.Tests.Opmask.Golden.inc}
end;

procedure TOpmaskTests.AllMaskRegisterCombinations;
const
  Names: array[0..5] of string = ('kandnw', 'kandw', 'korw', 'kunpckbw', 'kxnorw', 'kxorw');
  IDs: array[0..5] of Integer = (0, 1, 9, 10, 11, 12);
  Opcodes: array[0..5] of Byte = ($42, $41, $45, $4B, $46, $47);
var
  I, D, S1, S2: Integer;
  PP: Byte;
begin
  for I := 0 to High(Names) do
  begin
    if I = 3 then PP := 1 else PP := 0;
    for D := 0 to 7 do
      for S1 := 0 to 7 do
        for S2 := 0 to 7 do
          Check(IDs[I], Names[I], [K(D), K(S1), K(S2)], [$C5, Byte($84 or ((S1 xor 15) shl 3) or PP), Opcodes[I], Byte($C0 or (D shl 3) or S2)]);
  end;
  for D := 0 to 7 do
    for S1 := 0 to 7 do
    begin
      Check(2, 'kmovw', [K(D), K(S1)], [$C5, $F8, $90, Byte($C0 or (D shl 3) or S1)]);
      Check(7, 'knotw', [K(D), K(S1)], [$C5, $F8, $44, Byte($C0 or (D shl 3) or S1)]);
      Check(8, 'kortestw', [K(D), K(S1)], [$C5, $F8, $98, Byte($C0 or (D shl 3) or S1)]);
    end;
end;

procedure TOpmaskTests.ExplicitFormsRejectCrossShapes;
var
  I: Integer;
  Raised: Boolean;
begin
  for I := 0 to TOpmaskInstructionDb.FormCount - 1 do
  begin
    Raised := False;
    try
      TOpmaskInstructionEncoder.EncodeForm(I, [G(0), G(1)]);
    except
      on EX86OpmaskError do Raised := True;
    end;
    Assert.IsTrue(Raised);
  end;
end;

procedure TOpmaskTests.RejectUnknownAndUnsupportedMnemonics;
const
  Names: array[0..7] of string = ('', 'vaddps', 'kmovx', 'kmovz', 'kmovt', 'ktestx', 'kaddx', 'kshiftxw');
var
  I: Integer;
begin
  for I := 0 to High(Names) do Reject(Names[I], [K(1), K(2)]);
end;

procedure TOpmaskTests.RejectOperandCounts;
begin
  Reject('kmovw', []);
  Reject('kmovw', [K(1)]);
  Reject('kmovw', [K(1), K(2), K(3)]);
  Reject('kandw', [K(1), K(2)]);
  Reject('kandw', [K(1), K(2), K(3), K(4)]);
end;

procedure TOpmaskTests.RejectGpWidthsAndExtendedRegisters;
var
  Width: TX86RegisterWidth;
  I: Integer;
begin
  for Width in [xrw8, xrw8High, xrw16, xrw64] do
  begin
    Reject('kmovw', [K(1), G(0, Width)]);
    Reject('kmovw', [G(0, Width), K(1)]);
  end;
  for I := 16 to 31 do
  begin
    Reject('kmovw', [K(1), G(I)]);
    Reject('kmovw', [G(I), K(1)]);
  end;
  Reject('kandw', [K(1), G(0), K(2)]);
  Reject('kmovw', [K(1), TX86Operand.RegOp(TX86RegisterRef.Vec(0, xrw128))]);
  Reject('kmovw', [K(1), TX86Operand.RegOp(TX86RegisterRef.Mm(0))]);
  Reject('kmovw', [K(1), TX86Operand.ImmOp(1)]);
end;

procedure TOpmaskTests.RejectMalformedMaskRegisters;
var
  O: TX86Operand;
begin
  O := K(0);
  O.Reg.ID := 8;
  Reject('kmovw', [O, K(1)]);
  Reject('kmovw', [K(1), O]);
  Reject('kandw', [K(1), O, K(2)]);
  O := K(0);
  O.Reg.Width := xrw16;
  Reject('kmovw', [O, K(1)]);
end;

procedure TOpmaskTests.RejectMemorySizes;
var
  Size: TX86MemorySize;
  O: TX86Operand;
begin
  for Size := Low(TX86MemorySize) to High(TX86MemorySize) do
    if Size <> xms16 then
    begin
      O := M(TX86Address.BaseDisp(TX86RegisterRef.Gp(0, xrw64)), Size);
      Reject('kmovw', [K(1), O]);
      Reject('kmovw', [O, K(1)]);
    end;
end;

procedure TOpmaskTests.RejectMemoryInLogicalOperations;
var
  O: TX86Operand;
begin
  O := M(TX86Address.BaseDisp(TX86RegisterRef.Gp(0, xrw64)));
  Reject('kandw', [O, K(1), K(2)]);
  Reject('kandw', [K(1), O, K(2)]);
  Reject('kandw', [K(1), K(2), O]);
  Reject('knotw', [K(1), O]);
  Reject('kortestw', [O, K(1)]);
end;

procedure TOpmaskTests.RejectMemoryToMemory;
var
  O: TX86Operand;
begin
  O := M(TX86Address.BaseDisp(TX86RegisterRef.Gp(0, xrw64)));
  Reject('kmovw', [O, O]);
end;

procedure TOpmaskTests.RejectVsibAddresses;
var
  O: TX86Operand;
begin
  O := M(TX86Address.BaseIndex(TX86RegisterRef.Gp(0, xrw64), TX86RegisterRef.Vec(3, xrw512), xs4));
  Reject('kmovw', [K(1), O]);
  Reject('kmovw', [O, K(1)]);
end;

procedure TOpmaskTests.RejectApxAddresses;
var
  O: TX86Operand;
begin
  O := M(TX86Address.BaseDisp(TX86RegisterRef.Gp(16, xrw64)));
  Reject('kmovw', [K(1), O]);
  O := M(TX86Address.BaseIndex(TX86RegisterRef.Gp(0, xrw64), TX86RegisterRef.Gp(31, xrw64)));
  Reject('kmovw', [O, K(1)]);
end;

procedure TOpmaskTests.RejectStackPointerIndex;
var
  O: TX86Operand;
begin
  O := M(TX86Address.BaseIndex(TX86RegisterRef.Gp(0, xrw64), TX86RegisterRef.Gp(4, xrw64), xs2));
  Reject('kmovw', [K(1), O]);
end;

procedure TOpmaskTests.RejectAddressRegisterWidths;
begin
  Reject('kmovw', [K(1), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(0, xrw32), 0, xas64))]);
  Reject('kmovw', [K(1), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(0, xrw64), 0, xas32))]);
  Reject('kmovw', [K(1), M(TX86Address.BaseIndex(TX86RegisterRef.Gp(0, xrw64), TX86RegisterRef.Gp(1, xrw32)))]);
end;

procedure TOpmaskTests.RejectDisplacementOverflow;
begin
  Reject('kmovw', [K(1), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(0, xrw64), Int64(High(Int32)) + 1))]);
  Reject('kmovw', [K(1), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(0, xrw64), Int64(Low(Int32)) - 1))]);
  Reject('kmovw', [K(1), M(TX86Address.Absolute(Int64(High(Cardinal)) + 1, xas32))]);
  Reject('kmovw', [K(1), M(TX86Address.Absolute(Int64(High(Cardinal)), xas64))]);
end;

procedure TOpmaskTests.RejectMalformedScale;
var
  O: TX86Operand;
begin
  O := M(TX86Address.BaseIndex(TX86RegisterRef.Gp(0, xrw64), TX86RegisterRef.Gp(1, xrw64)));
  O.Mem.Address.Scale := TX86Scale(4);
  Reject('kmovw', [K(1), O]);
end;

procedure TOpmaskTests.RejectInvalidDatabaseIndices;
var
  I: Integer;
  Raised: Boolean;
begin
  for I := 0 to 1 do
  begin
    Raised := False;
    try
      TOpmaskInstructionEncoder.EncodeForm(I * (TOpmaskInstructionDb.FormCount + 1) - 1, [K(0), K(1)]);
    except
      on EArgumentOutOfRangeException do Raised := True;
    end;
    Assert.IsTrue(Raised);
  end;
end;

procedure TOpmaskTests.RexStillRejectsMaskRegisters;
var
  Raised: Boolean;
  P: TX86PrefixOperands;
begin
  P := TX86PrefixOperands.RegReg(TX86RegisterRef.Mask(1), TX86RegisterRef.Mask(2));
  Raised := False;
  try
    TX86PrefixEncoder.Rex(False, P);
  except
    on EX86PrefixEncodingError do Raised := True;
  end;
  Assert.IsTrue(Raised);
  Raised := False;
  try
    TX86PrefixEncoder.Rex2(xom1, False, P);
  except
    on EX86PrefixEncodingError do Raised := True;
  end;
  Assert.IsTrue(Raised);
end;

procedure TOpmaskTests.VexAcceptsMaskFieldsAndRejectsMalformedMasks;
var
  P: TX86PrefixOperands;
  C: TX86VexControl;
  B: TX86PrefixEncoding;
  Raised: Boolean;
begin
  P := TX86PrefixOperands.RegReg(TX86RegisterRef.Mask(0), TX86RegisterRef.Mask(7)).WithVvvv(TX86RegisterRef.Mask(6));
  C := TX86VexControl.Create(xom1, xmpNone, False, True);
  B := TX86PrefixEncoder.Vex(C, P);
  Assert.AreEqual(Byte(2), B.PrefixSize);
  Assert.AreEqual(Byte($C5), B.Byte0);
  Assert.AreEqual(Byte($CC), B.Byte1);
  P.Vvvv.ID := 8;
  Raised := False;
  try
    TX86PrefixEncoder.Vex(C, P);
  except
    on EX86PrefixEncodingError do Raised := True;
  end;
  Assert.IsTrue(Raised);
end;

initialization
  TDUnitX.RegisterTestFixture(TOpmaskTests);

end.
