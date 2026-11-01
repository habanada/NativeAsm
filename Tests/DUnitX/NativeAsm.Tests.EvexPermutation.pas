unit NativeAsm.Tests.EvexPermutation;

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
  TEvexPermutationTests = class
  private
    procedure CheckBytes(const Expected, Actual: array of Byte);
    function Encode(FormIndex: Integer; const Name: string; const Operands: array of TX86Operand;
      const Options: TEvexOptions; Rounding: TEvexRoundingMode = erNone): TBytes;
    procedure Reject(const Name: string; const Operands: array of TX86Operand; const Options: TEvexOptions;
      Rounding: TEvexRoundingMode = erNone; Sae: Boolean = False);
  public
    [Test] procedure InventoryAndStableIds;
    [Test] procedure FeatureTupleAndRoundingMetadata;
    [Test] procedure AllFormsAndDefaultOverload;
    [Test] procedure RejectOperandCounts;
    [Test] procedure RejectWidthAndOperandClasses;
    [Test] procedure RejectMemorySizesAndPositions;
    [Test] procedure RejectMaskAndBroadcastOptions;
    [Test] procedure RejectUnsupportedRounding;
    [Test] procedure RejectStandaloneSae;
    [Test] procedure RejectMalformedRegisters;
    [Test] procedure RejectVsibAndApxAddresses;
    [Test] procedure RejectCrossForms;
    [Test] procedure RejectUnimplementedNeighbors;
    [Test] procedure PermutationAllForms;
    [Test] procedure PermutationRegisterBanks;
    [Test] procedure PermutationMasks;
    [Test] procedure PermutationTupleBoundaries;
    [Test] procedure PermutationAddresses;
    [Test] procedure PermutationAliases;
    [Test] procedure RejectUnsupportedWidthsAndImmediateForms;
  end;

implementation

const
{$I NativeAsm.Tests.EvexPermutation.Data.inc}
  Widths: array[0..2] of TX86RegisterWidth = (xrw128, xrw256, xrw512);
  Lengths: array[0..2] of TDbVectorLength = (dbvl128, dbvl256, dbvl512);
  Sizes: array[0..2] of TX86MemorySize = (xms128, xms256, xms512);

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

function OperandsFor(N, W, Kind: Integer): TArray<TX86Operand>;
var
  Rm: TX86Operand;
  Size: TX86MemorySize;
begin
  Rm := V(31, Widths[W]);
  if Kind <> 0 then
  begin
    Size := Sizes[W];
    if Kind = 2 then
      if (ElementBits[N] = 64) then Size := xms64 else Size := xms32;
    Rm := M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), Size);
  end;
  Result := TArray<TX86Operand>.Create(V(17, Widths[W]), V(18, Widths[W]), Rm);
end;

procedure TEvexPermutationTests.CheckBytes(const Expected, Actual: array of Byte);
var
  I: Integer;
begin
  Assert.AreEqual(Integer(Length(Expected)), Integer(Length(Actual)));
  for I := 0 to High(Expected) do Assert.AreEqual(Byte(Expected[I]), Byte(Actual[I]));
end;

function TEvexPermutationTests.Encode(FormIndex: Integer; const Name: string; const Operands: array of TX86Operand;
  const Options: TEvexOptions; Rounding: TEvexRoundingMode): TBytes;
begin
  Assert.AreEqual(FormIndex, TEvexInstructionEncoder.SelectForm(Name, Operands, Options, Rounding));
  Assert.AreEqual(FormIndex, TEvexInstructionEncoder.SelectForm(UpperCase(Name), Operands, Options, Rounding));
  Result := TEvexInstructionEncoder.Encode(Name, Operands, Options, Rounding);
  CheckBytes(Result, TEvexInstructionEncoder.EncodeForm(FormIndex, Operands, Options, Rounding));
end;

procedure TEvexPermutationTests.Reject(const Name: string; const Operands: array of TX86Operand;
  const Options: TEvexOptions; Rounding: TEvexRoundingMode; Sae: Boolean);
var
  Raised: Boolean;
begin
  Assert.AreEqual(Integer(-1), TEvexInstructionEncoder.SelectForm(Name, Operands, Options, Rounding, Sae));
  Raised := False;
  try
    TEvexInstructionEncoder.Encode(Name, Operands, Options, Rounding, Sae);
  except
    on EX86EvexError do Raised := True;
  end;
  Assert.IsTrue(Raised, 'Expected EX86EvexError');
end;

procedure TEvexPermutationTests.InventoryAndStableIds;
var
  N, W, Kind, F: Integer;
