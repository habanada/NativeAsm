unit NativeAsm.Tests.X86Evex;

interface

uses
  System.SysUtils,
  DUnitX.TestFramework,
  NativeAsm.InstructionDB,
  NativeAsm.Evex.Db,
  NativeAsm.Evex.Encoder,
  NativeAsm.X86.Model,
  NativeAsm.X86.Prefixes;

type
  TEvexEncodingProc = reference to procedure;

  [TestFixture]
  TEvexEncodingTests = class
  private
    procedure CheckBytes(const Expected: array of Byte; const Actual: TBytes);
    procedure ExpectEvexError(const Proc: TEvexEncodingProc);
    procedure ExpectMetadataError(const Proc: TEvexEncodingProc);
    procedure ExpectPrefixError(const Proc: TEvexEncodingProc);
    function Xmm(ID: Integer): TX86Operand;
    function Ymm(ID: Integer): TX86Operand;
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
    [Test] procedure StableFormOrdinals;
    [Test] procedure FeatureMetadata;
    [Test] procedure SelectsAllFormGroups;
    [Test] procedure RemainingZmmFormBytes;
    [Test] procedure XmmRegisterBytes;
    [Test] procedure YmmRegisterBytes;
    [Test] procedure XmmMemoryBytes;
    [Test] procedure YmmMemoryBytes;
    [Test] procedure XmmBroadcastBytes;
    [Test] procedure YmmBroadcastBytes;
    [Test] procedure UnmaskedLowVlRegisterBytes;
    [Test] procedure XmmDisplacementBoundaries;
    [Test] procedure YmmDisplacementBoundaries;
    [Test] procedure VlAddressVariants;
    [Test] procedure BroadcastDisplacementBoundaries;
    [Test] procedure PackedSingleRoundingBytes;
    [Test] procedure PackedDoubleRoundingBytes;
    [Test] procedure RejectsVlRounding;
    [Test] procedure RejectsMemoryAndXorRounding;
    [Test] procedure RejectsInvalidRoundingAndVlShapes;
    [Test] procedure DescriptorRoundingFlags;
    [Test] procedure RejectsInvalidRoundingMetadata;
    [Test] procedure RejectsInvalidPrefixRounding;
    [Test] procedure DefaultPrefixEncodingUnchanged;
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

procedure TEvexEncodingTests.ExpectMetadataError(const Proc: TEvexEncodingProc);
var
  Raised: Boolean;
begin
  Raised := False;
  try
    Proc;
  except
    on EInvalidOpException do Raised := True;
  end;
  Assert.IsTrue(Raised, 'EInvalidOpException expected');
end;

procedure TEvexEncodingTests.ExpectPrefixError(const Proc: TEvexEncodingProc);
var
  Raised: Boolean;
begin
  Raised := False;
  try
    Proc;
  except
    on EX86PrefixEncodingError do Raised := True;
  end;
  Assert.IsTrue(Raised, 'EX86PrefixEncodingError expected');
end;

function TEvexEncodingTests.Xmm(ID: Integer): TX86Operand;
begin
  Result := TX86Operand.RegOp(TX86RegisterRef.Vec(ID, xrw128));
end;

function TEvexEncodingTests.Ymm(ID: Integer): TX86Operand;
begin
  Result := TX86Operand.RegOp(TX86RegisterRef.Vec(ID, xrw256));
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
  Assert.AreEqual(Integer(36), TEvexInstructionDb.FormCount);
  Assert.AreEqual(Integer(4), TEvexInstructionDb.MnemonicCount);
  Assert.AreEqual(Integer(0), TEvexInstructionDb.MnemonicIndexOf('vaddpd'));
  Assert.AreEqual(Integer(1), TEvexInstructionDb.MnemonicIndexOf('VADDPS'));
  Assert.AreEqual(Integer(2), TEvexInstructionDb.MnemonicIndexOf('vpxord'));
  Assert.AreEqual(Integer(3), TEvexInstructionDb.MnemonicIndexOf('vpxorq'));
  Assert.AreEqual(Integer(9), TEvexInstructionDb.MnemonicFormCount(1));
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

