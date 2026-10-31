unit NativeAsm.Tests.EvexArithmetic;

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
  TEvexArithmeticTests = class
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
    [Test] procedure RoundingBytes;
    [Test] procedure HighRegisterBytes;
    [Test] procedure MaskBytes;
    [Test] procedure BroadcastTupleBoundaries;
    [Test] procedure AddressBytes;
    [Test] procedure AliasBytes;
    [Test] procedure FmaAllForms;
    [Test] procedure FmaRegisterBanks;
    [Test] procedure FmaMasks;
    [Test] procedure FmaTupleBoundaries;
    [Test] procedure FmaAddresses;
    [Test] procedure FmaAliases;
    [Test] procedure FmaRounding;
  end;

implementation

const
  {$I NativeAsm.Tests.EvexFma.Data.inc}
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
      if Odd(N) then Size := xms64 else Size := xms32;
    Rm := M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), Size);
  end;
  Result := TArray<TX86Operand>.Create(V(17, Widths[W]), V(18, Widths[W]), Rm);
end;

procedure TEvexArithmeticTests.CheckBytes(const Expected, Actual: array of Byte);
var
  I: Integer;
begin
  Assert.AreEqual(Integer(Length(Expected)), Integer(Length(Actual)));
  for I := 0 to High(Expected) do Assert.AreEqual(Byte(Expected[I]), Byte(Actual[I]));
end;

function TEvexArithmeticTests.Encode(FormIndex: Integer; const Name: string; const Operands: array of TX86Operand;
  const Options: TEvexOptions; Rounding: TEvexRoundingMode): TBytes;
begin
  Assert.AreEqual(FormIndex, TEvexInstructionEncoder.SelectForm(Name, Operands, Options, Rounding));
  Assert.AreEqual(FormIndex, TEvexInstructionEncoder.SelectForm(UpperCase(Name), Operands, Options, Rounding));
  Result := TEvexInstructionEncoder.Encode(Name, Operands, Options, Rounding);
  CheckBytes(Result, TEvexInstructionEncoder.EncodeForm(FormIndex, Operands, Options, Rounding));
end;

