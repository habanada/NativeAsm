unit NativeAsm.Evex.Cpu;

interface

uses
  NativeAsm.CpuFeatures,
  NativeAsm.Evex.Db;

type
  TEvexCpuFeatures = class sealed
  public
    class function Supports(Required: TEvexExtensions; const Status: TCpuAvx512Status): Boolean; overload; static;
    class function Supports(Required: TEvexExtensions): Boolean; overload; static;
    class function SupportsForm(FormIndex: Integer; const Status: TCpuAvx512Status): Boolean; overload; static;
    class function SupportsForm(FormIndex: Integer): Boolean; overload; static;
  end;

implementation

class function TEvexCpuFeatures.Supports(Required: TEvexExtensions; const Status: TCpuAvx512Status): Boolean;
var
  Extension: TEvexExtension;
begin
  if Required = [] then Exit(False);
  for Extension := Low(TEvexExtension) to High(TEvexExtension) do
    if Extension in Required then
      case Extension of
        eeAVX512F: if not Status.Avx512FUsable then Exit(False);
        eeAVX512VL: if not Status.Avx512VLUsable then Exit(False);
        eeAVX512DQ: if not Status.Avx512DQUsable then Exit(False);
        eeAVX512BW: if not Status.Avx512BWUsable then Exit(False);
        eeAVX512VBMI: if not Status.Avx512VBMIUsable then Exit(False);
        eeAVX512VBMI2: if not Status.Avx512VBMI2Usable then Exit(False);
      else
        Exit(False);
      end;
  Result := True;
end;

class function TEvexCpuFeatures.Supports(Required: TEvexExtensions): Boolean;
var
  Status: TCpuAvx512Status;
begin
  if Required = [] then Exit(False);
  if not TCpuFeatures.HardwareSupports(cfAVX512F) then Exit(False);
  if (eeAVX512VL in Required) and not TCpuFeatures.HardwareSupports(cfAVX512VL) then Exit(False);
  if (eeAVX512DQ in Required) and not TCpuFeatures.HardwareSupports(cfAVX512DQ) then Exit(False);
  if (eeAVX512BW in Required) and not TCpuFeatures.HardwareSupports(cfAVX512BW) then Exit(False);
  if (eeAVX512VBMI in Required) and not TCpuFeatures.HardwareSupports(cfAVX512VBMI) then Exit(False);
  if (eeAVX512VBMI2 in Required) and not TCpuFeatures.HardwareSupports(cfAVX512VBMI2) then Exit(False);
  Status := TCpuFeatures.QueryAvx512;
  Result := Supports(Required, Status);
end;

class function TEvexCpuFeatures.SupportsForm(FormIndex: Integer; const Status: TCpuAvx512Status): Boolean;
begin
  Result := Supports(TEvexInstructionDb.RequiredExtensions(FormIndex), Status);
end;

class function TEvexCpuFeatures.SupportsForm(FormIndex: Integer): Boolean;
var
  Required: TEvexExtensions;
begin
  Required := TEvexInstructionDb.RequiredExtensions(FormIndex);
  Result := Supports(Required);
end;

end.
