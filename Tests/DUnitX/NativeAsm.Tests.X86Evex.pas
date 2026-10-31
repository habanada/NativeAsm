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
    function VectorOperand(ID: Integer; VectorLength: TDbVectorLength): TX86Operand;
    function VsibOperands(FormIndex: Integer): TArray<TX86Operand>;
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
    [Test] procedure GatherSameWidthBytes;
    [Test] procedure GatherMixedWidthBytes;
    [Test] procedure ScatterSameWidthBytes;
    [Test] procedure ScatterMixedWidthBytes;
    [Test] procedure VsibAllVectorRegisterBits;
    [Test] procedure VsibDwordTupleBoundaries;
    [Test] procedure VsibQwordTupleBoundaries;
    [Test] procedure VsibZeroDisplacementBases;
    [Test] procedure VsibIndexOnlyAddressBytes;
    [Test] procedure VsibAddress32Bytes;
    [Test] procedure VsibDisp32Limits;
    [Test] procedure VsibAllMaskBytes;
    [Test] procedure VsibLlvmReferenceBytes;
    [Test] procedure VsibStableMetadata;
    [Test] procedure VsibMixedWidthMetadata;
    [Test] procedure RejectsVsibUnsafeOptions;
    [Test] procedure RejectsVsibRounding;
    [Test] procedure RejectsVsibAliasedGather;
    [Test] procedure RejectsVsibOperandShapes;
    [Test] procedure RejectsVsibMemorySizes;
    [Test] procedure RejectsVsibMalformedAddresses;
    [Test] procedure RejectsVsibInvalidRegisters;
    [Test] procedure RejectsVsibCrossFormEncoding;
    [Test] procedure RejectsUnmaskedVsibOverload;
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

function TEvexEncodingTests.VectorOperand(ID: Integer; VectorLength: TDbVectorLength): TX86Operand;
begin
  case VectorLength of
    dbvl128: Result := Xmm(ID);
    dbvl256: Result := Ymm(ID);
    dbvl512: Result := Zmm(ID);
  else
    raise EInvalidOpException.Create('Vector length expected in EVEX test');
  end;
end;

function TEvexEncodingTests.VsibOperands(FormIndex: Integer): TArray<TX86Operand>;
var
  F: PEvexDbForm;
  RegIndex: Integer;
  Index: TX86Operand;
begin
  F := TEvexInstructionDb.Form(FormIndex);
  if F^.Layout = eolGather then RegIndex := 0 else RegIndex := 1;
  SetLength(Result, 2);
  Result[RegIndex] := VectorOperand(31, F^.RegisterLength);
  Index := VectorOperand(16, F^.VsibIndexLength);
  Result[1 - RegIndex] := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(0, xrw64), Index.Reg, xs4, 64), F^.RmSize);
end;

procedure TEvexEncodingTests.IndependentDatabaseAndLegacyCount;
begin
  Assert.AreEqual(Integer(619), TInstructionDb.FormCount);
  Assert.AreEqual(Integer(187), TInstructionDb.MnemonicCount);
  Assert.AreEqual(Integer(84), TEvexInstructionDb.FormCount);
  Assert.AreEqual(Integer(20), TEvexInstructionDb.MnemonicCount);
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
  NeedsVL: Boolean;
begin
  for I := 0 to TEvexInstructionDb.FormCount - 1 do
  begin
    F := TEvexInstructionDb.Form(I);
    Extensions := TEvexInstructionDb.RequiredExtensions(I);
    if I < 36 then NeedsVL := I >= 12 else NeedsVL := ((I - 36) mod 3) <> 2;
    Assert.IsTrue(eeAVX512F in Extensions);
    Assert.AreEqual(Boolean(NeedsVL), Boolean(eeAVX512VL in Extensions));
    Assert.AreEqual(Boolean(NeedsVL), Boolean(F^.RequiresVL));
    Assert.AreEqual(Boolean((I = 0) or (I = 3)), Boolean(F^.SupportsEmbeddedRounding));
  end;
end;

procedure TEvexEncodingTests.SelectsAllFormGroups;
var
  I: Integer;
  F: PEvexDbForm;
  O: TArray<TX86Operand>;
  Opt: TEvexOptions;
  A, B: TBytes;
begin
  for I := 0 to TEvexInstructionDb.FormCount - 1 do
  begin
    F := TEvexInstructionDb.Form(I);
    if F^.Layout = eolRvm then
    begin
      SetLength(O, 3);
      O[0] := VectorOperand(31, F^.VectorLength);
      O[1] := VectorOperand(16, F^.VectorLength);
      if F^.RmKind = ermRegister then O[2] := VectorOperand(17, F^.VectorLength)
      else O[2] := Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(0, xrw64), 64), F^.RmSize);
      Opt := Options(7, True, F^.RmKind = ermBroadcast);
    end
    else
    begin
      O := VsibOperands(I);
      Opt := Options(7, False, False);
    end;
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

procedure TEvexEncodingTests.GatherSameWidthBytes;
var
  M: TX86Operand;
begin
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(13, xrw64), TX86RegisterRef.Vec(29, xrw128), xs8, 508), xms32);
  CheckBytes([$62, $02, $7D, $07, $92, $7C, $ED, $7F], TEvexInstructionEncoder.Encode('vgatherdps', [Xmm(31), M], Options(7, False, False)));
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(13, xrw64), TX86RegisterRef.Vec(29, xrw256), xs8, 508), xms32);
  CheckBytes([$62, $02, $7D, $27, $92, $7C, $ED, $7F], TEvexInstructionEncoder.Encode('vgatherdps', [Ymm(31), M], Options(7, False, False)));
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(13, xrw64), TX86RegisterRef.Vec(29, xrw512), xs8, 508), xms32);
  CheckBytes([$62, $02, $7D, $47, $92, $7C, $ED, $7F], TEvexInstructionEncoder.Encode('vgatherdps', [Zmm(31), M], Options(7, False, False)));
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(13, xrw64), TX86RegisterRef.Vec(29, xrw128), xs8, 1016), xms64);
  CheckBytes([$62, $02, $FD, $07, $93, $7C, $ED, $7F], TEvexInstructionEncoder.Encode('vgatherqpd', [Xmm(31), M], Options(7, False, False)));
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(13, xrw64), TX86RegisterRef.Vec(29, xrw256), xs8, 1016), xms64);
  CheckBytes([$62, $02, $FD, $27, $93, $7C, $ED, $7F], TEvexInstructionEncoder.Encode('vgatherqpd', [Ymm(31), M], Options(7, False, False)));
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(13, xrw64), TX86RegisterRef.Vec(29, xrw512), xs8, 1016), xms64);
  CheckBytes([$62, $02, $FD, $47, $93, $7C, $ED, $7F], TEvexInstructionEncoder.Encode('vgatherqpd', [Zmm(31), M], Options(7, False, False)));
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(13, xrw64), TX86RegisterRef.Vec(29, xrw128), xs8, 508), xms32);
  CheckBytes([$62, $02, $7D, $07, $90, $7C, $ED, $7F], TEvexInstructionEncoder.Encode('vpgatherdd', [Xmm(31), M], Options(7, False, False)));
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(13, xrw64), TX86RegisterRef.Vec(29, xrw256), xs8, 508), xms32);
  CheckBytes([$62, $02, $7D, $27, $90, $7C, $ED, $7F], TEvexInstructionEncoder.Encode('vpgatherdd', [Ymm(31), M], Options(7, False, False)));
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(13, xrw64), TX86RegisterRef.Vec(29, xrw512), xs8, 508), xms32);
  CheckBytes([$62, $02, $7D, $47, $90, $7C, $ED, $7F], TEvexInstructionEncoder.Encode('vpgatherdd', [Zmm(31), M], Options(7, False, False)));
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(13, xrw64), TX86RegisterRef.Vec(29, xrw128), xs8, 1016), xms64);
  CheckBytes([$62, $02, $FD, $07, $91, $7C, $ED, $7F], TEvexInstructionEncoder.Encode('vpgatherqq', [Xmm(31), M], Options(7, False, False)));
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(13, xrw64), TX86RegisterRef.Vec(29, xrw256), xs8, 1016), xms64);
  CheckBytes([$62, $02, $FD, $27, $91, $7C, $ED, $7F], TEvexInstructionEncoder.Encode('vpgatherqq', [Ymm(31), M], Options(7, False, False)));
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(13, xrw64), TX86RegisterRef.Vec(29, xrw512), xs8, 1016), xms64);
  CheckBytes([$62, $02, $FD, $47, $91, $7C, $ED, $7F], TEvexInstructionEncoder.Encode('vpgatherqq', [Zmm(31), M], Options(7, False, False)));
end;

procedure TEvexEncodingTests.GatherMixedWidthBytes;
var
  M: TX86Operand;
