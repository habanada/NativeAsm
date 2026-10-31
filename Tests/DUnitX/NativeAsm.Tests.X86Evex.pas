unit NativeAsm.Tests.X86Evex;

interface

uses
  System.SysUtils,
  DUnitX.TestFramework,
  NativeAsm.InstructionDB,
  NativeAsm.Evex.Db,
  NativeAsm.Evex.Encoder,
  NativeAsm.X86.Model;

type
  TEvexEncodingProc = reference to procedure;

  [TestFixture]
  TEvexEncodingTests = class
  private
    procedure CheckBytes(const Expected: array of Byte; const Actual: TBytes);
    procedure ExpectEvexError(const Proc: TEvexEncodingProc);
    function Zmm(ID: Integer): TX86Operand;
    function Memory(const Address: TX86Address; Size: TX86MemorySize): TX86Operand;
    function Options(MaskID: Byte; Zeroing, Broadcast: Boolean): TEvexOptions;
  public
    [Test] procedure IndependentDatabaseAndLegacyCount;
    [Test] procedure ExtendedRegisterBytes;
    [Test] procedure MaskedZeroingRegisterBytes;
    [Test] procedure CompressedSibMemoryBytes;
    [Test] procedure UncompressibleMemoryBytes;
    [Test] procedure DwordBroadcastBytes;
    [Test] procedure QwordBroadcastBytes;
    [Test] procedure XorRegisterAndBroadcastBytes;
    [Test] procedure RejectsMaskZeroingErrors;
    [Test] procedure RejectsWidthAndMemoryClassErrors;
    [Test] procedure RejectsAddressAndBroadcastErrors;
    [Test] procedure RejectsUnknownAndMismatchedForms;
  end;

implementation

procedure TEvexEncodingTests.CheckBytes(const Expected: array of Byte; const Actual: TBytes);
var
  I: Integer;
begin
  Assert.AreEqual(Integer(Length(Expected)), Integer(Length(Actual)));
  for I := 0 to High(Expected) do Assert.AreEqual(Byte(Expected[I]), Byte(Actual[I]), Format('byte %d', [I]));
end;

procedure TEvexEncodingTests.ExpectEvexError(const Proc: TEvexEncodingProc);
var
  Raised: Boolean;
begin
  Raised := False;
  try
    Proc;
  except
    on EX86EvexError do Raised := True;
  end;
  Assert.IsTrue(Raised, 'EX86EvexError expected');
end;

function TEvexEncodingTests.Zmm(ID: Integer): TX86Operand;
begin
  Result := TX86Operand.RegOp(TX86RegisterRef.Vec(ID, xrw512));
end;

function TEvexEncodingTests.Memory(const Address: TX86Address; Size: TX86MemorySize): TX86Operand;
begin
  Result := TX86Operand.MemOp(TX86MemoryOperand.Create(Address, Size));
end;

function TEvexEncodingTests.Options(MaskID: Byte; Zeroing, Broadcast: Boolean): TEvexOptions;
begin
  Result := Default(TEvexOptions);
  Result.MaskID := MaskID;
  Result.Zeroing := Zeroing;
  Result.Broadcast := Broadcast;
end;

procedure TEvexEncodingTests.IndependentDatabaseAndLegacyCount;
begin
  Assert.AreEqual(Integer(619), TInstructionDb.FormCount);
  Assert.AreEqual(Integer(187), TInstructionDb.MnemonicCount);
  Assert.AreEqual(Integer(12), TEvexInstructionDb.FormCount);
  Assert.AreEqual(Integer(4), TEvexInstructionDb.MnemonicCount);
  Assert.AreEqual(Integer(0), TEvexInstructionDb.MnemonicIndexOf('vaddpd'));
  Assert.AreEqual(Integer(1), TEvexInstructionDb.MnemonicIndexOf('VADDPS'));
  Assert.AreEqual(Integer(2), TEvexInstructionDb.MnemonicIndexOf('vpxord'));
  Assert.AreEqual(Integer(3), TEvexInstructionDb.MnemonicIndexOf('vpxorq'));
  Assert.AreEqual(Integer(3), TEvexInstructionDb.MnemonicFormCount(1));
  Assert.AreEqual(Integer(5), TEvexInstructionDb.MnemonicFormIndex(1, 2));
  Assert.AreEqual('vaddps zmm, zmm, m32bcst', TEvexInstructionDb.SourceSignature(5));
end;

procedure TEvexEncodingTests.ExtendedRegisterBytes;
begin
  CheckBytes([$62, $A1, $74, $40, $58, $C2], TEvexInstructionEncoder.Encode('vaddps', [Zmm(16), Zmm(17), Zmm(18)]));
end;

procedure TEvexEncodingTests.MaskedZeroingRegisterBytes;
begin
  CheckBytes([$62, $01, $8D, $C7, $58, $FD], TEvexInstructionEncoder.Encode('vaddpd', [Zmm(31), Zmm(30), Zmm(29)], Options(7, True, False)));
end;

procedure TEvexEncodingTests.CompressedSibMemoryBytes;
var
  M: TX86Operand;
begin
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(12, xrw64), TX86RegisterRef.Gp(13, xrw64), xs4, 64), xms512);
  CheckBytes([$62, $81, $54, $43, $58, $64, $AC, $01], TEvexInstructionEncoder.Encode('vaddps', [Zmm(20), Zmm(21), M], Options(3, False, False)));
  M := Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(5, xrw64), -8192), xms512);
  CheckBytes([$62, $F1, $6C, $48, $58, $4D, $80], TEvexInstructionEncoder.Encode('vaddps', [Zmm(1), Zmm(2), M]));
  M := Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(0, xrw32), 64, xas32), xms512);
  CheckBytes([$67, $62, $F1, $6C, $48, $58, $48, $01], TEvexInstructionEncoder.Encode('vaddps', [Zmm(1), Zmm(2), M]));
