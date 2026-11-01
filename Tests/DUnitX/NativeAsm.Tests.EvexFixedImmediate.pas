unit NativeAsm.Tests.EvexFixedImmediate;

interface

uses
  System.SysUtils,
  DUnitX.TestFramework,
  NativeAsm.InstructionDB,
  NativeAsm.Evex.Db,
  NativeAsm.Evex.Encoder,
  NativeAsm.X86.Model;

type
  [TestFixture]
  TEvexFixedImmediateTests = class
  private
    procedure CheckBytes(const Expected, Actual: array of Byte);
    function Encode(FormIndex: Integer; const Name: string; const Operands: array of TX86Operand; const Options: TEvexOptions): TBytes;
    procedure Reject(const Name: string; const Operands: array of TX86Operand; const Options: TEvexOptions; Rounding: TEvexRoundingMode = erNone; Sae: Boolean = False);
  public
    [Test] procedure InventoryAndStableIds;
    [Test] procedure FixedRegTupleAndFeatureMetadata;
    [Test] procedure RawImmediateSignedAliases;
    [Test] procedure RejectOperandCounts;
    [Test] procedure RejectImmediateRangeAndClass;
    [Test] procedure RejectWidthAndOperandClasses;
    [Test] procedure RejectMemorySizesAndPositions;
    [Test] procedure RejectMaskBroadcastRoundingAndSae;
    [Test] procedure RejectCrossForms;
    [Test] procedure FixedImmediateAllForms;
    [Test] procedure FixedImmediateRegisterBanks;
    [Test] procedure FixedImmediateMasks;
    [Test] procedure FixedImmediateTupleBoundaries;
    [Test] procedure FixedImmediateAddresses;
    [Test] procedure FixedImmediateValues;
    [Test] procedure FixedImmediateAliases;
  end;

implementation

const
{$I NativeAsm.Tests.EvexFixedImmediate.Data.inc}

function V(ID: Integer; Width: TX86RegisterWidth = xrw512): TX86Operand;
begin
  Result := TX86Operand.RegOp(TX86RegisterRef.Vec(ID, Width));
end;

function M(const Address: TX86Address; Size: TX86MemorySize = xms512): TX86Operand;
begin
  Result := TX86Operand.MemOp(TX86MemoryOperand.Create(Address, Size));
end;

function O(MaskID: Byte = 1; Zeroing: Boolean = False; Broadcast: Boolean = False): TEvexOptions;
begin
  Result := Default(TEvexOptions);
  Result.MaskID := MaskID;
  Result.Zeroing := Zeroing;
  Result.Broadcast := Broadcast;
end;

function FixedOperands(N, W, Kind: Integer; Imm: Int64): TArray<TX86Operand>;
var
  Rm: TX86Operand;
  Size: TX86MemorySize;
begin
  Rm := V(31, FixedImmediateWidths[W]);
  if Kind <> 0 then
  begin
    Size := FixedImmediateSizes[W];
    if Kind = 2 then
      if FixedImmediateElementBits[N] = 64 then Size := xms64 else Size := xms32;
    Rm := M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), Size);
  end;
  Result := TArray<TX86Operand>.Create(V(17, FixedImmediateWidths[W]), Rm, TX86Operand.ImmOp(Imm));
end;

procedure TEvexFixedImmediateTests.CheckBytes(const Expected, Actual: array of Byte);
var
  I: Integer;
begin
  Assert.AreEqual(Integer(Length(Expected)), Integer(Length(Actual)));
  for I := 0 to High(Expected) do Assert.AreEqual(Byte(Expected[I]), Byte(Actual[I]));
end;

function TEvexFixedImmediateTests.Encode(FormIndex: Integer; const Name: string; const Operands: array of TX86Operand; const Options: TEvexOptions): TBytes;
begin
  Assert.AreEqual(FormIndex, TEvexInstructionEncoder.SelectForm(Name, Operands, Options));
  Assert.AreEqual(FormIndex, TEvexInstructionEncoder.SelectForm(UpperCase(Name), Operands, Options));
  Result := TEvexInstructionEncoder.Encode(Name, Operands, Options);
  CheckBytes(Result, TEvexInstructionEncoder.EncodeForm(FormIndex, Operands, Options));
end;

procedure TEvexFixedImmediateTests.Reject(const Name: string; const Operands: array of TX86Operand; const Options: TEvexOptions; Rounding: TEvexRoundingMode; Sae: Boolean);
var
  Raised: Boolean;