begin
  Assert.AreEqual(Integer(619), TInstructionDb.FormCount);
  Assert.AreEqual(Integer(187), TInstructionDb.MnemonicCount);
  Assert.AreEqual(Integer(2193), TEvexInstructionDb.FormCount);
  Assert.AreEqual(Integer(292), TEvexInstructionDb.MnemonicCount);
  Assert.AreEqual('vaddpd zmm, zmm, zmm', TEvexInstructionDb.SourceSignature(0));
  Assert.AreEqual('vmovdqu64 m512, zmm', TEvexInstructionDb.SourceSignature(209));
  for N := 0 to High(Names) do
  begin
    Assert.AreEqual(Integer(107 + N), TEvexInstructionDb.MnemonicIndexOf(Names[N]));
    if N in [9, 11, 12, 13] then
      Assert.AreEqual(Integer((3 - MinWidths[N]) * 6), TEvexInstructionDb.MnemonicFormCount(107 + N))
    else
      Assert.AreEqual(Integer((3 - MinWidths[N]) * 3), TEvexInstructionDb.MnemonicFormCount(107 + N));
    for W := MinWidths[N] to 2 do
      for Kind := 0 to 2 do
      begin
        F := FirstForms[N] + (W - MinWidths[N]) * 3 + Kind;
        Assert.AreEqual(F, TEvexInstructionDb.MnemonicFormIndex(107 + N, (W - MinWidths[N]) * 3 + Kind));
        Assert.AreEqual(Integer(107 + N), Integer(TEvexInstructionDb.Form(F)^.MnemonicIndex));
      end;
  end;
end;

procedure TEvexPermutationTests.FeatureTupleAndRoundingMetadata;
var
  N, W, Kind, Index, Scale: Integer;
  F: PEvexDbForm;
begin
  for N := 0 to High(Names) do
    for W := MinWidths[N] to 2 do
      for Kind := 0 to 2 do
      begin
        Index := FirstForms[N] + (W - MinWidths[N]) * 3 + Kind;
        F := TEvexInstructionDb.Form(Index);
        Assert.AreEqual(Byte(Opcodes[N]), Byte(F^.Opcode));
        Assert.IsTrue(F^.OpcodeMap = OpcodeMaps[N]);
        Assert.IsTrue(F^.Layout = eolRvm);
        Assert.IsTrue(F^.TupleKind = etkFull);
        Assert.IsTrue(F^.VectorLength = Lengths[W]);
        Assert.IsTrue(F^.RegisterLength = Lengths[W]);
        Assert.IsTrue(F^.RmRegisterLength = Lengths[W]);
        Assert.IsTrue(F^.VsibIndexLength = dbvlNone);
        Assert.IsTrue(F^.VsibIndexSize = xmsUnspecified);
        Assert.IsTrue(F^.RmKind = TEvexRmKind(Kind));
        Assert.IsFalse(F^.SupportsEmbeddedRounding);
        Assert.IsFalse(F^.SupportsSae);
        Assert.IsTrue(F^.RequiresVL = (W < 2));
        if W = 2 then Assert.IsTrue(TEvexInstructionDb.RequiredExtensions(Index) = [eeAVX512F])
        else Assert.IsTrue(TEvexInstructionDb.RequiredExtensions(Index) = [eeAVX512F, eeAVX512VL]);
        if (ElementBits[N] = 64) then
        begin
          Assert.IsTrue(F^.W = dbw1);
          Assert.IsTrue(F^.MandatoryPrefix = Prefixes[N]);
        end
        else
        begin
          Assert.IsTrue(F^.W = dbw0);
          Assert.IsTrue(F^.MandatoryPrefix = Prefixes[N]);
        end;
        Scale := 0;
        if Kind = 0 then Assert.IsTrue(F^.RmSize = xmsUnspecified)
        else if Kind = 1 then
        begin
          Scale := 16 shl W;
          Assert.IsTrue(F^.RmSize = Sizes[W]);
        end
        else if (ElementBits[N] = 64) then
        begin
          Scale := 8;
          Assert.IsTrue(F^.RmSize = xms64);
        end
        else
        begin
          Scale := 4;
          Assert.IsTrue(F^.RmSize = xms32);
        end;
        Assert.AreEqual(Scale, Integer(F^.TupleScale));
      end;
end;

procedure TEvexPermutationTests.AllFormsAndDefaultOverload;
var
  N, W, Kind, F: Integer;
  Ops: TArray<TX86Operand>;
  Options: TEvexOptions;
begin
  for N := 0 to High(Names) do
    for W := MinWidths[N] to 2 do
      for Kind := 0 to 2 do
      begin
        F := FirstForms[N] + (W - MinWidths[N]) * 3 + Kind;
        Ops := OperandsFor(N, W, Kind);
        Options := O(0, False, Kind = 2);
        Assert.AreEqual(F, TEvexInstructionEncoder.SelectForm(Names[N], Ops, Options));
        CheckBytes(TEvexInstructionEncoder.EncodeForm(F, Ops, Options), TEvexInstructionEncoder.Encode(Names[N], Ops, Options));
        if Kind <> 2 then CheckBytes(TEvexInstructionEncoder.Encode(Names[N], Ops), TEvexInstructionEncoder.Encode(Names[N], Ops, Options));
      end;
