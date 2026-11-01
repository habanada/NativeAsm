unit NativeAsm.Tests.X86Evex;

interface

uses
  System.SysUtils,
  DUnitX.TestFramework,
  NativeAsm.InstructionDB,
  NativeAsm.Evex.Db,
  NativeAsm.CpuFeatures,
  NativeAsm.Evex.Cpu,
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
    function FormOperands(FormIndex: Integer): TArray<TX86Operand>;
    function FormLengthHint(FormIndex: Integer): TEvexVectorLengthHint;
    function CompleteCpuStatus: TCpuAvx512Status;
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
    [Test] procedure MinMaxRegisterBytes;
    [Test] procedure MinMaxMemoryBytes;
    [Test] procedure MinMaxBroadcastBytes;
    [Test] procedure StandaloneSaeBytes;
    [Test] procedure SaeAllRegisterBits;
    [Test] procedure SaeAllMasks;
    [Test] procedure HalfVectorRegisterBytes;
    [Test] procedure HalfVectorMemoryBytes;
    [Test] procedure HalfVectorBroadcastBytes;
    [Test] procedure HalfTuple8Boundaries;
    [Test] procedure HalfTuple16Boundaries;
    [Test] procedure HalfTuple32Boundaries;
    [Test] procedure HalfBroadcastTupleBoundaries;
    [Test] procedure HalfVectorAddressBytes;
    [Test] procedure StableTupleAndSaeMetadata;
    [Test] procedure HalfVectorTupleMetadata;
    [Test] procedure StandaloneSaeSelection;
    [Test] procedure RejectsSaeRoundingCombinations;
    [Test] procedure RejectsNewFormsRounding;
    [Test] procedure RejectsHalfVectorWidths;
    [Test] procedure RejectsHalfVectorMemorySizes;
    [Test] procedure RejectsHalfVectorOperandShapes;
    [Test] procedure RejectsHalfVectorRegisters;
    [Test] procedure RejectsHalfVectorAddresses;
    [Test] procedure RejectsNewFormsMaskAndBroadcast;
    [Test] procedure SaeDescriptorMetadata;
    [Test] procedure RejectsInvalidSaeMetadata;
    [Test] procedure RejectsInvalidSaePrefix;
    [Test] procedure SaePrefixCanonicalLength;
    [Test] procedure SaeApiDefaultsUnchanged;
    [Test] procedure RejectsHalfVectorCrossForm;
    [Test] procedure CpuGateExtensionRequirements;
    [Test] procedure CpuGateAllFormRequirements;
    [Test] procedure CpuGateUsesEncodedVsibWidth;
    [Test] procedure CpuGateRejectsMissingStateForAllForms;
    [Test] procedure CpuGateRejectsInvalidFormIndices;
    [Test] procedure CpuGateHostMatchesCentralModel;
    [Test] procedure CpuGateSnapshotsAreIndependent;
    [Test] procedure CpuGateLeavesOfflineEncodingAvailable;
    [Test] procedure MoveMaskedFormBytes;
    [Test] procedure MoveUnmaskedFormBytes;
    [Test] procedure MoveFullMemBoundaryBytes;
    [Test] procedure MoveAllRegisterBits;
    [Test] procedure MoveAllMaskBytes;
    [Test] procedure MoveAddressVariants;
    [Test] procedure MoveDisp32Limits;
    [Test] procedure MoveStableMetadata;
    [Test] procedure MoveDefaultOptionsAndReservedBits;
    [Test] procedure RejectsMoveStoreZeroing;
    [Test] procedure RejectsMoveBroadcast;
    [Test] procedure RejectsMoveSaeAndRounding;
    [Test] procedure RejectsMoveMaskOptions;
    [Test] procedure RejectsMoveWidthCombinations;
    [Test] procedure RejectsMoveMemorySizes;
    [Test] procedure RejectsMoveOperandShapes;
    [Test] procedure RejectsMoveInvalidRegisters;
    [Test] procedure RejectsMoveVsibAndApxAddresses;
    [Test] procedure RejectsMoveCrossForms;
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
  Assert.AreEqual(Integer(2193), TEvexInstructionDb.FormCount);
  Assert.AreEqual(Integer(292), TEvexInstructionDb.MnemonicCount);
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
  Assert.AreEqual(Integer(-1), TEvexInstructionEncoder.SelectForm('unknown_evex_mnemonic', O, Options(0, False, False)));
  ExpectEvexError(procedure begin TEvexInstructionEncoder.Encode('unknown_evex_mnemonic', O); end);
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
  Extensions, Expected: TEvexExtensions;
  NeedsVL, ExpectedRounding, ExpectedSae: Boolean;
begin
  for I := 0 to TEvexInstructionDb.FormCount - 1 do
  begin
    F := TEvexInstructionDb.Form(I);
    Extensions := TEvexInstructionDb.RequiredExtensions(I);
    NeedsVL := F^.VectorLength <> dbvl512;
    if I < 1410 then Expected := [eeAVX512F]
    else if I < 1623 then Expected := [eeAVX512DQ]
    else if I < 2001 then Expected := [eeAVX512BW]
    else if I < 2055 then
    begin
      if ((F^.MnemonicIndex = 267) or (F^.MnemonicIndex = 268) or (F^.MnemonicIndex = 271) or (F^.MnemonicIndex = 272)) then Expected := [eeAVX512F] else Expected := [eeAVX512BW];
    end
    else if I < 2073 then Expected := [eeAVX512VBMI]
    else if I < 2193 then Expected := [eeAVX512VBMI2]
    else
      Assert.Fail('Unreviewed EVEX feature metadata: ' + IntToStr(I));
    if NeedsVL then Include(Expected, eeAVX512VL);
    Assert.IsTrue(Extensions = Expected, IntToStr(I));
    Assert.AreEqual(Boolean(NeedsVL), Boolean(F^.RequiresVL), IntToStr(I));
    ExpectedRounding := (F^.VectorLength = dbvl512) and (F^.RmKind = ermRegister) and
      (F^.MnemonicIndex in [0, 1, 34..39, 71..106, 189..194, 197, 198]);
    ExpectedSae := (F^.VectorLength = dbvl512) and (F^.RmKind = ermRegister) and
      (F^.MnemonicIndex in [20..24, 150, 151, 195, 196, 199, 200]);
    Assert.AreEqual(ExpectedRounding, F^.SupportsEmbeddedRounding, IntToStr(I));
    Assert.AreEqual(ExpectedSae, F^.SupportsSae, IntToStr(I));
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
    O := FormOperands(I);
    Opt := Options(7, not (F^.Layout in [eolGather, eolScatter, eolKvm, eolKvmi, eolKrm, eolM2v, eolMr]) and
      not ((F^.Layout = eolMri) and (F^.RmKind = ermMemory)), F^.RmKind = ermBroadcast);
    if F^.Layout in [eolKrm, eolM2v] then Opt.MaskID := 0;
    Assert.AreEqual(I, TEvexInstructionEncoder.SelectForm(TEvexInstructionDb.MnemonicName(F^.MnemonicIndex),
      O, Opt, erNone, False, FormLengthHint(I)), IntToStr(I));
    A := TEvexInstructionEncoder.EncodeForm(I, O, Opt);
    B := TEvexInstructionEncoder.Encode(TEvexInstructionDb.MnemonicName(F^.MnemonicIndex),
      O, Opt, erNone, False, FormLengthHint(I));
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
  TX86PrefixEncoder.Evex(C, P, xerNearest);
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
    if not (TEvexInstructionDb.Form(I)^.Layout in [eolGather, eolScatter]) then Continue;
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
    if not (TEvexInstructionDb.Form(I)^.Layout in [eolGather, eolScatter]) then Continue;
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
    if not (TEvexInstructionDb.Form(I)^.Layout in [eolGather, eolScatter]) then Continue;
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
    if not (TEvexInstructionDb.Form(I)^.Layout in [eolGather, eolScatter]) then Continue;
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
    if not (TEvexInstructionDb.Form(I)^.Layout in [eolGather, eolScatter]) then Continue;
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
    if not (TEvexInstructionDb.Form(I)^.Layout in [eolGather, eolScatter]) then Continue;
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
    if not (TEvexInstructionDb.Form(I)^.Layout in [eolGather, eolScatter]) then Continue;
    O := VsibOperands(I);
    Name := TEvexInstructionDb.MnemonicName(TEvexInstructionDb.Form(I)^.MnemonicIndex);
    ExpectEvexError(procedure begin TEvexInstructionEncoder.Encode(Name, O); end);
  end;
end;

procedure TEvexEncodingTests.MinMaxRegisterBytes;
begin
  CheckBytes([$62, $A1, $6C, $83, $5D, $CB], TEvexInstructionEncoder.Encode('vminps', [Xmm(17), Xmm(18), Xmm(19)], Options(3, True, False)));
  CheckBytes([$62, $A1, $6C, $A3, $5D, $CB], TEvexInstructionEncoder.Encode('vminps', [Ymm(17), Ymm(18), Ymm(19)], Options(3, True, False)));
  CheckBytes([$62, $A1, $6C, $C3, $5D, $CB], TEvexInstructionEncoder.Encode('vminps', [Zmm(17), Zmm(18), Zmm(19)], Options(3, True, False)));
  CheckBytes([$62, $A1, $ED, $83, $5D, $CB], TEvexInstructionEncoder.Encode('vminpd', [Xmm(17), Xmm(18), Xmm(19)], Options(3, True, False)));
  CheckBytes([$62, $A1, $ED, $A3, $5D, $CB], TEvexInstructionEncoder.Encode('vminpd', [Ymm(17), Ymm(18), Ymm(19)], Options(3, True, False)));
  CheckBytes([$62, $A1, $ED, $C3, $5D, $CB], TEvexInstructionEncoder.Encode('vminpd', [Zmm(17), Zmm(18), Zmm(19)], Options(3, True, False)));
  CheckBytes([$62, $A1, $6C, $83, $5F, $CB], TEvexInstructionEncoder.Encode('vmaxps', [Xmm(17), Xmm(18), Xmm(19)], Options(3, True, False)));
  CheckBytes([$62, $A1, $6C, $A3, $5F, $CB], TEvexInstructionEncoder.Encode('vmaxps', [Ymm(17), Ymm(18), Ymm(19)], Options(3, True, False)));
  CheckBytes([$62, $A1, $6C, $C3, $5F, $CB], TEvexInstructionEncoder.Encode('vmaxps', [Zmm(17), Zmm(18), Zmm(19)], Options(3, True, False)));
  CheckBytes([$62, $A1, $ED, $83, $5F, $CB], TEvexInstructionEncoder.Encode('vmaxpd', [Xmm(17), Xmm(18), Xmm(19)], Options(3, True, False)));
  CheckBytes([$62, $A1, $ED, $A3, $5F, $CB], TEvexInstructionEncoder.Encode('vmaxpd', [Ymm(17), Ymm(18), Ymm(19)], Options(3, True, False)));
  CheckBytes([$62, $A1, $ED, $C3, $5F, $CB], TEvexInstructionEncoder.Encode('vmaxpd', [Zmm(17), Zmm(18), Zmm(19)], Options(3, True, False)));
end;

procedure TEvexEncodingTests.MinMaxMemoryBytes;
var
  M: TX86Operand;
begin
  M := Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms128);
  CheckBytes([$62, $C1, $6C, $83, $5D, $4D, $04], TEvexInstructionEncoder.Encode('vminps', [Xmm(17), Xmm(18), M], Options(3, True, False)));
  M := Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms256);
  CheckBytes([$62, $C1, $6C, $A3, $5D, $4D, $02], TEvexInstructionEncoder.Encode('vminps', [Ymm(17), Ymm(18), M], Options(3, True, False)));
  M := Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms512);
  CheckBytes([$62, $C1, $6C, $C3, $5D, $4D, $01], TEvexInstructionEncoder.Encode('vminps', [Zmm(17), Zmm(18), M], Options(3, True, False)));
  M := Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms128);
  CheckBytes([$62, $C1, $ED, $83, $5D, $4D, $04], TEvexInstructionEncoder.Encode('vminpd', [Xmm(17), Xmm(18), M], Options(3, True, False)));
  M := Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms256);
  CheckBytes([$62, $C1, $ED, $A3, $5D, $4D, $02], TEvexInstructionEncoder.Encode('vminpd', [Ymm(17), Ymm(18), M], Options(3, True, False)));
  M := Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms512);
  CheckBytes([$62, $C1, $ED, $C3, $5D, $4D, $01], TEvexInstructionEncoder.Encode('vminpd', [Zmm(17), Zmm(18), M], Options(3, True, False)));
  M := Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms128);
  CheckBytes([$62, $C1, $6C, $83, $5F, $4D, $04], TEvexInstructionEncoder.Encode('vmaxps', [Xmm(17), Xmm(18), M], Options(3, True, False)));
  M := Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms256);
  CheckBytes([$62, $C1, $6C, $A3, $5F, $4D, $02], TEvexInstructionEncoder.Encode('vmaxps', [Ymm(17), Ymm(18), M], Options(3, True, False)));
  M := Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms512);
  CheckBytes([$62, $C1, $6C, $C3, $5F, $4D, $01], TEvexInstructionEncoder.Encode('vmaxps', [Zmm(17), Zmm(18), M], Options(3, True, False)));
  M := Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms128);
  CheckBytes([$62, $C1, $ED, $83, $5F, $4D, $04], TEvexInstructionEncoder.Encode('vmaxpd', [Xmm(17), Xmm(18), M], Options(3, True, False)));
  M := Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms256);
  CheckBytes([$62, $C1, $ED, $A3, $5F, $4D, $02], TEvexInstructionEncoder.Encode('vmaxpd', [Ymm(17), Ymm(18), M], Options(3, True, False)));
  M := Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms512);
  CheckBytes([$62, $C1, $ED, $C3, $5F, $4D, $01], TEvexInstructionEncoder.Encode('vmaxpd', [Zmm(17), Zmm(18), M], Options(3, True, False)));
end;

procedure TEvexEncodingTests.MinMaxBroadcastBytes;
var
  M: TX86Operand;
begin
  M := Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms32);
  CheckBytes([$62, $C1, $6C, $93, $5D, $4D, $10], TEvexInstructionEncoder.Encode('vminps', [Xmm(17), Xmm(18), M], Options(3, True, True)));
  M := Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms32);
  CheckBytes([$62, $C1, $6C, $B3, $5D, $4D, $10], TEvexInstructionEncoder.Encode('vminps', [Ymm(17), Ymm(18), M], Options(3, True, True)));
  M := Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms32);
  CheckBytes([$62, $C1, $6C, $D3, $5D, $4D, $10], TEvexInstructionEncoder.Encode('vminps', [Zmm(17), Zmm(18), M], Options(3, True, True)));
  M := Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms64);
  CheckBytes([$62, $C1, $ED, $93, $5D, $4D, $08], TEvexInstructionEncoder.Encode('vminpd', [Xmm(17), Xmm(18), M], Options(3, True, True)));
  M := Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms64);
  CheckBytes([$62, $C1, $ED, $B3, $5D, $4D, $08], TEvexInstructionEncoder.Encode('vminpd', [Ymm(17), Ymm(18), M], Options(3, True, True)));
  M := Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms64);
  CheckBytes([$62, $C1, $ED, $D3, $5D, $4D, $08], TEvexInstructionEncoder.Encode('vminpd', [Zmm(17), Zmm(18), M], Options(3, True, True)));
  M := Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms32);
  CheckBytes([$62, $C1, $6C, $93, $5F, $4D, $10], TEvexInstructionEncoder.Encode('vmaxps', [Xmm(17), Xmm(18), M], Options(3, True, True)));
  M := Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms32);
  CheckBytes([$62, $C1, $6C, $B3, $5F, $4D, $10], TEvexInstructionEncoder.Encode('vmaxps', [Ymm(17), Ymm(18), M], Options(3, True, True)));
  M := Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms32);
  CheckBytes([$62, $C1, $6C, $D3, $5F, $4D, $10], TEvexInstructionEncoder.Encode('vmaxps', [Zmm(17), Zmm(18), M], Options(3, True, True)));
  M := Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms64);
  CheckBytes([$62, $C1, $ED, $93, $5F, $4D, $08], TEvexInstructionEncoder.Encode('vmaxpd', [Xmm(17), Xmm(18), M], Options(3, True, True)));
  M := Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms64);
  CheckBytes([$62, $C1, $ED, $B3, $5F, $4D, $08], TEvexInstructionEncoder.Encode('vmaxpd', [Ymm(17), Ymm(18), M], Options(3, True, True)));
  M := Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms64);
  CheckBytes([$62, $C1, $ED, $D3, $5F, $4D, $08], TEvexInstructionEncoder.Encode('vmaxpd', [Zmm(17), Zmm(18), M], Options(3, True, True)));
end;

procedure TEvexEncodingTests.StandaloneSaeBytes;
begin
  CheckBytes([$62, $A1, $6C, $10, $5D, $CB], TEvexInstructionEncoder.Encode('vminps', [Zmm(17), Zmm(18), Zmm(19)], Options(0, False, False), erNone, True));
  CheckBytes([$62, $A1, $6C, $97, $5D, $CB], TEvexInstructionEncoder.Encode('vminps', [Zmm(17), Zmm(18), Zmm(19)], Options(7, True, False), erNone, True));
  CheckBytes([$62, $A1, $ED, $10, $5D, $CB], TEvexInstructionEncoder.Encode('vminpd', [Zmm(17), Zmm(18), Zmm(19)], Options(0, False, False), erNone, True));
  CheckBytes([$62, $A1, $ED, $97, $5D, $CB], TEvexInstructionEncoder.Encode('vminpd', [Zmm(17), Zmm(18), Zmm(19)], Options(7, True, False), erNone, True));
  CheckBytes([$62, $A1, $6C, $10, $5F, $CB], TEvexInstructionEncoder.Encode('vmaxps', [Zmm(17), Zmm(18), Zmm(19)], Options(0, False, False), erNone, True));
  CheckBytes([$62, $A1, $6C, $97, $5F, $CB], TEvexInstructionEncoder.Encode('vmaxps', [Zmm(17), Zmm(18), Zmm(19)], Options(7, True, False), erNone, True));
  CheckBytes([$62, $A1, $ED, $10, $5F, $CB], TEvexInstructionEncoder.Encode('vmaxpd', [Zmm(17), Zmm(18), Zmm(19)], Options(0, False, False), erNone, True));
  CheckBytes([$62, $A1, $ED, $97, $5F, $CB], TEvexInstructionEncoder.Encode('vmaxpd', [Zmm(17), Zmm(18), Zmm(19)], Options(7, True, False), erNone, True));
  CheckBytes([$62, $A1, $7C, $18, $5A, $CB], TEvexInstructionEncoder.Encode('vcvtps2pd', [Zmm(17), Ymm(19)], Options(0, False, False), erNone, True));
  CheckBytes([$62, $A1, $7C, $9F, $5A, $CB], TEvexInstructionEncoder.Encode('vcvtps2pd', [Zmm(17), Ymm(19)], Options(7, True, False), erNone, True));
end;

