unit NativeAsm.Tests.EvexText;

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
  TEvexTextTests = class
  private
    procedure CheckBytes(const Expected, Actual: array of Byte);
    function Encode(FormIndex: Integer; const Name: string; const Operands: array of TX86Operand; const Options: TEvexOptions): TBytes;
    procedure Reject(const Name: string; const Operands: array of TX86Operand; const Options: TEvexOptions; Rounding: TEvexRoundingMode = erNone; Sae: Boolean = False);
  public
    [Test] procedure InventoryAndStableIds;
    [Test] procedure FeatureAndTupleMetadata;
    [Test] procedure RejectWrongOperands;
    [Test] procedure RejectMemoryWidthAndBroadcast;
    [Test] procedure RejectControlOptions;
    [Test] procedure RejectMaskConversionMisuse;
    [Test] procedure TextAllForms;
    [Test] procedure TextRegisterBanks;
    [Test] procedure TextMasks;
    [Test] procedure TextTupleBoundaries;
    [Test] procedure TextAddressing;
    [Test] procedure TextMaskConversions;
  end;

implementation

const
{$I NativeAsm.Tests.EvexText.Data.inc}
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

function O(MaskID: Byte = 0; Zeroing: Boolean = False; Broadcast: Boolean = False): TEvexOptions;
begin
  Result := Default(TEvexOptions);
  Result.MaskID := MaskID;
  Result.Zeroing := Zeroing;
  Result.Broadcast := Broadcast;
end;

function Args(N, W, Kind: Integer): TArray<TX86Operand>;
var Rm: TX86Operand;
begin
  Rm := V(31, Widths[W]);
  if ((N < 2) and (Kind = 1)) or ((N >= 2) and (N < 6) and (Kind = 1)) then Rm := M(Sizes[W]);
  if N < 2 then
    if Kind = 2 then Result := TArray<TX86Operand>.Create(M(Sizes[W]), V(17, Widths[W]))
    else Result := TArray<TX86Operand>.Create(V(17, Widths[W]), Rm)
  else if N < 6 then Result := TArray<TX86Operand>.Create(K(3), V(17, Widths[W]), Rm)
  else if N < 8 then Result := TArray<TX86Operand>.Create(K(3), V(31, Widths[W]))
  else Result := TArray<TX86Operand>.Create(V(17, Widths[W]), K(3));
end;

procedure TEvexTextTests.CheckBytes(const Expected, Actual: array of Byte);
var I: Integer;
begin
  Assert.AreEqual(Integer(Length(Expected)), Integer(Length(Actual)));
  for I := 0 to High(Expected) do Assert.AreEqual(Integer(Expected[I]), Integer(Actual[I]));
end;

function TEvexTextTests.Encode(FormIndex: Integer; const Name: string; const Operands: array of TX86Operand; const Options: TEvexOptions): TBytes;
begin
  Assert.AreEqual(Integer(FormIndex), Integer(TEvexInstructionEncoder.SelectForm(Name, Operands, Options)));
  Assert.AreEqual(Integer(FormIndex), Integer(TEvexInstructionEncoder.SelectForm(UpperCase(Name), Operands, Options)));
  Result := TEvexInstructionEncoder.Encode(Name, Operands, Options);
  CheckBytes(Result, TEvexInstructionEncoder.EncodeForm(FormIndex, Operands, Options));
end;

procedure TEvexTextTests.Reject(const Name: string; const Operands: array of TX86Operand; const Options: TEvexOptions; Rounding: TEvexRoundingMode; Sae: Boolean);
var Raised: Boolean;
begin
  Assert.AreEqual(Integer(-1), Integer(TEvexInstructionEncoder.SelectForm(Name, Operands, Options, Rounding, Sae)));
  Raised := False;
  try TEvexInstructionEncoder.Encode(Name, Operands, Options, Rounding, Sae);
  except on EX86EvexError do Raised := True; end;
  Assert.IsTrue(Raised);
end;

procedure TEvexTextTests.InventoryAndStableIds;
var N, W, Kind, F, Count: Integer;
begin
  Assert.AreEqual(Integer(2001), Integer(TEvexInstructionDb.FormCount));
  Assert.AreEqual(Integer(265), Integer(TEvexInstructionDb.MnemonicCount));
  Assert.AreEqual('vpalignr zmm, zmm, m512, imm8', TEvexInstructionDb.SourceSignature(1946));
  for N := 0 to High(TextNames) do
  begin
    Assert.AreEqual(TextNames[N], TEvexInstructionDb.MnemonicName(TextMnemonicIds[N]));
    Assert.AreEqual(Integer(TextMnemonicIds[N]), Integer(TEvexInstructionDb.MnemonicIndexOf(TextNames[N])));
    if N < 2 then Count := 9 else if N < 6 then Count := 6 else Count := 3;
    Assert.AreEqual(Integer(Count), Integer(TEvexInstructionDb.MnemonicFormCount(TextMnemonicIds[N])));
    for W := 0 to 2 do for Kind := 0 to Count div 3 - 1 do
    begin
      F := TextFirst[N] + W * (Count div 3) + Kind;
      Assert.AreEqual(Integer(F), Integer(TEvexInstructionDb.MnemonicFormIndex(TextMnemonicIds[N], W * (Count div 3) + Kind)));
    end;
  end;
