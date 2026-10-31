unit NativeAsm.Tests.EvexInteger;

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
  TEvexIntegerTests = class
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
    [Test] procedure RejectUnknownAndScalarNames;
    [Test] procedure RegisterBytes;
    [Test] procedure MemoryBytes;
    [Test] procedure BroadcastBytes;
    [Test] procedure FullTupleBoundaries;
    [Test] procedure HighRegisterBytes;
    [Test] procedure MaskBytes;
    [Test] procedure BroadcastTupleBoundaries;
    [Test] procedure AddressBytes;
    [Test] procedure AliasBytes;
    [Test] procedure FamilyAllForms;
    [Test] procedure FamilyRegisterBanks;
    [Test] procedure FamilyMasks;
    [Test] procedure FamilyTupleBoundaries;
    [Test] procedure FamilyAddresses;
    [Test] procedure FamilyAliases;
  end;

implementation

const
{$I NativeAsm.Tests.EvexInteger.Data.inc}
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

procedure TEvexIntegerTests.CheckBytes(const Expected, Actual: array of Byte);
var
  I: Integer;
begin
  Assert.AreEqual(Integer(Length(Expected)), Integer(Length(Actual)));
  for I := 0 to High(Expected) do Assert.AreEqual(Byte(Expected[I]), Byte(Actual[I]));
end;

function TEvexIntegerTests.Encode(FormIndex: Integer; const Name: string; const Operands: array of TX86Operand;
  const Options: TEvexOptions; Rounding: TEvexRoundingMode): TBytes;
begin
  Assert.AreEqual(FormIndex, TEvexInstructionEncoder.SelectForm(Name, Operands, Options, Rounding));
  Assert.AreEqual(FormIndex, TEvexInstructionEncoder.SelectForm(UpperCase(Name), Operands, Options, Rounding));
  Result := TEvexInstructionEncoder.Encode(Name, Operands, Options, Rounding);
  CheckBytes(Result, TEvexInstructionEncoder.EncodeForm(FormIndex, Operands, Options, Rounding));
end;