procedure TEvexEncodingTests.StableFormOrdinals;
var
  M, P, F: Integer;
begin
  for M := 0 to 3 do
  begin
    Assert.AreEqual(Integer(9), TEvexInstructionDb.MnemonicFormCount(M));
    for P := 0 to 2 do
    begin
      F := TEvexInstructionDb.MnemonicFormIndex(M, P);
      Assert.AreEqual(Integer(M * 3 + P), F);
      Assert.AreEqual(Integer(M), Integer(TEvexInstructionDb.Form(F)^.MnemonicIndex));
      Assert.AreEqual(Integer(Ord(dbvl512)), Integer(Ord(TEvexInstructionDb.Form(F)^.VectorLength)));
    end;
    for P := 3 to 8 do
    begin
      F := TEvexInstructionDb.MnemonicFormIndex(M, P);
      Assert.AreEqual(Integer(12 + M * 6 + P - 3), F);
      Assert.AreEqual(Integer(M), Integer(TEvexInstructionDb.Form(F)^.MnemonicIndex));
    end;
  end;
  Assert.AreEqual('vaddpd zmm, zmm, zmm', TEvexInstructionDb.SourceSignature(0));
  Assert.AreEqual('vpxorq zmm, zmm, m64bcst', TEvexInstructionDb.SourceSignature(11));
  Assert.AreEqual('vaddpd xmm, xmm, xmm', TEvexInstructionDb.SourceSignature(12));
  Assert.AreEqual('vpxorq ymm, ymm, m64bcst', TEvexInstructionDb.SourceSignature(35));
end;

procedure TEvexEncodingTests.FeatureMetadata;
var
  I: Integer;
  F: PEvexDbForm;
  Extensions: TEvexExtensions;
begin
  for I := 0 to TEvexInstructionDb.FormCount - 1 do
  begin
    F := TEvexInstructionDb.Form(I);
    Extensions := TEvexInstructionDb.RequiredExtensions(I);
    Assert.IsTrue(eeAVX512F in Extensions);
    Assert.AreEqual(Boolean(I >= 12), Boolean(eeAVX512VL in Extensions));
    Assert.AreEqual(Boolean(I >= 12), Boolean(F^.RequiresVL));
    Assert.AreEqual(Boolean((I = 0) or (I = 3)), Boolean(F^.SupportsEmbeddedRounding));
  end;
end;

procedure TEvexEncodingTests.SelectsAllFormGroups;
var
  I: Integer;
  F: PEvexDbForm;
  Width: TX86RegisterWidth;
  O: array[0..2] of TX86Operand;
  Opt: TEvexOptions;
  A, B: TBytes;
begin
  for I := 0 to TEvexInstructionDb.FormCount - 1 do
  begin
    F := TEvexInstructionDb.Form(I);
    case F^.VectorLength of
      dbvl128: Width := xrw128;
      dbvl256: Width := xrw256;
    else
      Width := xrw512;
    end;
    O[0] := TX86Operand.RegOp(TX86RegisterRef.Vec(31, Width));
    O[1] := TX86Operand.RegOp(TX86RegisterRef.Vec(16, Width));
    if F^.RmKind = ermRegister then
      O[2] := TX86Operand.RegOp(TX86RegisterRef.Vec(17, Width))
    else
      O[2] := Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(0, xrw64), 64), F^.RmSize);
    Opt := Options(7, True, F^.RmKind = ermBroadcast);
    Assert.AreEqual(Integer(I), TEvexInstructionEncoder.SelectForm(TEvexInstructionDb.MnemonicName(F^.MnemonicIndex), O, Opt));
    A := TEvexInstructionEncoder.EncodeForm(I, O, Opt);
    B := TEvexInstructionEncoder.Encode(TEvexInstructionDb.MnemonicName(F^.MnemonicIndex), O, Opt);
    CheckBytes(A, B);
  end;
end;

procedure TEvexEncodingTests.RemainingZmmFormBytes;
var
  M: TX86Operand;
