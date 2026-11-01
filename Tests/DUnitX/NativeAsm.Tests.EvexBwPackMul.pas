unit NativeAsm.Tests.EvexBwPackMul;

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
  TEvexBwPackMulTests = class
  private
    procedure CheckBytes(const Expected, Actual: array of Byte);
    function Encode(FormIndex: Integer; const Name: string; const Operands: array of TX86Operand; const Options: TEvexOptions): TBytes;
    procedure Reject(const Name: string; const Operands: array of TX86Operand; const Options: TEvexOptions; Rounding: TEvexRoundingMode = erNone; Sae: Boolean = False);
  public
    [Test] procedure InventoryAndStableIds;
    [Test] procedure BwFeatureAndTupleMetadata;
    [Test] procedure RejectOperandCounts;
    [Test] procedure RejectWidthsAndClasses;
    [Test] procedure RejectMemoryAndBroadcast;
    [Test] procedure RejectOptionsAndRounding;
    [Test] procedure PackAllForms;
    [Test] procedure PackRegisterBanks;
    [Test] procedure PackMasks;
    [Test] procedure PackTupleBoundaries;
    [Test] procedure PackAddresses;
    [Test] procedure PackAliases;
  end;

implementation

const
{$I NativeAsm.Tests.EvexBwPackMul.Data.inc}
  Widths: array[0..2] of TX86RegisterWidth = (xrw128, xrw256, xrw512);
  Lengths: array[0..2] of TDbVectorLength = (dbvl128, dbvl256, dbvl512);
  Sizes: array[0..2] of TX86MemorySize = (xms128, xms256, xms512);

function V(ID: Integer; Width: TX86RegisterWidth): TX86Operand;
begin
  Result := TX86Operand.RegOp(TX86RegisterRef.Vec(ID, Width));
end;

function M(const Address: TX86Address; Size: TX86MemorySize): TX86Operand;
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

function Ops(W, Kind: Integer): TArray<TX86Operand>;
var Rm: TX86Operand;
begin
  Rm := V(31, Widths[W]);
  if Kind = 1 then Rm := M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), Sizes[W]);
  Result := TArray<TX86Operand>.Create(V(17, Widths[W]), V(18, Widths[W]), Rm);
end;

procedure TEvexBwPackMulTests.CheckBytes(const Expected, Actual: array of Byte);
var I: Integer;
begin
  Assert.AreEqual(Integer(Length(Expected)), Integer(Length(Actual)));
  for I := 0 to High(Expected) do Assert.AreEqual(Integer(Expected[I]), Integer(Actual[I]));
end;

function TEvexBwPackMulTests.Encode(FormIndex: Integer; const Name: string; const Operands: array of TX86Operand; const Options: TEvexOptions): TBytes;
begin
  Assert.AreEqual(FormIndex, TEvexInstructionEncoder.SelectForm(Name, Operands, Options));
  Assert.AreEqual(FormIndex, TEvexInstructionEncoder.SelectForm(UpperCase(Name), Operands, Options));
  Result := TEvexInstructionEncoder.Encode(Name, Operands, Options);
  CheckBytes(Result, TEvexInstructionEncoder.EncodeForm(FormIndex, Operands, Options));
end;

procedure TEvexBwPackMulTests.Reject(const Name: string; const Operands: array of TX86Operand; const Options: TEvexOptions; Rounding: TEvexRoundingMode; Sae: Boolean);
var Raised: Boolean;
begin
  Assert.AreEqual(Integer(-1), Integer(TEvexInstructionEncoder.SelectForm(Name, Operands, Options, Rounding, Sae)));
  Raised := False;
  try TEvexInstructionEncoder.Encode(Name, Operands, Options, Rounding, Sae);
  except on EX86EvexError do Raised := True; end;
  Assert.IsTrue(Raised, 'Unsupported BW operand or option must fail');
end;

procedure TEvexBwPackMulTests.InventoryAndStableIds;
var N, W, Kind, F: Integer;
begin
  Assert.AreEqual(Integer(1947), Integer(TEvexInstructionDb.FormCount));
  Assert.AreEqual(Integer(255), Integer(TEvexInstructionDb.MnemonicCount));
  Assert.AreEqual('vpmaxuw zmm, zmm, m512', TEvexInstructionDb.SourceSignature(1754));
  for N := 0 to High(PackNames) do
  begin
    Assert.AreEqual(PackNames[N], TEvexInstructionDb.MnemonicName(PackMnemonicIds[N]));
    Assert.AreEqual(PackMnemonicIds[N], TEvexInstructionDb.MnemonicIndexOf(PackNames[N]));
    Assert.AreEqual(Integer(6), Integer(TEvexInstructionDb.MnemonicFormCount(PackMnemonicIds[N])));
    for W := 0 to 2 do for Kind := 0 to 1 do
    begin
      F := PackFirstForms[N] + W * 2 + Kind;
      Assert.AreEqual(F, TEvexInstructionDb.MnemonicFormIndex(PackMnemonicIds[N], W * 2 + Kind));
    end;
  end;
