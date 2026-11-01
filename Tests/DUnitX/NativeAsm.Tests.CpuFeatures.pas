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
    function CompleteAvx512Status: TCpuAvx512Status;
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
    [Test] procedure Avx512DefaultStatusIsClosed;
    [Test] procedure Avx512CompleteStatusIsUsable;
    [Test] procedure Avx512RequiresFoundationForVl;
    [Test] procedure Avx512RequiresFoundationForDq;
    [Test] procedure Avx512RequiresFoundationForBw;
    [Test] procedure Avx512RequiresFoundationForVbmi;
    [Test] procedure Avx512RequiresFoundationForVbmi2;
    [Test] procedure Avx512RequiresEachBasePrerequisite;
    [Test] procedure Avx512RequiresBothAvxStateFlags;
    [Test] procedure Avx512RequiresWindowsApi;
    [Test] procedure Avx512ChecksEveryXcr0LowMask;
    [Test] procedure Avx512ChecksEveryWindowsLowMask;
    [Test] procedure Avx512ChecksStateMaskCrossProduct;
    [Test] procedure Avx512IgnoresUnrelatedStateBits;
    [Test] procedure Avx512DoesNotRequireAvx2OrFma;
    [Test] procedure Avx512SyntheticHardwareMatrix;
    [Test] procedure Avx512HostStatusMatchesDirectQueries;
    [Test] procedure Avx512QueryDoesNotChangeLegacyStatus;
    [Test] procedure Avx512RepeatedQueriesAreStable;
  end;

implementation

uses
  Winapi.Windows,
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

function ReadWindowsXStateDirect(out Available: Boolean): UInt64;
type
  TQuery = function: UInt64; stdcall;
var
  Module: HMODULE;
  Query: TQuery;
begin
  Result := 0;
  Available := False;
  Module := GetModuleHandle('kernel32.dll');
  if Module = 0 then Exit;
  Query := TQuery(GetProcAddress(Module, 'GetEnabledXStateFeatures'));
  if not Assigned(Query) then Exit;
  Available := True;
  Result := Query();
end;

function ExpectedAvx512State(Mask: UInt64): Boolean;
const
  Bits: array[0..4] of Integer = (1, 2, 5, 6, 7);
var
  I: Integer;
begin
  for I := Low(Bits) to High(Bits) do
    if ((Mask shr Bits[I]) and 1) = 0 then Exit(False);
  Result := True;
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
    cfSHA, cfBMI1, cfBMI2, cfAVX2, cfRDSEED, cfRDPID, cfFSGSBASE, cfCLFLUSHOPT, cfCLWB, cfPREFETCHWT1, cfSERIALIZE, cfPKU, cfOSPKE, cfAVX512F, cfAVX512VL, cfAVX512DQ, cfAVX512BW, cfAVX512VBMI, cfAVX512VBMI2:
      begin
        R := System.GetCPUID(0);
        if R.EAX < 7 then Exit;
        R := System.GetCPUID(7, 0);
        case Feature of
          cfSHA: Result := (R.EBX and $20000000) <> 0;
          cfBMI1: Result := (R.EBX and $00000008) <> 0;
          cfBMI2: Result := (R.EBX and $00000100) <> 0;
          cfAVX2: Result := (R.EBX and $00000020) <> 0;
          cfAVX512F: Result := ((R.EBX shr 16) and 1) <> 0;
          cfAVX512VL: Result := ((R.EBX shr 31) and 1) <> 0;
          cfAVX512DQ: Result := (R.EBX and $00020000) <> 0;
          cfAVX512BW: Result := (R.EBX and $40000000) <> 0;
          cfAVX512VBMI: Result := (R.ECX and $00000002) <> 0;
          cfAVX512VBMI2: Result := (R.ECX and $00000040) <> 0;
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
  Xcr0, WindowsState: UInt64;
  AvxUsable, ApiAvailable: Boolean;