procedure TEvexArithmeticTests.Reject(const Name: string; const Operands: array of TX86Operand;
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

procedure TEvexArithmeticTests.InventoryAndStableIds;
var
  N, W, Kind, F: Integer;
begin
  Assert.AreEqual(Integer(619), TInstructionDb.FormCount);
  Assert.AreEqual(Integer(187), TInstructionDb.MnemonicCount);
  Assert.AreEqual(Integer(1929), TEvexInstructionDb.FormCount);
  Assert.AreEqual(Integer(252), TEvexInstructionDb.MnemonicCount);
  Assert.AreEqual('vaddpd zmm, zmm, zmm', TEvexInstructionDb.SourceSignature(0));
  Assert.AreEqual('vmovdqu64 m512, zmm', TEvexInstructionDb.SourceSignature(209));
  for N := 0 to High(Names) do
  begin
    Assert.AreEqual(Integer(MnemonicIds[N]), TEvexInstructionDb.MnemonicIndexOf(Names[N]));
    Assert.AreEqual(Integer(9), TEvexInstructionDb.MnemonicFormCount(MnemonicIds[N]));
    for W := 0 to 2 do
      for Kind := 0 to 2 do
      begin
        F := FormStarts[N] + W * 3 + Kind;
        Assert.AreEqual(F, TEvexInstructionDb.MnemonicFormIndex(MnemonicIds[N], W * 3 + Kind));
        Assert.AreEqual(Integer(MnemonicIds[N]), Integer(TEvexInstructionDb.Form(F)^.MnemonicIndex));
      end;
  end;
end;

procedure TEvexArithmeticTests.FeatureTupleAndRoundingMetadata;
var
  N, W, Kind, Index, Scale: Integer;
  F: PEvexDbForm;
begin
  for N := 0 to High(Names) do
    for W := 0 to 2 do
      for Kind := 0 to 2 do
      begin
        Index := FormStarts[N] + W * 3 + Kind;
        F := TEvexInstructionDb.Form(Index);
        Assert.AreEqual(Byte(Opcodes[N]), Byte(F^.Opcode));
        if N < 6 then Assert.IsTrue(F^.OpcodeMap = dbom1) else Assert.IsTrue(F^.OpcodeMap = dbom2);
        Assert.IsTrue(F^.Layout = eolRvm);
        Assert.IsTrue(F^.TupleKind = etkFull);
        Assert.IsTrue(F^.VectorLength = Lengths[W]);
        Assert.IsTrue(F^.RegisterLength = Lengths[W]);
        Assert.IsTrue(F^.RmRegisterLength = Lengths[W]);
        Assert.IsTrue(F^.VsibIndexLength = dbvlNone);
        Assert.IsTrue(F^.VsibIndexSize = xmsUnspecified);
        Assert.IsTrue(F^.RmKind = TEvexRmKind(Kind));
        Assert.IsTrue(F^.SupportsEmbeddedRounding = ((W = 2) and (Kind = 0)));
        Assert.IsFalse(F^.SupportsSae);
        Assert.IsTrue(F^.RequiresVL = (W < 2));
        if W = 2 then Assert.IsTrue(TEvexInstructionDb.RequiredExtensions(Index) = [eeAVX512F])
        else Assert.IsTrue(TEvexInstructionDb.RequiredExtensions(Index) = [eeAVX512F, eeAVX512VL]);
        if Odd(N) then
        begin
          Assert.IsTrue(F^.W = dbw1);
          Assert.IsTrue(F^.MandatoryPrefix = mp66);
        end
        else
        begin
          Assert.IsTrue(F^.W = dbw0);
          if N < 6 then Assert.IsTrue(F^.MandatoryPrefix = mpNone) else Assert.IsTrue(F^.MandatoryPrefix = mp66);
        end;
        Scale := 0;
        if Kind = 0 then Assert.IsTrue(F^.RmSize = xmsUnspecified)
        else if Kind = 1 then
        begin
          Scale := 16 shl W;
          Assert.IsTrue(F^.RmSize = Sizes[W]);
        end
        else if Odd(N) then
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

procedure TEvexArithmeticTests.AllFormsAndDefaultOverload;
var
  N, W, Kind, F: Integer;
  Ops: TArray<TX86Operand>;
  Options: TEvexOptions;
begin
  for N := 0 to High(Names) do
    for W := 0 to 2 do
      for Kind := 0 to 2 do
      begin
        F := FormStarts[N] + W * 3 + Kind;
        Ops := OperandsFor(N, W, Kind);
        Options := O(0, False, Kind = 2);
        Assert.AreEqual(F, TEvexInstructionEncoder.SelectForm(Names[N], Ops, Options));
        CheckBytes(TEvexInstructionEncoder.EncodeForm(F, Ops, Options), TEvexInstructionEncoder.Encode(Names[N], Ops, Options));
        if Kind <> 2 then CheckBytes(TEvexInstructionEncoder.Encode(Names[N], Ops), TEvexInstructionEncoder.Encode(Names[N], Ops, Options));
      end;
end;

procedure TEvexArithmeticTests.RejectOperandCounts;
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

procedure TEvexArithmeticTests.RejectWidthAndOperandClasses;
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

procedure TEvexArithmeticTests.RejectMemorySizesAndPositions;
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

procedure TEvexArithmeticTests.RejectMaskAndBroadcastOptions;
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

procedure TEvexArithmeticTests.RejectUnsupportedRounding;
var
  N, W, Kind: Integer;
  R: TEvexRoundingMode;
begin
  for N := 0 to High(Names) do
    for W := 0 to 2 do
      for Kind := 0 to 2 do
        if (W <> 2) or (Kind <> 0) then
          for R := erNearest to erTruncate do Reject(Names[N], OperandsFor(N, W, Kind), O(1, False, Kind = 2), R);
end;

procedure TEvexArithmeticTests.RejectStandaloneSae;
var
  N, W, Kind: Integer;
begin
  for N := 0 to High(Names) do
    for W := 0 to 2 do
      for Kind := 0 to 2 do
      begin
        Reject(Names[N], OperandsFor(N, W, Kind), O(1, False, Kind = 2), erNone, True);
        Reject(Names[N], OperandsFor(N, W, Kind), O(1, False, Kind = 2), erNearest, True);
      end;
end;

procedure TEvexArithmeticTests.RejectMalformedRegisters;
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

procedure TEvexArithmeticTests.RejectVsibAndApxAddresses;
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

procedure TEvexArithmeticTests.RejectCrossForms;
var
  N, W, Kind, F, Other: Integer;
  Ops: TArray<TX86Operand>;
  Raised: Boolean;
begin
  for N := 0 to High(Names) do
    for W := 0 to 2 do
      for Kind := 0 to 2 do
      begin
        F := FormStarts[N] + W * 3 + Kind;
        Ops := OperandsFor(N, W, Kind);
        for Other := FormStarts[N] to FormStarts[N] + 8 do
          if Other <> F then
          begin
            Raised := False;
            try TEvexInstructionEncoder.EncodeForm(Other, Ops, O(1, False, Kind = 2));
            except on EX86EvexError do Raised := True; end;
            Assert.IsTrue(Raised, 'Cross-form encoding must fail');
          end;
      end;
end;

procedure TEvexArithmeticTests.RejectUnknownAndScalarNames;
begin
  Reject('', [V(0), V(1), V(2)], O);
  Reject('unknown', [V(0), V(1), V(2)], O);
  Reject('vfmadd132ss', [V(0, xrw128), V(1, xrw128), V(2, xrw128)], O);
  Reject('vfmadd213sd', [V(0, xrw128), V(1, xrw128), V(2, xrw128)], O);
  Reject('vfmadd231ph', [V(0, xrw128), V(1, xrw128), V(2, xrw128)], O);
  Reject('vfmsub132ss', [V(0, xrw128), V(1, xrw128), V(2, xrw128)], O);
  Reject('vfnmadd213sd', [V(0, xrw128), V(1, xrw128), V(2, xrw128)], O);
  Reject('vfnmsub231ss', [V(0, xrw128), V(1, xrw128), V(2, xrw128)], O);
  Reject('vmulss', [V(0, xrw128), V(1, xrw128), V(2, xrw128)], O);
  Reject('vdivsd', [V(0, xrw128), V(1, xrw128), V(2, xrw128)], O);
end;

procedure TEvexArithmeticTests.RegisterBytes;
begin
  CheckBytes([$62, $F1, $74, $08, $59, $C2], Encode(210, 'vmulps', [V(0, xrw128), V(1, xrw128), V(2, xrw128)], O(0, False, False), erNone));
  CheckBytes([$62, $F1, $74, $8B, $59, $C2], Encode(210, 'vmulps', [V(0, xrw128), V(1, xrw128), V(2, xrw128)], O(3, True, False), erNone));
  CheckBytes([$62, $F1, $74, $28, $59, $C2], Encode(213, 'vmulps', [V(0, xrw256), V(1, xrw256), V(2, xrw256)], O(0, False, False), erNone));
  CheckBytes([$62, $F1, $74, $AB, $59, $C2], Encode(213, 'vmulps', [V(0, xrw256), V(1, xrw256), V(2, xrw256)], O(3, True, False), erNone));
  CheckBytes([$62, $F1, $74, $48, $59, $C2], Encode(216, 'vmulps', [V(0, xrw512), V(1, xrw512), V(2, xrw512)], O(0, False, False), erNone));
  CheckBytes([$62, $F1, $74, $CB, $59, $C2], Encode(216, 'vmulps', [V(0, xrw512), V(1, xrw512), V(2, xrw512)], O(3, True, False), erNone));
  CheckBytes([$62, $F1, $F5, $08, $59, $C2], Encode(219, 'vmulpd', [V(0, xrw128), V(1, xrw128), V(2, xrw128)], O(0, False, False), erNone));
  CheckBytes([$62, $F1, $F5, $8B, $59, $C2], Encode(219, 'vmulpd', [V(0, xrw128), V(1, xrw128), V(2, xrw128)], O(3, True, False), erNone));
  CheckBytes([$62, $F1, $F5, $28, $59, $C2], Encode(222, 'vmulpd', [V(0, xrw256), V(1, xrw256), V(2, xrw256)], O(0, False, False), erNone));
  CheckBytes([$62, $F1, $F5, $AB, $59, $C2], Encode(222, 'vmulpd', [V(0, xrw256), V(1, xrw256), V(2, xrw256)], O(3, True, False), erNone));
  CheckBytes([$62, $F1, $F5, $48, $59, $C2], Encode(225, 'vmulpd', [V(0, xrw512), V(1, xrw512), V(2, xrw512)], O(0, False, False), erNone));
  CheckBytes([$62, $F1, $F5, $CB, $59, $C2], Encode(225, 'vmulpd', [V(0, xrw512), V(1, xrw512), V(2, xrw512)], O(3, True, False), erNone));
  CheckBytes([$62, $F1, $74, $08, $5C, $C2], Encode(228, 'vsubps', [V(0, xrw128), V(1, xrw128), V(2, xrw128)], O(0, False, False), erNone));
  CheckBytes([$62, $F1, $74, $8B, $5C, $C2], Encode(228, 'vsubps', [V(0, xrw128), V(1, xrw128), V(2, xrw128)], O(3, True, False), erNone));
  CheckBytes([$62, $F1, $74, $28, $5C, $C2], Encode(231, 'vsubps', [V(0, xrw256), V(1, xrw256), V(2, xrw256)], O(0, False, False), erNone));
  CheckBytes([$62, $F1, $74, $AB, $5C, $C2], Encode(231, 'vsubps', [V(0, xrw256), V(1, xrw256), V(2, xrw256)], O(3, True, False), erNone));
  CheckBytes([$62, $F1, $74, $48, $5C, $C2], Encode(234, 'vsubps', [V(0, xrw512), V(1, xrw512), V(2, xrw512)], O(0, False, False), erNone));
  CheckBytes([$62, $F1, $74, $CB, $5C, $C2], Encode(234, 'vsubps', [V(0, xrw512), V(1, xrw512), V(2, xrw512)], O(3, True, False), erNone));
  CheckBytes([$62, $F1, $F5, $08, $5C, $C2], Encode(237, 'vsubpd', [V(0, xrw128), V(1, xrw128), V(2, xrw128)], O(0, False, False), erNone));
  CheckBytes([$62, $F1, $F5, $8B, $5C, $C2], Encode(237, 'vsubpd', [V(0, xrw128), V(1, xrw128), V(2, xrw128)], O(3, True, False), erNone));
  CheckBytes([$62, $F1, $F5, $28, $5C, $C2], Encode(240, 'vsubpd', [V(0, xrw256), V(1, xrw256), V(2, xrw256)], O(0, False, False), erNone));
  CheckBytes([$62, $F1, $F5, $AB, $5C, $C2], Encode(240, 'vsubpd', [V(0, xrw256), V(1, xrw256), V(2, xrw256)], O(3, True, False), erNone));
  CheckBytes([$62, $F1, $F5, $48, $5C, $C2], Encode(243, 'vsubpd', [V(0, xrw512), V(1, xrw512), V(2, xrw512)], O(0, False, False), erNone));
  CheckBytes([$62, $F1, $F5, $CB, $5C, $C2], Encode(243, 'vsubpd', [V(0, xrw512), V(1, xrw512), V(2, xrw512)], O(3, True, False), erNone));
  CheckBytes([$62, $F1, $74, $08, $5E, $C2], Encode(246, 'vdivps', [V(0, xrw128), V(1, xrw128), V(2, xrw128)], O(0, False, False), erNone));
  CheckBytes([$62, $F1, $74, $8B, $5E, $C2], Encode(246, 'vdivps', [V(0, xrw128), V(1, xrw128), V(2, xrw128)], O(3, True, False), erNone));
  CheckBytes([$62, $F1, $74, $28, $5E, $C2], Encode(249, 'vdivps', [V(0, xrw256), V(1, xrw256), V(2, xrw256)], O(0, False, False), erNone));
  CheckBytes([$62, $F1, $74, $AB, $5E, $C2], Encode(249, 'vdivps', [V(0, xrw256), V(1, xrw256), V(2, xrw256)], O(3, True, False), erNone));
  CheckBytes([$62, $F1, $74, $48, $5E, $C2], Encode(252, 'vdivps', [V(0, xrw512), V(1, xrw512), V(2, xrw512)], O(0, False, False), erNone));
  CheckBytes([$62, $F1, $74, $CB, $5E, $C2], Encode(252, 'vdivps', [V(0, xrw512), V(1, xrw512), V(2, xrw512)], O(3, True, False), erNone));
  CheckBytes([$62, $F1, $F5, $08, $5E, $C2], Encode(255, 'vdivpd', [V(0, xrw128), V(1, xrw128), V(2, xrw128)], O(0, False, False), erNone));
  CheckBytes([$62, $F1, $F5, $8B, $5E, $C2], Encode(255, 'vdivpd', [V(0, xrw128), V(1, xrw128), V(2, xrw128)], O(3, True, False), erNone));
  CheckBytes([$62, $F1, $F5, $28, $5E, $C2], Encode(258, 'vdivpd', [V(0, xrw256), V(1, xrw256), V(2, xrw256)], O(0, False, False), erNone));
  CheckBytes([$62, $F1, $F5, $AB, $5E, $C2], Encode(258, 'vdivpd', [V(0, xrw256), V(1, xrw256), V(2, xrw256)], O(3, True, False), erNone));
  CheckBytes([$62, $F1, $F5, $48, $5E, $C2], Encode(261, 'vdivpd', [V(0, xrw512), V(1, xrw512), V(2, xrw512)], O(0, False, False), erNone));
  CheckBytes([$62, $F1, $F5, $CB, $5E, $C2], Encode(261, 'vdivpd', [V(0, xrw512), V(1, xrw512), V(2, xrw512)], O(3, True, False), erNone));
end;

procedure TEvexArithmeticTests.MemoryBytes;
begin
  CheckBytes([$62, $81, $6C, $00, $59, $4C, $A5, $01], Encode(211, 'vmulps', [V(17, xrw128), V(18, xrw128), M(TX86Address.BaseIndex(TX86RegisterRef.Gp(13, xrw64), TX86RegisterRef.Gp(12, xrw64), xs4, 16, xas64), xms128)], O(0, False, False), erNone));
  CheckBytes([$62, $81, $6C, $83, $59, $4C, $A5, $01], Encode(211, 'vmulps', [V(17, xrw128), V(18, xrw128), M(TX86Address.BaseIndex(TX86RegisterRef.Gp(13, xrw64), TX86RegisterRef.Gp(12, xrw64), xs4, 16, xas64), xms128)], O(3, True, False), erNone));
  CheckBytes([$62, $81, $6C, $20, $59, $4C, $A5, $01], Encode(214, 'vmulps', [V(17, xrw256), V(18, xrw256), M(TX86Address.BaseIndex(TX86RegisterRef.Gp(13, xrw64), TX86RegisterRef.Gp(12, xrw64), xs4, 32, xas64), xms256)], O(0, False, False), erNone));
  CheckBytes([$62, $81, $6C, $A3, $59, $4C, $A5, $01], Encode(214, 'vmulps', [V(17, xrw256), V(18, xrw256), M(TX86Address.BaseIndex(TX86RegisterRef.Gp(13, xrw64), TX86RegisterRef.Gp(12, xrw64), xs4, 32, xas64), xms256)], O(3, True, False), erNone));
  CheckBytes([$62, $81, $6C, $40, $59, $4C, $A5, $01], Encode(217, 'vmulps', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseIndex(TX86RegisterRef.Gp(13, xrw64), TX86RegisterRef.Gp(12, xrw64), xs4, 64, xas64), xms512)], O(0, False, False), erNone));
  CheckBytes([$62, $81, $6C, $C3, $59, $4C, $A5, $01], Encode(217, 'vmulps', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseIndex(TX86RegisterRef.Gp(13, xrw64), TX86RegisterRef.Gp(12, xrw64), xs4, 64, xas64), xms512)], O(3, True, False), erNone));
  CheckBytes([$62, $81, $ED, $00, $59, $4C, $A5, $01], Encode(220, 'vmulpd', [V(17, xrw128), V(18, xrw128), M(TX86Address.BaseIndex(TX86RegisterRef.Gp(13, xrw64), TX86RegisterRef.Gp(12, xrw64), xs4, 16, xas64), xms128)], O(0, False, False), erNone));
  CheckBytes([$62, $81, $ED, $83, $59, $4C, $A5, $01], Encode(220, 'vmulpd', [V(17, xrw128), V(18, xrw128), M(TX86Address.BaseIndex(TX86RegisterRef.Gp(13, xrw64), TX86RegisterRef.Gp(12, xrw64), xs4, 16, xas64), xms128)], O(3, True, False), erNone));
  CheckBytes([$62, $81, $ED, $20, $59, $4C, $A5, $01], Encode(223, 'vmulpd', [V(17, xrw256), V(18, xrw256), M(TX86Address.BaseIndex(TX86RegisterRef.Gp(13, xrw64), TX86RegisterRef.Gp(12, xrw64), xs4, 32, xas64), xms256)], O(0, False, False), erNone));
  CheckBytes([$62, $81, $ED, $A3, $59, $4C, $A5, $01], Encode(223, 'vmulpd', [V(17, xrw256), V(18, xrw256), M(TX86Address.BaseIndex(TX86RegisterRef.Gp(13, xrw64), TX86RegisterRef.Gp(12, xrw64), xs4, 32, xas64), xms256)], O(3, True, False), erNone));
  CheckBytes([$62, $81, $ED, $40, $59, $4C, $A5, $01], Encode(226, 'vmulpd', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseIndex(TX86RegisterRef.Gp(13, xrw64), TX86RegisterRef.Gp(12, xrw64), xs4, 64, xas64), xms512)], O(0, False, False), erNone));
  CheckBytes([$62, $81, $ED, $C3, $59, $4C, $A5, $01], Encode(226, 'vmulpd', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseIndex(TX86RegisterRef.Gp(13, xrw64), TX86RegisterRef.Gp(12, xrw64), xs4, 64, xas64), xms512)], O(3, True, False), erNone));
  CheckBytes([$62, $81, $6C, $00, $5C, $4C, $A5, $01], Encode(229, 'vsubps', [V(17, xrw128), V(18, xrw128), M(TX86Address.BaseIndex(TX86RegisterRef.Gp(13, xrw64), TX86RegisterRef.Gp(12, xrw64), xs4, 16, xas64), xms128)], O(0, False, False), erNone));
  CheckBytes([$62, $81, $6C, $83, $5C, $4C, $A5, $01], Encode(229, 'vsubps', [V(17, xrw128), V(18, xrw128), M(TX86Address.BaseIndex(TX86RegisterRef.Gp(13, xrw64), TX86RegisterRef.Gp(12, xrw64), xs4, 16, xas64), xms128)], O(3, True, False), erNone));
  CheckBytes([$62, $81, $6C, $20, $5C, $4C, $A5, $01], Encode(232, 'vsubps', [V(17, xrw256), V(18, xrw256), M(TX86Address.BaseIndex(TX86RegisterRef.Gp(13, xrw64), TX86RegisterRef.Gp(12, xrw64), xs4, 32, xas64), xms256)], O(0, False, False), erNone));
  CheckBytes([$62, $81, $6C, $A3, $5C, $4C, $A5, $01], Encode(232, 'vsubps', [V(17, xrw256), V(18, xrw256), M(TX86Address.BaseIndex(TX86RegisterRef.Gp(13, xrw64), TX86RegisterRef.Gp(12, xrw64), xs4, 32, xas64), xms256)], O(3, True, False), erNone));
  CheckBytes([$62, $81, $6C, $40, $5C, $4C, $A5, $01], Encode(235, 'vsubps', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseIndex(TX86RegisterRef.Gp(13, xrw64), TX86RegisterRef.Gp(12, xrw64), xs4, 64, xas64), xms512)], O(0, False, False), erNone));
  CheckBytes([$62, $81, $6C, $C3, $5C, $4C, $A5, $01], Encode(235, 'vsubps', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseIndex(TX86RegisterRef.Gp(13, xrw64), TX86RegisterRef.Gp(12, xrw64), xs4, 64, xas64), xms512)], O(3, True, False), erNone));
  CheckBytes([$62, $81, $ED, $00, $5C, $4C, $A5, $01], Encode(238, 'vsubpd', [V(17, xrw128), V(18, xrw128), M(TX86Address.BaseIndex(TX86RegisterRef.Gp(13, xrw64), TX86RegisterRef.Gp(12, xrw64), xs4, 16, xas64), xms128)], O(0, False, False), erNone));
  CheckBytes([$62, $81, $ED, $83, $5C, $4C, $A5, $01], Encode(238, 'vsubpd', [V(17, xrw128), V(18, xrw128), M(TX86Address.BaseIndex(TX86RegisterRef.Gp(13, xrw64), TX86RegisterRef.Gp(12, xrw64), xs4, 16, xas64), xms128)], O(3, True, False), erNone));
  CheckBytes([$62, $81, $ED, $20, $5C, $4C, $A5, $01], Encode(241, 'vsubpd', [V(17, xrw256), V(18, xrw256), M(TX86Address.BaseIndex(TX86RegisterRef.Gp(13, xrw64), TX86RegisterRef.Gp(12, xrw64), xs4, 32, xas64), xms256)], O(0, False, False), erNone));
  CheckBytes([$62, $81, $ED, $A3, $5C, $4C, $A5, $01], Encode(241, 'vsubpd', [V(17, xrw256), V(18, xrw256), M(TX86Address.BaseIndex(TX86RegisterRef.Gp(13, xrw64), TX86RegisterRef.Gp(12, xrw64), xs4, 32, xas64), xms256)], O(3, True, False), erNone));
  CheckBytes([$62, $81, $ED, $40, $5C, $4C, $A5, $01], Encode(244, 'vsubpd', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseIndex(TX86RegisterRef.Gp(13, xrw64), TX86RegisterRef.Gp(12, xrw64), xs4, 64, xas64), xms512)], O(0, False, False), erNone));
  CheckBytes([$62, $81, $ED, $C3, $5C, $4C, $A5, $01], Encode(244, 'vsubpd', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseIndex(TX86RegisterRef.Gp(13, xrw64), TX86RegisterRef.Gp(12, xrw64), xs4, 64, xas64), xms512)], O(3, True, False), erNone));
  CheckBytes([$62, $81, $6C, $00, $5E, $4C, $A5, $01], Encode(247, 'vdivps', [V(17, xrw128), V(18, xrw128), M(TX86Address.BaseIndex(TX86RegisterRef.Gp(13, xrw64), TX86RegisterRef.Gp(12, xrw64), xs4, 16, xas64), xms128)], O(0, False, False), erNone));
  CheckBytes([$62, $81, $6C, $83, $5E, $4C, $A5, $01], Encode(247, 'vdivps', [V(17, xrw128), V(18, xrw128), M(TX86Address.BaseIndex(TX86RegisterRef.Gp(13, xrw64), TX86RegisterRef.Gp(12, xrw64), xs4, 16, xas64), xms128)], O(3, True, False), erNone));
  CheckBytes([$62, $81, $6C, $20, $5E, $4C, $A5, $01], Encode(250, 'vdivps', [V(17, xrw256), V(18, xrw256), M(TX86Address.BaseIndex(TX86RegisterRef.Gp(13, xrw64), TX86RegisterRef.Gp(12, xrw64), xs4, 32, xas64), xms256)], O(0, False, False), erNone));
  CheckBytes([$62, $81, $6C, $A3, $5E, $4C, $A5, $01], Encode(250, 'vdivps', [V(17, xrw256), V(18, xrw256), M(TX86Address.BaseIndex(TX86RegisterRef.Gp(13, xrw64), TX86RegisterRef.Gp(12, xrw64), xs4, 32, xas64), xms256)], O(3, True, False), erNone));
  CheckBytes([$62, $81, $6C, $40, $5E, $4C, $A5, $01], Encode(253, 'vdivps', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseIndex(TX86RegisterRef.Gp(13, xrw64), TX86RegisterRef.Gp(12, xrw64), xs4, 64, xas64), xms512)], O(0, False, False), erNone));
  CheckBytes([$62, $81, $6C, $C3, $5E, $4C, $A5, $01], Encode(253, 'vdivps', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseIndex(TX86RegisterRef.Gp(13, xrw64), TX86RegisterRef.Gp(12, xrw64), xs4, 64, xas64), xms512)], O(3, True, False), erNone));
  CheckBytes([$62, $81, $ED, $00, $5E, $4C, $A5, $01], Encode(256, 'vdivpd', [V(17, xrw128), V(18, xrw128), M(TX86Address.BaseIndex(TX86RegisterRef.Gp(13, xrw64), TX86RegisterRef.Gp(12, xrw64), xs4, 16, xas64), xms128)], O(0, False, False), erNone));
  CheckBytes([$62, $81, $ED, $83, $5E, $4C, $A5, $01], Encode(256, 'vdivpd', [V(17, xrw128), V(18, xrw128), M(TX86Address.BaseIndex(TX86RegisterRef.Gp(13, xrw64), TX86RegisterRef.Gp(12, xrw64), xs4, 16, xas64), xms128)], O(3, True, False), erNone));
  CheckBytes([$62, $81, $ED, $20, $5E, $4C, $A5, $01], Encode(259, 'vdivpd', [V(17, xrw256), V(18, xrw256), M(TX86Address.BaseIndex(TX86RegisterRef.Gp(13, xrw64), TX86RegisterRef.Gp(12, xrw64), xs4, 32, xas64), xms256)], O(0, False, False), erNone));
  CheckBytes([$62, $81, $ED, $A3, $5E, $4C, $A5, $01], Encode(259, 'vdivpd', [V(17, xrw256), V(18, xrw256), M(TX86Address.BaseIndex(TX86RegisterRef.Gp(13, xrw64), TX86RegisterRef.Gp(12, xrw64), xs4, 32, xas64), xms256)], O(3, True, False), erNone));
  CheckBytes([$62, $81, $ED, $40, $5E, $4C, $A5, $01], Encode(262, 'vdivpd', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseIndex(TX86RegisterRef.Gp(13, xrw64), TX86RegisterRef.Gp(12, xrw64), xs4, 64, xas64), xms512)], O(0, False, False), erNone));
  CheckBytes([$62, $81, $ED, $C3, $5E, $4C, $A5, $01], Encode(262, 'vdivpd', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseIndex(TX86RegisterRef.Gp(13, xrw64), TX86RegisterRef.Gp(12, xrw64), xs4, 64, xas64), xms512)], O(3, True, False), erNone));
