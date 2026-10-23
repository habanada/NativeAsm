{ NativeASM | Copyright (c) 2026 Selahattin Erkoc }
{ SPDX-License-Identifier: MIT }
unit NativeAsm.Tests.CpuFeatures;

interface

uses
  System.SysUtils,
  DUnitX.TestFramework,
  NativeAsm.CpuFeatures;

type
  [TestFixture]
  TCpuFeaturesTests = class
  private
    function ExpectedHardwareSupport(Feature: TCpuFeature): Boolean;
    function ExpectedSupport(Feature: TCpuFeature): Boolean;
  public
    [Test] procedure FeatureNamesAreExact;
    [Test] procedure FeatureNamesAreUnique;
    [Test] procedure FeatureOrdinalsAreStable;
    [Test] procedure EveryHardwareFeatureMatchesDirectCpuid;
    [Test] procedure EveryUsableFeatureMatchesDirectState;
    [Test] procedure HardwareAndUsableViewsAreConsistent;
    [Test] procedure SimdDbFeatureGroupsAreRepresented;
    [Test] procedure LegacyFacadesMatchCentralModel;
    [Test] procedure RepeatedQueriesAreStable;
    [Test] procedure QueryOrderDoesNotChangeResults;
  end;

implementation

uses
  NativeAsm.Builder,
  NativeAsm.Extensions,
  NativeAsm.Avx.Cpu,
  NativeAsm.Bmi.Cpu,
  NativeAsm.Simd.Db;

function ReadXcr0Direct: UInt64;
var
  B: TAsmBuilder;
  Exe: TExecutableCode;
begin
  B := TAsmBuilder.New;
  try
    B.EmitBytes([$31, $C9, $0F, $01, $D0, $48, $C1, $E2, $20, $48, $09, $D0, $C3]);
    Exe := TExecutableCode.FromBuilder(B);
    try
      Result := Exe.Run;
    finally
      Exe.Free;
    end;
  finally
    B.Free;
  end;
end;

function TCpuFeaturesTests.ExpectedHardwareSupport(Feature: TCpuFeature): Boolean;
var
  R: System.TCPUIDRec;
begin
  Result := False;
  case Feature of
    cfAES, cfSSE2, cfSSE3, cfSSSE3, cfSSE41, cfSSE42, cfPOPCNT, cfPCLMULQDQ, cfRDRAND, cfCLFLUSH, cfFXSR, cfXSAVE, cfOSXSAVE, cfAVX, cfFMA:
      begin
        R := System.GetCPUID(0);
        if R.EAX < 1 then Exit;
        R := System.GetCPUID(1);
        case Feature of
          cfAES: Result := (R.ECX and $02000000) <> 0;
          cfSSE2: Result := (R.EDX and $04000000) <> 0;
          cfSSE3: Result := (R.ECX and $00000001) <> 0;
          cfSSSE3: Result := (R.ECX and $00000200) <> 0;
          cfSSE41: Result := (R.ECX and $00080000) <> 0;
          cfSSE42: Result := (R.ECX and $00100000) <> 0;
          cfPOPCNT: Result := (R.ECX and $00800000) <> 0;
          cfPCLMULQDQ: Result := (R.ECX and $00000002) <> 0;
          cfRDRAND: Result := (R.ECX and $40000000) <> 0;
          cfCLFLUSH: Result := (R.EDX and $00080000) <> 0;
          cfFXSR: Result := (R.EDX and $01000000) <> 0;
          cfXSAVE: Result := (R.ECX and $04000000) <> 0;
          cfOSXSAVE: Result := (R.ECX and $08000000) <> 0;
          cfAVX: Result := (R.ECX and $10000000) <> 0;
          cfFMA: Result := (R.ECX and $00001000) <> 0;
        end;
      end;
    cfSHA, cfBMI1, cfBMI2, cfAVX2, cfRDSEED, cfRDPID, cfFSGSBASE, cfCLFLUSHOPT, cfCLWB, cfPREFETCHWT1, cfSERIALIZE, cfPKU, cfOSPKE:
      begin
        R := System.GetCPUID(0);
        if R.EAX < 7 then Exit;
        R := System.GetCPUID(7, 0);
        case Feature of
          cfSHA: Result := (R.EBX and $20000000) <> 0;
          cfBMI1: Result := (R.EBX and $00000008) <> 0;
          cfBMI2: Result := (R.EBX and $00000100) <> 0;
          cfAVX2: Result := (R.EBX and $00000020) <> 0;
          cfRDSEED: Result := (R.EBX and $00040000) <> 0;
          cfRDPID: Result := (R.ECX and $00400000) <> 0;
          cfFSGSBASE: Result := (R.EBX and $00000001) <> 0;
          cfCLFLUSHOPT: Result := (R.EBX and $00800000) <> 0;
          cfCLWB: Result := (R.EBX and $01000000) <> 0;
          cfPREFETCHWT1: Result := (R.ECX and $00000001) <> 0;
          cfSERIALIZE: Result := (R.EDX and $00004000) <> 0;
          cfPKU: Result := (R.ECX and $00000008) <> 0;
          cfOSPKE: Result := (R.ECX and $00000010) <> 0;
        end;
      end;
    cfXSAVEOPT, cfXSAVEC, cfXSAVES:
      begin
        R := System.GetCPUID(0);
        if R.EAX < $0D then Exit;
        R := System.GetCPUID($0D, 1);
        case Feature of
          cfXSAVEOPT: Result := (R.EAX and $00000001) <> 0;
          cfXSAVEC: Result := (R.EAX and $00000002) <> 0;
          cfXSAVES: Result := (R.EAX and $00000008) <> 0;
        end;
      end;
    cfLZCNT, cfSSE4A, cfPREFETCHW:
      begin
        R := System.GetCPUID($80000000);
        if R.EAX < $80000001 then Exit;
        R := System.GetCPUID($80000001);
        case Feature of
          cfLZCNT: Result := (R.ECX and $00000020) <> 0;
          cfSSE4A: Result := (R.ECX and $00000040) <> 0;
          cfPREFETCHW: Result := (R.ECX and $00000100) <> 0;
        end;
      end;
  end;
