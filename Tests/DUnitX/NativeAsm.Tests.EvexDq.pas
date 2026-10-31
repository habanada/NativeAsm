unit NativeAsm.Tests.EvexDq;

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
  TEvexDqTests = class
  private
    procedure CheckBytes(const Expected, Actual: array of Byte);
    function Encode(FormIndex: Integer; const Name: string; const Operands: array of TX86Operand; const Options: TEvexOptions): TBytes;
    procedure Reject(const Name: string; const Operands: array of TX86Operand; const Options: TEvexOptions; Rounding: TEvexRoundingMode = erNone; Sae: Boolean = False);
  public
    [Test] procedure InventoryAndStableIds;
    [Test] procedure DqFeatureMetadata;
    [Test] procedure RvmTupleMetadata;
    [Test] procedure TupleMetadata;
    [Test] procedure RejectRvmOperandCounts;
    [Test] procedure RejectRvmWidthsAndClasses;
    [Test] procedure RejectRvmMemorySizes;
    [Test] procedure RejectRvmOptions;
    [Test] procedure RejectTupleOperandCounts;
    [Test] procedure RejectTupleWidthsAndSizes;
    [Test] procedure RejectTupleImmediate;
    [Test] procedure RejectTupleOptions;
    [Test] procedure DqAllForms;
    [Test] procedure DqRegisterBanks;
    [Test] procedure DqMasks;
    [Test] procedure DqBoundaries;
    [Test] procedure DqAddresses;
    [Test] procedure DqAliases;
    [Test] procedure DqTupleAllForms;
    [Test] procedure DqTupleRegisterBanks;
    [Test] procedure DqTupleMasks;
    [Test] procedure DqTupleImmediateValues;
    [Test] procedure DqTupleBoundaries;
    [Test] procedure DqTupleAddresses;
    [Test] procedure DqTupleAliases;
  end;

implementation

const
{$I NativeAsm.Tests.EvexDq.Data.inc}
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

function RvmOps(N, W, Kind: Integer): TArray<TX86Operand>;
var Rm: TX86Operand; Size: TX86MemorySize;
begin
  Rm := V(31, Widths[W]);
  if Kind <> 0 then
  begin
    Size := Sizes[W];
    if Kind = 2 then if DqRvmElementBits[N] = 32 then Size := xms32 else Size := xms64;
    Rm := M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), Size);
  end;
  Result := TArray<TX86Operand>.Create(V(17, Widths[W]), V(18, Widths[W]), Rm);
end;

function TupleRmWidth(N: Integer): TX86RegisterWidth;
begin
  if DqTupleRmBits[N] = 128 then Result := xrw128 else Result := xrw256;
end;

function TupleRmSize(N: Integer): TX86MemorySize;
begin
  if DqTupleRmBits[N] = 128 then Result := xms128 else Result := xms256;
end;

function TupleVecWidth(N, W: Integer): TX86RegisterWidth;
begin
  if DqTupleRmBits[N] = 128 then begin if W = 0 then Result := xrw256 else Result := xrw512; end
  else Result := xrw512;
end;

function TupleOps(N, W, Kind: Integer; Imm: Int64 = 1): TArray<TX86Operand>;
var Rm: TX86Operand;
begin
  Rm := V(31, TupleRmWidth(N));
  if Kind = 1 then Rm := M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), TupleRmSize(N));
  if DqTupleIsExtract[N] then Result := TArray<TX86Operand>.Create(Rm, V(17, TupleVecWidth(N, W)), TX86Operand.ImmOp(Imm))
  else Result := TArray<TX86Operand>.Create(V(5, TupleVecWidth(N, W)), V(17, TupleVecWidth(N, W)), Rm, TX86Operand.ImmOp(Imm));
end;

procedure TEvexDqTests.CheckBytes(const Expected, Actual: array of Byte);
var I: Integer;
begin
  Assert.AreEqual(Integer(Length(Expected)), Integer(Length(Actual)));
  for I := 0 to High(Expected) do Assert.AreEqual(Integer(Expected[I]), Integer(Actual[I]));
end;

