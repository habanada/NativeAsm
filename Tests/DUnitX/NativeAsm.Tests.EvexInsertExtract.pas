unit NativeAsm.Tests.EvexInsertExtract;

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
  TEvexInsertExtractTests = class
  private
    procedure CheckBytes(const Expected, Actual: array of Byte);
    function Encode(FormIndex: Integer; const Name: string; const Operands: array of TX86Operand; const Options: TEvexOptions): TBytes;
    procedure Reject(const Name: string; const Operands: array of TX86Operand; const Options: TEvexOptions; Rounding: TEvexRoundingMode = erNone; Sae: Boolean = False);
  public
    [Test] procedure InventoryAndStableIds;
    [Test] procedure LayoutTupleAndFeatureMetadata;
    [Test] procedure RejectOperandCounts;
    [Test] procedure RejectVectorWidths;
    [Test] procedure RejectRmWidthsAndMemorySizes;
    [Test] procedure RejectImmediateRangeClassAndPresence;
    [Test] procedure RejectBroadcast;
    [Test] procedure RejectRoundingAndSae;
    [Test] procedure ZeroingAndMaskContract;
    [Test] procedure RejectDirectionSwap;
    [Test] procedure RejectCrossForms;
    [Test] procedure TupleAllForms;
    [Test] procedure TupleRegisterBanks;
    [Test] procedure TupleMasks;
    [Test] procedure TupleImmediateValues;
    [Test] procedure TupleBoundaries;
    [Test] procedure TupleAddresses;
    [Test] procedure TupleAliases;
  end;

implementation

const
{$I NativeAsm.Tests.EvexInsertExtract.Data.inc}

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

function RmWidth(N: Integer): TX86RegisterWidth;
begin
  if TupleRmBits[N] = 128 then Result := xrw128 else Result := xrw256;
end;

function RmSize(N: Integer): TX86MemorySize;
begin
  if TupleRmBits[N] = 128 then Result := xms128 else Result := xms256;
end;

function RmLength(N: Integer): TDbVectorLength;
begin
  if TupleRmBits[N] = 128 then Result := dbvl128 else Result := dbvl256;
end;

function VecWidth(N, W: Integer): TX86RegisterWidth;
begin
  if TupleRmBits[N] = 128 then
  begin
    if W = 0 then Result := xrw256 else Result := xrw512;
  end
  else Result := xrw512;
end;

function VecLength(N, W: Integer): TDbVectorLength;
begin
  if VecWidth(N, W) = xrw256 then Result := dbvl256 else Result := dbvl512;
end;

function TupleOperands(N, W, Kind: Integer; Imm: Int64 = 1): TArray<TX86Operand>;
var Rm: TX86Operand;
begin
  Rm := V(31, RmWidth(N));
  if Kind = 1 then Rm := M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), RmSize(N));
  if TupleIsExtract[N] then Result := TArray<TX86Operand>.Create(Rm, V(17, VecWidth(N, W)), TX86Operand.ImmOp(Imm))
  else Result := TArray<TX86Operand>.Create(V(5, VecWidth(N, W)), V(17, VecWidth(N, W)), Rm, TX86Operand.ImmOp(Imm));
end;

procedure TEvexInsertExtractTests.CheckBytes(const Expected, Actual: array of Byte);
var I: Integer;
begin
  Assert.AreEqual(Integer(Length(Expected)), Integer(Length(Actual)));
  for I := 0 to High(Expected) do Assert.AreEqual(Integer(Expected[I]), Integer(Actual[I]));
end;

function TEvexInsertExtractTests.Encode(FormIndex: Integer; const Name: string; const Operands: array of TX86Operand; const Options: TEvexOptions): TBytes;
begin
  Assert.AreEqual(FormIndex, TEvexInstructionEncoder.SelectForm(Name, Operands, Options));
  Result := TEvexInstructionEncoder.EncodeForm(FormIndex, Operands, Options);
  CheckBytes(Result, TEvexInstructionEncoder.Encode(Name, Operands, Options));
end;

procedure TEvexInsertExtractTests.Reject(const Name: string; const Operands: array of TX86Operand; const Options: TEvexOptions; Rounding: TEvexRoundingMode; Sae: Boolean);
var Raised: Boolean;
begin
  Assert.AreEqual(-1, TEvexInstructionEncoder.SelectForm(Name, Operands, Options, Rounding, Sae));
  Raised := False;
  try TEvexInstructionEncoder.Encode(Name, Operands, Options, Rounding, Sae);
  except on EX86EvexError do Raised := True; end;
  Assert.IsTrue(Raised, 'Invalid insert/extract form must fail');
end;