begin
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(13, xrw64), TX86RegisterRef.Vec(29, xrw128), xs8, 1016), xms64);
  CheckBytes([$62, $02, $FD, $07, $92, $7C, $ED, $7F], TEvexInstructionEncoder.Encode('vgatherdpd', [Xmm(31), M], Options(7, False, False)));
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(13, xrw64), TX86RegisterRef.Vec(29, xrw128), xs8, 1016), xms64);
  CheckBytes([$62, $02, $FD, $27, $92, $7C, $ED, $7F], TEvexInstructionEncoder.Encode('vgatherdpd', [Ymm(31), M], Options(7, False, False)));
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(13, xrw64), TX86RegisterRef.Vec(29, xrw256), xs8, 1016), xms64);
  CheckBytes([$62, $02, $FD, $47, $92, $7C, $ED, $7F], TEvexInstructionEncoder.Encode('vgatherdpd', [Zmm(31), M], Options(7, False, False)));
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(13, xrw64), TX86RegisterRef.Vec(29, xrw128), xs8, 508), xms32);
  CheckBytes([$62, $02, $7D, $07, $93, $7C, $ED, $7F], TEvexInstructionEncoder.Encode('vgatherqps', [Xmm(31), M], Options(7, False, False)));
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(13, xrw64), TX86RegisterRef.Vec(29, xrw256), xs8, 508), xms32);
  CheckBytes([$62, $02, $7D, $27, $93, $7C, $ED, $7F], TEvexInstructionEncoder.Encode('vgatherqps', [Xmm(31), M], Options(7, False, False)));
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(13, xrw64), TX86RegisterRef.Vec(29, xrw512), xs8, 508), xms32);
  CheckBytes([$62, $02, $7D, $47, $93, $7C, $ED, $7F], TEvexInstructionEncoder.Encode('vgatherqps', [Ymm(31), M], Options(7, False, False)));
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(13, xrw64), TX86RegisterRef.Vec(29, xrw128), xs8, 1016), xms64);
  CheckBytes([$62, $02, $FD, $07, $90, $7C, $ED, $7F], TEvexInstructionEncoder.Encode('vpgatherdq', [Xmm(31), M], Options(7, False, False)));
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(13, xrw64), TX86RegisterRef.Vec(29, xrw128), xs8, 1016), xms64);
  CheckBytes([$62, $02, $FD, $27, $90, $7C, $ED, $7F], TEvexInstructionEncoder.Encode('vpgatherdq', [Ymm(31), M], Options(7, False, False)));
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(13, xrw64), TX86RegisterRef.Vec(29, xrw256), xs8, 1016), xms64);
  CheckBytes([$62, $02, $FD, $47, $90, $7C, $ED, $7F], TEvexInstructionEncoder.Encode('vpgatherdq', [Zmm(31), M], Options(7, False, False)));
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(13, xrw64), TX86RegisterRef.Vec(29, xrw128), xs8, 508), xms32);
  CheckBytes([$62, $02, $7D, $07, $91, $7C, $ED, $7F], TEvexInstructionEncoder.Encode('vpgatherqd', [Xmm(31), M], Options(7, False, False)));
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(13, xrw64), TX86RegisterRef.Vec(29, xrw256), xs8, 508), xms32);
  CheckBytes([$62, $02, $7D, $27, $91, $7C, $ED, $7F], TEvexInstructionEncoder.Encode('vpgatherqd', [Xmm(31), M], Options(7, False, False)));
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(13, xrw64), TX86RegisterRef.Vec(29, xrw512), xs8, 508), xms32);
  CheckBytes([$62, $02, $7D, $47, $91, $7C, $ED, $7F], TEvexInstructionEncoder.Encode('vpgatherqd', [Ymm(31), M], Options(7, False, False)));
end;

procedure TEvexEncodingTests.ScatterSameWidthBytes;
var
  M: TX86Operand;
begin
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(13, xrw64), TX86RegisterRef.Vec(29, xrw128), xs8, 508), xms32);
  CheckBytes([$62, $02, $7D, $07, $A2, $7C, $ED, $7F], TEvexInstructionEncoder.Encode('vscatterdps', [M, Xmm(31)], Options(7, False, False)));
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(13, xrw64), TX86RegisterRef.Vec(29, xrw256), xs8, 508), xms32);
  CheckBytes([$62, $02, $7D, $27, $A2, $7C, $ED, $7F], TEvexInstructionEncoder.Encode('vscatterdps', [M, Ymm(31)], Options(7, False, False)));
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(13, xrw64), TX86RegisterRef.Vec(29, xrw512), xs8, 508), xms32);
  CheckBytes([$62, $02, $7D, $47, $A2, $7C, $ED, $7F], TEvexInstructionEncoder.Encode('vscatterdps', [M, Zmm(31)], Options(7, False, False)));
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(13, xrw64), TX86RegisterRef.Vec(29, xrw128), xs8, 1016), xms64);
  CheckBytes([$62, $02, $FD, $07, $A3, $7C, $ED, $7F], TEvexInstructionEncoder.Encode('vscatterqpd', [M, Xmm(31)], Options(7, False, False)));
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(13, xrw64), TX86RegisterRef.Vec(29, xrw256), xs8, 1016), xms64);
  CheckBytes([$62, $02, $FD, $27, $A3, $7C, $ED, $7F], TEvexInstructionEncoder.Encode('vscatterqpd', [M, Ymm(31)], Options(7, False, False)));
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(13, xrw64), TX86RegisterRef.Vec(29, xrw512), xs8, 1016), xms64);
  CheckBytes([$62, $02, $FD, $47, $A3, $7C, $ED, $7F], TEvexInstructionEncoder.Encode('vscatterqpd', [M, Zmm(31)], Options(7, False, False)));
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(13, xrw64), TX86RegisterRef.Vec(29, xrw128), xs8, 508), xms32);
  CheckBytes([$62, $02, $7D, $07, $A0, $7C, $ED, $7F], TEvexInstructionEncoder.Encode('vpscatterdd', [M, Xmm(31)], Options(7, False, False)));
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(13, xrw64), TX86RegisterRef.Vec(29, xrw256), xs8, 508), xms32);
  CheckBytes([$62, $02, $7D, $27, $A0, $7C, $ED, $7F], TEvexInstructionEncoder.Encode('vpscatterdd', [M, Ymm(31)], Options(7, False, False)));
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(13, xrw64), TX86RegisterRef.Vec(29, xrw512), xs8, 508), xms32);
  CheckBytes([$62, $02, $7D, $47, $A0, $7C, $ED, $7F], TEvexInstructionEncoder.Encode('vpscatterdd', [M, Zmm(31)], Options(7, False, False)));
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(13, xrw64), TX86RegisterRef.Vec(29, xrw128), xs8, 1016), xms64);
  CheckBytes([$62, $02, $FD, $07, $A1, $7C, $ED, $7F], TEvexInstructionEncoder.Encode('vpscatterqq', [M, Xmm(31)], Options(7, False, False)));
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(13, xrw64), TX86RegisterRef.Vec(29, xrw256), xs8, 1016), xms64);
  CheckBytes([$62, $02, $FD, $27, $A1, $7C, $ED, $7F], TEvexInstructionEncoder.Encode('vpscatterqq', [M, Ymm(31)], Options(7, False, False)));
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(13, xrw64), TX86RegisterRef.Vec(29, xrw512), xs8, 1016), xms64);
  CheckBytes([$62, $02, $FD, $47, $A1, $7C, $ED, $7F], TEvexInstructionEncoder.Encode('vpscatterqq', [M, Zmm(31)], Options(7, False, False)));
end;

procedure TEvexEncodingTests.ScatterMixedWidthBytes;
var
  M: TX86Operand;
begin
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(13, xrw64), TX86RegisterRef.Vec(29, xrw128), xs8, 1016), xms64);
  CheckBytes([$62, $02, $FD, $07, $A2, $7C, $ED, $7F], TEvexInstructionEncoder.Encode('vscatterdpd', [M, Xmm(31)], Options(7, False, False)));
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(13, xrw64), TX86RegisterRef.Vec(29, xrw128), xs8, 1016), xms64);
  CheckBytes([$62, $02, $FD, $27, $A2, $7C, $ED, $7F], TEvexInstructionEncoder.Encode('vscatterdpd', [M, Ymm(31)], Options(7, False, False)));
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(13, xrw64), TX86RegisterRef.Vec(29, xrw256), xs8, 1016), xms64);
  CheckBytes([$62, $02, $FD, $47, $A2, $7C, $ED, $7F], TEvexInstructionEncoder.Encode('vscatterdpd', [M, Zmm(31)], Options(7, False, False)));
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(13, xrw64), TX86RegisterRef.Vec(29, xrw128), xs8, 508), xms32);
  CheckBytes([$62, $02, $7D, $07, $A3, $7C, $ED, $7F], TEvexInstructionEncoder.Encode('vscatterqps', [M, Xmm(31)], Options(7, False, False)));
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(13, xrw64), TX86RegisterRef.Vec(29, xrw256), xs8, 508), xms32);
  CheckBytes([$62, $02, $7D, $27, $A3, $7C, $ED, $7F], TEvexInstructionEncoder.Encode('vscatterqps', [M, Xmm(31)], Options(7, False, False)));
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(13, xrw64), TX86RegisterRef.Vec(29, xrw512), xs8, 508), xms32);
  CheckBytes([$62, $02, $7D, $47, $A3, $7C, $ED, $7F], TEvexInstructionEncoder.Encode('vscatterqps', [M, Ymm(31)], Options(7, False, False)));
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(13, xrw64), TX86RegisterRef.Vec(29, xrw128), xs8, 1016), xms64);
  CheckBytes([$62, $02, $FD, $07, $A0, $7C, $ED, $7F], TEvexInstructionEncoder.Encode('vpscatterdq', [M, Xmm(31)], Options(7, False, False)));
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(13, xrw64), TX86RegisterRef.Vec(29, xrw128), xs8, 1016), xms64);
  CheckBytes([$62, $02, $FD, $27, $A0, $7C, $ED, $7F], TEvexInstructionEncoder.Encode('vpscatterdq', [M, Ymm(31)], Options(7, False, False)));
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(13, xrw64), TX86RegisterRef.Vec(29, xrw256), xs8, 1016), xms64);
  CheckBytes([$62, $02, $FD, $47, $A0, $7C, $ED, $7F], TEvexInstructionEncoder.Encode('vpscatterdq', [M, Zmm(31)], Options(7, False, False)));
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(13, xrw64), TX86RegisterRef.Vec(29, xrw128), xs8, 508), xms32);
  CheckBytes([$62, $02, $7D, $07, $A1, $7C, $ED, $7F], TEvexInstructionEncoder.Encode('vpscatterqd', [M, Xmm(31)], Options(7, False, False)));
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(13, xrw64), TX86RegisterRef.Vec(29, xrw256), xs8, 508), xms32);
  CheckBytes([$62, $02, $7D, $27, $A1, $7C, $ED, $7F], TEvexInstructionEncoder.Encode('vpscatterqd', [M, Xmm(31)], Options(7, False, False)));
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(13, xrw64), TX86RegisterRef.Vec(29, xrw512), xs8, 508), xms32);
  CheckBytes([$62, $02, $7D, $47, $A1, $7C, $ED, $7F], TEvexInstructionEncoder.Encode('vpscatterqd', [M, Ymm(31)], Options(7, False, False)));