procedure TEvexIntegerTests.Reject(const Name: string; const Operands: array of TX86Operand;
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

procedure TEvexIntegerTests.InventoryAndStableIds;
var
  N, W, Kind, F: Integer;
begin
  Assert.AreEqual(Integer(619), TInstructionDb.FormCount);
  Assert.AreEqual(Integer(187), TInstructionDb.MnemonicCount);
  Assert.AreEqual(Integer(1755), TEvexInstructionDb.FormCount);
  Assert.AreEqual(Integer(223), TEvexInstructionDb.MnemonicCount);
  Assert.AreEqual('vaddpd zmm, zmm, zmm', TEvexInstructionDb.SourceSignature(0));
  Assert.AreEqual('vmovdqu64 m512, zmm', TEvexInstructionDb.SourceSignature(209));
  for N := 0 to High(Names) do
  begin
    Assert.AreEqual(Integer(40 + N), TEvexInstructionDb.MnemonicIndexOf(Names[N]));
    Assert.AreEqual(Integer(9), TEvexInstructionDb.MnemonicFormCount(40 + N));
    for W := 0 to 2 do
      for Kind := 0 to 2 do
      begin
        F := 264 + N * 9 + W * 3 + Kind;
        Assert.AreEqual(F, TEvexInstructionDb.MnemonicFormIndex(40 + N, W * 3 + Kind));
        Assert.AreEqual(Integer(40 + N), Integer(TEvexInstructionDb.Form(F)^.MnemonicIndex));
      end;
  end;
end;

procedure TEvexIntegerTests.FeatureTupleAndRoundingMetadata;
var
  N, W, Kind, Index, Scale: Integer;
  F: PEvexDbForm;
begin
  for N := 0 to High(Names) do
    for W := 0 to 2 do
      for Kind := 0 to 2 do
      begin
        Index := 264 + N * 9 + W * 3 + Kind;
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
          Assert.IsTrue(F^.MandatoryPrefix = mp66);
        end
        else
        begin
          Assert.IsTrue(F^.W = dbw0);
          Assert.IsTrue(F^.MandatoryPrefix = mp66);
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

procedure TEvexIntegerTests.AllFormsAndDefaultOverload;
var
  N, W, Kind, F: Integer;
  Ops: TArray<TX86Operand>;
  Options: TEvexOptions;
begin
  for N := 0 to High(Names) do
    for W := 0 to 2 do
      for Kind := 0 to 2 do
      begin
        F := 264 + N * 9 + W * 3 + Kind;
        Ops := OperandsFor(N, W, Kind);
        Options := O(0, False, Kind = 2);
        Assert.AreEqual(F, TEvexInstructionEncoder.SelectForm(Names[N], Ops, Options));
        CheckBytes(TEvexInstructionEncoder.EncodeForm(F, Ops, Options), TEvexInstructionEncoder.Encode(Names[N], Ops, Options));
        if Kind <> 2 then CheckBytes(TEvexInstructionEncoder.Encode(Names[N], Ops), TEvexInstructionEncoder.Encode(Names[N], Ops, Options));
      end;
end;

procedure TEvexIntegerTests.RejectOperandCounts;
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

procedure TEvexIntegerTests.RejectWidthAndOperandClasses;
var
  N, W, Slot, Kind: Integer;
  Ops: TArray<TX86Operand>;
  Bad: TX86Operand;
begin
  for N := 0 to High(Names) do
    for W := 0 to 2 do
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
          Reject(Names[N], Ops, O);
        end;
end;

procedure TEvexIntegerTests.RejectMemorySizesAndPositions;
var
  N, W, Kind, Slot: Integer;
  Size: TX86MemorySize;
  Ops: TArray<TX86Operand>;
  Good: TX86MemorySize;
begin
  for N := 0 to High(Names) do
    for W := 0 to 2 do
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

procedure TEvexIntegerTests.RejectMaskAndBroadcastOptions;
var
  N, W, Kind: Integer;
  Ops: TArray<TX86Operand>;
begin
  for N := 0 to High(Names) do
    for W := 0 to 2 do
      for Kind := 0 to 2 do
      begin
        Ops := OperandsFor(N, W, Kind);
        Reject(Names[N], Ops, O(8, False, Kind = 2));
        Reject(Names[N], Ops, O(0, True, Kind = 2));
        Reject(Names[N], Ops, O(1, False, Kind <> 2));
      end;
end;

procedure TEvexIntegerTests.RejectUnsupportedRounding;
var
  N, W, Kind: Integer;
  R: TEvexRoundingMode;
  Raised: Boolean;
begin
  for N := 0 to High(Names) do
    for W := 0 to 2 do
      for Kind := 0 to 2 do
        for R := erNearest to erTruncate do
        begin
          Reject(Names[N], OperandsFor(N, W, Kind), O(1, False, Kind = 2), R);
          Raised := False;
          try TEvexInstructionEncoder.EncodeForm(264 + N * 9 + W * 3 + Kind, OperandsFor(N, W, Kind), O(1, False, Kind = 2), R);
          except on EX86EvexError do Raised := True; end;
          Assert.IsTrue(Raised, 'Preselected integer form must reject rounding');
        end;
end;

procedure TEvexIntegerTests.RejectStandaloneSae;
var
  N, W, Kind: Integer;
  Raised: Boolean;
begin
  for N := 0 to High(Names) do
    for W := 0 to 2 do
      for Kind := 0 to 2 do
      begin
        Reject(Names[N], OperandsFor(N, W, Kind), O(1, False, Kind = 2), erNone, True);
        Reject(Names[N], OperandsFor(N, W, Kind), O(1, False, Kind = 2), erNearest, True);
        Raised := False;
        try TEvexInstructionEncoder.EncodeForm(264 + N * 9 + W * 3 + Kind, OperandsFor(N, W, Kind), O(1, False, Kind = 2), erNone, True);
        except on EX86EvexError do Raised := True; end;
        Assert.IsTrue(Raised, 'Preselected integer form must reject SAE');
      end;
end;

procedure TEvexIntegerTests.RejectMalformedRegisters;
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

procedure TEvexIntegerTests.RejectVsibAndApxAddresses;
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

procedure TEvexIntegerTests.RejectCrossForms;
var
  N, W, Kind, F, Other: Integer;
  Ops: TArray<TX86Operand>;
  Raised: Boolean;
begin
  for N := 0 to High(Names) do
    for W := 0 to 2 do
      for Kind := 0 to 2 do
      begin
        F := 264 + N * 9 + W * 3 + Kind;
        Ops := OperandsFor(N, W, Kind);
        for Other := 264 + N * 9 to 272 + N * 9 do
          if Other <> F then
          begin
            Raised := False;
            try TEvexInstructionEncoder.EncodeForm(Other, Ops, O(1, False, Kind = 2));
            except on EX86EvexError do Raised := True; end;
            Assert.IsTrue(Raised, 'Cross-form encoding must fail');
          end;
      end;
end;

procedure TEvexIntegerTests.RejectUnknownAndScalarNames;
begin
  Reject('', [V(0), V(1), V(2)], O);
  Reject('unknown', [V(0), V(1), V(2)], O);
  Reject('vpmaddubsw', [V(0, xrw128), V(1, xrw128), V(2, xrw128)], O);
  Reject('vpsadbw', [V(0, xrw128), V(1, xrw128), V(2, xrw128)], O);
  Reject('vpmulhw', [V(0), V(1), V(2)], O);
  Reject('vpmullw', [V(0), V(1), V(2)], O);
  Reject('vpmulhrsw', [V(0), V(1), V(2)], O);
  Reject('vpsllvw', [V(0), V(1), V(2)], O);
  Reject('vprold', [V(0), V(1), V(2)], O);
  Reject('vpternlogd', [V(0), V(1), V(2)], O);
end;

procedure TEvexIntegerTests.RegisterBytes;
begin
  CheckBytes([$62, $F1, $75, $08, $FE, $C2], Encode(264, 'vpaddd', [V(0, xrw128), V(1, xrw128), V(2, xrw128)], O(0, False, False), erNone));
  CheckBytes([$62, $F1, $75, $8B, $FE, $C2], Encode(264, 'vpaddd', [V(0, xrw128), V(1, xrw128), V(2, xrw128)], O(3, True, False), erNone));
  CheckBytes([$62, $F1, $75, $28, $FE, $C2], Encode(267, 'vpaddd', [V(0, xrw256), V(1, xrw256), V(2, xrw256)], O(0, False, False), erNone));
  CheckBytes([$62, $F1, $75, $AB, $FE, $C2], Encode(267, 'vpaddd', [V(0, xrw256), V(1, xrw256), V(2, xrw256)], O(3, True, False), erNone));
  CheckBytes([$62, $F1, $75, $48, $FE, $C2], Encode(270, 'vpaddd', [V(0, xrw512), V(1, xrw512), V(2, xrw512)], O(0, False, False), erNone));
  CheckBytes([$62, $F1, $75, $CB, $FE, $C2], Encode(270, 'vpaddd', [V(0, xrw512), V(1, xrw512), V(2, xrw512)], O(3, True, False), erNone));
  CheckBytes([$62, $F1, $F5, $08, $D4, $C2], Encode(273, 'vpaddq', [V(0, xrw128), V(1, xrw128), V(2, xrw128)], O(0, False, False), erNone));
  CheckBytes([$62, $F1, $F5, $8B, $D4, $C2], Encode(273, 'vpaddq', [V(0, xrw128), V(1, xrw128), V(2, xrw128)], O(3, True, False), erNone));
  CheckBytes([$62, $F1, $F5, $28, $D4, $C2], Encode(276, 'vpaddq', [V(0, xrw256), V(1, xrw256), V(2, xrw256)], O(0, False, False), erNone));
  CheckBytes([$62, $F1, $F5, $AB, $D4, $C2], Encode(276, 'vpaddq', [V(0, xrw256), V(1, xrw256), V(2, xrw256)], O(3, True, False), erNone));
  CheckBytes([$62, $F1, $F5, $48, $D4, $C2], Encode(279, 'vpaddq', [V(0, xrw512), V(1, xrw512), V(2, xrw512)], O(0, False, False), erNone));
  CheckBytes([$62, $F1, $F5, $CB, $D4, $C2], Encode(279, 'vpaddq', [V(0, xrw512), V(1, xrw512), V(2, xrw512)], O(3, True, False), erNone));
  CheckBytes([$62, $F1, $75, $08, $FA, $C2], Encode(282, 'vpsubd', [V(0, xrw128), V(1, xrw128), V(2, xrw128)], O(0, False, False), erNone));
  CheckBytes([$62, $F1, $75, $8B, $FA, $C2], Encode(282, 'vpsubd', [V(0, xrw128), V(1, xrw128), V(2, xrw128)], O(3, True, False), erNone));
  CheckBytes([$62, $F1, $75, $28, $FA, $C2], Encode(285, 'vpsubd', [V(0, xrw256), V(1, xrw256), V(2, xrw256)], O(0, False, False), erNone));
  CheckBytes([$62, $F1, $75, $AB, $FA, $C2], Encode(285, 'vpsubd', [V(0, xrw256), V(1, xrw256), V(2, xrw256)], O(3, True, False), erNone));
  CheckBytes([$62, $F1, $75, $48, $FA, $C2], Encode(288, 'vpsubd', [V(0, xrw512), V(1, xrw512), V(2, xrw512)], O(0, False, False), erNone));
  CheckBytes([$62, $F1, $75, $CB, $FA, $C2], Encode(288, 'vpsubd', [V(0, xrw512), V(1, xrw512), V(2, xrw512)], O(3, True, False), erNone));
  CheckBytes([$62, $F1, $F5, $08, $FB, $C2], Encode(291, 'vpsubq', [V(0, xrw128), V(1, xrw128), V(2, xrw128)], O(0, False, False), erNone));
  CheckBytes([$62, $F1, $F5, $8B, $FB, $C2], Encode(291, 'vpsubq', [V(0, xrw128), V(1, xrw128), V(2, xrw128)], O(3, True, False), erNone));
  CheckBytes([$62, $F1, $F5, $28, $FB, $C2], Encode(294, 'vpsubq', [V(0, xrw256), V(1, xrw256), V(2, xrw256)], O(0, False, False), erNone));
  CheckBytes([$62, $F1, $F5, $AB, $FB, $C2], Encode(294, 'vpsubq', [V(0, xrw256), V(1, xrw256), V(2, xrw256)], O(3, True, False), erNone));
  CheckBytes([$62, $F1, $F5, $48, $FB, $C2], Encode(297, 'vpsubq', [V(0, xrw512), V(1, xrw512), V(2, xrw512)], O(0, False, False), erNone));
  CheckBytes([$62, $F1, $F5, $CB, $FB, $C2], Encode(297, 'vpsubq', [V(0, xrw512), V(1, xrw512), V(2, xrw512)], O(3, True, False), erNone));
end;

procedure TEvexIntegerTests.MemoryBytes;
begin
  CheckBytes([$62, $81, $6D, $00, $FE, $4C, $A5, $01], Encode(265, 'vpaddd', [V(17, xrw128), V(18, xrw128), M(TX86Address.BaseIndex(TX86RegisterRef.Gp(13, xrw64), TX86RegisterRef.Gp(12, xrw64), xs4, 16, xas64), xms128)], O(0, False, False), erNone));
  CheckBytes([$62, $81, $6D, $83, $FE, $4C, $A5, $01], Encode(265, 'vpaddd', [V(17, xrw128), V(18, xrw128), M(TX86Address.BaseIndex(TX86RegisterRef.Gp(13, xrw64), TX86RegisterRef.Gp(12, xrw64), xs4, 16, xas64), xms128)], O(3, True, False), erNone));
  CheckBytes([$62, $81, $6D, $20, $FE, $4C, $A5, $01], Encode(268, 'vpaddd', [V(17, xrw256), V(18, xrw256), M(TX86Address.BaseIndex(TX86RegisterRef.Gp(13, xrw64), TX86RegisterRef.Gp(12, xrw64), xs4, 32, xas64), xms256)], O(0, False, False), erNone));
  CheckBytes([$62, $81, $6D, $A3, $FE, $4C, $A5, $01], Encode(268, 'vpaddd', [V(17, xrw256), V(18, xrw256), M(TX86Address.BaseIndex(TX86RegisterRef.Gp(13, xrw64), TX86RegisterRef.Gp(12, xrw64), xs4, 32, xas64), xms256)], O(3, True, False), erNone));
  CheckBytes([$62, $81, $6D, $40, $FE, $4C, $A5, $01], Encode(271, 'vpaddd', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseIndex(TX86RegisterRef.Gp(13, xrw64), TX86RegisterRef.Gp(12, xrw64), xs4, 64, xas64), xms512)], O(0, False, False), erNone));
  CheckBytes([$62, $81, $6D, $C3, $FE, $4C, $A5, $01], Encode(271, 'vpaddd', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseIndex(TX86RegisterRef.Gp(13, xrw64), TX86RegisterRef.Gp(12, xrw64), xs4, 64, xas64), xms512)], O(3, True, False), erNone));
  CheckBytes([$62, $81, $ED, $00, $D4, $4C, $A5, $01], Encode(274, 'vpaddq', [V(17, xrw128), V(18, xrw128), M(TX86Address.BaseIndex(TX86RegisterRef.Gp(13, xrw64), TX86RegisterRef.Gp(12, xrw64), xs4, 16, xas64), xms128)], O(0, False, False), erNone));
  CheckBytes([$62, $81, $ED, $83, $D4, $4C, $A5, $01], Encode(274, 'vpaddq', [V(17, xrw128), V(18, xrw128), M(TX86Address.BaseIndex(TX86RegisterRef.Gp(13, xrw64), TX86RegisterRef.Gp(12, xrw64), xs4, 16, xas64), xms128)], O(3, True, False), erNone));
  CheckBytes([$62, $81, $ED, $20, $D4, $4C, $A5, $01], Encode(277, 'vpaddq', [V(17, xrw256), V(18, xrw256), M(TX86Address.BaseIndex(TX86RegisterRef.Gp(13, xrw64), TX86RegisterRef.Gp(12, xrw64), xs4, 32, xas64), xms256)], O(0, False, False), erNone));
  CheckBytes([$62, $81, $ED, $A3, $D4, $4C, $A5, $01], Encode(277, 'vpaddq', [V(17, xrw256), V(18, xrw256), M(TX86Address.BaseIndex(TX86RegisterRef.Gp(13, xrw64), TX86RegisterRef.Gp(12, xrw64), xs4, 32, xas64), xms256)], O(3, True, False), erNone));
  CheckBytes([$62, $81, $ED, $40, $D4, $4C, $A5, $01], Encode(280, 'vpaddq', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseIndex(TX86RegisterRef.Gp(13, xrw64), TX86RegisterRef.Gp(12, xrw64), xs4, 64, xas64), xms512)], O(0, False, False), erNone));
  CheckBytes([$62, $81, $ED, $C3, $D4, $4C, $A5, $01], Encode(280, 'vpaddq', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseIndex(TX86RegisterRef.Gp(13, xrw64), TX86RegisterRef.Gp(12, xrw64), xs4, 64, xas64), xms512)], O(3, True, False), erNone));
  CheckBytes([$62, $81, $6D, $00, $FA, $4C, $A5, $01], Encode(283, 'vpsubd', [V(17, xrw128), V(18, xrw128), M(TX86Address.BaseIndex(TX86RegisterRef.Gp(13, xrw64), TX86RegisterRef.Gp(12, xrw64), xs4, 16, xas64), xms128)], O(0, False, False), erNone));
  CheckBytes([$62, $81, $6D, $83, $FA, $4C, $A5, $01], Encode(283, 'vpsubd', [V(17, xrw128), V(18, xrw128), M(TX86Address.BaseIndex(TX86RegisterRef.Gp(13, xrw64), TX86RegisterRef.Gp(12, xrw64), xs4, 16, xas64), xms128)], O(3, True, False), erNone));
  CheckBytes([$62, $81, $6D, $20, $FA, $4C, $A5, $01], Encode(286, 'vpsubd', [V(17, xrw256), V(18, xrw256), M(TX86Address.BaseIndex(TX86RegisterRef.Gp(13, xrw64), TX86RegisterRef.Gp(12, xrw64), xs4, 32, xas64), xms256)], O(0, False, False), erNone));
  CheckBytes([$62, $81, $6D, $A3, $FA, $4C, $A5, $01], Encode(286, 'vpsubd', [V(17, xrw256), V(18, xrw256), M(TX86Address.BaseIndex(TX86RegisterRef.Gp(13, xrw64), TX86RegisterRef.Gp(12, xrw64), xs4, 32, xas64), xms256)], O(3, True, False), erNone));
  CheckBytes([$62, $81, $6D, $40, $FA, $4C, $A5, $01], Encode(289, 'vpsubd', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseIndex(TX86RegisterRef.Gp(13, xrw64), TX86RegisterRef.Gp(12, xrw64), xs4, 64, xas64), xms512)], O(0, False, False), erNone));
  CheckBytes([$62, $81, $6D, $C3, $FA, $4C, $A5, $01], Encode(289, 'vpsubd', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseIndex(TX86RegisterRef.Gp(13, xrw64), TX86RegisterRef.Gp(12, xrw64), xs4, 64, xas64), xms512)], O(3, True, False), erNone));
  CheckBytes([$62, $81, $ED, $00, $FB, $4C, $A5, $01], Encode(292, 'vpsubq', [V(17, xrw128), V(18, xrw128), M(TX86Address.BaseIndex(TX86RegisterRef.Gp(13, xrw64), TX86RegisterRef.Gp(12, xrw64), xs4, 16, xas64), xms128)], O(0, False, False), erNone));
  CheckBytes([$62, $81, $ED, $83, $FB, $4C, $A5, $01], Encode(292, 'vpsubq', [V(17, xrw128), V(18, xrw128), M(TX86Address.BaseIndex(TX86RegisterRef.Gp(13, xrw64), TX86RegisterRef.Gp(12, xrw64), xs4, 16, xas64), xms128)], O(3, True, False), erNone));
  CheckBytes([$62, $81, $ED, $20, $FB, $4C, $A5, $01], Encode(295, 'vpsubq', [V(17, xrw256), V(18, xrw256), M(TX86Address.BaseIndex(TX86RegisterRef.Gp(13, xrw64), TX86RegisterRef.Gp(12, xrw64), xs4, 32, xas64), xms256)], O(0, False, False), erNone));
  CheckBytes([$62, $81, $ED, $A3, $FB, $4C, $A5, $01], Encode(295, 'vpsubq', [V(17, xrw256), V(18, xrw256), M(TX86Address.BaseIndex(TX86RegisterRef.Gp(13, xrw64), TX86RegisterRef.Gp(12, xrw64), xs4, 32, xas64), xms256)], O(3, True, False), erNone));
  CheckBytes([$62, $81, $ED, $40, $FB, $4C, $A5, $01], Encode(298, 'vpsubq', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseIndex(TX86RegisterRef.Gp(13, xrw64), TX86RegisterRef.Gp(12, xrw64), xs4, 64, xas64), xms512)], O(0, False, False), erNone));
  CheckBytes([$62, $81, $ED, $C3, $FB, $4C, $A5, $01], Encode(298, 'vpsubq', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseIndex(TX86RegisterRef.Gp(13, xrw64), TX86RegisterRef.Gp(12, xrw64), xs4, 64, xas64), xms512)], O(3, True, False), erNone));
