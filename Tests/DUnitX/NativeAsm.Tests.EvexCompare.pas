unit NativeAsm.Tests.EvexCompare;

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
  TEvexCompareTests = class
  private
    procedure CheckBytes(const Expected, Actual: array of Byte);
    function Encode(FormIndex: Integer; const Name: string; const Operands: array of TX86Operand; const Options: TEvexOptions; Rounding: TEvexRoundingMode = erNone; Sae: Boolean = False): TBytes;
    procedure Reject(const Name: string; const Operands: array of TX86Operand; const Options: TEvexOptions; Rounding: TEvexRoundingMode = erNone; Sae: Boolean = False);
  public
    [Test] procedure InventoryAndStableIds;
    [Test] procedure LayoutTupleAndFeatureMetadata;
    [Test] procedure DestinationAndWritemaskAreIndependent;
    [Test] procedure RejectOperandCounts;
    [Test] procedure RejectDestinationClass;
    [Test] procedure RejectSourceClassesAndWidths;
    [Test] procedure RejectMemorySizesAndPositions;
    [Test] procedure RejectImmediateRangeClassAndPresence;
    [Test] procedure RejectZeroingAndInvalidWritemask;
    [Test] procedure RejectBroadcastMismatches;
    [Test] procedure RejectRounding;
    [Test] procedure SaeContract;
    [Test] procedure RejectCrossForms;
    [Test] procedure CompareAllForms;
    [Test] procedure CompareRegisterBanks;
    [Test] procedure CompareMasks;
    [Test] procedure CompareTupleBoundaries;
    [Test] procedure CompareAddresses;
    [Test] procedure CompareImmediateValues;
    [Test] procedure CompareAliases;
    [Test] procedure CompareSae;
  end;

implementation

const
{$I NativeAsm.Tests.EvexCompare.Data.inc}

function V(ID: Integer; Width: TX86RegisterWidth = xrw512): TX86Operand;
begin
  Result := TX86Operand.RegOp(TX86RegisterRef.Vec(ID, Width));
end;

function K(ID: Integer): TX86Operand;
begin
  Result := TX86Operand.RegOp(TX86RegisterRef.Mask(ID));
end;

function G(ID: Integer): TX86Operand;
begin
  Result := TX86Operand.RegOp(TX86RegisterRef.Gp(ID, xrw64));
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

function CompareOperands(N, W, Kind: Integer; Imm: Int64 = 5): TArray<TX86Operand>;
var
  Rm: TX86Operand;
  Size: TX86MemorySize;
begin
  Rm := V(31, CompareWidths[W]);
  if Kind <> 0 then
  begin
    Size := CompareSizes[W];
    if Kind = 2 then
      if CompareElementBits[N] = 64 then Size := xms64 else Size := xms32;
    Rm := M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), Size);
  end;
  if CompareHasImmediate[N] then Result := TArray<TX86Operand>.Create(K(5), V(17, CompareWidths[W]), Rm, TX86Operand.ImmOp(Imm))
  else Result := TArray<TX86Operand>.Create(K(5), V(17, CompareWidths[W]), Rm);
end;

procedure TEvexCompareTests.CheckBytes(const Expected, Actual: array of Byte);
var I: Integer;
begin
  Assert.AreEqual(Integer(Length(Expected)), Integer(Length(Actual)));
  for I := 0 to High(Expected) do Assert.AreEqual(Integer(Expected[I]), Integer(Actual[I]));
end;

function TEvexCompareTests.Encode(FormIndex: Integer; const Name: string; const Operands: array of TX86Operand; const Options: TEvexOptions; Rounding: TEvexRoundingMode; Sae: Boolean): TBytes;
begin
  Assert.AreEqual(FormIndex, TEvexInstructionEncoder.SelectForm(Name, Operands, Options, Rounding, Sae));
  Result := TEvexInstructionEncoder.EncodeForm(FormIndex, Operands, Options, Rounding, Sae);
  CheckBytes(Result, TEvexInstructionEncoder.Encode(Name, Operands, Options, Rounding, Sae));
end;

procedure TEvexCompareTests.Reject(const Name: string; const Operands: array of TX86Operand; const Options: TEvexOptions; Rounding: TEvexRoundingMode; Sae: Boolean);
var Raised: Boolean;
begin
  Assert.AreEqual(-1, TEvexInstructionEncoder.SelectForm(Name, Operands, Options, Rounding, Sae));
  Raised := False;
  try TEvexInstructionEncoder.Encode(Name, Operands, Options, Rounding, Sae);
  except on EX86EvexError do Raised := True; end;
  Assert.IsTrue(Raised, 'Invalid compare form must fail');
end;

