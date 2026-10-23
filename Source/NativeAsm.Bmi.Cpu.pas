unit NativeAsm.Bmi.Cpu;

interface

type
  TBmiCpuStatus = record
    CpuBmi1: Boolean;
    CpuBmi2: Boolean;
  end;

  TBmiCpuFeatures = class sealed
  public
    class function Query: TBmiCpuStatus; static;
    class function SupportsBmi1: Boolean; static;
    class function SupportsBmi2: Boolean; static;
  end;

implementation

uses
  NativeAsm.CpuFeatures;

class function TBmiCpuFeatures.Query: TBmiCpuStatus;
var
  Status: TCpuBmiStatus;
begin
  Status := TCpuFeatures.QueryBmi;
  Result.CpuBmi1 := Status.CpuBmi1;
  Result.CpuBmi2 := Status.CpuBmi2;
end;

class function TBmiCpuFeatures.SupportsBmi1: Boolean;
begin
  Result := TCpuFeatures.Supports(cfBMI1);
end;

class function TBmiCpuFeatures.SupportsBmi2: Boolean;
begin
  Result := TCpuFeatures.Supports(cfBMI2);
end;

end.