end;

procedure TEvexIntegerTests.BroadcastBytes;
begin
  CheckBytes([$62, $C1, $6D, $10, $FE, $4C, $24, $01], Encode(266, 'vpaddd', [V(17, xrw128), V(18, xrw128), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(12, xrw64), 4, xas64), xms32)], O(0, False, True), erNone));
  CheckBytes([$62, $C1, $6D, $93, $FE, $4C, $24, $01], Encode(266, 'vpaddd', [V(17, xrw128), V(18, xrw128), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(12, xrw64), 4, xas64), xms32)], O(3, True, True), erNone));
  CheckBytes([$62, $C1, $6D, $30, $FE, $4C, $24, $01], Encode(269, 'vpaddd', [V(17, xrw256), V(18, xrw256), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(12, xrw64), 4, xas64), xms32)], O(0, False, True), erNone));
  CheckBytes([$62, $C1, $6D, $B3, $FE, $4C, $24, $01], Encode(269, 'vpaddd', [V(17, xrw256), V(18, xrw256), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(12, xrw64), 4, xas64), xms32)], O(3, True, True), erNone));
  CheckBytes([$62, $C1, $6D, $50, $FE, $4C, $24, $01], Encode(272, 'vpaddd', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(12, xrw64), 4, xas64), xms32)], O(0, False, True), erNone));
  CheckBytes([$62, $C1, $6D, $D3, $FE, $4C, $24, $01], Encode(272, 'vpaddd', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(12, xrw64), 4, xas64), xms32)], O(3, True, True), erNone));
  CheckBytes([$62, $C1, $ED, $10, $D4, $4C, $24, $01], Encode(275, 'vpaddq', [V(17, xrw128), V(18, xrw128), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(12, xrw64), 8, xas64), xms64)], O(0, False, True), erNone));
  CheckBytes([$62, $C1, $ED, $93, $D4, $4C, $24, $01], Encode(275, 'vpaddq', [V(17, xrw128), V(18, xrw128), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(12, xrw64), 8, xas64), xms64)], O(3, True, True), erNone));
  CheckBytes([$62, $C1, $ED, $30, $D4, $4C, $24, $01], Encode(278, 'vpaddq', [V(17, xrw256), V(18, xrw256), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(12, xrw64), 8, xas64), xms64)], O(0, False, True), erNone));
  CheckBytes([$62, $C1, $ED, $B3, $D4, $4C, $24, $01], Encode(278, 'vpaddq', [V(17, xrw256), V(18, xrw256), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(12, xrw64), 8, xas64), xms64)], O(3, True, True), erNone));
  CheckBytes([$62, $C1, $ED, $50, $D4, $4C, $24, $01], Encode(281, 'vpaddq', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(12, xrw64), 8, xas64), xms64)], O(0, False, True), erNone));
  CheckBytes([$62, $C1, $ED, $D3, $D4, $4C, $24, $01], Encode(281, 'vpaddq', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(12, xrw64), 8, xas64), xms64)], O(3, True, True), erNone));
  CheckBytes([$62, $C1, $6D, $10, $FA, $4C, $24, $01], Encode(284, 'vpsubd', [V(17, xrw128), V(18, xrw128), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(12, xrw64), 4, xas64), xms32)], O(0, False, True), erNone));
  CheckBytes([$62, $C1, $6D, $93, $FA, $4C, $24, $01], Encode(284, 'vpsubd', [V(17, xrw128), V(18, xrw128), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(12, xrw64), 4, xas64), xms32)], O(3, True, True), erNone));
  CheckBytes([$62, $C1, $6D, $30, $FA, $4C, $24, $01], Encode(287, 'vpsubd', [V(17, xrw256), V(18, xrw256), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(12, xrw64), 4, xas64), xms32)], O(0, False, True), erNone));
  CheckBytes([$62, $C1, $6D, $B3, $FA, $4C, $24, $01], Encode(287, 'vpsubd', [V(17, xrw256), V(18, xrw256), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(12, xrw64), 4, xas64), xms32)], O(3, True, True), erNone));
  CheckBytes([$62, $C1, $6D, $50, $FA, $4C, $24, $01], Encode(290, 'vpsubd', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(12, xrw64), 4, xas64), xms32)], O(0, False, True), erNone));
  CheckBytes([$62, $C1, $6D, $D3, $FA, $4C, $24, $01], Encode(290, 'vpsubd', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(12, xrw64), 4, xas64), xms32)], O(3, True, True), erNone));
  CheckBytes([$62, $C1, $ED, $10, $FB, $4C, $24, $01], Encode(293, 'vpsubq', [V(17, xrw128), V(18, xrw128), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(12, xrw64), 8, xas64), xms64)], O(0, False, True), erNone));
  CheckBytes([$62, $C1, $ED, $93, $FB, $4C, $24, $01], Encode(293, 'vpsubq', [V(17, xrw128), V(18, xrw128), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(12, xrw64), 8, xas64), xms64)], O(3, True, True), erNone));
  CheckBytes([$62, $C1, $ED, $30, $FB, $4C, $24, $01], Encode(296, 'vpsubq', [V(17, xrw256), V(18, xrw256), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(12, xrw64), 8, xas64), xms64)], O(0, False, True), erNone));
  CheckBytes([$62, $C1, $ED, $B3, $FB, $4C, $24, $01], Encode(296, 'vpsubq', [V(17, xrw256), V(18, xrw256), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(12, xrw64), 8, xas64), xms64)], O(3, True, True), erNone));
  CheckBytes([$62, $C1, $ED, $50, $FB, $4C, $24, $01], Encode(299, 'vpsubq', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(12, xrw64), 8, xas64), xms64)], O(0, False, True), erNone));
  CheckBytes([$62, $C1, $ED, $D3, $FB, $4C, $24, $01], Encode(299, 'vpsubq', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(12, xrw64), 8, xas64), xms64)], O(3, True, True), erNone));