procedure TEvexCompareTests.InventoryAndStableIds;
var N, W, Kind, F: Integer;
begin
  Assert.AreEqual(Integer(1755), Integer(TEvexInstructionDb.FormCount));
  Assert.AreEqual(Integer(223), Integer(TEvexInstructionDb.MnemonicCount));
  for N := 0 to High(CompareNames) do
  begin
    Assert.AreEqual(CompareNames[N], TEvexInstructionDb.MnemonicName(CompareMnemonicIds[N]));
    Assert.AreEqual(Integer(CompareMnemonicIds[N]), Integer(TEvexInstructionDb.MnemonicIndexOf(CompareNames[N])));
    Assert.AreEqual(Integer(9), Integer(TEvexInstructionDb.MnemonicFormCount(CompareMnemonicIds[N])));
    for W := 0 to 2 do
      for Kind := 0 to 2 do
      begin
        F := CompareFirstForms[N] + W * 3 + Kind;
        Assert.AreEqual(Integer(F), Integer(TEvexInstructionDb.MnemonicFormIndex(CompareMnemonicIds[N], W * 3 + Kind)));
      end;
  end;
end;

procedure TEvexCompareTests.LayoutTupleAndFeatureMetadata;
var N, W, Kind, F: Integer; P: PEvexDbForm; E: TEvexExtensions;
begin
  for N := 0 to High(CompareNames) do
    for W := 0 to 2 do
      for Kind := 0 to 2 do
      begin
        F := CompareFirstForms[N] + W * 3 + Kind;
        P := TEvexInstructionDb.Form(F);
        Assert.AreEqual(Integer(CompareMnemonicIds[N]), Integer(P^.MnemonicIndex));
        Assert.AreEqual(Integer(Ord(CompareLengths[W])), Integer(Ord(P^.VectorLength)));
        Assert.AreEqual(Integer(Ord(CompareLengths[W])), Integer(Ord(P^.RegisterLength)));
        Assert.AreEqual(Integer(Ord(CompareLengths[W])), Integer(Ord(P^.RmRegisterLength)));
        Assert.AreEqual(Integer(Ord(etkFull)), Integer(Ord(P^.TupleKind)));
        if CompareHasImmediate[N] then Assert.AreEqual(Integer(Ord(eolKvmi)), Integer(Ord(P^.Layout)))
        else Assert.AreEqual(Integer(Ord(eolKvm)), Integer(Ord(P^.Layout)));
        Assert.AreEqual(Integer(Ord(W <> 2)), Integer(Ord(P^.RequiresVL)));
        Assert.AreEqual(Integer(Ord(CompareSupportsSae[N] and (W = 2) and (Kind = 0))), Integer(Ord(P^.SupportsSae)));
        Assert.IsFalse(P^.SupportsEmbeddedRounding);
        E := TEvexInstructionDb.RequiredExtensions(F);
        Assert.IsTrue(eeAVX512F in E);
        Assert.AreEqual(Integer(Ord(W <> 2)), Integer(Ord(eeAVX512VL in E)));
      end;
end;

procedure TEvexCompareTests.DestinationAndWritemaskAreIndependent;
var Ops: TArray<TX86Operand>; A, B: TBytes;
begin
  Ops := CompareOperands(2, 2, 0, 5);
  Ops[0] := K(0);
  A := TEvexInstructionEncoder.Encode(CompareNames[2], Ops, O(0));
  B := TEvexInstructionEncoder.Encode(CompareNames[2], Ops, O(7));
  Assert.IsFalse(CompareMem(@A[0], @B[0], Length(A)));
  Ops[0] := K(7);
  CheckBytes(TEvexInstructionEncoder.Encode(CompareNames[2], Ops, O(0)), TEvexInstructionEncoder.EncodeForm(CompareFirstForms[2] + 6, Ops, O(0)));
end;

procedure TEvexCompareTests.RejectOperandCounts;
var N: Integer; Ops: TArray<TX86Operand>;
begin
  for N := 0 to High(CompareNames) do
  begin
    Ops := CompareOperands(N, 0, 0);
    Reject(CompareNames[N], [Ops[0], Ops[1]], O);
    Reject(CompareNames[N], [Ops[0], Ops[1], Ops[2], TX86Operand.ImmOp(1), TX86Operand.ImmOp(2)], O);
  end;
end;

procedure TEvexCompareTests.RejectDestinationClass;
var N: Integer; Ops: TArray<TX86Operand>;
begin
  for N := 0 to High(CompareNames) do
  begin
    Ops := CompareOperands(N, 0, 0);
    Ops[0] := V(1, xrw128); Reject(CompareNames[N], Ops, O);
    Ops[0] := G(1); Reject(CompareNames[N], Ops, O);
  end;
end;