procedure TEvexEncodingTests.SaeAllRegisterBits;
begin
  CheckBytes([$62, $E1, $34, $19, $5D, $C8], TEvexInstructionEncoder.Encode('vminps', [Zmm(17), Zmm(9), Zmm(0)], Options(1, False, False), erNone, True));
  CheckBytes([$62, $E1, $7C, $19, $5A, $C8], TEvexInstructionEncoder.Encode('vcvtps2pd', [Zmm(17), Ymm(0)], Options(1, False, False), erNone, True));
  CheckBytes([$62, $E1, $2C, $19, $5D, $D1], TEvexInstructionEncoder.Encode('vminps', [Zmm(18), Zmm(10), Zmm(1)], Options(1, False, False), erNone, True));
  CheckBytes([$62, $E1, $7C, $19, $5A, $D1], TEvexInstructionEncoder.Encode('vcvtps2pd', [Zmm(18), Ymm(1)], Options(1, False, False), erNone, True));
  CheckBytes([$62, $E1, $24, $19, $5D, $DA], TEvexInstructionEncoder.Encode('vminps', [Zmm(19), Zmm(11), Zmm(2)], Options(1, False, False), erNone, True));
  CheckBytes([$62, $E1, $7C, $19, $5A, $DA], TEvexInstructionEncoder.Encode('vcvtps2pd', [Zmm(19), Ymm(2)], Options(1, False, False), erNone, True));
  CheckBytes([$62, $E1, $1C, $19, $5D, $E3], TEvexInstructionEncoder.Encode('vminps', [Zmm(20), Zmm(12), Zmm(3)], Options(1, False, False), erNone, True));
  CheckBytes([$62, $E1, $7C, $19, $5A, $E3], TEvexInstructionEncoder.Encode('vcvtps2pd', [Zmm(20), Ymm(3)], Options(1, False, False), erNone, True));
  CheckBytes([$62, $E1, $14, $19, $5D, $EC], TEvexInstructionEncoder.Encode('vminps', [Zmm(21), Zmm(13), Zmm(4)], Options(1, False, False), erNone, True));
  CheckBytes([$62, $E1, $7C, $19, $5A, $EC], TEvexInstructionEncoder.Encode('vcvtps2pd', [Zmm(21), Ymm(4)], Options(1, False, False), erNone, True));
  CheckBytes([$62, $E1, $0C, $19, $5D, $F5], TEvexInstructionEncoder.Encode('vminps', [Zmm(22), Zmm(14), Zmm(5)], Options(1, False, False), erNone, True));
  CheckBytes([$62, $E1, $7C, $19, $5A, $F5], TEvexInstructionEncoder.Encode('vcvtps2pd', [Zmm(22), Ymm(5)], Options(1, False, False), erNone, True));
  CheckBytes([$62, $E1, $04, $19, $5D, $FE], TEvexInstructionEncoder.Encode('vminps', [Zmm(23), Zmm(15), Zmm(6)], Options(1, False, False), erNone, True));
  CheckBytes([$62, $E1, $7C, $19, $5A, $FE], TEvexInstructionEncoder.Encode('vcvtps2pd', [Zmm(23), Ymm(6)], Options(1, False, False), erNone, True));
  CheckBytes([$62, $61, $7C, $11, $5D, $C7], TEvexInstructionEncoder.Encode('vminps', [Zmm(24), Zmm(16), Zmm(7)], Options(1, False, False), erNone, True));
  CheckBytes([$62, $61, $7C, $19, $5A, $C7], TEvexInstructionEncoder.Encode('vcvtps2pd', [Zmm(24), Ymm(7)], Options(1, False, False), erNone, True));
  CheckBytes([$62, $41, $74, $11, $5D, $C8], TEvexInstructionEncoder.Encode('vminps', [Zmm(25), Zmm(17), Zmm(8)], Options(1, False, False), erNone, True));
  CheckBytes([$62, $41, $7C, $19, $5A, $C8], TEvexInstructionEncoder.Encode('vcvtps2pd', [Zmm(25), Ymm(8)], Options(1, False, False), erNone, True));
  CheckBytes([$62, $41, $6C, $11, $5D, $D1], TEvexInstructionEncoder.Encode('vminps', [Zmm(26), Zmm(18), Zmm(9)], Options(1, False, False), erNone, True));
  CheckBytes([$62, $41, $7C, $19, $5A, $D1], TEvexInstructionEncoder.Encode('vcvtps2pd', [Zmm(26), Ymm(9)], Options(1, False, False), erNone, True));
  CheckBytes([$62, $41, $64, $11, $5D, $DA], TEvexInstructionEncoder.Encode('vminps', [Zmm(27), Zmm(19), Zmm(10)], Options(1, False, False), erNone, True));
  CheckBytes([$62, $41, $7C, $19, $5A, $DA], TEvexInstructionEncoder.Encode('vcvtps2pd', [Zmm(27), Ymm(10)], Options(1, False, False), erNone, True));
  CheckBytes([$62, $41, $5C, $11, $5D, $E3], TEvexInstructionEncoder.Encode('vminps', [Zmm(28), Zmm(20), Zmm(11)], Options(1, False, False), erNone, True));
  CheckBytes([$62, $41, $7C, $19, $5A, $E3], TEvexInstructionEncoder.Encode('vcvtps2pd', [Zmm(28), Ymm(11)], Options(1, False, False), erNone, True));
  CheckBytes([$62, $41, $54, $11, $5D, $EC], TEvexInstructionEncoder.Encode('vminps', [Zmm(29), Zmm(21), Zmm(12)], Options(1, False, False), erNone, True));
  CheckBytes([$62, $41, $7C, $19, $5A, $EC], TEvexInstructionEncoder.Encode('vcvtps2pd', [Zmm(29), Ymm(12)], Options(1, False, False), erNone, True));
  CheckBytes([$62, $41, $4C, $11, $5D, $F5], TEvexInstructionEncoder.Encode('vminps', [Zmm(30), Zmm(22), Zmm(13)], Options(1, False, False), erNone, True));
  CheckBytes([$62, $41, $7C, $19, $5A, $F5], TEvexInstructionEncoder.Encode('vcvtps2pd', [Zmm(30), Ymm(13)], Options(1, False, False), erNone, True));
  CheckBytes([$62, $41, $44, $11, $5D, $FE], TEvexInstructionEncoder.Encode('vminps', [Zmm(31), Zmm(23), Zmm(14)], Options(1, False, False), erNone, True));
  CheckBytes([$62, $41, $7C, $19, $5A, $FE], TEvexInstructionEncoder.Encode('vcvtps2pd', [Zmm(31), Ymm(14)], Options(1, False, False), erNone, True));
  CheckBytes([$62, $D1, $3C, $11, $5D, $C7], TEvexInstructionEncoder.Encode('vminps', [Zmm(0), Zmm(24), Zmm(15)], Options(1, False, False), erNone, True));
  CheckBytes([$62, $D1, $7C, $19, $5A, $C7], TEvexInstructionEncoder.Encode('vcvtps2pd', [Zmm(0), Ymm(15)], Options(1, False, False), erNone, True));
  CheckBytes([$62, $B1, $34, $11, $5D, $C8], TEvexInstructionEncoder.Encode('vminps', [Zmm(1), Zmm(25), Zmm(16)], Options(1, False, False), erNone, True));
  CheckBytes([$62, $B1, $7C, $19, $5A, $C8], TEvexInstructionEncoder.Encode('vcvtps2pd', [Zmm(1), Ymm(16)], Options(1, False, False), erNone, True));
  CheckBytes([$62, $B1, $2C, $11, $5D, $D1], TEvexInstructionEncoder.Encode('vminps', [Zmm(2), Zmm(26), Zmm(17)], Options(1, False, False), erNone, True));
  CheckBytes([$62, $B1, $7C, $19, $5A, $D1], TEvexInstructionEncoder.Encode('vcvtps2pd', [Zmm(2), Ymm(17)], Options(1, False, False), erNone, True));
  CheckBytes([$62, $B1, $24, $11, $5D, $DA], TEvexInstructionEncoder.Encode('vminps', [Zmm(3), Zmm(27), Zmm(18)], Options(1, False, False), erNone, True));
  CheckBytes([$62, $B1, $7C, $19, $5A, $DA], TEvexInstructionEncoder.Encode('vcvtps2pd', [Zmm(3), Ymm(18)], Options(1, False, False), erNone, True));
  CheckBytes([$62, $B1, $1C, $11, $5D, $E3], TEvexInstructionEncoder.Encode('vminps', [Zmm(4), Zmm(28), Zmm(19)], Options(1, False, False), erNone, True));
  CheckBytes([$62, $B1, $7C, $19, $5A, $E3], TEvexInstructionEncoder.Encode('vcvtps2pd', [Zmm(4), Ymm(19)], Options(1, False, False), erNone, True));
  CheckBytes([$62, $B1, $14, $11, $5D, $EC], TEvexInstructionEncoder.Encode('vminps', [Zmm(5), Zmm(29), Zmm(20)], Options(1, False, False), erNone, True));
  CheckBytes([$62, $B1, $7C, $19, $5A, $EC], TEvexInstructionEncoder.Encode('vcvtps2pd', [Zmm(5), Ymm(20)], Options(1, False, False), erNone, True));
  CheckBytes([$62, $B1, $0C, $11, $5D, $F5], TEvexInstructionEncoder.Encode('vminps', [Zmm(6), Zmm(30), Zmm(21)], Options(1, False, False), erNone, True));
  CheckBytes([$62, $B1, $7C, $19, $5A, $F5], TEvexInstructionEncoder.Encode('vcvtps2pd', [Zmm(6), Ymm(21)], Options(1, False, False), erNone, True));
  CheckBytes([$62, $B1, $04, $11, $5D, $FE], TEvexInstructionEncoder.Encode('vminps', [Zmm(7), Zmm(31), Zmm(22)], Options(1, False, False), erNone, True));
  CheckBytes([$62, $B1, $7C, $19, $5A, $FE], TEvexInstructionEncoder.Encode('vcvtps2pd', [Zmm(7), Ymm(22)], Options(1, False, False), erNone, True));
  CheckBytes([$62, $31, $7C, $19, $5D, $C7], TEvexInstructionEncoder.Encode('vminps', [Zmm(8), Zmm(0), Zmm(23)], Options(1, False, False), erNone, True));
  CheckBytes([$62, $31, $7C, $19, $5A, $C7], TEvexInstructionEncoder.Encode('vcvtps2pd', [Zmm(8), Ymm(23)], Options(1, False, False), erNone, True));
  CheckBytes([$62, $11, $74, $19, $5D, $C8], TEvexInstructionEncoder.Encode('vminps', [Zmm(9), Zmm(1), Zmm(24)], Options(1, False, False), erNone, True));
  CheckBytes([$62, $11, $7C, $19, $5A, $C8], TEvexInstructionEncoder.Encode('vcvtps2pd', [Zmm(9), Ymm(24)], Options(1, False, False), erNone, True));
  CheckBytes([$62, $11, $6C, $19, $5D, $D1], TEvexInstructionEncoder.Encode('vminps', [Zmm(10), Zmm(2), Zmm(25)], Options(1, False, False), erNone, True));
  CheckBytes([$62, $11, $7C, $19, $5A, $D1], TEvexInstructionEncoder.Encode('vcvtps2pd', [Zmm(10), Ymm(25)], Options(1, False, False), erNone, True));
  CheckBytes([$62, $11, $64, $19, $5D, $DA], TEvexInstructionEncoder.Encode('vminps', [Zmm(11), Zmm(3), Zmm(26)], Options(1, False, False), erNone, True));
  CheckBytes([$62, $11, $7C, $19, $5A, $DA], TEvexInstructionEncoder.Encode('vcvtps2pd', [Zmm(11), Ymm(26)], Options(1, False, False), erNone, True));
  CheckBytes([$62, $11, $5C, $19, $5D, $E3], TEvexInstructionEncoder.Encode('vminps', [Zmm(12), Zmm(4), Zmm(27)], Options(1, False, False), erNone, True));
  CheckBytes([$62, $11, $7C, $19, $5A, $E3], TEvexInstructionEncoder.Encode('vcvtps2pd', [Zmm(12), Ymm(27)], Options(1, False, False), erNone, True));
  CheckBytes([$62, $11, $54, $19, $5D, $EC], TEvexInstructionEncoder.Encode('vminps', [Zmm(13), Zmm(5), Zmm(28)], Options(1, False, False), erNone, True));
  CheckBytes([$62, $11, $7C, $19, $5A, $EC], TEvexInstructionEncoder.Encode('vcvtps2pd', [Zmm(13), Ymm(28)], Options(1, False, False), erNone, True));
  CheckBytes([$62, $11, $4C, $19, $5D, $F5], TEvexInstructionEncoder.Encode('vminps', [Zmm(14), Zmm(6), Zmm(29)], Options(1, False, False), erNone, True));
  CheckBytes([$62, $11, $7C, $19, $5A, $F5], TEvexInstructionEncoder.Encode('vcvtps2pd', [Zmm(14), Ymm(29)], Options(1, False, False), erNone, True));
  CheckBytes([$62, $11, $44, $19, $5D, $FE], TEvexInstructionEncoder.Encode('vminps', [Zmm(15), Zmm(7), Zmm(30)], Options(1, False, False), erNone, True));
  CheckBytes([$62, $11, $7C, $19, $5A, $FE], TEvexInstructionEncoder.Encode('vcvtps2pd', [Zmm(15), Ymm(30)], Options(1, False, False), erNone, True));
  CheckBytes([$62, $81, $3C, $19, $5D, $C7], TEvexInstructionEncoder.Encode('vminps', [Zmm(16), Zmm(8), Zmm(31)], Options(1, False, False), erNone, True));
  CheckBytes([$62, $81, $7C, $19, $5A, $C7], TEvexInstructionEncoder.Encode('vcvtps2pd', [Zmm(16), Ymm(31)], Options(1, False, False), erNone, True));
end;

procedure TEvexEncodingTests.SaeAllMasks;
begin
  CheckBytes([$62, $A1, $ED, $10, $5F, $CB], TEvexInstructionEncoder.Encode('vmaxpd', [Zmm(17), Zmm(18), Zmm(19)], Options(0, False, False), erNone, True));
  CheckBytes([$62, $A1, $7C, $18, $5A, $CB], TEvexInstructionEncoder.Encode('vcvtps2pd', [Zmm(17), Ymm(19)], Options(0, False, False), erNone, True));
  CheckBytes([$62, $A1, $ED, $11, $5F, $CB], TEvexInstructionEncoder.Encode('vmaxpd', [Zmm(17), Zmm(18), Zmm(19)], Options(1, False, False), erNone, True));
  CheckBytes([$62, $A1, $ED, $91, $5F, $CB], TEvexInstructionEncoder.Encode('vmaxpd', [Zmm(17), Zmm(18), Zmm(19)], Options(1, True, False), erNone, True));
  CheckBytes([$62, $A1, $7C, $19, $5A, $CB], TEvexInstructionEncoder.Encode('vcvtps2pd', [Zmm(17), Ymm(19)], Options(1, False, False), erNone, True));
  CheckBytes([$62, $A1, $7C, $99, $5A, $CB], TEvexInstructionEncoder.Encode('vcvtps2pd', [Zmm(17), Ymm(19)], Options(1, True, False), erNone, True));
  CheckBytes([$62, $A1, $ED, $12, $5F, $CB], TEvexInstructionEncoder.Encode('vmaxpd', [Zmm(17), Zmm(18), Zmm(19)], Options(2, False, False), erNone, True));
  CheckBytes([$62, $A1, $ED, $92, $5F, $CB], TEvexInstructionEncoder.Encode('vmaxpd', [Zmm(17), Zmm(18), Zmm(19)], Options(2, True, False), erNone, True));
  CheckBytes([$62, $A1, $7C, $1A, $5A, $CB], TEvexInstructionEncoder.Encode('vcvtps2pd', [Zmm(17), Ymm(19)], Options(2, False, False), erNone, True));
  CheckBytes([$62, $A1, $7C, $9A, $5A, $CB], TEvexInstructionEncoder.Encode('vcvtps2pd', [Zmm(17), Ymm(19)], Options(2, True, False), erNone, True));
  CheckBytes([$62, $A1, $ED, $13, $5F, $CB], TEvexInstructionEncoder.Encode('vmaxpd', [Zmm(17), Zmm(18), Zmm(19)], Options(3, False, False), erNone, True));
  CheckBytes([$62, $A1, $ED, $93, $5F, $CB], TEvexInstructionEncoder.Encode('vmaxpd', [Zmm(17), Zmm(18), Zmm(19)], Options(3, True, False), erNone, True));
  CheckBytes([$62, $A1, $7C, $1B, $5A, $CB], TEvexInstructionEncoder.Encode('vcvtps2pd', [Zmm(17), Ymm(19)], Options(3, False, False), erNone, True));
  CheckBytes([$62, $A1, $7C, $9B, $5A, $CB], TEvexInstructionEncoder.Encode('vcvtps2pd', [Zmm(17), Ymm(19)], Options(3, True, False), erNone, True));
  CheckBytes([$62, $A1, $ED, $14, $5F, $CB], TEvexInstructionEncoder.Encode('vmaxpd', [Zmm(17), Zmm(18), Zmm(19)], Options(4, False, False), erNone, True));
  CheckBytes([$62, $A1, $ED, $94, $5F, $CB], TEvexInstructionEncoder.Encode('vmaxpd', [Zmm(17), Zmm(18), Zmm(19)], Options(4, True, False), erNone, True));
  CheckBytes([$62, $A1, $7C, $1C, $5A, $CB], TEvexInstructionEncoder.Encode('vcvtps2pd', [Zmm(17), Ymm(19)], Options(4, False, False), erNone, True));
  CheckBytes([$62, $A1, $7C, $9C, $5A, $CB], TEvexInstructionEncoder.Encode('vcvtps2pd', [Zmm(17), Ymm(19)], Options(4, True, False), erNone, True));
  CheckBytes([$62, $A1, $ED, $15, $5F, $CB], TEvexInstructionEncoder.Encode('vmaxpd', [Zmm(17), Zmm(18), Zmm(19)], Options(5, False, False), erNone, True));
  CheckBytes([$62, $A1, $ED, $95, $5F, $CB], TEvexInstructionEncoder.Encode('vmaxpd', [Zmm(17), Zmm(18), Zmm(19)], Options(5, True, False), erNone, True));
  CheckBytes([$62, $A1, $7C, $1D, $5A, $CB], TEvexInstructionEncoder.Encode('vcvtps2pd', [Zmm(17), Ymm(19)], Options(5, False, False), erNone, True));
  CheckBytes([$62, $A1, $7C, $9D, $5A, $CB], TEvexInstructionEncoder.Encode('vcvtps2pd', [Zmm(17), Ymm(19)], Options(5, True, False), erNone, True));
  CheckBytes([$62, $A1, $ED, $16, $5F, $CB], TEvexInstructionEncoder.Encode('vmaxpd', [Zmm(17), Zmm(18), Zmm(19)], Options(6, False, False), erNone, True));
  CheckBytes([$62, $A1, $ED, $96, $5F, $CB], TEvexInstructionEncoder.Encode('vmaxpd', [Zmm(17), Zmm(18), Zmm(19)], Options(6, True, False), erNone, True));
  CheckBytes([$62, $A1, $7C, $1E, $5A, $CB], TEvexInstructionEncoder.Encode('vcvtps2pd', [Zmm(17), Ymm(19)], Options(6, False, False), erNone, True));
  CheckBytes([$62, $A1, $7C, $9E, $5A, $CB], TEvexInstructionEncoder.Encode('vcvtps2pd', [Zmm(17), Ymm(19)], Options(6, True, False), erNone, True));
  CheckBytes([$62, $A1, $ED, $17, $5F, $CB], TEvexInstructionEncoder.Encode('vmaxpd', [Zmm(17), Zmm(18), Zmm(19)], Options(7, False, False), erNone, True));
  CheckBytes([$62, $A1, $ED, $97, $5F, $CB], TEvexInstructionEncoder.Encode('vmaxpd', [Zmm(17), Zmm(18), Zmm(19)], Options(7, True, False), erNone, True));
  CheckBytes([$62, $A1, $7C, $1F, $5A, $CB], TEvexInstructionEncoder.Encode('vcvtps2pd', [Zmm(17), Ymm(19)], Options(7, False, False), erNone, True));
  CheckBytes([$62, $A1, $7C, $9F, $5A, $CB], TEvexInstructionEncoder.Encode('vcvtps2pd', [Zmm(17), Ymm(19)], Options(7, True, False), erNone, True));
end;

procedure TEvexEncodingTests.HalfVectorRegisterBytes;
begin
  CheckBytes([$62, $A1, $7C, $8B, $5A, $CB], TEvexInstructionEncoder.Encode('vcvtps2pd', [Xmm(17), Xmm(19)], Options(3, True, False)));
  CheckBytes([$62, $A1, $7C, $AB, $5A, $CB], TEvexInstructionEncoder.Encode('vcvtps2pd', [Ymm(17), Xmm(19)], Options(3, True, False)));
  CheckBytes([$62, $A1, $7C, $CB, $5A, $CB], TEvexInstructionEncoder.Encode('vcvtps2pd', [Zmm(17), Ymm(19)], Options(3, True, False)));
  CheckBytes([$62, $A1, $7E, $8B, $E6, $CB], TEvexInstructionEncoder.Encode('vcvtdq2pd', [Xmm(17), Xmm(19)], Options(3, True, False)));
  CheckBytes([$62, $A1, $7E, $AB, $E6, $CB], TEvexInstructionEncoder.Encode('vcvtdq2pd', [Ymm(17), Xmm(19)], Options(3, True, False)));
  CheckBytes([$62, $A1, $7E, $CB, $E6, $CB], TEvexInstructionEncoder.Encode('vcvtdq2pd', [Zmm(17), Ymm(19)], Options(3, True, False)));
end;

procedure TEvexEncodingTests.HalfVectorMemoryBytes;
var
  M: TX86Operand;
begin
  M := Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms64);
  CheckBytes([$62, $C1, $7C, $8B, $5A, $4D, $08], TEvexInstructionEncoder.Encode('vcvtps2pd', [Xmm(17), M], Options(3, True, False)));
  M := Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms128);
  CheckBytes([$62, $C1, $7C, $AB, $5A, $4D, $04], TEvexInstructionEncoder.Encode('vcvtps2pd', [Ymm(17), M], Options(3, True, False)));
  M := Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms256);
  CheckBytes([$62, $C1, $7C, $CB, $5A, $4D, $02], TEvexInstructionEncoder.Encode('vcvtps2pd', [Zmm(17), M], Options(3, True, False)));
  M := Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms64);
  CheckBytes([$62, $C1, $7E, $8B, $E6, $4D, $08], TEvexInstructionEncoder.Encode('vcvtdq2pd', [Xmm(17), M], Options(3, True, False)));
  M := Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms128);
  CheckBytes([$62, $C1, $7E, $AB, $E6, $4D, $04], TEvexInstructionEncoder.Encode('vcvtdq2pd', [Ymm(17), M], Options(3, True, False)));
  M := Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms256);
  CheckBytes([$62, $C1, $7E, $CB, $E6, $4D, $02], TEvexInstructionEncoder.Encode('vcvtdq2pd', [Zmm(17), M], Options(3, True, False)));
end;

procedure TEvexEncodingTests.HalfVectorBroadcastBytes;
var
  M: TX86Operand;
begin
  M := Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms32);
  CheckBytes([$62, $C1, $7C, $9B, $5A, $4D, $10], TEvexInstructionEncoder.Encode('vcvtps2pd', [Xmm(17), M], Options(3, True, True)));
  M := Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms32);
  CheckBytes([$62, $C1, $7C, $BB, $5A, $4D, $10], TEvexInstructionEncoder.Encode('vcvtps2pd', [Ymm(17), M], Options(3, True, True)));
  M := Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms32);
  CheckBytes([$62, $C1, $7C, $DB, $5A, $4D, $10], TEvexInstructionEncoder.Encode('vcvtps2pd', [Zmm(17), M], Options(3, True, True)));
  M := Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms32);
  CheckBytes([$62, $C1, $7E, $9B, $E6, $4D, $10], TEvexInstructionEncoder.Encode('vcvtdq2pd', [Xmm(17), M], Options(3, True, True)));
  M := Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms32);
  CheckBytes([$62, $C1, $7E, $BB, $E6, $4D, $10], TEvexInstructionEncoder.Encode('vcvtdq2pd', [Ymm(17), M], Options(3, True, True)));
  M := Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms32);
  CheckBytes([$62, $C1, $7E, $DB, $E6, $4D, $10], TEvexInstructionEncoder.Encode('vcvtdq2pd', [Zmm(17), M], Options(3, True, True)));
end;