end;

procedure TEvexEncodingTests.VsibAllVectorRegisterBits;
var
  M: TX86Operand;
begin
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(0, xrw64), TX86RegisterRef.Vec(0, xrw512), xs1, 0), xms32);
  CheckBytes([$62, $72, $7D, $49, $92, $2C, $00], TEvexInstructionEncoder.Encode('vgatherdps', [Zmm(13), M], Options(1, False, False)));
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(0, xrw64), TX86RegisterRef.Vec(0, xrw512), xs1, 0), xms32);
  CheckBytes([$62, $F2, $7D, $49, $A2, $04, $00], TEvexInstructionEncoder.Encode('vscatterdps', [M, Zmm(0)], Options(1, False, False)));
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(0, xrw64), TX86RegisterRef.Vec(1, xrw512), xs1, 0), xms32);
  CheckBytes([$62, $72, $7D, $49, $92, $34, $08], TEvexInstructionEncoder.Encode('vgatherdps', [Zmm(14), M], Options(1, False, False)));
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(0, xrw64), TX86RegisterRef.Vec(1, xrw512), xs1, 0), xms32);
  CheckBytes([$62, $F2, $7D, $49, $A2, $0C, $08], TEvexInstructionEncoder.Encode('vscatterdps', [M, Zmm(1)], Options(1, False, False)));
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(0, xrw64), TX86RegisterRef.Vec(2, xrw512), xs1, 0), xms32);
  CheckBytes([$62, $72, $7D, $49, $92, $3C, $10], TEvexInstructionEncoder.Encode('vgatherdps', [Zmm(15), M], Options(1, False, False)));
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(0, xrw64), TX86RegisterRef.Vec(2, xrw512), xs1, 0), xms32);
  CheckBytes([$62, $F2, $7D, $49, $A2, $14, $10], TEvexInstructionEncoder.Encode('vscatterdps', [M, Zmm(2)], Options(1, False, False)));
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(0, xrw64), TX86RegisterRef.Vec(3, xrw512), xs1, 0), xms32);
  CheckBytes([$62, $E2, $7D, $49, $92, $04, $18], TEvexInstructionEncoder.Encode('vgatherdps', [Zmm(16), M], Options(1, False, False)));
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(0, xrw64), TX86RegisterRef.Vec(3, xrw512), xs1, 0), xms32);
  CheckBytes([$62, $F2, $7D, $49, $A2, $1C, $18], TEvexInstructionEncoder.Encode('vscatterdps', [M, Zmm(3)], Options(1, False, False)));
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(0, xrw64), TX86RegisterRef.Vec(4, xrw512), xs1, 0), xms32);
  CheckBytes([$62, $E2, $7D, $49, $92, $0C, $20], TEvexInstructionEncoder.Encode('vgatherdps', [Zmm(17), M], Options(1, False, False)));
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(0, xrw64), TX86RegisterRef.Vec(4, xrw512), xs1, 0), xms32);
  CheckBytes([$62, $F2, $7D, $49, $A2, $24, $20], TEvexInstructionEncoder.Encode('vscatterdps', [M, Zmm(4)], Options(1, False, False)));
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(0, xrw64), TX86RegisterRef.Vec(5, xrw512), xs1, 0), xms32);
  CheckBytes([$62, $E2, $7D, $49, $92, $14, $28], TEvexInstructionEncoder.Encode('vgatherdps', [Zmm(18), M], Options(1, False, False)));
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(0, xrw64), TX86RegisterRef.Vec(5, xrw512), xs1, 0), xms32);
  CheckBytes([$62, $F2, $7D, $49, $A2, $2C, $28], TEvexInstructionEncoder.Encode('vscatterdps', [M, Zmm(5)], Options(1, False, False)));
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(0, xrw64), TX86RegisterRef.Vec(6, xrw512), xs1, 0), xms32);
  CheckBytes([$62, $E2, $7D, $49, $92, $1C, $30], TEvexInstructionEncoder.Encode('vgatherdps', [Zmm(19), M], Options(1, False, False)));
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(0, xrw64), TX86RegisterRef.Vec(6, xrw512), xs1, 0), xms32);
  CheckBytes([$62, $F2, $7D, $49, $A2, $34, $30], TEvexInstructionEncoder.Encode('vscatterdps', [M, Zmm(6)], Options(1, False, False)));
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(0, xrw64), TX86RegisterRef.Vec(7, xrw512), xs1, 0), xms32);
  CheckBytes([$62, $E2, $7D, $49, $92, $24, $38], TEvexInstructionEncoder.Encode('vgatherdps', [Zmm(20), M], Options(1, False, False)));
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(0, xrw64), TX86RegisterRef.Vec(7, xrw512), xs1, 0), xms32);
  CheckBytes([$62, $F2, $7D, $49, $A2, $3C, $38], TEvexInstructionEncoder.Encode('vscatterdps', [M, Zmm(7)], Options(1, False, False)));
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(0, xrw64), TX86RegisterRef.Vec(8, xrw512), xs1, 0), xms32);
  CheckBytes([$62, $A2, $7D, $49, $92, $2C, $00], TEvexInstructionEncoder.Encode('vgatherdps', [Zmm(21), M], Options(1, False, False)));
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(0, xrw64), TX86RegisterRef.Vec(8, xrw512), xs1, 0), xms32);
  CheckBytes([$62, $32, $7D, $49, $A2, $04, $00], TEvexInstructionEncoder.Encode('vscatterdps', [M, Zmm(8)], Options(1, False, False)));
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(0, xrw64), TX86RegisterRef.Vec(9, xrw512), xs1, 0), xms32);
  CheckBytes([$62, $A2, $7D, $49, $92, $34, $08], TEvexInstructionEncoder.Encode('vgatherdps', [Zmm(22), M], Options(1, False, False)));
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(0, xrw64), TX86RegisterRef.Vec(9, xrw512), xs1, 0), xms32);
  CheckBytes([$62, $32, $7D, $49, $A2, $0C, $08], TEvexInstructionEncoder.Encode('vscatterdps', [M, Zmm(9)], Options(1, False, False)));
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(0, xrw64), TX86RegisterRef.Vec(10, xrw512), xs1, 0), xms32);
  CheckBytes([$62, $A2, $7D, $49, $92, $3C, $10], TEvexInstructionEncoder.Encode('vgatherdps', [Zmm(23), M], Options(1, False, False)));
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(0, xrw64), TX86RegisterRef.Vec(10, xrw512), xs1, 0), xms32);
  CheckBytes([$62, $32, $7D, $49, $A2, $14, $10], TEvexInstructionEncoder.Encode('vscatterdps', [M, Zmm(10)], Options(1, False, False)));
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(0, xrw64), TX86RegisterRef.Vec(11, xrw512), xs1, 0), xms32);
  CheckBytes([$62, $22, $7D, $49, $92, $04, $18], TEvexInstructionEncoder.Encode('vgatherdps', [Zmm(24), M], Options(1, False, False)));
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(0, xrw64), TX86RegisterRef.Vec(11, xrw512), xs1, 0), xms32);
  CheckBytes([$62, $32, $7D, $49, $A2, $1C, $18], TEvexInstructionEncoder.Encode('vscatterdps', [M, Zmm(11)], Options(1, False, False)));
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(0, xrw64), TX86RegisterRef.Vec(12, xrw512), xs1, 0), xms32);
  CheckBytes([$62, $22, $7D, $49, $92, $0C, $20], TEvexInstructionEncoder.Encode('vgatherdps', [Zmm(25), M], Options(1, False, False)));
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(0, xrw64), TX86RegisterRef.Vec(12, xrw512), xs1, 0), xms32);
  CheckBytes([$62, $32, $7D, $49, $A2, $24, $20], TEvexInstructionEncoder.Encode('vscatterdps', [M, Zmm(12)], Options(1, False, False)));
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(0, xrw64), TX86RegisterRef.Vec(13, xrw512), xs1, 0), xms32);
  CheckBytes([$62, $22, $7D, $49, $92, $14, $28], TEvexInstructionEncoder.Encode('vgatherdps', [Zmm(26), M], Options(1, False, False)));
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(0, xrw64), TX86RegisterRef.Vec(13, xrw512), xs1, 0), xms32);
  CheckBytes([$62, $32, $7D, $49, $A2, $2C, $28], TEvexInstructionEncoder.Encode('vscatterdps', [M, Zmm(13)], Options(1, False, False)));
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(0, xrw64), TX86RegisterRef.Vec(14, xrw512), xs1, 0), xms32);
  CheckBytes([$62, $22, $7D, $49, $92, $1C, $30], TEvexInstructionEncoder.Encode('vgatherdps', [Zmm(27), M], Options(1, False, False)));
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(0, xrw64), TX86RegisterRef.Vec(14, xrw512), xs1, 0), xms32);
  CheckBytes([$62, $32, $7D, $49, $A2, $34, $30], TEvexInstructionEncoder.Encode('vscatterdps', [M, Zmm(14)], Options(1, False, False)));
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(0, xrw64), TX86RegisterRef.Vec(15, xrw512), xs1, 0), xms32);
  CheckBytes([$62, $22, $7D, $49, $92, $24, $38], TEvexInstructionEncoder.Encode('vgatherdps', [Zmm(28), M], Options(1, False, False)));
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(0, xrw64), TX86RegisterRef.Vec(15, xrw512), xs1, 0), xms32);
  CheckBytes([$62, $32, $7D, $49, $A2, $3C, $38], TEvexInstructionEncoder.Encode('vscatterdps', [M, Zmm(15)], Options(1, False, False)));
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(0, xrw64), TX86RegisterRef.Vec(16, xrw512), xs1, 0), xms32);
  CheckBytes([$62, $62, $7D, $41, $92, $2C, $00], TEvexInstructionEncoder.Encode('vgatherdps', [Zmm(29), M], Options(1, False, False)));
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(0, xrw64), TX86RegisterRef.Vec(16, xrw512), xs1, 0), xms32);
  CheckBytes([$62, $E2, $7D, $41, $A2, $04, $00], TEvexInstructionEncoder.Encode('vscatterdps', [M, Zmm(16)], Options(1, False, False)));
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(0, xrw64), TX86RegisterRef.Vec(17, xrw512), xs1, 0), xms32);
  CheckBytes([$62, $62, $7D, $41, $92, $34, $08], TEvexInstructionEncoder.Encode('vgatherdps', [Zmm(30), M], Options(1, False, False)));
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(0, xrw64), TX86RegisterRef.Vec(17, xrw512), xs1, 0), xms32);
  CheckBytes([$62, $E2, $7D, $41, $A2, $0C, $08], TEvexInstructionEncoder.Encode('vscatterdps', [M, Zmm(17)], Options(1, False, False)));
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(0, xrw64), TX86RegisterRef.Vec(18, xrw512), xs1, 0), xms32);
  CheckBytes([$62, $62, $7D, $41, $92, $3C, $10], TEvexInstructionEncoder.Encode('vgatherdps', [Zmm(31), M], Options(1, False, False)));
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(0, xrw64), TX86RegisterRef.Vec(18, xrw512), xs1, 0), xms32);
  CheckBytes([$62, $E2, $7D, $41, $A2, $14, $10], TEvexInstructionEncoder.Encode('vscatterdps', [M, Zmm(18)], Options(1, False, False)));
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(0, xrw64), TX86RegisterRef.Vec(19, xrw512), xs1, 0), xms32);
  CheckBytes([$62, $F2, $7D, $41, $92, $04, $18], TEvexInstructionEncoder.Encode('vgatherdps', [Zmm(0), M], Options(1, False, False)));
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(0, xrw64), TX86RegisterRef.Vec(19, xrw512), xs1, 0), xms32);
  CheckBytes([$62, $E2, $7D, $41, $A2, $1C, $18], TEvexInstructionEncoder.Encode('vscatterdps', [M, Zmm(19)], Options(1, False, False)));
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(0, xrw64), TX86RegisterRef.Vec(20, xrw512), xs1, 0), xms32);
  CheckBytes([$62, $F2, $7D, $41, $92, $0C, $20], TEvexInstructionEncoder.Encode('vgatherdps', [Zmm(1), M], Options(1, False, False)));
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(0, xrw64), TX86RegisterRef.Vec(20, xrw512), xs1, 0), xms32);
  CheckBytes([$62, $E2, $7D, $41, $A2, $24, $20], TEvexInstructionEncoder.Encode('vscatterdps', [M, Zmm(20)], Options(1, False, False)));
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(0, xrw64), TX86RegisterRef.Vec(21, xrw512), xs1, 0), xms32);
  CheckBytes([$62, $F2, $7D, $41, $92, $14, $28], TEvexInstructionEncoder.Encode('vgatherdps', [Zmm(2), M], Options(1, False, False)));
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(0, xrw64), TX86RegisterRef.Vec(21, xrw512), xs1, 0), xms32);
  CheckBytes([$62, $E2, $7D, $41, $A2, $2C, $28], TEvexInstructionEncoder.Encode('vscatterdps', [M, Zmm(21)], Options(1, False, False)));
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(0, xrw64), TX86RegisterRef.Vec(22, xrw512), xs1, 0), xms32);
  CheckBytes([$62, $F2, $7D, $41, $92, $1C, $30], TEvexInstructionEncoder.Encode('vgatherdps', [Zmm(3), M], Options(1, False, False)));
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(0, xrw64), TX86RegisterRef.Vec(22, xrw512), xs1, 0), xms32);
  CheckBytes([$62, $E2, $7D, $41, $A2, $34, $30], TEvexInstructionEncoder.Encode('vscatterdps', [M, Zmm(22)], Options(1, False, False)));
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(0, xrw64), TX86RegisterRef.Vec(23, xrw512), xs1, 0), xms32);
  CheckBytes([$62, $F2, $7D, $41, $92, $24, $38], TEvexInstructionEncoder.Encode('vgatherdps', [Zmm(4), M], Options(1, False, False)));
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(0, xrw64), TX86RegisterRef.Vec(23, xrw512), xs1, 0), xms32);
  CheckBytes([$62, $E2, $7D, $41, $A2, $3C, $38], TEvexInstructionEncoder.Encode('vscatterdps', [M, Zmm(23)], Options(1, False, False)));
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(0, xrw64), TX86RegisterRef.Vec(24, xrw512), xs1, 0), xms32);
  CheckBytes([$62, $B2, $7D, $41, $92, $2C, $00], TEvexInstructionEncoder.Encode('vgatherdps', [Zmm(5), M], Options(1, False, False)));
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(0, xrw64), TX86RegisterRef.Vec(24, xrw512), xs1, 0), xms32);
  CheckBytes([$62, $22, $7D, $41, $A2, $04, $00], TEvexInstructionEncoder.Encode('vscatterdps', [M, Zmm(24)], Options(1, False, False)));
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(0, xrw64), TX86RegisterRef.Vec(25, xrw512), xs1, 0), xms32);
  CheckBytes([$62, $B2, $7D, $41, $92, $34, $08], TEvexInstructionEncoder.Encode('vgatherdps', [Zmm(6), M], Options(1, False, False)));
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(0, xrw64), TX86RegisterRef.Vec(25, xrw512), xs1, 0), xms32);
  CheckBytes([$62, $22, $7D, $41, $A2, $0C, $08], TEvexInstructionEncoder.Encode('vscatterdps', [M, Zmm(25)], Options(1, False, False)));
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(0, xrw64), TX86RegisterRef.Vec(26, xrw512), xs1, 0), xms32);
  CheckBytes([$62, $B2, $7D, $41, $92, $3C, $10], TEvexInstructionEncoder.Encode('vgatherdps', [Zmm(7), M], Options(1, False, False)));
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(0, xrw64), TX86RegisterRef.Vec(26, xrw512), xs1, 0), xms32);
  CheckBytes([$62, $22, $7D, $41, $A2, $14, $10], TEvexInstructionEncoder.Encode('vscatterdps', [M, Zmm(26)], Options(1, False, False)));
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(0, xrw64), TX86RegisterRef.Vec(27, xrw512), xs1, 0), xms32);
  CheckBytes([$62, $32, $7D, $41, $92, $04, $18], TEvexInstructionEncoder.Encode('vgatherdps', [Zmm(8), M], Options(1, False, False)));
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(0, xrw64), TX86RegisterRef.Vec(27, xrw512), xs1, 0), xms32);
  CheckBytes([$62, $22, $7D, $41, $A2, $1C, $18], TEvexInstructionEncoder.Encode('vscatterdps', [M, Zmm(27)], Options(1, False, False)));
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(0, xrw64), TX86RegisterRef.Vec(28, xrw512), xs1, 0), xms32);
  CheckBytes([$62, $32, $7D, $41, $92, $0C, $20], TEvexInstructionEncoder.Encode('vgatherdps', [Zmm(9), M], Options(1, False, False)));
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(0, xrw64), TX86RegisterRef.Vec(28, xrw512), xs1, 0), xms32);
  CheckBytes([$62, $22, $7D, $41, $A2, $24, $20], TEvexInstructionEncoder.Encode('vscatterdps', [M, Zmm(28)], Options(1, False, False)));
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(0, xrw64), TX86RegisterRef.Vec(29, xrw512), xs1, 0), xms32);
  CheckBytes([$62, $32, $7D, $41, $92, $14, $28], TEvexInstructionEncoder.Encode('vgatherdps', [Zmm(10), M], Options(1, False, False)));
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(0, xrw64), TX86RegisterRef.Vec(29, xrw512), xs1, 0), xms32);
  CheckBytes([$62, $22, $7D, $41, $A2, $2C, $28], TEvexInstructionEncoder.Encode('vscatterdps', [M, Zmm(29)], Options(1, False, False)));
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(0, xrw64), TX86RegisterRef.Vec(30, xrw512), xs1, 0), xms32);
  CheckBytes([$62, $32, $7D, $41, $92, $1C, $30], TEvexInstructionEncoder.Encode('vgatherdps', [Zmm(11), M], Options(1, False, False)));
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(0, xrw64), TX86RegisterRef.Vec(30, xrw512), xs1, 0), xms32);
  CheckBytes([$62, $22, $7D, $41, $A2, $34, $30], TEvexInstructionEncoder.Encode('vscatterdps', [M, Zmm(30)], Options(1, False, False)));
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(0, xrw64), TX86RegisterRef.Vec(31, xrw512), xs1, 0), xms32);
  CheckBytes([$62, $32, $7D, $41, $92, $24, $38], TEvexInstructionEncoder.Encode('vgatherdps', [Zmm(12), M], Options(1, False, False)));
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(0, xrw64), TX86RegisterRef.Vec(31, xrw512), xs1, 0), xms32);
  CheckBytes([$62, $22, $7D, $41, $A2, $3C, $38], TEvexInstructionEncoder.Encode('vscatterdps', [M, Zmm(31)], Options(1, False, False)));