end;

procedure TEvexArithmeticTests.BroadcastBytes;
begin
  CheckBytes([$62, $C1, $6C, $10, $59, $4C, $24, $01], Encode(212, 'vmulps', [V(17, xrw128), V(18, xrw128), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(12, xrw64), 4, xas64), xms32)], O(0, False, True), erNone));
  CheckBytes([$62, $C1, $6C, $93, $59, $4C, $24, $01], Encode(212, 'vmulps', [V(17, xrw128), V(18, xrw128), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(12, xrw64), 4, xas64), xms32)], O(3, True, True), erNone));
  CheckBytes([$62, $C1, $6C, $30, $59, $4C, $24, $01], Encode(215, 'vmulps', [V(17, xrw256), V(18, xrw256), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(12, xrw64), 4, xas64), xms32)], O(0, False, True), erNone));
  CheckBytes([$62, $C1, $6C, $B3, $59, $4C, $24, $01], Encode(215, 'vmulps', [V(17, xrw256), V(18, xrw256), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(12, xrw64), 4, xas64), xms32)], O(3, True, True), erNone));
  CheckBytes([$62, $C1, $6C, $50, $59, $4C, $24, $01], Encode(218, 'vmulps', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(12, xrw64), 4, xas64), xms32)], O(0, False, True), erNone));
  CheckBytes([$62, $C1, $6C, $D3, $59, $4C, $24, $01], Encode(218, 'vmulps', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(12, xrw64), 4, xas64), xms32)], O(3, True, True), erNone));
  CheckBytes([$62, $C1, $ED, $10, $59, $4C, $24, $01], Encode(221, 'vmulpd', [V(17, xrw128), V(18, xrw128), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(12, xrw64), 8, xas64), xms64)], O(0, False, True), erNone));
  CheckBytes([$62, $C1, $ED, $93, $59, $4C, $24, $01], Encode(221, 'vmulpd', [V(17, xrw128), V(18, xrw128), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(12, xrw64), 8, xas64), xms64)], O(3, True, True), erNone));
  CheckBytes([$62, $C1, $ED, $30, $59, $4C, $24, $01], Encode(224, 'vmulpd', [V(17, xrw256), V(18, xrw256), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(12, xrw64), 8, xas64), xms64)], O(0, False, True), erNone));
  CheckBytes([$62, $C1, $ED, $B3, $59, $4C, $24, $01], Encode(224, 'vmulpd', [V(17, xrw256), V(18, xrw256), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(12, xrw64), 8, xas64), xms64)], O(3, True, True), erNone));
  CheckBytes([$62, $C1, $ED, $50, $59, $4C, $24, $01], Encode(227, 'vmulpd', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(12, xrw64), 8, xas64), xms64)], O(0, False, True), erNone));
  CheckBytes([$62, $C1, $ED, $D3, $59, $4C, $24, $01], Encode(227, 'vmulpd', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(12, xrw64), 8, xas64), xms64)], O(3, True, True), erNone));
  CheckBytes([$62, $C1, $6C, $10, $5C, $4C, $24, $01], Encode(230, 'vsubps', [V(17, xrw128), V(18, xrw128), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(12, xrw64), 4, xas64), xms32)], O(0, False, True), erNone));
  CheckBytes([$62, $C1, $6C, $93, $5C, $4C, $24, $01], Encode(230, 'vsubps', [V(17, xrw128), V(18, xrw128), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(12, xrw64), 4, xas64), xms32)], O(3, True, True), erNone));
  CheckBytes([$62, $C1, $6C, $30, $5C, $4C, $24, $01], Encode(233, 'vsubps', [V(17, xrw256), V(18, xrw256), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(12, xrw64), 4, xas64), xms32)], O(0, False, True), erNone));
  CheckBytes([$62, $C1, $6C, $B3, $5C, $4C, $24, $01], Encode(233, 'vsubps', [V(17, xrw256), V(18, xrw256), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(12, xrw64), 4, xas64), xms32)], O(3, True, True), erNone));
  CheckBytes([$62, $C1, $6C, $50, $5C, $4C, $24, $01], Encode(236, 'vsubps', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(12, xrw64), 4, xas64), xms32)], O(0, False, True), erNone));
  CheckBytes([$62, $C1, $6C, $D3, $5C, $4C, $24, $01], Encode(236, 'vsubps', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(12, xrw64), 4, xas64), xms32)], O(3, True, True), erNone));
  CheckBytes([$62, $C1, $ED, $10, $5C, $4C, $24, $01], Encode(239, 'vsubpd', [V(17, xrw128), V(18, xrw128), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(12, xrw64), 8, xas64), xms64)], O(0, False, True), erNone));
  CheckBytes([$62, $C1, $ED, $93, $5C, $4C, $24, $01], Encode(239, 'vsubpd', [V(17, xrw128), V(18, xrw128), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(12, xrw64), 8, xas64), xms64)], O(3, True, True), erNone));
  CheckBytes([$62, $C1, $ED, $30, $5C, $4C, $24, $01], Encode(242, 'vsubpd', [V(17, xrw256), V(18, xrw256), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(12, xrw64), 8, xas64), xms64)], O(0, False, True), erNone));
  CheckBytes([$62, $C1, $ED, $B3, $5C, $4C, $24, $01], Encode(242, 'vsubpd', [V(17, xrw256), V(18, xrw256), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(12, xrw64), 8, xas64), xms64)], O(3, True, True), erNone));
  CheckBytes([$62, $C1, $ED, $50, $5C, $4C, $24, $01], Encode(245, 'vsubpd', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(12, xrw64), 8, xas64), xms64)], O(0, False, True), erNone));
  CheckBytes([$62, $C1, $ED, $D3, $5C, $4C, $24, $01], Encode(245, 'vsubpd', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(12, xrw64), 8, xas64), xms64)], O(3, True, True), erNone));
  CheckBytes([$62, $C1, $6C, $10, $5E, $4C, $24, $01], Encode(248, 'vdivps', [V(17, xrw128), V(18, xrw128), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(12, xrw64), 4, xas64), xms32)], O(0, False, True), erNone));
  CheckBytes([$62, $C1, $6C, $93, $5E, $4C, $24, $01], Encode(248, 'vdivps', [V(17, xrw128), V(18, xrw128), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(12, xrw64), 4, xas64), xms32)], O(3, True, True), erNone));
  CheckBytes([$62, $C1, $6C, $30, $5E, $4C, $24, $01], Encode(251, 'vdivps', [V(17, xrw256), V(18, xrw256), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(12, xrw64), 4, xas64), xms32)], O(0, False, True), erNone));
  CheckBytes([$62, $C1, $6C, $B3, $5E, $4C, $24, $01], Encode(251, 'vdivps', [V(17, xrw256), V(18, xrw256), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(12, xrw64), 4, xas64), xms32)], O(3, True, True), erNone));
  CheckBytes([$62, $C1, $6C, $50, $5E, $4C, $24, $01], Encode(254, 'vdivps', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(12, xrw64), 4, xas64), xms32)], O(0, False, True), erNone));
  CheckBytes([$62, $C1, $6C, $D3, $5E, $4C, $24, $01], Encode(254, 'vdivps', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(12, xrw64), 4, xas64), xms32)], O(3, True, True), erNone));
  CheckBytes([$62, $C1, $ED, $10, $5E, $4C, $24, $01], Encode(257, 'vdivpd', [V(17, xrw128), V(18, xrw128), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(12, xrw64), 8, xas64), xms64)], O(0, False, True), erNone));
  CheckBytes([$62, $C1, $ED, $93, $5E, $4C, $24, $01], Encode(257, 'vdivpd', [V(17, xrw128), V(18, xrw128), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(12, xrw64), 8, xas64), xms64)], O(3, True, True), erNone));
  CheckBytes([$62, $C1, $ED, $30, $5E, $4C, $24, $01], Encode(260, 'vdivpd', [V(17, xrw256), V(18, xrw256), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(12, xrw64), 8, xas64), xms64)], O(0, False, True), erNone));
  CheckBytes([$62, $C1, $ED, $B3, $5E, $4C, $24, $01], Encode(260, 'vdivpd', [V(17, xrw256), V(18, xrw256), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(12, xrw64), 8, xas64), xms64)], O(3, True, True), erNone));
  CheckBytes([$62, $C1, $ED, $50, $5E, $4C, $24, $01], Encode(263, 'vdivpd', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(12, xrw64), 8, xas64), xms64)], O(0, False, True), erNone));
  CheckBytes([$62, $C1, $ED, $D3, $5E, $4C, $24, $01], Encode(263, 'vdivpd', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(12, xrw64), 8, xas64), xms64)], O(3, True, True), erNone));
end;