begin
  Assert.AreEqual(Integer(-1), TEvexInstructionEncoder.SelectForm(Name, Operands, Options, Rounding, Sae));
  Raised := False;
  try TEvexInstructionEncoder.Encode(Name, Operands, Options, Rounding, Sae);
  except on EX86EvexError do Raised := True; end;
  Assert.IsTrue(Raised, 'Expected EX86EvexError');
end;

procedure TEvexFixedImmediateTests.InventoryAndStableIds;
var
  N, W, Kind, F: Integer;
begin
  Assert.AreEqual(Integer(619), TInstructionDb.FormCount);
  Assert.AreEqual(Integer(187), TInstructionDb.MnemonicCount);
  Assert.AreEqual(Integer(1947), TEvexInstructionDb.FormCount);
  Assert.AreEqual(Integer(255), TEvexInstructionDb.MnemonicCount);
  Assert.AreEqual('vpermilpd zmm, m64bcst, imm8', TEvexInstructionDb.SourceSignature(1169));
  for N := 0 to High(FixedImmediateNames) do
  begin
    Assert.AreEqual(FixedImmediateMnemonicIds[N], TEvexInstructionDb.MnemonicIndexOf(FixedImmediateNames[N]));
    for W := 0 to 2 do
      for Kind := 0 to 2 do
      begin
        F := FixedImmediateFirstForms[N] + W * 3 + Kind;
        Assert.AreEqual(F, TEvexInstructionDb.MnemonicFormIndex(FixedImmediateMnemonicIds[N], W * 3 + Kind));
        Assert.AreEqual(FixedImmediateMnemonicIds[N], Integer(TEvexInstructionDb.Form(F)^.MnemonicIndex));
      end;
  end;
end;

procedure TEvexFixedImmediateTests.FixedRegTupleAndFeatureMetadata;
var
  N, W, Kind, F, Scale: Integer;
  P: PEvexDbForm;
begin
  for N := 0 to High(FixedImmediateNames) do
    for W := 0 to 2 do
      for Kind := 0 to 2 do
      begin
        F := FixedImmediateFirstForms[N] + W * 3 + Kind;
        P := TEvexInstructionDb.Form(F);
        Assert.IsTrue(P^.Layout = eolVmi);
        Assert.AreEqual(FixedImmediateRegFields[N], Integer(P^.FixedRegValue));
        Assert.IsTrue(P^.TupleKind = etkFull);
        Assert.IsTrue(P^.VectorLength = FixedImmediateLengths[W]);
        Assert.IsTrue(P^.RegisterLength = FixedImmediateLengths[W]);
        Assert.IsTrue(P^.RmRegisterLength = FixedImmediateLengths[W]);
        Assert.IsTrue(P^.RmKind = TEvexRmKind(Kind));
        Assert.IsFalse(P^.SupportsEmbeddedRounding);
        Assert.IsFalse(P^.SupportsSae);
        Assert.IsTrue(P^.RequiresVL = (W < 2));
        if Kind = 0 then
        begin
          Assert.IsTrue(P^.RmSize = xmsUnspecified);
          Assert.AreEqual(Integer(0), Integer(P^.TupleScale));
        end
        else if Kind = 1 then
        begin
          Assert.IsTrue(P^.RmSize = FixedImmediateSizes[W]);
          Scale := 16 shl W;
          Assert.AreEqual(Scale, Integer(P^.TupleScale));
        end
        else
        begin
          if FixedImmediateElementBits[N] = 64 then Assert.IsTrue(P^.RmSize = xms64) else Assert.IsTrue(P^.RmSize = xms32);
          Assert.AreEqual(FixedImmediateElementBits[N] div 8, Integer(P^.TupleScale));
        end;
      end;
  for F := 0 to 1169 do Assert.AreEqual(Integer(0), Integer(TEvexInstructionDb.Form(F)^.FixedRegValue));
end;

procedure TEvexFixedImmediateTests.RawImmediateSignedAliases;
var
  N, W, F: Integer;
  A, B: TBytes;
begin
  for N := 0 to High(FixedImmediateNames) do
    for W := 0 to 2 do
    begin
      F := FixedImmediateFirstForms[N] + W * 3;
      A := TEvexInstructionEncoder.EncodeForm(F, FixedOperands(N, W, 0, -1), O);
      B := TEvexInstructionEncoder.EncodeForm(F, FixedOperands(N, W, 0, 255), O);
      CheckBytes(A, B);
      A := TEvexInstructionEncoder.EncodeForm(F, FixedOperands(N, W, 0, -128), O);
      B := TEvexInstructionEncoder.EncodeForm(F, FixedOperands(N, W, 0, 128), O);
      CheckBytes(A, B);
    end;
end;