end;

procedure TEvexIntegerTests.FullTupleBoundaries;
begin
  CheckBytes([$62, $C1, $6D, $07, $FE, $4D, $80], Encode(265, 'vpaddd', [V(17, xrw128), V(18, xrw128), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), -2048, xas64), xms128)], O(7, False, False), erNone));
  CheckBytes([$62, $C1, $6D, $07, $FE, $4D, $7F], Encode(265, 'vpaddd', [V(17, xrw128), V(18, xrw128), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 2032, xas64), xms128)], O(7, False, False), erNone));
  CheckBytes([$62, $C1, $6D, $07, $FE, $8D, $F0, $F7, $FF, $FF], Encode(265, 'vpaddd', [V(17, xrw128), V(18, xrw128), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), -2064, xas64), xms128)], O(7, False, False), erNone));
  CheckBytes([$62, $C1, $6D, $07, $FE, $8D, $00, $08, $00, $00], Encode(265, 'vpaddd', [V(17, xrw128), V(18, xrw128), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 2048, xas64), xms128)], O(7, False, False), erNone));
  CheckBytes([$62, $C1, $6D, $07, $FE, $8D, $11, $00, $00, $00], Encode(265, 'vpaddd', [V(17, xrw128), V(18, xrw128), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 17, xas64), xms128)], O(7, False, False), erNone));
  CheckBytes([$62, $C1, $6D, $27, $FE, $4D, $80], Encode(268, 'vpaddd', [V(17, xrw256), V(18, xrw256), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), -4096, xas64), xms256)], O(7, False, False), erNone));
  CheckBytes([$62, $C1, $6D, $27, $FE, $4D, $7F], Encode(268, 'vpaddd', [V(17, xrw256), V(18, xrw256), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 4064, xas64), xms256)], O(7, False, False), erNone));
  CheckBytes([$62, $C1, $6D, $27, $FE, $8D, $E0, $EF, $FF, $FF], Encode(268, 'vpaddd', [V(17, xrw256), V(18, xrw256), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), -4128, xas64), xms256)], O(7, False, False), erNone));
  CheckBytes([$62, $C1, $6D, $27, $FE, $8D, $00, $10, $00, $00], Encode(268, 'vpaddd', [V(17, xrw256), V(18, xrw256), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 4096, xas64), xms256)], O(7, False, False), erNone));
  CheckBytes([$62, $C1, $6D, $27, $FE, $8D, $21, $00, $00, $00], Encode(268, 'vpaddd', [V(17, xrw256), V(18, xrw256), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 33, xas64), xms256)], O(7, False, False), erNone));
  CheckBytes([$62, $C1, $6D, $47, $FE, $4D, $80], Encode(271, 'vpaddd', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), -8192, xas64), xms512)], O(7, False, False), erNone));
  CheckBytes([$62, $C1, $6D, $47, $FE, $4D, $7F], Encode(271, 'vpaddd', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 8128, xas64), xms512)], O(7, False, False), erNone));
  CheckBytes([$62, $C1, $6D, $47, $FE, $8D, $C0, $DF, $FF, $FF], Encode(271, 'vpaddd', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), -8256, xas64), xms512)], O(7, False, False), erNone));
  CheckBytes([$62, $C1, $6D, $47, $FE, $8D, $00, $20, $00, $00], Encode(271, 'vpaddd', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 8192, xas64), xms512)], O(7, False, False), erNone));
  CheckBytes([$62, $C1, $6D, $47, $FE, $8D, $41, $00, $00, $00], Encode(271, 'vpaddd', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 65, xas64), xms512)], O(7, False, False), erNone));
  CheckBytes([$62, $C1, $ED, $07, $D4, $4D, $80], Encode(274, 'vpaddq', [V(17, xrw128), V(18, xrw128), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), -2048, xas64), xms128)], O(7, False, False), erNone));
  CheckBytes([$62, $C1, $ED, $07, $D4, $4D, $7F], Encode(274, 'vpaddq', [V(17, xrw128), V(18, xrw128), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 2032, xas64), xms128)], O(7, False, False), erNone));
  CheckBytes([$62, $C1, $ED, $07, $D4, $8D, $F0, $F7, $FF, $FF], Encode(274, 'vpaddq', [V(17, xrw128), V(18, xrw128), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), -2064, xas64), xms128)], O(7, False, False), erNone));
  CheckBytes([$62, $C1, $ED, $07, $D4, $8D, $00, $08, $00, $00], Encode(274, 'vpaddq', [V(17, xrw128), V(18, xrw128), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 2048, xas64), xms128)], O(7, False, False), erNone));
  CheckBytes([$62, $C1, $ED, $07, $D4, $8D, $11, $00, $00, $00], Encode(274, 'vpaddq', [V(17, xrw128), V(18, xrw128), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 17, xas64), xms128)], O(7, False, False), erNone));
  CheckBytes([$62, $C1, $ED, $27, $D4, $4D, $80], Encode(277, 'vpaddq', [V(17, xrw256), V(18, xrw256), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), -4096, xas64), xms256)], O(7, False, False), erNone));
  CheckBytes([$62, $C1, $ED, $27, $D4, $4D, $7F], Encode(277, 'vpaddq', [V(17, xrw256), V(18, xrw256), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 4064, xas64), xms256)], O(7, False, False), erNone));
  CheckBytes([$62, $C1, $ED, $27, $D4, $8D, $E0, $EF, $FF, $FF], Encode(277, 'vpaddq', [V(17, xrw256), V(18, xrw256), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), -4128, xas64), xms256)], O(7, False, False), erNone));
  CheckBytes([$62, $C1, $ED, $27, $D4, $8D, $00, $10, $00, $00], Encode(277, 'vpaddq', [V(17, xrw256), V(18, xrw256), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 4096, xas64), xms256)], O(7, False, False), erNone));
  CheckBytes([$62, $C1, $ED, $27, $D4, $8D, $21, $00, $00, $00], Encode(277, 'vpaddq', [V(17, xrw256), V(18, xrw256), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 33, xas64), xms256)], O(7, False, False), erNone));
  CheckBytes([$62, $C1, $ED, $47, $D4, $4D, $80], Encode(280, 'vpaddq', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), -8192, xas64), xms512)], O(7, False, False), erNone));
  CheckBytes([$62, $C1, $ED, $47, $D4, $4D, $7F], Encode(280, 'vpaddq', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 8128, xas64), xms512)], O(7, False, False), erNone));
  CheckBytes([$62, $C1, $ED, $47, $D4, $8D, $C0, $DF, $FF, $FF], Encode(280, 'vpaddq', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), -8256, xas64), xms512)], O(7, False, False), erNone));
  CheckBytes([$62, $C1, $ED, $47, $D4, $8D, $00, $20, $00, $00], Encode(280, 'vpaddq', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 8192, xas64), xms512)], O(7, False, False), erNone));
  CheckBytes([$62, $C1, $ED, $47, $D4, $8D, $41, $00, $00, $00], Encode(280, 'vpaddq', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 65, xas64), xms512)], O(7, False, False), erNone));
  CheckBytes([$62, $C1, $6D, $07, $FA, $4D, $80], Encode(283, 'vpsubd', [V(17, xrw128), V(18, xrw128), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), -2048, xas64), xms128)], O(7, False, False), erNone));
  CheckBytes([$62, $C1, $6D, $07, $FA, $4D, $7F], Encode(283, 'vpsubd', [V(17, xrw128), V(18, xrw128), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 2032, xas64), xms128)], O(7, False, False), erNone));
  CheckBytes([$62, $C1, $6D, $07, $FA, $8D, $F0, $F7, $FF, $FF], Encode(283, 'vpsubd', [V(17, xrw128), V(18, xrw128), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), -2064, xas64), xms128)], O(7, False, False), erNone));
  CheckBytes([$62, $C1, $6D, $07, $FA, $8D, $00, $08, $00, $00], Encode(283, 'vpsubd', [V(17, xrw128), V(18, xrw128), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 2048, xas64), xms128)], O(7, False, False), erNone));
  CheckBytes([$62, $C1, $6D, $07, $FA, $8D, $11, $00, $00, $00], Encode(283, 'vpsubd', [V(17, xrw128), V(18, xrw128), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 17, xas64), xms128)], O(7, False, False), erNone));
  CheckBytes([$62, $C1, $6D, $27, $FA, $4D, $80], Encode(286, 'vpsubd', [V(17, xrw256), V(18, xrw256), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), -4096, xas64), xms256)], O(7, False, False), erNone));
  CheckBytes([$62, $C1, $6D, $27, $FA, $4D, $7F], Encode(286, 'vpsubd', [V(17, xrw256), V(18, xrw256), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 4064, xas64), xms256)], O(7, False, False), erNone));
  CheckBytes([$62, $C1, $6D, $27, $FA, $8D, $E0, $EF, $FF, $FF], Encode(286, 'vpsubd', [V(17, xrw256), V(18, xrw256), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), -4128, xas64), xms256)], O(7, False, False), erNone));
  CheckBytes([$62, $C1, $6D, $27, $FA, $8D, $00, $10, $00, $00], Encode(286, 'vpsubd', [V(17, xrw256), V(18, xrw256), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 4096, xas64), xms256)], O(7, False, False), erNone));
  CheckBytes([$62, $C1, $6D, $27, $FA, $8D, $21, $00, $00, $00], Encode(286, 'vpsubd', [V(17, xrw256), V(18, xrw256), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 33, xas64), xms256)], O(7, False, False), erNone));
  CheckBytes([$62, $C1, $6D, $47, $FA, $4D, $80], Encode(289, 'vpsubd', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), -8192, xas64), xms512)], O(7, False, False), erNone));
  CheckBytes([$62, $C1, $6D, $47, $FA, $4D, $7F], Encode(289, 'vpsubd', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 8128, xas64), xms512)], O(7, False, False), erNone));
  CheckBytes([$62, $C1, $6D, $47, $FA, $8D, $C0, $DF, $FF, $FF], Encode(289, 'vpsubd', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), -8256, xas64), xms512)], O(7, False, False), erNone));
  CheckBytes([$62, $C1, $6D, $47, $FA, $8D, $00, $20, $00, $00], Encode(289, 'vpsubd', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 8192, xas64), xms512)], O(7, False, False), erNone));
  CheckBytes([$62, $C1, $6D, $47, $FA, $8D, $41, $00, $00, $00], Encode(289, 'vpsubd', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 65, xas64), xms512)], O(7, False, False), erNone));
  CheckBytes([$62, $C1, $ED, $07, $FB, $4D, $80], Encode(292, 'vpsubq', [V(17, xrw128), V(18, xrw128), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), -2048, xas64), xms128)], O(7, False, False), erNone));
  CheckBytes([$62, $C1, $ED, $07, $FB, $4D, $7F], Encode(292, 'vpsubq', [V(17, xrw128), V(18, xrw128), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 2032, xas64), xms128)], O(7, False, False), erNone));
  CheckBytes([$62, $C1, $ED, $07, $FB, $8D, $F0, $F7, $FF, $FF], Encode(292, 'vpsubq', [V(17, xrw128), V(18, xrw128), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), -2064, xas64), xms128)], O(7, False, False), erNone));
  CheckBytes([$62, $C1, $ED, $07, $FB, $8D, $00, $08, $00, $00], Encode(292, 'vpsubq', [V(17, xrw128), V(18, xrw128), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 2048, xas64), xms128)], O(7, False, False), erNone));
  CheckBytes([$62, $C1, $ED, $07, $FB, $8D, $11, $00, $00, $00], Encode(292, 'vpsubq', [V(17, xrw128), V(18, xrw128), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 17, xas64), xms128)], O(7, False, False), erNone));
  CheckBytes([$62, $C1, $ED, $27, $FB, $4D, $80], Encode(295, 'vpsubq', [V(17, xrw256), V(18, xrw256), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), -4096, xas64), xms256)], O(7, False, False), erNone));
  CheckBytes([$62, $C1, $ED, $27, $FB, $4D, $7F], Encode(295, 'vpsubq', [V(17, xrw256), V(18, xrw256), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 4064, xas64), xms256)], O(7, False, False), erNone));
  CheckBytes([$62, $C1, $ED, $27, $FB, $8D, $E0, $EF, $FF, $FF], Encode(295, 'vpsubq', [V(17, xrw256), V(18, xrw256), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), -4128, xas64), xms256)], O(7, False, False), erNone));
  CheckBytes([$62, $C1, $ED, $27, $FB, $8D, $00, $10, $00, $00], Encode(295, 'vpsubq', [V(17, xrw256), V(18, xrw256), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 4096, xas64), xms256)], O(7, False, False), erNone));
  CheckBytes([$62, $C1, $ED, $27, $FB, $8D, $21, $00, $00, $00], Encode(295, 'vpsubq', [V(17, xrw256), V(18, xrw256), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 33, xas64), xms256)], O(7, False, False), erNone));
  CheckBytes([$62, $C1, $ED, $47, $FB, $4D, $80], Encode(298, 'vpsubq', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), -8192, xas64), xms512)], O(7, False, False), erNone));
  CheckBytes([$62, $C1, $ED, $47, $FB, $4D, $7F], Encode(298, 'vpsubq', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 8128, xas64), xms512)], O(7, False, False), erNone));
  CheckBytes([$62, $C1, $ED, $47, $FB, $8D, $C0, $DF, $FF, $FF], Encode(298, 'vpsubq', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), -8256, xas64), xms512)], O(7, False, False), erNone));
  CheckBytes([$62, $C1, $ED, $47, $FB, $8D, $00, $20, $00, $00], Encode(298, 'vpsubq', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 8192, xas64), xms512)], O(7, False, False), erNone));
  CheckBytes([$62, $C1, $ED, $47, $FB, $8D, $41, $00, $00, $00], Encode(298, 'vpsubq', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 65, xas64), xms512)], O(7, False, False), erNone));
