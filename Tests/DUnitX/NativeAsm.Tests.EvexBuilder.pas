unit NativeAsm.Tests.EvexBuilder;

interface

uses
  System.SysUtils,
  DUnitX.TestFramework,
  NativeAsm.Types,
  NativeAsm.Builder,
  NativeAsm.InstructionDB,
  NativeAsm.X86.Model,
  NativeAsm.Evex.Db,
  NativeAsm.Evex.Encoder,
  NativeAsm.Opmask.Db,
  NativeAsm.Opmask.Encoder,
  NativeAsm.Simd.Types,
  NativeAsm.Avx.Types,
  NativeAsm.Bmi;

type
  [TestFixture]
  TEvexBuilderTests = class
  private
    procedure CheckBytes(const Expected, Actual: array of Byte);
    procedure Golden(const Name: string; Builder: TAsmBuilder; const Expected: array of Byte);
    procedure CheckPendingPrefix(Prefix, Mode: Integer);
  public
    [Test] procedure FluentDefaultEvexAndOpmask;
    [Test] procedure OptionsAndHighRegisters;
    [Test] procedure AllRoundingModesForwarded;
    [Test] procedure StandaloneSaeForwarded;
    [Test] procedure BroadcastAndHalfTuplesForwarded;
    [Test] procedure VectorLengthHintForwarded;
    [Test] procedure MixedWidthVsibForwarded;
    [Test] procedure OpmaskTransferDirections;
    [Test] procedure ExistingHelperChainCoexists;
    [Test] procedure VexAndEvexRoutesStayDistinct;
    [Test] procedure ForwardBackwardIntegerFixups;
    [Test] procedure StringLabelsAndCallFixups;
    [Test] procedure ShortBranchFixups;
    [Test] procedure DataOffsetAndAlignment;
    [Test] procedure NumericRipDisplacementUnchanged;
    [Test] procedure InvalidEvexDoesNotAppend;
    [Test] procedure InvalidOpmaskDoesNotAppend;
    [Test] procedure InvalidEvexOptionsDoNotAppend;
    [Test] procedure PendingPrefixesRejectedByBothEvexOverloads;
    [Test] procedure PendingPrefixesRejectedByOpmask;
    [Test] procedure FailuresPreserveExistingFixups;
    [Test] procedure OptionsAreNotSticky;
    [Test] procedure ResetClearsBytesFixupsAndPrefixes;
    [Test] procedure BuildSnapshotsRemainIndependent;
    [Test] procedure BuilderInstancesAreIndependent;
    [Test] procedure BufferGrowthKeepsMixedBytes;
    [Test] procedure AllEvexFormsThroughBuilder;
    [Test] procedure AllOpmaskFormsThroughBuilder;
    [Test] procedure KshiftBuilderPrefixAndFailure;
    [Test] procedure LegacyPrefixesStillWork;
    [Test] procedure UnresolvedLabelStillFails;
    [Test] procedure ShortBranchRangeCheckStillApplies;
  end;

implementation

function V(ID: Integer; Width: TX86RegisterWidth = xrw512): TX86Operand;
begin
  Result := TX86Operand.RegOp(TX86RegisterRef.Vec(ID, Width));
end;

function K(ID: Integer): TX86Operand;
begin
  Result := TX86Operand.RegOp(TX86RegisterRef.Mask(ID));
end;

function G(ID: Integer; Width: TX86RegisterWidth = xrw32): TX86Operand;
begin
  Result := TX86Operand.RegOp(TX86RegisterRef.Gp(ID, Width));
end;

function M(const Address: TX86Address; Size: TX86MemorySize): TX86Operand;
begin
  Result := TX86Operand.MemOp(TX86MemoryOperand.Create(Address, Size));
end;

function Width(Length: TDbVectorLength): TX86RegisterWidth;
begin
  case Length of
    dbvl128: Result := xrw128;
    dbvl256: Result := xrw256;
    dbvl512: Result := xrw512;
  else
    raise Exception.Create('Unsupported vector width in Builder test');
  end;
end;

function Hint(Length: TDbVectorLength): TEvexVectorLengthHint;
begin
  case Length of
    dbvl128: Result := evlh128;
    dbvl256: Result := evlh256;
    dbvl512: Result := evlh512;
  else
    Result := evlhAuto;
  end;
end;

procedure TEvexBuilderTests.CheckBytes(const Expected, Actual: array of Byte);
var
  I: Integer;
begin
  Assert.AreEqual(Integer(Length(Expected)), Integer(Length(Actual)));
  for I := 0 to High(Expected) do Assert.AreEqual(Byte(Expected[I]), Byte(Actual[I]));
end;

procedure TEvexBuilderTests.Golden(const Name: string; Builder: TAsmBuilder; const Expected: array of Byte);
begin
  Assert.IsTrue(Name <> '');
  CheckBytes(Expected, Builder.Build);
  CheckBytes(Expected, Builder.Build);
  Assert.AreEqual(Integer(Length(Expected)), Builder.CodeSize);
end;