begin
  M := Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(0, xrw64), 64), xms512);
  CheckBytes([$62, $E1, $D5, $43, $58, $60, $01], TEvexInstructionEncoder.Encode('vaddpd', [Zmm(20), Zmm(21), M], Options(3, False, False)));
  M := Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(0, xrw64), 64), xms512);
  CheckBytes([$62, $E1, $55, $43, $EF, $60, $01], TEvexInstructionEncoder.Encode('vpxord', [Zmm(20), Zmm(21), M], Options(3, False, False)));
  M := Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(0, xrw64), 508), xms32);
  CheckBytes([$62, $E1, $55, $53, $EF, $60, $7F], TEvexInstructionEncoder.Encode('vpxord', [Zmm(20), Zmm(21), M], Options(3, False, True)));
  CheckBytes([$62, $01, $8D, $C7, $EF, $FD], TEvexInstructionEncoder.Encode('vpxorq', [Zmm(31), Zmm(30), Zmm(29)], Options(7, True, False)));
  M := Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(0, xrw64), 64), xms512);
  CheckBytes([$62, $E1, $D5, $43, $EF, $60, $01], TEvexInstructionEncoder.Encode('vpxorq', [Zmm(20), Zmm(21), M], Options(3, False, False)));
end;

procedure TEvexEncodingTests.XmmRegisterBytes;
begin
  CheckBytes([$62, $01, $8D, $87, $58, $FD], TEvexInstructionEncoder.Encode('vaddpd', [Xmm(31), Xmm(30), Xmm(29)], Options(7, True, False)));
  CheckBytes([$62, $01, $0C, $87, $58, $FD], TEvexInstructionEncoder.Encode('vaddps', [Xmm(31), Xmm(30), Xmm(29)], Options(7, True, False)));
  CheckBytes([$62, $01, $0D, $87, $EF, $FD], TEvexInstructionEncoder.Encode('vpxord', [Xmm(31), Xmm(30), Xmm(29)], Options(7, True, False)));
  CheckBytes([$62, $01, $8D, $87, $EF, $FD], TEvexInstructionEncoder.Encode('vpxorq', [Xmm(31), Xmm(30), Xmm(29)], Options(7, True, False)));
end;

procedure TEvexEncodingTests.YmmRegisterBytes;
begin
  CheckBytes([$62, $01, $8D, $A7, $58, $FD], TEvexInstructionEncoder.Encode('vaddpd', [Ymm(31), Ymm(30), Ymm(29)], Options(7, True, False)));
  CheckBytes([$62, $01, $0C, $A7, $58, $FD], TEvexInstructionEncoder.Encode('vaddps', [Ymm(31), Ymm(30), Ymm(29)], Options(7, True, False)));
  CheckBytes([$62, $01, $0D, $A7, $EF, $FD], TEvexInstructionEncoder.Encode('vpxord', [Ymm(31), Ymm(30), Ymm(29)], Options(7, True, False)));
  CheckBytes([$62, $01, $8D, $A7, $EF, $FD], TEvexInstructionEncoder.Encode('vpxorq', [Ymm(31), Ymm(30), Ymm(29)], Options(7, True, False)));
end;

procedure TEvexEncodingTests.XmmMemoryBytes;
var
  M: TX86Operand;
begin
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(12, xrw64), TX86RegisterRef.Gp(13, xrw64), xs4, 16), xms128);
  CheckBytes([$62, $81, $D5, $03, $58, $64, $AC, $01], TEvexInstructionEncoder.Encode('vaddpd', [Xmm(20), Xmm(21), M], Options(3, False, False)));
  CheckBytes([$62, $81, $54, $03, $58, $64, $AC, $01], TEvexInstructionEncoder.Encode('vaddps', [Xmm(20), Xmm(21), M], Options(3, False, False)));
  CheckBytes([$62, $81, $55, $03, $EF, $64, $AC, $01], TEvexInstructionEncoder.Encode('vpxord', [Xmm(20), Xmm(21), M], Options(3, False, False)));
  CheckBytes([$62, $81, $D5, $03, $EF, $64, $AC, $01], TEvexInstructionEncoder.Encode('vpxorq', [Xmm(20), Xmm(21), M], Options(3, False, False)));
end;