end;

procedure TEvexIntegerTests.HighRegisterBytes;
begin
  CheckBytes([$62, $D1, $05, $41, $FE, $C0], Encode(270, 'vpaddd', [V(0, xrw512), V(31, xrw512), V(8, xrw512)], O(1, False, False), erNone));
  CheckBytes([$62, $D1, $3D, $41, $FE, $FF], Encode(270, 'vpaddd', [V(7, xrw512), V(24, xrw512), V(15, xrw512)], O(1, False, False), erNone));
  CheckBytes([$62, $31, $45, $41, $FE, $C0], Encode(270, 'vpaddd', [V(8, xrw512), V(23, xrw512), V(16, xrw512)], O(1, False, False), erNone));
  CheckBytes([$62, $31, $7D, $41, $FE, $FF], Encode(270, 'vpaddd', [V(15, xrw512), V(16, xrw512), V(23, xrw512)], O(1, False, False), erNone));
  CheckBytes([$62, $81, $05, $49, $FE, $C0], Encode(270, 'vpaddd', [V(16, xrw512), V(15, xrw512), V(24, xrw512)], O(1, False, False), erNone));
  CheckBytes([$62, $81, $3D, $49, $FE, $FF], Encode(270, 'vpaddd', [V(23, xrw512), V(8, xrw512), V(31, xrw512)], O(1, False, False), erNone));
  CheckBytes([$62, $61, $45, $49, $FE, $C0], Encode(270, 'vpaddd', [V(24, xrw512), V(7, xrw512), V(0, xrw512)], O(1, False, False), erNone));
  CheckBytes([$62, $61, $7D, $49, $FE, $FF], Encode(270, 'vpaddd', [V(31, xrw512), V(0, xrw512), V(7, xrw512)], O(1, False, False), erNone));
  CheckBytes([$62, $D1, $85, $41, $D4, $C0], Encode(279, 'vpaddq', [V(0, xrw512), V(31, xrw512), V(8, xrw512)], O(1, False, False), erNone));
  CheckBytes([$62, $D1, $BD, $41, $D4, $FF], Encode(279, 'vpaddq', [V(7, xrw512), V(24, xrw512), V(15, xrw512)], O(1, False, False), erNone));
  CheckBytes([$62, $31, $C5, $41, $D4, $C0], Encode(279, 'vpaddq', [V(8, xrw512), V(23, xrw512), V(16, xrw512)], O(1, False, False), erNone));
  CheckBytes([$62, $31, $FD, $41, $D4, $FF], Encode(279, 'vpaddq', [V(15, xrw512), V(16, xrw512), V(23, xrw512)], O(1, False, False), erNone));
  CheckBytes([$62, $81, $85, $49, $D4, $C0], Encode(279, 'vpaddq', [V(16, xrw512), V(15, xrw512), V(24, xrw512)], O(1, False, False), erNone));
  CheckBytes([$62, $81, $BD, $49, $D4, $FF], Encode(279, 'vpaddq', [V(23, xrw512), V(8, xrw512), V(31, xrw512)], O(1, False, False), erNone));
  CheckBytes([$62, $61, $C5, $49, $D4, $C0], Encode(279, 'vpaddq', [V(24, xrw512), V(7, xrw512), V(0, xrw512)], O(1, False, False), erNone));
  CheckBytes([$62, $61, $FD, $49, $D4, $FF], Encode(279, 'vpaddq', [V(31, xrw512), V(0, xrw512), V(7, xrw512)], O(1, False, False), erNone));
  CheckBytes([$62, $D1, $05, $41, $FA, $C0], Encode(288, 'vpsubd', [V(0, xrw512), V(31, xrw512), V(8, xrw512)], O(1, False, False), erNone));
  CheckBytes([$62, $D1, $3D, $41, $FA, $FF], Encode(288, 'vpsubd', [V(7, xrw512), V(24, xrw512), V(15, xrw512)], O(1, False, False), erNone));
  CheckBytes([$62, $31, $45, $41, $FA, $C0], Encode(288, 'vpsubd', [V(8, xrw512), V(23, xrw512), V(16, xrw512)], O(1, False, False), erNone));
  CheckBytes([$62, $31, $7D, $41, $FA, $FF], Encode(288, 'vpsubd', [V(15, xrw512), V(16, xrw512), V(23, xrw512)], O(1, False, False), erNone));
  CheckBytes([$62, $81, $05, $49, $FA, $C0], Encode(288, 'vpsubd', [V(16, xrw512), V(15, xrw512), V(24, xrw512)], O(1, False, False), erNone));
  CheckBytes([$62, $81, $3D, $49, $FA, $FF], Encode(288, 'vpsubd', [V(23, xrw512), V(8, xrw512), V(31, xrw512)], O(1, False, False), erNone));
  CheckBytes([$62, $61, $45, $49, $FA, $C0], Encode(288, 'vpsubd', [V(24, xrw512), V(7, xrw512), V(0, xrw512)], O(1, False, False), erNone));
  CheckBytes([$62, $61, $7D, $49, $FA, $FF], Encode(288, 'vpsubd', [V(31, xrw512), V(0, xrw512), V(7, xrw512)], O(1, False, False), erNone));
  CheckBytes([$62, $D1, $85, $41, $FB, $C0], Encode(297, 'vpsubq', [V(0, xrw512), V(31, xrw512), V(8, xrw512)], O(1, False, False), erNone));
  CheckBytes([$62, $D1, $BD, $41, $FB, $FF], Encode(297, 'vpsubq', [V(7, xrw512), V(24, xrw512), V(15, xrw512)], O(1, False, False), erNone));
  CheckBytes([$62, $31, $C5, $41, $FB, $C0], Encode(297, 'vpsubq', [V(8, xrw512), V(23, xrw512), V(16, xrw512)], O(1, False, False), erNone));
  CheckBytes([$62, $31, $FD, $41, $FB, $FF], Encode(297, 'vpsubq', [V(15, xrw512), V(16, xrw512), V(23, xrw512)], O(1, False, False), erNone));
  CheckBytes([$62, $81, $85, $49, $FB, $C0], Encode(297, 'vpsubq', [V(16, xrw512), V(15, xrw512), V(24, xrw512)], O(1, False, False), erNone));
  CheckBytes([$62, $81, $BD, $49, $FB, $FF], Encode(297, 'vpsubq', [V(23, xrw512), V(8, xrw512), V(31, xrw512)], O(1, False, False), erNone));
  CheckBytes([$62, $61, $C5, $49, $FB, $C0], Encode(297, 'vpsubq', [V(24, xrw512), V(7, xrw512), V(0, xrw512)], O(1, False, False), erNone));
  CheckBytes([$62, $61, $FD, $49, $FB, $FF], Encode(297, 'vpsubq', [V(31, xrw512), V(0, xrw512), V(7, xrw512)], O(1, False, False), erNone));
