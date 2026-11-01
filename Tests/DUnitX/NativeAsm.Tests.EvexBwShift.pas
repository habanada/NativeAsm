unit NativeAsm.Tests.EvexBwShift;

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
  TEvexBwShiftTests = class
  private
    procedure CheckBytes(const Expected, Actual: array of Byte);
    function Encode(FormIndex: Integer; const Name: string; const Operands: array of TX86Operand; const Options: TEvexOptions): TBytes;
    procedure Reject(const Name: string; const Operands: array of TX86Operand; const Options: TEvexOptions; Rounding: TEvexRoundingMode = erNone; Sae: Boolean = False);
  public
    [Test] procedure InventoryAndStableIds;
    [Test] procedure FeatureTupleAndFixedRegMetadata;
    [Test] procedure RejectOperandClassesAndCounts;
    [Test] procedure RejectWrongWidthsAndMemorySizes;
    [Test] procedure RejectBroadcastAndRounding;
    [Test] procedure RejectInvalidImmediates;
    [Test] procedure RejectCrossFormsAndUnimplementedRotates;
    [Test] procedure BwShiftAllForms;
    [Test] procedure BwShiftRegisterBanks;
    [Test] procedure BwShiftMasks;
    [Test] procedure BwShiftTupleBoundaries;
    [Test] procedure BwShiftAddresses;
    [Test] procedure BwShiftImmediateValues;
    [Test] procedure BwShiftAliases;
  end;

implementation

const
{$I NativeAsm.Tests.EvexBwShift.Data.inc}
  Widths: array[0..2] of TX86RegisterWidth = (xrw128, xrw256, xrw512);
  Lengths: array[0..2] of TDbVectorLength = (dbvl128, dbvl256, dbvl512);
  Sizes: array[0..2] of TX86MemorySize = (xms128, xms256, xms512);

function V(ID: Integer; Width: TX86RegisterWidth): TX86Operand;
begin
  Result := TX86Operand.RegOp(TX86RegisterRef.Vec(ID, Width));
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

function Args(N, W, Kind: Integer; Imm: Int64 = 17): TArray<TX86Operand>;
var Rm: TX86Operand;
begin
  Rm := V(31, Widths[W]);
  if Kind = 1 then Rm := M(Sizes[W]);
  if N < 3 then Result := TArray<TX86Operand>.Create(V(17, Widths[W]), Rm, TX86Operand.ImmOp(Imm))
  else Result := TArray<TX86Operand>.Create(V(17, Widths[W]), V(18, Widths[W]), Rm);
end;

procedure TEvexBwShiftTests.CheckBytes(const Expected, Actual: array of Byte);
var I: Integer;
begin
  Assert.AreEqual(Integer(Length(Expected)), Integer(Length(Actual)));
  for I := 0 to High(Expected) do Assert.AreEqual(Integer(Expected[I]), Integer(Actual[I]));
end;

function TEvexBwShiftTests.Encode(FormIndex: Integer; const Name: string; const Operands: array of TX86Operand; const Options: TEvexOptions): TBytes;
begin
  Assert.AreEqual(Integer(FormIndex), Integer(TEvexInstructionEncoder.SelectForm(Name, Operands, Options)));
  Assert.AreEqual(Integer(FormIndex), Integer(TEvexInstructionEncoder.SelectForm(UpperCase(Name), Operands, Options)));
  Result := TEvexInstructionEncoder.Encode(Name, Operands, Options);
  CheckBytes(Result, TEvexInstructionEncoder.EncodeForm(FormIndex, Operands, Options));
end;

procedure TEvexBwShiftTests.Reject(const Name: string; const Operands: array of TX86Operand; const Options: TEvexOptions; Rounding: TEvexRoundingMode; Sae: Boolean);
var Raised: Boolean;
begin
  Assert.AreEqual(Integer(-1), Integer(TEvexInstructionEncoder.SelectForm(Name, Operands, Options, Rounding, Sae)));
  Raised := False;
  try TEvexInstructionEncoder.Encode(Name, Operands, Options, Rounding, Sae);
  except on EX86EvexError do Raised := True; end;
  Assert.IsTrue(Raised);
end;

procedure TEvexBwShiftTests.InventoryAndStableIds;
var N, W, Kind, F: Integer;
begin
  Assert.AreEqual(Integer(2001), Integer(TEvexInstructionDb.FormCount));
  Assert.AreEqual(Integer(265), Integer(TEvexInstructionDb.MnemonicCount));
  Assert.AreEqual('vpcmpuw k, zmm, zmm, imm8', TEvexInstructionDb.SourceSignature(1891));
  for N := 0 to High(BwShiftNames) do
  begin
    Assert.AreEqual(BwShiftNames[N], TEvexInstructionDb.MnemonicName(BwShiftIds[N]));
    Assert.AreEqual(Integer(BwShiftIds[N]), Integer(TEvexInstructionDb.MnemonicIndexOf(BwShiftNames[N])));
    Assert.AreEqual(Integer(6), Integer(TEvexInstructionDb.MnemonicFormCount(BwShiftIds[N])));
    for W := 0 to 2 do for Kind := 0 to 1 do
    begin
      F := BwShiftFirst[N] + W * 2 + Kind;
      Assert.AreEqual(Integer(F), Integer(TEvexInstructionDb.MnemonicFormIndex(BwShiftIds[N], W * 2 + Kind)));
    end;
  end;
end;