end;

procedure TEvexEncodingTests.VsibDwordTupleBoundaries;
var
  M: TX86Operand;
begin
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(3, xrw64), TX86RegisterRef.Vec(20, xrw512), xs2, -512), xms32);
  CheckBytes([$62, $E2, $7D, $42, $93, $4C, $63, $80], TEvexInstructionEncoder.Encode('vgatherqps', [Ymm(17), M], Options(2, False, False)));
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(3, xrw64), TX86RegisterRef.Vec(20, xrw512), xs2, 508), xms32);
  CheckBytes([$62, $E2, $7D, $42, $93, $4C, $63, $7F], TEvexInstructionEncoder.Encode('vgatherqps', [Ymm(17), M], Options(2, False, False)));
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(3, xrw64), TX86RegisterRef.Vec(20, xrw512), xs2, -516), xms32);
  CheckBytes([$62, $E2, $7D, $42, $93, $8C, $63, $FC, $FD, $FF, $FF], TEvexInstructionEncoder.Encode('vgatherqps', [Ymm(17), M], Options(2, False, False)));
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(3, xrw64), TX86RegisterRef.Vec(20, xrw512), xs2, 512), xms32);
  CheckBytes([$62, $E2, $7D, $42, $93, $8C, $63, $00, $02, $00, $00], TEvexInstructionEncoder.Encode('vgatherqps', [Ymm(17), M], Options(2, False, False)));
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(3, xrw64), TX86RegisterRef.Vec(20, xrw512), xs2, 3), xms32);
  CheckBytes([$62, $E2, $7D, $42, $93, $8C, $63, $03, $00, $00, $00], TEvexInstructionEncoder.Encode('vgatherqps', [Ymm(17), M], Options(2, False, False)));
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(3, xrw64), TX86RegisterRef.Vec(20, xrw512), xs2, -1), xms32);
  CheckBytes([$62, $E2, $7D, $42, $93, $8C, $63, $FF, $FF, $FF, $FF], TEvexInstructionEncoder.Encode('vgatherqps', [Ymm(17), M], Options(2, False, False)));
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(3, xrw64), TX86RegisterRef.Vec(20, xrw512), xs2, -4), xms32);
  CheckBytes([$62, $E2, $7D, $42, $93, $4C, $63, $FF], TEvexInstructionEncoder.Encode('vgatherqps', [Ymm(17), M], Options(2, False, False)));
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(3, xrw64), TX86RegisterRef.Vec(20, xrw512), xs2, 4), xms32);
  CheckBytes([$62, $E2, $7D, $42, $93, $4C, $63, $01], TEvexInstructionEncoder.Encode('vgatherqps', [Ymm(17), M], Options(2, False, False)));
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(3, xrw64), TX86RegisterRef.Vec(20, xrw512), xs2, -512), xms32);
  CheckBytes([$62, $E2, $7D, $42, $A3, $4C, $63, $80], TEvexInstructionEncoder.Encode('vscatterqps', [M, Ymm(17)], Options(2, False, False)));
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(3, xrw64), TX86RegisterRef.Vec(20, xrw512), xs2, 508), xms32);
  CheckBytes([$62, $E2, $7D, $42, $A3, $4C, $63, $7F], TEvexInstructionEncoder.Encode('vscatterqps', [M, Ymm(17)], Options(2, False, False)));
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(3, xrw64), TX86RegisterRef.Vec(20, xrw512), xs2, -516), xms32);
  CheckBytes([$62, $E2, $7D, $42, $A3, $8C, $63, $FC, $FD, $FF, $FF], TEvexInstructionEncoder.Encode('vscatterqps', [M, Ymm(17)], Options(2, False, False)));
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(3, xrw64), TX86RegisterRef.Vec(20, xrw512), xs2, 512), xms32);
  CheckBytes([$62, $E2, $7D, $42, $A3, $8C, $63, $00, $02, $00, $00], TEvexInstructionEncoder.Encode('vscatterqps', [M, Ymm(17)], Options(2, False, False)));
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(3, xrw64), TX86RegisterRef.Vec(20, xrw512), xs2, 3), xms32);
  CheckBytes([$62, $E2, $7D, $42, $A3, $8C, $63, $03, $00, $00, $00], TEvexInstructionEncoder.Encode('vscatterqps', [M, Ymm(17)], Options(2, False, False)));
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(3, xrw64), TX86RegisterRef.Vec(20, xrw512), xs2, -1), xms32);
  CheckBytes([$62, $E2, $7D, $42, $A3, $8C, $63, $FF, $FF, $FF, $FF], TEvexInstructionEncoder.Encode('vscatterqps', [M, Ymm(17)], Options(2, False, False)));
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(3, xrw64), TX86RegisterRef.Vec(20, xrw512), xs2, -4), xms32);
  CheckBytes([$62, $E2, $7D, $42, $A3, $4C, $63, $FF], TEvexInstructionEncoder.Encode('vscatterqps', [M, Ymm(17)], Options(2, False, False)));
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(3, xrw64), TX86RegisterRef.Vec(20, xrw512), xs2, 4), xms32);
  CheckBytes([$62, $E2, $7D, $42, $A3, $4C, $63, $01], TEvexInstructionEncoder.Encode('vscatterqps', [M, Ymm(17)], Options(2, False, False)));
