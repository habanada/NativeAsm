unit NativeAsm.Tests.EvexDqConvert;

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
  TEvexDqConvertTests = class
  private
    procedure CheckBytes(const Expected, Actual: array of Byte);
    function Encode(FormIndex: Integer; const Name: string; const Operands: array of TX86Operand; const Options: TEvexOptions; Rounding: TEvexRoundingMode = erNone; Sae: Boolean = False): TBytes;
    procedure Reject(const Name: string; const Operands: array of TX86Operand; const Options: TEvexOptions; Rounding: TEvexRoundingMode = erNone; Sae: Boolean = False);
  public
    [Test] procedure InventoryAndStableIds;
    [Test] procedure DqConvertFeatureMetadata;
    [Test] procedure ConversionMetadata;
    [Test] procedure BroadcastVectorLengthHints;
    [Test] procedure RejectOperandCounts;
    [Test] procedure RejectWidthsAndClasses;
    [Test] procedure RejectMemorySizes;
    [Test] procedure RejectOptions;
    [Test] procedure DqConvertAllForms;
    [Test] procedure DqConvertRegisterBanks;
    [Test] procedure DqConvertMasks;
    [Test] procedure DqConvertBoundaries;
    [Test] procedure DqConvertAddresses;
    [Test] procedure DqConvertAliases;
    [Test] procedure DqConvertControls;
  end;

implementation

const
{$I NativeAsm.Tests.EvexDqConvert.Data.inc}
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

function WidthBits(Width: TX86RegisterWidth): Integer;
begin
  case Width of
    xrw128: Result := 128;
    xrw256: Result := 256;
    xrw512: Result := 512;
  else
    Result := 0;
  end;
end;

function WidthFromBits(Bits: Integer): TX86RegisterWidth;
begin
  case Bits of
    128: Result := xrw128;
    256: Result := xrw256;
    512: Result := xrw512;
  else
    raise EArgumentOutOfRangeException.Create('Vector width');
  end;
end;

function LengthFromBits(Bits: Integer): TDbVectorLength;
begin
  case Bits of
    128: Result := dbvl128;
    256: Result := dbvl256;
    512: Result := dbvl512;
  else
    raise EArgumentOutOfRangeException.Create('Vector length');
  end;
end;

function SizeFromBits(Bits: Integer): TX86MemorySize;
begin
  case Bits of
    32: Result := xms32;
    64: Result := xms64;
    128: Result := xms128;
    256: Result := xms256;
    512: Result := xms512;
  else
    raise EArgumentOutOfRangeException.Create('Memory width');
  end;
end;

procedure ConvertWidths(N, W: Integer; out DestBits, SourceBits, MemoryBits: Integer);
var Bits: Integer;
begin
  Bits := 128 shl W;
  case DqConvertShape[N] of
    1:
      begin DestBits := Bits; SourceBits := Bits div 2; if SourceBits < 128 then SourceBits := 128; MemoryBits := Bits div 2; end;
    2:
      begin DestBits := Bits div 2; if DestBits < 128 then DestBits := 128; SourceBits := Bits; MemoryBits := Bits; end;
  else
    DestBits := Bits; SourceBits := Bits; MemoryBits := Bits;
  end;
end;

function ConvertOps(N, W, Kind: Integer): TArray<TX86Operand>;
var DestBits, SourceBits, MemoryBits: Integer; Source: TX86Operand;
begin
  ConvertWidths(N, W, DestBits, SourceBits, MemoryBits);
  Source := V(31, WidthFromBits(SourceBits));
  if Kind = 1 then Source := M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), SizeFromBits(MemoryBits))
  else if Kind = 2 then Source := M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), SizeFromBits(DqConvertElementBits[N]));
  Result := TArray<TX86Operand>.Create(V(17, WidthFromBits(DestBits)), Source);
end;

procedure TEvexDqConvertTests.CheckBytes(const Expected, Actual: array of Byte);
var I: Integer;
begin
  Assert.AreEqual(Integer(Length(Expected)), Integer(Length(Actual)));
  for I := 0 to High(Expected) do Assert.AreEqual(Integer(Expected[I]), Integer(Actual[I]));
end;

function TEvexDqConvertTests.Encode(FormIndex: Integer; const Name: string; const Operands: array of TX86Operand; const Options: TEvexOptions; Rounding: TEvexRoundingMode; Sae: Boolean): TBytes;
var Hint: TEvexVectorLengthHint;
begin
  case TEvexInstructionDb.Form(FormIndex)^.VectorLength of
    dbvl128: Hint := evlh128;
    dbvl256: Hint := evlh256;
    dbvl512: Hint := evlh512;
  else
    Hint := evlhAuto;
  end;
  Assert.AreEqual(FormIndex, TEvexInstructionEncoder.SelectForm(Name, Operands, Options, Rounding, Sae, Hint));
  Assert.AreEqual(FormIndex, TEvexInstructionEncoder.SelectForm(UpperCase(Name), Operands, Options, Rounding, Sae, Hint));
  Result := TEvexInstructionEncoder.Encode(Name, Operands, Options, Rounding, Sae, Hint);
  CheckBytes(Result, TEvexInstructionEncoder.EncodeForm(FormIndex, Operands, Options, Rounding, Sae));