begin
  if not (Feature in [cfAVX, cfAVX2, cfFMA, cfAVX512F, cfAVX512VL, cfAVX512DQ, cfAVX512BW, cfAVX512VBMI, cfAVX512VBMI2]) then Exit(ExpectedHardwareSupport(Feature));
  Xcr0 := 0;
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
    cfAVX512F, cfAVX512VL, cfAVX512DQ, cfAVX512BW, cfAVX512VBMI, cfAVX512VBMI2:
      begin
        WindowsState := ReadWindowsXStateDirect(ApiAvailable);
        Result := AvxUsable and ExpectedHardwareSupport(cfAVX512F) and ExpectedHardwareSupport(Feature) and
          ExpectedAvx512State(Xcr0) and ApiAvailable and ExpectedAvx512State(WindowsState);
      end;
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
  Assert.IsTrue(TCpuFeatures.Name(cfAVX512F) = 'AVX512F');
  Assert.IsTrue(TCpuFeatures.Name(cfAVX512VL) = 'AVX512VL');
  Assert.IsTrue(TCpuFeatures.Name(cfAVX512DQ) = 'AVX512DQ');
  Assert.IsTrue(TCpuFeatures.Name(cfAVX512BW) = 'AVX512BW');
  Assert.IsTrue(TCpuFeatures.Name(cfAVX512VBMI) = 'AVX512VBMI');
  Assert.IsTrue(TCpuFeatures.Name(cfAVX512VBMI2) = 'AVX512VBMI2');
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
  Assert.IsTrue(Ord(cfAVX512F) = 34);
  Assert.IsTrue(Ord(cfAVX512VL) = 35);
  Assert.IsTrue(Ord(cfAVX512DQ) = 36);
  Assert.IsTrue(Ord(cfAVX512BW) = 37);
  Assert.IsTrue(Ord(cfAVX512VBMI) = 38);
  Assert.IsTrue(Ord(cfAVX512VBMI2) = 39);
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
    if Feature in [cfAVX, cfAVX2, cfFMA, cfAVX512F, cfAVX512VL, cfAVX512DQ, cfAVX512BW, cfAVX512VBMI, cfAVX512VBMI2] then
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

function TCpuFeaturesTests.CompleteAvx512Status: TCpuAvx512Status;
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

procedure TCpuFeaturesTests.Avx512DefaultStatusIsClosed;
var
  S: TCpuAvx512Status;
begin
  S := Default(TCpuAvx512Status);
  Assert.IsFalse(S.StateUsable);
  Assert.IsFalse(S.Avx512FUsable);
  Assert.IsFalse(S.Avx512VLUsable);
  Assert.IsFalse(S.Avx512DQUsable);
end;

procedure TCpuFeaturesTests.Avx512CompleteStatusIsUsable;
var
  S: TCpuAvx512Status;
begin
  S := CompleteAvx512Status;
  Assert.IsTrue(S.StateUsable);
  Assert.IsTrue(S.Avx512FUsable);
  Assert.IsTrue(S.Avx512VLUsable);
  Assert.IsTrue(S.Avx512DQUsable);
end;

procedure TCpuFeaturesTests.Avx512RequiresFoundationForVl;
var
  S: TCpuAvx512Status;
begin
  S := CompleteAvx512Status;
  S.CpuAvx512F := False;
  Assert.IsTrue(S.StateUsable);
  Assert.IsFalse(S.Avx512FUsable);
  Assert.IsFalse(S.Avx512VLUsable);
  Assert.IsFalse(S.Avx512DQUsable);
  S := CompleteAvx512Status;
  S.CpuAvx512VL := False;
  Assert.IsTrue(S.Avx512FUsable);
  Assert.IsFalse(S.Avx512VLUsable);
  Assert.IsTrue(S.Avx512DQUsable);
end;

procedure TCpuFeaturesTests.Avx512RequiresFoundationForDq;
var
  S: TCpuAvx512Status;
begin
  S := CompleteAvx512Status;
  S.CpuAvx512DQ := False;
  Assert.IsTrue(S.Avx512FUsable);
  Assert.IsTrue(S.Avx512VLUsable);
  Assert.IsFalse(S.Avx512DQUsable);
  S := CompleteAvx512Status;
  S.CpuAvx512F := False;
  Assert.IsFalse(S.Avx512DQUsable);
end;

procedure TCpuFeaturesTests.Avx512RequiresFoundationForBw;
var S: TCpuAvx512Status;
begin
  S := CompleteAvx512Status;
  Assert.IsTrue(S.Avx512BWUsable);
  S.CpuAvx512BW := False;
  Assert.IsFalse(S.Avx512BWUsable);
  Assert.IsTrue(S.Avx512FUsable);
  S := CompleteAvx512Status;
  S.CpuAvx512F := False;
  Assert.IsFalse(S.Avx512BWUsable);
  S := CompleteAvx512Status;
  S.XStateApiAvailable := False;
  Assert.IsFalse(S.Avx512BWUsable);
end;