procedure TEvexEncodingTests.HalfTuple8Boundaries;
var
  M: TX86Operand;
begin
  M := Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), -1024), xms64);
  CheckBytes([$62, $C1, $7C, $0B, $5A, $4D, $80], TEvexInstructionEncoder.Encode('vcvtps2pd', [Xmm(17), M], Options(3, False, False)));
  M := Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 1016), xms64);
  CheckBytes([$62, $C1, $7C, $0B, $5A, $4D, $7F], TEvexInstructionEncoder.Encode('vcvtps2pd', [Xmm(17), M], Options(3, False, False)));
  M := Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), -1032), xms64);
  CheckBytes([$62, $C1, $7C, $0B, $5A, $8D, $F8, $FB, $FF, $FF], TEvexInstructionEncoder.Encode('vcvtps2pd', [Xmm(17), M], Options(3, False, False)));
  M := Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 1024), xms64);
  CheckBytes([$62, $C1, $7C, $0B, $5A, $8D, $00, $04, $00, $00], TEvexInstructionEncoder.Encode('vcvtps2pd', [Xmm(17), M], Options(3, False, False)));
  M := Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 7), xms64);
  CheckBytes([$62, $C1, $7C, $0B, $5A, $8D, $07, $00, $00, $00], TEvexInstructionEncoder.Encode('vcvtps2pd', [Xmm(17), M], Options(3, False, False)));
  M := Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), -1), xms64);
  CheckBytes([$62, $C1, $7C, $0B, $5A, $8D, $FF, $FF, $FF, $FF], TEvexInstructionEncoder.Encode('vcvtps2pd', [Xmm(17), M], Options(3, False, False)));
  M := Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 0), xms64);
  CheckBytes([$62, $C1, $7C, $0B, $5A, $4D, $00], TEvexInstructionEncoder.Encode('vcvtps2pd', [Xmm(17), M], Options(3, False, False)));
  M := Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), -1024), xms64);
  CheckBytes([$62, $C1, $7E, $0B, $E6, $4D, $80], TEvexInstructionEncoder.Encode('vcvtdq2pd', [Xmm(17), M], Options(3, False, False)));
  M := Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 1016), xms64);
  CheckBytes([$62, $C1, $7E, $0B, $E6, $4D, $7F], TEvexInstructionEncoder.Encode('vcvtdq2pd', [Xmm(17), M], Options(3, False, False)));
  M := Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), -1032), xms64);
  CheckBytes([$62, $C1, $7E, $0B, $E6, $8D, $F8, $FB, $FF, $FF], TEvexInstructionEncoder.Encode('vcvtdq2pd', [Xmm(17), M], Options(3, False, False)));
  M := Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 1024), xms64);
  CheckBytes([$62, $C1, $7E, $0B, $E6, $8D, $00, $04, $00, $00], TEvexInstructionEncoder.Encode('vcvtdq2pd', [Xmm(17), M], Options(3, False, False)));
  M := Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 7), xms64);
  CheckBytes([$62, $C1, $7E, $0B, $E6, $8D, $07, $00, $00, $00], TEvexInstructionEncoder.Encode('vcvtdq2pd', [Xmm(17), M], Options(3, False, False)));
  M := Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), -1), xms64);
  CheckBytes([$62, $C1, $7E, $0B, $E6, $8D, $FF, $FF, $FF, $FF], TEvexInstructionEncoder.Encode('vcvtdq2pd', [Xmm(17), M], Options(3, False, False)));
  M := Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 0), xms64);
  CheckBytes([$62, $C1, $7E, $0B, $E6, $4D, $00], TEvexInstructionEncoder.Encode('vcvtdq2pd', [Xmm(17), M], Options(3, False, False)));
end;

procedure TEvexEncodingTests.HalfTuple16Boundaries;
var
  M: TX86Operand;
begin
  M := Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), -2048), xms128);
  CheckBytes([$62, $C1, $7C, $2B, $5A, $4D, $80], TEvexInstructionEncoder.Encode('vcvtps2pd', [Ymm(17), M], Options(3, False, False)));
  M := Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 2032), xms128);
  CheckBytes([$62, $C1, $7C, $2B, $5A, $4D, $7F], TEvexInstructionEncoder.Encode('vcvtps2pd', [Ymm(17), M], Options(3, False, False)));
  M := Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), -2064), xms128);
  CheckBytes([$62, $C1, $7C, $2B, $5A, $8D, $F0, $F7, $FF, $FF], TEvexInstructionEncoder.Encode('vcvtps2pd', [Ymm(17), M], Options(3, False, False)));
  M := Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 2048), xms128);
  CheckBytes([$62, $C1, $7C, $2B, $5A, $8D, $00, $08, $00, $00], TEvexInstructionEncoder.Encode('vcvtps2pd', [Ymm(17), M], Options(3, False, False)));
  M := Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 15), xms128);
  CheckBytes([$62, $C1, $7C, $2B, $5A, $8D, $0F, $00, $00, $00], TEvexInstructionEncoder.Encode('vcvtps2pd', [Ymm(17), M], Options(3, False, False)));
  M := Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), -1), xms128);
  CheckBytes([$62, $C1, $7C, $2B, $5A, $8D, $FF, $FF, $FF, $FF], TEvexInstructionEncoder.Encode('vcvtps2pd', [Ymm(17), M], Options(3, False, False)));
  M := Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 0), xms128);
  CheckBytes([$62, $C1, $7C, $2B, $5A, $4D, $00], TEvexInstructionEncoder.Encode('vcvtps2pd', [Ymm(17), M], Options(3, False, False)));
  M := Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), -2048), xms128);
  CheckBytes([$62, $C1, $7E, $2B, $E6, $4D, $80], TEvexInstructionEncoder.Encode('vcvtdq2pd', [Ymm(17), M], Options(3, False, False)));
  M := Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 2032), xms128);
  CheckBytes([$62, $C1, $7E, $2B, $E6, $4D, $7F], TEvexInstructionEncoder.Encode('vcvtdq2pd', [Ymm(17), M], Options(3, False, False)));
  M := Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), -2064), xms128);
  CheckBytes([$62, $C1, $7E, $2B, $E6, $8D, $F0, $F7, $FF, $FF], TEvexInstructionEncoder.Encode('vcvtdq2pd', [Ymm(17), M], Options(3, False, False)));
  M := Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 2048), xms128);
  CheckBytes([$62, $C1, $7E, $2B, $E6, $8D, $00, $08, $00, $00], TEvexInstructionEncoder.Encode('vcvtdq2pd', [Ymm(17), M], Options(3, False, False)));
  M := Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 15), xms128);
  CheckBytes([$62, $C1, $7E, $2B, $E6, $8D, $0F, $00, $00, $00], TEvexInstructionEncoder.Encode('vcvtdq2pd', [Ymm(17), M], Options(3, False, False)));
  M := Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), -1), xms128);
  CheckBytes([$62, $C1, $7E, $2B, $E6, $8D, $FF, $FF, $FF, $FF], TEvexInstructionEncoder.Encode('vcvtdq2pd', [Ymm(17), M], Options(3, False, False)));
  M := Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 0), xms128);
  CheckBytes([$62, $C1, $7E, $2B, $E6, $4D, $00], TEvexInstructionEncoder.Encode('vcvtdq2pd', [Ymm(17), M], Options(3, False, False)));
end;

procedure TEvexEncodingTests.HalfTuple32Boundaries;
var
  M: TX86Operand;
begin
  M := Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), -4096), xms256);
  CheckBytes([$62, $C1, $7C, $4B, $5A, $4D, $80], TEvexInstructionEncoder.Encode('vcvtps2pd', [Zmm(17), M], Options(3, False, False)));
  M := Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 4064), xms256);
  CheckBytes([$62, $C1, $7C, $4B, $5A, $4D, $7F], TEvexInstructionEncoder.Encode('vcvtps2pd', [Zmm(17), M], Options(3, False, False)));
  M := Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), -4128), xms256);
  CheckBytes([$62, $C1, $7C, $4B, $5A, $8D, $E0, $EF, $FF, $FF], TEvexInstructionEncoder.Encode('vcvtps2pd', [Zmm(17), M], Options(3, False, False)));
  M := Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 4096), xms256);
  CheckBytes([$62, $C1, $7C, $4B, $5A, $8D, $00, $10, $00, $00], TEvexInstructionEncoder.Encode('vcvtps2pd', [Zmm(17), M], Options(3, False, False)));
  M := Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 31), xms256);
  CheckBytes([$62, $C1, $7C, $4B, $5A, $8D, $1F, $00, $00, $00], TEvexInstructionEncoder.Encode('vcvtps2pd', [Zmm(17), M], Options(3, False, False)));
  M := Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), -1), xms256);
  CheckBytes([$62, $C1, $7C, $4B, $5A, $8D, $FF, $FF, $FF, $FF], TEvexInstructionEncoder.Encode('vcvtps2pd', [Zmm(17), M], Options(3, False, False)));
  M := Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 0), xms256);
  CheckBytes([$62, $C1, $7C, $4B, $5A, $4D, $00], TEvexInstructionEncoder.Encode('vcvtps2pd', [Zmm(17), M], Options(3, False, False)));
  M := Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), -4096), xms256);
  CheckBytes([$62, $C1, $7E, $4B, $E6, $4D, $80], TEvexInstructionEncoder.Encode('vcvtdq2pd', [Zmm(17), M], Options(3, False, False)));
  M := Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 4064), xms256);
  CheckBytes([$62, $C1, $7E, $4B, $E6, $4D, $7F], TEvexInstructionEncoder.Encode('vcvtdq2pd', [Zmm(17), M], Options(3, False, False)));
  M := Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), -4128), xms256);
  CheckBytes([$62, $C1, $7E, $4B, $E6, $8D, $E0, $EF, $FF, $FF], TEvexInstructionEncoder.Encode('vcvtdq2pd', [Zmm(17), M], Options(3, False, False)));
  M := Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 4096), xms256);
  CheckBytes([$62, $C1, $7E, $4B, $E6, $8D, $00, $10, $00, $00], TEvexInstructionEncoder.Encode('vcvtdq2pd', [Zmm(17), M], Options(3, False, False)));
  M := Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 31), xms256);
  CheckBytes([$62, $C1, $7E, $4B, $E6, $8D, $1F, $00, $00, $00], TEvexInstructionEncoder.Encode('vcvtdq2pd', [Zmm(17), M], Options(3, False, False)));
  M := Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), -1), xms256);
  CheckBytes([$62, $C1, $7E, $4B, $E6, $8D, $FF, $FF, $FF, $FF], TEvexInstructionEncoder.Encode('vcvtdq2pd', [Zmm(17), M], Options(3, False, False)));
  M := Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 0), xms256);
  CheckBytes([$62, $C1, $7E, $4B, $E6, $4D, $00], TEvexInstructionEncoder.Encode('vcvtdq2pd', [Zmm(17), M], Options(3, False, False)));
end;

procedure TEvexEncodingTests.HalfBroadcastTupleBoundaries;
var
  M: TX86Operand;
begin
  M := Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), -512), xms32);
  CheckBytes([$62, $C1, $7C, $5B, $5A, $4D, $80], TEvexInstructionEncoder.Encode('vcvtps2pd', [Zmm(17), M], Options(3, False, True)));
  M := Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 508), xms32);
  CheckBytes([$62, $C1, $7C, $5B, $5A, $4D, $7F], TEvexInstructionEncoder.Encode('vcvtps2pd', [Zmm(17), M], Options(3, False, True)));
  M := Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), -516), xms32);
  CheckBytes([$62, $C1, $7C, $5B, $5A, $8D, $FC, $FD, $FF, $FF], TEvexInstructionEncoder.Encode('vcvtps2pd', [Zmm(17), M], Options(3, False, True)));
  M := Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 512), xms32);
  CheckBytes([$62, $C1, $7C, $5B, $5A, $8D, $00, $02, $00, $00], TEvexInstructionEncoder.Encode('vcvtps2pd', [Zmm(17), M], Options(3, False, True)));
  M := Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 3), xms32);
  CheckBytes([$62, $C1, $7C, $5B, $5A, $8D, $03, $00, $00, $00], TEvexInstructionEncoder.Encode('vcvtps2pd', [Zmm(17), M], Options(3, False, True)));
  M := Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), -1), xms32);
  CheckBytes([$62, $C1, $7C, $5B, $5A, $8D, $FF, $FF, $FF, $FF], TEvexInstructionEncoder.Encode('vcvtps2pd', [Zmm(17), M], Options(3, False, True)));
  M := Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 0), xms32);
  CheckBytes([$62, $C1, $7C, $5B, $5A, $4D, $00], TEvexInstructionEncoder.Encode('vcvtps2pd', [Zmm(17), M], Options(3, False, True)));
  M := Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), -512), xms32);
  CheckBytes([$62, $C1, $7E, $5B, $E6, $4D, $80], TEvexInstructionEncoder.Encode('vcvtdq2pd', [Zmm(17), M], Options(3, False, True)));
  M := Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 508), xms32);
  CheckBytes([$62, $C1, $7E, $5B, $E6, $4D, $7F], TEvexInstructionEncoder.Encode('vcvtdq2pd', [Zmm(17), M], Options(3, False, True)));
  M := Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), -516), xms32);
  CheckBytes([$62, $C1, $7E, $5B, $E6, $8D, $FC, $FD, $FF, $FF], TEvexInstructionEncoder.Encode('vcvtdq2pd', [Zmm(17), M], Options(3, False, True)));
  M := Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 512), xms32);
  CheckBytes([$62, $C1, $7E, $5B, $E6, $8D, $00, $02, $00, $00], TEvexInstructionEncoder.Encode('vcvtdq2pd', [Zmm(17), M], Options(3, False, True)));
  M := Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 3), xms32);
  CheckBytes([$62, $C1, $7E, $5B, $E6, $8D, $03, $00, $00, $00], TEvexInstructionEncoder.Encode('vcvtdq2pd', [Zmm(17), M], Options(3, False, True)));
  M := Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), -1), xms32);
  CheckBytes([$62, $C1, $7E, $5B, $E6, $8D, $FF, $FF, $FF, $FF], TEvexInstructionEncoder.Encode('vcvtdq2pd', [Zmm(17), M], Options(3, False, True)));
  M := Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 0), xms32);
  CheckBytes([$62, $C1, $7E, $5B, $E6, $4D, $00], TEvexInstructionEncoder.Encode('vcvtdq2pd', [Zmm(17), M], Options(3, False, True)));
end;

procedure TEvexEncodingTests.HalfVectorAddressBytes;
var
  M: TX86Operand;
begin
  M := Memory(TX86Address.Rip(32), xms256);
  CheckBytes([$62, $E1, $7C, $4B, $5A, $0D, $20, $00, $00, $00], TEvexInstructionEncoder.Encode('vcvtps2pd', [Zmm(17), M], Options(3, False, False)));
  M := Memory(TX86Address.Absolute(64), xms256);
  CheckBytes([$62, $E1, $7E, $4B, $E6, $0C, $25, $40, $00, $00, $00], TEvexInstructionEncoder.Encode('vcvtdq2pd', [Zmm(17), M], Options(3, False, False)));
  M := Memory(TX86Address.IndexOnly(TX86RegisterRef.Gp(12, xrw64), xs4, 64), xms256);
  CheckBytes([$62, $A1, $7C, $4B, $5A, $0C, $A5, $40, $00, $00, $00], TEvexInstructionEncoder.Encode('vcvtps2pd', [Zmm(17), M], Options(3, False, False)));
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(12, xrw64), TX86RegisterRef.Gp(13, xrw64), xs8, 4064), xms256);
  CheckBytes([$62, $81, $7E, $4B, $E6, $4C, $EC, $7F], TEvexInstructionEncoder.Encode('vcvtdq2pd', [Zmm(17), M], Options(3, False, False)));
  M := Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(4, xrw64)), xms256);
  CheckBytes([$62, $E1, $7C, $4B, $5A, $0C, $24], TEvexInstructionEncoder.Encode('vcvtps2pd', [Zmm(17), M], Options(3, False, False)));
  M := Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(5, xrw64)), xms256);
  CheckBytes([$62, $E1, $7E, $4B, $E6, $4D, $00], TEvexInstructionEncoder.Encode('vcvtdq2pd', [Zmm(17), M], Options(3, False, False)));
  M := Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(12, xrw32), TX86RegisterRef.Gp(13, xrw32), xs4, 32, xas32), xms256);
  CheckBytes([$67, $62, $81, $7C, $4B, $5A, $4C, $AC, $01], TEvexInstructionEncoder.Encode('vcvtps2pd', [Zmm(17), M], Options(3, False, False)));
  M := Memory(TX86Address.IndexOnly(TX86RegisterRef.Gp(12, xrw32), xs4, 64, xas32), xms256);
  CheckBytes([$67, $62, $A1, $7E, $4B, $E6, $0C, $A5, $40, $00, $00, $00], TEvexInstructionEncoder.Encode('vcvtdq2pd', [Zmm(17), M], Options(3, False, False)));
  M := Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(0, xrw64), Low(Int32)), xms256);
  CheckBytes([$62, $E1, $7C, $4B, $5A, $88, $00, $00, $00, $80], TEvexInstructionEncoder.Encode('vcvtps2pd', [Zmm(17), M], Options(3, False, False)));
  M := Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(0, xrw64), High(Int32)), xms256);
  CheckBytes([$62, $E1, $7E, $4B, $E6, $88, $FF, $FF, $FF, $7F], TEvexInstructionEncoder.Encode('vcvtdq2pd', [Zmm(17), M], Options(3, False, False)));
end;

function TEvexEncodingTests.FormOperands(FormIndex: Integer): TArray<TX86Operand>;
var
  F: PEvexDbForm;
  RmIndex, RegIndex, Count, ImmIndex: Integer;
begin
  F := TEvexInstructionDb.Form(FormIndex);
  if F^.Layout in [eolGather, eolScatter] then Exit(VsibOperands(FormIndex));
  RegIndex := 0;
  ImmIndex := -1;
  case F^.Layout of
    eolRvm, eolKvm: begin RmIndex := 2; Count := 3; end;
    eolKrm, eolM2v: begin RmIndex := 1; Count := 2; end;
    eolRvmi, eolKvmi: begin RmIndex := 2; Count := 4; ImmIndex := 3; end;
    eolRm: begin RmIndex := 1; Count := 2; end;
    eolRmi, eolVmi: begin RmIndex := 1; Count := 3; ImmIndex := 2; end;
    eolMr, eolRr: begin RmIndex := 0; RegIndex := 1; Count := 2; end;
    eolMri: begin RmIndex := 0; RegIndex := 1; Count := 3; ImmIndex := 2; end;
  else
    raise EInvalidOpException.Create('Unsupported EVEX test operand layout');
  end;
  SetLength(Result, Count);
  if F^.Layout in [eolKvm, eolKvmi, eolKrm] then
    Result[RegIndex] := TX86Operand.RegOp(TX86RegisterRef.Mask(3))
  else
    Result[RegIndex] := VectorOperand(17, F^.RegisterLength);
  if RmIndex = 2 then Result[1] := VectorOperand(18, F^.VectorLength);
  if F^.Layout = eolM2v then Result[RmIndex] := TX86Operand.RegOp(TX86RegisterRef.Mask(4))
  else if F^.RmKind = ermRegister then Result[RmIndex] := VectorOperand(19, F^.RmRegisterLength)
  else Result[RmIndex] := Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), F^.RmSize);
  if ImmIndex >= 0 then Result[ImmIndex] := TX86Operand.ImmOp(3);
end;

function TEvexEncodingTests.FormLengthHint(FormIndex: Integer): TEvexVectorLengthHint;
begin
  case TEvexInstructionDb.Form(FormIndex)^.VectorLength of
    dbvl128: Result := evlh128;
    dbvl256: Result := evlh256;
    dbvl512: Result := evlh512;
  else
    raise EInvalidOpException.Create('Vector length expected in EVEX test');
  end;
end;

procedure TEvexEncodingTests.StableTupleAndSaeMetadata;
const
  Names: array[0..5] of string = ('vminps', 'vminpd', 'vmaxps', 'vmaxpd', 'vcvtps2pd', 'vcvtdq2pd');
  Opcodes: array[0..5] of Byte = ($5D, $5D, $5F, $5F, $5A, $E6);
  Prefixes: array[0..5] of TMandatoryPrefix = (mpNone, mp66, mpNone, mp66, mpNone, mpF3);
  Lengths: array[0..2] of TDbVectorLength = (dbvl128, dbvl256, dbvl512);
var
  N, V, K, I: Integer;
  F: PEvexDbForm;
begin
  Assert.AreEqual(Integer(2193), TEvexInstructionDb.FormCount);
  Assert.AreEqual(Integer(292), TEvexInstructionDb.MnemonicCount);
  for N := 0 to High(Names) do
  begin
    Assert.AreEqual(Integer(20 + N), TEvexInstructionDb.MnemonicIndexOf(Names[N]));
    Assert.AreEqual(Integer(9), TEvexInstructionDb.MnemonicFormCount(20 + N));
    for V := 0 to 2 do
      for K := 0 to 2 do
      begin
        I := 84 + N * 9 + V * 3 + K;
        F := TEvexInstructionDb.Form(I);
        Assert.AreEqual(Integer(I), TEvexInstructionDb.MnemonicFormIndex(20 + N, V * 3 + K));
        Assert.AreEqual(Integer(20 + N), Integer(F^.MnemonicIndex));
        Assert.AreEqual(Byte(Opcodes[N]), Byte(F^.Opcode));
        Assert.AreEqual(Integer(Ord(Prefixes[N])), Integer(Ord(F^.MandatoryPrefix)));
        Assert.AreEqual(Integer(Ord(dbom1)), Integer(Ord(F^.OpcodeMap)));
        Assert.AreEqual(Integer(Ord(Lengths[V])), Integer(Ord(F^.VectorLength)));
        Assert.AreEqual(Integer(K), Integer(Ord(F^.RmKind)));
        Assert.AreEqual(Boolean((N < 5) and (V = 2) and (K = 0)), Boolean(F^.SupportsSae));
        Assert.IsFalse(F^.SupportsEmbeddedRounding);
        if (N = 1) or (N = 3) then Assert.AreEqual(Integer(Ord(dbw1)), Integer(Ord(F^.W)))
        else Assert.AreEqual(Integer(Ord(dbw0)), Integer(Ord(F^.W)));
        if N < 4 then Assert.AreEqual(Integer(Ord(eolRvm)), Integer(Ord(F^.Layout)))
        else Assert.AreEqual(Integer(Ord(eolRm)), Integer(Ord(F^.Layout)));
      end;
  end;
  Assert.AreEqual('vcvtps2pd xmm, m64', TEvexInstructionDb.SourceSignature(121));
  Assert.AreEqual('vcvtps2pd ymm, xmm', TEvexInstructionDb.SourceSignature(123));
  Assert.AreEqual('vcvtps2pd zmm, ymm', TEvexInstructionDb.SourceSignature(126));
  Assert.AreEqual('vcvtdq2pd zmm, m32bcst', TEvexInstructionDb.SourceSignature(137));