function TEvexDqTests.Encode(FormIndex: Integer; const Name: string; const Operands: array of TX86Operand; const Options: TEvexOptions): TBytes;
begin
  Assert.AreEqual(FormIndex, TEvexInstructionEncoder.SelectForm(Name, Operands, Options));
  Assert.AreEqual(FormIndex, TEvexInstructionEncoder.SelectForm(UpperCase(Name), Operands, Options));
  Result := TEvexInstructionEncoder.Encode(Name, Operands, Options);
  CheckBytes(Result, TEvexInstructionEncoder.EncodeForm(FormIndex, Operands, Options));
end;

procedure TEvexDqTests.Reject(const Name: string; const Operands: array of TX86Operand; const Options: TEvexOptions; Rounding: TEvexRoundingMode; Sae: Boolean);
var Raised: Boolean;
begin
  Assert.AreEqual(-1, TEvexInstructionEncoder.SelectForm(Name, Operands, Options, Rounding, Sae));
  Raised := False;
  try TEvexInstructionEncoder.Encode(Name, Operands, Options, Rounding, Sae);
  except on EX86EvexError do Raised := True; end;
  Assert.IsTrue(Raised, 'Invalid AVX-512DQ form must fail');
end;

procedure TEvexDqTests.InventoryAndStableIds;
var N, W, Kind, F, Position: Integer;
begin
  Assert.AreEqual(Integer(1623), Integer(TEvexInstructionDb.FormCount));
  Assert.AreEqual(Integer(201), Integer(TEvexInstructionDb.MnemonicCount));
  Assert.AreEqual('vextracti64x4 m256, zmm, imm8', TEvexInstructionDb.SourceSignature(1409));
  for N := 0 to High(DqRvmNames) do
  begin
    Assert.AreEqual(DqRvmNames[N], TEvexInstructionDb.MnemonicName(DqRvmMnemonicIds[N]));
    Assert.AreEqual(Integer(DqRvmMnemonicIds[N]), Integer(TEvexInstructionDb.MnemonicIndexOf(DqRvmNames[N])));
    Assert.AreEqual(Integer(9), Integer(TEvexInstructionDb.MnemonicFormCount(DqRvmMnemonicIds[N])));
    for W := 0 to 2 do for Kind := 0 to 2 do
    begin
      F := DqRvmFirstForms[N] + W * 3 + Kind;
      Assert.AreEqual(F, TEvexInstructionDb.MnemonicFormIndex(DqRvmMnemonicIds[N], W * 3 + Kind));
    end;
  end;
  for N := 0 to High(DqTupleNames) do
  begin
    Assert.AreEqual(DqTupleNames[N], TEvexInstructionDb.MnemonicName(DqTupleMnemonicIds[N]));
    Assert.AreEqual(Integer(DqTupleMnemonicIds[N]), Integer(TEvexInstructionDb.MnemonicIndexOf(DqTupleNames[N])));
    Position := 0;
    for W := 0 to DqTupleWidthCounts[N] - 1 do for Kind := 0 to 1 do
    begin
      F := DqTupleFirstForms[N] + W * 2 + Kind;
      Assert.AreEqual(F, TEvexInstructionDb.MnemonicFormIndex(DqTupleMnemonicIds[N], Position));
      Inc(Position);
    end;
    Assert.AreEqual(Position, TEvexInstructionDb.MnemonicFormCount(DqTupleMnemonicIds[N]));
  end;
end;

procedure TEvexDqTests.DqFeatureMetadata;
var F, I: Integer; P: PEvexDbForm; E: TEvexExtensions;
begin
  for F := 1410 to 1514 do
  begin
    P := TEvexInstructionDb.Form(F);
    E := TEvexInstructionDb.RequiredExtensions(F);
    Assert.IsTrue(P^.Extension = eeAVX512DQ);
    Assert.IsTrue(eeAVX512DQ in E);
    Assert.IsFalse(eeAVX512F in E);
    Assert.AreEqual(Integer(Ord(P^.RequiresVL)), Integer(Ord(eeAVX512VL in E)));
    Assert.IsFalse(P^.SupportsEmbeddedRounding);
    Assert.IsFalse(P^.SupportsSae);
  end;
  for I := 0 to 1409 do Assert.IsFalse(eeAVX512DQ in TEvexInstructionDb.RequiredExtensions(I));
end;