procedure TEvexArithmeticTests.FullTupleBoundaries;
begin
  CheckBytes([$62, $C1, $6C, $07, $59, $4D, $80], Encode(211, 'vmulps', [V(17, xrw128), V(18, xrw128), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), -2048, xas64), xms128)], O(7, False, False), erNone));
  CheckBytes([$62, $C1, $6C, $07, $59, $4D, $7F], Encode(211, 'vmulps', [V(17, xrw128), V(18, xrw128), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 2032, xas64), xms128)], O(7, False, False), erNone));
  CheckBytes([$62, $C1, $6C, $07, $59, $8D, $F0, $F7, $FF, $FF], Encode(211, 'vmulps', [V(17, xrw128), V(18, xrw128), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), -2064, xas64), xms128)], O(7, False, False), erNone));
  CheckBytes([$62, $C1, $6C, $07, $59, $8D, $00, $08, $00, $00], Encode(211, 'vmulps', [V(17, xrw128), V(18, xrw128), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 2048, xas64), xms128)], O(7, False, False), erNone));
  CheckBytes([$62, $C1, $6C, $07, $59, $8D, $11, $00, $00, $00], Encode(211, 'vmulps', [V(17, xrw128), V(18, xrw128), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 17, xas64), xms128)], O(7, False, False), erNone));
  CheckBytes([$62, $C1, $6C, $27, $59, $4D, $80], Encode(214, 'vmulps', [V(17, xrw256), V(18, xrw256), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), -4096, xas64), xms256)], O(7, False, False), erNone));
  CheckBytes([$62, $C1, $6C, $27, $59, $4D, $7F], Encode(214, 'vmulps', [V(17, xrw256), V(18, xrw256), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 4064, xas64), xms256)], O(7, False, False), erNone));
  CheckBytes([$62, $C1, $6C, $27, $59, $8D, $E0, $EF, $FF, $FF], Encode(214, 'vmulps', [V(17, xrw256), V(18, xrw256), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), -4128, xas64), xms256)], O(7, False, False), erNone));
  CheckBytes([$62, $C1, $6C, $27, $59, $8D, $00, $10, $00, $00], Encode(214, 'vmulps', [V(17, xrw256), V(18, xrw256), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 4096, xas64), xms256)], O(7, False, False), erNone));
  CheckBytes([$62, $C1, $6C, $27, $59, $8D, $21, $00, $00, $00], Encode(214, 'vmulps', [V(17, xrw256), V(18, xrw256), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 33, xas64), xms256)], O(7, False, False), erNone));
  CheckBytes([$62, $C1, $6C, $47, $59, $4D, $80], Encode(217, 'vmulps', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), -8192, xas64), xms512)], O(7, False, False), erNone));
  CheckBytes([$62, $C1, $6C, $47, $59, $4D, $7F], Encode(217, 'vmulps', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 8128, xas64), xms512)], O(7, False, False), erNone));
  CheckBytes([$62, $C1, $6C, $47, $59, $8D, $C0, $DF, $FF, $FF], Encode(217, 'vmulps', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), -8256, xas64), xms512)], O(7, False, False), erNone));
  CheckBytes([$62, $C1, $6C, $47, $59, $8D, $00, $20, $00, $00], Encode(217, 'vmulps', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 8192, xas64), xms512)], O(7, False, False), erNone));
  CheckBytes([$62, $C1, $6C, $47, $59, $8D, $41, $00, $00, $00], Encode(217, 'vmulps', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 65, xas64), xms512)], O(7, False, False), erNone));
  CheckBytes([$62, $C1, $ED, $07, $59, $4D, $80], Encode(220, 'vmulpd', [V(17, xrw128), V(18, xrw128), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), -2048, xas64), xms128)], O(7, False, False), erNone));
  CheckBytes([$62, $C1, $ED, $07, $59, $4D, $7F], Encode(220, 'vmulpd', [V(17, xrw128), V(18, xrw128), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 2032, xas64), xms128)], O(7, False, False), erNone));
  CheckBytes([$62, $C1, $ED, $07, $59, $8D, $F0, $F7, $FF, $FF], Encode(220, 'vmulpd', [V(17, xrw128), V(18, xrw128), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), -2064, xas64), xms128)], O(7, False, False), erNone));
  CheckBytes([$62, $C1, $ED, $07, $59, $8D, $00, $08, $00, $00], Encode(220, 'vmulpd', [V(17, xrw128), V(18, xrw128), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 2048, xas64), xms128)], O(7, False, False), erNone));
  CheckBytes([$62, $C1, $ED, $07, $59, $8D, $11, $00, $00, $00], Encode(220, 'vmulpd', [V(17, xrw128), V(18, xrw128), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 17, xas64), xms128)], O(7, False, False), erNone));
  CheckBytes([$62, $C1, $ED, $27, $59, $4D, $80], Encode(223, 'vmulpd', [V(17, xrw256), V(18, xrw256), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), -4096, xas64), xms256)], O(7, False, False), erNone));
  CheckBytes([$62, $C1, $ED, $27, $59, $4D, $7F], Encode(223, 'vmulpd', [V(17, xrw256), V(18, xrw256), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 4064, xas64), xms256)], O(7, False, False), erNone));
  CheckBytes([$62, $C1, $ED, $27, $59, $8D, $E0, $EF, $FF, $FF], Encode(223, 'vmulpd', [V(17, xrw256), V(18, xrw256), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), -4128, xas64), xms256)], O(7, False, False), erNone));
  CheckBytes([$62, $C1, $ED, $27, $59, $8D, $00, $10, $00, $00], Encode(223, 'vmulpd', [V(17, xrw256), V(18, xrw256), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 4096, xas64), xms256)], O(7, False, False), erNone));
  CheckBytes([$62, $C1, $ED, $27, $59, $8D, $21, $00, $00, $00], Encode(223, 'vmulpd', [V(17, xrw256), V(18, xrw256), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 33, xas64), xms256)], O(7, False, False), erNone));
  CheckBytes([$62, $C1, $ED, $47, $59, $4D, $80], Encode(226, 'vmulpd', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), -8192, xas64), xms512)], O(7, False, False), erNone));
  CheckBytes([$62, $C1, $ED, $47, $59, $4D, $7F], Encode(226, 'vmulpd', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 8128, xas64), xms512)], O(7, False, False), erNone));
  CheckBytes([$62, $C1, $ED, $47, $59, $8D, $C0, $DF, $FF, $FF], Encode(226, 'vmulpd', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), -8256, xas64), xms512)], O(7, False, False), erNone));
  CheckBytes([$62, $C1, $ED, $47, $59, $8D, $00, $20, $00, $00], Encode(226, 'vmulpd', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 8192, xas64), xms512)], O(7, False, False), erNone));
  CheckBytes([$62, $C1, $ED, $47, $59, $8D, $41, $00, $00, $00], Encode(226, 'vmulpd', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 65, xas64), xms512)], O(7, False, False), erNone));
  CheckBytes([$62, $C1, $6C, $07, $5C, $4D, $80], Encode(229, 'vsubps', [V(17, xrw128), V(18, xrw128), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), -2048, xas64), xms128)], O(7, False, False), erNone));
  CheckBytes([$62, $C1, $6C, $07, $5C, $4D, $7F], Encode(229, 'vsubps', [V(17, xrw128), V(18, xrw128), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 2032, xas64), xms128)], O(7, False, False), erNone));
  CheckBytes([$62, $C1, $6C, $07, $5C, $8D, $F0, $F7, $FF, $FF], Encode(229, 'vsubps', [V(17, xrw128), V(18, xrw128), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), -2064, xas64), xms128)], O(7, False, False), erNone));
  CheckBytes([$62, $C1, $6C, $07, $5C, $8D, $00, $08, $00, $00], Encode(229, 'vsubps', [V(17, xrw128), V(18, xrw128), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 2048, xas64), xms128)], O(7, False, False), erNone));
  CheckBytes([$62, $C1, $6C, $07, $5C, $8D, $11, $00, $00, $00], Encode(229, 'vsubps', [V(17, xrw128), V(18, xrw128), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 17, xas64), xms128)], O(7, False, False), erNone));
  CheckBytes([$62, $C1, $6C, $27, $5C, $4D, $80], Encode(232, 'vsubps', [V(17, xrw256), V(18, xrw256), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), -4096, xas64), xms256)], O(7, False, False), erNone));
  CheckBytes([$62, $C1, $6C, $27, $5C, $4D, $7F], Encode(232, 'vsubps', [V(17, xrw256), V(18, xrw256), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 4064, xas64), xms256)], O(7, False, False), erNone));
  CheckBytes([$62, $C1, $6C, $27, $5C, $8D, $E0, $EF, $FF, $FF], Encode(232, 'vsubps', [V(17, xrw256), V(18, xrw256), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), -4128, xas64), xms256)], O(7, False, False), erNone));
  CheckBytes([$62, $C1, $6C, $27, $5C, $8D, $00, $10, $00, $00], Encode(232, 'vsubps', [V(17, xrw256), V(18, xrw256), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 4096, xas64), xms256)], O(7, False, False), erNone));
  CheckBytes([$62, $C1, $6C, $27, $5C, $8D, $21, $00, $00, $00], Encode(232, 'vsubps', [V(17, xrw256), V(18, xrw256), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 33, xas64), xms256)], O(7, False, False), erNone));
  CheckBytes([$62, $C1, $6C, $47, $5C, $4D, $80], Encode(235, 'vsubps', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), -8192, xas64), xms512)], O(7, False, False), erNone));
  CheckBytes([$62, $C1, $6C, $47, $5C, $4D, $7F], Encode(235, 'vsubps', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 8128, xas64), xms512)], O(7, False, False), erNone));
  CheckBytes([$62, $C1, $6C, $47, $5C, $8D, $C0, $DF, $FF, $FF], Encode(235, 'vsubps', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), -8256, xas64), xms512)], O(7, False, False), erNone));
  CheckBytes([$62, $C1, $6C, $47, $5C, $8D, $00, $20, $00, $00], Encode(235, 'vsubps', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 8192, xas64), xms512)], O(7, False, False), erNone));
  CheckBytes([$62, $C1, $6C, $47, $5C, $8D, $41, $00, $00, $00], Encode(235, 'vsubps', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 65, xas64), xms512)], O(7, False, False), erNone));
  CheckBytes([$62, $C1, $ED, $07, $5C, $4D, $80], Encode(238, 'vsubpd', [V(17, xrw128), V(18, xrw128), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), -2048, xas64), xms128)], O(7, False, False), erNone));
  CheckBytes([$62, $C1, $ED, $07, $5C, $4D, $7F], Encode(238, 'vsubpd', [V(17, xrw128), V(18, xrw128), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 2032, xas64), xms128)], O(7, False, False), erNone));
  CheckBytes([$62, $C1, $ED, $07, $5C, $8D, $F0, $F7, $FF, $FF], Encode(238, 'vsubpd', [V(17, xrw128), V(18, xrw128), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), -2064, xas64), xms128)], O(7, False, False), erNone));
  CheckBytes([$62, $C1, $ED, $07, $5C, $8D, $00, $08, $00, $00], Encode(238, 'vsubpd', [V(17, xrw128), V(18, xrw128), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 2048, xas64), xms128)], O(7, False, False), erNone));
  CheckBytes([$62, $C1, $ED, $07, $5C, $8D, $11, $00, $00, $00], Encode(238, 'vsubpd', [V(17, xrw128), V(18, xrw128), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 17, xas64), xms128)], O(7, False, False), erNone));
  CheckBytes([$62, $C1, $ED, $27, $5C, $4D, $80], Encode(241, 'vsubpd', [V(17, xrw256), V(18, xrw256), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), -4096, xas64), xms256)], O(7, False, False), erNone));
  CheckBytes([$62, $C1, $ED, $27, $5C, $4D, $7F], Encode(241, 'vsubpd', [V(17, xrw256), V(18, xrw256), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 4064, xas64), xms256)], O(7, False, False), erNone));
  CheckBytes([$62, $C1, $ED, $27, $5C, $8D, $E0, $EF, $FF, $FF], Encode(241, 'vsubpd', [V(17, xrw256), V(18, xrw256), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), -4128, xas64), xms256)], O(7, False, False), erNone));
  CheckBytes([$62, $C1, $ED, $27, $5C, $8D, $00, $10, $00, $00], Encode(241, 'vsubpd', [V(17, xrw256), V(18, xrw256), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 4096, xas64), xms256)], O(7, False, False), erNone));
  CheckBytes([$62, $C1, $ED, $27, $5C, $8D, $21, $00, $00, $00], Encode(241, 'vsubpd', [V(17, xrw256), V(18, xrw256), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 33, xas64), xms256)], O(7, False, False), erNone));
  CheckBytes([$62, $C1, $ED, $47, $5C, $4D, $80], Encode(244, 'vsubpd', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), -8192, xas64), xms512)], O(7, False, False), erNone));
  CheckBytes([$62, $C1, $ED, $47, $5C, $4D, $7F], Encode(244, 'vsubpd', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 8128, xas64), xms512)], O(7, False, False), erNone));
  CheckBytes([$62, $C1, $ED, $47, $5C, $8D, $C0, $DF, $FF, $FF], Encode(244, 'vsubpd', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), -8256, xas64), xms512)], O(7, False, False), erNone));
  CheckBytes([$62, $C1, $ED, $47, $5C, $8D, $00, $20, $00, $00], Encode(244, 'vsubpd', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 8192, xas64), xms512)], O(7, False, False), erNone));
  CheckBytes([$62, $C1, $ED, $47, $5C, $8D, $41, $00, $00, $00], Encode(244, 'vsubpd', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 65, xas64), xms512)], O(7, False, False), erNone));
  CheckBytes([$62, $C1, $6C, $07, $5E, $4D, $80], Encode(247, 'vdivps', [V(17, xrw128), V(18, xrw128), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), -2048, xas64), xms128)], O(7, False, False), erNone));
  CheckBytes([$62, $C1, $6C, $07, $5E, $4D, $7F], Encode(247, 'vdivps', [V(17, xrw128), V(18, xrw128), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 2032, xas64), xms128)], O(7, False, False), erNone));
  CheckBytes([$62, $C1, $6C, $07, $5E, $8D, $F0, $F7, $FF, $FF], Encode(247, 'vdivps', [V(17, xrw128), V(18, xrw128), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), -2064, xas64), xms128)], O(7, False, False), erNone));
  CheckBytes([$62, $C1, $6C, $07, $5E, $8D, $00, $08, $00, $00], Encode(247, 'vdivps', [V(17, xrw128), V(18, xrw128), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 2048, xas64), xms128)], O(7, False, False), erNone));
  CheckBytes([$62, $C1, $6C, $07, $5E, $8D, $11, $00, $00, $00], Encode(247, 'vdivps', [V(17, xrw128), V(18, xrw128), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 17, xas64), xms128)], O(7, False, False), erNone));
  CheckBytes([$62, $C1, $6C, $27, $5E, $4D, $80], Encode(250, 'vdivps', [V(17, xrw256), V(18, xrw256), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), -4096, xas64), xms256)], O(7, False, False), erNone));
  CheckBytes([$62, $C1, $6C, $27, $5E, $4D, $7F], Encode(250, 'vdivps', [V(17, xrw256), V(18, xrw256), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 4064, xas64), xms256)], O(7, False, False), erNone));
  CheckBytes([$62, $C1, $6C, $27, $5E, $8D, $E0, $EF, $FF, $FF], Encode(250, 'vdivps', [V(17, xrw256), V(18, xrw256), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), -4128, xas64), xms256)], O(7, False, False), erNone));
  CheckBytes([$62, $C1, $6C, $27, $5E, $8D, $00, $10, $00, $00], Encode(250, 'vdivps', [V(17, xrw256), V(18, xrw256), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 4096, xas64), xms256)], O(7, False, False), erNone));
  CheckBytes([$62, $C1, $6C, $27, $5E, $8D, $21, $00, $00, $00], Encode(250, 'vdivps', [V(17, xrw256), V(18, xrw256), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 33, xas64), xms256)], O(7, False, False), erNone));
  CheckBytes([$62, $C1, $6C, $47, $5E, $4D, $80], Encode(253, 'vdivps', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), -8192, xas64), xms512)], O(7, False, False), erNone));
  CheckBytes([$62, $C1, $6C, $47, $5E, $4D, $7F], Encode(253, 'vdivps', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 8128, xas64), xms512)], O(7, False, False), erNone));
  CheckBytes([$62, $C1, $6C, $47, $5E, $8D, $C0, $DF, $FF, $FF], Encode(253, 'vdivps', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), -8256, xas64), xms512)], O(7, False, False), erNone));
  CheckBytes([$62, $C1, $6C, $47, $5E, $8D, $00, $20, $00, $00], Encode(253, 'vdivps', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 8192, xas64), xms512)], O(7, False, False), erNone));
  CheckBytes([$62, $C1, $6C, $47, $5E, $8D, $41, $00, $00, $00], Encode(253, 'vdivps', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 65, xas64), xms512)], O(7, False, False), erNone));
  CheckBytes([$62, $C1, $ED, $07, $5E, $4D, $80], Encode(256, 'vdivpd', [V(17, xrw128), V(18, xrw128), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), -2048, xas64), xms128)], O(7, False, False), erNone));
  CheckBytes([$62, $C1, $ED, $07, $5E, $4D, $7F], Encode(256, 'vdivpd', [V(17, xrw128), V(18, xrw128), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 2032, xas64), xms128)], O(7, False, False), erNone));
  CheckBytes([$62, $C1, $ED, $07, $5E, $8D, $F0, $F7, $FF, $FF], Encode(256, 'vdivpd', [V(17, xrw128), V(18, xrw128), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), -2064, xas64), xms128)], O(7, False, False), erNone));
  CheckBytes([$62, $C1, $ED, $07, $5E, $8D, $00, $08, $00, $00], Encode(256, 'vdivpd', [V(17, xrw128), V(18, xrw128), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 2048, xas64), xms128)], O(7, False, False), erNone));
  CheckBytes([$62, $C1, $ED, $07, $5E, $8D, $11, $00, $00, $00], Encode(256, 'vdivpd', [V(17, xrw128), V(18, xrw128), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 17, xas64), xms128)], O(7, False, False), erNone));
  CheckBytes([$62, $C1, $ED, $27, $5E, $4D, $80], Encode(259, 'vdivpd', [V(17, xrw256), V(18, xrw256), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), -4096, xas64), xms256)], O(7, False, False), erNone));
  CheckBytes([$62, $C1, $ED, $27, $5E, $4D, $7F], Encode(259, 'vdivpd', [V(17, xrw256), V(18, xrw256), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 4064, xas64), xms256)], O(7, False, False), erNone));
  CheckBytes([$62, $C1, $ED, $27, $5E, $8D, $E0, $EF, $FF, $FF], Encode(259, 'vdivpd', [V(17, xrw256), V(18, xrw256), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), -4128, xas64), xms256)], O(7, False, False), erNone));
  CheckBytes([$62, $C1, $ED, $27, $5E, $8D, $00, $10, $00, $00], Encode(259, 'vdivpd', [V(17, xrw256), V(18, xrw256), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 4096, xas64), xms256)], O(7, False, False), erNone));
  CheckBytes([$62, $C1, $ED, $27, $5E, $8D, $21, $00, $00, $00], Encode(259, 'vdivpd', [V(17, xrw256), V(18, xrw256), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 33, xas64), xms256)], O(7, False, False), erNone));
  CheckBytes([$62, $C1, $ED, $47, $5E, $4D, $80], Encode(262, 'vdivpd', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), -8192, xas64), xms512)], O(7, False, False), erNone));
  CheckBytes([$62, $C1, $ED, $47, $5E, $4D, $7F], Encode(262, 'vdivpd', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 8128, xas64), xms512)], O(7, False, False), erNone));
  CheckBytes([$62, $C1, $ED, $47, $5E, $8D, $C0, $DF, $FF, $FF], Encode(262, 'vdivpd', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), -8256, xas64), xms512)], O(7, False, False), erNone));
  CheckBytes([$62, $C1, $ED, $47, $5E, $8D, $00, $20, $00, $00], Encode(262, 'vdivpd', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 8192, xas64), xms512)], O(7, False, False), erNone));
  CheckBytes([$62, $C1, $ED, $47, $5E, $8D, $41, $00, $00, $00], Encode(262, 'vdivpd', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 65, xas64), xms512)], O(7, False, False), erNone));