end;

procedure TEvexEncodingTests.HalfVectorTupleMetadata;
const
  Lengths: array[0..2] of TDbVectorLength = (dbvl128, dbvl128, dbvl256);
  Sizes: array[0..2] of TX86MemorySize = (xms64, xms128, xms256);
  Scales: array[0..2] of Byte = (8, 16, 32);
var
  N, V, K: Integer;
  F: PEvexDbForm;
begin
  for N := 0 to 1 do
    for V := 0 to 2 do
      for K := 0 to 2 do
      begin
        F := TEvexInstructionDb.Form(120 + N * 9 + V * 3 + K);
        Assert.AreEqual(Integer(Ord(etkHalf)), Integer(Ord(F^.TupleKind)));
        Assert.AreEqual(Integer(Ord(Lengths[V])), Integer(Ord(F^.RmRegisterLength)));
        Assert.AreEqual(Integer(Ord(dbvlNone)), Integer(Ord(F^.VsibIndexLength)));
        Assert.AreEqual(Integer(Ord(xmsUnspecified)), Integer(Ord(F^.VsibIndexSize)));
        case K of
          0:
            begin
              Assert.AreEqual(Byte(0), Byte(F^.TupleScale));
              Assert.AreEqual(Integer(Ord(xmsUnspecified)), Integer(Ord(F^.RmSize)));
            end;
          1:
            begin
              Assert.AreEqual(Byte(Scales[V]), Byte(F^.TupleScale));
              Assert.AreEqual(Integer(Ord(Sizes[V])), Integer(Ord(F^.RmSize)));
            end;
          2:
            begin
              Assert.AreEqual(Byte(4), Byte(F^.TupleScale));
              Assert.AreEqual(Integer(Ord(xms32)), Integer(Ord(F^.RmSize)));
            end;
        end;
      end;
  for N := 0 to 35 do Assert.AreEqual(Integer(Ord(etkFull)), Integer(Ord(TEvexInstructionDb.Form(N)^.TupleKind)));
  for N := 36 to 83 do Assert.AreEqual(Integer(Ord(etkTuple1Scalar)), Integer(Ord(TEvexInstructionDb.Form(N)^.TupleKind)));
end;

procedure TEvexEncodingTests.StandaloneSaeSelection;
var
  I, Supported: Integer;
  F: PEvexDbForm;
  O: TArray<TX86Operand>;
  Opt: TEvexOptions;
  A, B: TBytes;
begin
  Supported := 0;
  for I := 0 to TEvexInstructionDb.FormCount - 1 do
  begin
    F := TEvexInstructionDb.Form(I);
    O := FormOperands(I);
    Opt := Options(1, False, F^.RmKind = ermBroadcast);
    if F^.Layout in [eolKrm, eolM2v] then Opt.MaskID := 0;
    if F^.SupportsSae then
    begin
      Inc(Supported);
      Assert.AreEqual(Integer(I), TEvexInstructionEncoder.SelectForm(TEvexInstructionDb.MnemonicName(F^.MnemonicIndex), O, Opt, erNone, True, FormLengthHint(I)));
      A := TEvexInstructionEncoder.EncodeForm(I, O, Opt, erNone, True);
      B := TEvexInstructionEncoder.Encode(TEvexInstructionDb.MnemonicName(F^.MnemonicIndex), O, Opt, erNone, True, FormLengthHint(I));
      CheckBytes(A, B);
      Assert.AreEqual(Byte($10), Byte(A[3] and $70));
    end
    else
    begin
      Assert.AreEqual(Integer(-1), TEvexInstructionEncoder.SelectForm(TEvexInstructionDb.MnemonicName(F^.MnemonicIndex), O, Opt, erNone, True, FormLengthHint(I)));
      ExpectEvexError(procedure begin TEvexInstructionEncoder.EncodeForm(I, O, Opt, erNone, True); end);
    end;
  end;
  Assert.AreEqual(Integer(11), Integer(Supported));
end;

procedure TEvexEncodingTests.RejectsSaeRoundingCombinations;
var
  I: Integer;
  R: TEvexRoundingMode;
  O: TArray<TX86Operand>;
  Opt: TEvexOptions;
begin
  for I := 0 to TEvexInstructionDb.FormCount - 1 do
  begin
    O := FormOperands(I);
    Opt := Options(1, False, TEvexInstructionDb.Form(I)^.RmKind = ermBroadcast);
    if TEvexInstructionDb.Form(I)^.Layout in [eolKrm, eolM2v] then Opt.MaskID := 0;
    for R := erNearest to erTruncate do
    begin
      Assert.AreEqual(Integer(-1), TEvexInstructionEncoder.SelectForm(TEvexInstructionDb.MnemonicName(TEvexInstructionDb.Form(I)^.MnemonicIndex), O, Opt, R, True));
      ExpectEvexError(procedure begin TEvexInstructionEncoder.EncodeForm(I, O, Opt, R, True); end);
    end;
  end;
end;

procedure TEvexEncodingTests.RejectsNewFormsRounding;
var
  I: Integer;
  R: TEvexRoundingMode;
  O: TArray<TX86Operand>;
  Opt: TEvexOptions;
begin
  for I := 84 to 137 do
  begin
    O := FormOperands(I);
    Opt := Options(1, False, TEvexInstructionDb.Form(I)^.RmKind = ermBroadcast);
    for R := erNearest to erTruncate do
      ExpectEvexError(procedure begin TEvexInstructionEncoder.EncodeForm(I, O, Opt, R); end);
    FillChar(R, SizeOf(R), $FF);
    ExpectEvexError(procedure begin TEvexInstructionEncoder.EncodeForm(I, O, Opt, R); end);
  end;
end;

procedure TEvexEncodingTests.RejectsHalfVectorWidths;
const
  Widths: array[0..2] of TX86RegisterWidth = (xrw128, xrw256, xrw512);
var
  I, J, K: Integer;
  F: PEvexDbForm;
  O: TArray<TX86Operand>;
begin
  for I := 120 to 137 do
  begin
    F := TEvexInstructionDb.Form(I);
    if F^.RmKind <> ermRegister then Continue;
    for J := 0 to 1 do
      for K := 0 to High(Widths) do
      begin
        O := FormOperands(I);
        if O[J].Reg.Width = Widths[K] then Continue;
        O[J].Reg.Width := Widths[K];
        ExpectEvexError(procedure begin TEvexInstructionEncoder.EncodeForm(I, O, Options(1, False, False)); end);
      end;
  end;
end;

procedure TEvexEncodingTests.RejectsHalfVectorMemorySizes;
const
  Sizes: array[0..6] of TX86MemorySize = (xmsUnspecified, xms16, xms32, xms64, xms128, xms256, xms512);
var
  I, J: Integer;
  F: PEvexDbForm;
  O: TArray<TX86Operand>;
  Opt: TEvexOptions;
begin
  for I := 120 to 137 do
  begin
    F := TEvexInstructionDb.Form(I);
    if F^.RmKind = ermRegister then Continue;
    O := FormOperands(I);
    Opt := Options(1, False, F^.RmKind = ermBroadcast);
    for J := 0 to High(Sizes) do
    begin
      if F^.RmSize = Sizes[J] then Continue;
      O[1].Mem.Size := Sizes[J];
      Assert.AreEqual(Integer(-1), TEvexInstructionEncoder.SelectForm(TEvexInstructionDb.MnemonicName(F^.MnemonicIndex), O, Opt));
      ExpectEvexError(procedure begin TEvexInstructionEncoder.EncodeForm(I, O, Opt); end);
    end;
  end;
end;

procedure TEvexEncodingTests.RejectsHalfVectorOperandShapes;
var
  I, J: Integer;
  O: TArray<TX86Operand>;
  Opt: TEvexOptions;
  Temp: TX86Operand;
begin
  for I := 120 to 137 do
  begin
    Opt := Options(1, False, TEvexInstructionDb.Form(I)^.RmKind = ermBroadcast);
    for J := 0 to 4 do
    begin
      O := FormOperands(I);
      case J of
        0: SetLength(O, 0);
        1: SetLength(O, 1);
        2: begin SetLength(O, 3); O[2] := Xmm(1); end;
        3: O[0] := Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(0, xrw64)), xms512);
        4: begin Temp := O[0]; O[0] := TX86Operand.RegOp(TX86RegisterRef.Mask(1)); O[1] := Temp; end;
      end;
      ExpectEvexError(procedure begin TEvexInstructionEncoder.EncodeForm(I, O, Opt); end);
    end;
  end;
end;

procedure TEvexEncodingTests.RejectsHalfVectorRegisters;
var
  I, J, K: Integer;
  O: TArray<TX86Operand>;
  Opt: TEvexOptions;
begin
  for I := 120 to 137 do
  begin
    Opt := Options(1, False, TEvexInstructionDb.Form(I)^.RmKind = ermBroadcast);
    for J := 0 to 1 do
      for K := 0 to 2 do
      begin
        O := FormOperands(I);
        if O[J].Kind <> xokRegister then Continue;
        case K of
          0: O[J].Reg.ID := 32;
          1: O[J] := TX86Operand.RegOp(TX86RegisterRef.Gp(1, xrw64));
          2: O[J] := TX86Operand.RegOp(TX86RegisterRef.Mask(1));
        end;
        ExpectEvexError(procedure begin TEvexInstructionEncoder.EncodeForm(I, O, Opt); end);
      end;
  end;
end;

procedure TEvexEncodingTests.RejectsHalfVectorAddresses;
var
  I, J: Integer;
  O: TArray<TX86Operand>;
  Opt: TEvexOptions;
begin
  for I := 120 to 137 do
  begin
    if TEvexInstructionDb.Form(I)^.RmKind = ermRegister then Continue;
    Opt := Options(1, False, TEvexInstructionDb.Form(I)^.RmKind = ermBroadcast);
    for J := 0 to 2 do
    begin
      O := FormOperands(I);
      case J of
        0: O[1].Mem.Address := TX86Address.BaseDisp(TX86RegisterRef.Gp(16, xrw64));
        1: O[1].Mem.Address := TX86Address.BaseIndex(TX86RegisterRef.Gp(0, xrw64), TX86RegisterRef.Gp(16, xrw64));
        2: O[1].Mem.Address := TX86Address.BaseIndex(TX86RegisterRef.Gp(0, xrw64), TX86RegisterRef.Vec(1, xrw256));
      end;
      ExpectEvexError(procedure begin TEvexInstructionEncoder.EncodeForm(I, O, Opt); end);
    end;
  end;
end;

procedure TEvexEncodingTests.RejectsNewFormsMaskAndBroadcast;
var
  I, J: Integer;
  O: TArray<TX86Operand>;
  Opt: TEvexOptions;
begin
  for I := 84 to 137 do
    for J := 0 to 2 do
    begin
      O := FormOperands(I);
      Opt := Options(1, False, TEvexInstructionDb.Form(I)^.RmKind = ermBroadcast);
      case J of
        0: Opt.MaskID := 8;
        1: begin Opt.MaskID := 0; Opt.Zeroing := True; end;
        2: Opt.Broadcast := not Opt.Broadcast;
      end;
      ExpectEvexError(procedure begin TEvexInstructionEncoder.EncodeForm(I, O, Opt); end);
    end;
end;

procedure TEvexEncodingTests.SaeDescriptorMetadata;
var
  E: TDbEncodingInfo;
begin
  E := TDbEncodingInfo.Evex(dbom1, mpNone, dbw0, dbvl512, -1, 2, 0, DB_EF_EVEX_MASK or DB_EF_EVEX_B or DB_EF_EVEX_SAE);
  E.Validate(3);
  Assert.IsTrue(E.HasFlag(DB_EF_EVEX_SAE));
  Assert.IsFalse(E.HasFlag(DB_EF_EVEX_RC));
  Assert.AreEqual(Cardinal(0), Cardinal(E.Flags and DB_EF_EVEX_RC_MASK));
  Assert.AreEqual(Integer(Ord(dbvl512)), Integer(Ord(E.VectorLength)));
end;

procedure TEvexEncodingTests.RejectsInvalidSaeMetadata;
var
  E: TDbEncodingInfo;
  I: Integer;
begin
  for I := 0 to 9 do
  begin
    E := TDbEncodingInfo.Evex(dbom1, mpNone, dbw0, dbvl512, -1, 2, 0, DB_EF_EVEX_MASK or DB_EF_EVEX_B or DB_EF_EVEX_SAE);
    case I of
      0: E.Flags := E.Flags and not DB_EF_EVEX_B;
      1: E.Flags := E.Flags or DB_EF_EVEX_RC;
      2: E.Flags := E.Flags or (Cardinal(1) shl DB_EF_EVEX_RC_SHIFT);
      3: E.Flags := E.Flags or DB_EF_APX_LEGACY;
      4: E.Flags := E.Flags or DB_EF_APX_VEX;
      5: E.VectorLength := dbvl128;
      6: E.VectorLength := dbvl256;
      7: E.Family := dbefLegacy;
      8: E.Family := dbefVex;
      9: E.Flags := E.Flags or $1000;
    end;
    ExpectMetadataError(procedure begin E.Validate(3); end);
  end;
end;

procedure TEvexEncodingTests.RejectsInvalidSaePrefix;
var
  C: TX86EvexControl;
  P: TX86PrefixOperands;
  I: Integer;
begin
  for I := 0 to 8 do
  begin
    C := TX86EvexControl.Vector(xom1, xmpNone, False, xel512, False, True, 1);
    P := TX86PrefixOperands.RegReg(TX86RegisterRef.Vec(1, xrw512), TX86RegisterRef.Vec(3, xrw256));
    case I of
      0: C.BroadcastOrRounding := False;
      1: C.VectorLength := xel128;
      2: C.VectorLength := xel256;
      3: C := TX86EvexControl.ApxLegacy(xmpNone, False, False, False);
      4: C := TX86EvexControl.ApxVex(xom1, xmpNone, False, False, False);
      5: P.RmField := TX86RegisterRef.Gp(3, xrw64);
      6: P.HasRm := False;
      7: begin P.HasRm := False; P.HasAddress := True; end;
      8: P.RmField.ID := 32;
    end;
    ExpectPrefixError(procedure begin TX86PrefixEncoder.Evex(C, P, xerNone, True); end);
  end;
  C := TX86EvexControl.Vector(xom1, xmpNone, False, xel512, False, True, 1);
  P := TX86PrefixOperands.RegReg(TX86RegisterRef.Vec(1, xrw512), TX86RegisterRef.Vec(3, xrw512));
  ExpectPrefixError(procedure begin TX86PrefixEncoder.Evex(C, P, xerNearest, True); end);
end;

procedure TEvexEncodingTests.SaePrefixCanonicalLength;
var
  C: TX86EvexControl;
  P: TX86PrefixOperands;
  Encoded: TX86PrefixEncoding;
begin
  C := TX86EvexControl.Vector(xom1, xmpNone, False, xel512, False, True, 1);
  P := TX86PrefixOperands.RegReg(TX86RegisterRef.Vec(1, xrw512), TX86RegisterRef.Vec(3, xrw256));
  Encoded := TX86PrefixEncoder.Evex(C, P, xerNone, True);
  Assert.AreEqual(Byte($19), Byte(Encoded.Byte3));
  Assert.AreEqual(Integer(Ord(xel512)), Integer(Ord(C.VectorLength)));
  Assert.AreEqual(Integer(Ord(xrw256)), Integer(Ord(P.RmField.Width)));
  Encoded := TX86PrefixEncoder.Evex(C, P);
  Assert.AreEqual(Byte($59), Byte(Encoded.Byte3));
end;

procedure TEvexEncodingTests.SaeApiDefaultsUnchanged;
var
  I, Selected: Integer;
  O: TArray<TX86Operand>;
  Opt: TEvexOptions;
  Name: string;
  A, B: TBytes;
begin
  for I := 0 to TEvexInstructionDb.FormCount - 1 do
  begin
    O := FormOperands(I);
    Opt := Options(1, False, TEvexInstructionDb.Form(I)^.RmKind = ermBroadcast);
    if TEvexInstructionDb.Form(I)^.Layout in [eolKrm, eolM2v] then Opt.MaskID := 0;
    Name := TEvexInstructionDb.MnemonicName(TEvexInstructionDb.Form(I)^.MnemonicIndex);
    Selected := TEvexInstructionEncoder.SelectForm(Name, O, Opt);
    Assert.AreEqual(Selected, TEvexInstructionEncoder.SelectForm(Name, O, Opt, erNone, False));
    if Selected < 0 then
    begin
      ExpectEvexError(procedure begin TEvexInstructionEncoder.Encode(Name, O, Opt); end);
      ExpectEvexError(procedure begin TEvexInstructionEncoder.Encode(Name, O, Opt, erNone, False); end);
      A := TEvexInstructionEncoder.EncodeForm(I, O, Opt);
      B := TEvexInstructionEncoder.Encode(Name, O, Opt, erNone, False, FormLengthHint(I));
    end
    else
    begin
      Assert.AreEqual(I, Selected, IntToStr(I));
      A := TEvexInstructionEncoder.Encode(Name, O, Opt);
      B := TEvexInstructionEncoder.Encode(Name, O, Opt, erNone, False);
    end;
    CheckBytes(A, B);
    if (Selected < 0) or (TEvexInstructionDb.Form(I)^.RmKind <> ermRegister) then Continue;
    A := TEvexInstructionEncoder.Encode(Name, O);
    B := TEvexInstructionEncoder.Encode(Name, O, Options(0, False, False), erNone, False);
    CheckBytes(A, B);
  end;
end;

procedure TEvexEncodingTests.RejectsHalfVectorCrossForm;
var
  O: TArray<TX86Operand>;
begin
  O := FormOperands(126);
  ExpectEvexError(procedure begin TEvexInstructionEncoder.EncodeForm(120, O, Options(1, False, False)); end);
  ExpectEvexError(procedure begin TEvexInstructionEncoder.EncodeForm(123, O, Options(1, False, False)); end);
  ExpectEvexError(procedure begin TEvexInstructionEncoder.EncodeForm(127, O, Options(1, False, False)); end);
  ExpectEvexError(procedure begin TEvexInstructionEncoder.EncodeForm(135, O, Options(1, False, False), erNone, True); end);
  O := FormOperands(121);
  ExpectEvexError(procedure begin TEvexInstructionEncoder.EncodeForm(122, O, Options(1, False, True)); end);
end;

function TEvexEncodingTests.CompleteCpuStatus: TCpuAvx512Status;
begin
  Result := Default(TCpuAvx512Status);
  Result.Avx.CpuXsave := True;
  Result.Avx.OsXsave := True;
  Result.Avx.CpuAvx := True;
  Result.Avx.Xcr0 := $E7;
  Result.Avx.XmmState := True;
  Result.Avx.YmmState := True;
  Result.CpuAvx512F := True;
  Result.CpuAvx512VL := True;
  Result.CpuAvx512DQ := True;
  Result.CpuAvx512BW := True;
  Result.CpuAvx512VBMI := True;
  Result.CpuAvx512VBMI2 := True;
  Result.XStateApiAvailable := True;
  Result.EnabledXStateFeatures := $E7;
end;

procedure TEvexEncodingTests.CpuGateExtensionRequirements;
var
  S: TCpuAvx512Status;
begin
  S := CompleteCpuStatus;
  Assert.IsFalse(TEvexCpuFeatures.Supports([], S));
  Assert.IsFalse(TEvexCpuFeatures.Supports([]));
  Assert.IsTrue(TEvexCpuFeatures.Supports([eeAVX512F], S));
  Assert.IsTrue(TEvexCpuFeatures.Supports([eeAVX512VL], S));
  Assert.IsTrue(TEvexCpuFeatures.Supports([eeAVX512DQ], S));
  Assert.IsTrue(TEvexCpuFeatures.Supports([eeAVX512BW], S));
  Assert.IsTrue(TEvexCpuFeatures.Supports([eeAVX512F, eeAVX512VL], S));
  Assert.IsTrue(TEvexCpuFeatures.Supports([eeAVX512DQ, eeAVX512VL], S));
  S.CpuAvx512VL := False;
  Assert.IsTrue(TEvexCpuFeatures.Supports([eeAVX512F], S));
  Assert.IsFalse(TEvexCpuFeatures.Supports([eeAVX512VL], S));
  Assert.IsTrue(TEvexCpuFeatures.Supports([eeAVX512DQ], S));
  Assert.IsFalse(TEvexCpuFeatures.Supports([eeAVX512DQ, eeAVX512VL], S));
  S.CpuAvx512F := False;
  S.CpuAvx512VL := True;
  Assert.IsFalse(TEvexCpuFeatures.Supports([eeAVX512F], S));
  Assert.IsFalse(TEvexCpuFeatures.Supports([eeAVX512VL], S));
  Assert.IsFalse(TEvexCpuFeatures.Supports([eeAVX512DQ], S));
  Assert.IsFalse(TEvexCpuFeatures.Supports([eeAVX512BW], S));