end;

procedure TEvexPermutationTests.RejectOperandCounts;
var
  N: Integer;
begin
  for N := 0 to High(Names) do
  begin
    Reject(Names[N], [], O);
    Reject(Names[N], [V(0)], O);
    Reject(Names[N], [V(0), V(1)], O);
    Reject(Names[N], [V(0), V(1), V(2), V(3)], O);
  end;
end;

procedure TEvexPermutationTests.RejectWidthAndOperandClasses;
var
  N, W, Slot, Kind: Integer;
  Ops: TArray<TX86Operand>;
  Bad: TX86Operand;
begin
  for N := 0 to High(Names) do
    for W := MinWidths[N] to 2 do
      for Slot := 0 to 2 do
        for Kind := 0 to 4 do
        begin
          Ops := OperandsFor(N, W, 0);
          case Kind of
            0: Bad := V(3, Widths[(W + 1) mod 3]);
            1: Bad := TX86Operand.RegOp(TX86RegisterRef.Gp(3, xrw64));
            2: Bad := TX86Operand.RegOp(TX86RegisterRef.Mask(3));
            3: Bad := TX86Operand.ImmOp(1);
          else Bad := Default(TX86Operand);
          end;
          Ops[Slot] := Bad;
          if not ((N in [9, 11, 12, 13]) and (Slot = 2) and (Kind = 3)) then Reject(Names[N], Ops, O);
        end;
end;

procedure TEvexPermutationTests.RejectMemorySizesAndPositions;
var
  N, W, Kind, Slot: Integer;
  Size: TX86MemorySize;
  Ops: TArray<TX86Operand>;
  Good: TX86MemorySize;
begin
  for N := 0 to High(Names) do
    for W := MinWidths[N] to 2 do
    begin
      for Kind := 1 to 2 do
      begin
        Ops := OperandsFor(N, W, Kind);
        Good := Ops[2].Mem.Size;
        for Size := Low(TX86MemorySize) to High(TX86MemorySize) do
          if Size <> Good then
          begin
            Ops[2].Mem.Size := Size;
            Reject(Names[N], Ops, O(1, False, Kind = 2));
          end;
      end;
      for Slot := 0 to 1 do
      begin
        Ops := OperandsFor(N, W, 0);
        Ops[Slot] := M(TX86Address.BaseDisp(TX86RegisterRef.Gp(0, xrw64)), Sizes[W]);
        Reject(Names[N], Ops, O);
      end;
    end;
end;

procedure TEvexPermutationTests.RejectMaskAndBroadcastOptions;
var
  N, W, Kind: Integer;
  Ops: TArray<TX86Operand>;
begin
  for N := 0 to High(Names) do
    for W := MinWidths[N] to 2 do
      for Kind := 0 to 2 do
      begin
        Ops := OperandsFor(N, W, Kind);
        Reject(Names[N], Ops, O(8, False, Kind = 2));
        Reject(Names[N], Ops, O(0, True, Kind = 2));
        Reject(Names[N], Ops, O(1, False, Kind <> 2));
      end;
end;

procedure TEvexPermutationTests.RejectUnsupportedRounding;
var
  N, W, Kind: Integer;
  R: TEvexRoundingMode;
  Raised: Boolean;
begin
  for N := 0 to High(Names) do
    for W := MinWidths[N] to 2 do
      for Kind := 0 to 2 do
        for R := erNearest to erTruncate do
        begin
          Reject(Names[N], OperandsFor(N, W, Kind), O(1, False, Kind = 2), R);
          Raised := False;
          try TEvexInstructionEncoder.EncodeForm(FirstForms[N] + (W - MinWidths[N]) * 3 + Kind, OperandsFor(N, W, Kind), O(1, False, Kind = 2), R);
          except on EX86EvexError do Raised := True; end;
          Assert.IsTrue(Raised, 'Preselected permutation form must reject rounding');
        end;
end;

procedure TEvexPermutationTests.RejectStandaloneSae;
var
  N, W, Kind: Integer;
  Raised: Boolean;
begin
  for N := 0 to High(Names) do
    for W := MinWidths[N] to 2 do
      for Kind := 0 to 2 do
      begin
        Reject(Names[N], OperandsFor(N, W, Kind), O(1, False, Kind = 2), erNone, True);
        Reject(Names[N], OperandsFor(N, W, Kind), O(1, False, Kind = 2), erNearest, True);
        Raised := False;
        try TEvexInstructionEncoder.EncodeForm(FirstForms[N] + (W - MinWidths[N]) * 3 + Kind, OperandsFor(N, W, Kind), O(1, False, Kind = 2), erNone, True);
        except on EX86EvexError do Raised := True; end;
        Assert.IsTrue(Raised, 'Preselected permutation form must reject SAE');
      end;
