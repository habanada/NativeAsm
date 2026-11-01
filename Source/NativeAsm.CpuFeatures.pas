{ NativeASM | Copyright (c) 2026 Selahattin Erkoc }
{ SPDX-License-Identifier: MIT }
unit NativeAsm.CpuFeatures;

interface

uses
  Winapi.Windows;

type
  TCpuFeature = (cfAES, cfSHA, cfLZCNT, cfBMI1, cfSSE2, cfSSSE3, cfSSE42, cfPOPCNT, cfPCLMULQDQ, cfRDRAND, cfRDSEED, cfRDPID, cfFSGSBASE, cfCLFLUSH, cfCLFLUSHOPT, cfCLWB, cfPREFETCHW, cfPREFETCHWT1, cfSERIALIZE, cfPKU, cfOSPKE, cfFXSR, cfXSAVE, cfOSXSAVE, cfXSAVEOPT, cfXSAVEC, cfXSAVES, cfAVX, cfAVX2, cfFMA, cfBMI2, cfSSE3, cfSSE41, cfSSE4A, cfAVX512F, cfAVX512VL, cfAVX512DQ, cfAVX512BW, cfAVX512VBMI, cfAVX512VBMI2);
  TCpuFeatureSet = set of TCpuFeature;

  TCpuAvxStatus = record
    CpuXsave: Boolean;
    OsXsave: Boolean;
    CpuAvx: Boolean;
    CpuAvx2: Boolean;
    CpuFma: Boolean;
    Xcr0: UInt64;
    XmmState: Boolean;
    YmmState: Boolean;
    function AvxUsable: Boolean;
    function Avx2Usable: Boolean;
    function FmaUsable: Boolean;
  end;

  TCpuAvx512Status = record
    Avx: TCpuAvxStatus;
    CpuAvx512F: Boolean;
    CpuAvx512VL: Boolean;
    XStateApiAvailable: Boolean;
    EnabledXStateFeatures: UInt64;
    CpuAvx512DQ: Boolean;
    CpuAvx512BW: Boolean;
    CpuAvx512VBMI: Boolean;
    CpuAvx512VBMI2: Boolean;
    function StateUsable: Boolean;
    function Avx512FUsable: Boolean;
    function Avx512VLUsable: Boolean;
    function Avx512DQUsable: Boolean;
    function Avx512BWUsable: Boolean;
    function Avx512VBMIUsable: Boolean;
    function Avx512VBMI2Usable: Boolean;
  end;

  TCpuBmiStatus = record
    CpuBmi1: Boolean;
    CpuBmi2: Boolean;
  end;

  TCpuFeatures = class sealed
  private
    class var FHardwareFeatures: TCpuFeatureSet;
    class var FAvxStatus: TCpuAvxStatus;
    class var FBmiStatus: TCpuBmiStatus;
    class var FAvxRuntimeCached: Boolean;
    class var FAvxLock: TRTLCriticalSection;
    class constructor Create;
    class destructor Destroy;
    class procedure DetectHardware; static;
    class function ReadXcr0: UInt64; static;
  public
    class function QueryAvx: TCpuAvxStatus; static;
    class function QueryAvx512: TCpuAvx512Status; static;
    class function QueryBmi: TCpuBmiStatus; static;
    class function HardwareSupports(Feature: TCpuFeature): Boolean; static;
    class function Supports(Feature: TCpuFeature): Boolean; static;
    class function Name(Feature: TCpuFeature): string; static;
  end;

implementation

uses
  System.SysUtils;

type
  TXgetbvProc = function: UInt64;
  TGetEnabledXStateFeaturesProc = function: UInt64; stdcall;

function TCpuAvxStatus.AvxUsable: Boolean;
begin
  Result := CpuXsave and OsXsave and CpuAvx and XmmState and YmmState;
end;

function TCpuAvxStatus.Avx2Usable: Boolean;
begin
  Result := AvxUsable and CpuAvx2;
end;

function TCpuAvxStatus.FmaUsable: Boolean;
begin
  Result := AvxUsable and CpuFma;
end;

function TCpuAvx512Status.StateUsable: Boolean;
const
  RequiredState: UInt64 = $E6;
begin
  Result := Avx.AvxUsable and ((Avx.Xcr0 and RequiredState) = RequiredState) and XStateApiAvailable and
    ((EnabledXStateFeatures and RequiredState) = RequiredState);