end;

function TCpuFeaturesTests.ExpectedSupport(Feature: TCpuFeature): Boolean;
var
  Xcr0: UInt64;
  AvxUsable: Boolean;
begin
  if not (Feature in [cfAVX, cfAVX2, cfFMA]) then Exit(ExpectedHardwareSupport(Feature));
  AvxUsable := ExpectedHardwareSupport(cfXSAVE) and ExpectedHardwareSupport(cfOSXSAVE) and ExpectedHardwareSupport(cfAVX);
  if AvxUsable then
  begin
    Xcr0 := ReadXcr0Direct;
    AvxUsable := (Xcr0 and $6) = $6;
  end;
  case Feature of
    cfAVX: Result := AvxUsable;
    cfAVX2: Result := AvxUsable and ExpectedHardwareSupport(cfAVX2);
    cfFMA: Result := AvxUsable and ExpectedHardwareSupport(cfFMA);
  else
    Result := False;
  end;
end;

procedure TCpuFeaturesTests.FeatureNamesAreExact;
begin
  Assert.IsTrue(TCpuFeatures.Name(cfAES) = 'AES');
  Assert.IsTrue(TCpuFeatures.Name(cfSHA) = 'SHA');
  Assert.IsTrue(TCpuFeatures.Name(cfLZCNT) = 'LZCNT');
  Assert.IsTrue(TCpuFeatures.Name(cfBMI1) = 'BMI1');
  Assert.IsTrue(TCpuFeatures.Name(cfSSE2) = 'SSE2');
  Assert.IsTrue(TCpuFeatures.Name(cfSSSE3) = 'SSSE3');
  Assert.IsTrue(TCpuFeatures.Name(cfSSE42) = 'SSE4.2');
  Assert.IsTrue(TCpuFeatures.Name(cfPOPCNT) = 'POPCNT');
  Assert.IsTrue(TCpuFeatures.Name(cfPCLMULQDQ) = 'PCLMULQDQ');
  Assert.IsTrue(TCpuFeatures.Name(cfRDRAND) = 'RDRAND');
  Assert.IsTrue(TCpuFeatures.Name(cfRDSEED) = 'RDSEED');
  Assert.IsTrue(TCpuFeatures.Name(cfRDPID) = 'RDPID');
  Assert.IsTrue(TCpuFeatures.Name(cfFSGSBASE) = 'FSGSBASE');
  Assert.IsTrue(TCpuFeatures.Name(cfCLFLUSH) = 'CLFLUSH');
  Assert.IsTrue(TCpuFeatures.Name(cfCLFLUSHOPT) = 'CLFLUSHOPT');
  Assert.IsTrue(TCpuFeatures.Name(cfCLWB) = 'CLWB');
  Assert.IsTrue(TCpuFeatures.Name(cfPREFETCHW) = 'PREFETCHW');
  Assert.IsTrue(TCpuFeatures.Name(cfPREFETCHWT1) = 'PREFETCHWT1');
  Assert.IsTrue(TCpuFeatures.Name(cfSERIALIZE) = 'SERIALIZE');
  Assert.IsTrue(TCpuFeatures.Name(cfPKU) = 'PKU');
  Assert.IsTrue(TCpuFeatures.Name(cfOSPKE) = 'OSPKE');
  Assert.IsTrue(TCpuFeatures.Name(cfFXSR) = 'FXSR');
  Assert.IsTrue(TCpuFeatures.Name(cfXSAVE) = 'XSAVE');
  Assert.IsTrue(TCpuFeatures.Name(cfOSXSAVE) = 'OSXSAVE');
  Assert.IsTrue(TCpuFeatures.Name(cfXSAVEOPT) = 'XSAVEOPT');
  Assert.IsTrue(TCpuFeatures.Name(cfXSAVEC) = 'XSAVEC');
  Assert.IsTrue(TCpuFeatures.Name(cfXSAVES) = 'XSAVES');
  Assert.IsTrue(TCpuFeatures.Name(cfAVX) = 'AVX');
  Assert.IsTrue(TCpuFeatures.Name(cfAVX2) = 'AVX2');
  Assert.IsTrue(TCpuFeatures.Name(cfFMA) = 'FMA');
  Assert.IsTrue(TCpuFeatures.Name(cfBMI2) = 'BMI2');
  Assert.IsTrue(TCpuFeatures.Name(cfSSE3) = 'SSE3');
  Assert.IsTrue(TCpuFeatures.Name(cfSSE41) = 'SSE4.1');
  Assert.IsTrue(TCpuFeatures.Name(cfSSE4A) = 'SSE4A');