procedure TEvexEncodingTests.YmmMemoryBytes;
var
  M: TX86Operand;
begin
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(12, xrw64), TX86RegisterRef.Gp(13, xrw64), xs4, 32), xms256);
  CheckBytes([$62, $81, $D5, $23, $58, $64, $AC, $01], TEvexInstructionEncoder.Encode('vaddpd', [Ymm(20), Ymm(21), M], Options(3, False, False)));
  CheckBytes([$62, $81, $54, $23, $58, $64, $AC, $01], TEvexInstructionEncoder.Encode('vaddps', [Ymm(20), Ymm(21), M], Options(3, False, False)));
  CheckBytes([$62, $81, $55, $23, $EF, $64, $AC, $01], TEvexInstructionEncoder.Encode('vpxord', [Ymm(20), Ymm(21), M], Options(3, False, False)));
  CheckBytes([$62, $81, $D5, $23, $EF, $64, $AC, $01], TEvexInstructionEncoder.Encode('vpxorq', [Ymm(20), Ymm(21), M], Options(3, False, False)));
end;

procedure TEvexEncodingTests.XmmBroadcastBytes;
var
  M: TX86Operand;
begin
  M := Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(9, xrw64), 1016), xms64);
  CheckBytes([$62, $C1, $D5, $92, $58, $61, $7F], TEvexInstructionEncoder.Encode('vaddpd', [Xmm(20), Xmm(21), M], Options(2, True, True)));
  M := Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(9, xrw64), 508), xms32);
  CheckBytes([$62, $C1, $54, $92, $58, $61, $7F], TEvexInstructionEncoder.Encode('vaddps', [Xmm(20), Xmm(21), M], Options(2, True, True)));
  M := Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(9, xrw64), 508), xms32);
  CheckBytes([$62, $C1, $55, $92, $EF, $61, $7F], TEvexInstructionEncoder.Encode('vpxord', [Xmm(20), Xmm(21), M], Options(2, True, True)));
  M := Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(9, xrw64), 1016), xms64);
  CheckBytes([$62, $C1, $D5, $92, $EF, $61, $7F], TEvexInstructionEncoder.Encode('vpxorq', [Xmm(20), Xmm(21), M], Options(2, True, True)));
end;

procedure TEvexEncodingTests.YmmBroadcastBytes;
var
  M: TX86Operand;
begin
  M := Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(9, xrw64), 1016), xms64);
  CheckBytes([$62, $C1, $D5, $B2, $58, $61, $7F], TEvexInstructionEncoder.Encode('vaddpd', [Ymm(20), Ymm(21), M], Options(2, True, True)));
  M := Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(9, xrw64), 508), xms32);
  CheckBytes([$62, $C1, $54, $B2, $58, $61, $7F], TEvexInstructionEncoder.Encode('vaddps', [Ymm(20), Ymm(21), M], Options(2, True, True)));
  M := Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(9, xrw64), 508), xms32);
  CheckBytes([$62, $C1, $55, $B2, $EF, $61, $7F], TEvexInstructionEncoder.Encode('vpxord', [Ymm(20), Ymm(21), M], Options(2, True, True)));
  M := Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(9, xrw64), 1016), xms64);
  CheckBytes([$62, $C1, $D5, $B2, $EF, $61, $7F], TEvexInstructionEncoder.Encode('vpxorq', [Ymm(20), Ymm(21), M], Options(2, True, True)));
end;

procedure TEvexEncodingTests.UnmaskedLowVlRegisterBytes;
begin
  CheckBytes([$62, $F1, $6C, $08, $58, $CB], TEvexInstructionEncoder.Encode('vaddps', [Xmm(1), Xmm(2), Xmm(3)]));
  CheckBytes([$62, $F1, $ED, $08, $EF, $CB], TEvexInstructionEncoder.Encode('vpxorq', [Xmm(1), Xmm(2), Xmm(3)]));
  CheckBytes([$62, $F1, $6C, $28, $58, $CB], TEvexInstructionEncoder.Encode('vaddps', [Ymm(1), Ymm(2), Ymm(3)]));
  CheckBytes([$62, $F1, $ED, $28, $EF, $CB], TEvexInstructionEncoder.Encode('vpxorq', [Ymm(1), Ymm(2), Ymm(3)]));