end;

procedure TEvexEncodingTests.VsibQwordTupleBoundaries;
var
  M: TX86Operand;
begin
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(3, xrw64), TX86RegisterRef.Vec(20, xrw256), xs2, -1024), xms64);
  CheckBytes([$62, $E2, $FD, $42, $92, $4C, $63, $80], TEvexInstructionEncoder.Encode('vgatherdpd', [Zmm(17), M], Options(2, False, False)));
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(3, xrw64), TX86RegisterRef.Vec(20, xrw256), xs2, 1016), xms64);
  CheckBytes([$62, $E2, $FD, $42, $92, $4C, $63, $7F], TEvexInstructionEncoder.Encode('vgatherdpd', [Zmm(17), M], Options(2, False, False)));
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(3, xrw64), TX86RegisterRef.Vec(20, xrw256), xs2, -1032), xms64);
  CheckBytes([$62, $E2, $FD, $42, $92, $8C, $63, $F8, $FB, $FF, $FF], TEvexInstructionEncoder.Encode('vgatherdpd', [Zmm(17), M], Options(2, False, False)));
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(3, xrw64), TX86RegisterRef.Vec(20, xrw256), xs2, 1024), xms64);
  CheckBytes([$62, $E2, $FD, $42, $92, $8C, $63, $00, $04, $00, $00], TEvexInstructionEncoder.Encode('vgatherdpd', [Zmm(17), M], Options(2, False, False)));
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(3, xrw64), TX86RegisterRef.Vec(20, xrw256), xs2, 7), xms64);
  CheckBytes([$62, $E2, $FD, $42, $92, $8C, $63, $07, $00, $00, $00], TEvexInstructionEncoder.Encode('vgatherdpd', [Zmm(17), M], Options(2, False, False)));
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(3, xrw64), TX86RegisterRef.Vec(20, xrw256), xs2, -1), xms64);
  CheckBytes([$62, $E2, $FD, $42, $92, $8C, $63, $FF, $FF, $FF, $FF], TEvexInstructionEncoder.Encode('vgatherdpd', [Zmm(17), M], Options(2, False, False)));
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(3, xrw64), TX86RegisterRef.Vec(20, xrw256), xs2, -8), xms64);
  CheckBytes([$62, $E2, $FD, $42, $92, $4C, $63, $FF], TEvexInstructionEncoder.Encode('vgatherdpd', [Zmm(17), M], Options(2, False, False)));
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(3, xrw64), TX86RegisterRef.Vec(20, xrw256), xs2, 8), xms64);
  CheckBytes([$62, $E2, $FD, $42, $92, $4C, $63, $01], TEvexInstructionEncoder.Encode('vgatherdpd', [Zmm(17), M], Options(2, False, False)));
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(3, xrw64), TX86RegisterRef.Vec(20, xrw256), xs2, -1024), xms64);
  CheckBytes([$62, $E2, $FD, $42, $A2, $4C, $63, $80], TEvexInstructionEncoder.Encode('vscatterdpd', [M, Zmm(17)], Options(2, False, False)));
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(3, xrw64), TX86RegisterRef.Vec(20, xrw256), xs2, 1016), xms64);
  CheckBytes([$62, $E2, $FD, $42, $A2, $4C, $63, $7F], TEvexInstructionEncoder.Encode('vscatterdpd', [M, Zmm(17)], Options(2, False, False)));
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(3, xrw64), TX86RegisterRef.Vec(20, xrw256), xs2, -1032), xms64);
  CheckBytes([$62, $E2, $FD, $42, $A2, $8C, $63, $F8, $FB, $FF, $FF], TEvexInstructionEncoder.Encode('vscatterdpd', [M, Zmm(17)], Options(2, False, False)));
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(3, xrw64), TX86RegisterRef.Vec(20, xrw256), xs2, 1024), xms64);
  CheckBytes([$62, $E2, $FD, $42, $A2, $8C, $63, $00, $04, $00, $00], TEvexInstructionEncoder.Encode('vscatterdpd', [M, Zmm(17)], Options(2, False, False)));
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(3, xrw64), TX86RegisterRef.Vec(20, xrw256), xs2, 7), xms64);
  CheckBytes([$62, $E2, $FD, $42, $A2, $8C, $63, $07, $00, $00, $00], TEvexInstructionEncoder.Encode('vscatterdpd', [M, Zmm(17)], Options(2, False, False)));
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(3, xrw64), TX86RegisterRef.Vec(20, xrw256), xs2, -1), xms64);
  CheckBytes([$62, $E2, $FD, $42, $A2, $8C, $63, $FF, $FF, $FF, $FF], TEvexInstructionEncoder.Encode('vscatterdpd', [M, Zmm(17)], Options(2, False, False)));
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(3, xrw64), TX86RegisterRef.Vec(20, xrw256), xs2, -8), xms64);
  CheckBytes([$62, $E2, $FD, $42, $A2, $4C, $63, $FF], TEvexInstructionEncoder.Encode('vscatterdpd', [M, Zmm(17)], Options(2, False, False)));
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(3, xrw64), TX86RegisterRef.Vec(20, xrw256), xs2, 8), xms64);
  CheckBytes([$62, $E2, $FD, $42, $A2, $4C, $63, $01], TEvexInstructionEncoder.Encode('vscatterdpd', [M, Zmm(17)], Options(2, False, False)));
