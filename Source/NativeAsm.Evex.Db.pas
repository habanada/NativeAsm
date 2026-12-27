unit NativeAsm.Evex.Db;

{$ALIGN ON}
{$MINENUMSIZE 4}

interface

uses
  NativeAsm.InstructionDB,
  NativeAsm.X86.Model;

type
  TEvexExtension = (eeAVX512F, eeAVX512VL, eeAVX512DQ, eeAVX512BW, eeAVX512VBMI, eeAVX512VBMI2);
  TEvexExtensions = set of TEvexExtension;
  TEvexRmKind = (ermRegister, ermMemory, ermBroadcast, ermVsib);
  TEvexOperandLayout = (eolRvm, eolGather, eolScatter, eolRm, eolMr, eolRmi, eolRvmi, eolVmi, eolKvm, eolKvmi, eolMri, eolKrm, eolM2v, eolRr);
  TEvexTupleKind = (etkFull, etkTuple1Scalar, etkHalf, etkFullMem, etkTuple4, etkTuple2, etkTuple8);

  TEvexDbForm = record
    MnemonicIndex: Word;
    Extension: TEvexExtension;
    OpcodeMap: TDbOpcodeMapEx;
    MandatoryPrefix: TMandatoryPrefix;
    W: TDbEncodingW;
    VectorLength: TDbVectorLength;
    Opcode: Byte;
    RmKind: TEvexRmKind;
    RmSize: TX86MemorySize;
    TupleScale: Byte;
    RequiresVL: Boolean;
    SupportsEmbeddedRounding: Boolean;
    Layout: TEvexOperandLayout;
    RegisterLength: TDbVectorLength;
    VsibIndexLength: TDbVectorLength;
    VsibIndexSize: TX86MemorySize;
    RmRegisterLength: TDbVectorLength;
    SupportsSae: Boolean;
    TupleKind: TEvexTupleKind;
    FixedRegValue: Byte;
  end;
  PEvexDbForm = ^TEvexDbForm;

  TEvexInstructionDb = class sealed
  public
    class function SourceSha256: string; static;
    class function FormCount: Integer; static;
    class function MnemonicCount: Integer; static;
    class function MnemonicName(Index: Integer): string; static;
    class function MnemonicIndexOf(const Mnemonic: string): Integer; static;
    class function MnemonicFormCount(Index: Integer): Integer; static;
    class function MnemonicFormIndex(Index, Position: Integer): Integer; static;
    class function SourceSignature(FormIndex: Integer): string; static;
    class function Form(FormIndex: Integer): PEvexDbForm; static;
    class function RequiredExtensions(FormIndex: Integer): TEvexExtensions; static;
  end;

implementation

uses
  System.SysUtils,
  NativeAsm.Evex.Db.Generated;

class function TEvexInstructionDb.SourceSha256: string;
begin
  Result := CEvexDbSourceSha256;
end;

class function TEvexInstructionDb.FormCount: Integer;
begin
  Result := CEvexFormCount;
end;

class function TEvexInstructionDb.MnemonicCount: Integer;
begin
  Result := CEvexMnemonicCount;
end;

class function TEvexInstructionDb.MnemonicName(Index: Integer): string;
begin
  if (Index < 0) or (Index >= CEvexMnemonicCount) then raise EArgumentOutOfRangeException.Create('EVEX mnemonic index');
  Result := CEvexMnemonicNames[Index];
end;

class function TEvexInstructionDb.MnemonicIndexOf(const Mnemonic: string): Integer;
var
  L, H, M, C: Integer;
begin
  L := 0;
  H := CEvexMnemonicCount - 1;
  while L <= H do
  begin
    M := L + ((H - L) shr 1);
    C := CompareText(CEvexMnemonicNames[CEvexMnemonicLookupOrder[M]], Mnemonic);
    if C = 0 then Exit(CEvexMnemonicLookupOrder[M]);
    if C < 0 then L := M + 1 else H := M - 1;
  end;
  Result := -1;
end;

class function TEvexInstructionDb.MnemonicFormCount(Index: Integer): Integer;
begin
  if (Index < 0) or (Index >= CEvexMnemonicCount) then raise EArgumentOutOfRangeException.Create('EVEX mnemonic index');
  Result := CEvexMnemonicFormCount[Index];
end;

class function TEvexInstructionDb.MnemonicFormIndex(Index, Position: Integer): Integer;
begin
  if (Index < 0) or (Index >= CEvexMnemonicCount) then raise EArgumentOutOfRangeException.Create('EVEX mnemonic index');
  if (Position < 0) or (Position >= CEvexMnemonicFormCount[Index]) then raise EArgumentOutOfRangeException.Create('EVEX form position');
  Result := CEvexMnemonicFormIndices[CEvexMnemonicFormStart[Index] + Position];
end;

class function TEvexInstructionDb.SourceSignature(FormIndex: Integer): string;
begin
  if (FormIndex < 0) or (FormIndex >= CEvexFormCount) then raise EArgumentOutOfRangeException.Create('EVEX form index');
  Result := CEvexFormSignatures[FormIndex];
end;

class function TEvexInstructionDb.Form(FormIndex: Integer): PEvexDbForm;
begin
  if (FormIndex < 0) or (FormIndex >= CEvexFormCount) then raise EArgumentOutOfRangeException.Create('EVEX form index');
  Result := @CEvexForms[FormIndex];
end;

class function TEvexInstructionDb.RequiredExtensions(FormIndex: Integer): TEvexExtensions;
var
  F: PEvexDbForm;
begin
  F := Form(FormIndex);
  Result := [F^.Extension];
  if F^.RequiresVL then Include(Result, eeAVX512VL);
end;

end.