end;

procedure TCpuFeaturesTests.FeatureNamesAreUnique;
var
  A, B: TCpuFeature;
begin
  for A := Low(TCpuFeature) to High(TCpuFeature) do
    for B := Low(TCpuFeature) to High(TCpuFeature) do
      if A <> B then Assert.IsTrue(not SameText(TCpuFeatures.Name(A), TCpuFeatures.Name(B)), TCpuFeatures.Name(A) + ' duplicates ' + TCpuFeatures.Name(B));
end;

procedure TCpuFeaturesTests.FeatureOrdinalsAreStable;
begin
  Assert.IsTrue(Ord(cfAES) = 0);
  Assert.IsTrue(Ord(cfXSAVES) = 26);
  Assert.IsTrue(Ord(cfAVX) = 27);
  Assert.IsTrue(Ord(cfAVX2) = 28);
  Assert.IsTrue(Ord(cfFMA) = 29);
  Assert.IsTrue(Ord(cfBMI2) = 30);
  Assert.IsTrue(Ord(cfSSE3) = 31);
  Assert.IsTrue(Ord(cfSSE41) = 32);
  Assert.IsTrue(Ord(cfSSE4A) = 33);
end;

procedure TCpuFeaturesTests.EveryHardwareFeatureMatchesDirectCpuid;
var
  Feature: TCpuFeature;
begin
  for Feature := Low(TCpuFeature) to High(TCpuFeature) do
    Assert.IsTrue(TCpuFeatures.HardwareSupports(Feature) = ExpectedHardwareSupport(Feature), 'Hardware mismatch for ' + TCpuFeatures.Name(Feature));
end;

procedure TCpuFeaturesTests.EveryUsableFeatureMatchesDirectState;
var
  Feature: TCpuFeature;
begin
  for Feature := Low(TCpuFeature) to High(TCpuFeature) do
    Assert.IsTrue(TCpuFeatures.Supports(Feature) = ExpectedSupport(Feature), 'Usability mismatch for ' + TCpuFeatures.Name(Feature));
end;

procedure TCpuFeaturesTests.HardwareAndUsableViewsAreConsistent;
var
  Feature: TCpuFeature;
begin
  for Feature := Low(TCpuFeature) to High(TCpuFeature) do
    if Feature in [cfAVX, cfAVX2, cfFMA] then
      Assert.IsTrue(not TCpuFeatures.Supports(Feature) or TCpuFeatures.HardwareSupports(Feature))
    else
      Assert.IsTrue(TCpuFeatures.Supports(Feature) = TCpuFeatures.HardwareSupports(Feature));
end;

procedure TCpuFeaturesTests.SimdDbFeatureGroupsAreRepresented;
var
  I: Integer;
  HasSse3, HasSse41, HasSse4A: Boolean;