procedure TEvexDqTests.RvmTupleMetadata;
var N, W, Kind, F, Scale: Integer; P: PEvexDbForm;
begin
  for N := 0 to High(DqRvmNames) do for W := 0 to 2 do for Kind := 0 to 2 do
  begin
    F := DqRvmFirstForms[N] + W * 3 + Kind;
    P := TEvexInstructionDb.Form(F);
    Assert.IsTrue(P^.Layout = eolRvm);
    Assert.IsTrue(P^.TupleKind = etkFull);
    Assert.IsTrue(P^.VectorLength = Lengths[W]);
    Assert.IsTrue(P^.RegisterLength = Lengths[W]);
    Assert.IsTrue(P^.RmRegisterLength = Lengths[W]);
    Assert.AreEqual(Integer(Kind), Integer(Ord(P^.RmKind)));
    Assert.AreEqual(Integer(Ord(W < 2)), Integer(Ord(P^.RequiresVL)));
    Scale := 0;
    if Kind = 1 then Scale := 16 shl W else if Kind = 2 then Scale := DqRvmElementBits[N] div 8;
    Assert.AreEqual(Scale, Integer(P^.TupleScale));
    if DqRvmElementBits[N] = 32 then Assert.IsTrue(P^.W = dbw0) else Assert.IsTrue(P^.W = dbw1);
  end;
end;

procedure TEvexDqTests.TupleMetadata;
var N, W, Kind, F: Integer; P: PEvexDbForm; ExpectedTuple: TEvexTupleKind;
begin
  for N := 0 to High(DqTupleNames) do for W := 0 to DqTupleWidthCounts[N] - 1 do for Kind := 0 to 1 do
  begin
    F := DqTupleFirstForms[N] + W * 2 + Kind;
    P := TEvexInstructionDb.Form(F);
    if DqTupleRmBits[N] = 128 then ExpectedTuple := etkTuple2 else ExpectedTuple := etkTuple8;
    Assert.IsTrue(P^.TupleKind = ExpectedTuple);
    if DqTupleIsExtract[N] then Assert.IsTrue(P^.Layout = eolMri) else Assert.IsTrue(P^.Layout = eolRvmi);
    if DqTupleRmBits[N] = 128 then Assert.IsTrue(P^.RmRegisterLength = dbvl128)
    else Assert.IsTrue(P^.RmRegisterLength = dbvl256);
    if Kind = 0 then Assert.AreEqual(0, Integer(P^.TupleScale)) else Assert.AreEqual(DqTupleRmBits[N] div 8, Integer(P^.TupleScale));
    Assert.AreEqual(Integer(Ord(TupleVecWidth(N, W) = xrw256)), Integer(Ord(P^.RequiresVL)));
  end;
end;

procedure TEvexDqTests.RejectRvmOperandCounts;
var N: Integer;
begin
  for N := 0 to High(DqRvmNames) do
  begin
    Reject(DqRvmNames[N], [], O);
    Reject(DqRvmNames[N], [V(0, xrw512)], O);
    Reject(DqRvmNames[N], [V(0, xrw512), V(1, xrw512)], O);
    Reject(DqRvmNames[N], [V(0, xrw512), V(1, xrw512), V(2, xrw512), V(3, xrw512)], O);
  end;
end;

procedure TEvexDqTests.RejectRvmWidthsAndClasses;
var N, W, Slot: Integer; Ops: TArray<TX86Operand>;
begin
  for N := 0 to High(DqRvmNames) do for W := 0 to 2 do for Slot := 0 to 2 do
  begin
    Ops := RvmOps(N, W, 0); Ops[Slot] := V(3, Widths[(W + 1) mod 3]); Reject(DqRvmNames[N], Ops, O);
    Ops := RvmOps(N, W, 0); Ops[Slot] := TX86Operand.RegOp(TX86RegisterRef.Gp(3, xrw64)); Reject(DqRvmNames[N], Ops, O);
    Ops := RvmOps(N, W, 0); Ops[Slot] := TX86Operand.RegOp(TX86RegisterRef.Mask(3)); Reject(DqRvmNames[N], Ops, O);
  end;
end;