procedure TEvexInsertExtractTests.InventoryAndStableIds;
var N, W, Kind, Position, F: Integer;
begin
  Assert.AreEqual(Integer(1947), Integer(TEvexInstructionDb.FormCount));
  Assert.AreEqual(Integer(255), Integer(TEvexInstructionDb.MnemonicCount));
  for N := 0 to High(TupleNames) do
  begin
    Assert.AreEqual(TupleNames[N], TEvexInstructionDb.MnemonicName(TupleMnemonicIds[N]));
    Assert.AreEqual(Integer(TupleMnemonicIds[N]), Integer(TEvexInstructionDb.MnemonicIndexOf(TupleNames[N])));
    Assert.AreEqual(Integer(TupleWidthCounts[N] * 2), Integer(TEvexInstructionDb.MnemonicFormCount(TupleMnemonicIds[N])));
    Position := 0;
    for W := 0 to TupleWidthCounts[N] - 1 do
      for Kind := 0 to 1 do
      begin
        F := TupleFirstForms[N] + W * 2 + Kind;
        Assert.AreEqual(Integer(F), Integer(TEvexInstructionDb.MnemonicFormIndex(TupleMnemonicIds[N], Position)));
        Inc(Position);
      end;
  end;
end;

procedure TEvexInsertExtractTests.LayoutTupleAndFeatureMetadata;
var N, W, Kind, F: Integer; P: PEvexDbForm; E: TEvexExtensions;
begin
  for N := 0 to High(TupleNames) do
    for W := 0 to TupleWidthCounts[N] - 1 do
      for Kind := 0 to 1 do
      begin
        F := TupleFirstForms[N] + W * 2 + Kind;
        P := TEvexInstructionDb.Form(F);
        Assert.AreEqual(Integer(TupleMnemonicIds[N]), Integer(P^.MnemonicIndex));
        Assert.AreEqual(Integer(Ord(VecLength(N, W))), Integer(Ord(P^.VectorLength)));
        Assert.AreEqual(Integer(Ord(VecLength(N, W))), Integer(Ord(P^.RegisterLength)));
        Assert.AreEqual(Integer(Ord(RmLength(N))), Integer(Ord(P^.RmRegisterLength)));
        Assert.AreEqual(Integer(Ord(etkTuple4)), Integer(Ord(P^.TupleKind)));
        if TupleIsExtract[N] then Assert.AreEqual(Integer(Ord(eolMri)), Integer(Ord(P^.Layout)))
        else Assert.AreEqual(Integer(Ord(eolRvmi)), Integer(Ord(P^.Layout)));
        if Kind = 0 then Assert.AreEqual(Integer(0), Integer(P^.TupleScale))
        else Assert.AreEqual(Integer(TupleRmBits[N] div 8), Integer(P^.TupleScale));
        Assert.AreEqual(Integer(Ord(VecWidth(N, W) = xrw256)), Integer(Ord(P^.RequiresVL)));
        Assert.IsFalse(P^.SupportsEmbeddedRounding);
        Assert.IsFalse(P^.SupportsSae);
        E := TEvexInstructionDb.RequiredExtensions(F);
        Assert.IsTrue(eeAVX512F in E);
        Assert.AreEqual(Integer(Ord(P^.RequiresVL)), Integer(Ord(eeAVX512VL in E)));
      end;
end;

procedure TEvexInsertExtractTests.RejectOperandCounts;
var N: Integer; Ops: TArray<TX86Operand>;
begin
  for N := 0 to High(TupleNames) do
  begin
    Ops := TupleOperands(N, 0, 0);
    Reject(TupleNames[N], [Ops[0], Ops[1]], O);
    if TupleIsExtract[N] then Reject(TupleNames[N], [Ops[0], Ops[1], Ops[2], TX86Operand.ImmOp(2)], O)
    else Reject(TupleNames[N], [Ops[0], Ops[1], Ops[2], Ops[3], TX86Operand.ImmOp(2)], O);
  end;
end;

procedure TEvexInsertExtractTests.RejectVectorWidths;
var N: Integer; Ops: TArray<TX86Operand>;
begin
  for N := 0 to High(TupleNames) do
  begin
    Ops := TupleOperands(N, 0, 0);
    if TupleIsExtract[N] then Ops[1] := V(17, xrw128) else
    begin
      Ops[0] := V(5, xrw128);
      Reject(TupleNames[N], Ops, O);
      Ops := TupleOperands(N, 0, 0);
      Ops[1] := V(17, xrw128);
    end;
    Reject(TupleNames[N], Ops, O);
  end;
end;