end;

procedure TEvexEncodingTests.UncompressibleMemoryBytes;
var
  M: TX86Operand;
begin
  M := Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(0, xrw64), 65), xms512);
  CheckBytes([$62, $E1, $54, $40, $58, $A0, $41, $00, $00, $00], TEvexInstructionEncoder.Encode('vaddps', [Zmm(20), Zmm(21), M]));
  M := Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(5, xrw64), 8192), xms512);
  CheckBytes([$62, $F1, $6C, $48, $58, $8D, $00, $20, $00, $00], TEvexInstructionEncoder.Encode('vaddps', [Zmm(1), Zmm(2), M]));
  M := Memory(TX86Address.Rip(64), xms512);
  CheckBytes([$62, $F1, $6C, $48, $58, $0D, $40, $00, $00, $00], TEvexInstructionEncoder.Encode('vaddps', [Zmm(1), Zmm(2), M]));
end;

procedure TEvexEncodingTests.DwordBroadcastBytes;
var
  M: TX86Operand;
begin
  M := Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(0, xrw64), 508), xms32);
  CheckBytes([$62, $E1, $74, $D1, $58, $40, $7F], TEvexInstructionEncoder.Encode('vaddps', [Zmm(16), Zmm(17), M], Options(1, True, True)));
end;

procedure TEvexEncodingTests.QwordBroadcastBytes;
var
  M: TX86Operand;
begin
  M := Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(9, xrw64), 1016), xms64);
  CheckBytes([$62, $C1, $D5, $55, $58, $61, $7F], TEvexInstructionEncoder.Encode('vaddpd', [Zmm(20), Zmm(21), M], Options(5, False, True)));
end;

procedure TEvexEncodingTests.XorRegisterAndBroadcastBytes;
var
  M: TX86Operand;
begin
  CheckBytes([$62, $01, $0D, $C7, $EF, $FD], TEvexInstructionEncoder.Encode('vpxord', [Zmm(31), Zmm(30), Zmm(29)], Options(7, True, False)));
  M := Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(9, xrw64), 1016), xms64);
  CheckBytes([$62, $C1, $D5, $52, $EF, $61, $7F], TEvexInstructionEncoder.Encode('vpxorq', [Zmm(20), Zmm(21), M], Options(2, False, True)));
end;

procedure TEvexEncodingTests.RejectsMaskZeroingErrors;
var
  O: array[0..2] of TX86Operand;
begin
  O[0] := Zmm(1);
  O[1] := Zmm(2);
  O[2] := Zmm(3);
  ExpectEvexError(procedure begin TEvexInstructionEncoder.Encode('vaddps', O, Options(0, True, False)); end);
  ExpectEvexError(procedure begin TEvexInstructionEncoder.Encode('vaddps', O, Options(8, False, False)); end);
  Assert.AreEqual(Integer(-1), TEvexInstructionEncoder.SelectForm('vaddps', O, Options(0, True, False)));
end;

procedure TEvexEncodingTests.RejectsWidthAndMemoryClassErrors;
var
  O: array[0..2] of TX86Operand;
begin
  O[0] := Zmm(1);
  O[1] := Zmm(2);
  O[2] := TX86Operand.RegOp(TX86RegisterRef.Vec(3, xrw256));
  ExpectEvexError(procedure begin TEvexInstructionEncoder.Encode('vaddps', O); end);
  O[2] := Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(0, xrw64)), xmsUnspecified);
  ExpectEvexError(procedure begin TEvexInstructionEncoder.Encode('vaddps', O); end);
  O[2] := Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(0, xrw64)), xms32);
  ExpectEvexError(procedure begin TEvexInstructionEncoder.Encode('vaddps', O); end);
end;

procedure TEvexEncodingTests.RejectsAddressAndBroadcastErrors;
var
  O: array[0..2] of TX86Operand;
begin
  O[0] := Zmm(1);
  O[1] := Zmm(2);
  O[2] := Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(16, xrw64)), xms512);
  ExpectEvexError(procedure begin TEvexInstructionEncoder.Encode('vaddps', O); end);
  O[2] := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(0, xrw64), TX86RegisterRef.Vec(3, xrw512)), xms512);
  ExpectEvexError(procedure begin TEvexInstructionEncoder.Encode('vaddps', O); end);
  O[2] := Zmm(3);
  ExpectEvexError(procedure begin TEvexInstructionEncoder.Encode('vaddps', O, Options(1, False, True)); end);
  O[2] := Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(0, xrw64)), xms64);
  ExpectEvexError(procedure begin TEvexInstructionEncoder.Encode('vaddps', O, Options(1, False, True)); end);
end;

procedure TEvexEncodingTests.RejectsUnknownAndMismatchedForms;
var
  O: array[0..2] of TX86Operand;
begin
  O[0] := Zmm(1);
  O[1] := Zmm(2);
  O[2] := Zmm(3);
  Assert.AreEqual(Integer(-1), TEvexInstructionEncoder.SelectForm('vsubps', O, Options(0, False, False)));
  ExpectEvexError(procedure begin TEvexInstructionEncoder.Encode('vsubps', O); end);
  ExpectEvexError(procedure begin TEvexInstructionEncoder.EncodeForm(4, O, Options(0, False, False)); end);
  ExpectEvexError(procedure begin TEvexInstructionEncoder.Encode('vaddps', [O[0], O[1]]); end);
end;

initialization
  TDUnitX.RegisterTestFixture(TEvexEncodingTests);

end.