procedure TEvexDqTests.RejectRvmMemorySizes;
var N, W, Kind: Integer; Ops: TArray<TX86Operand>; Bad: TX86MemorySize;
begin
  for N := 0 to High(DqRvmNames) do for W := 0 to 2 do for Kind := 1 to 2 do
  begin
    Ops := RvmOps(N, W, Kind);
    Bad := xms16;
    Ops[2] := M(Ops[2].Mem.Address, Bad);
    Reject(DqRvmNames[N], Ops, O(1, False, Kind = 2));
  end;
end;

procedure TEvexDqTests.RejectRvmOptions;
var N, W, Kind: Integer; Ops: TArray<TX86Operand>;
begin
  for N := 0 to High(DqRvmNames) do for W := 0 to 2 do for Kind := 0 to 2 do
  begin
    Ops := RvmOps(N, W, Kind);
    Reject(DqRvmNames[N], Ops, O(0, True, Kind = 2));
    Reject(DqRvmNames[N], Ops, O(8, False, Kind = 2));
    Reject(DqRvmNames[N], Ops, O(1, False, Kind <> 2));
    Reject(DqRvmNames[N], ops, O(1, False, Kind = 2), erNearest);
    Reject(DqRvmNames[N], ops, O(1, False, Kind = 2), erNone, True);
  end;
end;

procedure TEvexDqTests.RejectTupleOperandCounts;
var N: Integer; Ops: TArray<TX86Operand>;
begin
  for N := 0 to High(DqTupleNames) do
  begin
    Ops := TupleOps(N, 0, 0);
    Reject(DqTupleNames[N], [Ops[0]], O);
    if DqTupleIsExtract[N] then Reject(DqTupleNames[N], [Ops[0], Ops[1], Ops[2], TX86Operand.ImmOp(2)], O)
    else Reject(DqTupleNames[N], [Ops[0], Ops[1], Ops[2], Ops[3], TX86Operand.ImmOp(2)], O);
  end;
end;

procedure TEvexDqTests.RejectTupleWidthsAndSizes;
var N: Integer; Ops: TArray<TX86Operand>; BadWidth: TX86RegisterWidth; BadSize: TX86MemorySize;
begin
  for N := 0 to High(DqTupleNames) do
  begin
    if DqTupleRmBits[N] = 128 then begin BadWidth := xrw256; BadSize := xms256; end else begin BadWidth := xrw128; BadSize := xms128; end;
    Ops := TupleOps(N, 0, 0);
    if DqTupleIsExtract[N] then Ops[0] := V(31, BadWidth) else Ops[2] := V(31, BadWidth);
    Reject(DqTupleNames[N], Ops, O);
    Ops := TupleOps(N, 0, 1);
    if DqTupleIsExtract[N] then Ops[0] := M(Ops[0].Mem.Address, BadSize) else Ops[2] := M(Ops[2].Mem.Address, BadSize);
    Reject(DqTupleNames[N], Ops, O);
  end;
end;

procedure TEvexDqTests.RejectTupleImmediate;
var N, Kind: Integer; Ops: TArray<TX86Operand>;
begin
  for N := 0 to High(DqTupleNames) do for Kind := 0 to 1 do
  begin
    Ops := TupleOps(N, 0, Kind, 256); Reject(DqTupleNames[N], Ops, O);
    Ops := TupleOps(N, 0, Kind, -129); Reject(DqTupleNames[N], Ops, O);
    Ops := TupleOps(N, 0, Kind, 1); Ops[High(Ops)] := V(1, xrw128); Reject(DqTupleNames[N], Ops, O);
  end;
end;

procedure TEvexDqTests.RejectTupleOptions;
var N, Kind: Integer; Ops: TArray<TX86Operand>;
begin
  for N := 0 to High(DqTupleNames) do for Kind := 0 to 1 do
  begin
    Ops := TupleOps(N, 0, Kind);
    Reject(DqTupleNames[N], Ops, O(1, False, True));
    Reject(DqTupleNames[N], Ops, O(0, True));
    Reject(DqTupleNames[N], Ops, O(8));
    Reject(DqTupleNames[N], Ops, O, erNearest);
    Reject(DqTupleNames[N], Ops, O, erNone, True);
    if DqTupleIsExtract[N] and (Kind = 1) then Reject(DqTupleNames[N], Ops, O(1, True));
  end;
end;

{$I NativeAsm.Tests.EvexDq.Golden.inc}

initialization
  TDUnitX.RegisterTestFixture(TEvexDqTests);

end.