procedure TEvexInsertExtractTests.RejectRmWidthsAndMemorySizes;
var N: Integer; Ops: TArray<TX86Operand>; WrongWidth: TX86RegisterWidth; WrongSize: TX86MemorySize;
begin
  for N := 0 to High(TupleNames) do
  begin
    if TupleRmBits[N] = 128 then begin WrongWidth := xrw256; WrongSize := xms256; end else begin WrongWidth := xrw128; WrongSize := xms128; end;
    Ops := TupleOperands(N, 0, 0);
    if TupleIsExtract[N] then Ops[0] := V(31, WrongWidth) else Ops[2] := V(31, WrongWidth);
    Reject(TupleNames[N], Ops, O);
    Ops := TupleOperands(N, 0, 1);
    if TupleIsExtract[N] then Ops[0] := M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), WrongSize)
    else Ops[2] := M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), WrongSize);
    Reject(TupleNames[N], Ops, O);
  end;
end;

procedure TEvexInsertExtractTests.RejectImmediateRangeClassAndPresence;
var N, I: Integer; Ops: TArray<TX86Operand>;
begin
  for N := 0 to High(TupleNames) do
    for I := 0 to 1 do
    begin
      Ops := TupleOperands(N, 0, I, 256); Reject(TupleNames[N], Ops, O);
      Ops := TupleOperands(N, 0, I, -129); Reject(TupleNames[N], Ops, O);
      Ops := TupleOperands(N, 0, I, 1);
      Ops[High(Ops)] := V(1, xrw128); Reject(TupleNames[N], Ops, O);
    end;
end;

procedure TEvexInsertExtractTests.RejectBroadcast;
var N, Kind: Integer;
begin
  for N := 0 to High(TupleNames) do
    for Kind := 0 to 1 do Reject(TupleNames[N], TupleOperands(N, 0, Kind), O(1, False, True));
end;

procedure TEvexInsertExtractTests.RejectRoundingAndSae;
var N: Integer;
begin
  for N := 0 to High(TupleNames) do
  begin
    Reject(TupleNames[N], TupleOperands(N, 0, 0), O, erNearest);
    Reject(TupleNames[N], TupleOperands(N, 0, 0), O, erNone, True);
  end;
end;

procedure TEvexInsertExtractTests.ZeroingAndMaskContract;
var N: Integer; Ops: TArray<TX86Operand>;
begin
  for N := 0 to High(TupleNames) do
  begin
    Reject(TupleNames[N], TupleOperands(N, 0, 0), O(0, True));
    Reject(TupleNames[N], TupleOperands(N, 0, 0), O(8));
    if TupleIsExtract[N] then
    begin
      Ops := TupleOperands(N, 0, 1);
      Reject(TupleNames[N], Ops, O(1, True));
      Assert.IsTrue(Length(TEvexInstructionEncoder.Encode(TupleNames[N], TupleOperands(N, 0, 0), O(1, True))) > 0);
    end
    else Assert.IsTrue(Length(TEvexInstructionEncoder.Encode(TupleNames[N], TupleOperands(N, 0, 1), O(1, True))) > 0);
  end;
end;

procedure TEvexInsertExtractTests.RejectDirectionSwap;
var N: Integer; Ops: TArray<TX86Operand>; T: TX86Operand;
begin
  for N := 0 to High(TupleNames) do
  begin
    Ops := TupleOperands(N, 0, 0);
    if TupleIsExtract[N] then begin T := Ops[0]; Ops[0] := Ops[1]; Ops[1] := T; end
    else begin T := Ops[1]; Ops[1] := Ops[2]; Ops[2] := T; end;
    Reject(TupleNames[N], Ops, O);
  end;
end;

procedure TEvexInsertExtractTests.RejectCrossForms;
var N, W, Kind, F, Other, First, Last: Integer; Ops: TArray<TX86Operand>; Raised: Boolean;
begin
  for N := 0 to High(TupleNames) do
  begin
    First := TupleFirstForms[N];
    Last := First + TupleWidthCounts[N] * 2 - 1;
    for W := 0 to TupleWidthCounts[N] - 1 do
      for Kind := 0 to 1 do
      begin
        F := First + W * 2 + Kind;
        Ops := TupleOperands(N, W, Kind);
        for Other := First to Last do
          if Other <> F then
          begin
            Raised := False;
            try TEvexInstructionEncoder.EncodeForm(Other, Ops, O);
            except on EX86EvexError do Raised := True; end;
            Assert.IsTrue(Raised, 'Cross-form encoding must fail');
          end;
      end;
  end;
end;

{$I NativeAsm.Tests.EvexInsertExtract.Golden.inc}

initialization
  TDUnitX.RegisterTestFixture(TEvexInsertExtractTests);

end.