procedure TEvexBuilderTests.CheckPendingPrefix(Prefix, Mode: Integer);
const
  PermutationNames: array[0..21] of string = ('vpermi2d', 'vpermi2q', 'vpermi2ps', 'vpermi2pd', 'vpermt2d', 'vpermt2q', 'vpermt2ps', 'vpermt2pd', 'vpermd', 'vpermq', 'vpermps', 'vpermpd', 'vpermilps', 'vpermilpd', 'vunpcklps', 'vunpcklpd', 'vunpckhps', 'vunpckhpd', 'vpunpckldq', 'vpunpcklqdq', 'vpunpckhdq', 'vpunpckhqdq');
  FmaNames: array[0..35] of string = ('vfmadd132ps', 'vfmadd132pd', 'vfmadd213ps', 'vfmadd213pd', 'vfmadd231ps', 'vfmadd231pd', 'vfmsub132ps', 'vfmsub132pd', 'vfmsub213ps', 'vfmsub213pd', 'vfmsub231ps', 'vfmsub231pd', 'vfnmadd132ps', 'vfnmadd132pd', 'vfnmadd213ps', 'vfnmadd213pd', 'vfnmadd231ps', 'vfnmadd231pd', 'vfnmsub132ps', 'vfnmsub132pd', 'vfnmsub213ps', 'vfnmsub213pd', 'vfnmsub231ps', 'vfnmsub231pd', 'vfmaddsub132ps', 'vfmaddsub132pd', 'vfmaddsub213ps', 'vfmaddsub213pd', 'vfmaddsub231ps', 'vfmaddsub231pd', 'vfmsubadd132ps', 'vfmsubadd132pd', 'vfmsubadd213ps', 'vfmsubadd213pd', 'vfmsubadd231ps', 'vfmsubadd231pd');
  IntegerNames: array[0..30] of string = ('vpaddd', 'vpaddq', 'vpsubd', 'vpsubq', 'vpandd', 'vpandq', 'vpandnd', 'vpandnq', 'vpord', 'vporq', 'vpminsd', 'vpminsq', 'vpminud', 'vpminuq', 'vpmaxsd', 'vpmaxsq', 'vpmaxud', 'vpmaxuq', 'vpsllvd', 'vpsllvq', 'vpsrlvd', 'vpsrlvq', 'vpsravd', 'vpsravq', 'vprolvd', 'vprolvq', 'vprorvd', 'vprorvq', 'vpmulld', 'vpmuldq', 'vpmuludq');
  CompareNames: array[0..13] of string = ('vcmpps', 'vcmppd', 'vpcmpd', 'vpcmpq', 'vpcmpud', 'vpcmpuq', 'vpcmpeqd', 'vpcmpeqq', 'vpcmpgtd', 'vpcmpgtq', 'vptestmd', 'vptestmq', 'vptestnmd', 'vptestnmq');
  TupleNames: array[0..7] of string = ('vinsertf32x4', 'vinsertf64x4', 'vinserti32x4', 'vinserti64x4', 'vextractf32x4', 'vextractf64x4', 'vextracti32x4', 'vextracti64x4');
  DqNames: array[0..16] of string = ('vandps', 'vandpd', 'vandnps', 'vandnpd', 'vorps', 'vorpd', 'vxorps', 'vxorpd', 'vpmullq', 'vinsertf64x2', 'vinsertf32x8', 'vinserti64x2', 'vinserti32x8', 'vextractf64x2', 'vextractf32x8', 'vextracti64x2', 'vextracti32x8');
  DqConvertNames: array[0..11] of string = ('vcvtqq2pd', 'vcvtqq2ps', 'vcvtuqq2pd', 'vcvtuqq2ps', 'vcvtpd2qq', 'vcvtpd2uqq', 'vcvttpd2qq', 'vcvttpd2uqq', 'vcvtps2qq', 'vcvtps2uqq', 'vcvttps2qq', 'vcvttps2uqq');
  BwNames: array[0..21] of string = ('vpaddb', 'vpaddw', 'vpsubb', 'vpsubw', 'vpaddsb', 'vpaddsw', 'vpaddusb', 'vpaddusw', 'vpsubsb', 'vpsubsw', 'vpsubusb', 'vpsubusw', 'vpavgb', 'vpavgw', 'vpminsb', 'vpminsw', 'vpminub', 'vpminuw', 'vpmaxsb', 'vpmaxsw', 'vpmaxub', 'vpmaxuw');
  BwPackNames: array[0..14] of string = ('vpmullw', 'vpmulhw', 'vpmulhuw', 'vpmulhrsw', 'vpmaddwd', 'vpmaddubsw', 'vpacksswb', 'vpackuswb', 'vpackssdw', 'vpackusdw', 'vpunpcklbw', 'vpunpcklwd', 'vpunpckhbw', 'vpunpckhwd', 'vpshufb');
  BwKNames: array[0..7] of string = ('vpcmpeqb', 'vpcmpeqw', 'vpcmpgtb', 'vpcmpgtw', 'vpcmpb', 'vpcmpub', 'vpcmpw', 'vpcmpuw');
  BwShiftNames: array[0..5] of string = ('vpsllw', 'vpsrlw', 'vpsraw', 'vpsllvw', 'vpsrlvw', 'vpsravw');
  BwShuffleNames: array[0..2] of string = ('vpshufhw', 'vpshuflw', 'vpalignr');
  ByteNames: array[0..7] of string = ('vpbroadcastb', 'vpbroadcastw', 'vpbroadcastd', 'vpbroadcastq', 'vpabsb', 'vpabsw', 'vpabsd', 'vpabsq');
  VbmiNames: array[0..6] of string = ('vpermb', 'vpermi2b', 'vpermt2b', 'vpcompressb', 'vpcompressw', 'vpexpandb', 'vpexpandw');
  ShiftNames: array[0..11] of string = ('vpshldw', 'vpshldd', 'vpshldq', 'vpshrdw', 'vpshrdd', 'vpshrdq', 'vpshldvw', 'vpshldvd', 'vpshldvq', 'vpshrdvw', 'vpshrdvd', 'vpshrdvq');
var
  B: TAsmBuilder;
  Raised: Boolean;
