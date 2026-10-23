unit NativeAsm.Avx.Cpu;

{$ALIGN ON}
{$MINENUMSIZE 4}

interface

type
  TAvxCpuStatus = record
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

  TAvxCpuFeatures = class sealed
  public
    class function Query: TAvxCpuStatus; static;
    class function SupportsAvx: Boolean; static;
    class function SupportsAvx2: Boolean; static;
    class function SupportsFma: Boolean; static;
  end;

implementation

uses
  NativeAsm.CpuFeatures;

function TAvxCpuStatus.AvxUsable: Boolean;
begin
  Result := CpuXsave and OsXsave and CpuAvx and XmmState and YmmState;
end;

function TAvxCpuStatus.Avx2Usable: Boolean;
begin
  Result := AvxUsable and CpuAvx2;
end;

function TAvxCpuStatus.FmaUsable: Boolean;
begin
  Result := AvxUsable and CpuFma;
end;

class function TAvxCpuFeatures.Query: TAvxCpuStatus;
var
  Status: TCpuAvxStatus;
begin
  Status := TCpuFeatures.QueryAvx;
  Result.CpuXsave := Status.CpuXsave;
  Result.OsXsave := Status.OsXsave;
  Result.CpuAvx := Status.CpuAvx;
  Result.CpuAvx2 := Status.CpuAvx2;
  Result.CpuFma := Status.CpuFma;
  Result.Xcr0 := Status.Xcr0;
  Result.XmmState := Status.XmmState;
  Result.YmmState := Status.YmmState;
end;

class function TAvxCpuFeatures.SupportsAvx: Boolean;
begin
  Result := TCpuFeatures.Supports(cfAVX);
end;

class function TAvxCpuFeatures.SupportsAvx2: Boolean;
begin
  Result := TCpuFeatures.Supports(cfAVX2);
end;

class function TAvxCpuFeatures.SupportsFma: Boolean;
begin
  Result := TCpuFeatures.Supports(cfFMA);
end;

end.