end;

procedure TEvexEncodingTests.XmmDisplacementBoundaries;
var
  M: TX86Operand;
begin
  M := Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), -2048), xms128);
  CheckBytes([$62, $D1, $6C, $08, $58, $4D, $80], TEvexInstructionEncoder.Encode('vaddps', [Xmm(1), Xmm(2), M]));
  M := Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 2032), xms128);
  CheckBytes([$62, $D1, $6C, $08, $58, $4D, $7F], TEvexInstructionEncoder.Encode('vaddps', [Xmm(1), Xmm(2), M]));
  M := Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), -2064), xms128);
  CheckBytes([$62, $D1, $6C, $08, $58, $8D, $F0, $F7, $FF, $FF], TEvexInstructionEncoder.Encode('vaddps', [Xmm(1), Xmm(2), M]));
  M := Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 2048), xms128);
  CheckBytes([$62, $D1, $6C, $08, $58, $8D, $00, $08, $00, $00], TEvexInstructionEncoder.Encode('vaddps', [Xmm(1), Xmm(2), M]));
  M := Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 17), xms128);
  CheckBytes([$62, $D1, $6C, $08, $58, $8D, $11, $00, $00, $00], TEvexInstructionEncoder.Encode('vaddps', [Xmm(1), Xmm(2), M]));
  M := Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 0), xms128);
  CheckBytes([$62, $D1, $6C, $08, $58, $4D, $00], TEvexInstructionEncoder.Encode('vaddps', [Xmm(1), Xmm(2), M]));
end;

procedure TEvexEncodingTests.YmmDisplacementBoundaries;
var
  M: TX86Operand;
begin
  M := Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), -4096), xms256);
  CheckBytes([$62, $D1, $6C, $28, $58, $4D, $80], TEvexInstructionEncoder.Encode('vaddps', [Ymm(1), Ymm(2), M]));
  M := Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 4064), xms256);
  CheckBytes([$62, $D1, $6C, $28, $58, $4D, $7F], TEvexInstructionEncoder.Encode('vaddps', [Ymm(1), Ymm(2), M]));
  M := Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), -4128), xms256);
  CheckBytes([$62, $D1, $6C, $28, $58, $8D, $E0, $EF, $FF, $FF], TEvexInstructionEncoder.Encode('vaddps', [Ymm(1), Ymm(2), M]));
  M := Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 4096), xms256);
  CheckBytes([$62, $D1, $6C, $28, $58, $8D, $00, $10, $00, $00], TEvexInstructionEncoder.Encode('vaddps', [Ymm(1), Ymm(2), M]));
  M := Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 33), xms256);
  CheckBytes([$62, $D1, $6C, $28, $58, $8D, $21, $00, $00, $00], TEvexInstructionEncoder.Encode('vaddps', [Ymm(1), Ymm(2), M]));
  M := Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 0), xms256);
  CheckBytes([$62, $D1, $6C, $28, $58, $4D, $00], TEvexInstructionEncoder.Encode('vaddps', [Ymm(1), Ymm(2), M]));
end;

procedure TEvexEncodingTests.VlAddressVariants;
var
  M: TX86Operand;
begin
  M := Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(0, xrw32), 16, xas32), xms128);
  CheckBytes([$67, $62, $F1, $6C, $08, $58, $48, $01], TEvexInstructionEncoder.Encode('vaddps', [Xmm(1), Xmm(2), M]));
  M := Memory(TX86Address.Rip(32), xms256);
  CheckBytes([$62, $F1, $6C, $28, $58, $0D, $20, $00, $00, $00], TEvexInstructionEncoder.Encode('vaddps', [Ymm(1), Ymm(2), M]));
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(12, xrw64), TX86RegisterRef.Gp(13, xrw64), xs8, -32), xms256);
  CheckBytes([$62, $01, $FD, $A7, $EF, $7C, $EC, $FF], TEvexInstructionEncoder.Encode('vpxorq', [Ymm(31), Ymm(16), M], Options(7, True, False)));