end;

procedure TEvexEncodingTests.CpuGateAllFormRequirements;
var
  S: TCpuAvx512Status;
  I: Integer;
  F: PEvexDbForm;
begin
  for I := 0 to TEvexInstructionDb.FormCount - 1 do
  begin
    F := TEvexInstructionDb.Form(I);
    S := CompleteCpuStatus;
    Assert.IsTrue(TEvexCpuFeatures.SupportsForm(I, S), IntToStr(I));
    S.CpuAvx512VL := False;
    Assert.IsTrue(TEvexCpuFeatures.SupportsForm(I, S) = (F^.VectorLength = dbvl512), IntToStr(I));
    S := CompleteCpuStatus;
    S.CpuAvx512DQ := False;
    Assert.IsTrue(TEvexCpuFeatures.SupportsForm(I, S) = (F^.Extension <> eeAVX512DQ), IntToStr(I));
    S := CompleteCpuStatus;
    S.CpuAvx512BW := False;
    Assert.IsTrue(TEvexCpuFeatures.SupportsForm(I, S) = (F^.Extension <> eeAVX512BW), IntToStr(I));
    S := CompleteCpuStatus;
    S.CpuAvx512VBMI := False;
    Assert.IsTrue(TEvexCpuFeatures.SupportsForm(I, S) = (F^.Extension <> eeAVX512VBMI), IntToStr(I));
    S := CompleteCpuStatus;
    S.CpuAvx512VBMI2 := False;
    Assert.IsTrue(TEvexCpuFeatures.SupportsForm(I, S) = (F^.Extension <> eeAVX512VBMI2), IntToStr(I));
    S := CompleteCpuStatus;
    S.CpuAvx512F := False;
    Assert.IsFalse(TEvexCpuFeatures.SupportsForm(I, S), IntToStr(I));
  end;
end;

procedure TEvexEncodingTests.CpuGateUsesEncodedVsibWidth;
var
  S: TCpuAvx512Status;
  I, Count: Integer;
  F: PEvexDbForm;
begin
  S := CompleteCpuStatus;
  S.CpuAvx512VL := False;
  Count := 0;
  for I := 0 to TEvexInstructionDb.FormCount - 1 do
  begin
    F := TEvexInstructionDb.Form(I);
    if (F^.RmKind = ermVsib) and (F^.VectorLength = dbvl512) and (F^.RegisterLength = dbvl256) then
    begin
      Inc(Count);
      Assert.IsTrue(TEvexCpuFeatures.SupportsForm(I, S), IntToStr(I));
    end;
  end;
  Assert.AreEqual(Integer(4), Integer(Count));
end;

procedure TEvexEncodingTests.CpuGateRejectsMissingStateForAllForms;
const
  Bits: array[0..4] of Integer = (1, 2, 5, 6, 7);
var
  S: TCpuAvx512Status;
  I, J: Integer;
begin
  for I := 0 to TEvexInstructionDb.FormCount - 1 do
  begin
    S := Default(TCpuAvx512Status);
    Assert.IsFalse(TEvexCpuFeatures.SupportsForm(I, S));
    S := CompleteCpuStatus;
    S.XStateApiAvailable := False;
    Assert.IsFalse(TEvexCpuFeatures.SupportsForm(I, S));
    for J := Low(Bits) to High(Bits) do
    begin
      S := CompleteCpuStatus;
      S.Avx.Xcr0 := S.Avx.Xcr0 and not (UInt64(1) shl Bits[J]);
      Assert.IsFalse(TEvexCpuFeatures.SupportsForm(I, S), Format('form=%d XCR0 bit=%d', [I, Bits[J]]));
      S := CompleteCpuStatus;
      S.EnabledXStateFeatures := S.EnabledXStateFeatures and not (UInt64(1) shl Bits[J]);
      Assert.IsFalse(TEvexCpuFeatures.SupportsForm(I, S), Format('form=%d Windows bit=%d', [I, Bits[J]]));
    end;
  end;
end;

procedure TEvexEncodingTests.CpuGateRejectsInvalidFormIndices;
var
  S: TCpuAvx512Status;
  I, Index: Integer;
  Raised: Boolean;
begin
  S := Default(TCpuAvx512Status);
  for I := 0 to 2 do
  begin
    case I of
      0: Index := -1;
      1: Index := TEvexInstructionDb.FormCount;
    else
      Index := High(Integer);
    end;
    Raised := False;
    try
      TEvexCpuFeatures.SupportsForm(Index, S);
    except
      on EArgumentOutOfRangeException do Raised := True;
    end;
    Assert.IsTrue(Raised, IntToStr(Index));
    Raised := False;
    try
      TEvexCpuFeatures.SupportsForm(Index);
    except
      on EArgumentOutOfRangeException do Raised := True;
    end;
    Assert.IsTrue(Raised, IntToStr(Index));
  end;
end;

procedure TEvexEncodingTests.CpuGateHostMatchesCentralModel;
var
  S: TCpuAvx512Status;
  I: Integer;
  Expected: Boolean;
begin
  S := TCpuFeatures.QueryAvx512;
  Assert.IsTrue(TEvexCpuFeatures.Supports([eeAVX512F]) = TCpuFeatures.Supports(cfAVX512F));
  Assert.IsTrue(TEvexCpuFeatures.Supports([eeAVX512VL]) = TCpuFeatures.Supports(cfAVX512VL));
  Assert.IsTrue(TEvexCpuFeatures.Supports([eeAVX512DQ]) = TCpuFeatures.Supports(cfAVX512DQ));
  Assert.IsTrue(TEvexCpuFeatures.Supports([eeAVX512BW]) = TCpuFeatures.Supports(cfAVX512BW));
  for I := 0 to TEvexInstructionDb.FormCount - 1 do
  begin
    Expected := S.Avx512FUsable;
    if TEvexInstructionDb.Form(I)^.Extension = eeAVX512DQ then Expected := Expected and S.Avx512DQUsable;
    if TEvexInstructionDb.Form(I)^.Extension = eeAVX512BW then Expected := Expected and S.Avx512BWUsable;
    if TEvexInstructionDb.Form(I)^.RequiresVL then Expected := Expected and S.Avx512VLUsable;
    Assert.IsTrue(TEvexCpuFeatures.SupportsForm(I) = Expected, IntToStr(I));
    Assert.IsTrue(TEvexCpuFeatures.SupportsForm(I, S) = Expected, IntToStr(I));
  end;
end;

procedure TEvexEncodingTests.CpuGateSnapshotsAreIndependent;
var
  Available, Unavailable: TCpuAvx512Status;
  I: Integer;
begin
  Available := CompleteCpuStatus;
  Unavailable := Available;
  Unavailable.EnabledXStateFeatures := $7;
  for I := 0 to TEvexInstructionDb.FormCount - 1 do
  begin
    Assert.IsTrue(TEvexCpuFeatures.SupportsForm(I, Available));
    Assert.IsFalse(TEvexCpuFeatures.SupportsForm(I, Unavailable));
    Assert.IsTrue(TEvexCpuFeatures.SupportsForm(I, Available));
  end;
end;

procedure TEvexEncodingTests.CpuGateLeavesOfflineEncodingAvailable;
var
  S: TCpuAvx512Status;
  I: Integer;
  O: TArray<TX86Operand>;
  Bytes: TBytes;
  Opt: TEvexOptions;
begin
  S := Default(TCpuAvx512Status);
  for I := 0 to TEvexInstructionDb.FormCount - 1 do
  begin
    Assert.IsFalse(TEvexCpuFeatures.SupportsForm(I, S));
    O := FormOperands(I);
    Opt := Options(1, False, TEvexInstructionDb.Form(I)^.RmKind = ermBroadcast);
    if TEvexInstructionDb.Form(I)^.Layout in [eolKrm, eolM2v] then Opt.MaskID := 0;
    Bytes := TEvexInstructionEncoder.EncodeForm(I, O, Opt);
    Assert.IsTrue(Length(Bytes) > 0, IntToStr(I));
  end;
end;

procedure TEvexEncodingTests.MoveMaskedFormBytes;
begin
  CheckBytes([$62, $81, $7C, $8F, $28, $CF], TEvexInstructionEncoder.Encode('vmovaps', [Xmm(17), Xmm(31)], Options(7, True, False)));
  CheckBytes([$62, $C1, $7C, $8F, $28, $4D, $04], TEvexInstructionEncoder.Encode('vmovaps', [Xmm(17), Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms128)], Options(7, True, False)));
  CheckBytes([$62, $41, $7C, $0F, $29, $7D, $04], TEvexInstructionEncoder.Encode('vmovaps', [Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms128), Xmm(31)], Options(7, False, False)));
  CheckBytes([$62, $81, $7C, $AF, $28, $CF], TEvexInstructionEncoder.Encode('vmovaps', [Ymm(17), Ymm(31)], Options(7, True, False)));
  CheckBytes([$62, $C1, $7C, $AF, $28, $4D, $02], TEvexInstructionEncoder.Encode('vmovaps', [Ymm(17), Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms256)], Options(7, True, False)));
  CheckBytes([$62, $41, $7C, $2F, $29, $7D, $02], TEvexInstructionEncoder.Encode('vmovaps', [Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms256), Ymm(31)], Options(7, False, False)));
  CheckBytes([$62, $81, $7C, $CF, $28, $CF], TEvexInstructionEncoder.Encode('vmovaps', [Zmm(17), Zmm(31)], Options(7, True, False)));
  CheckBytes([$62, $C1, $7C, $CF, $28, $4D, $01], TEvexInstructionEncoder.Encode('vmovaps', [Zmm(17), Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms512)], Options(7, True, False)));
  CheckBytes([$62, $41, $7C, $4F, $29, $7D, $01], TEvexInstructionEncoder.Encode('vmovaps', [Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms512), Zmm(31)], Options(7, False, False)));
  CheckBytes([$62, $81, $FD, $8F, $28, $CF], TEvexInstructionEncoder.Encode('vmovapd', [Xmm(17), Xmm(31)], Options(7, True, False)));
  CheckBytes([$62, $C1, $FD, $8F, $28, $4D, $04], TEvexInstructionEncoder.Encode('vmovapd', [Xmm(17), Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms128)], Options(7, True, False)));
  CheckBytes([$62, $41, $FD, $0F, $29, $7D, $04], TEvexInstructionEncoder.Encode('vmovapd', [Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms128), Xmm(31)], Options(7, False, False)));
  CheckBytes([$62, $81, $FD, $AF, $28, $CF], TEvexInstructionEncoder.Encode('vmovapd', [Ymm(17), Ymm(31)], Options(7, True, False)));
  CheckBytes([$62, $C1, $FD, $AF, $28, $4D, $02], TEvexInstructionEncoder.Encode('vmovapd', [Ymm(17), Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms256)], Options(7, True, False)));
  CheckBytes([$62, $41, $FD, $2F, $29, $7D, $02], TEvexInstructionEncoder.Encode('vmovapd', [Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms256), Ymm(31)], Options(7, False, False)));
  CheckBytes([$62, $81, $FD, $CF, $28, $CF], TEvexInstructionEncoder.Encode('vmovapd', [Zmm(17), Zmm(31)], Options(7, True, False)));
  CheckBytes([$62, $C1, $FD, $CF, $28, $4D, $01], TEvexInstructionEncoder.Encode('vmovapd', [Zmm(17), Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms512)], Options(7, True, False)));
  CheckBytes([$62, $41, $FD, $4F, $29, $7D, $01], TEvexInstructionEncoder.Encode('vmovapd', [Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms512), Zmm(31)], Options(7, False, False)));
  CheckBytes([$62, $81, $7C, $8F, $10, $CF], TEvexInstructionEncoder.Encode('vmovups', [Xmm(17), Xmm(31)], Options(7, True, False)));
  CheckBytes([$62, $C1, $7C, $8F, $10, $4D, $04], TEvexInstructionEncoder.Encode('vmovups', [Xmm(17), Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms128)], Options(7, True, False)));
  CheckBytes([$62, $41, $7C, $0F, $11, $7D, $04], TEvexInstructionEncoder.Encode('vmovups', [Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms128), Xmm(31)], Options(7, False, False)));
  CheckBytes([$62, $81, $7C, $AF, $10, $CF], TEvexInstructionEncoder.Encode('vmovups', [Ymm(17), Ymm(31)], Options(7, True, False)));
  CheckBytes([$62, $C1, $7C, $AF, $10, $4D, $02], TEvexInstructionEncoder.Encode('vmovups', [Ymm(17), Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms256)], Options(7, True, False)));
  CheckBytes([$62, $41, $7C, $2F, $11, $7D, $02], TEvexInstructionEncoder.Encode('vmovups', [Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms256), Ymm(31)], Options(7, False, False)));
  CheckBytes([$62, $81, $7C, $CF, $10, $CF], TEvexInstructionEncoder.Encode('vmovups', [Zmm(17), Zmm(31)], Options(7, True, False)));
  CheckBytes([$62, $C1, $7C, $CF, $10, $4D, $01], TEvexInstructionEncoder.Encode('vmovups', [Zmm(17), Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms512)], Options(7, True, False)));
  CheckBytes([$62, $41, $7C, $4F, $11, $7D, $01], TEvexInstructionEncoder.Encode('vmovups', [Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms512), Zmm(31)], Options(7, False, False)));
  CheckBytes([$62, $81, $FD, $8F, $10, $CF], TEvexInstructionEncoder.Encode('vmovupd', [Xmm(17), Xmm(31)], Options(7, True, False)));
  CheckBytes([$62, $C1, $FD, $8F, $10, $4D, $04], TEvexInstructionEncoder.Encode('vmovupd', [Xmm(17), Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms128)], Options(7, True, False)));
  CheckBytes([$62, $41, $FD, $0F, $11, $7D, $04], TEvexInstructionEncoder.Encode('vmovupd', [Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms128), Xmm(31)], Options(7, False, False)));
  CheckBytes([$62, $81, $FD, $AF, $10, $CF], TEvexInstructionEncoder.Encode('vmovupd', [Ymm(17), Ymm(31)], Options(7, True, False)));
  CheckBytes([$62, $C1, $FD, $AF, $10, $4D, $02], TEvexInstructionEncoder.Encode('vmovupd', [Ymm(17), Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms256)], Options(7, True, False)));
  CheckBytes([$62, $41, $FD, $2F, $11, $7D, $02], TEvexInstructionEncoder.Encode('vmovupd', [Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms256), Ymm(31)], Options(7, False, False)));
  CheckBytes([$62, $81, $FD, $CF, $10, $CF], TEvexInstructionEncoder.Encode('vmovupd', [Zmm(17), Zmm(31)], Options(7, True, False)));
  CheckBytes([$62, $C1, $FD, $CF, $10, $4D, $01], TEvexInstructionEncoder.Encode('vmovupd', [Zmm(17), Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms512)], Options(7, True, False)));
  CheckBytes([$62, $41, $FD, $4F, $11, $7D, $01], TEvexInstructionEncoder.Encode('vmovupd', [Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms512), Zmm(31)], Options(7, False, False)));
  CheckBytes([$62, $81, $7D, $8F, $6F, $CF], TEvexInstructionEncoder.Encode('vmovdqa32', [Xmm(17), Xmm(31)], Options(7, True, False)));
  CheckBytes([$62, $C1, $7D, $8F, $6F, $4D, $04], TEvexInstructionEncoder.Encode('vmovdqa32', [Xmm(17), Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms128)], Options(7, True, False)));
  CheckBytes([$62, $41, $7D, $0F, $7F, $7D, $04], TEvexInstructionEncoder.Encode('vmovdqa32', [Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms128), Xmm(31)], Options(7, False, False)));
  CheckBytes([$62, $81, $7D, $AF, $6F, $CF], TEvexInstructionEncoder.Encode('vmovdqa32', [Ymm(17), Ymm(31)], Options(7, True, False)));
  CheckBytes([$62, $C1, $7D, $AF, $6F, $4D, $02], TEvexInstructionEncoder.Encode('vmovdqa32', [Ymm(17), Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms256)], Options(7, True, False)));
  CheckBytes([$62, $41, $7D, $2F, $7F, $7D, $02], TEvexInstructionEncoder.Encode('vmovdqa32', [Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms256), Ymm(31)], Options(7, False, False)));
  CheckBytes([$62, $81, $7D, $CF, $6F, $CF], TEvexInstructionEncoder.Encode('vmovdqa32', [Zmm(17), Zmm(31)], Options(7, True, False)));
  CheckBytes([$62, $C1, $7D, $CF, $6F, $4D, $01], TEvexInstructionEncoder.Encode('vmovdqa32', [Zmm(17), Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms512)], Options(7, True, False)));
  CheckBytes([$62, $41, $7D, $4F, $7F, $7D, $01], TEvexInstructionEncoder.Encode('vmovdqa32', [Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms512), Zmm(31)], Options(7, False, False)));
  CheckBytes([$62, $81, $FD, $8F, $6F, $CF], TEvexInstructionEncoder.Encode('vmovdqa64', [Xmm(17), Xmm(31)], Options(7, True, False)));
  CheckBytes([$62, $C1, $FD, $8F, $6F, $4D, $04], TEvexInstructionEncoder.Encode('vmovdqa64', [Xmm(17), Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms128)], Options(7, True, False)));
  CheckBytes([$62, $41, $FD, $0F, $7F, $7D, $04], TEvexInstructionEncoder.Encode('vmovdqa64', [Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms128), Xmm(31)], Options(7, False, False)));
  CheckBytes([$62, $81, $FD, $AF, $6F, $CF], TEvexInstructionEncoder.Encode('vmovdqa64', [Ymm(17), Ymm(31)], Options(7, True, False)));
  CheckBytes([$62, $C1, $FD, $AF, $6F, $4D, $02], TEvexInstructionEncoder.Encode('vmovdqa64', [Ymm(17), Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms256)], Options(7, True, False)));
  CheckBytes([$62, $41, $FD, $2F, $7F, $7D, $02], TEvexInstructionEncoder.Encode('vmovdqa64', [Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms256), Ymm(31)], Options(7, False, False)));
  CheckBytes([$62, $81, $FD, $CF, $6F, $CF], TEvexInstructionEncoder.Encode('vmovdqa64', [Zmm(17), Zmm(31)], Options(7, True, False)));
  CheckBytes([$62, $C1, $FD, $CF, $6F, $4D, $01], TEvexInstructionEncoder.Encode('vmovdqa64', [Zmm(17), Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms512)], Options(7, True, False)));
  CheckBytes([$62, $41, $FD, $4F, $7F, $7D, $01], TEvexInstructionEncoder.Encode('vmovdqa64', [Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms512), Zmm(31)], Options(7, False, False)));
  CheckBytes([$62, $81, $7E, $8F, $6F, $CF], TEvexInstructionEncoder.Encode('vmovdqu32', [Xmm(17), Xmm(31)], Options(7, True, False)));
  CheckBytes([$62, $C1, $7E, $8F, $6F, $4D, $04], TEvexInstructionEncoder.Encode('vmovdqu32', [Xmm(17), Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms128)], Options(7, True, False)));
  CheckBytes([$62, $41, $7E, $0F, $7F, $7D, $04], TEvexInstructionEncoder.Encode('vmovdqu32', [Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms128), Xmm(31)], Options(7, False, False)));
  CheckBytes([$62, $81, $7E, $AF, $6F, $CF], TEvexInstructionEncoder.Encode('vmovdqu32', [Ymm(17), Ymm(31)], Options(7, True, False)));
  CheckBytes([$62, $C1, $7E, $AF, $6F, $4D, $02], TEvexInstructionEncoder.Encode('vmovdqu32', [Ymm(17), Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms256)], Options(7, True, False)));
  CheckBytes([$62, $41, $7E, $2F, $7F, $7D, $02], TEvexInstructionEncoder.Encode('vmovdqu32', [Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms256), Ymm(31)], Options(7, False, False)));
  CheckBytes([$62, $81, $7E, $CF, $6F, $CF], TEvexInstructionEncoder.Encode('vmovdqu32', [Zmm(17), Zmm(31)], Options(7, True, False)));
  CheckBytes([$62, $C1, $7E, $CF, $6F, $4D, $01], TEvexInstructionEncoder.Encode('vmovdqu32', [Zmm(17), Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms512)], Options(7, True, False)));
  CheckBytes([$62, $41, $7E, $4F, $7F, $7D, $01], TEvexInstructionEncoder.Encode('vmovdqu32', [Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms512), Zmm(31)], Options(7, False, False)));
  CheckBytes([$62, $81, $FE, $8F, $6F, $CF], TEvexInstructionEncoder.Encode('vmovdqu64', [Xmm(17), Xmm(31)], Options(7, True, False)));
  CheckBytes([$62, $C1, $FE, $8F, $6F, $4D, $04], TEvexInstructionEncoder.Encode('vmovdqu64', [Xmm(17), Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms128)], Options(7, True, False)));
  CheckBytes([$62, $41, $FE, $0F, $7F, $7D, $04], TEvexInstructionEncoder.Encode('vmovdqu64', [Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms128), Xmm(31)], Options(7, False, False)));
  CheckBytes([$62, $81, $FE, $AF, $6F, $CF], TEvexInstructionEncoder.Encode('vmovdqu64', [Ymm(17), Ymm(31)], Options(7, True, False)));
  CheckBytes([$62, $C1, $FE, $AF, $6F, $4D, $02], TEvexInstructionEncoder.Encode('vmovdqu64', [Ymm(17), Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms256)], Options(7, True, False)));
  CheckBytes([$62, $41, $FE, $2F, $7F, $7D, $02], TEvexInstructionEncoder.Encode('vmovdqu64', [Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms256), Ymm(31)], Options(7, False, False)));
  CheckBytes([$62, $81, $FE, $CF, $6F, $CF], TEvexInstructionEncoder.Encode('vmovdqu64', [Zmm(17), Zmm(31)], Options(7, True, False)));
  CheckBytes([$62, $C1, $FE, $CF, $6F, $4D, $01], TEvexInstructionEncoder.Encode('vmovdqu64', [Zmm(17), Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms512)], Options(7, True, False)));
  CheckBytes([$62, $41, $FE, $4F, $7F, $7D, $01], TEvexInstructionEncoder.Encode('vmovdqu64', [Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms512), Zmm(31)], Options(7, False, False)));
