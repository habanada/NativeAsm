unit NativeAsm.Tests.EvexBwShuffle;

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
  TEvexBwShuffleTests = class
  private
    procedure CheckBytes(const Expected, Actual: array of Byte);
    function Encode(FormIndex: Integer; const Name: string; const Operands: array of TX86Operand; const Options: TEvexOptions): TBytes;
    procedure Reject(const Name: string; const Operands: array of TX86Operand; const Options: TEvexOptions; Rounding: TEvexRoundingMode = erNone; Sae: Boolean = False);
  public
    [Test] procedure InventoryAndStableIds;
    [Test] procedure FeatureTupleAndOperandLayouts;
    [Test] procedure RejectInvalidOperandClasses;
    [Test] procedure RejectMemoryWidthAndBroadcast;
    [Test] procedure RejectImmediateAndControlOptions;
    [Test] procedure ShuffleAllForms;
    [Test] procedure ShuffleRegisterBanks;
    [Test] procedure ShuffleMasks;
    [Test] procedure ShuffleTupleBoundaries;
    [Test] procedure ShuffleAddresses;
    [Test] procedure ShuffleImmediates;
    [Test] procedure ShuffleAliases;
  end;

implementation

const
{$I NativeAsm.Tests.EvexBwShuffle.Data.inc}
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

function Args(N, W, Kind: Integer; Imm: Int64 = 37): TArray<TX86Operand>;
var Rm: TX86Operand;
begin
  Rm := V(31, Widths[W]);
  if Kind = 1 then Rm := M(Sizes[W]);
  if N < 2 then Result := TArray<TX86Operand>.Create(V(17, Widths[W]), Rm, TX86Operand.ImmOp(Imm))
  else Result := TArray<TX86Operand>.Create(V(17, Widths[W]), V(18, Widths[W]), Rm, TX86Operand.ImmOp(Imm));
end;

procedure TEvexBwShuffleTests.CheckBytes(const Expected, Actual: array of Byte);
var I: Integer;
begin
  Assert.AreEqual(Integer(Length(Expected)), Integer(Length(Actual)));
  for I := 0 to High(Expected) do Assert.AreEqual(Integer(Expected[I]), Integer(Actual[I]));
end;

function TEvexBwShuffleTests.Encode(FormIndex: Integer; const Name: string; const Operands: array of TX86Operand; const Options: TEvexOptions): TBytes;
begin
  Assert.AreEqual(Integer(FormIndex), Integer(TEvexInstructionEncoder.SelectForm(Name, Operands, Options)));
  Assert.AreEqual(Integer(FormIndex), Integer(TEvexInstructionEncoder.SelectForm(UpperCase(Name), Operands, Options)));
  Result := TEvexInstructionEncoder.Encode(Name, Operands, Options);
  CheckBytes(Result, TEvexInstructionEncoder.EncodeForm(FormIndex, Operands, Options));
end;

procedure TEvexBwShuffleTests.Reject(const Name: string; const Operands: array of TX86Operand; const Options: TEvexOptions; Rounding: TEvexRoundingMode; Sae: Boolean);
var Raised: Boolean;
begin
  Assert.AreEqual(Integer(-1), Integer(TEvexInstructionEncoder.SelectForm(Name, Operands, Options, Rounding, Sae)));
  Raised := False;
  try TEvexInstructionEncoder.Encode(Name, Operands, Options, Rounding, Sae);
  except on EX86EvexError do Raised := True; end;
  Assert.IsTrue(Raised);
end;

procedure TEvexBwShuffleTests.InventoryAndStableIds;
var N, W, Kind, F: Integer;
begin
  Assert.AreEqual(Integer(2193), Integer(TEvexInstructionDb.FormCount));
  Assert.AreEqual(Integer(292), Integer(TEvexInstructionDb.MnemonicCount));
  Assert.AreEqual('vpsravw zmm, zmm, m512', TEvexInstructionDb.SourceSignature(1928));
  for N := 0 to High(ShuffleNames) do
  begin
    Assert.AreEqual(ShuffleNames[N], TEvexInstructionDb.MnemonicName(ShuffleMnemonicIds[N]));
    Assert.AreEqual(Integer(ShuffleMnemonicIds[N]), Integer(TEvexInstructionDb.MnemonicIndexOf(ShuffleNames[N])));
    Assert.AreEqual(Integer(6), Integer(TEvexInstructionDb.MnemonicFormCount(ShuffleMnemonicIds[N])));
    for W := 0 to 2 do for Kind := 0 to 1 do
    begin
      F := ShuffleFirst[N] + 2 * W + Kind;
      Assert.AreEqual(Integer(F), Integer(TEvexInstructionDb.MnemonicFormIndex(ShuffleMnemonicIds[N], 2 * W + Kind)));
    end;
  end;