end;

procedure TEvexIntegerTests.MaskBytes;
begin
  CheckBytes([$62, $41, $7D, $C1, $FE, $F8], Encode(270, 'vpaddd', [V(31, xrw512), V(16, xrw512), V(8, xrw512)], O(1, True, False), erNone));
  CheckBytes([$62, $41, $7D, $C2, $FE, $F8], Encode(270, 'vpaddd', [V(31, xrw512), V(16, xrw512), V(8, xrw512)], O(2, True, False), erNone));
  CheckBytes([$62, $41, $7D, $C3, $FE, $F8], Encode(270, 'vpaddd', [V(31, xrw512), V(16, xrw512), V(8, xrw512)], O(3, True, False), erNone));
  CheckBytes([$62, $41, $7D, $C4, $FE, $F8], Encode(270, 'vpaddd', [V(31, xrw512), V(16, xrw512), V(8, xrw512)], O(4, True, False), erNone));
  CheckBytes([$62, $41, $7D, $C5, $FE, $F8], Encode(270, 'vpaddd', [V(31, xrw512), V(16, xrw512), V(8, xrw512)], O(5, True, False), erNone));
  CheckBytes([$62, $41, $7D, $C6, $FE, $F8], Encode(270, 'vpaddd', [V(31, xrw512), V(16, xrw512), V(8, xrw512)], O(6, True, False), erNone));
  CheckBytes([$62, $41, $7D, $C7, $FE, $F8], Encode(270, 'vpaddd', [V(31, xrw512), V(16, xrw512), V(8, xrw512)], O(7, True, False), erNone));
  CheckBytes([$62, $41, $FD, $C1, $D4, $F8], Encode(279, 'vpaddq', [V(31, xrw512), V(16, xrw512), V(8, xrw512)], O(1, True, False), erNone));
  CheckBytes([$62, $41, $FD, $C2, $D4, $F8], Encode(279, 'vpaddq', [V(31, xrw512), V(16, xrw512), V(8, xrw512)], O(2, True, False), erNone));
  CheckBytes([$62, $41, $FD, $C3, $D4, $F8], Encode(279, 'vpaddq', [V(31, xrw512), V(16, xrw512), V(8, xrw512)], O(3, True, False), erNone));
  CheckBytes([$62, $41, $FD, $C4, $D4, $F8], Encode(279, 'vpaddq', [V(31, xrw512), V(16, xrw512), V(8, xrw512)], O(4, True, False), erNone));
  CheckBytes([$62, $41, $FD, $C5, $D4, $F8], Encode(279, 'vpaddq', [V(31, xrw512), V(16, xrw512), V(8, xrw512)], O(5, True, False), erNone));
  CheckBytes([$62, $41, $FD, $C6, $D4, $F8], Encode(279, 'vpaddq', [V(31, xrw512), V(16, xrw512), V(8, xrw512)], O(6, True, False), erNone));
  CheckBytes([$62, $41, $FD, $C7, $D4, $F8], Encode(279, 'vpaddq', [V(31, xrw512), V(16, xrw512), V(8, xrw512)], O(7, True, False), erNone));
  CheckBytes([$62, $41, $7D, $C1, $FA, $F8], Encode(288, 'vpsubd', [V(31, xrw512), V(16, xrw512), V(8, xrw512)], O(1, True, False), erNone));
  CheckBytes([$62, $41, $7D, $C2, $FA, $F8], Encode(288, 'vpsubd', [V(31, xrw512), V(16, xrw512), V(8, xrw512)], O(2, True, False), erNone));
  CheckBytes([$62, $41, $7D, $C3, $FA, $F8], Encode(288, 'vpsubd', [V(31, xrw512), V(16, xrw512), V(8, xrw512)], O(3, True, False), erNone));
  CheckBytes([$62, $41, $7D, $C4, $FA, $F8], Encode(288, 'vpsubd', [V(31, xrw512), V(16, xrw512), V(8, xrw512)], O(4, True, False), erNone));
  CheckBytes([$62, $41, $7D, $C5, $FA, $F8], Encode(288, 'vpsubd', [V(31, xrw512), V(16, xrw512), V(8, xrw512)], O(5, True, False), erNone));
  CheckBytes([$62, $41, $7D, $C6, $FA, $F8], Encode(288, 'vpsubd', [V(31, xrw512), V(16, xrw512), V(8, xrw512)], O(6, True, False), erNone));
  CheckBytes([$62, $41, $7D, $C7, $FA, $F8], Encode(288, 'vpsubd', [V(31, xrw512), V(16, xrw512), V(8, xrw512)], O(7, True, False), erNone));
  CheckBytes([$62, $41, $FD, $C1, $FB, $F8], Encode(297, 'vpsubq', [V(31, xrw512), V(16, xrw512), V(8, xrw512)], O(1, True, False), erNone));
  CheckBytes([$62, $41, $FD, $C2, $FB, $F8], Encode(297, 'vpsubq', [V(31, xrw512), V(16, xrw512), V(8, xrw512)], O(2, True, False), erNone));
  CheckBytes([$62, $41, $FD, $C3, $FB, $F8], Encode(297, 'vpsubq', [V(31, xrw512), V(16, xrw512), V(8, xrw512)], O(3, True, False), erNone));
  CheckBytes([$62, $41, $FD, $C4, $FB, $F8], Encode(297, 'vpsubq', [V(31, xrw512), V(16, xrw512), V(8, xrw512)], O(4, True, False), erNone));
  CheckBytes([$62, $41, $FD, $C5, $FB, $F8], Encode(297, 'vpsubq', [V(31, xrw512), V(16, xrw512), V(8, xrw512)], O(5, True, False), erNone));
  CheckBytes([$62, $41, $FD, $C6, $FB, $F8], Encode(297, 'vpsubq', [V(31, xrw512), V(16, xrw512), V(8, xrw512)], O(6, True, False), erNone));
  CheckBytes([$62, $41, $FD, $C7, $FB, $F8], Encode(297, 'vpsubq', [V(31, xrw512), V(16, xrw512), V(8, xrw512)], O(7, True, False), erNone));
