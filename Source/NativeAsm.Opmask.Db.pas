unit NativeAsm.Opmask.Db;

{$ALIGN ON}
{$MINENUMSIZE 4}

interface

uses
  NativeAsm.InstructionDB,
  NativeAsm.Evex.Db;

type
  TOpmaskOperandKind = (ookNone, ookMask, ookGp32, ookMemory16, ookGp64, ookMemory8, ookMemory32, ookMemory64, ookImm8);

  TOpmaskDbForm = record
    MnemonicIndex: Word;
    Extension: TEvexExtension;
    OpcodeMap: TDbOpcodeMapEx;
    MandatoryPrefix: TMandatoryPrefix;
    W: TDbEncodingW;
    VexL: Boolean;
    Opcode: Byte;
    OperandCount: Byte;
    Operands: array[0..2] of TOpmaskOperandKind;
    RegOperand: ShortInt;
    RmOperand: ShortInt;
    VvvvOperand: ShortInt;
    WritesFlags: Boolean;
  end;
  POpmaskDbForm = ^TOpmaskDbForm;

  TOpmaskInstructionDb = class sealed
  public
    class function SourceSha256: string; static;
    class function FormCount: Integer; static;
    class function MnemonicCount: Integer; static;
    class function MnemonicName(Index: Integer): string; static;
    class function MnemonicIndexOf(const Mnemonic: string): Integer; static;
    class function MnemonicFormCount(Index: Integer): Integer; static;
    class function MnemonicFormIndex(Index, Position: Integer): Integer; static;
    class function SourceSignature(FormIndex: Integer): string; static;
    class function Form(FormIndex: Integer): POpmaskDbForm; static;
    class function RequiredExtensions(FormIndex: Integer): TEvexExtensions; static;
  end;

implementation

uses
  System.SysUtils,
  NativeAsm.Opmask.Db.Generated;

class function TOpmaskInstructionDb.SourceSha256: string;
begin
  Result := COpmaskDbSourceSha256;
end;

class function TOpmaskInstructionDb.FormCount: Integer;
begin
  Result := COpmaskFormCount;
end;

class function TOpmaskInstructionDb.MnemonicCount: Integer;
begin
  Result := COpmaskMnemonicCount;
end;

class function TOpmaskInstructionDb.MnemonicName(Index: Integer): string;
begin
  if (Index < 0) or (Index >= COpmaskMnemonicCount) then raise EArgumentOutOfRangeException.Create('Opmask mnemonic index');
  Result := COpmaskMnemonicNames[Index];
end;

class function TOpmaskInstructionDb.MnemonicIndexOf(const Mnemonic: string): Integer;
var
  L, H, M, C: Integer;
begin
  L := 0;
  H := COpmaskMnemonicCount - 1;
  while L <= H do
  begin
    M := L + ((H - L) shr 1);
    C := CompareText(COpmaskMnemonicNames[COpmaskMnemonicLookupOrder[M]], Mnemonic);
    if C = 0 then Exit(COpmaskMnemonicLookupOrder[M]);
    if C < 0 then L := M + 1 else H := M - 1;
  end;
  Result := -1;
end;

class function TOpmaskInstructionDb.MnemonicFormCount(Index: Integer): Integer;
begin
  if (Index < 0) or (Index >= COpmaskMnemonicCount) then raise EArgumentOutOfRangeException.Create('Opmask mnemonic index');
  Result := COpmaskMnemonicFormCount[Index];
end;

class function TOpmaskInstructionDb.MnemonicFormIndex(Index, Position: Integer): Integer;
begin
  if (Index < 0) or (Index >= COpmaskMnemonicCount) then raise EArgumentOutOfRangeException.Create('Opmask mnemonic index');
  if (Position < 0) or (Position >= COpmaskMnemonicFormCount[Index]) then raise EArgumentOutOfRangeException.Create('Opmask form position');
  Result := COpmaskMnemonicFormIndices[COpmaskMnemonicFormStart[Index] + Position];
end;

class function TOpmaskInstructionDb.SourceSignature(FormIndex: Integer): string;
begin
  if (FormIndex < 0) or (FormIndex >= COpmaskFormCount) then raise EArgumentOutOfRangeException.Create('Opmask form index');
  Result := COpmaskFormSignatures[FormIndex];
end;

class function TOpmaskInstructionDb.Form(FormIndex: Integer): POpmaskDbForm;
begin
  if (FormIndex < 0) or (FormIndex >= COpmaskFormCount) then raise EArgumentOutOfRangeException.Create('Opmask form index');
  Result := @COpmaskForms[FormIndex];
end;

class function TOpmaskInstructionDb.RequiredExtensions(FormIndex: Integer): TEvexExtensions;
var
  F: POpmaskDbForm;
begin
  F := Form(FormIndex);
  Result := [F^.Extension];
end;

end.
