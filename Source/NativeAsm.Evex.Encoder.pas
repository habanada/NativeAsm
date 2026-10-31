unit NativeAsm.Evex.Encoder;

{$ALIGN ON}
{$MINENUMSIZE 4}

interface

uses
  System.SysUtils,
  NativeAsm.X86.Model,
  NativeAsm.X86.Encoding;

type
  EX86EvexError = class(EX86EncodingError);

  TEvexOptions = record
    MaskID: Byte;
    Zeroing: Boolean;
    Broadcast: Boolean;
  end;

  TEvexInstructionEncoder = class sealed
  public
    class function SelectForm(const Mnemonic: string; const Operands: array of TX86Operand; const Options: TEvexOptions): Integer; static;
    class function EncodeForm(FormIndex: Integer; const Operands: array of TX86Operand; const Options: TEvexOptions): TBytes; static;
    class function Encode(const Mnemonic: string; const Operands: array of TX86Operand): TBytes; overload; static;
    class function Encode(const Mnemonic: string; const Operands: array of TX86Operand; const Options: TEvexOptions): TBytes; overload; static;
  end;

implementation

uses
  NativeAsm.InstructionDB,
  NativeAsm.Evex.Db;

function ValidZmm(const Operand: TX86Operand): Boolean;
begin
  Result := (Operand.Kind = xokRegister) and Operand.Reg.IsValid and (Operand.Reg.Kind = xrkVector) and (Operand.Reg.Width = xrw512);
end;

function ValidAddress(const Address: TX86Address): Boolean;
begin
  Result := Address.IsValid and not Address.IsVsib;
  if not Result then Exit;
  if Address.HasBase and (Address.Base.ID > 15) then Exit(False);
  if Address.HasIndex and (Address.Index.ID > 15) then Exit(False);
end;

function FormMatches(const Form: TEvexDbForm; const Operands: array of TX86Operand; const Options: TEvexOptions): Boolean;
var
  O: TX86Operand;
begin
  Result := False;
  if Length(Operands) <> 3 then Exit;
  if (Options.MaskID > 7) or (Options.Zeroing and (Options.MaskID = 0)) then Exit;
  if not ValidZmm(Operands[0]) or not ValidZmm(Operands[1]) then Exit;
  O := Operands[2];
  case Form.RmKind of
    ermRegister:
      Result := not Options.Broadcast and ValidZmm(O);
    ermMemory, ermBroadcast:
      Result := (O.Kind = xokMemory) and O.Mem.IsValid and ValidAddress(O.Mem.Address) and
        (O.Mem.Size = Form.RmSize) and (Options.Broadcast = (Form.RmKind = ermBroadcast));
  end;
end;

class function TEvexInstructionEncoder.SelectForm(const Mnemonic: string; const Operands: array of TX86Operand; const Options: TEvexOptions): Integer;
var
  M, I, F: Integer;
begin
  Result := -1;
  M := TEvexInstructionDb.MnemonicIndexOf(Mnemonic);
  if M < 0 then Exit;
  for I := 0 to TEvexInstructionDb.MnemonicFormCount(M) - 1 do
  begin
    F := TEvexInstructionDb.MnemonicFormIndex(M, I);
    if FormMatches(TEvexInstructionDb.Form(F)^, Operands, Options) then Exit(F);
  end;
end;

class function TEvexInstructionEncoder.EncodeForm(FormIndex: Integer; const Operands: array of TX86Operand; const Options: TEvexOptions): TBytes;
var
  F: PEvexDbForm;
  D: TEncodingDescriptor;
  E: TDbEncodingInfo;
  Flags: Cardinal;
begin
  F := TEvexInstructionDb.Form(FormIndex);
  if not FormMatches(F^, Operands, Options) then raise EX86EvexError.Create('Invalid operands or options for EVEX form');
  D := Default(TEncodingDescriptor);
  D.Opcode := F^.Opcode;
  D.ModRMKind := mkFromOperands;
  D.ModRegOperandIdx := 0;
  D.ModRmOperandIdx := 2;
  D.OperandCount := 4;
  Flags := DB_EF_EVEX_MASK;
  if Options.Zeroing then Flags := Flags or DB_EF_EVEX_ZERO;
  if Options.Broadcast then Flags := Flags or DB_EF_EVEX_B;
  E := TDbEncodingInfo.Evex(F^.OpcodeMap, F^.MandatoryPrefix, F^.W, F^.VectorLength, 1, 3, F^.TupleScale, Flags);
  Result := TX86FormEncoder.EncodeSelected(D, E, [Operands[0], Operands[1], Operands[2], TX86Operand.RegOp(TX86RegisterRef.Mask(Options.MaskID))]);
end;

class function TEvexInstructionEncoder.Encode(const Mnemonic: string; const Operands: array of TX86Operand): TBytes;
var
  Options: TEvexOptions;
begin
  Options := Default(TEvexOptions);
  Result := Encode(Mnemonic, Operands, Options);
end;

class function TEvexInstructionEncoder.Encode(const Mnemonic: string; const Operands: array of TX86Operand; const Options: TEvexOptions): TBytes;
var
  F: Integer;
begin
  F := SelectForm(Mnemonic, Operands, Options);
  if F < 0 then raise EX86EvexError.CreateFmt('Unsupported EVEX form or operands: %s', [Mnemonic]);
  Result := EncodeForm(F, Operands, Options);
end;

end.