end;

procedure TEvexTextTests.FeatureAndTupleMetadata;
var N, W, Kind, Count, F: Integer; P: PEvexDbForm; E: TEvexExtensions;
begin
  for N := 0 to High(TextNames) do for W := 0 to 2 do
  begin
    if N < 2 then Count := 3 else if N < 6 then Count := 2 else Count := 1;
    for Kind := 0 to Count - 1 do
    begin
      F := TextFirst[N] + W * Count + Kind;
      P := TEvexInstructionDb.Form(F);
      E := TEvexInstructionDb.RequiredExtensions(F);
      Assert.IsTrue(eeAVX512BW in E);
      Assert.AreEqual(Integer(Ord(W < 2)), Integer(Ord(eeAVX512VL in E)));
      Assert.IsTrue(P^.VectorLength = Lengths[W]);
      Assert.IsFalse(P^.SupportsSae);
      Assert.IsFalse(P^.SupportsEmbeddedRounding);
      if N < 2 then
      begin
        Assert.IsTrue(P^.TupleKind = etkFullMem);
        if Kind = 0 then Assert.AreEqual(Integer(0), Integer(P^.TupleScale))
        else Assert.AreEqual(Integer(16 shl W), Integer(P^.TupleScale));
        if Kind = 2 then Assert.IsTrue(P^.Layout = eolMr) else Assert.IsTrue(P^.Layout = eolRm);
      end
      else if N < 6 then
      begin
        Assert.IsTrue(P^.Layout = eolKvm);
        Assert.IsTrue(P^.TupleKind = etkFull);
        if Kind = 0 then Assert.AreEqual(Integer(0), Integer(P^.TupleScale))
        else Assert.AreEqual(Integer(16 shl W), Integer(P^.TupleScale));
      end
      else
      begin
        Assert.IsTrue(P^.RmKind = ermRegister);
        Assert.AreEqual(Integer(0), Integer(P^.TupleScale));
        if N < 8 then Assert.IsTrue(P^.Layout = eolKrm) else Assert.IsTrue(P^.Layout = eolM2v);
      end;
    end;
  end;
end;

procedure TEvexTextTests.RejectWrongOperands;
var N, W, Kind: Integer; A: TArray<TX86Operand>;
begin
  for N := 0 to High(TextNames) do for W := 0 to 2 do
  begin
    if N < 2 then Kind := 2 else Kind := 0;
    A := Args(N, W, Kind);
    Reject(TextNames[N], [A[0]], O);
    A := Args(N, W, 0);
    if N < 2 then A[1] := V(31, Widths[(W + 1) mod 3]);
    if (N >= 2) and (N < 6) then A[1] := V(17, Widths[(W + 1) mod 3]);
    if N < 8 then
    begin
      if N >= 6 then A[1] := K(1);
    end
    else A[1] := V(17, Widths[W]);
    Reject(TextNames[N], A, O);
  end;
end;

procedure TEvexTextTests.RejectMemoryWidthAndBroadcast;
var N, W: Integer; A: TArray<TX86Operand>;
begin
  for N := 0 to 5 do for W := 0 to 2 do
  begin
    A := Args(N, W, 1);
    if N < 2 then A[1] := M(Sizes[(W + 1) mod 3]) else A[2] := M(Sizes[(W + 1) mod 3]);
    Reject(TextNames[N], A, O);
    Reject(TextNames[N], Args(N, W, 1), O(1, False, True));
  end;
end;

procedure TEvexTextTests.RejectControlOptions;
var N, W: Integer;
begin
  for N := 0 to High(TextNames) do for W := 0 to 2 do
  begin
    Reject(TextNames[N], Args(N, W, 0), O(8));
    Reject(TextNames[N], Args(N, W, 0), O, erNearest);
    Reject(TextNames[N], Args(N, W, 0), O, erNone, True);
    if N >= 2 then Reject(TextNames[N], Args(N, W, 0), O(1, True));
    if N < 2 then Reject(TextNames[N], Args(N, W, 2), O(1, True));
  end;
end;

procedure TEvexTextTests.RejectMaskConversionMisuse;
var N, W: Integer;
begin
  for N := 6 to 9 do for W := 0 to 2 do
  begin
    Reject(TextNames[N], Args(N, W, 0), O(1));
    Reject(TextNames[N], Args(N, W, 0), O(0, True));
    Reject(TextNames[N], Args(N, W, 0), O(0, False, True));
    if N < 8 then Reject(TextNames[N], [K(2), M(Sizes[W])], O)
    else Reject(TextNames[N], [V(2, Widths[W]), M(Sizes[W])], O);
  end;
end;

{$I NativeAsm.Tests.EvexText.Golden.inc}

initialization
  TDUnitX.RegisterTestFixture(TEvexTextTests);

end.