end;

procedure TEvexArithmeticTests.RoundingBytes;
begin
  CheckBytes([$62, $81, $6C, $10, $59, $CF], Encode(216, 'vmulps', [V(17, xrw512), V(18, xrw512), V(31, xrw512)], O(0, False, False), erNearest));
  CheckBytes([$62, $81, $6C, $97, $59, $CF], Encode(216, 'vmulps', [V(17, xrw512), V(18, xrw512), V(31, xrw512)], O(7, True, False), erNearest));
  CheckBytes([$62, $81, $6C, $30, $59, $CF], Encode(216, 'vmulps', [V(17, xrw512), V(18, xrw512), V(31, xrw512)], O(0, False, False), erDown));
  CheckBytes([$62, $81, $6C, $B7, $59, $CF], Encode(216, 'vmulps', [V(17, xrw512), V(18, xrw512), V(31, xrw512)], O(7, True, False), erDown));
  CheckBytes([$62, $81, $6C, $50, $59, $CF], Encode(216, 'vmulps', [V(17, xrw512), V(18, xrw512), V(31, xrw512)], O(0, False, False), erUp));
  CheckBytes([$62, $81, $6C, $D7, $59, $CF], Encode(216, 'vmulps', [V(17, xrw512), V(18, xrw512), V(31, xrw512)], O(7, True, False), erUp));
  CheckBytes([$62, $81, $6C, $70, $59, $CF], Encode(216, 'vmulps', [V(17, xrw512), V(18, xrw512), V(31, xrw512)], O(0, False, False), erTruncate));
  CheckBytes([$62, $81, $6C, $F7, $59, $CF], Encode(216, 'vmulps', [V(17, xrw512), V(18, xrw512), V(31, xrw512)], O(7, True, False), erTruncate));
  CheckBytes([$62, $81, $ED, $10, $59, $CF], Encode(225, 'vmulpd', [V(17, xrw512), V(18, xrw512), V(31, xrw512)], O(0, False, False), erNearest));
  CheckBytes([$62, $81, $ED, $97, $59, $CF], Encode(225, 'vmulpd', [V(17, xrw512), V(18, xrw512), V(31, xrw512)], O(7, True, False), erNearest));
  CheckBytes([$62, $81, $ED, $30, $59, $CF], Encode(225, 'vmulpd', [V(17, xrw512), V(18, xrw512), V(31, xrw512)], O(0, False, False), erDown));
  CheckBytes([$62, $81, $ED, $B7, $59, $CF], Encode(225, 'vmulpd', [V(17, xrw512), V(18, xrw512), V(31, xrw512)], O(7, True, False), erDown));
  CheckBytes([$62, $81, $ED, $50, $59, $CF], Encode(225, 'vmulpd', [V(17, xrw512), V(18, xrw512), V(31, xrw512)], O(0, False, False), erUp));
  CheckBytes([$62, $81, $ED, $D7, $59, $CF], Encode(225, 'vmulpd', [V(17, xrw512), V(18, xrw512), V(31, xrw512)], O(7, True, False), erUp));
  CheckBytes([$62, $81, $ED, $70, $59, $CF], Encode(225, 'vmulpd', [V(17, xrw512), V(18, xrw512), V(31, xrw512)], O(0, False, False), erTruncate));
  CheckBytes([$62, $81, $ED, $F7, $59, $CF], Encode(225, 'vmulpd', [V(17, xrw512), V(18, xrw512), V(31, xrw512)], O(7, True, False), erTruncate));
  CheckBytes([$62, $81, $6C, $10, $5C, $CF], Encode(234, 'vsubps', [V(17, xrw512), V(18, xrw512), V(31, xrw512)], O(0, False, False), erNearest));
  CheckBytes([$62, $81, $6C, $97, $5C, $CF], Encode(234, 'vsubps', [V(17, xrw512), V(18, xrw512), V(31, xrw512)], O(7, True, False), erNearest));
  CheckBytes([$62, $81, $6C, $30, $5C, $CF], Encode(234, 'vsubps', [V(17, xrw512), V(18, xrw512), V(31, xrw512)], O(0, False, False), erDown));
  CheckBytes([$62, $81, $6C, $B7, $5C, $CF], Encode(234, 'vsubps', [V(17, xrw512), V(18, xrw512), V(31, xrw512)], O(7, True, False), erDown));
  CheckBytes([$62, $81, $6C, $50, $5C, $CF], Encode(234, 'vsubps', [V(17, xrw512), V(18, xrw512), V(31, xrw512)], O(0, False, False), erUp));
  CheckBytes([$62, $81, $6C, $D7, $5C, $CF], Encode(234, 'vsubps', [V(17, xrw512), V(18, xrw512), V(31, xrw512)], O(7, True, False), erUp));
  CheckBytes([$62, $81, $6C, $70, $5C, $CF], Encode(234, 'vsubps', [V(17, xrw512), V(18, xrw512), V(31, xrw512)], O(0, False, False), erTruncate));
  CheckBytes([$62, $81, $6C, $F7, $5C, $CF], Encode(234, 'vsubps', [V(17, xrw512), V(18, xrw512), V(31, xrw512)], O(7, True, False), erTruncate));
  CheckBytes([$62, $81, $ED, $10, $5C, $CF], Encode(243, 'vsubpd', [V(17, xrw512), V(18, xrw512), V(31, xrw512)], O(0, False, False), erNearest));
  CheckBytes([$62, $81, $ED, $97, $5C, $CF], Encode(243, 'vsubpd', [V(17, xrw512), V(18, xrw512), V(31, xrw512)], O(7, True, False), erNearest));
  CheckBytes([$62, $81, $ED, $30, $5C, $CF], Encode(243, 'vsubpd', [V(17, xrw512), V(18, xrw512), V(31, xrw512)], O(0, False, False), erDown));
  CheckBytes([$62, $81, $ED, $B7, $5C, $CF], Encode(243, 'vsubpd', [V(17, xrw512), V(18, xrw512), V(31, xrw512)], O(7, True, False), erDown));
  CheckBytes([$62, $81, $ED, $50, $5C, $CF], Encode(243, 'vsubpd', [V(17, xrw512), V(18, xrw512), V(31, xrw512)], O(0, False, False), erUp));
  CheckBytes([$62, $81, $ED, $D7, $5C, $CF], Encode(243, 'vsubpd', [V(17, xrw512), V(18, xrw512), V(31, xrw512)], O(7, True, False), erUp));
  CheckBytes([$62, $81, $ED, $70, $5C, $CF], Encode(243, 'vsubpd', [V(17, xrw512), V(18, xrw512), V(31, xrw512)], O(0, False, False), erTruncate));
  CheckBytes([$62, $81, $ED, $F7, $5C, $CF], Encode(243, 'vsubpd', [V(17, xrw512), V(18, xrw512), V(31, xrw512)], O(7, True, False), erTruncate));
  CheckBytes([$62, $81, $6C, $10, $5E, $CF], Encode(252, 'vdivps', [V(17, xrw512), V(18, xrw512), V(31, xrw512)], O(0, False, False), erNearest));
  CheckBytes([$62, $81, $6C, $97, $5E, $CF], Encode(252, 'vdivps', [V(17, xrw512), V(18, xrw512), V(31, xrw512)], O(7, True, False), erNearest));
  CheckBytes([$62, $81, $6C, $30, $5E, $CF], Encode(252, 'vdivps', [V(17, xrw512), V(18, xrw512), V(31, xrw512)], O(0, False, False), erDown));
  CheckBytes([$62, $81, $6C, $B7, $5E, $CF], Encode(252, 'vdivps', [V(17, xrw512), V(18, xrw512), V(31, xrw512)], O(7, True, False), erDown));
  CheckBytes([$62, $81, $6C, $50, $5E, $CF], Encode(252, 'vdivps', [V(17, xrw512), V(18, xrw512), V(31, xrw512)], O(0, False, False), erUp));
  CheckBytes([$62, $81, $6C, $D7, $5E, $CF], Encode(252, 'vdivps', [V(17, xrw512), V(18, xrw512), V(31, xrw512)], O(7, True, False), erUp));
  CheckBytes([$62, $81, $6C, $70, $5E, $CF], Encode(252, 'vdivps', [V(17, xrw512), V(18, xrw512), V(31, xrw512)], O(0, False, False), erTruncate));
  CheckBytes([$62, $81, $6C, $F7, $5E, $CF], Encode(252, 'vdivps', [V(17, xrw512), V(18, xrw512), V(31, xrw512)], O(7, True, False), erTruncate));
  CheckBytes([$62, $81, $ED, $10, $5E, $CF], Encode(261, 'vdivpd', [V(17, xrw512), V(18, xrw512), V(31, xrw512)], O(0, False, False), erNearest));
  CheckBytes([$62, $81, $ED, $97, $5E, $CF], Encode(261, 'vdivpd', [V(17, xrw512), V(18, xrw512), V(31, xrw512)], O(7, True, False), erNearest));
  CheckBytes([$62, $81, $ED, $30, $5E, $CF], Encode(261, 'vdivpd', [V(17, xrw512), V(18, xrw512), V(31, xrw512)], O(0, False, False), erDown));
  CheckBytes([$62, $81, $ED, $B7, $5E, $CF], Encode(261, 'vdivpd', [V(17, xrw512), V(18, xrw512), V(31, xrw512)], O(7, True, False), erDown));
  CheckBytes([$62, $81, $ED, $50, $5E, $CF], Encode(261, 'vdivpd', [V(17, xrw512), V(18, xrw512), V(31, xrw512)], O(0, False, False), erUp));
  CheckBytes([$62, $81, $ED, $D7, $5E, $CF], Encode(261, 'vdivpd', [V(17, xrw512), V(18, xrw512), V(31, xrw512)], O(7, True, False), erUp));
  CheckBytes([$62, $81, $ED, $70, $5E, $CF], Encode(261, 'vdivpd', [V(17, xrw512), V(18, xrw512), V(31, xrw512)], O(0, False, False), erTruncate));
  CheckBytes([$62, $81, $ED, $F7, $5E, $CF], Encode(261, 'vdivpd', [V(17, xrw512), V(18, xrw512), V(31, xrw512)], O(7, True, False), erTruncate));
end;