procedure TEvexCompareTests.RejectSourceClassesAndWidths;
var N: Integer; Ops: TArray<TX86Operand>;
begin
  for N := 0 to High(CompareNames) do
  begin
    Ops := CompareOperands(N, 0, 0);
    Ops[1] := K(1); Reject(CompareNames[N], Ops, O);
    Ops := CompareOperands(N, 0, 0); Ops[1] := V(2, xrw256); Reject(CompareNames[N], Ops, O);
    Ops := CompareOperands(N, 0, 0); Ops[2] := V(3, xrw256); Reject(CompareNames[N], Ops, O);
    Ops := CompareOperands(N, 0, 0); Ops[2] := G(3); Reject(CompareNames[N], Ops, O);
  end;
end;

procedure TEvexCompareTests.RejectMemorySizesAndPositions;
var N: Integer; Ops: TArray<TX86Operand>;
begin
  for N := 0 to High(CompareNames) do
  begin
    Ops := CompareOperands(N, 0, 1); Ops[2] := M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms256); Reject(CompareNames[N], Ops, O);
    Ops := CompareOperands(N, 0, 2); Ops[2] := M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms16); Reject(CompareNames[N], Ops, O(1, False, True));
  end;
end;

procedure TEvexCompareTests.RejectImmediateRangeClassAndPresence;
var N: Integer; Ops: TArray<TX86Operand>;
begin
  for N := 0 to High(CompareNames) do
  begin
    Ops := CompareOperands(N, 0, 0);
    if CompareHasImmediate[N] then
    begin
      Ops[3] := TX86Operand.ImmOp(256); Reject(CompareNames[N], Ops, O);
      Ops[3] := TX86Operand.ImmOp(-129); Reject(CompareNames[N], Ops, O);
      Ops[3] := V(4, xrw128); Reject(CompareNames[N], Ops, O);
      Reject(CompareNames[N], [Ops[0], Ops[1], Ops[2]], O);
    end
    else Reject(CompareNames[N], [Ops[0], Ops[1], Ops[2], TX86Operand.ImmOp(1)], O);
  end;
end;

procedure TEvexCompareTests.RejectZeroingAndInvalidWritemask;
var N: Integer; Ops: TArray<TX86Operand>;
begin
  for N := 0 to High(CompareNames) do
  begin
    Ops := CompareOperands(N, 0, 0);
    Reject(CompareNames[N], Ops, O(0, True));
    Reject(CompareNames[N], Ops, O(1, True));
    Reject(CompareNames[N], Ops, O(8));
  end;
end;

procedure TEvexCompareTests.RejectBroadcastMismatches;
var N: Integer;
begin
  for N := 0 to High(CompareNames) do
  begin
    Reject(CompareNames[N], CompareOperands(N, 0, 0), O(1, False, True));
    Reject(CompareNames[N], CompareOperands(N, 0, 1), O(1, False, True));
    Reject(CompareNames[N], CompareOperands(N, 0, 2), O(1, False, False));
  end;
end;

procedure TEvexCompareTests.RejectRounding;
var N: Integer;
begin
  for N := 0 to High(CompareNames) do Reject(CompareNames[N], CompareOperands(N, 2, 0), O, erNearest);
end;

procedure TEvexCompareTests.SaeContract;
var N: Integer; Ops: TArray<TX86Operand>;
begin
  for N := 0 to High(CompareNames) do
  begin
    Ops := CompareOperands(N, 2, 0, 7);
    if CompareSupportsSae[N] then
    begin
      Assert.AreEqual(CompareFirstForms[N] + 6, TEvexInstructionEncoder.SelectForm(CompareNames[N], Ops, O, erNone, True));
      Reject(CompareNames[N], CompareOperands(N, 2, 1, 7), O, erNone, True);
      Reject(CompareNames[N], CompareOperands(N, 1, 0, 7), O, erNone, True);
    end
    else Reject(CompareNames[N], Ops, O, erNone, True);
  end;
end;

procedure TEvexCompareTests.RejectCrossForms;
var N, W, Kind, F, Other: Integer; Ops: TArray<TX86Operand>; Raised: Boolean; Opt: TEvexOptions;
begin
  for N := 0 to High(CompareNames) do
    for W := 0 to 2 do
      for Kind := 0 to 2 do
      begin
        F := CompareFirstForms[N] + W * 3 + Kind;
        Ops := CompareOperands(N, W, Kind);
        Opt := O(1, False, Kind = 2);
        for Other := CompareFirstForms[N] to CompareFirstForms[N] + 8 do
          if Other <> F then
          begin
            Raised := False;
            try TEvexInstructionEncoder.EncodeForm(Other, Ops, Opt);
            except on EX86EvexError do Raised := True; end;
            Assert.IsTrue(Raised, 'Cross-form encoding must fail');
          end;
      end;
end;

{$I NativeAsm.Tests.EvexCompare.Golden.inc}

initialization
  TDUnitX.RegisterTestFixture(TEvexCompareTests);

end.
