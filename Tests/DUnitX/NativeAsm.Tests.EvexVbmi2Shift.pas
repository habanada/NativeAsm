unit NativeAsm.Tests.EvexVbmi2Shift;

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
  TEvexVbmi2ShiftTests = class
  private
    procedure CheckBytes(const Expected, Actual: array of Byte);
    function Encode(FormIndex: Integer; const Name: string; const Operands: array of TX86Operand; const Options: TEvexOptions): TBytes;
    procedure Reject(const Name: string; const Operands: array of TX86Operand; const Options: TEvexOptions);
  public
    [Test] procedure InventoryAndStableFormIds;
    [Test] procedure FeatureAndTupleMetadata;
    [Test] procedure RejectInvalidOperands;
    [Test] procedure RejectInvalidOptions;
    [Test] procedure RejectUnimplementedNeighbors;
    [Test] procedure BytesAllForms;
    [Test] procedure BytesRegisterBanks;
    [Test] procedure BytesMasks;
    [Test] procedure BytesTupleEdges;
    [Test] procedure BytesAddressing;
    [Test] procedure BytesImmediate;
  end;

implementation

const
{$I NativeAsm.Tests.EvexVbmi2Shift.Data.inc}
  Widths: array[0..2] of TX86RegisterWidth = (xrw128, xrw256, xrw512);
  Sizes: array[0..2] of TX86MemorySize = (xms128, xms256, xms512);

function V(ID: Integer; Width: TX86RegisterWidth): TX86Operand;
begin
  Result := TX86Operand.RegOp(TX86RegisterRef.Vec(ID, Width));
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

procedure TEvexVbmi2ShiftTests.CheckBytes(const Expected, Actual: array of Byte);
var I: Integer;
begin
  Assert.AreEqual(Integer(Length(Expected)), Integer(Length(Actual)));
  for I := 0 to High(Expected) do Assert.AreEqual(Integer(Expected[I]), Integer(Actual[I]));
end;

function TEvexVbmi2ShiftTests.Encode(FormIndex: Integer; const Name: string; const Operands: array of TX86Operand; const Options: TEvexOptions): TBytes;
begin
  Assert.AreEqual(Integer(FormIndex), Integer(TEvexInstructionEncoder.SelectForm(Name, Operands, Options)));
  Result := TEvexInstructionEncoder.Encode(Name, Operands, Options);
  CheckBytes(Result, TEvexInstructionEncoder.EncodeForm(FormIndex, Operands, Options));
end;

procedure TEvexVbmi2ShiftTests.Reject(const Name: string; const Operands: array of TX86Operand; const Options: TEvexOptions);
var Raised: Boolean;
begin
  Assert.AreEqual(Integer(-1), Integer(TEvexInstructionEncoder.SelectForm(Name, Operands, Options)));
  Raised := False;
  try TEvexInstructionEncoder.Encode(Name, Operands, Options);
  except on EX86EvexError do Raised := True; end;
  Assert.IsTrue(Raised);
end;

procedure TEvexVbmi2ShiftTests.InventoryAndStableFormIds;
var N, W, K, F, Count: Integer;
begin
  Assert.AreEqual(Integer(2193), Integer(TEvexInstructionDb.FormCount));
  Assert.AreEqual(Integer(292), Integer(TEvexInstructionDb.MnemonicCount));
  Assert.AreEqual('vpexpandw zmm, m512', TEvexInstructionDb.SourceSignature(2096));
  for N := 0 to High(ShiftNames) do
  begin
    Assert.AreEqual(ShiftNames[N], TEvexInstructionDb.MnemonicName(280 + N));
    Assert.AreEqual(Integer(280 + N), Integer(TEvexInstructionDb.MnemonicIndexOf(ShiftNames[N])));
    Count := 2;
    if (N mod 3) <> 0 then Count := 3;
    Assert.AreEqual(Integer(Count * 3), Integer(TEvexInstructionDb.MnemonicFormCount(280 + N)));
    for W := 0 to 2 do for K := 0 to Count - 1 do
    begin
      F := ShiftFirst[N] + Count * W + K;
      Assert.AreEqual(Integer(F), Integer(TEvexInstructionDb.MnemonicFormIndex(280 + N, Count * W + K)));
    end;
  end;