procedure TEvexFixedImmediateTests.RejectOperandCounts;
var N: Integer;
begin
  for N := 0 to High(FixedImmediateNames) do
  begin
    Reject(FixedImmediateNames[N], [], O);
    Reject(FixedImmediateNames[N], [V(0, xrw128), V(1, xrw128)], O);
    Reject(FixedImmediateNames[N], [V(0, xrw128), V(1, xrw128), TX86Operand.ImmOp(1), TX86Operand.ImmOp(2)], O);
  end;
end;

procedure TEvexFixedImmediateTests.RejectImmediateRangeAndClass;
var N: Integer; Ops: TArray<TX86Operand>;
begin
  for N := 0 to High(FixedImmediateNames) do
  begin
    Reject(FixedImmediateNames[N], FixedOperands(N, 0, 0, -129), O);
    Reject(FixedImmediateNames[N], FixedOperands(N, 0, 0, 256), O);
    Ops := FixedOperands(N, 0, 0, 1);
    Ops[2] := V(3, xrw128);
    Reject(FixedImmediateNames[N], Ops, O);
  end;
end;

procedure TEvexFixedImmediateTests.RejectWidthAndOperandClasses;
var N: Integer; Ops: TArray<TX86Operand>;
begin
  for N := 0 to High(FixedImmediateNames) do
  begin
    Ops := FixedOperands(N, 0, 0, 1);
    Ops[0] := V(0, xrw256);
    Reject(FixedImmediateNames[N], Ops, O);
    Ops := FixedOperands(N, 0, 0, 1);
    Ops[1] := V(1, xrw256);
    Reject(FixedImmediateNames[N], Ops, O);
    Ops := FixedOperands(N, 0, 0, 1);
    Ops[1] := TX86Operand.RegOp(TX86RegisterRef.Gp(1, xrw64));
    Reject(FixedImmediateNames[N], Ops, O);
  end;
end;

procedure TEvexFixedImmediateTests.RejectMemorySizesAndPositions;
var N: Integer; Ops: TArray<TX86Operand>;
begin
  for N := 0 to High(FixedImmediateNames) do
  begin
    Ops := FixedOperands(N, 0, 1, 1);
    Ops[1] := M(TX86Address.BaseDisp(TX86RegisterRef.Gp(0, xrw64), 0), xms8);
    Reject(FixedImmediateNames[N], Ops, O);
    Ops := FixedOperands(N, 0, 2, 1);
    Ops[1] := M(TX86Address.BaseDisp(TX86RegisterRef.Gp(0, xrw64), 0), xms128);
    Reject(FixedImmediateNames[N], Ops, O(1, False, True));
    Ops := FixedOperands(N, 0, 1, 1);
    Ops[0] := Ops[1];
    Reject(FixedImmediateNames[N], Ops, O);
  end;
end;

procedure TEvexFixedImmediateTests.RejectMaskBroadcastRoundingAndSae;
var N: Integer;
begin
  for N := 0 to High(FixedImmediateNames) do
  begin
    Reject(FixedImmediateNames[N], FixedOperands(N, 0, 0, 1), O(8));
    Reject(FixedImmediateNames[N], FixedOperands(N, 0, 0, 1), O(0, True));
    Reject(FixedImmediateNames[N], FixedOperands(N, 0, 0, 1), O(1, False, True));
    Reject(FixedImmediateNames[N], FixedOperands(N, 0, 0, 1), O, erNearest);
    Reject(FixedImmediateNames[N], FixedOperands(N, 0, 0, 1), O, erNone, True);
  end;
end;

procedure TEvexFixedImmediateTests.RejectCrossForms;
var N, W, Kind, F, Other: Integer; Ops: TArray<TX86Operand>; Raised: Boolean;
begin
  for N := 0 to High(FixedImmediateNames) do
    for W := 0 to 2 do
      for Kind := 0 to 2 do
      begin
        F := FixedImmediateFirstForms[N] + W * 3 + Kind;
        Ops := FixedOperands(N, W, Kind, 27);
        for Other := FixedImmediateFirstForms[N] to FixedImmediateFirstForms[N] + 8 do
          if Other <> F then
          begin
            Raised := False;
            try TEvexInstructionEncoder.EncodeForm(Other, Ops, O(1, False, Kind = 2));
            except on EX86EvexError do Raised := True; end;
            Assert.IsTrue(Raised, 'Cross-form encoding must fail');
          end;
      end;
end;

{$I NativeAsm.Tests.EvexFixedImmediate.Golden.inc}

initialization
  TDUnitX.RegisterTestFixture(TEvexFixedImmediateTests);

end.