end;

procedure TEvexBwShuffleTests.FeatureTupleAndOperandLayouts;
var N, W, Kind: Integer; P: PEvexDbForm; E: TEvexExtensions;
begin
  for N := 0 to 2 do for W := 0 to 2 do for Kind := 0 to 1 do
  begin
    P := TEvexInstructionDb.Form(ShuffleFirst[N] + 2 * W + Kind);
    E := TEvexInstructionDb.RequiredExtensions(ShuffleFirst[N] + 2 * W + Kind);
    Assert.IsTrue(eeAVX512BW in E);
    Assert.AreEqual(Integer(Ord(W < 2)), Integer(Ord(eeAVX512VL in E)));
    Assert.IsTrue((P^.Layout = eolRvmi) = (N = 2));
    Assert.IsTrue(P^.TupleKind = etkFull);
    Assert.IsTrue(P^.VectorLength = Lengths[W]);
    Assert.AreEqual(Integer(Kind), Integer(Ord(P^.RmKind)));
    Assert.AreEqual(Integer(0), Integer(P^.FixedRegValue));
    if Kind = 0 then Assert.AreEqual(Integer(0), Integer(P^.TupleScale)) else Assert.AreEqual(Integer(16 shl W), Integer(P^.TupleScale));
    Assert.IsFalse(P^.SupportsEmbeddedRounding);
    Assert.IsFalse(P^.SupportsSae);
  end;
end;

procedure TEvexBwShuffleTests.RejectInvalidOperandClasses;
var N, W: Integer; A: TArray<TX86Operand>;
begin
  for N := 0 to 2 do for W := 0 to 2 do
  begin
    A := Args(N, W, 0);
    Reject(ShuffleNames[N], [A[0], A[1]], O);
    A[0] := TX86Operand.RegOp(TX86RegisterRef.Mask(1));
    Reject(ShuffleNames[N], A, O);
    A := Args(N, W, 0);
    A[0] := V(17, Widths[(W + 1) mod 3]);
    Reject(ShuffleNames[N], A, O);
    A := Args(N, W, 0);
    if N < 2 then A[1] := V(31, Widths[(W + 1) mod 3]) else A[2] := V(31, Widths[(W + 1) mod 3]);
    Reject(ShuffleNames[N], A, O);
  end;
end;

procedure TEvexBwShuffleTests.RejectMemoryWidthAndBroadcast;
var N, W: Integer; A: TArray<TX86Operand>;
begin
  for N := 0 to 2 do for W := 0 to 2 do
  begin
    A := Args(N, W, 1);
    if N < 2 then A[1] := M(Sizes[(W + 1) mod 3]) else A[2] := M(Sizes[(W + 1) mod 3]);
    Reject(ShuffleNames[N], A, O);
    Reject(ShuffleNames[N], Args(N, W, 1), O(1, False, True));
    Reject(ShuffleNames[N], Args(N, W, 0), O(1, False, True));
  end;
end;

procedure TEvexBwShuffleTests.RejectImmediateAndControlOptions;
var N, W: Integer; A: TArray<TX86Operand>;
begin
  for N := 0 to 2 do for W := 0 to 2 do
  begin
    Reject(ShuffleNames[N], Args(N, W, 0, -129), O);
    Reject(ShuffleNames[N], Args(N, W, 0, 256), O);
    Reject(ShuffleNames[N], Args(N, W, 0), O(0, True));
    Reject(ShuffleNames[N], Args(N, W, 0), O(8));
    Reject(ShuffleNames[N], Args(N, W, 0), O, erNearest);
    Reject(ShuffleNames[N], Args(N, W, 0), O, erNone, True);
    A := Args(N, W, 0);
    A[High(A)] := V(12, Widths[W]);
    Reject(ShuffleNames[N], A, O);
    CheckBytes(TEvexInstructionEncoder.Encode(ShuffleNames[N], Args(N, W, 0, -1), O), TEvexInstructionEncoder.Encode(ShuffleNames[N], Args(N, W, 0, 255), O));
  end;
end;

{$I NativeAsm.Tests.EvexBwShuffle.Golden.inc}

initialization
  TDUnitX.RegisterTestFixture(TEvexBwShuffleTests);

end.