end;

procedure TEvexEncodingTests.VsibZeroDisplacementBases;
var
  M: TX86Operand;
begin
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(4, xrw64), TX86RegisterRef.Vec(28, xrw512), xs4, 0), xms64);
  CheckBytes([$62, $A2, $FD, $43, $93, $04, $A4], TEvexInstructionEncoder.Encode('vgatherqpd', [Zmm(16), M], Options(3, False, False)));
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(5, xrw64), TX86RegisterRef.Vec(28, xrw512), xs4, 0), xms64);
  CheckBytes([$62, $A2, $FD, $43, $93, $44, $A5, $00], TEvexInstructionEncoder.Encode('vgatherqpd', [Zmm(16), M], Options(3, False, False)));
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(12, xrw64), TX86RegisterRef.Vec(28, xrw512), xs4, 0), xms64);
  CheckBytes([$62, $82, $FD, $43, $93, $04, $A4], TEvexInstructionEncoder.Encode('vgatherqpd', [Zmm(16), M], Options(3, False, False)));
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(13, xrw64), TX86RegisterRef.Vec(28, xrw512), xs4, 0), xms64);
  CheckBytes([$62, $82, $FD, $43, $93, $44, $A5, $00], TEvexInstructionEncoder.Encode('vgatherqpd', [Zmm(16), M], Options(3, False, False)));
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(4, xrw64), TX86RegisterRef.Vec(28, xrw512), xs4, 0), xms64);
  CheckBytes([$62, $A2, $FD, $43, $A1, $04, $A4], TEvexInstructionEncoder.Encode('vpscatterqq', [M, Zmm(16)], Options(3, False, False)));
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(5, xrw64), TX86RegisterRef.Vec(28, xrw512), xs4, 0), xms64);
  CheckBytes([$62, $A2, $FD, $43, $A1, $44, $A5, $00], TEvexInstructionEncoder.Encode('vpscatterqq', [M, Zmm(16)], Options(3, False, False)));
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(12, xrw64), TX86RegisterRef.Vec(28, xrw512), xs4, 0), xms64);
  CheckBytes([$62, $82, $FD, $43, $A1, $04, $A4], TEvexInstructionEncoder.Encode('vpscatterqq', [M, Zmm(16)], Options(3, False, False)));
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(13, xrw64), TX86RegisterRef.Vec(28, xrw512), xs4, 0), xms64);
  CheckBytes([$62, $82, $FD, $43, $A1, $44, $A5, $00], TEvexInstructionEncoder.Encode('vpscatterqq', [M, Zmm(16)], Options(3, False, False)));
end;

procedure TEvexEncodingTests.VsibIndexOnlyAddressBytes;
var
  M: TX86Operand;
begin
  M := Memory(TX86Address.IndexOnly(TX86RegisterRef.Vec(20, xrw512), xs4, 0), xms32);
  CheckBytes([$62, $E2, $7D, $44, $90, $0C, $A5, $00, $00, $00, $00], TEvexInstructionEncoder.Encode('vpgatherdd', [Zmm(17), M], Options(4, False, False)));
  M := Memory(TX86Address.IndexOnly(TX86RegisterRef.Vec(30, xrw512), xs8, 508), xms32);
  CheckBytes([$62, $22, $7D, $44, $90, $3C, $F5, $FC, $01, $00, $00], TEvexInstructionEncoder.Encode('vpgatherdd', [Zmm(31), M], Options(4, False, False)));
  M := Memory(TX86Address.IndexOnly(TX86RegisterRef.Vec(4, xrw256), xs1, -4, xas32), xms32);
  CheckBytes([$67, $62, $F2, $7D, $2C, $90, $04, $25, $FC, $FF, $FF, $FF], TEvexInstructionEncoder.Encode('vpgatherdd', [Ymm(0), M], Options(4, False, False)));
  M := Memory(TX86Address.IndexOnly(TX86RegisterRef.Vec(20, xrw512), xs4, 0), xms32);
  CheckBytes([$62, $E2, $7D, $44, $A2, $0C, $A5, $00, $00, $00, $00], TEvexInstructionEncoder.Encode('vscatterdps', [M, Zmm(17)], Options(4, False, False)));
  M := Memory(TX86Address.IndexOnly(TX86RegisterRef.Vec(31, xrw512), xs8, 508), xms32);
  CheckBytes([$62, $22, $7D, $44, $A2, $3C, $FD, $FC, $01, $00, $00], TEvexInstructionEncoder.Encode('vscatterdps', [M, Zmm(31)], Options(4, False, False)));
  M := Memory(TX86Address.IndexOnly(TX86RegisterRef.Vec(4, xrw256), xs1, -4, xas32), xms32);
  CheckBytes([$67, $62, $F2, $7D, $2C, $A2, $04, $25, $FC, $FF, $FF, $FF], TEvexInstructionEncoder.Encode('vscatterdps', [M, Ymm(0)], Options(4, False, False)));
end;

procedure TEvexEncodingTests.VsibAddress32Bytes;
var
  M: TX86Operand;
begin
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(15, xrw32), TX86RegisterRef.Vec(17, xrw256), xs2, 1016, xas32), xms64);
  CheckBytes([$67, $62, $42, $FD, $45, $92, $74, $4F, $7F], TEvexInstructionEncoder.Encode('vgatherdpd', [Zmm(30), M], Options(5, False, False)));
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(5, xrw32), TX86RegisterRef.Vec(4, xrw128), xs8, 0, xas32), xms64);
  CheckBytes([$67, $62, $F2, $FD, $0D, $92, $4C, $E5, $00], TEvexInstructionEncoder.Encode('vgatherdpd', [Xmm(1), M], Options(5, False, False)));
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(15, xrw32), TX86RegisterRef.Vec(17, xrw256), xs2, 1016, xas32), xms64);
  CheckBytes([$67, $62, $42, $FD, $45, $A0, $74, $4F, $7F], TEvexInstructionEncoder.Encode('vpscatterdq', [M, Zmm(30)], Options(5, False, False)));
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(5, xrw32), TX86RegisterRef.Vec(4, xrw128), xs8, 0, xas32), xms64);
  CheckBytes([$67, $62, $F2, $FD, $0D, $A0, $4C, $E5, $00], TEvexInstructionEncoder.Encode('vpscatterdq', [M, Xmm(1)], Options(5, False, False)));
end;

procedure TEvexEncodingTests.VsibDisp32Limits;
var
  M: TX86Operand;
begin
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(9, xrw64), TX86RegisterRef.Vec(31, xrw512), xs8, -2147483648), xms32);
  CheckBytes([$62, $82, $7D, $46, $91, $94, $F9, $00, $00, $00, $80], TEvexInstructionEncoder.Encode('vpgatherqd', [Ymm(18), M], Options(6, False, False)));
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(9, xrw64), TX86RegisterRef.Vec(31, xrw512), xs8, 2147483647), xms32);
  CheckBytes([$62, $82, $7D, $46, $91, $94, $F9, $FF, $FF, $FF, $7F], TEvexInstructionEncoder.Encode('vpgatherqd', [Ymm(18), M], Options(6, False, False)));
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(9, xrw64), TX86RegisterRef.Vec(31, xrw512), xs8, -2147483648), xms32);
  CheckBytes([$62, $82, $7D, $46, $A1, $94, $F9, $00, $00, $00, $80], TEvexInstructionEncoder.Encode('vpscatterqd', [M, Ymm(18)], Options(6, False, False)));
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(9, xrw64), TX86RegisterRef.Vec(31, xrw512), xs8, 2147483647), xms32);
  CheckBytes([$62, $82, $7D, $46, $A1, $94, $F9, $FF, $FF, $FF, $7F], TEvexInstructionEncoder.Encode('vpscatterqd', [M, Ymm(18)], Options(6, False, False)));