procedure TEvexBwShiftTests.FeatureTupleAndFixedRegMetadata;
var N, W, Kind, F: Integer; P: PEvexDbForm; E: TEvexExtensions;
begin
  for N := 0 to High(BwShiftNames) do for W := 0 to 2 do for Kind := 0 to 1 do
  begin
    F := BwShiftFirst[N] + W * 2 + Kind;
    P := TEvexInstructionDb.Form(F);
    E := TEvexInstructionDb.RequiredExtensions(F);
    Assert.IsTrue(eeAVX512BW in E);
    Assert.IsFalse(eeAVX512DQ in E);
    Assert.IsFalse(eeAVX512F in E);
    Assert.AreEqual(Integer(Ord(W < 2)), Integer(Ord(eeAVX512VL in E)));
    if N < 3 then Assert.IsTrue(P^.Layout = eolVmi) else Assert.IsTrue(P^.Layout = eolRvm);
    Assert.IsTrue(P^.TupleKind = etkFull);
    Assert.IsTrue(P^.VectorLength = Lengths[W]);
    Assert.IsTrue(P^.RegisterLength = Lengths[W]);
    Assert.IsTrue(P^.RmRegisterLength = Lengths[W]);
    if N < 3 then Assert.AreEqual(Integer(BwShiftFixed[N]), Integer(P^.FixedRegValue)) else Assert.AreEqual(Integer(0), Integer(P^.FixedRegValue));
    Assert.AreEqual(Integer(Kind), Integer(Ord(P^.RmKind)));
    if Kind = 0 then Assert.AreEqual(Integer(0), Integer(P^.TupleScale)) else Assert.AreEqual(Integer(16 shl W), Integer(P^.TupleScale));
    Assert.IsFalse(P^.SupportsEmbeddedRounding);
    Assert.IsFalse(P^.SupportsSae);
  end;
end;

procedure TEvexBwShiftTests.RejectOperandClassesAndCounts;
var N, W: Integer; A: TArray<TX86Operand>;
begin
  for N := 0 to High(BwShiftNames) do for W := 0 to 2 do
  begin
    A := Args(N, W, 0);
    Reject(BwShiftNames[N], [A[0], A[1]], O);
    Reject(BwShiftNames[N], [A[0], A[1], A[2], A[2]], O);
    A[0] := TX86Operand.RegOp(TX86RegisterRef.Mask(1));
    Reject(BwShiftNames[N], A, O);
  end;
end;

procedure TEvexBwShiftTests.RejectWrongWidthsAndMemorySizes;
var N, W: Integer; A: TArray<TX86Operand>;
begin
  for N := 0 to High(BwShiftNames) do for W := 0 to 2 do
  begin
    A := Args(N, W, 0);
    A[0] := V(17, Widths[(W + 1) mod 3]);
    Reject(BwShiftNames[N], A, O);
    A := Args(N, W, 0);
    if N < 3 then A[1] := V(31, Widths[(W + 1) mod 3]) else A[2] := V(31, Widths[(W + 1) mod 3]);
    Reject(BwShiftNames[N], A, O);
    A := Args(N, W, 1);
    if N < 3 then A[1] := M(Sizes[(W + 1) mod 3]) else A[2] := M(Sizes[(W + 1) mod 3]);
    Reject(BwShiftNames[N], A, O);
  end;
end;

procedure TEvexBwShiftTests.RejectBroadcastAndRounding;
var N, W, Kind: Integer;
begin
  for N := 0 to High(BwShiftNames) do for W := 0 to 2 do for Kind := 0 to 1 do
  begin
    Reject(BwShiftNames[N], Args(N, W, Kind), O(1, False, True));
    Reject(BwShiftNames[N], Args(N, W, Kind), O(8));
    Reject(BwShiftNames[N], Args(N, W, Kind), O, erNearest);
    Reject(BwShiftNames[N], Args(N, W, Kind), O, erNone, True);
    Reject(BwShiftNames[N], Args(N, W, Kind), O(0, True));
  end;
end;

procedure TEvexBwShiftTests.RejectInvalidImmediates;
var N, W: Integer; A: TArray<TX86Operand>;
begin
  for N := 0 to 2 do for W := 0 to 2 do
  begin
    Reject(BwShiftNames[N], Args(N, W, 0, -129), O);
    Reject(BwShiftNames[N], Args(N, W, 0, 256), O);
    A := Args(N, W, 0);
    A[2] := V(5, Widths[W]);
    Reject(BwShiftNames[N], A, O);
    CheckBytes(TEvexInstructionEncoder.Encode(BwShiftNames[N], Args(N, W, 0, -1), O), TEvexInstructionEncoder.Encode(BwShiftNames[N], Args(N, W, 0, 255), O));
  end;
end;

procedure TEvexBwShiftTests.RejectCrossFormsAndUnimplementedRotates;
var W: Integer;
begin
  for W := 0 to 2 do
  begin
    Reject('vpsllw', [V(17, Widths[W]), V(18, Widths[W]), V(31, Widths[W])], O);
    Reject('vpsllvw', [V(17, Widths[W]), V(31, Widths[W]), TX86Operand.ImmOp(7)], O);
    Reject('vprolw', Args(0, W, 0), O);
    Reject('vprorw', Args(0, W, 0), O);
    Reject('vprolvw', Args(3, W, 0), O);
    Reject('vprorvw', Args(3, W, 0), O);
  end;
end;

{$I NativeAsm.Tests.EvexBwShift.Golden.inc}

initialization
  TDUnitX.RegisterTestFixture(TEvexBwShiftTests);

end.