end;

function TCpuAvx512Status.Avx512FUsable: Boolean;
begin
  Result := CpuAvx512F and StateUsable;
end;

function TCpuAvx512Status.Avx512VLUsable: Boolean;
begin
  Result := CpuAvx512VL and Avx512FUsable;
end;

function TCpuAvx512Status.Avx512DQUsable: Boolean;
begin
  Result := CpuAvx512DQ and Avx512FUsable;
end;

function TCpuAvx512Status.Avx512BWUsable: Boolean;
begin
  Result := CpuAvx512BW and Avx512FUsable;
end;

function TCpuAvx512Status.Avx512VBMIUsable: Boolean;
begin
  Result := CpuAvx512VBMI and Avx512FUsable;
end;

function TCpuAvx512Status.Avx512VBMI2Usable: Boolean;
begin
  Result := CpuAvx512VBMI2 and Avx512FUsable;
end;

class constructor TCpuFeatures.Create;
begin
  InitializeCriticalSection(FAvxLock);
  DetectHardware;
end;

class destructor TCpuFeatures.Destroy;
begin
  DeleteCriticalSection(FAvxLock);
end;

class procedure TCpuFeatures.DetectHardware;
var
  MaxLeaf, MaxExtended: Cardinal;
  R: System.TCPUIDRec;
  procedure Add(Feature: TCpuFeature; Value: Boolean);
  begin
    if Value then Include(FHardwareFeatures, Feature);
  end;
begin
  FHardwareFeatures := [];
  FAvxStatus := Default(TCpuAvxStatus);
  FBmiStatus := Default(TCpuBmiStatus);
  FAvxRuntimeCached := False;

  R := System.GetCPUID(0);
  MaxLeaf := R.EAX;
  if MaxLeaf >= 1 then
  begin
    R := System.GetCPUID(1);
    Add(cfSSE3, (R.ECX and $00000001) <> 0);
    Add(cfPCLMULQDQ, (R.ECX and $00000002) <> 0);
    Add(cfSSSE3, (R.ECX and $00000200) <> 0);
    Add(cfFMA, (R.ECX and $00001000) <> 0);
    Add(cfSSE41, (R.ECX and $00080000) <> 0);
    Add(cfSSE42, (R.ECX and $00100000) <> 0);
    Add(cfPOPCNT, (R.ECX and $00800000) <> 0);
    Add(cfAES, (R.ECX and $02000000) <> 0);
    Add(cfXSAVE, (R.ECX and $04000000) <> 0);
    Add(cfOSXSAVE, (R.ECX and $08000000) <> 0);
    Add(cfAVX, (R.ECX and $10000000) <> 0);
    Add(cfRDRAND, (R.ECX and $40000000) <> 0);
    Add(cfCLFLUSH, (R.EDX and $00080000) <> 0);
    Add(cfFXSR, (R.EDX and $01000000) <> 0);
    Add(cfSSE2, (R.EDX and $04000000) <> 0);
  end;

  if MaxLeaf >= 7 then
  begin
    R := System.GetCPUID(7, 0);
    Add(cfFSGSBASE, (R.EBX and $00000001) <> 0);
    Add(cfBMI1, (R.EBX and $00000008) <> 0);
    Add(cfAVX2, (R.EBX and $00000020) <> 0);
    Add(cfBMI2, (R.EBX and $00000100) <> 0);
    Add(cfAVX512F, (R.EBX and $00010000) <> 0);
    Add(cfAVX512VL, (R.EBX and $80000000) <> 0);
    Add(cfAVX512DQ, (R.EBX and $00020000) <> 0);
    Add(cfAVX512BW, (R.EBX and $40000000) <> 0);
    Add(cfAVX512VBMI, (R.ECX and $00000002) <> 0);
    Add(cfAVX512VBMI2, (R.ECX and $00000040) <> 0);
    Add(cfRDSEED, (R.EBX and $00040000) <> 0);
    Add(cfCLFLUSHOPT, (R.EBX and $00800000) <> 0);
    Add(cfCLWB, (R.EBX and $01000000) <> 0);
    Add(cfSHA, (R.EBX and $20000000) <> 0);
    Add(cfPREFETCHWT1, (R.ECX and $00000001) <> 0);
    Add(cfPKU, (R.ECX and $00000008) <> 0);
    Add(cfOSPKE, (R.ECX and $00000010) <> 0);
    Add(cfRDPID, (R.ECX and $00400000) <> 0);
    Add(cfSERIALIZE, (R.EDX and $00004000) <> 0);
  end;

  if MaxLeaf >= $0D then
  begin
    R := System.GetCPUID($0D, 1);
    Add(cfXSAVEOPT, (R.EAX and $00000001) <> 0);
    Add(cfXSAVEC, (R.EAX and $00000002) <> 0);
    Add(cfXSAVES, (R.EAX and $00000008) <> 0);
  end;

  R := System.GetCPUID($80000000);
  MaxExtended := R.EAX;
  if MaxExtended >= $80000001 then
  begin
    R := System.GetCPUID($80000001);
    Add(cfLZCNT, (R.ECX and $00000020) <> 0);
    Add(cfSSE4A, (R.ECX and $00000040) <> 0);
    Add(cfPREFETCHW, (R.ECX and $00000100) <> 0);
  end;

  FAvxStatus.CpuXsave := cfXSAVE in FHardwareFeatures;
  FAvxStatus.OsXsave := cfOSXSAVE in FHardwareFeatures;
  FAvxStatus.CpuAvx := cfAVX in FHardwareFeatures;
  FAvxStatus.CpuAvx2 := cfAVX2 in FHardwareFeatures;
  FAvxStatus.CpuFma := cfFMA in FHardwareFeatures;
  FBmiStatus.CpuBmi1 := cfBMI1 in FHardwareFeatures;
  FBmiStatus.CpuBmi2 := cfBMI2 in FHardwareFeatures;