end;

procedure TEvexEncodingTests.BroadcastDisplacementBoundaries;
var
  M: TX86Operand;
begin
  M := Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(0, xrw64), -512), xms32);
  CheckBytes([$62, $E1, $54, $11, $58, $60, $80], TEvexInstructionEncoder.Encode('vaddps', [Xmm(20), Xmm(21), M], Options(1, False, True)));
  M := Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(0, xrw64), 512), xms32);
  CheckBytes([$62, $E1, $54, $31, $58, $A0, $00, $02, $00, $00], TEvexInstructionEncoder.Encode('vaddps', [Ymm(20), Ymm(21), M], Options(1, False, True)));
  M := Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(0, xrw64), -1024), xms64);
  CheckBytes([$62, $E1, $D5, $11, $EF, $60, $80], TEvexInstructionEncoder.Encode('vpxorq', [Xmm(20), Xmm(21), M], Options(1, False, True)));
  M := Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(0, xrw64), 9), xms64);
  CheckBytes([$62, $E1, $D5, $31, $EF, $A0, $09, $00, $00, $00], TEvexInstructionEncoder.Encode('vpxorq', [Ymm(20), Ymm(21), M], Options(1, False, True)));
end;

procedure TEvexEncodingTests.PackedSingleRoundingBytes;
begin
  CheckBytes([$62, $01, $0C, $10, $58, $FD], TEvexInstructionEncoder.Encode('vaddps', [Zmm(31), Zmm(30), Zmm(29)], Options(0, False, False), erNearest));
  CheckBytes([$62, $01, $0C, $30, $58, $FD], TEvexInstructionEncoder.Encode('vaddps', [Zmm(31), Zmm(30), Zmm(29)], Options(0, False, False), erDown));
  CheckBytes([$62, $01, $0C, $50, $58, $FD], TEvexInstructionEncoder.Encode('vaddps', [Zmm(31), Zmm(30), Zmm(29)], Options(0, False, False), erUp));
  CheckBytes([$62, $01, $0C, $70, $58, $FD], TEvexInstructionEncoder.Encode('vaddps', [Zmm(31), Zmm(30), Zmm(29)], Options(0, False, False), erTruncate));
end;

procedure TEvexEncodingTests.PackedDoubleRoundingBytes;
begin
  CheckBytes([$62, $01, $8D, $97, $58, $FD], TEvexInstructionEncoder.Encode('vaddpd', [Zmm(31), Zmm(30), Zmm(29)], Options(7, True, False), erNearest));
  CheckBytes([$62, $01, $8D, $B7, $58, $FD], TEvexInstructionEncoder.Encode('vaddpd', [Zmm(31), Zmm(30), Zmm(29)], Options(7, True, False), erDown));
  CheckBytes([$62, $01, $8D, $D7, $58, $FD], TEvexInstructionEncoder.Encode('vaddpd', [Zmm(31), Zmm(30), Zmm(29)], Options(7, True, False), erUp));
  CheckBytes([$62, $01, $8D, $F7, $58, $FD], TEvexInstructionEncoder.Encode('vaddpd', [Zmm(31), Zmm(30), Zmm(29)], Options(7, True, False), erTruncate));
end;

procedure TEvexEncodingTests.RejectsVlRounding;
var
  R: TEvexRoundingMode;
begin
  for R := erNearest to erTruncate do
  begin
    Assert.AreEqual(Integer(-1), TEvexInstructionEncoder.SelectForm('vaddps', [Xmm(1), Xmm(2), Xmm(3)], Options(1, False, False), R));
    ExpectEvexError(procedure begin TEvexInstructionEncoder.Encode('vaddps', [Xmm(1), Xmm(2), Xmm(3)], Options(1, False, False), R); end);
    ExpectEvexError(procedure begin TEvexInstructionEncoder.Encode('vaddpd', [Ymm(1), Ymm(2), Ymm(3)], Options(1, False, False), R); end);
  end;
end;

procedure TEvexEncodingTests.RejectsMemoryAndXorRounding;
var
  M: TX86Operand;