end;

procedure TEvexDqConvertTests.Reject(const Name: string; const Operands: array of TX86Operand; const Options: TEvexOptions; Rounding: TEvexRoundingMode; Sae: Boolean);
var Raised: Boolean;
begin
  Assert.AreEqual(-1, TEvexInstructionEncoder.SelectForm(Name, Operands, Options, Rounding, Sae));
  Raised := False;
  try TEvexInstructionEncoder.Encode(Name, Operands, Options, Rounding, Sae);
  except on EX86EvexError do Raised := True; end;
  Assert.IsTrue(Raised, 'Invalid AVX-512DQ conversion form must fail');
end;

procedure TEvexDqConvertTests.InventoryAndStableIds;
var N, W, Kind, F: Integer;
begin
  Assert.AreEqual(Integer(1845), Integer(TEvexInstructionDb.FormCount));
  Assert.AreEqual(Integer(238), Integer(TEvexInstructionDb.MnemonicCount));
  Assert.AreEqual('vextracti32x8 m256, zmm, imm8', TEvexInstructionDb.SourceSignature(1514));
  for N := 0 to High(DqConvertNames) do
  begin
    Assert.AreEqual(DqConvertNames[N], TEvexInstructionDb.MnemonicName(DqConvertMnemonicIds[N]));
    Assert.AreEqual(Integer(DqConvertMnemonicIds[N]), Integer(TEvexInstructionDb.MnemonicIndexOf(DqConvertNames[N])));
    Assert.AreEqual(Integer(9), Integer(TEvexInstructionDb.MnemonicFormCount(DqConvertMnemonicIds[N])));
    for W := 0 to 2 do for Kind := 0 to 2 do
    begin
      F := DqConvertFirstForms[N] + W * 3 + Kind;
      Assert.AreEqual(F, TEvexInstructionDb.MnemonicFormIndex(DqConvertMnemonicIds[N], W * 3 + Kind));
    end;
  end;
end;

procedure TEvexDqConvertTests.DqConvertFeatureMetadata;
var F: Integer; P: PEvexDbForm; E: TEvexExtensions;
begin
  for F := 1515 to 1622 do
  begin
    P := TEvexInstructionDb.Form(F);
    E := TEvexInstructionDb.RequiredExtensions(F);
    Assert.IsTrue(P^.Extension = eeAVX512DQ);
    Assert.IsTrue(eeAVX512DQ in E);
    Assert.IsFalse(eeAVX512F in E);
    Assert.AreEqual(Integer(Ord(P^.RequiresVL)), Integer(Ord(eeAVX512VL in E)));
  end;
end;

procedure TEvexDqConvertTests.ConversionMetadata;
var N, W, Kind, F, DestBits, SourceBits, MemoryBits, Scale: Integer; P: PEvexDbForm;
begin
  for N := 0 to High(DqConvertNames) do for W := 0 to 2 do for Kind := 0 to 2 do
  begin
    F := DqConvertFirstForms[N] + W * 3 + Kind;
    P := TEvexInstructionDb.Form(F);
    ConvertWidths(N, W, DestBits, SourceBits, MemoryBits);
    Assert.IsTrue(P^.Layout = eolRm);
    Assert.IsTrue(P^.VectorLength = Lengths[W]);
    Assert.AreEqual(DestBits, WidthBits(WidthFromBits(DestBits)));
    Assert.IsTrue(P^.RegisterLength = LengthFromBits(DestBits));
    Assert.IsTrue(P^.RmRegisterLength = LengthFromBits(SourceBits));
    Assert.AreEqual(Integer(Kind), Integer(Ord(P^.RmKind)));
    Assert.AreEqual(Integer(Ord(W < 2)), Integer(Ord(P^.RequiresVL)));
    Scale := 0;
    if Kind = 1 then Scale := MemoryBits div 8 else if Kind = 2 then Scale := DqConvertElementBits[N] div 8;
    Assert.AreEqual(Scale, Integer(P^.TupleScale));
    if DqConvertShape[N] = 1 then Assert.IsTrue(P^.TupleKind = etkHalf) else Assert.IsTrue(P^.TupleKind = etkFull);
    Assert.AreEqual(Integer(Ord(DqConvertUsesEr[N] and (W = 2) and (Kind = 0))), Integer(Ord(P^.SupportsEmbeddedRounding)));
    Assert.AreEqual(Integer(Ord((not DqConvertUsesEr[N]) and (W = 2) and (Kind = 0))), Integer(Ord(P^.SupportsSae)));
  end;
end;