begin
  B := TAsmBuilder.New;
  try
    B.Nop;
    case Prefix of
      0: B.Lock;
      1: B.Rep;
      2: B.Repe;
      3: B.Repne;
    end;
    Raised := False;
    try
      case Mode of
        0: B.Evex('vaddps', [V(0), V(1), V(2)]);
        1: B.Evex('vaddps', [V(0), V(1), V(2)], Default(TEvexOptions));
        2: B.Evex('invalid', []);
        3: B.Evex('invalid', [], Default(TEvexOptions));
        4: B.Opmask('kmovw', [K(1), G(0)]);
        5: B.Opmask('invalid', []);
        6..36: B.Evex(IntegerNames[Mode - 6], [V(0), V(1), V(2)]);
        37..67: B.Evex(IntegerNames[Mode - 37], [V(0), V(1), V(2)], Default(TEvexOptions));
        68..103: B.Evex(FmaNames[Mode - 68], [V(0), V(1), V(2)]);
        104..139: B.Evex(FmaNames[Mode - 104], [V(0), V(1), V(2)], Default(TEvexOptions));
        140..161: B.Evex(PermutationNames[Mode - 140], [V(0), V(1), V(2)]);
        162..183: B.Evex(PermutationNames[Mode - 162], [V(0), V(1), V(2)], Default(TEvexOptions));
        184..197: B.Evex(CompareNames[Mode - 184], [K(0), V(1), V(2)]);
        198..211: B.Evex(CompareNames[Mode - 198], [K(0), V(1), V(2)], Default(TEvexOptions));
        212..219: B.Evex(TupleNames[Mode - 212], [V(0), V(1), V(2)]);
        220..227: B.Evex(TupleNames[Mode - 220], [V(0), V(1), V(2)], Default(TEvexOptions));
        228..244: B.Evex(DqNames[Mode - 228], [V(0), V(1), V(2)]);
        245..261: B.Evex(DqNames[Mode - 245], [V(0), V(1), V(2)], Default(TEvexOptions));
        262..273: B.Evex(DqConvertNames[Mode - 262], [V(0), V(1)]);
        274..285: B.Evex(DqConvertNames[Mode - 274], [V(0), V(1)], Default(TEvexOptions));
        286..297: B.Evex(DqConvertNames[Mode - 286], [V(0), V(1)], Default(TEvexOptions), erNone, False, evlh512);
        298..319: B.Evex(BwNames[Mode - 298], [V(0), V(1), V(2)]);
        320..341: B.Evex(BwNames[Mode - 320], [V(0), V(1), V(2)], Default(TEvexOptions));
        342..356: B.Evex(BwPackNames[Mode - 342], [V(0), V(1), V(2)]);
        357..371: B.Evex(BwPackNames[Mode - 357], [V(0), V(1), V(2)], Default(TEvexOptions));
        372..379: B.Evex(BwKNames[Mode - 372], [K(0), V(1), V(2)]);
        380..387: B.Evex(BwKNames[Mode - 380], [K(0), V(1), V(2)], Default(TEvexOptions));
        388..393: B.Evex(BwShiftNames[Mode - 388], [V(0), V(1), V(2)]);
        394..399: B.Evex(BwShiftNames[Mode - 394], [V(0), V(1), V(2)], Default(TEvexOptions));
        400..401: B.Evex(BwShuffleNames[Mode - 400], [V(0), V(1), TX86Operand.ImmOp(7)]);
        402: B.Evex(BwShuffleNames[2], [V(0), V(1), V(2), TX86Operand.ImmOp(7)]);
        403..404: B.Evex(BwShuffleNames[Mode - 403], [V(0), V(1), TX86Operand.ImmOp(7)], Default(TEvexOptions));
        405: B.Evex(BwShuffleNames[2], [V(0), V(1), V(2), TX86Operand.ImmOp(7)], Default(TEvexOptions));
        406..413: B.Evex(ByteNames[Mode - 406], [V(0), V(1)]);
        414..421: B.Evex(ByteNames[Mode - 414], [V(0), V(1)], Default(TEvexOptions));
        422..424: B.Evex(VbmiNames[Mode - 422], [V(0), V(1), V(2)]);
        425..428: B.Evex(VbmiNames[Mode - 422], [V(0), V(1)]);
        429..431: B.Evex(VbmiNames[Mode - 429], [V(0), V(1), V(2)], Default(TEvexOptions));
        432..435: B.Evex(VbmiNames[Mode - 429], [V(0), V(1)], Default(TEvexOptions));
        436..441: B.Evex(ShiftNames[Mode - 436], [V(0), V(1), V(2), TX86Operand.ImmOp(7)]);
        442..447: B.Evex(ShiftNames[Mode - 442 + 6], [V(0), V(1), V(2)]);
        448..453: B.Evex(ShiftNames[Mode - 448], [V(0), V(1), V(2), TX86Operand.ImmOp(7)], Default(TEvexOptions));
        454..459: B.Evex(ShiftNames[Mode - 454 + 6], [V(0), V(1), V(2)], Default(TEvexOptions));
      end;
    except
      on E: EInvalidOpException do Raised := Pos('pending instruction prefix', E.Message) > 0;
    end;
    Assert.IsTrue(Raised, 'Expected pending prefix rejection before form selection');
    CheckBytes([$90], B.Build);
    B.Mov(RAX, RCX).Ret;
    CheckBytes([$90, $48, $8B, $C1, $C3], B.Build);
  finally
    B.Free;
  end;
end;

procedure TEvexBuilderTests.FluentDefaultEvexAndOpmask;
var
  B: TAsmBuilder;
begin
  B := TAsmBuilder.New;
  try
    Assert.IsTrue(B.Nop.Evex('VADDPS', [V(1), V(2), V(3)]).Opmask('KMOVW', [K(1), G(0)]).Ret = B);
    Golden('fluent', B, [$90, $62, $F1, $6C, $48, $58, $CB, $C5, $F8, $92, $C8, $C3]);
  finally
    B.Free;
  end;
end;

