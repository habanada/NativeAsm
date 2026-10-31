unit NativeAsm.Tests.EvexImmediate;

interface

uses
  System.SysUtils,
  DUnitX.TestFramework,
  NativeAsm.InstructionDB,
  NativeAsm.Evex.Db,
  NativeAsm.Evex.Encoder,
  NativeAsm.X86.Model,
  NativeAsm.X86.Encoding;

type
  [TestFixture]
  TEvexImmediateTests = class
  private
    procedure CheckBytes(const Expected, Actual: array of Byte);
    function Encode(FormIndex: Integer; const Name: string; const Operands: array of TX86Operand; const Options: TEvexOptions): TBytes;
    procedure Reject(const Name: string; const Operands: array of TX86Operand; const Options: TEvexOptions; Rounding: TEvexRoundingMode = erNone; Sae: Boolean = False);
    procedure ExpectCanonicalError(const Descriptor: TEncodingDescriptor; const Encoding: TDbEncodingInfo; const Operands: array of TX86Operand);
  public
    [Test] procedure InventoryAndStableIds;
    [Test] procedure FeatureTupleAndImmediateMetadata;
    [Test] procedure CanonicalImmediateWidthsAndSecondImmediate;
    [Test] procedure CanonicalImmediateRangeChecks;
    [Test] procedure RawImmediateSignedAliases;
    [Test] procedure RejectOperandCounts;
    [Test] procedure RejectImmediateRangeAndClass;
    [Test] procedure RejectWidthAndOperandClasses;
    [Test] procedure RejectMemorySizesAndPositions;
    [Test] procedure RejectMaskBroadcastRoundingAndSae;
    [Test] procedure RejectCrossForms;
    [Test] procedure RejectUnimplementedImmediateNeighbors;
    [Test] procedure ImmediateAllForms;
    [Test] procedure ImmediateRegisterBanks;
    [Test] procedure ImmediateMasks;
    [Test] procedure ImmediateTupleBoundaries;
    [Test] procedure ImmediateAddresses;
    [Test] procedure ImmediateValues;
    [Test] procedure ImmediateAliases;
  end;

implementation

const
{$I NativeAsm.Tests.EvexImmediate.Data.inc}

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

function ImmediateOperands(N, W, Kind: Integer; Imm: Int64): TArray<TX86Operand>;
var
  Rm: TX86Operand;
  Size: TX86MemorySize;
begin
  Rm := V(31, ImmediateWidths[W]);
  if Kind <> 0 then
  begin
    Size := ImmediateSizes[W];
    if Kind = 2 then
      if ImmediateElementBits[N] = 64 then Size := xms64 else Size := xms32;
    Rm := M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), Size);
  end;
  if ImmediateLayouts[N] = eolRvmi then
    Result := TArray<TX86Operand>.Create(V(17, ImmediateWidths[W]), V(18, ImmediateWidths[W]), Rm, TX86Operand.ImmOp(Imm))
  else
    Result := TArray<TX86Operand>.Create(V(17, ImmediateWidths[W]), Rm, TX86Operand.ImmOp(Imm));
end;

procedure TEvexImmediateTests.CheckBytes(const Expected, Actual: array of Byte);
var
  I: Integer;
begin
  Assert.AreEqual(Integer(Length(Expected)), Integer(Length(Actual)));
  for I := 0 to High(Expected) do Assert.AreEqual(Byte(Expected[I]), Byte(Actual[I]));
end;

function TEvexImmediateTests.Encode(FormIndex: Integer; const Name: string; const Operands: array of TX86Operand; const Options: TEvexOptions): TBytes;
begin
  Assert.AreEqual(FormIndex, TEvexInstructionEncoder.SelectForm(Name, Operands, Options));
  Assert.AreEqual(FormIndex, TEvexInstructionEncoder.SelectForm(UpperCase(Name), Operands, Options));
  Result := TEvexInstructionEncoder.Encode(Name, Operands, Options);
  CheckBytes(Result, TEvexInstructionEncoder.EncodeForm(FormIndex, Operands, Options));
end;

procedure TEvexImmediateTests.Reject(const Name: string; const Operands: array of TX86Operand; const Options: TEvexOptions; Rounding: TEvexRoundingMode; Sae: Boolean);
var
  Raised: Boolean;
begin
  Assert.AreEqual(Integer(-1), TEvexInstructionEncoder.SelectForm(Name, Operands, Options, Rounding, Sae));
  Raised := False;
  try TEvexInstructionEncoder.Encode(Name, Operands, Options, Rounding, Sae);
  except on EX86EvexError do Raised := True; end;
  Assert.IsTrue(Raised, 'Expected EX86EvexError');