end;

procedure TEvexEncodingTests.MoveUnmaskedFormBytes;
begin
  CheckBytes([$62, $F1, $7C, $08, $28, $C1], TEvexInstructionEncoder.Encode('vmovaps', [Xmm(0), Xmm(1)], Options(0, False, False)));
  CheckBytes([$62, $D1, $7C, $08, $28, $45, $04], TEvexInstructionEncoder.Encode('vmovaps', [Xmm(0), Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms128)], Options(0, False, False)));
  CheckBytes([$62, $D1, $7C, $08, $29, $4D, $04], TEvexInstructionEncoder.Encode('vmovaps', [Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms128), Xmm(1)], Options(0, False, False)));
  CheckBytes([$62, $F1, $7C, $28, $28, $C1], TEvexInstructionEncoder.Encode('vmovaps', [Ymm(0), Ymm(1)], Options(0, False, False)));
  CheckBytes([$62, $D1, $7C, $28, $28, $45, $02], TEvexInstructionEncoder.Encode('vmovaps', [Ymm(0), Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms256)], Options(0, False, False)));
  CheckBytes([$62, $D1, $7C, $28, $29, $4D, $02], TEvexInstructionEncoder.Encode('vmovaps', [Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms256), Ymm(1)], Options(0, False, False)));
  CheckBytes([$62, $F1, $7C, $48, $28, $C1], TEvexInstructionEncoder.Encode('vmovaps', [Zmm(0), Zmm(1)], Options(0, False, False)));
  CheckBytes([$62, $D1, $7C, $48, $28, $45, $01], TEvexInstructionEncoder.Encode('vmovaps', [Zmm(0), Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms512)], Options(0, False, False)));
  CheckBytes([$62, $D1, $7C, $48, $29, $4D, $01], TEvexInstructionEncoder.Encode('vmovaps', [Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms512), Zmm(1)], Options(0, False, False)));
  CheckBytes([$62, $F1, $FD, $08, $28, $C1], TEvexInstructionEncoder.Encode('vmovapd', [Xmm(0), Xmm(1)], Options(0, False, False)));
  CheckBytes([$62, $D1, $FD, $08, $28, $45, $04], TEvexInstructionEncoder.Encode('vmovapd', [Xmm(0), Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms128)], Options(0, False, False)));
  CheckBytes([$62, $D1, $FD, $08, $29, $4D, $04], TEvexInstructionEncoder.Encode('vmovapd', [Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms128), Xmm(1)], Options(0, False, False)));
  CheckBytes([$62, $F1, $FD, $28, $28, $C1], TEvexInstructionEncoder.Encode('vmovapd', [Ymm(0), Ymm(1)], Options(0, False, False)));
  CheckBytes([$62, $D1, $FD, $28, $28, $45, $02], TEvexInstructionEncoder.Encode('vmovapd', [Ymm(0), Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms256)], Options(0, False, False)));
  CheckBytes([$62, $D1, $FD, $28, $29, $4D, $02], TEvexInstructionEncoder.Encode('vmovapd', [Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms256), Ymm(1)], Options(0, False, False)));
  CheckBytes([$62, $F1, $FD, $48, $28, $C1], TEvexInstructionEncoder.Encode('vmovapd', [Zmm(0), Zmm(1)], Options(0, False, False)));
  CheckBytes([$62, $D1, $FD, $48, $28, $45, $01], TEvexInstructionEncoder.Encode('vmovapd', [Zmm(0), Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms512)], Options(0, False, False)));
  CheckBytes([$62, $D1, $FD, $48, $29, $4D, $01], TEvexInstructionEncoder.Encode('vmovapd', [Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms512), Zmm(1)], Options(0, False, False)));
  CheckBytes([$62, $F1, $7C, $08, $10, $C1], TEvexInstructionEncoder.Encode('vmovups', [Xmm(0), Xmm(1)], Options(0, False, False)));
  CheckBytes([$62, $D1, $7C, $08, $10, $45, $04], TEvexInstructionEncoder.Encode('vmovups', [Xmm(0), Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms128)], Options(0, False, False)));
  CheckBytes([$62, $D1, $7C, $08, $11, $4D, $04], TEvexInstructionEncoder.Encode('vmovups', [Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms128), Xmm(1)], Options(0, False, False)));
  CheckBytes([$62, $F1, $7C, $28, $10, $C1], TEvexInstructionEncoder.Encode('vmovups', [Ymm(0), Ymm(1)], Options(0, False, False)));
  CheckBytes([$62, $D1, $7C, $28, $10, $45, $02], TEvexInstructionEncoder.Encode('vmovups', [Ymm(0), Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms256)], Options(0, False, False)));
  CheckBytes([$62, $D1, $7C, $28, $11, $4D, $02], TEvexInstructionEncoder.Encode('vmovups', [Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms256), Ymm(1)], Options(0, False, False)));
  CheckBytes([$62, $F1, $7C, $48, $10, $C1], TEvexInstructionEncoder.Encode('vmovups', [Zmm(0), Zmm(1)], Options(0, False, False)));
  CheckBytes([$62, $D1, $7C, $48, $10, $45, $01], TEvexInstructionEncoder.Encode('vmovups', [Zmm(0), Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms512)], Options(0, False, False)));
  CheckBytes([$62, $D1, $7C, $48, $11, $4D, $01], TEvexInstructionEncoder.Encode('vmovups', [Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms512), Zmm(1)], Options(0, False, False)));
  CheckBytes([$62, $F1, $FD, $08, $10, $C1], TEvexInstructionEncoder.Encode('vmovupd', [Xmm(0), Xmm(1)], Options(0, False, False)));
  CheckBytes([$62, $D1, $FD, $08, $10, $45, $04], TEvexInstructionEncoder.Encode('vmovupd', [Xmm(0), Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms128)], Options(0, False, False)));
  CheckBytes([$62, $D1, $FD, $08, $11, $4D, $04], TEvexInstructionEncoder.Encode('vmovupd', [Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms128), Xmm(1)], Options(0, False, False)));
  CheckBytes([$62, $F1, $FD, $28, $10, $C1], TEvexInstructionEncoder.Encode('vmovupd', [Ymm(0), Ymm(1)], Options(0, False, False)));
  CheckBytes([$62, $D1, $FD, $28, $10, $45, $02], TEvexInstructionEncoder.Encode('vmovupd', [Ymm(0), Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms256)], Options(0, False, False)));
  CheckBytes([$62, $D1, $FD, $28, $11, $4D, $02], TEvexInstructionEncoder.Encode('vmovupd', [Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms256), Ymm(1)], Options(0, False, False)));
  CheckBytes([$62, $F1, $FD, $48, $10, $C1], TEvexInstructionEncoder.Encode('vmovupd', [Zmm(0), Zmm(1)], Options(0, False, False)));
  CheckBytes([$62, $D1, $FD, $48, $10, $45, $01], TEvexInstructionEncoder.Encode('vmovupd', [Zmm(0), Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms512)], Options(0, False, False)));
  CheckBytes([$62, $D1, $FD, $48, $11, $4D, $01], TEvexInstructionEncoder.Encode('vmovupd', [Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms512), Zmm(1)], Options(0, False, False)));
  CheckBytes([$62, $F1, $7D, $08, $6F, $C1], TEvexInstructionEncoder.Encode('vmovdqa32', [Xmm(0), Xmm(1)], Options(0, False, False)));
  CheckBytes([$62, $D1, $7D, $08, $6F, $45, $04], TEvexInstructionEncoder.Encode('vmovdqa32', [Xmm(0), Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms128)], Options(0, False, False)));
  CheckBytes([$62, $D1, $7D, $08, $7F, $4D, $04], TEvexInstructionEncoder.Encode('vmovdqa32', [Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms128), Xmm(1)], Options(0, False, False)));
  CheckBytes([$62, $F1, $7D, $28, $6F, $C1], TEvexInstructionEncoder.Encode('vmovdqa32', [Ymm(0), Ymm(1)], Options(0, False, False)));
  CheckBytes([$62, $D1, $7D, $28, $6F, $45, $02], TEvexInstructionEncoder.Encode('vmovdqa32', [Ymm(0), Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms256)], Options(0, False, False)));
  CheckBytes([$62, $D1, $7D, $28, $7F, $4D, $02], TEvexInstructionEncoder.Encode('vmovdqa32', [Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms256), Ymm(1)], Options(0, False, False)));
  CheckBytes([$62, $F1, $7D, $48, $6F, $C1], TEvexInstructionEncoder.Encode('vmovdqa32', [Zmm(0), Zmm(1)], Options(0, False, False)));
  CheckBytes([$62, $D1, $7D, $48, $6F, $45, $01], TEvexInstructionEncoder.Encode('vmovdqa32', [Zmm(0), Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms512)], Options(0, False, False)));
  CheckBytes([$62, $D1, $7D, $48, $7F, $4D, $01], TEvexInstructionEncoder.Encode('vmovdqa32', [Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms512), Zmm(1)], Options(0, False, False)));
  CheckBytes([$62, $F1, $FD, $08, $6F, $C1], TEvexInstructionEncoder.Encode('vmovdqa64', [Xmm(0), Xmm(1)], Options(0, False, False)));
  CheckBytes([$62, $D1, $FD, $08, $6F, $45, $04], TEvexInstructionEncoder.Encode('vmovdqa64', [Xmm(0), Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms128)], Options(0, False, False)));
  CheckBytes([$62, $D1, $FD, $08, $7F, $4D, $04], TEvexInstructionEncoder.Encode('vmovdqa64', [Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms128), Xmm(1)], Options(0, False, False)));
  CheckBytes([$62, $F1, $FD, $28, $6F, $C1], TEvexInstructionEncoder.Encode('vmovdqa64', [Ymm(0), Ymm(1)], Options(0, False, False)));
  CheckBytes([$62, $D1, $FD, $28, $6F, $45, $02], TEvexInstructionEncoder.Encode('vmovdqa64', [Ymm(0), Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms256)], Options(0, False, False)));
  CheckBytes([$62, $D1, $FD, $28, $7F, $4D, $02], TEvexInstructionEncoder.Encode('vmovdqa64', [Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms256), Ymm(1)], Options(0, False, False)));
  CheckBytes([$62, $F1, $FD, $48, $6F, $C1], TEvexInstructionEncoder.Encode('vmovdqa64', [Zmm(0), Zmm(1)], Options(0, False, False)));
  CheckBytes([$62, $D1, $FD, $48, $6F, $45, $01], TEvexInstructionEncoder.Encode('vmovdqa64', [Zmm(0), Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms512)], Options(0, False, False)));
  CheckBytes([$62, $D1, $FD, $48, $7F, $4D, $01], TEvexInstructionEncoder.Encode('vmovdqa64', [Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms512), Zmm(1)], Options(0, False, False)));
  CheckBytes([$62, $F1, $7E, $08, $6F, $C1], TEvexInstructionEncoder.Encode('vmovdqu32', [Xmm(0), Xmm(1)], Options(0, False, False)));
  CheckBytes([$62, $D1, $7E, $08, $6F, $45, $04], TEvexInstructionEncoder.Encode('vmovdqu32', [Xmm(0), Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms128)], Options(0, False, False)));
  CheckBytes([$62, $D1, $7E, $08, $7F, $4D, $04], TEvexInstructionEncoder.Encode('vmovdqu32', [Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms128), Xmm(1)], Options(0, False, False)));
  CheckBytes([$62, $F1, $7E, $28, $6F, $C1], TEvexInstructionEncoder.Encode('vmovdqu32', [Ymm(0), Ymm(1)], Options(0, False, False)));
  CheckBytes([$62, $D1, $7E, $28, $6F, $45, $02], TEvexInstructionEncoder.Encode('vmovdqu32', [Ymm(0), Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms256)], Options(0, False, False)));
  CheckBytes([$62, $D1, $7E, $28, $7F, $4D, $02], TEvexInstructionEncoder.Encode('vmovdqu32', [Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms256), Ymm(1)], Options(0, False, False)));
  CheckBytes([$62, $F1, $7E, $48, $6F, $C1], TEvexInstructionEncoder.Encode('vmovdqu32', [Zmm(0), Zmm(1)], Options(0, False, False)));
  CheckBytes([$62, $D1, $7E, $48, $6F, $45, $01], TEvexInstructionEncoder.Encode('vmovdqu32', [Zmm(0), Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms512)], Options(0, False, False)));
  CheckBytes([$62, $D1, $7E, $48, $7F, $4D, $01], TEvexInstructionEncoder.Encode('vmovdqu32', [Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms512), Zmm(1)], Options(0, False, False)));
  CheckBytes([$62, $F1, $FE, $08, $6F, $C1], TEvexInstructionEncoder.Encode('vmovdqu64', [Xmm(0), Xmm(1)], Options(0, False, False)));
  CheckBytes([$62, $D1, $FE, $08, $6F, $45, $04], TEvexInstructionEncoder.Encode('vmovdqu64', [Xmm(0), Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms128)], Options(0, False, False)));
  CheckBytes([$62, $D1, $FE, $08, $7F, $4D, $04], TEvexInstructionEncoder.Encode('vmovdqu64', [Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms128), Xmm(1)], Options(0, False, False)));
  CheckBytes([$62, $F1, $FE, $28, $6F, $C1], TEvexInstructionEncoder.Encode('vmovdqu64', [Ymm(0), Ymm(1)], Options(0, False, False)));
  CheckBytes([$62, $D1, $FE, $28, $6F, $45, $02], TEvexInstructionEncoder.Encode('vmovdqu64', [Ymm(0), Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms256)], Options(0, False, False)));
  CheckBytes([$62, $D1, $FE, $28, $7F, $4D, $02], TEvexInstructionEncoder.Encode('vmovdqu64', [Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms256), Ymm(1)], Options(0, False, False)));
  CheckBytes([$62, $F1, $FE, $48, $6F, $C1], TEvexInstructionEncoder.Encode('vmovdqu64', [Zmm(0), Zmm(1)], Options(0, False, False)));
  CheckBytes([$62, $D1, $FE, $48, $6F, $45, $01], TEvexInstructionEncoder.Encode('vmovdqu64', [Zmm(0), Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms512)], Options(0, False, False)));
  CheckBytes([$62, $D1, $FE, $48, $7F, $4D, $01], TEvexInstructionEncoder.Encode('vmovdqu64', [Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms512), Zmm(1)], Options(0, False, False)));
end;

procedure TEvexEncodingTests.MoveFullMemBoundaryBytes;
begin
  CheckBytes([$62, $81, $7E, $0F, $6F, $4C, $E5, $80], TEvexInstructionEncoder.Encode('vmovdqu32', [Xmm(17), Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(13, xrw64), TX86RegisterRef.Gp(12, xrw64), xs8, -2048), xms128)], Options(7, False, False)));
  CheckBytes([$62, $81, $7E, $0F, $6F, $4C, $E5, $7F], TEvexInstructionEncoder.Encode('vmovdqu32', [Xmm(17), Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(13, xrw64), TX86RegisterRef.Gp(12, xrw64), xs8, 2032), xms128)], Options(7, False, False)));
  CheckBytes([$62, $81, $7E, $0F, $6F, $8C, $E5, $F0, $F7, $FF, $FF], TEvexInstructionEncoder.Encode('vmovdqu32', [Xmm(17), Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(13, xrw64), TX86RegisterRef.Gp(12, xrw64), xs8, -2064), xms128)], Options(7, False, False)));
  CheckBytes([$62, $81, $7E, $0F, $6F, $8C, $E5, $00, $08, $00, $00], TEvexInstructionEncoder.Encode('vmovdqu32', [Xmm(17), Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(13, xrw64), TX86RegisterRef.Gp(12, xrw64), xs8, 2048), xms128)], Options(7, False, False)));
  CheckBytes([$62, $81, $7E, $0F, $6F, $8C, $E5, $11, $00, $00, $00], TEvexInstructionEncoder.Encode('vmovdqu32', [Xmm(17), Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(13, xrw64), TX86RegisterRef.Gp(12, xrw64), xs8, 17), xms128)], Options(7, False, False)));
  CheckBytes([$62, $81, $7E, $0F, $6F, $8C, $E5, $EF, $FF, $FF, $FF], TEvexInstructionEncoder.Encode('vmovdqu32', [Xmm(17), Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(13, xrw64), TX86RegisterRef.Gp(12, xrw64), xs8, -17), xms128)], Options(7, False, False)));
  CheckBytes([$62, $81, $7E, $0F, $6F, $4C, $E5, $00], TEvexInstructionEncoder.Encode('vmovdqu32', [Xmm(17), Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(13, xrw64), TX86RegisterRef.Gp(12, xrw64), xs8, 0), xms128)], Options(7, False, False)));
  CheckBytes([$62, $01, $7E, $0F, $7F, $7C, $E5, $80], TEvexInstructionEncoder.Encode('vmovdqu32', [Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(13, xrw64), TX86RegisterRef.Gp(12, xrw64), xs8, -2048), xms128), Xmm(31)], Options(7, False, False)));
  CheckBytes([$62, $01, $7E, $0F, $7F, $7C, $E5, $7F], TEvexInstructionEncoder.Encode('vmovdqu32', [Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(13, xrw64), TX86RegisterRef.Gp(12, xrw64), xs8, 2032), xms128), Xmm(31)], Options(7, False, False)));
  CheckBytes([$62, $01, $7E, $0F, $7F, $BC, $E5, $F0, $F7, $FF, $FF], TEvexInstructionEncoder.Encode('vmovdqu32', [Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(13, xrw64), TX86RegisterRef.Gp(12, xrw64), xs8, -2064), xms128), Xmm(31)], Options(7, False, False)));
  CheckBytes([$62, $01, $7E, $0F, $7F, $BC, $E5, $00, $08, $00, $00], TEvexInstructionEncoder.Encode('vmovdqu32', [Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(13, xrw64), TX86RegisterRef.Gp(12, xrw64), xs8, 2048), xms128), Xmm(31)], Options(7, False, False)));
  CheckBytes([$62, $01, $7E, $0F, $7F, $BC, $E5, $11, $00, $00, $00], TEvexInstructionEncoder.Encode('vmovdqu32', [Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(13, xrw64), TX86RegisterRef.Gp(12, xrw64), xs8, 17), xms128), Xmm(31)], Options(7, False, False)));
  CheckBytes([$62, $01, $7E, $0F, $7F, $BC, $E5, $EF, $FF, $FF, $FF], TEvexInstructionEncoder.Encode('vmovdqu32', [Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(13, xrw64), TX86RegisterRef.Gp(12, xrw64), xs8, -17), xms128), Xmm(31)], Options(7, False, False)));
  CheckBytes([$62, $01, $7E, $0F, $7F, $7C, $E5, $00], TEvexInstructionEncoder.Encode('vmovdqu32', [Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(13, xrw64), TX86RegisterRef.Gp(12, xrw64), xs8, 0), xms128), Xmm(31)], Options(7, False, False)));
  CheckBytes([$62, $81, $7E, $2F, $6F, $4C, $E5, $80], TEvexInstructionEncoder.Encode('vmovdqu32', [Ymm(17), Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(13, xrw64), TX86RegisterRef.Gp(12, xrw64), xs8, -4096), xms256)], Options(7, False, False)));
  CheckBytes([$62, $81, $7E, $2F, $6F, $4C, $E5, $7F], TEvexInstructionEncoder.Encode('vmovdqu32', [Ymm(17), Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(13, xrw64), TX86RegisterRef.Gp(12, xrw64), xs8, 4064), xms256)], Options(7, False, False)));
  CheckBytes([$62, $81, $7E, $2F, $6F, $8C, $E5, $E0, $EF, $FF, $FF], TEvexInstructionEncoder.Encode('vmovdqu32', [Ymm(17), Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(13, xrw64), TX86RegisterRef.Gp(12, xrw64), xs8, -4128), xms256)], Options(7, False, False)));
  CheckBytes([$62, $81, $7E, $2F, $6F, $8C, $E5, $00, $10, $00, $00], TEvexInstructionEncoder.Encode('vmovdqu32', [Ymm(17), Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(13, xrw64), TX86RegisterRef.Gp(12, xrw64), xs8, 4096), xms256)], Options(7, False, False)));
  CheckBytes([$62, $81, $7E, $2F, $6F, $8C, $E5, $21, $00, $00, $00], TEvexInstructionEncoder.Encode('vmovdqu32', [Ymm(17), Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(13, xrw64), TX86RegisterRef.Gp(12, xrw64), xs8, 33), xms256)], Options(7, False, False)));
  CheckBytes([$62, $81, $7E, $2F, $6F, $8C, $E5, $DF, $FF, $FF, $FF], TEvexInstructionEncoder.Encode('vmovdqu32', [Ymm(17), Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(13, xrw64), TX86RegisterRef.Gp(12, xrw64), xs8, -33), xms256)], Options(7, False, False)));
  CheckBytes([$62, $81, $7E, $2F, $6F, $4C, $E5, $00], TEvexInstructionEncoder.Encode('vmovdqu32', [Ymm(17), Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(13, xrw64), TX86RegisterRef.Gp(12, xrw64), xs8, 0), xms256)], Options(7, False, False)));
  CheckBytes([$62, $01, $7E, $2F, $7F, $7C, $E5, $80], TEvexInstructionEncoder.Encode('vmovdqu32', [Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(13, xrw64), TX86RegisterRef.Gp(12, xrw64), xs8, -4096), xms256), Ymm(31)], Options(7, False, False)));
  CheckBytes([$62, $01, $7E, $2F, $7F, $7C, $E5, $7F], TEvexInstructionEncoder.Encode('vmovdqu32', [Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(13, xrw64), TX86RegisterRef.Gp(12, xrw64), xs8, 4064), xms256), Ymm(31)], Options(7, False, False)));
  CheckBytes([$62, $01, $7E, $2F, $7F, $BC, $E5, $E0, $EF, $FF, $FF], TEvexInstructionEncoder.Encode('vmovdqu32', [Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(13, xrw64), TX86RegisterRef.Gp(12, xrw64), xs8, -4128), xms256), Ymm(31)], Options(7, False, False)));
  CheckBytes([$62, $01, $7E, $2F, $7F, $BC, $E5, $00, $10, $00, $00], TEvexInstructionEncoder.Encode('vmovdqu32', [Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(13, xrw64), TX86RegisterRef.Gp(12, xrw64), xs8, 4096), xms256), Ymm(31)], Options(7, False, False)));
  CheckBytes([$62, $01, $7E, $2F, $7F, $BC, $E5, $21, $00, $00, $00], TEvexInstructionEncoder.Encode('vmovdqu32', [Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(13, xrw64), TX86RegisterRef.Gp(12, xrw64), xs8, 33), xms256), Ymm(31)], Options(7, False, False)));
  CheckBytes([$62, $01, $7E, $2F, $7F, $BC, $E5, $DF, $FF, $FF, $FF], TEvexInstructionEncoder.Encode('vmovdqu32', [Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(13, xrw64), TX86RegisterRef.Gp(12, xrw64), xs8, -33), xms256), Ymm(31)], Options(7, False, False)));
  CheckBytes([$62, $01, $7E, $2F, $7F, $7C, $E5, $00], TEvexInstructionEncoder.Encode('vmovdqu32', [Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(13, xrw64), TX86RegisterRef.Gp(12, xrw64), xs8, 0), xms256), Ymm(31)], Options(7, False, False)));
  CheckBytes([$62, $81, $7E, $4F, $6F, $4C, $E5, $80], TEvexInstructionEncoder.Encode('vmovdqu32', [Zmm(17), Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(13, xrw64), TX86RegisterRef.Gp(12, xrw64), xs8, -8192), xms512)], Options(7, False, False)));
  CheckBytes([$62, $81, $7E, $4F, $6F, $4C, $E5, $7F], TEvexInstructionEncoder.Encode('vmovdqu32', [Zmm(17), Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(13, xrw64), TX86RegisterRef.Gp(12, xrw64), xs8, 8128), xms512)], Options(7, False, False)));
  CheckBytes([$62, $81, $7E, $4F, $6F, $8C, $E5, $C0, $DF, $FF, $FF], TEvexInstructionEncoder.Encode('vmovdqu32', [Zmm(17), Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(13, xrw64), TX86RegisterRef.Gp(12, xrw64), xs8, -8256), xms512)], Options(7, False, False)));
  CheckBytes([$62, $81, $7E, $4F, $6F, $8C, $E5, $00, $20, $00, $00], TEvexInstructionEncoder.Encode('vmovdqu32', [Zmm(17), Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(13, xrw64), TX86RegisterRef.Gp(12, xrw64), xs8, 8192), xms512)], Options(7, False, False)));
  CheckBytes([$62, $81, $7E, $4F, $6F, $8C, $E5, $41, $00, $00, $00], TEvexInstructionEncoder.Encode('vmovdqu32', [Zmm(17), Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(13, xrw64), TX86RegisterRef.Gp(12, xrw64), xs8, 65), xms512)], Options(7, False, False)));
  CheckBytes([$62, $81, $7E, $4F, $6F, $8C, $E5, $BF, $FF, $FF, $FF], TEvexInstructionEncoder.Encode('vmovdqu32', [Zmm(17), Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(13, xrw64), TX86RegisterRef.Gp(12, xrw64), xs8, -65), xms512)], Options(7, False, False)));
  CheckBytes([$62, $81, $7E, $4F, $6F, $4C, $E5, $00], TEvexInstructionEncoder.Encode('vmovdqu32', [Zmm(17), Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(13, xrw64), TX86RegisterRef.Gp(12, xrw64), xs8, 0), xms512)], Options(7, False, False)));
  CheckBytes([$62, $01, $7E, $4F, $7F, $7C, $E5, $80], TEvexInstructionEncoder.Encode('vmovdqu32', [Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(13, xrw64), TX86RegisterRef.Gp(12, xrw64), xs8, -8192), xms512), Zmm(31)], Options(7, False, False)));
  CheckBytes([$62, $01, $7E, $4F, $7F, $7C, $E5, $7F], TEvexInstructionEncoder.Encode('vmovdqu32', [Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(13, xrw64), TX86RegisterRef.Gp(12, xrw64), xs8, 8128), xms512), Zmm(31)], Options(7, False, False)));
  CheckBytes([$62, $01, $7E, $4F, $7F, $BC, $E5, $C0, $DF, $FF, $FF], TEvexInstructionEncoder.Encode('vmovdqu32', [Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(13, xrw64), TX86RegisterRef.Gp(12, xrw64), xs8, -8256), xms512), Zmm(31)], Options(7, False, False)));
  CheckBytes([$62, $01, $7E, $4F, $7F, $BC, $E5, $00, $20, $00, $00], TEvexInstructionEncoder.Encode('vmovdqu32', [Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(13, xrw64), TX86RegisterRef.Gp(12, xrw64), xs8, 8192), xms512), Zmm(31)], Options(7, False, False)));
  CheckBytes([$62, $01, $7E, $4F, $7F, $BC, $E5, $41, $00, $00, $00], TEvexInstructionEncoder.Encode('vmovdqu32', [Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(13, xrw64), TX86RegisterRef.Gp(12, xrw64), xs8, 65), xms512), Zmm(31)], Options(7, False, False)));
  CheckBytes([$62, $01, $7E, $4F, $7F, $BC, $E5, $BF, $FF, $FF, $FF], TEvexInstructionEncoder.Encode('vmovdqu32', [Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(13, xrw64), TX86RegisterRef.Gp(12, xrw64), xs8, -65), xms512), Zmm(31)], Options(7, False, False)));
  CheckBytes([$62, $01, $7E, $4F, $7F, $7C, $E5, $00], TEvexInstructionEncoder.Encode('vmovdqu32', [Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(13, xrw64), TX86RegisterRef.Gp(12, xrw64), xs8, 0), xms512), Zmm(31)], Options(7, False, False)));