begin
  M := Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(0, xrw64)), xms512);
  ExpectEvexError(procedure begin TEvexInstructionEncoder.Encode('vaddps', [Zmm(1), Zmm(2), M], Options(1, False, False), erNearest); end);
  M := Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(0, xrw64)), xms32);
  ExpectEvexError(procedure begin TEvexInstructionEncoder.Encode('vaddps', [Zmm(1), Zmm(2), M], Options(1, False, True), erNearest); end);
  ExpectEvexError(procedure begin TEvexInstructionEncoder.Encode('vpxord', [Zmm(1), Zmm(2), Zmm(3)], Options(1, False, False), erNearest); end);
  ExpectEvexError(procedure begin TEvexInstructionEncoder.Encode('vpxorq', [Zmm(1), Zmm(2), Zmm(3)], Options(1, False, False), erTruncate); end);
  ExpectEvexError(procedure begin TEvexInstructionEncoder.Encode('vaddps', [Zmm(1), Zmm(2), Zmm(3)], Options(1, False, True), erNearest); end);
  ExpectEvexError(procedure begin TEvexInstructionEncoder.Encode('vaddps', [Zmm(1), Zmm(2), Zmm(3)], Options(0, True, False), erNearest); end);
end;

procedure TEvexEncodingTests.RejectsInvalidRoundingAndVlShapes;
var
  R: TEvexRoundingMode;
  M: TX86Operand;
begin
  FillChar(R, SizeOf(R), $FF);
  ExpectEvexError(procedure begin TEvexInstructionEncoder.Encode('vaddps', [Zmm(1), Zmm(2), Zmm(3)], Options(1, False, False), R); end);
  ExpectEvexError(procedure begin TEvexInstructionEncoder.Encode('vaddps', [Xmm(1), Ymm(2), Xmm(3)]); end);
  ExpectEvexError(procedure begin TEvexInstructionEncoder.Encode('vaddpd', [Ymm(1), Ymm(2), Xmm(3)]); end);
  ExpectEvexError(procedure begin TEvexInstructionEncoder.EncodeForm(18, [Ymm(1), Ymm(2), Ymm(3)], Options(0, False, False)); end);
  M := Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(0, xrw64)), xms256);
  ExpectEvexError(procedure begin TEvexInstructionEncoder.Encode('vaddps', [Xmm(1), Xmm(2), M]); end);
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(0, xrw64), TX86RegisterRef.Vec(3, xrw128)), xms128);
  ExpectEvexError(procedure begin TEvexInstructionEncoder.Encode('vaddps', [Xmm(1), Xmm(2), M]); end);
end;

procedure TEvexEncodingTests.DescriptorRoundingFlags;
var
  E: TDbEncodingInfo;
  RC: Integer;
begin
  for RC := 0 to 3 do
  begin
    E := TDbEncodingInfo.Evex(dbom1, mpNone, dbw0, dbvl512, 1, -1, 0, DB_EF_EVEX_B or DB_EF_EVEX_RC or (Cardinal(RC) shl DB_EF_EVEX_RC_SHIFT));
    E.Validate(3);
    Assert.AreEqual(Cardinal(RC), Cardinal((E.Flags and DB_EF_EVEX_RC_MASK) shr DB_EF_EVEX_RC_SHIFT));
  end;
end;

procedure TEvexEncodingTests.RejectsInvalidRoundingMetadata;
var
  E: TDbEncodingInfo;