end;

procedure TEvexImmediateTests.ExpectCanonicalError(const Descriptor: TEncodingDescriptor; const Encoding: TDbEncodingInfo; const Operands: array of TX86Operand);
var
  Raised: Boolean;
begin
  Raised := False;
  try TX86FormEncoder.EncodeSelected(Descriptor, Encoding, Operands);
  except on EX86EncodingError do Raised := True; end;
  Assert.IsTrue(Raised, 'Expected EX86EncodingError');
end;

procedure TEvexImmediateTests.InventoryAndStableIds;
var
  N, W, Kind, F, Position: Integer;
begin
  Assert.AreEqual(Integer(619), TInstructionDb.FormCount);
  Assert.AreEqual(Integer(187), TInstructionDb.MnemonicCount);
  Assert.AreEqual(Integer(1623), TEvexInstructionDb.FormCount);
  Assert.AreEqual(Integer(201), TEvexInstructionDb.MnemonicCount);
  Assert.AreEqual('vpunpckhqdq zmm, zmm, m64bcst', TEvexInstructionDb.SourceSignature(1052));
  for N := 0 to High(ImmediateNames) do
  begin
    Assert.AreEqual(ImmediateMnemonicIds[N], TEvexInstructionDb.MnemonicIndexOf(ImmediateNames[N]));
    for W := ImmediateMinWidths[N] to 2 do
      for Kind := 0 to 2 do
      begin
        F := ImmediateFirstForms[N] + (W - ImmediateMinWidths[N]) * 3 + Kind;
        Position := ImmediateFormOffsets[N] + (W - ImmediateMinWidths[N]) * 3 + Kind;
        Assert.AreEqual(F, TEvexInstructionDb.MnemonicFormIndex(ImmediateMnemonicIds[N], Position));
        Assert.AreEqual(ImmediateMnemonicIds[N], Integer(TEvexInstructionDb.Form(F)^.MnemonicIndex));
      end;
  end;
end;

procedure TEvexImmediateTests.FeatureTupleAndImmediateMetadata;
var
  N, W, Kind, F, Scale: Integer;
  P: PEvexDbForm;
begin
  for N := 0 to High(ImmediateNames) do
    for W := ImmediateMinWidths[N] to 2 do
      for Kind := 0 to 2 do
      begin
        F := ImmediateFirstForms[N] + (W - ImmediateMinWidths[N]) * 3 + Kind;
        P := TEvexInstructionDb.Form(F);
        Assert.IsTrue(P^.Layout = ImmediateLayouts[N]);
        Assert.IsTrue(P^.TupleKind = etkFull);
        Assert.IsTrue(P^.VectorLength = ImmediateLengths[W]);
        Assert.IsTrue(P^.RegisterLength = ImmediateLengths[W]);
        Assert.IsTrue(P^.RmRegisterLength = ImmediateLengths[W]);
        Assert.IsTrue(P^.RmKind = TEvexRmKind(Kind));
        Assert.IsFalse(P^.SupportsEmbeddedRounding);
        Assert.IsFalse(P^.SupportsSae);
        Assert.IsTrue(P^.RequiresVL = (W < 2));
        if Kind = 0 then
        begin
          Assert.IsTrue(P^.RmSize = xmsUnspecified);
          Assert.AreEqual(Integer(0), Integer(P^.TupleScale));
        end
        else if Kind = 1 then
        begin
          Assert.IsTrue(P^.RmSize = ImmediateSizes[W]);
          Scale := 16 shl W;
          Assert.AreEqual(Scale, Integer(P^.TupleScale));
        end
        else
        begin
          if ImmediateElementBits[N] = 64 then Assert.IsTrue(P^.RmSize = xms64) else Assert.IsTrue(P^.RmSize = xms32);
          Assert.AreEqual(ImmediateElementBits[N] div 8, Integer(P^.TupleScale));
        end;
      end;
end;

procedure TEvexImmediateTests.CanonicalImmediateWidthsAndSecondImmediate;
var
  D: TEncodingDescriptor;
  E: TDbEncodingInfo;