procedure TEvexBuilderTests.OptionsAndHighRegisters;
var
  B: TAsmBuilder;
  O: TEvexOptions;
begin
  B := TAsmBuilder.New;
  try
    O := Default(TEvexOptions);
    O.MaskID := 3;
    O.Zeroing := True;
    B.Evex('vaddps', [V(17, xrw128), V(18, xrw128), V(31, xrw128)], O);
    B.Evex('vaddpd', [V(17, xrw256), V(18, xrw256), V(31, xrw256)], O);
    B.Evex('vpxorq', [V(17), V(18), V(31)], O);
    Golden('high', B, [$62, $81, $6C, $83, $58, $CF, $62, $81, $ED, $A3, $58, $CF, $62, $81, $ED, $C3, $EF, $CF]);
  finally
    B.Free;
  end;
end;

procedure TEvexBuilderTests.AllRoundingModesForwarded;
var
  B: TAsmBuilder;
  O: TEvexOptions;
  R: TEvexRoundingMode;
begin
  B := TAsmBuilder.New;
  try
    O := Default(TEvexOptions);
    O.MaskID := 5;
    for R := erNearest to erTruncate do
    begin
      B.Reset.Evex('vaddps', [V(17), V(18), V(31)], O, R);
      CheckBytes(TEvexInstructionEncoder.Encode('vaddps', [V(17), V(18), V(31)], O, R), B.Build);
      B.Reset.Evex('vaddpd', [V(17), V(18), V(31)], O, R);
      CheckBytes(TEvexInstructionEncoder.Encode('vaddpd', [V(17), V(18), V(31)], O, R), B.Build);
    end;
  finally
    B.Free;
  end;
end;

procedure TEvexBuilderTests.StandaloneSaeForwarded;
var
  B: TAsmBuilder;
  O: TEvexOptions;
begin
  B := TAsmBuilder.New;
  try
    O := Default(TEvexOptions);
    O.MaskID := 1;
    B.Evex('vminps', [V(0), V(1), V(2)], O, erNone, True);
    O.Zeroing := True;
    B.Evex('vcvtps2pd', [V(17), V(18, xrw256)], O, erNone, True);
    Golden('sae', B, [$62, $F1, $74, $19, $5D, $C2, $62, $A1, $7C, $99, $5A, $CA]);
  finally
    B.Free;
  end;
end;

procedure TEvexBuilderTests.BroadcastAndHalfTuplesForwarded;
var
  B: TAsmBuilder;
  O: TEvexOptions;
begin
  B := TAsmBuilder.New;
  try
    O := Default(TEvexOptions);
    O.MaskID := 2;
    O.Zeroing := True;
    O.Broadcast := True;
    B.Evex('vaddps', [V(17), V(18), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(12, xrw64), 508), xms32)], O);
    O.Broadcast := False;
    B.Evex('vcvtps2pd', [V(17), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(12, xrw64), 4064), xms256)], O);
    Golden('tuples', B, [$62, $C1, $6C, $D2, $58, $4C, $24, $7F, $62, $C1, $7C, $CA, $5A, $4C, $24, $7F]);
  finally
    B.Free;
  end;
end;

procedure TEvexBuilderTests.VectorLengthHintForwarded;
var B: TAsmBuilder; O: TEvexOptions; Ops: TArray<TX86Operand>;
begin
  B := TAsmBuilder.New;
  try
    O := Default(TEvexOptions); O.MaskID := 1; O.Broadcast := True;
    Ops := TArray<TX86Operand>.Create(V(17, xrw128), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(13, xrw64), 64), xms64));
    B.Evex('vcvtqq2ps', Ops, O, erNone, False, evlh128);
    CheckBytes(TEvexInstructionEncoder.Encode('vcvtqq2ps', Ops, O, erNone, False, evlh128), B.Build);
    B.Reset.Evex('vcvtqq2ps', Ops, O, erNone, False, evlh256);
    CheckBytes(TEvexInstructionEncoder.Encode('vcvtqq2ps', Ops, O, erNone, False, evlh256), B.Build);
  finally
    B.Free;
  end;
end;

procedure TEvexBuilderTests.MixedWidthVsibForwarded;
var
  B: TAsmBuilder;
  O: TEvexOptions;
  A: TX86Address;
begin
  B := TAsmBuilder.New;
  try
    O := Default(TEvexOptions);
    O.MaskID := 2;
    A := TX86Address.BaseIndex(TX86RegisterRef.Gp(12, xrw64), TX86RegisterRef.Vec(31, xrw512), xs4, -512);
    B.Evex('vgatherqps', [V(17, xrw256), M(A, xms32)], O);
    A := TX86Address.BaseIndex(TX86RegisterRef.Gp(12, xrw64), TX86RegisterRef.Vec(31, xrw256), xs8, 1016);
    B.Evex('vscatterdpd', [M(A, xms64), V(17)], O);
    Golden('vsib', B, [$62, $82, $7D, $42, $93, $4C, $BC, $80, $62, $82, $FD, $42, $A2, $4C, $FC, $7F]);
  finally
    B.Free;
  end;
end;

procedure TEvexBuilderTests.OpmaskTransferDirections;
var
  B: TAsmBuilder;
begin
  B := TAsmBuilder.New;
  try
    B.Opmask('kmovw', [K(0), K(7)]).Opmask('kmovw', [K(7), G(15)]).Opmask('kmovw', [G(15), K(0)]);
    B.Opmask('kmovw', [K(1), M(TX86Address.BaseDisp(TX86RegisterRef.Gp(12, xrw64), 128), xms16)]);
    B.Opmask('kmovw', [M(TX86Address.BaseDisp(TX86RegisterRef.Gp(12, xrw64), -128), xms16), K(1)]);
    Golden('kmov', B, [$C5, $F8, $90, $C7, $C4, $C1, $78, $92, $FF, $C5, $78, $93, $F8, $C4, $C1, $78, $90, $8C, $24, $80, $00, $00, $00, $C4, $C1, $78, $91, $4C, $24, $80]);
  finally
    B.Free;
  end;