procedure TCpuFeaturesTests.Avx512RequiresFoundationForVbmi;
var S: TCpuAvx512Status;
begin
  S := CompleteAvx512Status;
  Assert.IsTrue(S.Avx512VBMIUsable);
  S.CpuAvx512VBMI := False;
  Assert.IsFalse(S.Avx512VBMIUsable);
  Assert.IsTrue(S.Avx512VBMI2Usable);
  S := CompleteAvx512Status;
  S.CpuAvx512F := False;
  Assert.IsFalse(S.Avx512VBMIUsable);
  S := CompleteAvx512Status;
  S.XStateApiAvailable := False;
  Assert.IsFalse(S.Avx512VBMIUsable);
end;

procedure TCpuFeaturesTests.Avx512RequiresFoundationForVbmi2;
var S: TCpuAvx512Status;
begin
  S := CompleteAvx512Status;
  Assert.IsTrue(S.Avx512VBMI2Usable);
  S.CpuAvx512VBMI2 := False;
  Assert.IsFalse(S.Avx512VBMI2Usable);
  Assert.IsTrue(S.Avx512VBMIUsable);
  S := CompleteAvx512Status;
  S.CpuAvx512F := False;
  Assert.IsFalse(S.Avx512VBMI2Usable);
  S := CompleteAvx512Status;
  S.XStateApiAvailable := False;
  Assert.IsFalse(S.Avx512VBMI2Usable);
end;

procedure TCpuFeaturesTests.Avx512RequiresEachBasePrerequisite;
var
  S: TCpuAvx512Status;
  I: Integer;
begin
  for I := 0 to 2 do
  begin
    S := CompleteAvx512Status;
    case I of
      0: S.Avx.CpuXsave := False;
      1: S.Avx.OsXsave := False;
      2: S.Avx.CpuAvx := False;
    end;
    Assert.IsFalse(S.StateUsable, IntToStr(I));
    Assert.IsFalse(S.Avx512FUsable, IntToStr(I));
    Assert.IsFalse(S.Avx512VLUsable, IntToStr(I));
    Assert.IsFalse(S.Avx512DQUsable, IntToStr(I));
  end;
end;

procedure TCpuFeaturesTests.Avx512RequiresBothAvxStateFlags;
var
  S: TCpuAvx512Status;
  I: Integer;
begin
  for I := 0 to 1 do
  begin
    S := CompleteAvx512Status;
    if I = 0 then S.Avx.XmmState := False else S.Avx.YmmState := False;
    Assert.IsFalse(S.StateUsable);
    Assert.IsFalse(S.Avx512FUsable);
    Assert.IsFalse(S.Avx512VLUsable);
    Assert.IsFalse(S.Avx512DQUsable);
  end;
end;

procedure TCpuFeaturesTests.Avx512RequiresWindowsApi;
var
  S: TCpuAvx512Status;
begin
  S := CompleteAvx512Status;
  S.XStateApiAvailable := False;
  Assert.IsFalse(S.StateUsable);
  Assert.IsFalse(S.Avx512FUsable);
  Assert.IsFalse(S.Avx512VLUsable);
  Assert.IsFalse(S.Avx512DQUsable);
  Assert.IsTrue(S.Avx.AvxUsable);
end;

procedure TCpuFeaturesTests.Avx512ChecksEveryXcr0LowMask;
var
  S: TCpuAvx512Status;
  I: Integer;
  Expected: Boolean;
begin
  S := CompleteAvx512Status;
  for I := 0 to 255 do
  begin
    S.Avx.Xcr0 := UInt64(I);
    Expected := ExpectedAvx512State(UInt64(I));
    Assert.IsTrue(S.StateUsable = Expected, IntToStr(I));
    Assert.IsTrue(S.Avx512FUsable = Expected, IntToStr(I));
    Assert.IsTrue(S.Avx512VLUsable = Expected, IntToStr(I));
    Assert.IsTrue(S.Avx512DQUsable = Expected, IntToStr(I));
  end;
end;

procedure TCpuFeaturesTests.Avx512ChecksEveryWindowsLowMask;
var
  S: TCpuAvx512Status;
  I: Integer;
  Expected: Boolean;
begin
  S := CompleteAvx512Status;
  for I := 0 to 255 do
  begin
    S.EnabledXStateFeatures := UInt64(I);
    Expected := ExpectedAvx512State(UInt64(I));
    Assert.IsTrue(S.StateUsable = Expected, IntToStr(I));
    Assert.IsTrue(S.Avx512FUsable = Expected, IntToStr(I));
    Assert.IsTrue(S.Avx512VLUsable = Expected, IntToStr(I));
    Assert.IsTrue(S.Avx512DQUsable = Expected, IntToStr(I));
  end;