begin
  D := Default(TEncodingDescriptor);
  D.Opcode := $AA;
  D.OperandCount := 1;
  D.ImmediateOperandIdx := 0;
  D.ImmKind := ikRaw64;
  E := TDbEncodingInfo.Legacy(dbom0, mpNone, dbw0);
  D.ImmediateBytes := 1;
  CheckBytes([$AA, $78], TX86FormEncoder.EncodeSelected(D, E, [TX86Operand.ImmOp($78)]));
  D.ImmediateBytes := 2;
  CheckBytes([$AA, $34, $12], TX86FormEncoder.EncodeSelected(D, E, [TX86Operand.ImmOp($1234)]));
  D.ImmediateBytes := 4;
  CheckBytes([$AA, $78, $56, $34, $12], TX86FormEncoder.EncodeSelected(D, E, [TX86Operand.ImmOp($12345678)]));
  D.ImmediateBytes := 8;
  CheckBytes([$AA, $EF, $CD, $AB, $89, $67, $45, $23, $01], TX86FormEncoder.EncodeSelected(D, E, [TX86Operand.ImmOp($0123456789ABCDEF)]));
  D.OperandCount := 2;
  D.ImmediateBytes := 1;
  D.ImmediateOperandIdx2 := 1;
  D.ImmKind2 := ikRaw16;
  D.ImmediateBytes2 := 2;
  CheckBytes([$AA, $12, $56, $34], TX86FormEncoder.EncodeSelected(D, E, [TX86Operand.ImmOp($12), TX86Operand.ImmOp($3456)]));
end;

procedure TEvexImmediateTests.CanonicalImmediateRangeChecks;
var
  D: TEncodingDescriptor;
  E: TDbEncodingInfo;
begin
  D := Default(TEncodingDescriptor);
  D.Opcode := $AA;
  D.OperandCount := 1;
  D.ImmediateOperandIdx := 0;
  D.ImmediateBytes := 1;
  E := TDbEncodingInfo.Legacy(dbom0, mpNone, dbw0);
  D.ImmKind := ikRaw8;
  CheckBytes([$AA, $80], TX86FormEncoder.EncodeSelected(D, E, [TX86Operand.ImmOp(-128)]));
  CheckBytes([$AA, $FF], TX86FormEncoder.EncodeSelected(D, E, [TX86Operand.ImmOp(255)]));
  ExpectCanonicalError(D, E, [TX86Operand.ImmOp(-129)]);
  ExpectCanonicalError(D, E, [TX86Operand.ImmOp(256)]);
  D.ImmKind := ikSigned8;
  ExpectCanonicalError(D, E, [TX86Operand.ImmOp(128)]);
  D.ImmKind := ikUnsigned8;
  ExpectCanonicalError(D, E, [TX86Operand.ImmOp(-1)]);
  ExpectCanonicalError(D, E, [V(0)]);
end;

procedure TEvexImmediateTests.RawImmediateSignedAliases;
var
  N, W, F: Integer;
  A, B: TBytes;
begin
  for N := 0 to High(ImmediateNames) do
    for W := ImmediateMinWidths[N] to 2 do
    begin
      F := ImmediateFirstForms[N] + (W - ImmediateMinWidths[N]) * 3;
      A := TEvexInstructionEncoder.EncodeForm(F, ImmediateOperands(N, W, 0, -1), O);
      B := TEvexInstructionEncoder.EncodeForm(F, ImmediateOperands(N, W, 0, 255), O);
      CheckBytes(A, B);
      A := TEvexInstructionEncoder.EncodeForm(F, ImmediateOperands(N, W, 0, -128), O);
      B := TEvexInstructionEncoder.EncodeForm(F, ImmediateOperands(N, W, 0, 128), O);
      CheckBytes(A, B);
    end;
end;

procedure TEvexImmediateTests.RejectOperandCounts;
var N, W: Integer; Ops: TArray<TX86Operand>;
begin
  for N := 0 to High(ImmediateNames) do
  begin
    W := ImmediateMinWidths[N];
    Ops := ImmediateOperands(N, W, 0, 1);
    Reject(ImmediateNames[N], [], O);
    if ImmediateLayouts[N] = eolRvmi then Reject(ImmediateNames[N], [Ops[0], Ops[1], Ops[2]], O)
    else Reject(ImmediateNames[N], [Ops[0], Ops[1]], O);
  end;
end;

procedure TEvexImmediateTests.RejectImmediateRangeAndClass;
var N, W: Integer; Ops: TArray<TX86Operand>;
begin
  for N := 0 to High(ImmediateNames) do
  begin
    W := ImmediateMinWidths[N];
    Reject(ImmediateNames[N], ImmediateOperands(N, W, 0, -129), O);
    Reject(ImmediateNames[N], ImmediateOperands(N, W, 0, 256), O);
    Ops := ImmediateOperands(N, W, 0, 1);
    Ops[High(Ops)] := TX86Operand.RegOp(TX86RegisterRef.Gp(3, xrw64));
    Reject(ImmediateNames[N], Ops, O);
  end;