end;

procedure TEvexIntegerTests.BroadcastTupleBoundaries;
begin
  CheckBytes([$62, $C1, $6D, $57, $FE, $4D, $80], Encode(272, 'vpaddd', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), -512, xas64), xms32)], O(7, False, True), erNone));
  CheckBytes([$62, $C1, $6D, $57, $FE, $4D, $7F], Encode(272, 'vpaddd', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 508, xas64), xms32)], O(7, False, True), erNone));
  CheckBytes([$62, $C1, $6D, $57, $FE, $8D, $FC, $FD, $FF, $FF], Encode(272, 'vpaddd', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), -516, xas64), xms32)], O(7, False, True), erNone));
  CheckBytes([$62, $C1, $6D, $57, $FE, $8D, $00, $02, $00, $00], Encode(272, 'vpaddd', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 512, xas64), xms32)], O(7, False, True), erNone));
  CheckBytes([$62, $C1, $6D, $57, $FE, $8D, $05, $00, $00, $00], Encode(272, 'vpaddd', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 5, xas64), xms32)], O(7, False, True), erNone));
  CheckBytes([$62, $C1, $ED, $57, $D4, $4D, $80], Encode(281, 'vpaddq', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), -1024, xas64), xms64)], O(7, False, True), erNone));
  CheckBytes([$62, $C1, $ED, $57, $D4, $4D, $7F], Encode(281, 'vpaddq', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 1016, xas64), xms64)], O(7, False, True), erNone));
  CheckBytes([$62, $C1, $ED, $57, $D4, $8D, $F8, $FB, $FF, $FF], Encode(281, 'vpaddq', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), -1032, xas64), xms64)], O(7, False, True), erNone));
  CheckBytes([$62, $C1, $ED, $57, $D4, $8D, $00, $04, $00, $00], Encode(281, 'vpaddq', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 1024, xas64), xms64)], O(7, False, True), erNone));
  CheckBytes([$62, $C1, $ED, $57, $D4, $8D, $09, $00, $00, $00], Encode(281, 'vpaddq', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 9, xas64), xms64)], O(7, False, True), erNone));
  CheckBytes([$62, $C1, $6D, $57, $FA, $4D, $80], Encode(290, 'vpsubd', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), -512, xas64), xms32)], O(7, False, True), erNone));
  CheckBytes([$62, $C1, $6D, $57, $FA, $4D, $7F], Encode(290, 'vpsubd', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 508, xas64), xms32)], O(7, False, True), erNone));
  CheckBytes([$62, $C1, $6D, $57, $FA, $8D, $FC, $FD, $FF, $FF], Encode(290, 'vpsubd', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), -516, xas64), xms32)], O(7, False, True), erNone));
  CheckBytes([$62, $C1, $6D, $57, $FA, $8D, $00, $02, $00, $00], Encode(290, 'vpsubd', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 512, xas64), xms32)], O(7, False, True), erNone));
  CheckBytes([$62, $C1, $6D, $57, $FA, $8D, $05, $00, $00, $00], Encode(290, 'vpsubd', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 5, xas64), xms32)], O(7, False, True), erNone));
  CheckBytes([$62, $C1, $ED, $57, $FB, $4D, $80], Encode(299, 'vpsubq', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), -1024, xas64), xms64)], O(7, False, True), erNone));
  CheckBytes([$62, $C1, $ED, $57, $FB, $4D, $7F], Encode(299, 'vpsubq', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 1016, xas64), xms64)], O(7, False, True), erNone));
  CheckBytes([$62, $C1, $ED, $57, $FB, $8D, $F8, $FB, $FF, $FF], Encode(299, 'vpsubq', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), -1032, xas64), xms64)], O(7, False, True), erNone));
  CheckBytes([$62, $C1, $ED, $57, $FB, $8D, $00, $04, $00, $00], Encode(299, 'vpsubq', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 1024, xas64), xms64)], O(7, False, True), erNone));
  CheckBytes([$62, $C1, $ED, $57, $FB, $8D, $09, $00, $00, $00], Encode(299, 'vpsubq', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 9, xas64), xms64)], O(7, False, True), erNone));
end;