end;

procedure TCpuFeaturesTests.Avx512ChecksStateMaskCrossProduct;
var
  S: TCpuAvx512Status;
  X, W: Integer;
  Expected: Boolean;
begin
  S := CompleteAvx512Status;
  for X := 0 to 255 do
    for W := 0 to 255 do
    begin
      S.Avx.Xcr0 := UInt64(X);
      S.EnabledXStateFeatures := UInt64(W);
      Expected := ExpectedAvx512State(UInt64(X)) and ExpectedAvx512State(UInt64(W));
      Assert.IsTrue(S.StateUsable = Expected, Format('XCR0=%x Windows=%x', [X, W]));
      Assert.IsTrue(S.Avx512FUsable = Expected);
      Assert.IsTrue(S.Avx512VLUsable = Expected);
      Assert.IsTrue(S.Avx512DQUsable = Expected);
      Assert.IsTrue(S.Avx512BWUsable = Expected);
    end;
end;

procedure TCpuFeaturesTests.Avx512IgnoresUnrelatedStateBits;
var
  S: TCpuAvx512Status;
  I: Integer;
  Bit: UInt64;
begin
  for I := 0 to 63 do
  begin
    Bit := UInt64(1) shl I;
    S := CompleteAvx512Status;
    S.Avx.Xcr0 := S.Avx.Xcr0 or Bit;
    S.EnabledXStateFeatures := S.EnabledXStateFeatures or Bit;
    Assert.IsTrue(S.Avx512VLUsable, IntToStr(I));
    Assert.IsTrue(S.Avx512DQUsable, IntToStr(I));
    S.Avx.Xcr0 := Bit;
    S.EnabledXStateFeatures := Bit;
    Assert.IsFalse(S.StateUsable, IntToStr(I));
  end;
end;

procedure TCpuFeaturesTests.Avx512DoesNotRequireAvx2OrFma;
var
  S: TCpuAvx512Status;
begin
  S := CompleteAvx512Status;
  Assert.IsFalse(S.Avx.CpuAvx2);
  Assert.IsFalse(S.Avx.CpuFma);
  Assert.IsTrue(S.Avx512FUsable);
  Assert.IsTrue(S.Avx512VLUsable);
  Assert.IsTrue(S.Avx512DQUsable);
end;

procedure TCpuFeaturesTests.Avx512SyntheticHardwareMatrix;
var
  S: TCpuAvx512Status;
  Bits: Integer;
  StateExpected, FoundationExpected: Boolean;
begin
  for Bits := 0 to 255 do
  begin
    S := CompleteAvx512Status;
    S.Avx.CpuXsave := (Bits and 1) <> 0;
    S.Avx.OsXsave := (Bits and 2) <> 0;
    S.Avx.CpuAvx := (Bits and 4) <> 0;
    S.CpuAvx512F := (Bits and 8) <> 0;
    S.CpuAvx512VL := (Bits and 16) <> 0;
    S.XStateApiAvailable := (Bits and 32) <> 0;
    S.CpuAvx512DQ := (Bits and 64) <> 0;
    S.CpuAvx512BW := (Bits and 128) <> 0;
    StateExpected := (Bits and 39) = 39;
    FoundationExpected := StateExpected and ((Bits and 8) <> 0);
    Assert.IsTrue(S.StateUsable = StateExpected, IntToStr(Bits));
    Assert.IsTrue(S.Avx512FUsable = FoundationExpected, IntToStr(Bits));
    Assert.IsTrue(S.Avx512VLUsable = (FoundationExpected and ((Bits and 16) <> 0)), IntToStr(Bits));
    Assert.IsTrue(S.Avx512DQUsable = (FoundationExpected and ((Bits and 64) <> 0)), IntToStr(Bits));
    Assert.IsTrue(S.Avx512BWUsable = (FoundationExpected and ((Bits and 128) <> 0)), IntToStr(Bits));
  end;
end;

procedure TCpuFeaturesTests.Avx512HostStatusMatchesDirectQueries;
var
  S: TCpuAvx512Status;
  WindowsState, Xcr0: UInt64;
  Available: Boolean;