end;

procedure TEvexVbmi2ShiftTests.FeatureAndTupleMetadata;
var N, W, K, Count, F: Integer; P: PEvexDbForm; E: TEvexExtensions;
begin
  for N := 0 to High(ShiftNames) do for W := 0 to 2 do
  begin
    Count := 2;
    if (N mod 3) <> 0 then Count := 3;
    for K := 0 to Count - 1 do
    begin
      F := ShiftFirst[N] + Count * W + K;
      P := TEvexInstructionDb.Form(F);
      E := TEvexInstructionDb.RequiredExtensions(F);
      Assert.IsTrue(eeAVX512VBMI2 in E);
      Assert.IsTrue((eeAVX512VL in E) = (W < 2));
      Assert.IsTrue(P^.VectorLength = TDbVectorLength(Ord(dbvl128) + W));
      if N < 6 then Assert.IsTrue(P^.Layout = eolRvmi, IntToStr(F)) else Assert.IsTrue(P^.Layout = eolRvm, IntToStr(F));
      Assert.IsTrue(P^.TupleKind = etkFull);
      if K = 0 then Assert.AreEqual(Integer(0), Integer(P^.TupleScale));
      if K = 1 then Assert.AreEqual(Integer((128 shl W) div 8), Integer(P^.TupleScale));
      if K = 2 then Assert.AreEqual(Integer(4 shl (N mod 3 - 1)), Integer(P^.TupleScale));
      Assert.IsFalse(P^.SupportsSae);
      Assert.IsFalse(P^.SupportsEmbeddedRounding);
    end;
  end;
end;

procedure TEvexVbmi2ShiftTests.RejectInvalidOperands;
begin
  Reject('vpshldw', [V(1, xrw512), V(2, xrw256), V(3, xrw512), TX86Operand.ImmOp(7)], O);
  Reject('vpshldd', [V(1, xrw512), V(2, xrw512), V(3, xrw512)], O);
  Reject('vpshrdq', [V(1, xrw512), V(2, xrw512), M(xms256), TX86Operand.ImmOp(7)], O);
  Reject('vpshldvw', [V(1, xrw512), V(2, xrw512), V(3, xrw512), TX86Operand.ImmOp(7)], O);
  Reject('vpshrdvd', [V(1, xrw512), V(2, xrw512), M(xms32)], O);
  Reject('vpshldq', [V(1, xrw512), V(2, xrw512), V(3, xrw512), TX86Operand.ImmOp(256)], O);
end;

procedure TEvexVbmi2ShiftTests.RejectInvalidOptions;
begin
  Reject('vpshldw', [V(1, xrw512), V(2, xrw512), M(xms16), TX86Operand.ImmOp(7)], O(1, False, True));
  Reject('vpshrdvw', [V(1, xrw512), V(2, xrw512), M(xms16)], O(1, False, True));
  Reject('vpshldd', [V(1, xrw512), V(2, xrw512), V(3, xrw512), TX86Operand.ImmOp(7)], O(0, True));
  Reject('vpshrdvq', [V(1, xrw512), V(2, xrw512), V(3, xrw512)], O(8));
  Assert.AreEqual(Integer(-1), Integer(TEvexInstructionEncoder.SelectForm('vpshldvd', [V(1, xrw512), V(2, xrw512), V(3, xrw512)], O(1), erNone, True)));
  Assert.AreEqual(Integer(-1), Integer(TEvexInstructionEncoder.SelectForm('vpshrdd', [V(1, xrw512), V(2, xrw512), V(3, xrw512), TX86Operand.ImmOp(7)], O(1), erNearest)));
end;

procedure TEvexVbmi2ShiftTests.RejectUnimplementedNeighbors;
begin
  Reject('vpshldvb', [V(1, xrw512), V(2, xrw512), V(3, xrw512)], O);
  Reject('vpshrdvb', [V(1, xrw512), V(2, xrw512), V(3, xrw512)], O);
end;

{$I NativeAsm.Tests.EvexVbmi2Shift.Golden.inc}

initialization
  TDUnitX.RegisterTestFixture(TEvexVbmi2ShiftTests);
end.
