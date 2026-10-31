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

  TEvexRoundingMode = (erNone, erNearest, erDown, erUp, erTruncate);

  TEvexOptions = record
    MaskID: Byte;
    Zeroing: Boolean;
    Broadcast: Boolean;
  end;

  TEvexInstructionEncoder = class sealed
  public
    class function SelectForm(const Mnemonic: string; const Operands: array of TX86Operand; const Options: TEvexOptions; Rounding: TEvexRoundingMode = erNone): Integer; static;
    class function EncodeForm(FormIndex: Integer; const Operands: array of TX86Operand; const Options: TEvexOptions; Rounding: TEvexRoundingMode = erNone): TBytes; static;
    class function Encode(const Mnemonic: string; const Operands: array of TX86Operand): TBytes; overload; static;
    class function Encode(const Mnemonic: string; const Operands: array of TX86Operand; const Options: TEvexOptions; Rounding: TEvexRoundingMode = erNone): TBytes; overload; static;
  end;

implementation

uses
  NativeAsm.InstructionDB,
  NativeAsm.Evex.Db;

function ValidVector(const Operand: TX86Operand; VectorLength: TDbVectorLength): Boolean;
var
  Width: TX86RegisterWidth;
begin
  case VectorLength of
    dbvl128: Width := xrw128;
    dbvl256: Width := xrw256;
    dbvl512: Width := xrw512;
  else
    Exit(False);
  end;
  Result := (Operand.Kind = xokRegister) and Operand.Reg.IsValid and (Operand.Reg.Kind = xrkVector) and (Operand.Reg.Width = Width);
end;

function ValidAddress(const Address: TX86Address): Boolean;
begin
  Result := Address.IsValid and not Address.IsVsib;
  if not Result then Exit;
  if Address.HasBase and (Address.Base.ID > 15) then Exit(False);
  if Address.HasIndex and (Address.Index.ID > 15) then Exit(False);
end;

function VsibFormMatches(const Form: TEvexDbForm; const Operands: array of TX86Operand; const Options: TEvexOptions; Rounding: TEvexRoundingMode): Boolean;
var
  RegIndex, MemIndex: Integer;
  Address: TX86Address;
  BaseWidth: TX86RegisterWidth;
begin
  Result := False;
  if Length(Operands) <> 2 then Exit;
  if (Options.MaskID = 0) or (Options.MaskID > 7) or Options.Zeroing or Options.Broadcast or (Rounding <> erNone) then Exit;
  if Form.Layout = eolGather then RegIndex := 0 else RegIndex := 1;
  MemIndex := 1 - RegIndex;
  if not ValidVector(Operands[RegIndex], Form.RegisterLength) then Exit;
  if (Operands[MemIndex].Kind <> xokMemory) or (Operands[MemIndex].Mem.Size <> Form.RmSize) then Exit;
  Address := Operands[MemIndex].Mem.Address;
  if not Address.IsValid or not Address.IsVsib or Address.RipRelative then Exit;
  if (Ord(Address.Scale) < Ord(xs1)) or (Ord(Address.Scale) > Ord(xs8)) then Exit;
  if (Address.Disp < Low(Int32)) or (Address.Disp > High(Int32)) then Exit;
  if not ValidVector(TX86Operand.RegOp(Address.Index), Form.VsibIndexLength) then Exit;
  if Address.HasBase then
  begin
    if Address.AddressSize = xas64 then BaseWidth := xrw64 else BaseWidth := xrw32;
    if not Address.Base.IsLegacyGp or (Address.Base.Width <> BaseWidth) then Exit;
  end;
  if (Form.Layout = eolGather) and (Operands[RegIndex].Reg.ID = Address.Index.ID) then Exit;
  Result := True;
end;

function FormMatches(const Form: TEvexDbForm; const Operands: array of TX86Operand; const Options: TEvexOptions; Rounding: TEvexRoundingMode): Boolean;
var
  O: TX86Operand;