procedure TEvexArithmeticTests.HighRegisterBytes;
begin
  CheckBytes([$62, $D1, $04, $41, $59, $C0], Encode(216, 'vmulps', [V(0, xrw512), V(31, xrw512), V(8, xrw512)], O(1, False, False), erNone));
  CheckBytes([$62, $D1, $3C, $41, $59, $FF], Encode(216, 'vmulps', [V(7, xrw512), V(24, xrw512), V(15, xrw512)], O(1, False, False), erNone));
  CheckBytes([$62, $31, $44, $41, $59, $C0], Encode(216, 'vmulps', [V(8, xrw512), V(23, xrw512), V(16, xrw512)], O(1, False, False), erNone));
  CheckBytes([$62, $31, $7C, $41, $59, $FF], Encode(216, 'vmulps', [V(15, xrw512), V(16, xrw512), V(23, xrw512)], O(1, False, False), erNone));
  CheckBytes([$62, $81, $04, $49, $59, $C0], Encode(216, 'vmulps', [V(16, xrw512), V(15, xrw512), V(24, xrw512)], O(1, False, False), erNone));
  CheckBytes([$62, $81, $3C, $49, $59, $FF], Encode(216, 'vmulps', [V(23, xrw512), V(8, xrw512), V(31, xrw512)], O(1, False, False), erNone));
  CheckBytes([$62, $61, $44, $49, $59, $C0], Encode(216, 'vmulps', [V(24, xrw512), V(7, xrw512), V(0, xrw512)], O(1, False, False), erNone));
  CheckBytes([$62, $61, $7C, $49, $59, $FF], Encode(216, 'vmulps', [V(31, xrw512), V(0, xrw512), V(7, xrw512)], O(1, False, False), erNone));
  CheckBytes([$62, $D1, $85, $41, $59, $C0], Encode(225, 'vmulpd', [V(0, xrw512), V(31, xrw512), V(8, xrw512)], O(1, False, False), erNone));
  CheckBytes([$62, $D1, $BD, $41, $59, $FF], Encode(225, 'vmulpd', [V(7, xrw512), V(24, xrw512), V(15, xrw512)], O(1, False, False), erNone));
  CheckBytes([$62, $31, $C5, $41, $59, $C0], Encode(225, 'vmulpd', [V(8, xrw512), V(23, xrw512), V(16, xrw512)], O(1, False, False), erNone));
  CheckBytes([$62, $31, $FD, $41, $59, $FF], Encode(225, 'vmulpd', [V(15, xrw512), V(16, xrw512), V(23, xrw512)], O(1, False, False), erNone));
  CheckBytes([$62, $81, $85, $49, $59, $C0], Encode(225, 'vmulpd', [V(16, xrw512), V(15, xrw512), V(24, xrw512)], O(1, False, False), erNone));
  CheckBytes([$62, $81, $BD, $49, $59, $FF], Encode(225, 'vmulpd', [V(23, xrw512), V(8, xrw512), V(31, xrw512)], O(1, False, False), erNone));
  CheckBytes([$62, $61, $C5, $49, $59, $C0], Encode(225, 'vmulpd', [V(24, xrw512), V(7, xrw512), V(0, xrw512)], O(1, False, False), erNone));
  CheckBytes([$62, $61, $FD, $49, $59, $FF], Encode(225, 'vmulpd', [V(31, xrw512), V(0, xrw512), V(7, xrw512)], O(1, False, False), erNone));
  CheckBytes([$62, $D1, $04, $41, $5C, $C0], Encode(234, 'vsubps', [V(0, xrw512), V(31, xrw512), V(8, xrw512)], O(1, False, False), erNone));
  CheckBytes([$62, $D1, $3C, $41, $5C, $FF], Encode(234, 'vsubps', [V(7, xrw512), V(24, xrw512), V(15, xrw512)], O(1, False, False), erNone));
  CheckBytes([$62, $31, $44, $41, $5C, $C0], Encode(234, 'vsubps', [V(8, xrw512), V(23, xrw512), V(16, xrw512)], O(1, False, False), erNone));
  CheckBytes([$62, $31, $7C, $41, $5C, $FF], Encode(234, 'vsubps', [V(15, xrw512), V(16, xrw512), V(23, xrw512)], O(1, False, False), erNone));
  CheckBytes([$62, $81, $04, $49, $5C, $C0], Encode(234, 'vsubps', [V(16, xrw512), V(15, xrw512), V(24, xrw512)], O(1, False, False), erNone));
  CheckBytes([$62, $81, $3C, $49, $5C, $FF], Encode(234, 'vsubps', [V(23, xrw512), V(8, xrw512), V(31, xrw512)], O(1, False, False), erNone));
  CheckBytes([$62, $61, $44, $49, $5C, $C0], Encode(234, 'vsubps', [V(24, xrw512), V(7, xrw512), V(0, xrw512)], O(1, False, False), erNone));
  CheckBytes([$62, $61, $7C, $49, $5C, $FF], Encode(234, 'vsubps', [V(31, xrw512), V(0, xrw512), V(7, xrw512)], O(1, False, False), erNone));
  CheckBytes([$62, $D1, $85, $41, $5C, $C0], Encode(243, 'vsubpd', [V(0, xrw512), V(31, xrw512), V(8, xrw512)], O(1, False, False), erNone));
  CheckBytes([$62, $D1, $BD, $41, $5C, $FF], Encode(243, 'vsubpd', [V(7, xrw512), V(24, xrw512), V(15, xrw512)], O(1, False, False), erNone));
  CheckBytes([$62, $31, $C5, $41, $5C, $C0], Encode(243, 'vsubpd', [V(8, xrw512), V(23, xrw512), V(16, xrw512)], O(1, False, False), erNone));
  CheckBytes([$62, $31, $FD, $41, $5C, $FF], Encode(243, 'vsubpd', [V(15, xrw512), V(16, xrw512), V(23, xrw512)], O(1, False, False), erNone));
  CheckBytes([$62, $81, $85, $49, $5C, $C0], Encode(243, 'vsubpd', [V(16, xrw512), V(15, xrw512), V(24, xrw512)], O(1, False, False), erNone));
  CheckBytes([$62, $81, $BD, $49, $5C, $FF], Encode(243, 'vsubpd', [V(23, xrw512), V(8, xrw512), V(31, xrw512)], O(1, False, False), erNone));
  CheckBytes([$62, $61, $C5, $49, $5C, $C0], Encode(243, 'vsubpd', [V(24, xrw512), V(7, xrw512), V(0, xrw512)], O(1, False, False), erNone));
  CheckBytes([$62, $61, $FD, $49, $5C, $FF], Encode(243, 'vsubpd', [V(31, xrw512), V(0, xrw512), V(7, xrw512)], O(1, False, False), erNone));
  CheckBytes([$62, $D1, $04, $41, $5E, $C0], Encode(252, 'vdivps', [V(0, xrw512), V(31, xrw512), V(8, xrw512)], O(1, False, False), erNone));
  CheckBytes([$62, $D1, $3C, $41, $5E, $FF], Encode(252, 'vdivps', [V(7, xrw512), V(24, xrw512), V(15, xrw512)], O(1, False, False), erNone));
  CheckBytes([$62, $31, $44, $41, $5E, $C0], Encode(252, 'vdivps', [V(8, xrw512), V(23, xrw512), V(16, xrw512)], O(1, False, False), erNone));
  CheckBytes([$62, $31, $7C, $41, $5E, $FF], Encode(252, 'vdivps', [V(15, xrw512), V(16, xrw512), V(23, xrw512)], O(1, False, False), erNone));
  CheckBytes([$62, $81, $04, $49, $5E, $C0], Encode(252, 'vdivps', [V(16, xrw512), V(15, xrw512), V(24, xrw512)], O(1, False, False), erNone));
  CheckBytes([$62, $81, $3C, $49, $5E, $FF], Encode(252, 'vdivps', [V(23, xrw512), V(8, xrw512), V(31, xrw512)], O(1, False, False), erNone));
  CheckBytes([$62, $61, $44, $49, $5E, $C0], Encode(252, 'vdivps', [V(24, xrw512), V(7, xrw512), V(0, xrw512)], O(1, False, False), erNone));
  CheckBytes([$62, $61, $7C, $49, $5E, $FF], Encode(252, 'vdivps', [V(31, xrw512), V(0, xrw512), V(7, xrw512)], O(1, False, False), erNone));
  CheckBytes([$62, $D1, $85, $41, $5E, $C0], Encode(261, 'vdivpd', [V(0, xrw512), V(31, xrw512), V(8, xrw512)], O(1, False, False), erNone));
  CheckBytes([$62, $D1, $BD, $41, $5E, $FF], Encode(261, 'vdivpd', [V(7, xrw512), V(24, xrw512), V(15, xrw512)], O(1, False, False), erNone));
  CheckBytes([$62, $31, $C5, $41, $5E, $C0], Encode(261, 'vdivpd', [V(8, xrw512), V(23, xrw512), V(16, xrw512)], O(1, False, False), erNone));
  CheckBytes([$62, $31, $FD, $41, $5E, $FF], Encode(261, 'vdivpd', [V(15, xrw512), V(16, xrw512), V(23, xrw512)], O(1, False, False), erNone));
  CheckBytes([$62, $81, $85, $49, $5E, $C0], Encode(261, 'vdivpd', [V(16, xrw512), V(15, xrw512), V(24, xrw512)], O(1, False, False), erNone));
  CheckBytes([$62, $81, $BD, $49, $5E, $FF], Encode(261, 'vdivpd', [V(23, xrw512), V(8, xrw512), V(31, xrw512)], O(1, False, False), erNone));
  CheckBytes([$62, $61, $C5, $49, $5E, $C0], Encode(261, 'vdivpd', [V(24, xrw512), V(7, xrw512), V(0, xrw512)], O(1, False, False), erNone));
  CheckBytes([$62, $61, $FD, $49, $5E, $FF], Encode(261, 'vdivpd', [V(31, xrw512), V(0, xrw512), V(7, xrw512)], O(1, False, False), erNone));
end;

procedure TEvexArithmeticTests.MaskBytes;
begin
  CheckBytes([$62, $41, $7C, $C1, $59, $F8], Encode(216, 'vmulps', [V(31, xrw512), V(16, xrw512), V(8, xrw512)], O(1, True, False), erNone));
  CheckBytes([$62, $41, $7C, $C2, $59, $F8], Encode(216, 'vmulps', [V(31, xrw512), V(16, xrw512), V(8, xrw512)], O(2, True, False), erNone));
  CheckBytes([$62, $41, $7C, $C3, $59, $F8], Encode(216, 'vmulps', [V(31, xrw512), V(16, xrw512), V(8, xrw512)], O(3, True, False), erNone));
  CheckBytes([$62, $41, $7C, $C4, $59, $F8], Encode(216, 'vmulps', [V(31, xrw512), V(16, xrw512), V(8, xrw512)], O(4, True, False), erNone));
  CheckBytes([$62, $41, $7C, $C5, $59, $F8], Encode(216, 'vmulps', [V(31, xrw512), V(16, xrw512), V(8, xrw512)], O(5, True, False), erNone));
  CheckBytes([$62, $41, $7C, $C6, $59, $F8], Encode(216, 'vmulps', [V(31, xrw512), V(16, xrw512), V(8, xrw512)], O(6, True, False), erNone));
  CheckBytes([$62, $41, $7C, $C7, $59, $F8], Encode(216, 'vmulps', [V(31, xrw512), V(16, xrw512), V(8, xrw512)], O(7, True, False), erNone));
  CheckBytes([$62, $41, $FD, $C1, $59, $F8], Encode(225, 'vmulpd', [V(31, xrw512), V(16, xrw512), V(8, xrw512)], O(1, True, False), erNone));
  CheckBytes([$62, $41, $FD, $C2, $59, $F8], Encode(225, 'vmulpd', [V(31, xrw512), V(16, xrw512), V(8, xrw512)], O(2, True, False), erNone));
  CheckBytes([$62, $41, $FD, $C3, $59, $F8], Encode(225, 'vmulpd', [V(31, xrw512), V(16, xrw512), V(8, xrw512)], O(3, True, False), erNone));
  CheckBytes([$62, $41, $FD, $C4, $59, $F8], Encode(225, 'vmulpd', [V(31, xrw512), V(16, xrw512), V(8, xrw512)], O(4, True, False), erNone));
  CheckBytes([$62, $41, $FD, $C5, $59, $F8], Encode(225, 'vmulpd', [V(31, xrw512), V(16, xrw512), V(8, xrw512)], O(5, True, False), erNone));
  CheckBytes([$62, $41, $FD, $C6, $59, $F8], Encode(225, 'vmulpd', [V(31, xrw512), V(16, xrw512), V(8, xrw512)], O(6, True, False), erNone));
  CheckBytes([$62, $41, $FD, $C7, $59, $F8], Encode(225, 'vmulpd', [V(31, xrw512), V(16, xrw512), V(8, xrw512)], O(7, True, False), erNone));
  CheckBytes([$62, $41, $7C, $C1, $5C, $F8], Encode(234, 'vsubps', [V(31, xrw512), V(16, xrw512), V(8, xrw512)], O(1, True, False), erNone));
  CheckBytes([$62, $41, $7C, $C2, $5C, $F8], Encode(234, 'vsubps', [V(31, xrw512), V(16, xrw512), V(8, xrw512)], O(2, True, False), erNone));
  CheckBytes([$62, $41, $7C, $C3, $5C, $F8], Encode(234, 'vsubps', [V(31, xrw512), V(16, xrw512), V(8, xrw512)], O(3, True, False), erNone));
  CheckBytes([$62, $41, $7C, $C4, $5C, $F8], Encode(234, 'vsubps', [V(31, xrw512), V(16, xrw512), V(8, xrw512)], O(4, True, False), erNone));
  CheckBytes([$62, $41, $7C, $C5, $5C, $F8], Encode(234, 'vsubps', [V(31, xrw512), V(16, xrw512), V(8, xrw512)], O(5, True, False), erNone));
  CheckBytes([$62, $41, $7C, $C6, $5C, $F8], Encode(234, 'vsubps', [V(31, xrw512), V(16, xrw512), V(8, xrw512)], O(6, True, False), erNone));
  CheckBytes([$62, $41, $7C, $C7, $5C, $F8], Encode(234, 'vsubps', [V(31, xrw512), V(16, xrw512), V(8, xrw512)], O(7, True, False), erNone));
  CheckBytes([$62, $41, $FD, $C1, $5C, $F8], Encode(243, 'vsubpd', [V(31, xrw512), V(16, xrw512), V(8, xrw512)], O(1, True, False), erNone));
  CheckBytes([$62, $41, $FD, $C2, $5C, $F8], Encode(243, 'vsubpd', [V(31, xrw512), V(16, xrw512), V(8, xrw512)], O(2, True, False), erNone));
  CheckBytes([$62, $41, $FD, $C3, $5C, $F8], Encode(243, 'vsubpd', [V(31, xrw512), V(16, xrw512), V(8, xrw512)], O(3, True, False), erNone));
  CheckBytes([$62, $41, $FD, $C4, $5C, $F8], Encode(243, 'vsubpd', [V(31, xrw512), V(16, xrw512), V(8, xrw512)], O(4, True, False), erNone));
  CheckBytes([$62, $41, $FD, $C5, $5C, $F8], Encode(243, 'vsubpd', [V(31, xrw512), V(16, xrw512), V(8, xrw512)], O(5, True, False), erNone));
  CheckBytes([$62, $41, $FD, $C6, $5C, $F8], Encode(243, 'vsubpd', [V(31, xrw512), V(16, xrw512), V(8, xrw512)], O(6, True, False), erNone));
  CheckBytes([$62, $41, $FD, $C7, $5C, $F8], Encode(243, 'vsubpd', [V(31, xrw512), V(16, xrw512), V(8, xrw512)], O(7, True, False), erNone));
  CheckBytes([$62, $41, $7C, $C1, $5E, $F8], Encode(252, 'vdivps', [V(31, xrw512), V(16, xrw512), V(8, xrw512)], O(1, True, False), erNone));
  CheckBytes([$62, $41, $7C, $C2, $5E, $F8], Encode(252, 'vdivps', [V(31, xrw512), V(16, xrw512), V(8, xrw512)], O(2, True, False), erNone));
  CheckBytes([$62, $41, $7C, $C3, $5E, $F8], Encode(252, 'vdivps', [V(31, xrw512), V(16, xrw512), V(8, xrw512)], O(3, True, False), erNone));
  CheckBytes([$62, $41, $7C, $C4, $5E, $F8], Encode(252, 'vdivps', [V(31, xrw512), V(16, xrw512), V(8, xrw512)], O(4, True, False), erNone));
  CheckBytes([$62, $41, $7C, $C5, $5E, $F8], Encode(252, 'vdivps', [V(31, xrw512), V(16, xrw512), V(8, xrw512)], O(5, True, False), erNone));
  CheckBytes([$62, $41, $7C, $C6, $5E, $F8], Encode(252, 'vdivps', [V(31, xrw512), V(16, xrw512), V(8, xrw512)], O(6, True, False), erNone));
  CheckBytes([$62, $41, $7C, $C7, $5E, $F8], Encode(252, 'vdivps', [V(31, xrw512), V(16, xrw512), V(8, xrw512)], O(7, True, False), erNone));
  CheckBytes([$62, $41, $FD, $C1, $5E, $F8], Encode(261, 'vdivpd', [V(31, xrw512), V(16, xrw512), V(8, xrw512)], O(1, True, False), erNone));
  CheckBytes([$62, $41, $FD, $C2, $5E, $F8], Encode(261, 'vdivpd', [V(31, xrw512), V(16, xrw512), V(8, xrw512)], O(2, True, False), erNone));
  CheckBytes([$62, $41, $FD, $C3, $5E, $F8], Encode(261, 'vdivpd', [V(31, xrw512), V(16, xrw512), V(8, xrw512)], O(3, True, False), erNone));
  CheckBytes([$62, $41, $FD, $C4, $5E, $F8], Encode(261, 'vdivpd', [V(31, xrw512), V(16, xrw512), V(8, xrw512)], O(4, True, False), erNone));
  CheckBytes([$62, $41, $FD, $C5, $5E, $F8], Encode(261, 'vdivpd', [V(31, xrw512), V(16, xrw512), V(8, xrw512)], O(5, True, False), erNone));
  CheckBytes([$62, $41, $FD, $C6, $5E, $F8], Encode(261, 'vdivpd', [V(31, xrw512), V(16, xrw512), V(8, xrw512)], O(6, True, False), erNone));
  CheckBytes([$62, $41, $FD, $C7, $5E, $F8], Encode(261, 'vdivpd', [V(31, xrw512), V(16, xrw512), V(8, xrw512)], O(7, True, False), erNone));
