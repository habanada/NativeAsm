unit NativeAsm.Tests.EvexByteAlgorithms;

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
  TEvexByteAlgorithmsTests = class
  private
    procedure CheckBytes(const Expected, Actual: array of Byte);
    function Encode(FormIndex: Integer; const Name: string; const Operands: array of TX86Operand; const Options: TEvexOptions): TBytes;
    procedure Reject(const Name: string; const Operands: array of TX86Operand; const Options: TEvexOptions);
  public
    [Test] procedure InventoryAndFormIds;
    [Test] procedure ScalarTupleAndFeatureMetadata;
    [Test] procedure RejectInvalidOperands;
    [Test] procedure RejectInvalidControls;
    [Test] procedure BytesAllForms;
    [Test] procedure BytesRegisterBanks;
    [Test] procedure BytesMasks;
    [Test] procedure BytesTupleEdges;
    [Test] procedure BytesAddressing;
  end;

implementation

const
{$I NativeAsm.Tests.EvexByteAlgorithms.Data.inc}
  Widths: array[0..2] of TX86RegisterWidth = (xrw128, xrw256, xrw512);
  Sizes: array[0..2] of TX86MemorySize = (xms128, xms256, xms512);
  Scalars: array[0..3] of TX86MemorySize = (xms8, xms16, xms32, xms64);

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

procedure TEvexByteAlgorithmsTests.CheckBytes(const Expected, Actual: array of Byte);
var I: Integer;
begin
  Assert.AreEqual(Integer(Length(Expected)), Integer(Length(Actual)));
  for I := 0 to High(Expected) do Assert.AreEqual(Integer(Expected[I]), Integer(Actual[I]));
end;

function TEvexByteAlgorithmsTests.Encode(FormIndex: Integer; const Name: string; const Operands: array of TX86Operand; const Options: TEvexOptions): TBytes;
begin
  Assert.AreEqual(Integer(FormIndex), Integer(TEvexInstructionEncoder.SelectForm(Name, Operands, Options)));
  Result := TEvexInstructionEncoder.Encode(Name, Operands, Options);
  CheckBytes(Result, TEvexInstructionEncoder.EncodeForm(FormIndex, Operands, Options));
end;

procedure TEvexByteAlgorithmsTests.Reject(const Name: string; const Operands: array of TX86Operand; const Options: TEvexOptions);
var Raised: Boolean;
begin
  Assert.AreEqual(Integer(-1), Integer(TEvexInstructionEncoder.SelectForm(Name, Operands, Options)));
  Raised := False;
  try TEvexInstructionEncoder.Encode(Name, Operands, Options);
  except on EX86EvexError do Raised := True; end;
  Assert.IsTrue(Raised);
end;

procedure TEvexByteAlgorithmsTests.InventoryAndFormIds;
var N, W, K, F, PerWidth: Integer;
begin
  Assert.AreEqual(Integer(2193), Integer(TEvexInstructionDb.FormCount));
  Assert.AreEqual(Integer(292), Integer(TEvexInstructionDb.MnemonicCount));
  Assert.AreEqual('vpmovm2w zmm, k', TEvexInstructionDb.SourceSignature(2000));
  for N := 0 to High(ByteNames) do
  begin
    Assert.AreEqual(ByteNames[N], TEvexInstructionDb.MnemonicName(ByteMnemonicIds[N]));
    Assert.AreEqual(Integer(ByteMnemonicIds[N]), Integer(TEvexInstructionDb.MnemonicIndexOf(ByteNames[N])));
    Assert.AreEqual(Integer(ByteCounts[N]), Integer(TEvexInstructionDb.MnemonicFormCount(ByteMnemonicIds[N])));
    PerWidth := ByteCounts[N] div 3;
    for W := 0 to 2 do for K := 0 to PerWidth - 1 do
    begin
      F := ByteFirst[N] + W * PerWidth + K;
      Assert.AreEqual(Integer(F), Integer(TEvexInstructionDb.MnemonicFormIndex(ByteMnemonicIds[N], W * PerWidth + K)));
    end;
  end;
end;

procedure TEvexByteAlgorithmsTests.ScalarTupleAndFeatureMetadata;
var N, W, K, F, PerWidth: Integer; P: PEvexDbForm; E: TEvexExtensions;
begin
  for N := 0 to High(ByteNames) do for W := 0 to 2 do
  begin
    PerWidth := ByteCounts[N] div 3;
    for K := 0 to PerWidth - 1 do
    begin
      F := ByteFirst[N] + W * PerWidth + K;
      P := TEvexInstructionDb.Form(F);
      E := TEvexInstructionDb.RequiredExtensions(F);
      Assert.AreEqual(Integer(Ord(W < 2)), Integer(Ord(eeAVX512VL in E)));
      Assert.IsTrue(P^.Layout = eolRm);
      Assert.IsTrue(P^.VectorLength = TDbVectorLength(Ord(dbvl128) + W));
      Assert.IsFalse(P^.SupportsSae);
      Assert.IsFalse(P^.SupportsEmbeddedRounding);
      if (N < 2) or (N = 4) or (N = 5) then Assert.IsTrue(eeAVX512BW in E)
      else Assert.IsTrue(eeAVX512F in E);
      if N < 4 then
      begin
        Assert.IsTrue(P^.TupleKind = etkTuple1Scalar);
        Assert.IsTrue(P^.RmRegisterLength = dbvl128);
        if K = 0 then Assert.AreEqual(Integer(0), Integer(P^.TupleScale))
        else Assert.AreEqual(Integer(1 shl N), Integer(P^.TupleScale));
      end
      else
      begin
        Assert.IsTrue(P^.TupleKind = etkFull);
        if K = 0 then Assert.AreEqual(Integer(0), Integer(P^.TupleScale))
        else if K = 1 then Assert.AreEqual(Integer(16 shl W), Integer(P^.TupleScale))
        else Assert.AreEqual(Integer(1 shl (N - 4)), Integer(P^.TupleScale));
      end;
    end;
  end;
end;

procedure TEvexByteAlgorithmsTests.RejectInvalidOperands;
var N: Integer;
begin
  for N := 0 to 3 do
  begin
    Reject(ByteNames[N], [V(0, xrw512), V(1, xrw256)], O);
    Reject(ByteNames[N], [V(0, xrw512), M(xms512)], O);
    Reject(ByteNames[N], [V(0, xrw512), M(Scalars[(N+1) mod 4])], O);
    Reject(ByteNames[N], [V(0, xrw512), TX86Operand.RegOp(TX86RegisterRef.Gp(2, xrw32))], O);
  end;
  Reject('vpabsb', [V(0, xrw512), V(1, xrw128)], O);
  Reject('vpabsw', [V(0, xrw512), M(xms16)], O);
  Reject('vpabsd', [V(0, xrw512), M(xms8)], O);
  Reject('vpabsq', [V(0, xrw512), M(xms16)], O);
end;

procedure TEvexByteAlgorithmsTests.RejectInvalidControls;
var N: Integer;
begin
  for N := 0 to High(ByteNames) do
  begin
    Reject(ByteNames[N], [V(0, xrw512), V(1, xrw128)], O(0, True));
    Reject(ByteNames[N], [V(0, xrw512), V(1, xrw128)], O(1, False, True));
  end;
  Reject('vpabsb', [V(0, xrw512), M(xms8)], O(1, False, True));
  Reject('vpabsw', [V(0, xrw512), M(xms16)], O(1, False, True));
end;

{$I NativeAsm.Tests.EvexByteAlgorithms.Golden.inc}

initialization
  TDUnitX.RegisterTestFixture(TEvexByteAlgorithmsTests);
end.