end;

procedure TEvexEncodingTests.MoveAllRegisterBits;
begin
  CheckBytes([$62, $91, $FE, $4B, $6F, $C7], TEvexInstructionEncoder.Encode('vmovdqu64', [Zmm(0), Zmm(31)], Options(3, False, False)));
  CheckBytes([$62, $D1, $7C, $4A, $11, $45, $01], TEvexInstructionEncoder.Encode('vmovups', [Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms512), Zmm(0)], Options(2, False, False)));
  CheckBytes([$62, $91, $FE, $4B, $6F, $CE], TEvexInstructionEncoder.Encode('vmovdqu64', [Zmm(1), Zmm(30)], Options(3, False, False)));
  CheckBytes([$62, $D1, $7C, $4A, $11, $4D, $01], TEvexInstructionEncoder.Encode('vmovups', [Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms512), Zmm(1)], Options(2, False, False)));
  CheckBytes([$62, $91, $FE, $4B, $6F, $D5], TEvexInstructionEncoder.Encode('vmovdqu64', [Zmm(2), Zmm(29)], Options(3, False, False)));
  CheckBytes([$62, $D1, $7C, $4A, $11, $55, $01], TEvexInstructionEncoder.Encode('vmovups', [Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms512), Zmm(2)], Options(2, False, False)));
  CheckBytes([$62, $91, $FE, $4B, $6F, $DC], TEvexInstructionEncoder.Encode('vmovdqu64', [Zmm(3), Zmm(28)], Options(3, False, False)));
  CheckBytes([$62, $D1, $7C, $4A, $11, $5D, $01], TEvexInstructionEncoder.Encode('vmovups', [Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms512), Zmm(3)], Options(2, False, False)));
  CheckBytes([$62, $91, $FE, $4B, $6F, $E3], TEvexInstructionEncoder.Encode('vmovdqu64', [Zmm(4), Zmm(27)], Options(3, False, False)));
  CheckBytes([$62, $D1, $7C, $4A, $11, $65, $01], TEvexInstructionEncoder.Encode('vmovups', [Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms512), Zmm(4)], Options(2, False, False)));
  CheckBytes([$62, $91, $FE, $4B, $6F, $EA], TEvexInstructionEncoder.Encode('vmovdqu64', [Zmm(5), Zmm(26)], Options(3, False, False)));
  CheckBytes([$62, $D1, $7C, $4A, $11, $6D, $01], TEvexInstructionEncoder.Encode('vmovups', [Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms512), Zmm(5)], Options(2, False, False)));
  CheckBytes([$62, $91, $FE, $4B, $6F, $F1], TEvexInstructionEncoder.Encode('vmovdqu64', [Zmm(6), Zmm(25)], Options(3, False, False)));
  CheckBytes([$62, $D1, $7C, $4A, $11, $75, $01], TEvexInstructionEncoder.Encode('vmovups', [Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms512), Zmm(6)], Options(2, False, False)));
  CheckBytes([$62, $91, $FE, $4B, $6F, $F8], TEvexInstructionEncoder.Encode('vmovdqu64', [Zmm(7), Zmm(24)], Options(3, False, False)));
  CheckBytes([$62, $D1, $7C, $4A, $11, $7D, $01], TEvexInstructionEncoder.Encode('vmovups', [Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms512), Zmm(7)], Options(2, False, False)));
  CheckBytes([$62, $31, $FE, $4B, $6F, $C7], TEvexInstructionEncoder.Encode('vmovdqu64', [Zmm(8), Zmm(23)], Options(3, False, False)));
  CheckBytes([$62, $51, $7C, $4A, $11, $45, $01], TEvexInstructionEncoder.Encode('vmovups', [Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms512), Zmm(8)], Options(2, False, False)));
  CheckBytes([$62, $31, $FE, $4B, $6F, $CE], TEvexInstructionEncoder.Encode('vmovdqu64', [Zmm(9), Zmm(22)], Options(3, False, False)));
  CheckBytes([$62, $51, $7C, $4A, $11, $4D, $01], TEvexInstructionEncoder.Encode('vmovups', [Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms512), Zmm(9)], Options(2, False, False)));
  CheckBytes([$62, $31, $FE, $4B, $6F, $D5], TEvexInstructionEncoder.Encode('vmovdqu64', [Zmm(10), Zmm(21)], Options(3, False, False)));
  CheckBytes([$62, $51, $7C, $4A, $11, $55, $01], TEvexInstructionEncoder.Encode('vmovups', [Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms512), Zmm(10)], Options(2, False, False)));
  CheckBytes([$62, $31, $FE, $4B, $6F, $DC], TEvexInstructionEncoder.Encode('vmovdqu64', [Zmm(11), Zmm(20)], Options(3, False, False)));
  CheckBytes([$62, $51, $7C, $4A, $11, $5D, $01], TEvexInstructionEncoder.Encode('vmovups', [Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms512), Zmm(11)], Options(2, False, False)));
  CheckBytes([$62, $31, $FE, $4B, $6F, $E3], TEvexInstructionEncoder.Encode('vmovdqu64', [Zmm(12), Zmm(19)], Options(3, False, False)));
  CheckBytes([$62, $51, $7C, $4A, $11, $65, $01], TEvexInstructionEncoder.Encode('vmovups', [Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms512), Zmm(12)], Options(2, False, False)));
  CheckBytes([$62, $31, $FE, $4B, $6F, $EA], TEvexInstructionEncoder.Encode('vmovdqu64', [Zmm(13), Zmm(18)], Options(3, False, False)));
  CheckBytes([$62, $51, $7C, $4A, $11, $6D, $01], TEvexInstructionEncoder.Encode('vmovups', [Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms512), Zmm(13)], Options(2, False, False)));
  CheckBytes([$62, $31, $FE, $4B, $6F, $F1], TEvexInstructionEncoder.Encode('vmovdqu64', [Zmm(14), Zmm(17)], Options(3, False, False)));
  CheckBytes([$62, $51, $7C, $4A, $11, $75, $01], TEvexInstructionEncoder.Encode('vmovups', [Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms512), Zmm(14)], Options(2, False, False)));
  CheckBytes([$62, $31, $FE, $4B, $6F, $F8], TEvexInstructionEncoder.Encode('vmovdqu64', [Zmm(15), Zmm(16)], Options(3, False, False)));
  CheckBytes([$62, $51, $7C, $4A, $11, $7D, $01], TEvexInstructionEncoder.Encode('vmovups', [Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms512), Zmm(15)], Options(2, False, False)));
  CheckBytes([$62, $C1, $FE, $4B, $6F, $C7], TEvexInstructionEncoder.Encode('vmovdqu64', [Zmm(16), Zmm(15)], Options(3, False, False)));
  CheckBytes([$62, $C1, $7C, $4A, $11, $45, $01], TEvexInstructionEncoder.Encode('vmovups', [Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms512), Zmm(16)], Options(2, False, False)));
  CheckBytes([$62, $C1, $FE, $4B, $6F, $CE], TEvexInstructionEncoder.Encode('vmovdqu64', [Zmm(17), Zmm(14)], Options(3, False, False)));
  CheckBytes([$62, $C1, $7C, $4A, $11, $4D, $01], TEvexInstructionEncoder.Encode('vmovups', [Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms512), Zmm(17)], Options(2, False, False)));
  CheckBytes([$62, $C1, $FE, $4B, $6F, $D5], TEvexInstructionEncoder.Encode('vmovdqu64', [Zmm(18), Zmm(13)], Options(3, False, False)));
  CheckBytes([$62, $C1, $7C, $4A, $11, $55, $01], TEvexInstructionEncoder.Encode('vmovups', [Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms512), Zmm(18)], Options(2, False, False)));
  CheckBytes([$62, $C1, $FE, $4B, $6F, $DC], TEvexInstructionEncoder.Encode('vmovdqu64', [Zmm(19), Zmm(12)], Options(3, False, False)));
  CheckBytes([$62, $C1, $7C, $4A, $11, $5D, $01], TEvexInstructionEncoder.Encode('vmovups', [Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms512), Zmm(19)], Options(2, False, False)));
  CheckBytes([$62, $C1, $FE, $4B, $6F, $E3], TEvexInstructionEncoder.Encode('vmovdqu64', [Zmm(20), Zmm(11)], Options(3, False, False)));
  CheckBytes([$62, $C1, $7C, $4A, $11, $65, $01], TEvexInstructionEncoder.Encode('vmovups', [Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms512), Zmm(20)], Options(2, False, False)));
  CheckBytes([$62, $C1, $FE, $4B, $6F, $EA], TEvexInstructionEncoder.Encode('vmovdqu64', [Zmm(21), Zmm(10)], Options(3, False, False)));
  CheckBytes([$62, $C1, $7C, $4A, $11, $6D, $01], TEvexInstructionEncoder.Encode('vmovups', [Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms512), Zmm(21)], Options(2, False, False)));
  CheckBytes([$62, $C1, $FE, $4B, $6F, $F1], TEvexInstructionEncoder.Encode('vmovdqu64', [Zmm(22), Zmm(9)], Options(3, False, False)));
  CheckBytes([$62, $C1, $7C, $4A, $11, $75, $01], TEvexInstructionEncoder.Encode('vmovups', [Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms512), Zmm(22)], Options(2, False, False)));
  CheckBytes([$62, $C1, $FE, $4B, $6F, $F8], TEvexInstructionEncoder.Encode('vmovdqu64', [Zmm(23), Zmm(8)], Options(3, False, False)));
  CheckBytes([$62, $C1, $7C, $4A, $11, $7D, $01], TEvexInstructionEncoder.Encode('vmovups', [Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms512), Zmm(23)], Options(2, False, False)));
  CheckBytes([$62, $61, $FE, $4B, $6F, $C7], TEvexInstructionEncoder.Encode('vmovdqu64', [Zmm(24), Zmm(7)], Options(3, False, False)));
  CheckBytes([$62, $41, $7C, $4A, $11, $45, $01], TEvexInstructionEncoder.Encode('vmovups', [Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms512), Zmm(24)], Options(2, False, False)));
  CheckBytes([$62, $61, $FE, $4B, $6F, $CE], TEvexInstructionEncoder.Encode('vmovdqu64', [Zmm(25), Zmm(6)], Options(3, False, False)));
  CheckBytes([$62, $41, $7C, $4A, $11, $4D, $01], TEvexInstructionEncoder.Encode('vmovups', [Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms512), Zmm(25)], Options(2, False, False)));
  CheckBytes([$62, $61, $FE, $4B, $6F, $D5], TEvexInstructionEncoder.Encode('vmovdqu64', [Zmm(26), Zmm(5)], Options(3, False, False)));
  CheckBytes([$62, $41, $7C, $4A, $11, $55, $01], TEvexInstructionEncoder.Encode('vmovups', [Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms512), Zmm(26)], Options(2, False, False)));
  CheckBytes([$62, $61, $FE, $4B, $6F, $DC], TEvexInstructionEncoder.Encode('vmovdqu64', [Zmm(27), Zmm(4)], Options(3, False, False)));
  CheckBytes([$62, $41, $7C, $4A, $11, $5D, $01], TEvexInstructionEncoder.Encode('vmovups', [Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms512), Zmm(27)], Options(2, False, False)));
  CheckBytes([$62, $61, $FE, $4B, $6F, $E3], TEvexInstructionEncoder.Encode('vmovdqu64', [Zmm(28), Zmm(3)], Options(3, False, False)));
  CheckBytes([$62, $41, $7C, $4A, $11, $65, $01], TEvexInstructionEncoder.Encode('vmovups', [Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms512), Zmm(28)], Options(2, False, False)));
  CheckBytes([$62, $61, $FE, $4B, $6F, $EA], TEvexInstructionEncoder.Encode('vmovdqu64', [Zmm(29), Zmm(2)], Options(3, False, False)));
  CheckBytes([$62, $41, $7C, $4A, $11, $6D, $01], TEvexInstructionEncoder.Encode('vmovups', [Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms512), Zmm(29)], Options(2, False, False)));
  CheckBytes([$62, $61, $FE, $4B, $6F, $F1], TEvexInstructionEncoder.Encode('vmovdqu64', [Zmm(30), Zmm(1)], Options(3, False, False)));
  CheckBytes([$62, $41, $7C, $4A, $11, $75, $01], TEvexInstructionEncoder.Encode('vmovups', [Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms512), Zmm(30)], Options(2, False, False)));
  CheckBytes([$62, $61, $FE, $4B, $6F, $F8], TEvexInstructionEncoder.Encode('vmovdqu64', [Zmm(31), Zmm(0)], Options(3, False, False)));
  CheckBytes([$62, $41, $7C, $4A, $11, $7D, $01], TEvexInstructionEncoder.Encode('vmovups', [Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms512), Zmm(31)], Options(2, False, False)));
end;

procedure TEvexEncodingTests.MoveAllMaskBytes;
begin
  CheckBytes([$62, $81, $7D, $28, $6F, $CF], TEvexInstructionEncoder.Encode('vmovdqa32', [Ymm(17), Ymm(31)], Options(0, False, False)));
  CheckBytes([$62, $C1, $7D, $28, $6F, $4D, $02], TEvexInstructionEncoder.Encode('vmovdqa32', [Ymm(17), Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms256)], Options(0, False, False)));
  CheckBytes([$62, $41, $7D, $28, $7F, $7D, $02], TEvexInstructionEncoder.Encode('vmovdqa32', [Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms256), Ymm(31)], Options(0, False, False)));
  CheckBytes([$62, $81, $7D, $29, $6F, $CF], TEvexInstructionEncoder.Encode('vmovdqa32', [Ymm(17), Ymm(31)], Options(1, False, False)));
  CheckBytes([$62, $C1, $7D, $29, $6F, $4D, $02], TEvexInstructionEncoder.Encode('vmovdqa32', [Ymm(17), Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms256)], Options(1, False, False)));
  CheckBytes([$62, $41, $7D, $29, $7F, $7D, $02], TEvexInstructionEncoder.Encode('vmovdqa32', [Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms256), Ymm(31)], Options(1, False, False)));
  CheckBytes([$62, $81, $7D, $2A, $6F, $CF], TEvexInstructionEncoder.Encode('vmovdqa32', [Ymm(17), Ymm(31)], Options(2, False, False)));
  CheckBytes([$62, $C1, $7D, $2A, $6F, $4D, $02], TEvexInstructionEncoder.Encode('vmovdqa32', [Ymm(17), Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms256)], Options(2, False, False)));
  CheckBytes([$62, $41, $7D, $2A, $7F, $7D, $02], TEvexInstructionEncoder.Encode('vmovdqa32', [Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms256), Ymm(31)], Options(2, False, False)));
  CheckBytes([$62, $81, $7D, $2B, $6F, $CF], TEvexInstructionEncoder.Encode('vmovdqa32', [Ymm(17), Ymm(31)], Options(3, False, False)));
  CheckBytes([$62, $C1, $7D, $2B, $6F, $4D, $02], TEvexInstructionEncoder.Encode('vmovdqa32', [Ymm(17), Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms256)], Options(3, False, False)));
  CheckBytes([$62, $41, $7D, $2B, $7F, $7D, $02], TEvexInstructionEncoder.Encode('vmovdqa32', [Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms256), Ymm(31)], Options(3, False, False)));
  CheckBytes([$62, $81, $7D, $2C, $6F, $CF], TEvexInstructionEncoder.Encode('vmovdqa32', [Ymm(17), Ymm(31)], Options(4, False, False)));
  CheckBytes([$62, $C1, $7D, $2C, $6F, $4D, $02], TEvexInstructionEncoder.Encode('vmovdqa32', [Ymm(17), Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms256)], Options(4, False, False)));
  CheckBytes([$62, $41, $7D, $2C, $7F, $7D, $02], TEvexInstructionEncoder.Encode('vmovdqa32', [Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms256), Ymm(31)], Options(4, False, False)));
  CheckBytes([$62, $81, $7D, $2D, $6F, $CF], TEvexInstructionEncoder.Encode('vmovdqa32', [Ymm(17), Ymm(31)], Options(5, False, False)));
  CheckBytes([$62, $C1, $7D, $2D, $6F, $4D, $02], TEvexInstructionEncoder.Encode('vmovdqa32', [Ymm(17), Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms256)], Options(5, False, False)));
  CheckBytes([$62, $41, $7D, $2D, $7F, $7D, $02], TEvexInstructionEncoder.Encode('vmovdqa32', [Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms256), Ymm(31)], Options(5, False, False)));
  CheckBytes([$62, $81, $7D, $2E, $6F, $CF], TEvexInstructionEncoder.Encode('vmovdqa32', [Ymm(17), Ymm(31)], Options(6, False, False)));
  CheckBytes([$62, $C1, $7D, $2E, $6F, $4D, $02], TEvexInstructionEncoder.Encode('vmovdqa32', [Ymm(17), Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms256)], Options(6, False, False)));
  CheckBytes([$62, $41, $7D, $2E, $7F, $7D, $02], TEvexInstructionEncoder.Encode('vmovdqa32', [Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms256), Ymm(31)], Options(6, False, False)));
  CheckBytes([$62, $81, $7D, $2F, $6F, $CF], TEvexInstructionEncoder.Encode('vmovdqa32', [Ymm(17), Ymm(31)], Options(7, False, False)));
  CheckBytes([$62, $C1, $7D, $2F, $6F, $4D, $02], TEvexInstructionEncoder.Encode('vmovdqa32', [Ymm(17), Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms256)], Options(7, False, False)));
  CheckBytes([$62, $41, $7D, $2F, $7F, $7D, $02], TEvexInstructionEncoder.Encode('vmovdqa32', [Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms256), Ymm(31)], Options(7, False, False)));