end;

procedure TEvexBuilderTests.ExistingHelperChainCoexists;
var
  B: TAsmBuilder;
begin
  B := TAsmBuilder.New;
  try
    B.Pxor(XMM0, XMM1).Vaddps(YMM0, YMM1, YMM2).Andn(RAX, RCX, RDX);
    B.Evex('vaddps', [V(0), V(1), V(2)]).Opmask('kmovw', [K(1), G(0)]).Ret;
    Golden('helpers', B, [$66, $0F, $EF, $C1, $C5, $F4, $58, $C2, $C4, $E2, $F0, $F2, $C2, $62, $F1, $74, $48, $58, $C2, $C5, $F8, $92, $C8, $C3]);
  finally
    B.Free;
  end;
end;

procedure TEvexBuilderTests.VexAndEvexRoutesStayDistinct;
var
  B: TAsmBuilder;
begin
  B := TAsmBuilder.New;
  try
    B.Vaddps(XMM0, XMM1, XMM2).Evex('vaddps', [V(0, xrw128), V(1, xrw128), V(2, xrw128)]);
    Golden('vexevex', B, [$C5, $F0, $58, $C2, $62, $F1, $74, $08, $58, $C2]);
  finally
    B.Free;
  end;
end;

procedure TEvexBuilderTests.ForwardBackwardIntegerFixups;
var
  B: TAsmBuilder;
  StartLabel, EndLabel: TLabel;
begin
  B := TAsmBuilder.New;
  try
    StartLabel := B.NewLabel;
    EndLabel := B.NewLabel;
    B.Bind(StartLabel).J(cond_JE, EndLabel).Opmask('kmovw', [K(1), G(0)]);
    B.Evex('vaddps', [V(0), V(1), V(2)]).Bind(EndLabel).J(cond_JMP, StartLabel).Ret;
    Golden('intlabels', B, [$0F, $84, $0A, $00, $00, $00, $C5, $F8, $92, $C8, $62, $F1, $74, $48, $58, $C2, $E9, $EB, $FF, $FF, $FF, $C3]);
  finally
    B.Free;
  end;
end;

procedure TEvexBuilderTests.StringLabelsAndCallFixups;
var
  B: TAsmBuilder;
begin
  B := TAsmBuilder.New;
  try
    B.CallLabel('sub').Evex('vaddps', [V(0), V(1), V(2)]).J(cond_JMP, 'done');
    B.Label_('sub').Opmask('kmovw', [K(1), G(0)]).Ret.Label_('done').Ret;
    Golden('stringlabels', B, [$E8, $0B, $00, $00, $00, $62, $F1, $74, $48, $58, $C2, $E9, $05, $00, $00, $00, $C5, $F8, $92, $C8, $C3, $C3]);
  finally
    B.Free;
  end;
end;

procedure TEvexBuilderTests.ShortBranchFixups;
var
  B: TAsmBuilder;
  StartLabel, EndLabel: TLabel;
begin
  B := TAsmBuilder.New;
  try
    StartLabel := B.NewLabel;
    EndLabel := B.NewLabel;
    B.Bind(StartLabel).Jrcxz(EndLabel).Evex('vaddps', [V(0), V(1), V(2)]).Loop(StartLabel).Bind(EndLabel).Ret;
    Golden('shortlabels', B, [$E3, $08, $62, $F1, $74, $48, $58, $C2, $E2, $F6, $C3]);
  finally
    B.Free;
  end;
end;

procedure TEvexBuilderTests.DataOffsetAndAlignment;
var
  B: TAsmBuilder;
  Bytes: TBytes;
  I, Offset: Integer;
begin
  B := TAsmBuilder.New;
  try
    B.EmitLabelOffset('data', $12345678).Evex('vaddps', [V(0), V(1), V(2)]).Opmask('kmovw', [K(1), G(0)]);
    B.AlignTo(32, $CC).Label_('data').Ret;
    Bytes := B.Build;
    Assert.AreEqual(Integer(33), B.CodeSize);
    Move(Bytes[0], Offset, SizeOf(Offset));
    Assert.AreEqual(Integer(32 xor $12345678), Offset);
    for I := 14 to 31 do Assert.AreEqual(Byte($CC), Byte(Bytes[I]));
    Assert.AreEqual(Byte($C3), Byte(Bytes[32]));
    CheckBytes(Bytes, B.Build);
  finally
    B.Free;
  end;
end;

procedure TEvexBuilderTests.NumericRipDisplacementUnchanged;
var
  B: TAsmBuilder;
begin
  B := TAsmBuilder.New;
  try
    B.Nop.Evex('vmovups', [V(17), M(TX86Address.Rip(64), xms512)]);
    B.Opmask('kmovw', [K(1), M(TX86Address.Rip(-128), xms16)]);
    Golden('rip', B, [$90, $62, $E1, $7C, $48, $10, $0D, $40, $00, $00, $00, $C5, $F8, $90, $0D, $80, $FF, $FF, $FF]);
  finally
    B.Free;
  end;
end;

procedure TEvexBuilderTests.InvalidEvexDoesNotAppend;
var
  B: TAsmBuilder;
  Raised: Boolean;