begin
  HasSse3 := False;
  HasSse41 := False;
  HasSse4A := False;
  for I := 0 to TSimdInstructionDb.FormCount - 1 do
    case TSimdInstructionDb.Form(I)^.Extension of
      seSSE3: HasSse3 := True;
      seSSE41: HasSse41 := True;
      seSSE4A: HasSse4A := True;
    end;
  Assert.IsTrue(HasSse3);
  Assert.IsTrue(HasSse41);
  Assert.IsTrue(HasSse4A);
end;

procedure TCpuFeaturesTests.LegacyFacadesMatchCentralModel;
var
  CentralAvx: TCpuAvxStatus;
  LegacyAvx: TAvxCpuStatus;
  CentralBmi: TCpuBmiStatus;
  LegacyBmi: TBmiCpuStatus;
begin
  CentralAvx := TCpuFeatures.QueryAvx;
  LegacyAvx := TAvxCpuFeatures.Query;
  Assert.IsTrue(LegacyAvx.CpuXsave = CentralAvx.CpuXsave);
  Assert.IsTrue(LegacyAvx.OsXsave = CentralAvx.OsXsave);
  Assert.IsTrue(LegacyAvx.CpuAvx = CentralAvx.CpuAvx);
  Assert.IsTrue(LegacyAvx.CpuAvx2 = CentralAvx.CpuAvx2);
  Assert.IsTrue(LegacyAvx.CpuFma = CentralAvx.CpuFma);
  Assert.IsTrue(LegacyAvx.Xcr0 = CentralAvx.Xcr0);
  Assert.IsTrue(LegacyAvx.XmmState = CentralAvx.XmmState);
  Assert.IsTrue(LegacyAvx.YmmState = CentralAvx.YmmState);
  Assert.IsTrue(TAvxCpuFeatures.SupportsAvx = TCpuFeatures.Supports(cfAVX));
  Assert.IsTrue(TAvxCpuFeatures.SupportsAvx2 = TCpuFeatures.Supports(cfAVX2));
  Assert.IsTrue(TAvxCpuFeatures.SupportsFma = TCpuFeatures.Supports(cfFMA));
  CentralBmi := TCpuFeatures.QueryBmi;
  LegacyBmi := TBmiCpuFeatures.Query;
  Assert.IsTrue(LegacyBmi.CpuBmi1 = CentralBmi.CpuBmi1);
  Assert.IsTrue(LegacyBmi.CpuBmi2 = CentralBmi.CpuBmi2);
  Assert.IsTrue(TBmiCpuFeatures.SupportsBmi1 = TCpuFeatures.Supports(cfBMI1));
  Assert.IsTrue(TBmiCpuFeatures.SupportsBmi2 = TCpuFeatures.Supports(cfBMI2));
end;

procedure TCpuFeaturesTests.RepeatedQueriesAreStable;
var
  Feature: TCpuFeature;
  Hardware, Usable: Boolean;
  I: Integer;
begin
  for Feature := Low(TCpuFeature) to High(TCpuFeature) do
  begin
    Hardware := TCpuFeatures.HardwareSupports(Feature);
    Usable := TCpuFeatures.Supports(Feature);
    for I := 1 to 512 do
    begin
      Assert.IsTrue(TCpuFeatures.HardwareSupports(Feature) = Hardware, 'Unstable hardware result for ' + TCpuFeatures.Name(Feature));
      Assert.IsTrue(TCpuFeatures.Supports(Feature) = Usable, 'Unstable usable result for ' + TCpuFeatures.Name(Feature));
    end;
  end;
end;

procedure TCpuFeaturesTests.QueryOrderDoesNotChangeResults;
var
  ExpectedHardware, ExpectedUsable: array[TCpuFeature] of Boolean;
  Feature: TCpuFeature;
  I: Integer;
begin
  for Feature := Low(TCpuFeature) to High(TCpuFeature) do
  begin
    ExpectedHardware[Feature] := TCpuFeatures.HardwareSupports(Feature);
    ExpectedUsable[Feature] := TCpuFeatures.Supports(Feature);
  end;
  for I := 1 to 128 do
    for Feature := High(TCpuFeature) downto Low(TCpuFeature) do
    begin
      Assert.IsTrue(TCpuFeatures.HardwareSupports(Feature) = ExpectedHardware[Feature]);
      Assert.IsTrue(TCpuFeatures.Supports(Feature) = ExpectedUsable[Feature]);
    end;
end;

initialization
  TDUnitX.RegisterTestFixture(TCpuFeaturesTests);

end.