end;

procedure TEvexEncodingTests.MoveAddressVariants;
begin
  CheckBytes([$62, $E1, $FD, $4F, $10, $0D, $40, $00, $00, $00], TEvexInstructionEncoder.Encode('vmovupd', [Zmm(17), Memory(TX86Address.Rip(64), xms512)], Options(7, False, False)));
  CheckBytes([$62, $61, $FD, $4F, $11, $3D, $40, $00, $00, $00], TEvexInstructionEncoder.Encode('vmovupd', [Memory(TX86Address.Rip(64), xms512), Zmm(31)], Options(7, False, False)));
  CheckBytes([$62, $E1, $FD, $4F, $10, $0C, $25, $78, $56, $34, $12], TEvexInstructionEncoder.Encode('vmovupd', [Zmm(17), Memory(TX86Address.Absolute($12345678), xms512)], Options(7, False, False)));
  CheckBytes([$62, $61, $FD, $48, $11, $3C, $25, $78, $56, $34, $12], TEvexInstructionEncoder.Encode('vmovupd', [Memory(TX86Address.Absolute($12345678), xms512), Zmm(31)], Options(0, False, False)));
  CheckBytes([$62, $C1, $FD, $4F, $10, $4D, $00], TEvexInstructionEncoder.Encode('vmovupd', [Zmm(17), Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 0), xms512)], Options(7, False, False)));
  CheckBytes([$62, $41, $FD, $4F, $11, $7D, $00], TEvexInstructionEncoder.Encode('vmovupd', [Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 0), xms512), Zmm(31)], Options(7, False, False)));
  CheckBytes([$62, $E1, $FD, $4F, $10, $0C, $24], TEvexInstructionEncoder.Encode('vmovupd', [Zmm(17), Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(4, xrw64), 0), xms512)], Options(7, False, False)));
  CheckBytes([$62, $61, $FD, $4F, $11, $3C, $24], TEvexInstructionEncoder.Encode('vmovupd', [Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(4, xrw64), 0), xms512), Zmm(31)], Options(7, False, False)));
  CheckBytes([$62, $A1, $FD, $4F, $10, $0C, $A5, $40, $00, $00, $00], TEvexInstructionEncoder.Encode('vmovupd', [Zmm(17), Memory(TX86Address.IndexOnly(TX86RegisterRef.Gp(12, xrw64), xs4, 64), xms512)], Options(7, False, False)));
  CheckBytes([$62, $21, $FD, $4F, $11, $3C, $A5, $40, $00, $00, $00], TEvexInstructionEncoder.Encode('vmovupd', [Memory(TX86Address.IndexOnly(TX86RegisterRef.Gp(12, xrw64), xs4, 64), xms512), Zmm(31)], Options(7, False, False)));
  CheckBytes([$67, $62, $81, $FD, $4F, $10, $4C, $AC, $01], TEvexInstructionEncoder.Encode('vmovupd', [Zmm(17), Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(12, xrw32), TX86RegisterRef.Gp(13, xrw32), xs4, 64, xas32), xms512)], Options(7, False, False)));
  CheckBytes([$67, $62, $01, $FD, $4F, $11, $7C, $AC, $01], TEvexInstructionEncoder.Encode('vmovupd', [Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(12, xrw32), TX86RegisterRef.Gp(13, xrw32), xs4, 64, xas32), xms512), Zmm(31)], Options(7, False, False)));
  CheckBytes([$67, $62, $C1, $FD, $4F, $10, $4D, $00], TEvexInstructionEncoder.Encode('vmovupd', [Zmm(17), Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw32), 0, xas32), xms512)], Options(7, False, False)));
  CheckBytes([$67, $62, $41, $FD, $4F, $11, $7D, $00], TEvexInstructionEncoder.Encode('vmovupd', [Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw32), 0, xas32), xms512), Zmm(31)], Options(7, False, False)));
  CheckBytes([$62, $81, $FD, $4F, $10, $4C, $67, $FF], TEvexInstructionEncoder.Encode('vmovupd', [Zmm(17), Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(15, xrw64), TX86RegisterRef.Gp(12, xrw64), xs2, -64), xms512)], Options(7, False, False)));
  CheckBytes([$62, $01, $FD, $4F, $11, $7C, $67, $FF], TEvexInstructionEncoder.Encode('vmovupd', [Memory(TX86Address.BaseIndex(TX86RegisterRef.Gp(15, xrw64), TX86RegisterRef.Gp(12, xrw64), xs2, -64), xms512), Zmm(31)], Options(7, False, False)));
end;

procedure TEvexEncodingTests.MoveDisp32Limits;
begin
  CheckBytes([$62, $E1, $FE, $4F, $6F, $88, $00, $00, $00, $80], TEvexInstructionEncoder.Encode('vmovdqu64', [Zmm(17), Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(0, xrw64), -2147483648), xms512)], Options(7, False, False)));
  CheckBytes([$62, $61, $FE, $4F, $7F, $B8, $00, $00, $00, $80], TEvexInstructionEncoder.Encode('vmovdqu64', [Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(0, xrw64), -2147483648), xms512), Zmm(31)], Options(7, False, False)));
  CheckBytes([$62, $E1, $FE, $4F, $6F, $88, $FF, $FF, $FF, $7F], TEvexInstructionEncoder.Encode('vmovdqu64', [Zmm(17), Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(0, xrw64), 2147483647), xms512)], Options(7, False, False)));
  CheckBytes([$62, $61, $FE, $4F, $7F, $B8, $FF, $FF, $FF, $7F], TEvexInstructionEncoder.Encode('vmovdqu64', [Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(0, xrw64), 2147483647), xms512), Zmm(31)], Options(7, False, False)));
end;

procedure TEvexEncodingTests.MoveStableMetadata;
const
  Names: array[0..7] of string = ('vmovaps', 'vmovapd', 'vmovups', 'vmovupd', 'vmovdqa32', 'vmovdqa64', 'vmovdqu32', 'vmovdqu64');
  LoadOpcodes: array[0..7] of Byte = ($28, $28, $10, $10, $6F, $6F, $6F, $6F);
  StoreOpcodes: array[0..7] of Byte = ($29, $29, $11, $11, $7F, $7F, $7F, $7F);
  Prefixes: array[0..7] of TMandatoryPrefix = (mpNone, mp66, mpNone, mp66, mp66, mp66, mpF3, mpF3);
  Lengths: array[0..2] of TDbVectorLength = (dbvl128, dbvl256, dbvl512);
  Sizes: array[0..2] of TX86MemorySize = (xms128, xms256, xms512);
var
  N, V, K, I: Integer;
  F: PEvexDbForm;
begin
  Assert.AreEqual(Integer(2193), TEvexInstructionDb.FormCount);
  Assert.AreEqual(Integer(292), TEvexInstructionDb.MnemonicCount);
  Assert.AreEqual(Integer(3), Integer(Ord(eolRm)));
  Assert.AreEqual(Integer(4), Integer(Ord(eolMr)));
  Assert.AreEqual(Integer(2), Integer(Ord(etkHalf)));
  Assert.AreEqual(Integer(3), Integer(Ord(etkFullMem)));
  for N := 0 to High(Names) do
  begin
    Assert.AreEqual(Integer(26 + N), TEvexInstructionDb.MnemonicIndexOf(UpperCase(Names[N])));
    Assert.AreEqual(Integer(9), TEvexInstructionDb.MnemonicFormCount(26 + N));
    for V := 0 to 2 do
      for K := 0 to 2 do
      begin
        I := 138 + N * 9 + V * 3 + K;
        F := TEvexInstructionDb.Form(I);
        Assert.AreEqual(Integer(I), TEvexInstructionDb.MnemonicFormIndex(26 + N, V * 3 + K));
        Assert.AreEqual(Integer(26 + N), Integer(F^.MnemonicIndex));
        Assert.AreEqual(Integer(Ord(dbom1)), Integer(Ord(F^.OpcodeMap)));
        Assert.AreEqual(Integer(Ord(Prefixes[N])), Integer(Ord(F^.MandatoryPrefix)));
        Assert.AreEqual(Integer(Ord(Lengths[V])), Integer(Ord(F^.VectorLength)));
        Assert.AreEqual(Integer(Ord(Lengths[V])), Integer(Ord(F^.RegisterLength)));
        Assert.AreEqual(Integer(Ord(etkFullMem)), Integer(Ord(F^.TupleKind)));
        Assert.AreEqual(Integer(Ord(dbvlNone)), Integer(Ord(F^.VsibIndexLength)));
        Assert.AreEqual(Integer(Ord(xmsUnspecified)), Integer(Ord(F^.VsibIndexSize)));
        Assert.AreEqual(Boolean(V <> 2), Boolean(F^.RequiresVL));
        Assert.AreEqual(Boolean(Odd(N)), Boolean(F^.W = dbw1));
        Assert.IsFalse(F^.SupportsSae);
        Assert.IsFalse(F^.SupportsEmbeddedRounding);
        if K = 2 then
        begin
          Assert.AreEqual(Byte(StoreOpcodes[N]), Byte(F^.Opcode));
          Assert.AreEqual(Integer(Ord(eolMr)), Integer(Ord(F^.Layout)));
          Assert.AreEqual(Integer(Ord(dbvlNone)), Integer(Ord(F^.RmRegisterLength)));
        end
        else
        begin
          Assert.AreEqual(Byte(LoadOpcodes[N]), Byte(F^.Opcode));
          Assert.AreEqual(Integer(Ord(eolRm)), Integer(Ord(F^.Layout)));
          Assert.AreEqual(Integer(Ord(Lengths[V])), Integer(Ord(F^.RmRegisterLength)));
        end;
        if K = 0 then
        begin
          Assert.AreEqual(Integer(Ord(ermRegister)), Integer(Ord(F^.RmKind)));
          Assert.AreEqual(Integer(Ord(xmsUnspecified)), Integer(Ord(F^.RmSize)));
          Assert.AreEqual(Byte(0), Byte(F^.TupleScale));
        end
        else
        begin
          Assert.AreEqual(Integer(Ord(ermMemory)), Integer(Ord(F^.RmKind)));
          Assert.AreEqual(Integer(Ord(Sizes[V])), Integer(Ord(F^.RmSize)));
          Assert.AreEqual(Byte(16 shl V), Byte(F^.TupleScale));
        end;
      end;
  end;
  Assert.AreEqual('vmovaps xmm, xmm', TEvexInstructionDb.SourceSignature(138));
  Assert.AreEqual('vmovaps m128, xmm', TEvexInstructionDb.SourceSignature(140));
  Assert.AreEqual('vmovdqu64 m512, zmm', TEvexInstructionDb.SourceSignature(209));
end;

procedure TEvexEncodingTests.MoveDefaultOptionsAndReservedBits;
var
  I: Integer;
  O: TArray<TX86Operand>;
  Name: string;
  A: TBytes;
begin
  for I := 138 to 209 do
  begin
    O := FormOperands(I);
    Name := TEvexInstructionDb.MnemonicName(TEvexInstructionDb.Form(I)^.MnemonicIndex);
    A := TEvexInstructionEncoder.Encode(Name, O);
    CheckBytes(A, TEvexInstructionEncoder.Encode(Name, O, Default(TEvexOptions), erNone, False));
    CheckBytes(A, TEvexInstructionEncoder.EncodeForm(I, O, Default(TEvexOptions)));
    Assert.AreEqual(Integer(I), TEvexInstructionEncoder.SelectForm(Name, O, Default(TEvexOptions)));
    Assert.AreEqual(Byte($62), Byte(A[0]));
    Assert.AreEqual(Byte($78), Byte(A[2] and $78));
    Assert.AreEqual(Byte($08), Byte(A[3] and $9F));
  end;
end;

procedure TEvexEncodingTests.RejectsMoveStoreZeroing;
var
  I, K: Integer;
  O: TArray<TX86Operand>;
  Opt: TEvexOptions;
  Name: string;
begin
  for I := 138 to 209 do
  begin
    if TEvexInstructionDb.Form(I)^.Layout <> eolMr then Continue;
    O := FormOperands(I);
    Name := TEvexInstructionDb.MnemonicName(TEvexInstructionDb.Form(I)^.MnemonicIndex);
    for K := 0 to 7 do
    begin
      Opt := Options(Byte(K), True, False);
      Assert.AreEqual(Integer(-1), TEvexInstructionEncoder.SelectForm(Name, O, Opt));
      ExpectEvexError(procedure begin TEvexInstructionEncoder.EncodeForm(I, O, Opt); end);
      ExpectEvexError(procedure begin TEvexInstructionEncoder.Encode(Name, O, Opt); end);
    end;
  end;
end;

procedure TEvexEncodingTests.RejectsMoveBroadcast;
var
  I: Integer;
  O: TArray<TX86Operand>;
begin
  for I := 138 to 209 do
  begin
    O := FormOperands(I);
    Assert.AreEqual(Integer(-1), TEvexInstructionEncoder.SelectForm(TEvexInstructionDb.MnemonicName(TEvexInstructionDb.Form(I)^.MnemonicIndex), O, Options(1, False, True)));
    ExpectEvexError(procedure begin TEvexInstructionEncoder.EncodeForm(I, O, Options(1, False, True)); end);
  end;
end;

procedure TEvexEncodingTests.RejectsMoveSaeAndRounding;
var
  I: Integer;
  R: TEvexRoundingMode;
  O: TArray<TX86Operand>;
  Name: string;
begin
  for I := 138 to 209 do
  begin
    O := FormOperands(I);
    Name := TEvexInstructionDb.MnemonicName(TEvexInstructionDb.Form(I)^.MnemonicIndex);
    Assert.AreEqual(Integer(-1), TEvexInstructionEncoder.SelectForm(Name, O, Options(1, False, False), erNone, True));
    ExpectEvexError(procedure begin TEvexInstructionEncoder.EncodeForm(I, O, Options(1, False, False), erNone, True); end);
    for R := erNearest to erTruncate do
    begin
      Assert.AreEqual(Integer(-1), TEvexInstructionEncoder.SelectForm(Name, O, Options(1, False, False), R));
      ExpectEvexError(procedure begin TEvexInstructionEncoder.EncodeForm(I, O, Options(1, False, False), R); end);
    end;
  end;
end;

procedure TEvexEncodingTests.RejectsMoveMaskOptions;
var
  I, J: Integer;
  O: TArray<TX86Operand>;
  Opt: TEvexOptions;
begin
  for I := 138 to 209 do
    for J := 0 to 2 do
    begin
      O := FormOperands(I);
      case J of
        0: Opt := Options(8, False, False);
        1: Opt := Options(255, False, False);
      else
        Opt := Options(0, True, False);
      end;
      Assert.AreEqual(Integer(-1), TEvexInstructionEncoder.SelectForm(TEvexInstructionDb.MnemonicName(TEvexInstructionDb.Form(I)^.MnemonicIndex), O, Opt));
      ExpectEvexError(procedure begin TEvexInstructionEncoder.EncodeForm(I, O, Opt); end);
    end;
end;

procedure TEvexEncodingTests.RejectsMoveWidthCombinations;
const
  Widths: array[0..2] of TX86RegisterWidth = (xrw128, xrw256, xrw512);
var
  I, J, K: Integer;
  O: TArray<TX86Operand>;
begin
  for I := 138 to 209 do
    for J := 0 to 1 do
      for K := 0 to High(Widths) do
      begin
        O := FormOperands(I);
        if (O[J].Kind <> xokRegister) or (O[J].Reg.Width = Widths[K]) then Continue;
        O[J].Reg.Width := Widths[K];
        Assert.AreEqual(Integer(-1), TEvexInstructionEncoder.SelectForm(TEvexInstructionDb.MnemonicName(TEvexInstructionDb.Form(I)^.MnemonicIndex), O, Default(TEvexOptions)));
        ExpectEvexError(procedure begin TEvexInstructionEncoder.EncodeForm(I, O, Default(TEvexOptions)); end);
      end;
end;

procedure TEvexEncodingTests.RejectsMoveMemorySizes;
const
  Sizes: array[0..7] of TX86MemorySize = (xmsUnspecified, xms8, xms16, xms32, xms64, xms128, xms256, xms512);
var
  I, J, M: Integer;
  O: TArray<TX86Operand>;
  F: PEvexDbForm;
begin
  for I := 138 to 209 do
  begin
    F := TEvexInstructionDb.Form(I);
    if F^.RmKind = ermRegister then Continue;
    if F^.Layout = eolMr then M := 0 else M := 1;
    for J := 0 to High(Sizes) do
    begin
      if Sizes[J] = F^.RmSize then Continue;
      O := FormOperands(I);
      O[M].Mem.Size := Sizes[J];
      Assert.AreEqual(Integer(-1), TEvexInstructionEncoder.SelectForm(TEvexInstructionDb.MnemonicName(F^.MnemonicIndex), O, Default(TEvexOptions)));
      ExpectEvexError(procedure begin TEvexInstructionEncoder.EncodeForm(I, O, Default(TEvexOptions)); end);
    end;
  end;
end;

procedure TEvexEncodingTests.RejectsMoveOperandShapes;
var
  I, J: Integer;
  O: TArray<TX86Operand>;
begin
  for I := 138 to 209 do
    for J := 0 to 5 do
    begin
      O := FormOperands(I);
      case J of
        0: SetLength(O, 0);
        1: SetLength(O, 1);
        2: begin SetLength(O, 3); O[2] := Xmm(1); end;
        3: O[0] := TX86Operand.ImmOp(1);
        4: O[1] := TX86Operand.ImmOp(1);
        5:
          begin
            O[0] := Memory(TX86Address.BaseDisp(TX86RegisterRef.Gp(0, xrw64)), xms512);
            O[1] := O[0];
          end;
      end;
      ExpectEvexError(procedure begin TEvexInstructionEncoder.EncodeForm(I, O, Default(TEvexOptions)); end);
    end;
end;

procedure TEvexEncodingTests.RejectsMoveInvalidRegisters;
var
  I, J, K: Integer;
  O: TArray<TX86Operand>;
begin
  for I := 138 to 209 do
    for J := 0 to 1 do
      for K := 0 to 2 do
      begin
        O := FormOperands(I);
        if O[J].Kind <> xokRegister then Continue;
        case K of
          0: O[J].Reg.ID := 32;
          1: O[J] := TX86Operand.RegOp(TX86RegisterRef.Gp(1, xrw64));
          2: O[J] := TX86Operand.RegOp(TX86RegisterRef.Mask(1));
        end;
        ExpectEvexError(procedure begin TEvexInstructionEncoder.EncodeForm(I, O, Default(TEvexOptions)); end);
      end;
end;

procedure TEvexEncodingTests.RejectsMoveVsibAndApxAddresses;
var
  I, J, M: Integer;
  O: TArray<TX86Operand>;
  F: PEvexDbForm;
begin
  for I := 138 to 209 do
  begin
    F := TEvexInstructionDb.Form(I);
    if F^.RmKind = ermRegister then Continue;
    if F^.Layout = eolMr then M := 0 else M := 1;
    for J := 0 to 3 do
    begin
      O := FormOperands(I);
      case J of
        0: O[M].Mem.Address := TX86Address.BaseDisp(TX86RegisterRef.Gp(16, xrw64));
        1: O[M].Mem.Address := TX86Address.BaseIndex(TX86RegisterRef.Gp(0, xrw64), TX86RegisterRef.Gp(16, xrw64));
        2: O[M].Mem.Address := TX86Address.BaseIndex(TX86RegisterRef.Gp(0, xrw64), TX86RegisterRef.Vec(1, xrw512));
        3: O[M].Mem.Address.RipRelative := True;
      end;
      ExpectEvexError(procedure begin TEvexInstructionEncoder.EncodeForm(I, O, Default(TEvexOptions)); end);
    end;
  end;
end;

procedure TEvexEncodingTests.RejectsMoveCrossForms;
var
  N, V, K, I, J: Integer;
  O: TArray<TX86Operand>;
begin
  for N := 0 to 7 do
    for V := 0 to 2 do
      for K := 0 to 2 do
      begin
        I := 138 + N * 9 + V * 3 + K;
        O := FormOperands(I);
        for J := 138 + N * 9 to 146 + N * 9 do
        begin
          if I = J then Continue;
          ExpectEvexError(procedure begin TEvexInstructionEncoder.EncodeForm(J, O, Default(TEvexOptions)); end);
        end;
      end;
end;

initialization
  TDUnitX.RegisterTestFixture(TEvexEncodingTests);

end.