end;

procedure TEvexArithmeticTests.BroadcastTupleBoundaries;
begin
  CheckBytes([$62, $C1, $6C, $57, $59, $4D, $80], Encode(218, 'vmulps', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), -512, xas64), xms32)], O(7, False, True), erNone));
  CheckBytes([$62, $C1, $6C, $57, $59, $4D, $7F], Encode(218, 'vmulps', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 508, xas64), xms32)], O(7, False, True), erNone));
  CheckBytes([$62, $C1, $6C, $57, $59, $8D, $FC, $FD, $FF, $FF], Encode(218, 'vmulps', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), -516, xas64), xms32)], O(7, False, True), erNone));
  CheckBytes([$62, $C1, $6C, $57, $59, $8D, $00, $02, $00, $00], Encode(218, 'vmulps', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 512, xas64), xms32)], O(7, False, True), erNone));
  CheckBytes([$62, $C1, $6C, $57, $59, $8D, $05, $00, $00, $00], Encode(218, 'vmulps', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 5, xas64), xms32)], O(7, False, True), erNone));
  CheckBytes([$62, $C1, $ED, $57, $59, $4D, $80], Encode(227, 'vmulpd', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), -1024, xas64), xms64)], O(7, False, True), erNone));
  CheckBytes([$62, $C1, $ED, $57, $59, $4D, $7F], Encode(227, 'vmulpd', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 1016, xas64), xms64)], O(7, False, True), erNone));
  CheckBytes([$62, $C1, $ED, $57, $59, $8D, $F8, $FB, $FF, $FF], Encode(227, 'vmulpd', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), -1032, xas64), xms64)], O(7, False, True), erNone));
  CheckBytes([$62, $C1, $ED, $57, $59, $8D, $00, $04, $00, $00], Encode(227, 'vmulpd', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 1024, xas64), xms64)], O(7, False, True), erNone));
  CheckBytes([$62, $C1, $ED, $57, $59, $8D, $09, $00, $00, $00], Encode(227, 'vmulpd', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 9, xas64), xms64)], O(7, False, True), erNone));
  CheckBytes([$62, $C1, $6C, $57, $5C, $4D, $80], Encode(236, 'vsubps', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), -512, xas64), xms32)], O(7, False, True), erNone));
  CheckBytes([$62, $C1, $6C, $57, $5C, $4D, $7F], Encode(236, 'vsubps', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 508, xas64), xms32)], O(7, False, True), erNone));
  CheckBytes([$62, $C1, $6C, $57, $5C, $8D, $FC, $FD, $FF, $FF], Encode(236, 'vsubps', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), -516, xas64), xms32)], O(7, False, True), erNone));
  CheckBytes([$62, $C1, $6C, $57, $5C, $8D, $00, $02, $00, $00], Encode(236, 'vsubps', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 512, xas64), xms32)], O(7, False, True), erNone));
  CheckBytes([$62, $C1, $6C, $57, $5C, $8D, $05, $00, $00, $00], Encode(236, 'vsubps', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 5, xas64), xms32)], O(7, False, True), erNone));
  CheckBytes([$62, $C1, $ED, $57, $5C, $4D, $80], Encode(245, 'vsubpd', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), -1024, xas64), xms64)], O(7, False, True), erNone));
  CheckBytes([$62, $C1, $ED, $57, $5C, $4D, $7F], Encode(245, 'vsubpd', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 1016, xas64), xms64)], O(7, False, True), erNone));
  CheckBytes([$62, $C1, $ED, $57, $5C, $8D, $F8, $FB, $FF, $FF], Encode(245, 'vsubpd', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), -1032, xas64), xms64)], O(7, False, True), erNone));
  CheckBytes([$62, $C1, $ED, $57, $5C, $8D, $00, $04, $00, $00], Encode(245, 'vsubpd', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 1024, xas64), xms64)], O(7, False, True), erNone));
  CheckBytes([$62, $C1, $ED, $57, $5C, $8D, $09, $00, $00, $00], Encode(245, 'vsubpd', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 9, xas64), xms64)], O(7, False, True), erNone));
  CheckBytes([$62, $C1, $6C, $57, $5E, $4D, $80], Encode(254, 'vdivps', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), -512, xas64), xms32)], O(7, False, True), erNone));
  CheckBytes([$62, $C1, $6C, $57, $5E, $4D, $7F], Encode(254, 'vdivps', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 508, xas64), xms32)], O(7, False, True), erNone));
  CheckBytes([$62, $C1, $6C, $57, $5E, $8D, $FC, $FD, $FF, $FF], Encode(254, 'vdivps', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), -516, xas64), xms32)], O(7, False, True), erNone));
  CheckBytes([$62, $C1, $6C, $57, $5E, $8D, $00, $02, $00, $00], Encode(254, 'vdivps', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 512, xas64), xms32)], O(7, False, True), erNone));
  CheckBytes([$62, $C1, $6C, $57, $5E, $8D, $05, $00, $00, $00], Encode(254, 'vdivps', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 5, xas64), xms32)], O(7, False, True), erNone));
  CheckBytes([$62, $C1, $ED, $57, $5E, $4D, $80], Encode(263, 'vdivpd', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), -1024, xas64), xms64)], O(7, False, True), erNone));
  CheckBytes([$62, $C1, $ED, $57, $5E, $4D, $7F], Encode(263, 'vdivpd', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 1016, xas64), xms64)], O(7, False, True), erNone));
  CheckBytes([$62, $C1, $ED, $57, $5E, $8D, $F8, $FB, $FF, $FF], Encode(263, 'vdivpd', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), -1032, xas64), xms64)], O(7, False, True), erNone));
  CheckBytes([$62, $C1, $ED, $57, $5E, $8D, $00, $04, $00, $00], Encode(263, 'vdivpd', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 1024, xas64), xms64)], O(7, False, True), erNone));
  CheckBytes([$62, $C1, $ED, $57, $5E, $8D, $09, $00, $00, $00], Encode(263, 'vdivpd', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 9, xas64), xms64)], O(7, False, True), erNone));
end;