procedure TEvexDqConvertTests.BroadcastVectorLengthHints;
var Ops: TArray<TX86Operand>; Options: TEvexOptions;
begin
  Ops := ConvertOps(1, 0, 2);
  Options := O(1, False, True);
  Assert.AreEqual(-1, TEvexInstructionEncoder.SelectForm('vcvtqq2ps', Ops, Options));
  Assert.AreEqual(Integer(1526), TEvexInstructionEncoder.SelectForm('vcvtqq2ps', Ops, Options, erNone, False, evlh128));
  Assert.AreEqual(Integer(1529), TEvexInstructionEncoder.SelectForm('vcvtqq2ps', Ops, Options, erNone, False, evlh256));
  Assert.AreEqual(-1, TEvexInstructionEncoder.SelectForm('vcvtqq2ps', Ops, Options, erNone, False, evlh512));
  Ops := ConvertOps(1, 2, 2);
  Assert.AreEqual(Integer(1532), TEvexInstructionEncoder.SelectForm('vcvtqq2ps', Ops, Options));
end;

procedure TEvexDqConvertTests.RejectOperandCounts;
var N: Integer;
begin
  for N := 0 to High(DqConvertNames) do
  begin
    Reject(DqConvertNames[N], [], O);
    Reject(DqConvertNames[N], [V(0, xrw512)], O);
    Reject(DqConvertNames[N], [V(0, xrw512), V(1, xrw512), V(2, xrw512)], O);
  end;
end;

procedure TEvexDqConvertTests.RejectWidthsAndClasses;
var N, W, DestBits, SourceBits, MemoryBits: Integer; Ops: TArray<TX86Operand>;
begin
  for N := 0 to High(DqConvertNames) do for W := 0 to 2 do
  begin
    ConvertWidths(N, W, DestBits, SourceBits, MemoryBits);
    Ops := ConvertOps(N, W, 0);
    case DqConvertShape[N] of
      1: if SourceBits = 128 then Ops[0] := V(3, xrw512) else Ops[0] := V(3, xrw128);
      2: Ops[0] := V(3, xrw512);
    else
      if DestBits = 128 then Ops[0] := V(3, xrw256) else Ops[0] := V(3, xrw128);
    end;
    Reject(DqConvertNames[N], Ops, O);
    Ops := ConvertOps(N, W, 0);
    case DqConvertShape[N] of
      1: if DestBits = 512 then Ops[1] := V(3, xrw128) else Ops[1] := V(3, xrw512);
      2: if DestBits = 128 then Ops[1] := V(3, xrw512) else Ops[1] := V(3, xrw128);
    else
      if SourceBits = 128 then Ops[1] := V(3, xrw256) else Ops[1] := V(3, xrw128);
    end;
    Reject(DqConvertNames[N], Ops, O);
    Ops := ConvertOps(N, W, 0); Ops[1] := TX86Operand.RegOp(TX86RegisterRef.Gp(3, xrw64)); Reject(DqConvertNames[N], Ops, O);
    Ops := ConvertOps(N, W, 0); Ops[1] := TX86Operand.RegOp(TX86RegisterRef.Mask(3)); Reject(DqConvertNames[N], Ops, O);
  end;
end;

procedure TEvexDqConvertTests.RejectMemorySizes;
var N, W, Kind: Integer; Ops: TArray<TX86Operand>;
begin
  for N := 0 to High(DqConvertNames) do for W := 0 to 2 do for Kind := 1 to 2 do
  begin
    Ops := ConvertOps(N, W, Kind);
    Ops[1] := M(Ops[1].Mem.Address, xms16);
    Reject(DqConvertNames[N], Ops, O(1, False, Kind = 2));
  end;
end;

procedure TEvexDqConvertTests.RejectOptions;
var N, W, Kind: Integer; Ops: TArray<TX86Operand>;
begin
  for N := 0 to High(DqConvertNames) do for W := 0 to 2 do for Kind := 0 to 2 do
  begin
    Ops := ConvertOps(N, W, Kind);
    Reject(DqConvertNames[N], Ops, O(0, True, Kind = 2));
    Reject(DqConvertNames[N], Ops, O(8, False, Kind = 2));
    Reject(DqConvertNames[N], Ops, O(1, False, Kind <> 2));
    if (W < 2) or (Kind <> 0) then
    begin
      Reject(DqConvertNames[N], Ops, O(1, False, Kind = 2), erNearest);
      Reject(DqConvertNames[N], Ops, O(1, False, Kind = 2), erNone, True);
    end
    else if DqConvertUsesEr[N] then Reject(DqConvertNames[N], Ops, O, erNone, True)
    else Reject(DqConvertNames[N], Ops, O, erNearest);
  end;
end;

{$I NativeAsm.Tests.EvexDqConvert.Golden.inc}

initialization
  TDUnitX.RegisterTestFixture(TEvexDqConvertTests);

end.