begin
  E := TDbEncodingInfo.Evex(dbom1, mpNone, dbw0, dbvl512, 1, -1, 0, DB_EF_EVEX_RC);
  ExpectMetadataError(procedure begin E.Validate(3); end);
  E.Flags := DB_EF_EVEX_B or (Cardinal(1) shl DB_EF_EVEX_RC_SHIFT);
  ExpectMetadataError(procedure begin E.Validate(3); end);
  E.Flags := DB_EF_EVEX_B or DB_EF_EVEX_RC;
  E.VectorLength := dbvl128;
  ExpectMetadataError(procedure begin E.Validate(3); end);
  E.VectorLength := dbvl256;
  ExpectMetadataError(procedure begin E.Validate(3); end);
  E.VectorLength := dbvl512;
  E.Family := dbefVex;
  ExpectMetadataError(procedure begin E.Validate(3); end);
  E.Family := dbefLegacy;
  ExpectMetadataError(procedure begin E.Validate(3); end);
  E.Family := dbefEvex;
  E.Flags := DB_EF_EVEX_B or DB_EF_EVEX_RC or DB_EF_APX_LEGACY;
  ExpectMetadataError(procedure begin E.Validate(3); end);
  E.Flags := DB_EF_EVEX_B or DB_EF_EVEX_RC or DB_EF_APX_VEX;
  ExpectMetadataError(procedure begin E.Validate(3); end);
  E.Flags := DB_EF_EVEX_B or DB_EF_EVEX_RC or $800;
  ExpectMetadataError(procedure begin E.Validate(3); end);
end;

procedure TEvexEncodingTests.RejectsInvalidPrefixRounding;
var
  C: TX86EvexControl;
  P: TX86PrefixOperands;
  R: TX86EvexRounding;
begin
  C := TX86EvexControl.Vector(xom1, xmpNone, False, xel512, False, True);
  P := TX86PrefixOperands.RegReg(TX86RegisterRef.Vec(1, xrw512), TX86RegisterRef.Vec(3, xrw512));
  FillChar(R, SizeOf(R), $FF);
  ExpectPrefixError(procedure begin TX86PrefixEncoder.Evex(C, P, R); end);
  C.BroadcastOrRounding := False;
  ExpectPrefixError(procedure begin TX86PrefixEncoder.Evex(C, P, xerNearest); end);
  C.BroadcastOrRounding := True;
  C.VectorLength := xel256;
  ExpectPrefixError(procedure begin TX86PrefixEncoder.Evex(C, P, xerNearest); end);
  C.VectorLength := xel512;
  C.Mode := xemApxVex;
  ExpectPrefixError(procedure begin TX86PrefixEncoder.Evex(C, P, xerNearest); end);
  C.Mode := xemVector;
  P.RmField := TX86RegisterRef.Vec(3, xrw256);
  ExpectPrefixError(procedure begin TX86PrefixEncoder.Evex(C, P, xerNearest); end);
  P.RmField := TX86RegisterRef.Gp(3, xrw64);
  ExpectPrefixError(procedure begin TX86PrefixEncoder.Evex(C, P, xerNearest); end);
  P.HasRm := False;
  P.HasAddress := True;
  ExpectPrefixError(procedure begin TX86PrefixEncoder.Evex(C, P, xerNearest); end);
  P.HasAddress := False;
  ExpectPrefixError(procedure begin TX86PrefixEncoder.Evex(C, P, xerNearest); end);
end;

procedure TEvexEncodingTests.DefaultPrefixEncodingUnchanged;
var
  L: TX86EvexLength;
  C: TX86EvexControl;
  P: TX86PrefixOperands;
  A, B: TX86PrefixEncoding;
  I: Integer;
  Width: TX86RegisterWidth;
begin
  for L := xel128 to xel512 do
  begin
    case L of
      xel128: Width := xrw128;
      xel256: Width := xrw256;
    else
      Width := xrw512;
    end;
    P := TX86PrefixOperands.RegReg(TX86RegisterRef.Vec(1, Width), TX86RegisterRef.Vec(3, Width));
    P := P.WithVvvv(TX86RegisterRef.Vec(2, Width));
    C := TX86EvexControl.Vector(xom1, xmpNone, False, L);
    A := TX86PrefixEncoder.Evex(C, P);
    B := TX86PrefixEncoder.Evex(C, P, xerNone);
    Assert.AreEqual(Integer(A.TotalPrefixSize), Integer(B.TotalPrefixSize));
    for I := 0 to 3 do Assert.AreEqual(Byte(A.ByteAt(I)), Byte(B.ByteAt(I)));
    Assert.AreEqual(Byte(Ord(L)), Byte((A.Byte3 shr 5) and 3));
  end;
end;

initialization
  TDUnitX.RegisterTestFixture(TEvexEncodingTests);

end.