procedure TEvexArithmeticTests.AddressBytes;
begin
  CheckBytes([$62, $E1, $6C, $47, $59, $0C, $24], Encode(217, 'vmulps', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(4, xrw64), 0, xas64), xms512)], O(7, False, False), erNone));
  CheckBytes([$62, $E1, $6C, $47, $59, $4D, $00], Encode(217, 'vmulps', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(5, xrw64), 0, xas64), xms512)], O(7, False, False), erNone));
  CheckBytes([$62, $C1, $6C, $47, $59, $0C, $24], Encode(217, 'vmulps', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(12, xrw64), 0, xas64), xms512)], O(7, False, False), erNone));
  CheckBytes([$62, $81, $6C, $47, $59, $4C, $E7, $FF], Encode(217, 'vmulps', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseIndex(TX86RegisterRef.Gp(15, xrw64), TX86RegisterRef.Gp(12, xrw64), xs8, -64, xas64), xms512)], O(7, False, False), erNone));
  CheckBytes([$62, $E1, $6C, $47, $59, $0D, $11, $00, $00, $00], Encode(217, 'vmulps', [V(17, xrw512), V(18, xrw512), M(TX86Address.Rip(17), xms512)], O(7, False, False), erNone));
  CheckBytes([$62, $A1, $6C, $47, $59, $0C, $A5, $00, $04, $00, $00], Encode(217, 'vmulps', [V(17, xrw512), V(18, xrw512), M(TX86Address.IndexOnly(TX86RegisterRef.Gp(12, xrw64), xs4, 1024, xas64), xms512)], O(7, False, False), erNone));
  CheckBytes([$62, $E1, $6C, $47, $59, $0C, $25, $78, $56, $34, $12], Encode(217, 'vmulps', [V(17, xrw512), V(18, xrw512), M(TX86Address.Absolute(305419896, xas64), xms512)], O(7, False, False), erNone));
  CheckBytes([$67, $62, $81, $6C, $47, $59, $4C, $65, $01], Encode(217, 'vmulps', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseIndex(TX86RegisterRef.Gp(13, xrw32), TX86RegisterRef.Gp(12, xrw32), xs2, 64, xas32), xms512)], O(7, False, False), erNone));
  CheckBytes([$62, $E1, $ED, $47, $59, $0C, $24], Encode(226, 'vmulpd', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(4, xrw64), 0, xas64), xms512)], O(7, False, False), erNone));
  CheckBytes([$62, $E1, $ED, $47, $59, $4D, $00], Encode(226, 'vmulpd', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(5, xrw64), 0, xas64), xms512)], O(7, False, False), erNone));
  CheckBytes([$62, $C1, $ED, $47, $59, $0C, $24], Encode(226, 'vmulpd', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(12, xrw64), 0, xas64), xms512)], O(7, False, False), erNone));
  CheckBytes([$62, $81, $ED, $47, $59, $4C, $E7, $FF], Encode(226, 'vmulpd', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseIndex(TX86RegisterRef.Gp(15, xrw64), TX86RegisterRef.Gp(12, xrw64), xs8, -64, xas64), xms512)], O(7, False, False), erNone));
  CheckBytes([$62, $E1, $ED, $47, $59, $0D, $11, $00, $00, $00], Encode(226, 'vmulpd', [V(17, xrw512), V(18, xrw512), M(TX86Address.Rip(17), xms512)], O(7, False, False), erNone));
  CheckBytes([$62, $A1, $ED, $47, $59, $0C, $A5, $00, $04, $00, $00], Encode(226, 'vmulpd', [V(17, xrw512), V(18, xrw512), M(TX86Address.IndexOnly(TX86RegisterRef.Gp(12, xrw64), xs4, 1024, xas64), xms512)], O(7, False, False), erNone));
  CheckBytes([$62, $E1, $ED, $47, $59, $0C, $25, $78, $56, $34, $12], Encode(226, 'vmulpd', [V(17, xrw512), V(18, xrw512), M(TX86Address.Absolute(305419896, xas64), xms512)], O(7, False, False), erNone));
  CheckBytes([$67, $62, $81, $ED, $47, $59, $4C, $65, $01], Encode(226, 'vmulpd', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseIndex(TX86RegisterRef.Gp(13, xrw32), TX86RegisterRef.Gp(12, xrw32), xs2, 64, xas32), xms512)], O(7, False, False), erNone));
  CheckBytes([$62, $E1, $6C, $47, $5C, $0C, $24], Encode(235, 'vsubps', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(4, xrw64), 0, xas64), xms512)], O(7, False, False), erNone));
  CheckBytes([$62, $E1, $6C, $47, $5C, $4D, $00], Encode(235, 'vsubps', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(5, xrw64), 0, xas64), xms512)], O(7, False, False), erNone));
  CheckBytes([$62, $C1, $6C, $47, $5C, $0C, $24], Encode(235, 'vsubps', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(12, xrw64), 0, xas64), xms512)], O(7, False, False), erNone));
  CheckBytes([$62, $81, $6C, $47, $5C, $4C, $E7, $FF], Encode(235, 'vsubps', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseIndex(TX86RegisterRef.Gp(15, xrw64), TX86RegisterRef.Gp(12, xrw64), xs8, -64, xas64), xms512)], O(7, False, False), erNone));
  CheckBytes([$62, $E1, $6C, $47, $5C, $0D, $11, $00, $00, $00], Encode(235, 'vsubps', [V(17, xrw512), V(18, xrw512), M(TX86Address.Rip(17), xms512)], O(7, False, False), erNone));
  CheckBytes([$62, $A1, $6C, $47, $5C, $0C, $A5, $00, $04, $00, $00], Encode(235, 'vsubps', [V(17, xrw512), V(18, xrw512), M(TX86Address.IndexOnly(TX86RegisterRef.Gp(12, xrw64), xs4, 1024, xas64), xms512)], O(7, False, False), erNone));
  CheckBytes([$62, $E1, $6C, $47, $5C, $0C, $25, $78, $56, $34, $12], Encode(235, 'vsubps', [V(17, xrw512), V(18, xrw512), M(TX86Address.Absolute(305419896, xas64), xms512)], O(7, False, False), erNone));
  CheckBytes([$67, $62, $81, $6C, $47, $5C, $4C, $65, $01], Encode(235, 'vsubps', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseIndex(TX86RegisterRef.Gp(13, xrw32), TX86RegisterRef.Gp(12, xrw32), xs2, 64, xas32), xms512)], O(7, False, False), erNone));
  CheckBytes([$62, $E1, $ED, $47, $5C, $0C, $24], Encode(244, 'vsubpd', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(4, xrw64), 0, xas64), xms512)], O(7, False, False), erNone));
  CheckBytes([$62, $E1, $ED, $47, $5C, $4D, $00], Encode(244, 'vsubpd', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(5, xrw64), 0, xas64), xms512)], O(7, False, False), erNone));
  CheckBytes([$62, $C1, $ED, $47, $5C, $0C, $24], Encode(244, 'vsubpd', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(12, xrw64), 0, xas64), xms512)], O(7, False, False), erNone));
  CheckBytes([$62, $81, $ED, $47, $5C, $4C, $E7, $FF], Encode(244, 'vsubpd', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseIndex(TX86RegisterRef.Gp(15, xrw64), TX86RegisterRef.Gp(12, xrw64), xs8, -64, xas64), xms512)], O(7, False, False), erNone));
  CheckBytes([$62, $E1, $ED, $47, $5C, $0D, $11, $00, $00, $00], Encode(244, 'vsubpd', [V(17, xrw512), V(18, xrw512), M(TX86Address.Rip(17), xms512)], O(7, False, False), erNone));
  CheckBytes([$62, $A1, $ED, $47, $5C, $0C, $A5, $00, $04, $00, $00], Encode(244, 'vsubpd', [V(17, xrw512), V(18, xrw512), M(TX86Address.IndexOnly(TX86RegisterRef.Gp(12, xrw64), xs4, 1024, xas64), xms512)], O(7, False, False), erNone));
  CheckBytes([$62, $E1, $ED, $47, $5C, $0C, $25, $78, $56, $34, $12], Encode(244, 'vsubpd', [V(17, xrw512), V(18, xrw512), M(TX86Address.Absolute(305419896, xas64), xms512)], O(7, False, False), erNone));
  CheckBytes([$67, $62, $81, $ED, $47, $5C, $4C, $65, $01], Encode(244, 'vsubpd', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseIndex(TX86RegisterRef.Gp(13, xrw32), TX86RegisterRef.Gp(12, xrw32), xs2, 64, xas32), xms512)], O(7, False, False), erNone));
  CheckBytes([$62, $E1, $6C, $47, $5E, $0C, $24], Encode(253, 'vdivps', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(4, xrw64), 0, xas64), xms512)], O(7, False, False), erNone));
  CheckBytes([$62, $E1, $6C, $47, $5E, $4D, $00], Encode(253, 'vdivps', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(5, xrw64), 0, xas64), xms512)], O(7, False, False), erNone));
  CheckBytes([$62, $C1, $6C, $47, $5E, $0C, $24], Encode(253, 'vdivps', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(12, xrw64), 0, xas64), xms512)], O(7, False, False), erNone));
  CheckBytes([$62, $81, $6C, $47, $5E, $4C, $E7, $FF], Encode(253, 'vdivps', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseIndex(TX86RegisterRef.Gp(15, xrw64), TX86RegisterRef.Gp(12, xrw64), xs8, -64, xas64), xms512)], O(7, False, False), erNone));
  CheckBytes([$62, $E1, $6C, $47, $5E, $0D, $11, $00, $00, $00], Encode(253, 'vdivps', [V(17, xrw512), V(18, xrw512), M(TX86Address.Rip(17), xms512)], O(7, False, False), erNone));
  CheckBytes([$62, $A1, $6C, $47, $5E, $0C, $A5, $00, $04, $00, $00], Encode(253, 'vdivps', [V(17, xrw512), V(18, xrw512), M(TX86Address.IndexOnly(TX86RegisterRef.Gp(12, xrw64), xs4, 1024, xas64), xms512)], O(7, False, False), erNone));
  CheckBytes([$62, $E1, $6C, $47, $5E, $0C, $25, $78, $56, $34, $12], Encode(253, 'vdivps', [V(17, xrw512), V(18, xrw512), M(TX86Address.Absolute(305419896, xas64), xms512)], O(7, False, False), erNone));
  CheckBytes([$67, $62, $81, $6C, $47, $5E, $4C, $65, $01], Encode(253, 'vdivps', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseIndex(TX86RegisterRef.Gp(13, xrw32), TX86RegisterRef.Gp(12, xrw32), xs2, 64, xas32), xms512)], O(7, False, False), erNone));
  CheckBytes([$62, $E1, $ED, $47, $5E, $0C, $24], Encode(262, 'vdivpd', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(4, xrw64), 0, xas64), xms512)], O(7, False, False), erNone));
  CheckBytes([$62, $E1, $ED, $47, $5E, $4D, $00], Encode(262, 'vdivpd', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(5, xrw64), 0, xas64), xms512)], O(7, False, False), erNone));
  CheckBytes([$62, $C1, $ED, $47, $5E, $0C, $24], Encode(262, 'vdivpd', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(12, xrw64), 0, xas64), xms512)], O(7, False, False), erNone));
  CheckBytes([$62, $81, $ED, $47, $5E, $4C, $E7, $FF], Encode(262, 'vdivpd', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseIndex(TX86RegisterRef.Gp(15, xrw64), TX86RegisterRef.Gp(12, xrw64), xs8, -64, xas64), xms512)], O(7, False, False), erNone));
  CheckBytes([$62, $E1, $ED, $47, $5E, $0D, $11, $00, $00, $00], Encode(262, 'vdivpd', [V(17, xrw512), V(18, xrw512), M(TX86Address.Rip(17), xms512)], O(7, False, False), erNone));
  CheckBytes([$62, $A1, $ED, $47, $5E, $0C, $A5, $00, $04, $00, $00], Encode(262, 'vdivpd', [V(17, xrw512), V(18, xrw512), M(TX86Address.IndexOnly(TX86RegisterRef.Gp(12, xrw64), xs4, 1024, xas64), xms512)], O(7, False, False), erNone));
  CheckBytes([$62, $E1, $ED, $47, $5E, $0C, $25, $78, $56, $34, $12], Encode(262, 'vdivpd', [V(17, xrw512), V(18, xrw512), M(TX86Address.Absolute(305419896, xas64), xms512)], O(7, False, False), erNone));
  CheckBytes([$67, $62, $81, $ED, $47, $5E, $4C, $65, $01], Encode(262, 'vdivpd', [V(17, xrw512), V(18, xrw512), M(TX86Address.BaseIndex(TX86RegisterRef.Gp(13, xrw32), TX86RegisterRef.Gp(12, xrw32), xs2, 64, xas32), xms512)], O(7, False, False), erNone));
end;

procedure TEvexArithmeticTests.AliasBytes;
begin
  CheckBytes([$62, $01, $04, $41, $59, $FF], Encode(216, 'vmulps', [V(31, xrw512), V(31, xrw512), V(31, xrw512)], O(1, False, False), erNone));
  CheckBytes([$62, $E1, $74, $41, $59, $C8], Encode(216, 'vmulps', [V(17, xrw512), V(17, xrw512), V(0, xrw512)], O(1, False, False), erNone));
  CheckBytes([$62, $A1, $7C, $49, $59, $C9], Encode(216, 'vmulps', [V(17, xrw512), V(0, xrw512), V(17, xrw512)], O(1, False, False), erNone));
  CheckBytes([$62, $81, $04, $41, $59, $CF], Encode(216, 'vmulps', [V(17, xrw512), V(31, xrw512), V(31, xrw512)], O(1, False, False), erNone));
  CheckBytes([$62, $01, $85, $41, $59, $FF], Encode(225, 'vmulpd', [V(31, xrw512), V(31, xrw512), V(31, xrw512)], O(1, False, False), erNone));
  CheckBytes([$62, $E1, $F5, $41, $59, $C8], Encode(225, 'vmulpd', [V(17, xrw512), V(17, xrw512), V(0, xrw512)], O(1, False, False), erNone));
  CheckBytes([$62, $A1, $FD, $49, $59, $C9], Encode(225, 'vmulpd', [V(17, xrw512), V(0, xrw512), V(17, xrw512)], O(1, False, False), erNone));
  CheckBytes([$62, $81, $85, $41, $59, $CF], Encode(225, 'vmulpd', [V(17, xrw512), V(31, xrw512), V(31, xrw512)], O(1, False, False), erNone));
  CheckBytes([$62, $01, $04, $41, $5C, $FF], Encode(234, 'vsubps', [V(31, xrw512), V(31, xrw512), V(31, xrw512)], O(1, False, False), erNone));
  CheckBytes([$62, $E1, $74, $41, $5C, $C8], Encode(234, 'vsubps', [V(17, xrw512), V(17, xrw512), V(0, xrw512)], O(1, False, False), erNone));
  CheckBytes([$62, $A1, $7C, $49, $5C, $C9], Encode(234, 'vsubps', [V(17, xrw512), V(0, xrw512), V(17, xrw512)], O(1, False, False), erNone));
  CheckBytes([$62, $81, $04, $41, $5C, $CF], Encode(234, 'vsubps', [V(17, xrw512), V(31, xrw512), V(31, xrw512)], O(1, False, False), erNone));
  CheckBytes([$62, $01, $85, $41, $5C, $FF], Encode(243, 'vsubpd', [V(31, xrw512), V(31, xrw512), V(31, xrw512)], O(1, False, False), erNone));
  CheckBytes([$62, $E1, $F5, $41, $5C, $C8], Encode(243, 'vsubpd', [V(17, xrw512), V(17, xrw512), V(0, xrw512)], O(1, False, False), erNone));
  CheckBytes([$62, $A1, $FD, $49, $5C, $C9], Encode(243, 'vsubpd', [V(17, xrw512), V(0, xrw512), V(17, xrw512)], O(1, False, False), erNone));
  CheckBytes([$62, $81, $85, $41, $5C, $CF], Encode(243, 'vsubpd', [V(17, xrw512), V(31, xrw512), V(31, xrw512)], O(1, False, False), erNone));
  CheckBytes([$62, $01, $04, $41, $5E, $FF], Encode(252, 'vdivps', [V(31, xrw512), V(31, xrw512), V(31, xrw512)], O(1, False, False), erNone));
  CheckBytes([$62, $E1, $74, $41, $5E, $C8], Encode(252, 'vdivps', [V(17, xrw512), V(17, xrw512), V(0, xrw512)], O(1, False, False), erNone));
  CheckBytes([$62, $A1, $7C, $49, $5E, $C9], Encode(252, 'vdivps', [V(17, xrw512), V(0, xrw512), V(17, xrw512)], O(1, False, False), erNone));
  CheckBytes([$62, $81, $04, $41, $5E, $CF], Encode(252, 'vdivps', [V(17, xrw512), V(31, xrw512), V(31, xrw512)], O(1, False, False), erNone));
  CheckBytes([$62, $01, $85, $41, $5E, $FF], Encode(261, 'vdivpd', [V(31, xrw512), V(31, xrw512), V(31, xrw512)], O(1, False, False), erNone));
  CheckBytes([$62, $E1, $F5, $41, $5E, $C8], Encode(261, 'vdivpd', [V(17, xrw512), V(17, xrw512), V(0, xrw512)], O(1, False, False), erNone));
  CheckBytes([$62, $A1, $FD, $49, $5E, $C9], Encode(261, 'vdivpd', [V(17, xrw512), V(0, xrw512), V(17, xrw512)], O(1, False, False), erNone));
  CheckBytes([$62, $81, $85, $41, $5E, $CF], Encode(261, 'vdivpd', [V(17, xrw512), V(31, xrw512), V(31, xrw512)], O(1, False, False), erNone));
end;

{$I NativeAsm.Tests.EvexFma.Golden.inc}

initialization
  TDUnitX.RegisterTestFixture(TEvexArithmeticTests);

end.