end;

procedure TEvexEncodingTests.VsibAllMaskBytes;
var
  M: TX86Operand;
begin
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(0, xrw64), TX86RegisterRef.Vec(30, xrw256), xs4, 4), xms32);
  CheckBytes([$62, $B2, $7D, $21, $93, $4C, $B0, $01], TEvexInstructionEncoder.Encode('vgatherqps', [Xmm(1), M], Options(1, False, False)));
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(0, xrw64), TX86RegisterRef.Vec(30, xrw256), xs4, 4), xms32);
  CheckBytes([$62, $B2, $7D, $21, $A3, $4C, $B0, $01], TEvexInstructionEncoder.Encode('vscatterqps', [M, Xmm(1)], Options(1, False, False)));
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(0, xrw64), TX86RegisterRef.Vec(30, xrw256), xs4, 4), xms32);
  CheckBytes([$62, $B2, $7D, $22, $93, $4C, $B0, $01], TEvexInstructionEncoder.Encode('vgatherqps', [Xmm(1), M], Options(2, False, False)));
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(0, xrw64), TX86RegisterRef.Vec(30, xrw256), xs4, 4), xms32);
  CheckBytes([$62, $B2, $7D, $22, $A3, $4C, $B0, $01], TEvexInstructionEncoder.Encode('vscatterqps', [M, Xmm(1)], Options(2, False, False)));
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(0, xrw64), TX86RegisterRef.Vec(30, xrw256), xs4, 4), xms32);
  CheckBytes([$62, $B2, $7D, $23, $93, $4C, $B0, $01], TEvexInstructionEncoder.Encode('vgatherqps', [Xmm(1), M], Options(3, False, False)));
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(0, xrw64), TX86RegisterRef.Vec(30, xrw256), xs4, 4), xms32);
  CheckBytes([$62, $B2, $7D, $23, $A3, $4C, $B0, $01], TEvexInstructionEncoder.Encode('vscatterqps', [M, Xmm(1)], Options(3, False, False)));
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(0, xrw64), TX86RegisterRef.Vec(30, xrw256), xs4, 4), xms32);
  CheckBytes([$62, $B2, $7D, $24, $93, $4C, $B0, $01], TEvexInstructionEncoder.Encode('vgatherqps', [Xmm(1), M], Options(4, False, False)));
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(0, xrw64), TX86RegisterRef.Vec(30, xrw256), xs4, 4), xms32);
  CheckBytes([$62, $B2, $7D, $24, $A3, $4C, $B0, $01], TEvexInstructionEncoder.Encode('vscatterqps', [M, Xmm(1)], Options(4, False, False)));
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(0, xrw64), TX86RegisterRef.Vec(30, xrw256), xs4, 4), xms32);
  CheckBytes([$62, $B2, $7D, $25, $93, $4C, $B0, $01], TEvexInstructionEncoder.Encode('vgatherqps', [Xmm(1), M], Options(5, False, False)));
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(0, xrw64), TX86RegisterRef.Vec(30, xrw256), xs4, 4), xms32);
  CheckBytes([$62, $B2, $7D, $25, $A3, $4C, $B0, $01], TEvexInstructionEncoder.Encode('vscatterqps', [M, Xmm(1)], Options(5, False, False)));
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(0, xrw64), TX86RegisterRef.Vec(30, xrw256), xs4, 4), xms32);
  CheckBytes([$62, $B2, $7D, $26, $93, $4C, $B0, $01], TEvexInstructionEncoder.Encode('vgatherqps', [Xmm(1), M], Options(6, False, False)));
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(0, xrw64), TX86RegisterRef.Vec(30, xrw256), xs4, 4), xms32);
  CheckBytes([$62, $B2, $7D, $26, $A3, $4C, $B0, $01], TEvexInstructionEncoder.Encode('vscatterqps', [M, Xmm(1)], Options(6, False, False)));
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(0, xrw64), TX86RegisterRef.Vec(30, xrw256), xs4, 4), xms32);
  CheckBytes([$62, $B2, $7D, $27, $93, $4C, $B0, $01], TEvexInstructionEncoder.Encode('vgatherqps', [Xmm(1), M], Options(7, False, False)));
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(0, xrw64), TX86RegisterRef.Vec(30, xrw256), xs4, 4), xms32);
  CheckBytes([$62, $B2, $7D, $27, $A3, $4C, $B0, $01], TEvexInstructionEncoder.Encode('vscatterqps', [M, Xmm(1)], Options(7, False, False)));
end;

procedure TEvexEncodingTests.VsibLlvmReferenceBytes;
var
  M: TX86Operand;
begin
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(14, xrw64), TX86RegisterRef.Vec(4, xrw512), xs8, 123), xms32);
  CheckBytes([$62, $C2, $7D, $49, $93, $94, $E6, $7B, $00, $00, $00], TEvexInstructionEncoder.Encode('vgatherqps', [Ymm(18), M], Options(1, False, False)));
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(14, xrw64), TX86RegisterRef.Vec(6, xrw256), xs8, 123), xms64);
  CheckBytes([$62, $D2, $FD, $49, $A0, $AC, $F6, $7B, $00, $00, $00], TEvexInstructionEncoder.Encode('vpscatterdq', [M, Zmm(5)], Options(1, False, False)));
end;

procedure TEvexEncodingTests.VsibStableMetadata;
const
  Names: array[0..15] of string = ('vgatherdps', 'vgatherdpd', 'vgatherqps', 'vgatherqpd',
    'vpgatherdd', 'vpgatherdq', 'vpgatherqd', 'vpgatherqq', 'vscatterdps', 'vscatterdpd',
    'vscatterqps', 'vscatterqpd', 'vpscatterdd', 'vpscatterdq', 'vpscatterqd', 'vpscatterqq');
  Opcodes: array[0..15] of Byte = ($92, $92, $93, $93, $90, $90, $91, $91, $A2, $A2, $A3, $A3, $A0, $A0, $A1, $A1);
  Lengths: array[0..2] of TDbVectorLength = (dbvl128, dbvl256, dbvl512);
var
  M, V, I: Integer;
  F: PEvexDbForm;
begin
  for M := 0 to High(Names) do
  begin
    Assert.AreEqual(Integer(M + 4), TEvexInstructionDb.MnemonicIndexOf(Names[M]));
    Assert.AreEqual(Integer(3), TEvexInstructionDb.MnemonicFormCount(M + 4));
    for V := 0 to 2 do
    begin
      I := 36 + M * 3 + V;
      F := TEvexInstructionDb.Form(I);
      Assert.AreEqual(Integer(I), TEvexInstructionDb.MnemonicFormIndex(M + 4, V));
      Assert.AreEqual(Integer(M + 4), Integer(F^.MnemonicIndex));
      Assert.AreEqual(Byte(Opcodes[M]), Byte(F^.Opcode));
      Assert.AreEqual(Integer(Ord(Lengths[V])), Integer(Ord(F^.VectorLength)));
      Assert.AreEqual(Integer(Ord(dbom2)), Integer(Ord(F^.OpcodeMap)));
      Assert.AreEqual(Integer(Ord(mp66)), Integer(Ord(F^.MandatoryPrefix)));
      Assert.AreEqual(Integer(Ord(ermVsib)), Integer(Ord(F^.RmKind)));
      if M < 8 then Assert.AreEqual(Integer(Ord(eolGather)), Integer(Ord(F^.Layout)))
      else Assert.AreEqual(Integer(Ord(eolScatter)), Integer(Ord(F^.Layout)));
      if (M mod 2) = 0 then
      begin
        Assert.AreEqual(Integer(Ord(xms32)), Integer(Ord(F^.RmSize)));
        Assert.AreEqual(Integer(4), Integer(F^.TupleScale));
        Assert.AreEqual(Integer(Ord(dbw0)), Integer(Ord(F^.W)));
      end
      else
      begin
        Assert.AreEqual(Integer(Ord(xms64)), Integer(Ord(F^.RmSize)));
        Assert.AreEqual(Integer(8), Integer(F^.TupleScale));
        Assert.AreEqual(Integer(Ord(dbw1)), Integer(Ord(F^.W)));
      end;
      if (M mod 4) < 2 then Assert.AreEqual(Integer(Ord(xms32)), Integer(Ord(F^.VsibIndexSize)))
      else Assert.AreEqual(Integer(Ord(xms64)), Integer(Ord(F^.VsibIndexSize)));
    end;
  end;
end;

procedure TEvexEncodingTests.VsibMixedWidthMetadata;
const
  Lengths: array[0..2] of TDbVectorLength = (dbvl128, dbvl256, dbvl512);
  HalfLengths: array[0..2] of TDbVectorLength = (dbvl128, dbvl128, dbvl256);
var
  M, V: Integer;
  F: PEvexDbForm;
  DataLength, IndexLength: TDbVectorLength;
