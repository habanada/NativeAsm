unit NativeAsm.Tests.EvexVbmi;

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
  TEvexVbmiTests = class
  private
    procedure CheckBytes(const Expected, Actual: array of Byte);
    function Encode(FormIndex: Integer; const Name: string; const Operands: array of TX86Operand; const Options: TEvexOptions): TBytes;
    procedure Reject(const Name: string; const Operands: array of TX86Operand; const Options: TEvexOptions);
  public
    [Test] procedure InventoryAndStableFormIds;
    [Test] procedure FeatureAndTupleMetadata;
    [Test] procedure CompressExpandOperandDirections;
    [Test] procedure RejectInvalidOperands;
    [Test] procedure RejectInvalidOptions;
    [Test] procedure BytesAllForms;
    [Test] procedure BytesRegisterBanks;
    [Test] procedure BytesMasks;
    [Test] procedure BytesTupleEdges;
    [Test] procedure BytesAddressing;
  end;

implementation

const
{$I NativeAsm.Tests.EvexVbmi.Data.inc}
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

procedure TEvexVbmiTests.CheckBytes(const Expected, Actual: array of Byte);
var I: Integer;
begin
  Assert.AreEqual(Integer(Length(Expected)), Integer(Length(Actual)));
  for I := 0 to High(Expected) do Assert.AreEqual(Integer(Expected[I]), Integer(Actual[I]));
end;

function TEvexVbmiTests.Encode(FormIndex: Integer; const Name: string; const Operands: array of TX86Operand; const Options: TEvexOptions): TBytes;
begin
  Assert.AreEqual(Integer(FormIndex), Integer(TEvexInstructionEncoder.SelectForm(Name, Operands, Options)));
  Result := TEvexInstructionEncoder.Encode(Name, Operands, Options);
  CheckBytes(Result, TEvexInstructionEncoder.EncodeForm(FormIndex, Operands, Options));
end;

procedure TEvexVbmiTests.Reject(const Name: string; const Operands: array of TX86Operand; const Options: TEvexOptions);
var Raised: Boolean;
begin
  Assert.AreEqual(Integer(-1), Integer(TEvexInstructionEncoder.SelectForm(Name, Operands, Options)));
  Raised := False;
  try TEvexInstructionEncoder.Encode(Name, Operands, Options);
  except on EX86EvexError do Raised := True; end;
  Assert.IsTrue(Raised);
end;

procedure TEvexVbmiTests.InventoryAndStableFormIds;
var N, W, K, F: Integer;
begin
  Assert.AreEqual(Integer(2097), Integer(TEvexInstructionDb.FormCount));
  Assert.AreEqual(Integer(280), Integer(TEvexInstructionDb.MnemonicCount));
  Assert.AreEqual('vpabsq zmm, m64bcst', TEvexInstructionDb.SourceSignature(2054));
  for N := 0 to High(VbmiNames) do
  begin
    Assert.AreEqual(VbmiNames[N], TEvexInstructionDb.MnemonicName(273 + N));
    Assert.AreEqual(Integer(273 + N), Integer(TEvexInstructionDb.MnemonicIndexOf(VbmiNames[N])));
    Assert.AreEqual(Integer(6), Integer(TEvexInstructionDb.MnemonicFormCount(273 + N)));
    for W := 0 to 2 do for K := 0 to 1 do
    begin
      F := VbmiFirst[N] + 2 * W + K;
      Assert.AreEqual(Integer(F), Integer(TEvexInstructionDb.MnemonicFormIndex(273 + N, 2 * W + K)));
    end;
  end;
end;

procedure TEvexVbmiTests.FeatureAndTupleMetadata;
var N, W, K, F: Integer; P: PEvexDbForm; E: TEvexExtensions;
begin
  for N := 0 to High(VbmiNames) do for W := 0 to 2 do for K := 0 to 1 do
  begin
    F := VbmiFirst[N] + 2 * W + K;
    P := TEvexInstructionDb.Form(F);
    E := TEvexInstructionDb.RequiredExtensions(F);
    Assert.IsTrue(P^.VectorLength = TDbVectorLength(Ord(dbvl128) + W));
    Assert.IsTrue((eeAVX512VL in E) = (W < 2));
    Assert.IsTrue((eeAVX512VBMI in E) = (N < 3));
    Assert.IsTrue((eeAVX512VBMI2 in E) = (N >= 3));
    Assert.IsFalse(P^.SupportsSae);
    Assert.IsFalse(P^.SupportsEmbeddedRounding);
    if K = 0 then Assert.IsTrue(P^.RmKind = ermRegister) else Assert.IsTrue(P^.RmKind = ermMemory);
  end;
end;

procedure TEvexVbmiTests.CompressExpandOperandDirections;
var W: Integer;
begin
  for W := 0 to 2 do
  begin
    Assert.IsTrue(TEvexInstructionDb.Form(2073 + W * 2)^.Layout = eolRr);
    Assert.IsTrue(TEvexInstructionDb.Form(2074 + W * 2)^.Layout = eolMr);
    Assert.IsTrue(TEvexInstructionDb.Form(2085 + W * 2)^.Layout = eolRm);
    Assert.IsTrue(TEvexInstructionDb.Form(2086 + W * 2)^.Layout = eolRm);
  end;
end;

procedure TEvexVbmiTests.RejectInvalidOperands;
begin
  Reject('vpermb', [V(1, xrw512), V(2, xrw256), V(3, xrw512)], O);
  Reject('vpermi2b', [V(1, xrw512), V(2, xrw512)], O);
  Reject('vpermt2b', [V(1, xrw512), V(2, xrw512), M(xms256)], O);
  Reject('vpcompressb', [M(xms256), V(2, xrw512)], O(1));
  Reject('vpcompressw', [V(1, xrw512), V(2, xrw256)], O(1));
  Reject('vpexpandb', [V(1, xrw512), M(xms256)], O(1));
  Reject('vpexpandw', [V(1, xrw512), V(2, xrw256)], O(1));
end;

procedure TEvexVbmiTests.RejectInvalidOptions;
begin
  Reject('vpermb', [V(1, xrw512), V(2, xrw512), V(3, xrw512)], O(0, True));
  Reject('vpermi2b', [V(1, xrw512), V(2, xrw512), V(3, xrw512)], O(1, False, True));
  Reject('vpermt2b', [V(1, xrw512), V(2, xrw512), V(3, xrw512)], O(8));
  Reject('vpcompressb', [M(xms512), V(2, xrw512)], O(1, True));
  Reject('vpcompressw', [V(1, xrw512), V(2, xrw512)], O(0, True));
  Reject('vpexpandb', [V(1, xrw512), V(2, xrw512)], O(0, True));
  Reject('vpexpandw', [V(1, xrw512), M(xms512)], O(1, False, True));
end;

{$I NativeAsm.Tests.EvexVbmi.Golden.inc}

initialization
  TDUnitX.RegisterTestFixture(TEvexVbmiTests);
end.