end;

procedure TEvexBwPackMulTests.BwFeatureAndTupleMetadata;
var N, W, Kind, F: Integer; P: PEvexDbForm; E: TEvexExtensions;
begin
  for N := 0 to High(PackNames) do for W := 0 to 2 do for Kind := 0 to 1 do
  begin
    F := PackFirstForms[N] + W * 2 + Kind;
    P := TEvexInstructionDb.Form(F);
    E := TEvexInstructionDb.RequiredExtensions(F);
    Assert.IsTrue(eeAVX512BW in E);
    Assert.IsFalse(eeAVX512F in E);
    Assert.IsFalse(eeAVX512DQ in E);
    Assert.AreEqual(Integer(Ord(W < 2)), Integer(Ord(eeAVX512VL in E)));
    Assert.IsTrue(P^.Layout = eolRvm);
    Assert.IsTrue(P^.TupleKind = etkFull);
    Assert.IsTrue(P^.W = dbw0);
    Assert.IsTrue(P^.VectorLength = Lengths[W]);
    Assert.IsTrue(P^.RegisterLength = Lengths[W]);
    Assert.IsTrue(P^.RmRegisterLength = Lengths[W]);
    Assert.AreEqual(Integer(Kind), Integer(Ord(P^.RmKind)));
    if Kind = 0 then Assert.AreEqual(Integer(0), Integer(P^.TupleScale)) else Assert.AreEqual(Integer(16 shl W), Integer(P^.TupleScale));
    Assert.IsFalse(P^.SupportsEmbeddedRounding);
    Assert.IsFalse(P^.SupportsSae);
  end;
  for F := 0 to 1622 do Assert.IsFalse(eeAVX512BW in TEvexInstructionDb.RequiredExtensions(F));
end;

procedure TEvexBwPackMulTests.RejectOperandCounts;
var N: Integer;
begin
  for N := 0 to High(PackNames) do
  begin
    Reject(PackNames[N], [], O);
    Reject(PackNames[N], [V(1, xrw512)], O);
    Reject(PackNames[N], [V(1, xrw512), V(2, xrw512)], O);
    Reject(PackNames[N], [V(1, xrw512), V(2, xrw512), V(3, xrw512), V(4, xrw512)], O);
  end;
end;

procedure TEvexBwPackMulTests.RejectWidthsAndClasses;
var N, W, Slot: Integer; A: TArray<TX86Operand>;
begin
  for N := 0 to High(PackNames) do for W := 0 to 2 do for Slot := 0 to 2 do
  begin
    A := Ops(W, 0); A[Slot] := V(3, Widths[(W+1) mod 3]); Reject(PackNames[N], A, O);
    A := Ops(W, 0); A[Slot] := TX86Operand.RegOp(TX86RegisterRef.Gp(3, xrw64)); Reject(PackNames[N], A, O);
    A := Ops(W, 0); A[Slot] := TX86Operand.RegOp(TX86RegisterRef.Mask(3)); Reject(PackNames[N], A, O);
  end;
end;

procedure TEvexBwPackMulTests.RejectMemoryAndBroadcast;
var N, W: Integer; A: TArray<TX86Operand>;
begin
  for N := 0 to High(PackNames) do for W := 0 to 2 do
  begin
    A := Ops(W, 1); A[2] := M(A[2].Mem.Address, xms16); Reject(PackNames[N], A, O);
    A := Ops(W, 1); Reject(PackNames[N], A, O(1, False, True));
    A := Ops(W, 0); Reject(PackNames[N], A, O(1, False, True));
    A := Ops(W, 0); A[0] := M(TX86Address.BaseDisp(TX86RegisterRef.Gp(0, xrw64), 0), Sizes[W]); Reject(PackNames[N], A, O);
  end;
end;

procedure TEvexBwPackMulTests.RejectOptionsAndRounding;
var N, W, Kind: Integer; A: TArray<TX86Operand>;
begin
  for N := 0 to High(PackNames) do for W := 0 to 2 do for Kind := 0 to 1 do
  begin
    A := Ops(W, Kind);
    Reject(PackNames[N], A, O(0, True));
    Reject(PackNames[N], A, O(8));
    Reject(PackNames[N], A, O, erNearest);
    Reject(PackNames[N], A, O, erNone, True);
  end;
end;

{$I NativeAsm.Tests.EvexBwPackMul.Golden.inc}

initialization
  TDUnitX.RegisterTestFixture(TEvexBwPackMulTests);

end.