begin
  if Form.Layout in [eolGather, eolScatter] then Exit(VsibFormMatches(Form, Operands, Options, Rounding));
  Result := False;
  if Length(Operands) <> 3 then Exit;
  if (Options.MaskID > 7) or (Options.Zeroing and (Options.MaskID = 0)) then Exit;
  case Rounding of
    erNone: ;
    erNearest, erDown, erUp, erTruncate:
      if not Form.SupportsEmbeddedRounding or (Form.RmKind <> ermRegister) or (Form.VectorLength <> dbvl512) then Exit;
  else
    Exit;
  end;
  if not ValidVector(Operands[0], Form.VectorLength) or not ValidVector(Operands[1], Form.VectorLength) then Exit;
  O := Operands[2];
  case Form.RmKind of
    ermRegister:
      Result := not Options.Broadcast and ValidVector(O, Form.VectorLength);
    ermMemory, ermBroadcast:
      Result := (O.Kind = xokMemory) and O.Mem.IsValid and ValidAddress(O.Mem.Address) and
        (O.Mem.Size = Form.RmSize) and (Options.Broadcast = (Form.RmKind = ermBroadcast));
  end;
end;

class function TEvexInstructionEncoder.SelectForm(const Mnemonic: string; const Operands: array of TX86Operand; const Options: TEvexOptions; Rounding: TEvexRoundingMode): Integer;
var
  M, I, F: Integer;
begin
  Result := -1;
  M := TEvexInstructionDb.MnemonicIndexOf(Mnemonic);
  if M < 0 then Exit;
  for I := 0 to TEvexInstructionDb.MnemonicFormCount(M) - 1 do
  begin
    F := TEvexInstructionDb.MnemonicFormIndex(M, I);
    if FormMatches(TEvexInstructionDb.Form(F)^, Operands, Options, Rounding) then Exit(F);
  end;
end;

class function TEvexInstructionEncoder.EncodeForm(FormIndex: Integer; const Operands: array of TX86Operand; const Options: TEvexOptions; Rounding: TEvexRoundingMode): TBytes;
var
  F: PEvexDbForm;
  D: TEncodingDescriptor;
  E: TDbEncodingInfo;
  Flags: Cardinal;
begin
  F := TEvexInstructionDb.Form(FormIndex);
  if not FormMatches(F^, Operands, Options, Rounding) then raise EX86EvexError.Create('Invalid operands or options for EVEX form');
  D := Default(TEncodingDescriptor);
  D.Opcode := F^.Opcode;
  D.ModRMKind := mkFromOperands;
  if F^.Layout in [eolGather, eolScatter] then
  begin
    if F^.Layout = eolGather then D.ModRegOperandIdx := 0 else D.ModRegOperandIdx := 1;
    D.ModRmOperandIdx := 1 - D.ModRegOperandIdx;
    D.OperandCount := 3;
    E := TDbEncodingInfo.Evex(F^.OpcodeMap, F^.MandatoryPrefix, F^.W, F^.VectorLength, -1, 2, F^.TupleScale, DB_EF_EVEX_MASK);
    Exit(TX86FormEncoder.EncodeSelected(D, E, [Operands[0], Operands[1], TX86Operand.RegOp(TX86RegisterRef.Mask(Options.MaskID))]));
  end;
  D.ModRegOperandIdx := 0;
  D.ModRmOperandIdx := 2;
  D.OperandCount := 4;
  Flags := DB_EF_EVEX_MASK;
  if Options.Zeroing then Flags := Flags or DB_EF_EVEX_ZERO;
  if Options.Broadcast then Flags := Flags or DB_EF_EVEX_B;
  if Rounding <> erNone then Flags := Flags or DB_EF_EVEX_B or DB_EF_EVEX_RC or (Cardinal(Ord(Rounding) - 1) shl DB_EF_EVEX_RC_SHIFT);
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

class function TEvexInstructionEncoder.Encode(const Mnemonic: string; const Operands: array of TX86Operand; const Options: TEvexOptions; Rounding: TEvexRoundingMode): TBytes;
var
  F: Integer;
begin
  F := SelectForm(Mnemonic, Operands, Options, Rounding);
  if F < 0 then raise EX86EvexError.CreateFmt('Unsupported EVEX form or operands: %s', [Mnemonic]);
  Result := EncodeForm(F, Operands, Options, Rounding);
end;

end.