begin
  for M := 0 to 15 do
    for V := 0 to 2 do
    begin
      F := TEvexInstructionDb.Form(36 + M * 3 + V);
      DataLength := Lengths[V];
      IndexLength := Lengths[V];
      if (M mod 4) = 1 then IndexLength := HalfLengths[V];
      if (M mod 4) = 2 then DataLength := HalfLengths[V];
      Assert.AreEqual(Integer(Ord(DataLength)), Integer(Ord(F^.RegisterLength)));
      Assert.AreEqual(Integer(Ord(IndexLength)), Integer(Ord(F^.VsibIndexLength)));
    end;
  Assert.AreEqual('vgatherqps ymm, vm64z', TEvexInstructionDb.SourceSignature(44));
  Assert.AreEqual('vpscatterdq vm32y, zmm', TEvexInstructionDb.SourceSignature(77));
end;

procedure TEvexEncodingTests.RejectsVsibUnsafeOptions;
var
  I, J: Integer;
  O: TArray<TX86Operand>;
  Opt: TEvexOptions;
  Name: string;
begin
  for I := 36 to TEvexInstructionDb.FormCount - 1 do
  begin
    O := VsibOperands(I);
    Name := TEvexInstructionDb.MnemonicName(TEvexInstructionDb.Form(I)^.MnemonicIndex);
    for J := 0 to 3 do
    begin
      case J of
        0: Opt := Options(0, False, False);
        1: Opt := Options(8, False, False);
        2: Opt := Options(1, True, False);
      else
        Opt := Options(1, False, True);
      end;
      Assert.AreEqual(Integer(-1), TEvexInstructionEncoder.SelectForm(Name, O, Opt));
      ExpectEvexError(procedure begin TEvexInstructionEncoder.EncodeForm(I, O, Opt); end);
    end;
  end;
end;

procedure TEvexEncodingTests.RejectsVsibRounding;
var
  I: Integer;
  R: TEvexRoundingMode;
  O: TArray<TX86Operand>;
begin
  for I := 36 to TEvexInstructionDb.FormCount - 1 do
  begin
    O := VsibOperands(I);
    for R := erNearest to erTruncate do
      ExpectEvexError(procedure begin TEvexInstructionEncoder.EncodeForm(I, O, Options(1, False, False), R); end);
  end;
end;

procedure TEvexEncodingTests.RejectsVsibAliasedGather;
var
  I: Integer;
  O: TArray<TX86Operand>;
  Name: string;
begin
  for I := 36 to 59 do
  begin
    O := VsibOperands(I);
    O[1].Mem.Address.Index.ID := O[0].Reg.ID;
    Name := TEvexInstructionDb.MnemonicName(TEvexInstructionDb.Form(I)^.MnemonicIndex);
    Assert.AreEqual(Integer(-1), TEvexInstructionEncoder.SelectForm(Name, O, Options(1, False, False)));
    ExpectEvexError(procedure begin TEvexInstructionEncoder.Encode(Name, O, Options(1, False, False)); end);
  end;
end;

procedure TEvexEncodingTests.RejectsVsibOperandShapes;
var
  I, J, RegIndex, MemIndex: Integer;
  O: TArray<TX86Operand>;
  Temp: TX86Operand;
begin
  for I := 36 to TEvexInstructionDb.FormCount - 1 do
  begin
    if I < 60 then RegIndex := 0 else RegIndex := 1;
    MemIndex := 1 - RegIndex;
    for J := 0 to 4 do
    begin
      O := VsibOperands(I);
      case J of
        0: SetLength(O, 1);
        1: begin SetLength(O, 3); O[2] := Xmm(2); end;
        2: begin Temp := O[0]; O[0] := O[1]; O[1] := Temp; end;
        3: O[MemIndex] := Xmm(2);
        4: O[RegIndex] := O[MemIndex];
      end;
      ExpectEvexError(procedure begin TEvexInstructionEncoder.EncodeForm(I, O, Options(1, False, False)); end);
    end;
  end;
end;

procedure TEvexEncodingTests.RejectsVsibMemorySizes;
const
  Sizes: array[0..4] of TX86MemorySize = (xmsUnspecified, xms16, xms128, xms256, xms512);
var
  I, J, MemIndex: Integer;
  O: TArray<TX86Operand>;
begin
  for I := 36 to TEvexInstructionDb.FormCount - 1 do
  begin
    if I < 60 then MemIndex := 1 else MemIndex := 0;
    O := VsibOperands(I);
    if O[MemIndex].Mem.Size = xms32 then O[MemIndex].Mem.Size := xms64 else O[MemIndex].Mem.Size := xms32;
    ExpectEvexError(procedure begin TEvexInstructionEncoder.EncodeForm(I, O, Options(1, False, False)); end);
    for J := 0 to High(Sizes) do
    begin
      O[MemIndex].Mem.Size := Sizes[J];
      ExpectEvexError(procedure begin TEvexInstructionEncoder.EncodeForm(I, O, Options(1, False, False)); end);
    end;
  end;
end;

procedure TEvexEncodingTests.RejectsVsibMalformedAddresses;
var
  I, J, MemIndex: Integer;
  O: TArray<TX86Operand>;
  A: TX86Address;
  Name: string;
begin
  for I := 36 to TEvexInstructionDb.FormCount - 1 do
  begin
    if I < 60 then MemIndex := 1 else MemIndex := 0;
    Name := TEvexInstructionDb.MnemonicName(TEvexInstructionDb.Form(I)^.MnemonicIndex);
    for J := 0 to 10 do
    begin
      O := VsibOperands(I);
      A := O[MemIndex].Mem.Address;
      case J of
        0: A.HasIndex := False;
        1: A.Index := TX86RegisterRef.Gp(1, xrw64);
        2: A.Base := TX86RegisterRef.Gp(16, xrw64);
        3: A.Base := TX86RegisterRef.Gp(0, xrw32);
        4: A.AddressSize := xas32;
        5: FillChar(A.Scale, SizeOf(A.Scale), $FF);
        6: A.Disp := Int64(Low(Int32)) - 1;
        7: A.Disp := Int64(High(Int32)) + 1;
        8: A.RipRelative := True;
        9: A.AddressSize := xasNone;
        10: A.Index.ID := 32;
      end;
      O[MemIndex].Mem.Address := A;
      Assert.AreEqual(Integer(-1), TEvexInstructionEncoder.SelectForm(Name, O, Options(1, False, False)));
      ExpectEvexError(procedure begin TEvexInstructionEncoder.EncodeForm(I, O, Options(1, False, False)); end);
    end;
  end;
end;

procedure TEvexEncodingTests.RejectsVsibInvalidRegisters;
var
  I, RegIndex, MemIndex: Integer;
  O: TArray<TX86Operand>;
begin
  for I := 36 to TEvexInstructionDb.FormCount - 1 do
  begin
    if I < 60 then RegIndex := 0 else RegIndex := 1;
    MemIndex := 1 - RegIndex;
    O := VsibOperands(I);
    O[RegIndex].Reg.ID := 32;
    ExpectEvexError(procedure begin TEvexInstructionEncoder.EncodeForm(I, O, Options(1, False, False)); end);
    O := VsibOperands(I);
    O[RegIndex] := TX86Operand.RegOp(TX86RegisterRef.Gp(0, xrw64));
    ExpectEvexError(procedure begin TEvexInstructionEncoder.EncodeForm(I, O, Options(1, False, False)); end);
    O := VsibOperands(I);
    if O[RegIndex].Reg.Width = xrw128 then O[RegIndex].Reg.Width := xrw512 else O[RegIndex].Reg.Width := xrw128;
    ExpectEvexError(procedure begin TEvexInstructionEncoder.EncodeForm(I, O, Options(1, False, False)); end);
    O := VsibOperands(I);
    if O[MemIndex].Mem.Address.Index.Width = xrw128 then O[MemIndex].Mem.Address.Index.Width := xrw512
    else O[MemIndex].Mem.Address.Index.Width := xrw128;
    ExpectEvexError(procedure begin TEvexInstructionEncoder.EncodeForm(I, O, Options(1, False, False)); end);
  end;
end;

procedure TEvexEncodingTests.RejectsVsibCrossFormEncoding;
var
  O: TArray<TX86Operand>;
  M: TX86Operand;
begin
  O := VsibOperands(36);
  ExpectEvexError(procedure begin TEvexInstructionEncoder.EncodeForm(37, O, Options(1, False, False)); end);
  ExpectEvexError(procedure begin TEvexInstructionEncoder.EncodeForm(60, O, Options(1, False, False)); end);
  ExpectEvexError(procedure begin TEvexInstructionEncoder.EncodeForm(3, O, Options(1, False, False)); end);
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(0, xrw64), TX86RegisterRef.Vec(16, xrw512)), xms512);
  ExpectEvexError(procedure begin TEvexInstructionEncoder.Encode('vaddps', [Zmm(1), Zmm(2), M]); end);
end;

procedure TEvexEncodingTests.RejectsUnmaskedVsibOverload;
var
  I: Integer;
  O: TArray<TX86Operand>;
  Name: string;
begin
  for I := 36 to TEvexInstructionDb.FormCount - 1 do
  begin
    O := VsibOperands(I);
    Name := TEvexInstructionDb.MnemonicName(TEvexInstructionDb.Form(I)^.MnemonicIndex);
    ExpectEvexError(procedure begin TEvexInstructionEncoder.Encode(Name, O); end);
  end;
end;

initialization
  TDUnitX.RegisterTestFixture(TEvexEncodingTests);

end.