end;

class function TCpuFeatures.ReadXcr0: UInt64;
const
  Code: array[0..12] of Byte = ($31, $C9, $0F, $01, $D0, $48, $C1, $E2, $20, $48, $09, $D0, $C3);
var
  P: Pointer;
  OldProtect: Cardinal;
  Proc: TXgetbvProc;
begin
  P := VirtualAlloc(nil, SizeOf(Code), MEM_COMMIT or MEM_RESERVE, PAGE_READWRITE);
  if P = nil then RaiseLastOSError;
  try
    Move(Code[0], PByte(P)^, SizeOf(Code));
    if not VirtualProtect(P, SizeOf(Code), PAGE_EXECUTE_READ, OldProtect) then RaiseLastOSError;
    if not FlushInstructionCache(GetCurrentProcess, P, SizeOf(Code)) then RaiseLastOSError;
    Proc := TXgetbvProc(P);
    Result := Proc();
  finally
    VirtualFree(P, 0, MEM_RELEASE);
  end;
end;

class function TCpuFeatures.QueryAvx: TCpuAvxStatus;
begin
  EnterCriticalSection(FAvxLock);
  try
    if not FAvxRuntimeCached then
    begin
      if FAvxStatus.CpuXsave and FAvxStatus.OsXsave then
      begin
        FAvxStatus.Xcr0 := ReadXcr0;
        FAvxStatus.XmmState := (FAvxStatus.Xcr0 and $2) <> 0;
        FAvxStatus.YmmState := (FAvxStatus.Xcr0 and $4) <> 0;
      end;
      FAvxRuntimeCached := True;
    end;
    Result := FAvxStatus;
  finally
    LeaveCriticalSection(FAvxLock);
  end;
end;

class function TCpuFeatures.QueryAvx512: TCpuAvx512Status;
var
  Module: HMODULE;
  Proc: TGetEnabledXStateFeaturesProc;
begin
  Result := Default(TCpuAvx512Status);
  Result.CpuAvx512F := HardwareSupports(cfAVX512F);
  Result.CpuAvx512VL := HardwareSupports(cfAVX512VL);
  Result.CpuAvx512DQ := HardwareSupports(cfAVX512DQ);
  Result.CpuAvx512BW := HardwareSupports(cfAVX512BW);
  Result.CpuAvx512VBMI := HardwareSupports(cfAVX512VBMI);
  Result.CpuAvx512VBMI2 := HardwareSupports(cfAVX512VBMI2);
  Result.Avx := QueryAvx;
  Module := GetModuleHandle('kernel32.dll');
  if Module = 0 then Exit;
  Proc := TGetEnabledXStateFeaturesProc(GetProcAddress(Module, 'GetEnabledXStateFeatures'));
  if not Assigned(Proc) then Exit;
  Result.XStateApiAvailable := True;
  Result.EnabledXStateFeatures := Proc();
