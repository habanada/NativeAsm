unit NativeAsm.Tests.EvexBwCompare;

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
  TEvexBwCompareTests = class
  private
    procedure CheckBytes(const Expected, Actual: array of Byte);
    function Encode(FormIndex: Integer; const Name: string; const Operands: array of TX86Operand; const Options: TEvexOptions): TBytes;
    procedure Reject(const Name: string; const Operands: array of TX86Operand; const Options: TEvexOptions; Rounding: TEvexRoundingMode = erNone; Sae: Boolean = False);
  public
    [Test] procedure InventoryAndStableIds;
    [Test] procedure FeatureTupleAndMaskMetadata;
    [Test] procedure RejectOperandCountsAndImmediatePresence;
    [Test] procedure RejectWrongTargetAndSourceClasses;
    [Test] procedure RejectMemoryWidthAndBroadcast;
    [Test] procedure RejectZeroingAndRounding;
    [Test] procedure RejectInvalidImmediates;
    [Test] procedure BwKAllForms;
    [Test] procedure BwKRegisterBanks;
    [Test] procedure BwKMasks;
    [Test] procedure BwKTupleBoundaries;
    [Test] procedure BwKAddresses;
    [Test] procedure BwKImmediateValues;
    [Test] procedure BwKAliases;
  end;

implementation

const
{$I NativeAsm.Tests.EvexBwCompare.Data.inc}
  Widths: array[0..2] of TX86RegisterWidth = (xrw128, xrw256, xrw512);
  Lengths: array[0..2] of TDbVectorLength = (dbvl128, dbvl256, dbvl512);
  Sizes: array[0..2] of TX86MemorySize = (xms128, xms256, xms512);

function V(ID: Integer; Width: TX86RegisterWidth): TX86Operand;
begin
  Result := TX86Operand.RegOp(TX86RegisterRef.Vec(ID, Width));
end;

function K(ID: Integer): TX86Operand;
begin
  Result := TX86Operand.RegOp(TX86RegisterRef.Mask(ID));
end;

function M(Size: TX86MemorySize): TX86Operand;
begin
  Result := TX86Operand.MemOp(TX86MemoryOperand.Create(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), Size));
end;

function O(MaskID: Byte = 1; Zeroing: Boolean = False; Broadcast: Boolean = False): TEvexOptions;
begin
  Result := Default(TEvexOptions);
  Result.MaskID := MaskID;
  Result.Zeroing := Zeroing;
  Result.Broadcast := Broadcast;
end;

function Args(N, W, Kind: Integer; Imm: Int64 = 5): TArray<TX86Operand>;
var Rm: TX86Operand;
begin
  Rm := V(31, Widths[W]);
  if Kind = 1 then Rm := M(Sizes[W]);
  if N >= 4 then Result := TArray<TX86Operand>.Create(K(5), V(17, Widths[W]), Rm, TX86Operand.ImmOp(Imm))
  else Result := TArray<TX86Operand>.Create(K(5), V(17, Widths[W]), Rm);
end;

procedure TEvexBwCompareTests.CheckBytes(const Expected, Actual: array of Byte);
var I: Integer;
begin
  Assert.AreEqual(Integer(Length(Expected)), Integer(Length(Actual)));
  for I := 0 to High(Expected) do Assert.AreEqual(Integer(Expected[I]), Integer(Actual[I]));
end;

function TEvexBwCompareTests.Encode(FormIndex: Integer; const Name: string; const Operands: array of TX86Operand; const Options: TEvexOptions): TBytes;
begin
  Assert.AreEqual(Integer(FormIndex), Integer(TEvexInstructionEncoder.SelectForm(Name, Operands, Options)));
  Assert.AreEqual(Integer(FormIndex), Integer(TEvexInstructionEncoder.SelectForm(UpperCase(Name), Operands, Options)));
  Result := TEvexInstructionEncoder.Encode(Name, Operands, Options);
  CheckBytes(Result, TEvexInstructionEncoder.EncodeForm(FormIndex, Operands, Options));
end;

procedure TEvexBwCompareTests.Reject(const Name: string; const Operands: array of TX86Operand; const Options: TEvexOptions; Rounding: TEvexRoundingMode; Sae: Boolean);
var Raised: Boolean;
begin
  Assert.AreEqual(Integer(-1), Integer(TEvexInstructionEncoder.SelectForm(Name, Operands, Options, Rounding, Sae)));
  Raised := False;
  try TEvexInstructionEncoder.Encode(Name, Operands, Options, Rounding, Sae);
  except on EX86EvexError do Raised := True; end;
  Assert.IsTrue(Raised);
end;

procedure TEvexBwCompareTests.InventoryAndStableIds;
var N, W, Kind, F: Integer;
begin
  Assert.AreEqual(Integer(1929), Integer(TEvexInstructionDb.FormCount));
  Assert.AreEqual(Integer(252), Integer(TEvexInstructionDb.MnemonicCount));
  Assert.AreEqual('vpshufb zmm, zmm, m512', TEvexInstructionDb.SourceSignature(1844));
  for N := 0 to High(BwKNames) do
  begin
    Assert.AreEqual(BwKNames[N], TEvexInstructionDb.MnemonicName(BwKIds[N]));
    Assert.AreEqual(Integer(BwKIds[N]), Integer(TEvexInstructionDb.MnemonicIndexOf(BwKNames[N])));
    Assert.AreEqual(Integer(6), Integer(TEvexInstructionDb.MnemonicFormCount(BwKIds[N])));
    for W := 0 to 2 do for Kind := 0 to 1 do
    begin
      F := BwKFirst[N] + W * 2 + Kind;
      Assert.AreEqual(Integer(F), Integer(TEvexInstructionDb.MnemonicFormIndex(BwKIds[N], W * 2 + Kind)));
    end;
  end;