procedure TEvexIntegerTests.AddressBytes;
begin
  CheckBytes([$62, $E1, $6D, $47, $FE, $0C, $24], Encode(271, 'vpaddd', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(4, xrw64), 0, xas64), xms512)], O(7, False, False), erNone));
  CheckBytes([$62, $E1, $6D, $47, $FE, $4D, $00], Encode(271, 'vpaddd', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(5, xrw64), 0, xas64), xms512)], O(7, False, False), erNone));
  CheckBytes([$62, $C1, $6D, $47, $FE, $0C, $24], Encode(271, 'vpaddd', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(12, xrw64), 0, xas64), xms512)], O(7, False, False), erNone));
  CheckBytes([$62, $81, $6D, $47, $FE, $4C, $E7, $FF], Encode(271, 'vpaddd', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseIndex(TX86RegisterRef.Gp(15, xrw64), TX86RegisterRef.Gp(12, xrw64), xs8, -64, xas64), xms512)], O(7, False, False), erNone));
  CheckBytes([$62, $E1, $6D, $47, $FE, $0D, $11, $00, $00, $00], Encode(271, 'vpaddd', [V(17, xrw512), V(18, xrw512), M(TX86Address.Rip(17), xms512)], O(7, False, False), erNone));
  CheckBytes([$62, $A1, $6D, $47, $FE, $0C, $A5, $00, $04, $00, $00], Encode(271, 'vpaddd', [V(17, xrw512), V(18, xrw512), M(TX86Address.IndexOnly(TX86RegisterRef.Gp(12, xrw64), xs4, 1024, xas64), xms512)], O(7, False, False), erNone));
  CheckBytes([$62, $E1, $6D, $47, $FE, $0C, $25, $78, $56, $34, $12], Encode(271, 'vpaddd', [V(17, xrw512), V(18, xrw512), M(TX86Address.Absolute(305419896, xas64), xms512)], O(7, False, False), erNone));
  CheckBytes([$67, $62, $81, $6D, $47, $FE, $4C, $65, $01], Encode(271, 'vpaddd', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseIndex(TX86RegisterRef.Gp(13, xrw32), TX86RegisterRef.Gp(12, xrw32), xs2, 64, xas32), xms512)], O(7, False, False), erNone));
  CheckBytes([$62, $E1, $ED, $47, $D4, $0C, $24], Encode(280, 'vpaddq', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(4, xrw64), 0, xas64), xms512)], O(7, False, False), erNone));
  CheckBytes([$62, $E1, $ED, $47, $D4, $4D, $00], Encode(280, 'vpaddq', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(5, xrw64), 0, xas64), xms512)], O(7, False, False), erNone));
  CheckBytes([$62, $C1, $ED, $47, $D4, $0C, $24], Encode(280, 'vpaddq', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(12, xrw64), 0, xas64), xms512)], O(7, False, False), erNone));
  CheckBytes([$62, $81, $ED, $47, $D4, $4C, $E7, $FF], Encode(280, 'vpaddq', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseIndex(TX86RegisterRef.Gp(15, xrw64), TX86RegisterRef.Gp(12, xrw64), xs8, -64, xas64), xms512)], O(7, False, False), erNone));
  CheckBytes([$62, $E1, $ED, $47, $D4, $0D, $11, $00, $00, $00], Encode(280, 'vpaddq', [V(17, xrw512), V(18, xrw512), M(TX86Address.Rip(17), xms512)], O(7, False, False), erNone));
  CheckBytes([$62, $A1, $ED, $47, $D4, $0C, $A5, $00, $04, $00, $00], Encode(280, 'vpaddq', [V(17, xrw512), V(18, xrw512), M(TX86Address.IndexOnly(TX86RegisterRef.Gp(12, xrw64), xs4, 1024, xas64), xms512)], O(7, False, False), erNone));
  CheckBytes([$62, $E1, $ED, $47, $D4, $0C, $25, $78, $56, $34, $12], Encode(280, 'vpaddq', [V(17, xrw512), V(18, xrw512), M(TX86Address.Absolute(305419896, xas64), xms512)], O(7, False, False), erNone));
  CheckBytes([$67, $62, $81, $ED, $47, $D4, $4C, $65, $01], Encode(280, 'vpaddq', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseIndex(TX86RegisterRef.Gp(13, xrw32), TX86RegisterRef.Gp(12, xrw32), xs2, 64, xas32), xms512)], O(7, False, False), erNone));
  CheckBytes([$62, $E1, $6D, $47, $FA, $0C, $24], Encode(289, 'vpsubd', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(4, xrw64), 0, xas64), xms512)], O(7, False, False), erNone));
  CheckBytes([$62, $E1, $6D, $47, $FA, $4D, $00], Encode(289, 'vpsubd', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(5, xrw64), 0, xas64), xms512)], O(7, False, False), erNone));
  CheckBytes([$62, $C1, $6D, $47, $FA, $0C, $24], Encode(289, 'vpsubd', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(12, xrw64), 0, xas64), xms512)], O(7, False, False), erNone));
  CheckBytes([$62, $81, $6D, $47, $FA, $4C, $E7, $FF], Encode(289, 'vpsubd', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseIndex(TX86RegisterRef.Gp(15, xrw64), TX86RegisterRef.Gp(12, xrw64), xs8, -64, xas64), xms512)], O(7, False, False), erNone));
  CheckBytes([$62, $E1, $6D, $47, $FA, $0D, $11, $00, $00, $00], Encode(289, 'vpsubd', [V(17, xrw512), V(18, xrw512), M(TX86Address.Rip(17), xms512)], O(7, False, False), erNone));
  CheckBytes([$62, $A1, $6D, $47, $FA, $0C, $A5, $00, $04, $00, $00], Encode(289, 'vpsubd', [V(17, xrw512), V(18, xrw512), M(TX86Address.IndexOnly(TX86RegisterRef.Gp(12, xrw64), xs4, 1024, xas64), xms512)], O(7, False, False), erNone));
  CheckBytes([$62, $E1, $6D, $47, $FA, $0C, $25, $78, $56, $34, $12], Encode(289, 'vpsubd', [V(17, xrw512), V(18, xrw512), M(TX86Address.Absolute(305419896, xas64), xms512)], O(7, False, False), erNone));
  CheckBytes([$67, $62, $81, $6D, $47, $FA, $4C, $65, $01], Encode(289, 'vpsubd', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseIndex(TX86RegisterRef.Gp(13, xrw32), TX86RegisterRef.Gp(12, xrw32), xs2, 64, xas32), xms512)], O(7, False, False), erNone));
  CheckBytes([$62, $E1, $ED, $47, $FB, $0C, $24], Encode(298, 'vpsubq', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(4, xrw64), 0, xas64), xms512)], O(7, False, False), erNone));
  CheckBytes([$62, $E1, $ED, $47, $FB, $4D, $00], Encode(298, 'vpsubq', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(5, xrw64), 0, xas64), xms512)], O(7, False, False), erNone));
  CheckBytes([$62, $C1, $ED, $47, $FB, $0C, $24], Encode(298, 'vpsubq', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(12, xrw64), 0, xas64), xms512)], O(7, False, False), erNone));
  CheckBytes([$62, $81, $ED, $47, $FB, $4C, $E7, $FF], Encode(298, 'vpsubq', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseIndex(TX86RegisterRef.Gp(15, xrw64), TX86RegisterRef.Gp(12, xrw64), xs8, -64, xas64), xms512)], O(7, False, False), erNone));
  CheckBytes([$62, $E1, $ED, $47, $FB, $0D, $11, $00, $00, $00], Encode(298, 'vpsubq', [V(17, xrw512), V(18, xrw512), M(TX86Address.Rip(17), xms512)], O(7, False, False), erNone));
  CheckBytes([$62, $A1, $ED, $47, $FB, $0C, $A5, $00, $04, $00, $00], Encode(298, 'vpsubq', [V(17, xrw512), V(18, xrw512), M(TX86Address.IndexOnly(TX86RegisterRef.Gp(12, xrw64), xs4, 1024, xas64), xms512)], O(7, False, False), erNone));
  CheckBytes([$62, $E1, $ED, $47, $FB, $0C, $25, $78, $56, $34, $12], Encode(298, 'vpsubq', [V(17, xrw512), V(18, xrw512), M(TX86Address.Absolute(305419896, xas64), xms512)], O(7, False, False), erNone));
  CheckBytes([$67, $62, $81, $ED, $47, $FB, $4C, $65, $01], Encode(298, 'vpsubq', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseIndex(TX86RegisterRef.Gp(13, xrw32), TX86RegisterRef.Gp(12, xrw32), xs2, 64, xas32), xms512)], O(7, False, False), erNone));
end;

procedure TEvexIntegerTests.AliasBytes;
begin
  CheckBytes([$62, $01, $05, $41, $FE, $FF], Encode(270, 'vpaddd', [V(31, xrw512), V(31, xrw512), V(31, xrw512)], O(1, False, False), erNone));
  CheckBytes([$62, $E1, $75, $41, $FE, $C8], Encode(270, 'vpaddd', [V(17, xrw512), V(17, xrw512), V(0, xrw512)], O(1, False, False), erNone));
  CheckBytes([$62, $A1, $7D, $49, $FE, $C9], Encode(270, 'vpaddd', [V(17, xrw512), V(0, xrw512), V(17, xrw512)], O(1, False, False), erNone));
  CheckBytes([$62, $81, $05, $41, $FE, $CF], Encode(270, 'vpaddd', [V(17, xrw512), V(31, xrw512), V(31, xrw512)], O(1, False, False), erNone));
  CheckBytes([$62, $01, $85, $41, $D4, $FF], Encode(279, 'vpaddq', [V(31, xrw512), V(31, xrw512), V(31, xrw512)], O(1, False, False), erNone));
  CheckBytes([$62, $E1, $F5, $41, $D4, $C8], Encode(279, 'vpaddq', [V(17, xrw512), V(17, xrw512), V(0, xrw512)], O(1, False, False), erNone));
  CheckBytes([$62, $A1, $FD, $49, $D4, $C9], Encode(279, 'vpaddq', [V(17, xrw512), V(0, xrw512), V(17, xrw512)], O(1, False, False), erNone));
  CheckBytes([$62, $81, $85, $41, $D4, $CF], Encode(279, 'vpaddq', [V(17, xrw512), V(31, xrw512), V(31, xrw512)], O(1, False, False), erNone));
  CheckBytes([$62, $01, $05, $41, $FA, $FF], Encode(288, 'vpsubd', [V(31, xrw512), V(31, xrw512), V(31, xrw512)], O(1, False, False), erNone));
  CheckBytes([$62, $E1, $75, $41, $FA, $C8], Encode(288, 'vpsubd', [V(17, xrw512), V(17, xrw512), V(0, xrw512)], O(1, False, False), erNone));
  CheckBytes([$62, $A1, $7D, $49, $FA, $C9], Encode(288, 'vpsubd', [V(17, xrw512), V(0, xrw512), V(17, xrw512)], O(1, False, False), erNone));
  CheckBytes([$62, $81, $05, $41, $FA, $CF], Encode(288, 'vpsubd', [V(17, xrw512), V(31, xrw512), V(31, xrw512)], O(1, False, False), erNone));
  CheckBytes([$62, $01, $85, $41, $FB, $FF], Encode(297, 'vpsubq', [V(31, xrw512), V(31, xrw512), V(31, xrw512)], O(1, False, False), erNone));
  CheckBytes([$62, $E1, $F5, $41, $FB, $C8], Encode(297, 'vpsubq', [V(17, xrw512), V(17, xrw512), V(0, xrw512)], O(1, False, False), erNone));
  CheckBytes([$62, $A1, $FD, $49, $FB, $C9], Encode(297, 'vpsubq', [V(17, xrw512), V(0, xrw512), V(17, xrw512)], O(1, False, False), erNone));
  CheckBytes([$62, $81, $85, $41, $FB, $CF], Encode(297, 'vpsubq', [V(17, xrw512), V(31, xrw512), V(31, xrw512)], O(1, False, False), erNone));
end;

{$I NativeAsm.Tests.EvexInteger.Families.inc}

initialization
  TDUnitX.RegisterTestFixture(TEvexIntegerTests);

end.