end;

procedure TEvexImmediateTests.RejectWidthAndOperandClasses;
var N, W: Integer; Ops: TArray<TX86Operand>;
begin
  for N := 0 to High(ImmediateNames) do
  begin
    W := ImmediateMinWidths[N];
    Ops := ImmediateOperands(N, W, 0, 1);
    Ops[0] := V(0, ImmediateWidths[(W + 1) mod 3]);
    Reject(ImmediateNames[N], Ops, O);
    if ImmediateLayouts[N] = eolRvmi then
    begin
      Ops := ImmediateOperands(N, W, 0, 1);
      Ops[1] := V(1, ImmediateWidths[(W + 1) mod 3]);
      Reject(ImmediateNames[N], Ops, O);
    end;
    if ImmediateMinWidths[N] = 1 then Reject(ImmediateNames[N], ImmediateOperands(N, 0, 0, 1), O);
  end;
end;

procedure TEvexImmediateTests.RejectMemorySizesAndPositions;
var N, W, RmIndex: Integer; Ops: TArray<TX86Operand>;
begin
  for N := 0 to High(ImmediateNames) do
  begin
    W := ImmediateMinWidths[N];
    Ops := ImmediateOperands(N, W, 1, 1);
    RmIndex := High(Ops) - 1;
    Ops[RmIndex] := M(TX86Address.BaseDisp(TX86RegisterRef.Gp(0, xrw64), 0), xms8);
    Reject(ImmediateNames[N], Ops, O);
    Ops := ImmediateOperands(N, W, 2, 1);
    Ops[RmIndex] := M(TX86Address.BaseDisp(TX86RegisterRef.Gp(0, xrw64), 0), ImmediateSizes[W]);
    Reject(ImmediateNames[N], Ops, O(1, False, True));
  end;
end;

procedure TEvexImmediateTests.RejectMaskBroadcastRoundingAndSae;
var N, W: Integer;
begin
  for N := 0 to High(ImmediateNames) do
  begin
    W := ImmediateMinWidths[N];
    Reject(ImmediateNames[N], ImmediateOperands(N, W, 0, 1), O(8));
    Reject(ImmediateNames[N], ImmediateOperands(N, W, 0, 1), O(0, True));
    Reject(ImmediateNames[N], ImmediateOperands(N, W, 0, 1), O(1, False, True));
    Reject(ImmediateNames[N], ImmediateOperands(N, W, 0, 1), O, erNearest);
    Reject(ImmediateNames[N], ImmediateOperands(N, W, 0, 1), O, erNone, True);
  end;
end;

procedure TEvexImmediateTests.RejectCrossForms;
var N, W, Kind, F, Other: Integer; Ops: TArray<TX86Operand>; Raised: Boolean;
begin
  for N := 0 to High(ImmediateNames) do
    for W := ImmediateMinWidths[N] to 2 do
      for Kind := 0 to 2 do
      begin
        F := ImmediateFirstForms[N] + (W - ImmediateMinWidths[N]) * 3 + Kind;
        Ops := ImmediateOperands(N, W, Kind, 27);
        for Other := ImmediateFirstForms[N] to ImmediateFirstForms[N] + (3 - ImmediateMinWidths[N]) * 3 - 1 do
          if Other <> F then
          begin
            Raised := False;
            try TEvexInstructionEncoder.EncodeForm(Other, Ops, O(1, False, Kind = 2));
            except on EX86EvexError do Raised := True; end;
            Assert.IsTrue(Raised, 'Cross-form encoding must fail');
          end;
      end;
end;

procedure TEvexImmediateTests.RejectUnimplementedImmediateNeighbors;
begin
  Reject('vpshuflw', [V(0, xrw128), V(1, xrw128), TX86Operand.ImmOp(1)], O);
  Reject('vpshufhw', [V(0, xrw128), V(1, xrw128), TX86Operand.ImmOp(1)], O);
  Reject('vperm2f128', [V(0, xrw256), V(1, xrw256), V(2, xrw256), TX86Operand.ImmOp(1)], O);
  Reject('vpalignr', [V(0, xrw128), V(1, xrw128), V(2, xrw128), TX86Operand.ImmOp(1)], O);
end;

{$I NativeAsm.Tests.EvexImmediate.Golden.inc}

initialization
  TDUnitX.RegisterTestFixture(TEvexImmediateTests);

end.