begin
  B := TAsmBuilder.New;
  try
    B.Nop;
    Raised := False;
    try B.Evex('not_an_instruction', [V(0), V(1), V(2)]); except on EX86EvexError do Raised := True; end;
    Assert.IsTrue(Raised);
    CheckBytes([$90], B.Build);
    Raised := False;
    try B.Evex('vaddps', [V(0), V(1, xrw128), V(2)]); except on EX86EvexError do Raised := True; end;
    Assert.IsTrue(Raised);
    CheckBytes([$90], B.Build);
    B.Opmask('kmovw', [K(1), G(0)]);
    Assert.AreEqual(Integer(5), B.CodeSize);
  finally
    B.Free;
  end;
end;

procedure TEvexBuilderTests.InvalidOpmaskDoesNotAppend;
var
  B: TAsmBuilder;
  Raised: Boolean;
begin
  B := TAsmBuilder.New;
  try
    B.Nop;
    Raised := False;
    try B.Opmask('not_an_instruction', [K(1), G(0)]); except on EX86OpmaskError do Raised := True; end;
    Assert.IsTrue(Raised);
    CheckBytes([$90], B.Build);
    Raised := False;
    try B.Opmask('kmovw', [K(1), G(0, xrw64)]); except on EX86OpmaskError do Raised := True; end;
    Assert.IsTrue(Raised);
    CheckBytes([$90], B.Build);
    B.Evex('vaddps', [V(0), V(1), V(2)]);
    Assert.AreEqual(Integer(7), B.CodeSize);
  finally
    B.Free;
  end;
end;

procedure TEvexBuilderTests.InvalidEvexOptionsDoNotAppend;
var
  B: TAsmBuilder;
  O: TEvexOptions;
  I: Integer;
  Raised: Boolean;
begin
  B := TAsmBuilder.New;
  try
    B.Nop;
    for I := 0 to 4 do
    begin
      O := Default(TEvexOptions);
      if I = 0 then O.Zeroing := True;
      if I = 1 then O.MaskID := 8;
      if I = 2 then O.Broadcast := True;
      Raised := False;
      try
        case I of
          3: B.Evex('vpxord', [V(0), V(1), V(2)], O, erNearest);
          4: B.Evex('vaddps', [V(0), V(1), V(2)], O, erNone, True);
        else
          B.Evex('vaddps', [V(0), V(1), V(2)], O);
        end;
      except
        on EX86EvexError do Raised := True;
      end;
      Assert.IsTrue(Raised);
      CheckBytes([$90], B.Build);
    end;
  finally
    B.Free;
  end;
end;

procedure TEvexBuilderTests.PendingPrefixesRejectedByBothEvexOverloads;
var
  P, Mode: Integer;
begin
  for P := 0 to 3 do
    for Mode := 0 to 3 do CheckPendingPrefix(P, Mode);
  for P := 0 to 3 do
    for Mode := 6 to 459 do CheckPendingPrefix(P, Mode);
end;

procedure TEvexBuilderTests.PendingPrefixesRejectedByOpmask;
var
  P: Integer;
begin
  for P := 0 to 3 do
  begin
    CheckPendingPrefix(P, 4);
    CheckPendingPrefix(P, 5);
  end;
end;

procedure TEvexBuilderTests.FailuresPreserveExistingFixups;
var
  B: TAsmBuilder;
  L: TLabel;
  Raised: Boolean;
begin
  B := TAsmBuilder.New;
  try
    L := B.NewLabel;
    B.J(cond_JMP, L).Lock;
    Raised := False;
    try B.Evex('invalid', []); except on EInvalidOpException do Raised := True; end;
    Assert.IsTrue(Raised);
    Assert.AreEqual(Integer(5), B.CodeSize);
    Raised := False;
    try B.Opmask('kmovw', [K(1), V(0)]); except on EX86OpmaskError do Raised := True; end;
    Assert.IsTrue(Raised);
    Assert.AreEqual(Integer(5), B.CodeSize);
    B.Evex('vaddps', [V(0), V(1), V(2)]).Bind(L).Ret;
    Golden('forward', B, [$E9, $06, $00, $00, $00, $62, $F1, $74, $48, $58, $C2, $C3]);
  finally
    B.Free;
  end;
end;

procedure TEvexBuilderTests.OptionsAreNotSticky;
var
  B: TAsmBuilder;
  O: TEvexOptions;
  Expected, Plain, Actual: TBytes;
  I: Integer;
begin
  B := TAsmBuilder.New;
  try
    O := Default(TEvexOptions);
    O.MaskID := 7;
    O.Zeroing := True;
    Expected := TEvexInstructionEncoder.Encode('vaddps', [V(0), V(1), V(2)], O, erUp);
    Plain := TEvexInstructionEncoder.Encode('vaddps', [V(0), V(1), V(2)]);
    B.Evex('vaddps', [V(0), V(1), V(2)], O, erUp).Evex('vaddps', [V(0), V(1), V(2)]);
    Actual := B.Build;
    Assert.AreEqual(Integer(Length(Expected) + Length(Plain)), Integer(Length(Actual)));
    for I := 0 to High(Expected) do Assert.AreEqual(Byte(Expected[I]), Byte(Actual[I]));
    for I := 0 to High(Plain) do Assert.AreEqual(Byte(Plain[I]), Byte(Actual[Length(Expected) + I]));
    Assert.AreEqual(Byte(7), Byte(O.MaskID));
    Assert.IsTrue(O.Zeroing);
  finally
    B.Free;
  end;
end;

procedure TEvexBuilderTests.ResetClearsBytesFixupsAndPrefixes;
var
  B: TAsmBuilder;
begin
  B := TAsmBuilder.New;
  try
    B.J(cond_JMP, 'old').Evex('vaddps', [V(0), V(1), V(2)]).Opmask('kmovw', [K(1), G(0)]).Rep;
    Assert.IsTrue(B.Reset = B);
    Assert.AreEqual(Integer(0), B.CodeSize);
    B.Evex('vaddps', [V(0), V(1), V(2)]).Opmask('kmovw', [K(1), G(0)]);
    Assert.AreEqual(Integer(10), B.CodeSize);
    B.Reset.Ret;
    CheckBytes([$C3], B.Build);
  finally
    B.Free;
  end;