end;

class function TCpuFeatures.QueryBmi: TCpuBmiStatus;
begin
  Result := FBmiStatus;
end;

class function TCpuFeatures.HardwareSupports(Feature: TCpuFeature): Boolean;
begin
  Result := Feature in FHardwareFeatures;
end;

class function TCpuFeatures.Supports(Feature: TCpuFeature): Boolean;
var
  Avx: TCpuAvxStatus;
  Avx512: TCpuAvx512Status;
begin
  case Feature of
    cfAVX, cfAVX2, cfFMA:
      begin
        Avx := QueryAvx;
        case Feature of
          cfAVX: Result := Avx.AvxUsable;
          cfAVX2: Result := Avx.Avx2Usable;
          cfFMA: Result := Avx.FmaUsable;
        else
          Result := False;
        end;
      end;
    cfAVX512F, cfAVX512VL, cfAVX512DQ, cfAVX512BW, cfAVX512VBMI, cfAVX512VBMI2:
      begin
        if not HardwareSupports(cfAVX512F) or not HardwareSupports(Feature) then Exit(False);
        Avx512 := QueryAvx512;
        case Feature of
          cfAVX512F: Result := Avx512.Avx512FUsable;
          cfAVX512VL: Result := Avx512.Avx512VLUsable;
          cfAVX512DQ: Result := Avx512.Avx512DQUsable;
          cfAVX512BW: Result := Avx512.Avx512BWUsable;
          cfAVX512VBMI: Result := Avx512.Avx512VBMIUsable;
          cfAVX512VBMI2: Result := Avx512.Avx512VBMI2Usable;
        else
          Result := False;
        end;
      end;
  else
    Result := HardwareSupports(Feature);
  end;
end;

class function TCpuFeatures.Name(Feature: TCpuFeature): string;
begin
  case Feature of
    cfAES: Result := 'AES';
    cfSHA: Result := 'SHA';
    cfLZCNT: Result := 'LZCNT';
    cfBMI1: Result := 'BMI1';
    cfSSE2: Result := 'SSE2';
    cfSSSE3: Result := 'SSSE3';
    cfSSE42: Result := 'SSE4.2';
    cfPOPCNT: Result := 'POPCNT';
    cfPCLMULQDQ: Result := 'PCLMULQDQ';
    cfRDRAND: Result := 'RDRAND';
    cfRDSEED: Result := 'RDSEED';
    cfRDPID: Result := 'RDPID';
    cfFSGSBASE: Result := 'FSGSBASE';
    cfCLFLUSH: Result := 'CLFLUSH';
    cfCLFLUSHOPT: Result := 'CLFLUSHOPT';
    cfCLWB: Result := 'CLWB';
    cfPREFETCHW: Result := 'PREFETCHW';
    cfPREFETCHWT1: Result := 'PREFETCHWT1';
    cfSERIALIZE: Result := 'SERIALIZE';
    cfPKU: Result := 'PKU';
    cfOSPKE: Result := 'OSPKE';
    cfFXSR: Result := 'FXSR';
    cfXSAVE: Result := 'XSAVE';
    cfOSXSAVE: Result := 'OSXSAVE';
    cfXSAVEOPT: Result := 'XSAVEOPT';
    cfXSAVEC: Result := 'XSAVEC';
    cfXSAVES: Result := 'XSAVES';
    cfAVX: Result := 'AVX';
    cfAVX2: Result := 'AVX2';
    cfFMA: Result := 'FMA';
    cfBMI2: Result := 'BMI2';
    cfSSE3: Result := 'SSE3';
    cfSSE41: Result := 'SSE4.1';
    cfSSE4A: Result := 'SSE4A';
    cfAVX512F: Result := 'AVX512F';
    cfAVX512VL: Result := 'AVX512VL';
    cfAVX512DQ: Result := 'AVX512DQ';
    cfAVX512BW: Result := 'AVX512BW';
    cfAVX512VBMI: Result := 'AVX512VBMI';
    cfAVX512VBMI2: Result := 'AVX512VBMI2';
  else
    Result := 'Unknown';
  end;
end;

end.