end;

procedure TEvexBwCompareTests.FeatureTupleAndMaskMetadata;
var N, W, Kind, F: Integer; P: PEvexDbForm; E: TEvexExtensions;
begin
  for N := 0 to High(BwKNames) do for W := 0 to 2 do for Kind := 0 to 1 do
  begin
    F := BwKFirst[N] + W * 2 + Kind;
    P := TEvexInstructionDb.Form(F);
    E := TEvexInstructionDb.RequiredExtensions(F);
    Assert.IsTrue(eeAVX512BW in E);
    Assert.IsFalse(eeAVX512DQ in E);
    Assert.IsFalse(eeAVX512F in E);
    Assert.AreEqual(Integer(Ord(W < 2)), Integer(Ord(eeAVX512VL in E)));
    if N < 4 then Assert.IsTrue(P^.Layout = eolKvm) else Assert.IsTrue(P^.Layout = eolKvmi);
    Assert.IsTrue(P^.TupleKind = etkFull);
    Assert.IsTrue(P^.VectorLength = Lengths[W]);
    Assert.IsTrue(P^.RegisterLength = Lengths[W]);
    Assert.IsTrue(P^.RmRegisterLength = Lengths[W]);
    Assert.AreEqual(Integer(Kind), Integer(Ord(P^.RmKind)));
    if Kind = 0 then Assert.AreEqual(Integer(0), Integer(P^.TupleScale)) else Assert.AreEqual(Integer(16 shl W), Integer(P^.TupleScale));
    Assert.IsFalse(P^.SupportsEmbeddedRounding);
    Assert.IsFalse(P^.SupportsSae);
  end;
end;

procedure TEvexBwCompareTests.RejectOperandCountsAndImmediatePresence;
var N, W: Integer; A: TArray<TX86Operand>;
begin
  for N := 0 to High(BwKNames) do for W := 0 to 2 do
  begin
    Reject(BwKNames[N], [], O);
    Reject(BwKNames[N], [K(5)], O);
    A := Args(N, W, 0);
    if N >= 4 then Reject(BwKNames[N], [A[0], A[1], A[2]], O)
    else Reject(BwKNames[N], [A[0], A[1], A[2], TX86Operand.ImmOp(5)], O);
  end;
end;

procedure TEvexBwCompareTests.RejectWrongTargetAndSourceClasses;
var N, W, Slot: Integer; A: TArray<TX86Operand>;
begin
  for N := 0 to High(BwKNames) do for W := 0 to 2 do
  begin
    A := Args(N, W, 0); A[0] := V(1, Widths[W]); Reject(BwKNames[N], A, O);
    A := Args(N, W, 0); A[0] := TX86Operand.RegOp(TX86RegisterRef.Gp(3, xrw64)); Reject(BwKNames[N], A, O);
    for Slot := 1 to 2 do
    begin
      A := Args(N, W, 0); A[Slot] := V(3, Widths[(W + 1) mod 3]); Reject(BwKNames[N], A, O);
      A := Args(N, W, 0); A[Slot] := K(3); Reject(BwKNames[N], A, O);
    end;
  end;
end;

procedure TEvexBwCompareTests.RejectMemoryWidthAndBroadcast;
var N, W: Integer; A: TArray<TX86Operand>;
begin
  for N := 0 to High(BwKNames) do for W := 0 to 2 do
  begin
    A := Args(N, W, 1); A[2] := M(xms16); Reject(BwKNames[N], A, O);
    A := Args(N, W, 1); Reject(BwKNames[N], A, O(1, False, True));
    A := Args(N, W, 0); Reject(BwKNames[N], A, O(1, False, True));
  end;
end;

procedure TEvexBwCompareTests.RejectZeroingAndRounding;
var N, W, Kind: Integer;
begin
  for N := 0 to High(BwKNames) do for W := 0 to 2 do for Kind := 0 to 1 do
  begin
    Reject(BwKNames[N], Args(N, W, Kind), O(0, True));
    Reject(BwKNames[N], Args(N, W, Kind), O(1, True));
    Reject(BwKNames[N], Args(N, W, Kind), O(8));
    Reject(BwKNames[N], Args(N, W, Kind), O, erNearest);
    Reject(BwKNames[N], Args(N, W, Kind), O, erNone, True);
  end;
end;

procedure TEvexBwCompareTests.RejectInvalidImmediates;
var N, W: Integer; A: TArray<TX86Operand>;
begin
  for N := 4 to High(BwKNames) do for W := 0 to 2 do
  begin
    Reject(BwKNames[N], Args(N, W, 0, -129), O);
    Reject(BwKNames[N], Args(N, W, 0, 256), O);
    A := Args(N, W, 0); A[3] := K(1); Reject(BwKNames[N], A, O);
  end;
end;

{$I NativeAsm.Tests.EvexBwCompare.Golden.inc}

initialization
  TDUnitX.RegisterTestFixture(TEvexBwCompareTests);

end.