end;

procedure TEvexBuilderTests.BuildSnapshotsRemainIndependent;
var
  B: TAsmBuilder;
  First, Second: TBytes;
begin
  B := TAsmBuilder.New;
  try
    B.Evex('vaddps', [V(0), V(1), V(2)]);
    First := B.Build;
    Second := B.Build;
    First[0] := $CC;
    CheckBytes(TEvexInstructionEncoder.Encode('vaddps', [V(0), V(1), V(2)]), B.Build);
    Assert.AreEqual(Byte($62), Byte(Second[0]));
    B.Opmask('kmovw', [K(1), G(0)]);
    Assert.AreEqual(Integer(6), Integer(Length(Second)));
    Assert.AreEqual(Integer(10), B.CodeSize);
  finally
    B.Free;
  end;
end;

procedure TEvexBuilderTests.BuilderInstancesAreIndependent;
var
  A, B: TAsmBuilder;
begin
  A := TAsmBuilder.New;
  B := TAsmBuilder.New;
  try
    A.Evex('vaddps', [V(0), V(1), V(2)]);
    B.Opmask('kmovw', [K(1), G(0)]);
    A.Reset;
    Assert.AreEqual(Integer(0), A.CodeSize);
    CheckBytes(TOpmaskInstructionEncoder.Encode('kmovw', [K(1), G(0)]), B.Build);
  finally
    B.Free;
    A.Free;
  end;
end;

procedure TEvexBuilderTests.BufferGrowthKeepsMixedBytes;
var
  B: TAsmBuilder;
  A, KCode, Actual: TBytes;
  I, J, Offset: Integer;
begin
  B := TAsmBuilder.New;
  try
    A := TEvexInstructionEncoder.Encode('vaddps', [V(0), V(1), V(2)]);
    KCode := TOpmaskInstructionEncoder.Encode('kmovw', [K(1), G(0)]);
    for I := 0 to 511 do B.Evex('vaddps', [V(0), V(1), V(2)]).Opmask('kmovw', [K(1), G(0)]);
    Actual := B.Build;
    Assert.AreEqual(Integer(512 * (Length(A) + Length(KCode))), Integer(Length(Actual)));
    Offset := 0;
    for I := 0 to 511 do
    begin
      for J := 0 to High(A) do Assert.AreEqual(Byte(A[J]), Byte(Actual[Offset + J]));
      Inc(Offset, Length(A));
      for J := 0 to High(KCode) do Assert.AreEqual(Byte(KCode[J]), Byte(Actual[Offset + J]));
      Inc(Offset, Length(KCode));
    end;
  finally
    B.Free;
  end;
end;

procedure TEvexBuilderTests.AllEvexFormsThroughBuilder;
var
  B: TAsmBuilder;
  F: PEvexDbForm;
  I: Integer;
  O: TEvexOptions;
  A: TX86Address;
  Rm: TX86Operand;
  Ops: TArray<TX86Operand>;
begin
  B := TAsmBuilder.New;
  try
    for I := 0 to TEvexInstructionDb.FormCount - 1 do
    begin
      F := TEvexInstructionDb.Form(I);
      O := Default(TEvexOptions);
      O.MaskID := 1;
      if F^.Layout in [eolKrm, eolM2v] then O.MaskID := 0;
      O.Broadcast := F^.RmKind = ermBroadcast;
      if F^.RmKind = ermRegister then Rm := V(2, Width(F^.RmRegisterLength))
      else
      begin
        A := TX86Address.BaseDisp(TX86RegisterRef.Gp(12, xrw64), 64);
        if F^.RmKind = ermVsib then
          A := TX86Address.BaseIndex(TX86RegisterRef.Gp(12, xrw64), TX86RegisterRef.Vec(3, Width(F^.VsibIndexLength)), xs4, 64);
        Rm := M(A, F^.RmSize);
      end;
      case F^.Layout of
        eolRvm: Ops := TArray<TX86Operand>.Create(V(0, Width(F^.RegisterLength)), V(1, Width(F^.VectorLength)), Rm);
        eolRmi, eolVmi: Ops := TArray<TX86Operand>.Create(V(0, Width(F^.RegisterLength)), Rm, TX86Operand.ImmOp(27));
        eolRvmi: Ops := TArray<TX86Operand>.Create(V(0, Width(F^.RegisterLength)), V(1, Width(F^.VectorLength)), Rm, TX86Operand.ImmOp(27));
        eolMri: Ops := TArray<TX86Operand>.Create(Rm, V(1, Width(F^.RegisterLength)), TX86Operand.ImmOp(27));
        eolKvm: Ops := TArray<TX86Operand>.Create(K(0), V(1, Width(F^.VectorLength)), Rm);
        eolKvmi: Ops := TArray<TX86Operand>.Create(K(0), V(1, Width(F^.VectorLength)), Rm, TX86Operand.ImmOp(27));
        eolKrm: Ops := TArray<TX86Operand>.Create(K(0), V(2, Width(F^.VectorLength)));
        eolM2v: Ops := TArray<TX86Operand>.Create(V(0, Width(F^.VectorLength)), K(2));
        eolRm, eolGather: Ops := TArray<TX86Operand>.Create(V(0, Width(F^.RegisterLength)), Rm);
        eolMr, eolRr, eolScatter: Ops := TArray<TX86Operand>.Create(Rm, V(0, Width(F^.RegisterLength)));
      else
        raise Exception.Create('Unsupported EVEX test layout');
      end;
      B.Reset.Evex(TEvexInstructionDb.MnemonicName(F^.MnemonicIndex), Ops, O, erNone, False, Hint(F^.VectorLength));
      CheckBytes(TEvexInstructionEncoder.EncodeForm(I, Ops, O), B.Build);
    end;
  finally
    B.Free;
  end;