end;

procedure TEvexPermutationTests.RejectMalformedRegisters;
var
  N, Slot, Kind: Integer;
  Ops: TArray<TX86Operand>;
begin
  for N := 0 to High(Names) do
    for Slot := 0 to 2 do
      for Kind := 0 to 2 do
      begin
        Ops := OperandsFor(N, 2, 0);
        case Kind of
          0: Ops[Slot].Reg.ID := 32;
          1: Ops[Slot].Reg.Width := xrw64;
          2: Ops[Slot].Reg.Kind := xrkNone;
        end;
        Reject(Names[N], Ops, O);
      end;
end;

procedure TEvexPermutationTests.RejectVsibAndApxAddresses;
var
  N, Kind: Integer;
  Ops: TArray<TX86Operand>;
  A: TX86Address;
begin
  for N := 0 to High(Names) do
    for Kind := 0 to 3 do
    begin
      case Kind of
        0: A := TX86Address.BaseDisp(TX86RegisterRef.Gp(16, xrw64));
        1: A := TX86Address.BaseIndex(TX86RegisterRef.Gp(0, xrw64), TX86RegisterRef.Gp(16, xrw64));
        2: A := TX86Address.BaseIndex(TX86RegisterRef.Gp(0, xrw64), TX86RegisterRef.Vec(1, xrw512), xs4);
      else A := TX86Address.IndexOnly(TX86RegisterRef.Vec(1, xrw512), xs4);
      end;
      Ops := OperandsFor(N, 2, 1);
      Ops[2].Mem.Address := A;
      Reject(Names[N], Ops, O);
    end;
end;

procedure TEvexPermutationTests.RejectCrossForms;
var
  N, W, Kind, F, Other: Integer;
  Ops: TArray<TX86Operand>;
  Raised: Boolean;
begin
  for N := 0 to High(Names) do
    for W := MinWidths[N] to 2 do
      for Kind := 0 to 2 do
      begin
        F := FirstForms[N] + (W - MinWidths[N]) * 3 + Kind;
        Ops := OperandsFor(N, W, Kind);
        for Other := FirstForms[N] to FirstForms[N] + (3 - MinWidths[N]) * 3 - 1 do
          if Other <> F then
          begin
            Raised := False;
            try TEvexInstructionEncoder.EncodeForm(Other, Ops, O(1, False, Kind = 2));
            except on EX86EvexError do Raised := True; end;
            Assert.IsTrue(Raised, 'Cross-form encoding must fail');
          end;
      end;
end;

procedure TEvexPermutationTests.RejectUnimplementedNeighbors;
begin
  Reject('', [V(0), V(1), V(2)], O);
  Reject('unknown', [V(0), V(1), V(2)], O);
  Assert.AreEqual(Integer(2059), Integer(TEvexInstructionEncoder.SelectForm('vpermb', [V(0), V(1), V(2)], O)));
  Assert.AreEqual(Integer(2065), Integer(TEvexInstructionEncoder.SelectForm('vpermi2b', [V(0), V(1), V(2)], O)));
  Assert.AreEqual(Integer(2071), Integer(TEvexInstructionEncoder.SelectForm('vpermt2b', [V(0), V(1), V(2)], O)));
  Reject('vpermb', [V(0), V(1)], O);
  Reject('vpermi2b', [V(0), V(1)], O);
  Reject('vpermt2b', [V(0), V(1)], O);
  Reject('vpermw', [V(0), V(1), V(2)], O);
  Reject('vpermi2w', [V(0), V(1), V(2)], O);
  Reject('vpermt2w', [V(0), V(1), V(2)], O);
  Reject('vpshufhw', [V(0), V(1), V(2)], O);
  Reject('vpshuflw', [V(0), V(1), V(2)], O);
end;

procedure TEvexPermutationTests.RejectUnsupportedWidthsAndImmediateForms;
var N, Kind: Integer;
begin
  for N := 0 to High(Names) do
  begin
    if MinWidths[N] = 1 then
      for Kind := 0 to 2 do Reject(Names[N], OperandsFor(N, 0, Kind), O(1, False, Kind = 2));
    if not (N in [9, 11, 12, 13]) then Reject(Names[N], [V(0), V(1), TX86Operand.ImmOp(1)], O);
  end;
end;

{$I NativeAsm.Tests.EvexPermutation.Golden.inc}

initialization
  TDUnitX.RegisterTestFixture(TEvexPermutationTests);

end.