begin
  S := TCpuFeatures.QueryAvx512;
  Assert.IsTrue(S.CpuAvx512F = ExpectedHardwareSupport(cfAVX512F));
  Assert.IsTrue(S.CpuAvx512VL = ExpectedHardwareSupport(cfAVX512VL));
  Assert.IsTrue(S.CpuAvx512DQ = ExpectedHardwareSupport(cfAVX512DQ));
  Assert.IsTrue(S.CpuAvx512BW = ExpectedHardwareSupport(cfAVX512BW));
  Assert.IsTrue(S.CpuAvx512VBMI = ExpectedHardwareSupport(cfAVX512VBMI));
  Assert.IsTrue(S.CpuAvx512VBMI2 = ExpectedHardwareSupport(cfAVX512VBMI2));
  WindowsState := ReadWindowsXStateDirect(Available);
  Assert.IsTrue(S.XStateApiAvailable = Available);
  Assert.AreEqual(UInt64(WindowsState), UInt64(S.EnabledXStateFeatures));
  Xcr0 := 0;
  if ExpectedHardwareSupport(cfXSAVE) and ExpectedHardwareSupport(cfOSXSAVE) then Xcr0 := ReadXcr0Direct;
  Assert.AreEqual(UInt64(Xcr0), UInt64(S.Avx.Xcr0));
  Assert.IsTrue(S.Avx512FUsable = ExpectedSupport(cfAVX512F));
  Assert.IsTrue(S.Avx512VLUsable = ExpectedSupport(cfAVX512VL));
  Assert.IsTrue(S.Avx512DQUsable = ExpectedSupport(cfAVX512DQ));
  Assert.IsTrue(S.Avx512BWUsable = ExpectedSupport(cfAVX512BW));
  Assert.IsTrue(S.Avx512FUsable = TCpuFeatures.Supports(cfAVX512F));
  Assert.IsTrue(S.Avx512VLUsable = TCpuFeatures.Supports(cfAVX512VL));
  Assert.IsTrue(S.Avx512DQUsable = TCpuFeatures.Supports(cfAVX512DQ));
  Assert.IsTrue(S.Avx512BWUsable = TCpuFeatures.Supports(cfAVX512BW));
end;

procedure TCpuFeaturesTests.Avx512QueryDoesNotChangeLegacyStatus;
var
  Before, After: TCpuAvxStatus;
  S: TCpuAvx512Status;
begin
  Before := TCpuFeatures.QueryAvx;
  S := TCpuFeatures.QueryAvx512;
  After := TCpuFeatures.QueryAvx;
  Assert.AreEqual(UInt64(Before.Xcr0), UInt64(After.Xcr0));
  Assert.AreEqual(UInt64(Before.Xcr0), UInt64(S.Avx.Xcr0));
  Assert.IsTrue(Before.AvxUsable = After.AvxUsable);
  Assert.IsTrue(Before.Avx2Usable = After.Avx2Usable);
  Assert.IsTrue(Before.FmaUsable = After.FmaUsable);
  Assert.IsTrue(S.Avx.AvxUsable = After.AvxUsable);
  Assert.IsTrue(S.Avx.Avx2Usable = After.Avx2Usable);
  Assert.IsTrue(S.Avx.FmaUsable = After.FmaUsable);
end;

procedure TCpuFeaturesTests.Avx512RepeatedQueriesAreStable;
var
  First, Next: TCpuAvx512Status;
  I: Integer;
begin
  First := TCpuFeatures.QueryAvx512;
  for I := 1 to 32 do
  begin
    Next := TCpuFeatures.QueryAvx512;
    Assert.AreEqual(UInt64(First.Avx.Xcr0), UInt64(Next.Avx.Xcr0));
    Assert.AreEqual(UInt64(First.EnabledXStateFeatures), UInt64(Next.EnabledXStateFeatures));
    Assert.IsTrue(First.XStateApiAvailable = Next.XStateApiAvailable);
    Assert.IsTrue(First.CpuAvx512F = Next.CpuAvx512F);
    Assert.IsTrue(First.CpuAvx512VL = Next.CpuAvx512VL);
    Assert.IsTrue(First.CpuAvx512DQ = Next.CpuAvx512DQ);
    Assert.IsTrue(First.CpuAvx512BW = Next.CpuAvx512BW);
    Assert.IsTrue(First.Avx512FUsable = Next.Avx512FUsable);
    Assert.IsTrue(First.Avx512VLUsable = Next.Avx512VLUsable);
    Assert.IsTrue(First.Avx512DQUsable = Next.Avx512DQUsable);
    Assert.IsTrue(First.Avx512BWUsable = Next.Avx512BWUsable);
  end;
end;

initialization
  TDUnitX.RegisterTestFixture(TCpuFeaturesTests);

end.