end;

procedure TEvexBuilderTests.KshiftBuilderPrefixAndFailure;
var
  B: TAsmBuilder;
  I: Integer;
  Raised: Boolean;
  Ops: TArray<TX86Operand>;
begin
  B := TAsmBuilder.New;
  try
    SetLength(Ops, 3);
    Ops[0] := K(1);
    Ops[1] := K(2);
    Ops[2] := TX86Operand.ImmOp(7);
    for I := 0 to 3 do
    begin
      B.Reset.Nop;
      case I of
        0: B.Lock;
        1: B.Rep;
        2: B.Repe;
        3: B.Repne;
      end;
      Raised := False;
      try B.Opmask('kshiftlw', Ops); except on E: EInvalidOpException do Raised := Pos('pending instruction prefix', E.Message) > 0; end;
      Assert.IsTrue(Raised);
      CheckBytes([$90], B.Build);
    end;
    B.Reset.Nop;
    Raised := False;
    try B.Opmask('kshiftlw', [K(1), K(2), TX86Operand.ImmOp(256)]); except on EX86OpmaskError do Raised := True; end;
    Assert.IsTrue(Raised);
    CheckBytes([$90], B.Build);
    B.Reset.Opmask('kshiftlw', Ops);
    CheckBytes(TOpmaskInstructionEncoder.Encode('kshiftlw', Ops), B.Build);
  finally
    B.Free;
  end;
end;

procedure TEvexBuilderTests.AllOpmaskFormsThroughBuilder;
var
  B: TAsmBuilder;
  F: POpmaskDbForm;
  I, J: Integer;
  Ops: TArray<TX86Operand>;
begin
  B := TAsmBuilder.New;
  try
    for I := 0 to TOpmaskInstructionDb.FormCount - 1 do
    begin
      F := TOpmaskInstructionDb.Form(I);
      SetLength(Ops, F^.OperandCount);
      for J := 0 to High(Ops) do
        case F^.Operands[J] of
          ookMask: Ops[J] := K(J);
          ookImm8: Ops[J] := TX86Operand.ImmOp(127);
          ookGp32: Ops[J] := G(15);
          ookGp64: Ops[J] := G(15, xrw64);
          ookMemory8: Ops[J] := M(TX86Address.BaseDisp(TX86RegisterRef.Gp(12, xrw64), 64), xms8);
          ookMemory32: Ops[J] := M(TX86Address.BaseDisp(TX86RegisterRef.Gp(12, xrw64), 64), xms32);
          ookMemory64: Ops[J] := M(TX86Address.BaseDisp(TX86RegisterRef.Gp(12, xrw64), 64), xms64);
          ookMemory16: Ops[J] := M(TX86Address.BaseDisp(TX86RegisterRef.Gp(12, xrw64), 64), xms16);
        else
          raise Exception.Create('Unsupported opmask test operand');
        end;
      B.Reset.Opmask(TOpmaskInstructionDb.MnemonicName(F^.MnemonicIndex), Ops);
      CheckBytes(TOpmaskInstructionEncoder.EncodeForm(I, Ops), B.Build);
    end;
  finally
    B.Free;
  end;
end;

procedure TEvexBuilderTests.LegacyPrefixesStillWork;
var
  B: TAsmBuilder;
begin
  B := TAsmBuilder.New;
  try
    B.Evex('vaddps', [V(0), V(1), V(2)]).Lock.Add(QWordPtr(ridRAX), RCX).Rep.Movsb;
    B.Opmask('kmovw', [K(1), G(0)]).Ret;
    Golden('legacy', B, [$62, $F1, $74, $48, $58, $C2, $F0, $48, $01, $08, $F3, $A4, $C5, $F8, $92, $C8, $C3]);
  finally
    B.Free;
  end;
end;

procedure TEvexBuilderTests.UnresolvedLabelStillFails;
var
  B: TAsmBuilder;
  L: TLabel;
  Raised: Boolean;
begin
  B := TAsmBuilder.New;
  try
    L := B.NewLabel;
    B.J(cond_JMP, L).Evex('vaddps', [V(0), V(1), V(2)]);
    Raised := False;
    try B.Build; except on E: Exception do Raised := Pos('referenced but never defined', E.Message) > 0; end;
    Assert.IsTrue(Raised);
    Assert.AreEqual(Integer(11), B.CodeSize);
    B.Bind(L).Ret;
    Golden('forward', B, [$E9, $06, $00, $00, $00, $62, $F1, $74, $48, $58, $C2, $C3]);
  finally
    B.Free;
  end;
end;

procedure TEvexBuilderTests.ShortBranchRangeCheckStillApplies;
var
  B: TAsmBuilder;
  L: TLabel;
  I: Integer;
  Raised: Boolean;
begin
  B := TAsmBuilder.New;
  try
    L := B.NewLabel;
    B.Jrcxz(L);
    for I := 1 to 32 do B.Evex('vaddps', [V(0), V(1), V(2)]);
    B.Bind(L).Ret;
    Raised := False;
    try B.Build; except on E: Exception do Raised := Pos('range', LowerCase(E.Message)) > 0; end;
    Assert.IsTrue(Raised);
    Assert.AreEqual(Integer(195), B.CodeSize);
    B.Reset.Opmask('kmovw', [K(1), G(0)]);
    CheckBytes(TOpmaskInstructionEncoder.Encode('kmovw', [K(1), G(0)]), B.Build);
  finally
    B.Free;
  end;
end;

initialization
  TDUnitX.RegisterTestFixture(TEvexBuilderTests);

end.
