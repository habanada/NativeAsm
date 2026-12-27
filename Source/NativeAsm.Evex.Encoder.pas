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
  TEvexVectorLengthHint = (evlhAuto, evlh128, evlh256, evlh512);

  TEvexOptions = record
    MaskID: Byte;
    Zeroing: Boolean;
    Broadcast: Boolean;
  end;

  TEvexInstructionEncoder = class sealed
  public
    class function SelectForm(const Mnemonic: string; const Operands: array of TX86Operand; const Options: TEvexOptions; Rounding: TEvexRoundingMode = erNone; SuppressExceptions: Boolean = False): Integer; overload; static;
    class function SelectForm(const Mnemonic: string; const Operands: array of TX86Operand; const Options: TEvexOptions; Rounding: TEvexRoundingMode; SuppressExceptions: Boolean; VectorLengthHint: TEvexVectorLengthHint): Integer; overload; static;
    class function EncodeForm(FormIndex: Integer; const Operands: array of TX86Operand; const Options: TEvexOptions; Rounding: TEvexRoundingMode = erNone; SuppressExceptions: Boolean = False): TBytes; static;
    class function Encode(const Mnemonic: string; const Operands: array of TX86Operand): TBytes; overload; static;
    class function Encode(const Mnemonic: string; const Operands: array of TX86Operand; const Options: TEvexOptions; Rounding: TEvexRoundingMode = erNone; SuppressExceptions: Boolean = False): TBytes; overload; static;
    class function Encode(const Mnemonic: string; const Operands: array of TX86Operand; const Options: TEvexOptions; Rounding: TEvexRoundingMode; SuppressExceptions: Boolean; VectorLengthHint: TEvexVectorLengthHint): TBytes; overload; static;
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

function ValidRaw8(const Operand: TX86Operand): Boolean;
begin
  Result := (Operand.Kind = xokImmediate) and (Operand.Imm >= -128) and (Operand.Imm <= 255);
end;

function VsibFormMatches(const Form: TEvexDbForm; const Operands: array of TX86Operand; const Options: TEvexOptions; Rounding: TEvexRoundingMode; SuppressExceptions: Boolean): Boolean;
var
  RegIndex, MemIndex: Integer;
  Address: TX86Address;
  BaseWidth: TX86RegisterWidth;
begin
  Result := False;
  if Length(Operands) <> 2 then Exit;
  if (Options.MaskID = 0) or (Options.MaskID > 7) or Options.Zeroing or Options.Broadcast or (Rounding <> erNone) or SuppressExceptions then Exit;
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

function FormMatches(const Form: TEvexDbForm; const Operands: array of TX86Operand; const Options: TEvexOptions; Rounding: TEvexRoundingMode; SuppressExceptions: Boolean; VectorLengthHint: TEvexVectorLengthHint): Boolean;
var
  O: TX86Operand;
  RmIndex, RegIndex, OperandCount: Integer;
begin
  case VectorLengthHint of
    evlhAuto: ;
    evlh128: if Form.VectorLength <> dbvl128 then Exit(False);
    evlh256: if Form.VectorLength <> dbvl256 then Exit(False);
    evlh512: if Form.VectorLength <> dbvl512 then Exit(False);
  else
    Exit(False);
  end;
  if Form.Layout in [eolGather, eolScatter] then Exit(VsibFormMatches(Form, Operands, Options, Rounding, SuppressExceptions));
  if Form.Layout = eolMri then
  begin
    Result := False;
    if Length(Operands) <> 3 then Exit;
    if (Options.MaskID > 7) or Options.Broadcast or (Options.Zeroing and (Options.MaskID = 0)) or (Rounding <> erNone) or SuppressExceptions then Exit;
    if not ValidVector(Operands[1], Form.RegisterLength) or not ValidRaw8(Operands[2]) then Exit;
    O := Operands[0];
    case Form.RmKind of
      ermRegister: Result := ValidVector(O, Form.RmRegisterLength);
      ermMemory:
        Result := not Options.Zeroing and (O.Kind = xokMemory) and O.Mem.IsValid and ValidAddress(O.Mem.Address) and (O.Mem.Size = Form.RmSize);
    end;
    Exit;
  end;
  if Form.Layout in [eolKrm, eolM2v] then
  begin
    Result := False;
    if Length(Operands) <> 2 then Exit;
    if (Options.MaskID <> 0) or Options.Zeroing or Options.Broadcast or (Rounding <> erNone) or SuppressExceptions then Exit;
    if (Operands[1].Kind <> xokRegister) or not Operands[1].Reg.IsValid then Exit;
    if Form.Layout = eolKrm then
      Result := (Operands[0].Kind = xokRegister) and Operands[0].Reg.IsValid and
        (Operands[0].Reg.Kind = xrkMask) and ValidVector(Operands[1], Form.VectorLength)
    else
      Result := ValidVector(Operands[0], Form.VectorLength) and (Operands[1].Reg.Kind = xrkMask);
    Exit;
  end;
  if Form.Layout in [eolKvm, eolKvmi] then
  begin
    Result := False;
    OperandCount := 3;
    if Form.Layout = eolKvmi then OperandCount := 4;
    if Length(Operands) <> OperandCount then Exit;
    if (Options.MaskID > 7) or Options.Zeroing or (Rounding <> erNone) then Exit;
    if SuppressExceptions and (not Form.SupportsSae or (Form.RmKind <> ermRegister) or (Form.VectorLength <> dbvl512)) then Exit;
    if (Operands[0].Kind <> xokRegister) or not Operands[0].Reg.IsValid or (Operands[0].Reg.Kind <> xrkMask) then Exit;
    if not ValidVector(Operands[1], Form.VectorLength) then Exit;
    if (Form.Layout = eolKvmi) and not ValidRaw8(Operands[3]) then Exit;
    O := Operands[2];
    case Form.RmKind of
      ermRegister: Result := not Options.Broadcast and ValidVector(O, Form.RmRegisterLength);
      ermMemory, ermBroadcast:
        Result := (O.Kind = xokMemory) and O.Mem.IsValid and ValidAddress(O.Mem.Address) and
          (O.Mem.Size = Form.RmSize) and (Options.Broadcast = (Form.RmKind = ermBroadcast));
    end;
    Exit;
  end;
  Result := False;
  RegIndex := 0;
  OperandCount := 2;
  case Form.Layout of
    eolRvm:
      begin
        RmIndex := 2;
        OperandCount := 3;
      end;
    eolRmi:
      begin
        RmIndex := 1;
        OperandCount := 3;
      end;
    eolRvmi:
      begin
        RmIndex := 2;
        OperandCount := 4;
      end;
    eolVmi:
      begin
        RmIndex := 1;
        OperandCount := 3;
      end;
    eolRm: RmIndex := 1;
    eolRr:
      begin
        RmIndex := 0;
        RegIndex := 1;
      end;
    eolMr:
      begin
        RmIndex := 0;
        RegIndex := 1;
        if Options.Zeroing or (Form.RmKind <> ermMemory) then Exit;
      end;
  else
    Exit;
  end;
  if Length(Operands) <> OperandCount then Exit;
  if (Options.MaskID > 7) or (Options.Zeroing and (Options.MaskID = 0)) then Exit;
  if SuppressExceptions then
    if not Form.SupportsSae or (Form.RmKind <> ermRegister) or (Form.VectorLength <> dbvl512) or (Rounding <> erNone) then Exit;
  case Rounding of
    erNone: ;
    erNearest, erDown, erUp, erTruncate:
      if not Form.SupportsEmbeddedRounding or (Form.RmKind <> ermRegister) or (Form.VectorLength <> dbvl512) then Exit;
  else
    Exit;
  end;
  if not ValidVector(Operands[RegIndex], Form.RegisterLength) then Exit;
  if (Form.Layout in [eolRvm, eolRvmi]) and not ValidVector(Operands[1], Form.VectorLength) then Exit;
  if (Form.Layout in [eolRmi, eolVmi]) and not ValidRaw8(Operands[2]) then Exit;
  if (Form.Layout = eolRvmi) and not ValidRaw8(Operands[3]) then Exit;
  O := Operands[RmIndex];
  case Form.RmKind of
    ermRegister:
      Result := not Options.Broadcast and ValidVector(O, Form.RmRegisterLength);
    ermMemory, ermBroadcast:
      Result := (O.Kind = xokMemory) and O.Mem.IsValid and ValidAddress(O.Mem.Address) and
        (O.Mem.Size = Form.RmSize) and (Options.Broadcast = (Form.RmKind = ermBroadcast));
  end;
end;

class function TEvexInstructionEncoder.SelectForm(const Mnemonic: string; const Operands: array of TX86Operand; const Options: TEvexOptions; Rounding: TEvexRoundingMode; SuppressExceptions: Boolean): Integer;
begin
  Result := SelectForm(Mnemonic, Operands, Options, Rounding, SuppressExceptions, evlhAuto);
end;

class function TEvexInstructionEncoder.SelectForm(const Mnemonic: string; const Operands: array of TX86Operand; const Options: TEvexOptions; Rounding: TEvexRoundingMode; SuppressExceptions: Boolean; VectorLengthHint: TEvexVectorLengthHint): Integer;
var
  M, I, F, Found: Integer;
begin
  Result := -1;
  Found := -1;
  M := TEvexInstructionDb.MnemonicIndexOf(Mnemonic);
  if M < 0 then Exit;
  for I := 0 to TEvexInstructionDb.MnemonicFormCount(M) - 1 do
  begin
    F := TEvexInstructionDb.MnemonicFormIndex(M, I);
    if not FormMatches(TEvexInstructionDb.Form(F)^, Operands, Options, Rounding, SuppressExceptions, VectorLengthHint) then Continue;
    if VectorLengthHint <> evlhAuto then Exit(F);
    if Found >= 0 then Exit(-1);
    Found := F;
  end;
  Result := Found;
end;

class function TEvexInstructionEncoder.EncodeForm(FormIndex: Integer; const Operands: array of TX86Operand; const Options: TEvexOptions; Rounding: TEvexRoundingMode; SuppressExceptions: Boolean): TBytes;
var
  F: PEvexDbForm;
  D: TEncodingDescriptor;
  E: TDbEncodingInfo;
  Flags: Cardinal;
begin
  F := TEvexInstructionDb.Form(FormIndex);
  if not FormMatches(F^, Operands, Options, Rounding, SuppressExceptions, evlhAuto) then raise EX86EvexError.Create('Invalid operands or options for EVEX form');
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
  Flags := DB_EF_EVEX_MASK;
  if Options.Zeroing then Flags := Flags or DB_EF_EVEX_ZERO;
  if Options.Broadcast then Flags := Flags or DB_EF_EVEX_B;
  if SuppressExceptions then Flags := Flags or DB_EF_EVEX_B or DB_EF_EVEX_SAE;
  if Rounding <> erNone then Flags := Flags or DB_EF_EVEX_B or DB_EF_EVEX_RC or (Cardinal(Ord(Rounding) - 1) shl DB_EF_EVEX_RC_SHIFT);
  if F^.Layout = eolMri then
  begin
    D.ModRegOperandIdx := 1;
    D.ModRmOperandIdx := 0;
    D.ImmediateOperandIdx := 2;
    D.ImmKind := ikRaw8;
    D.ImmediateBytes := 1;
    D.OperandCount := 4;
    E := TDbEncodingInfo.Evex(F^.OpcodeMap, F^.MandatoryPrefix, F^.W, F^.VectorLength, -1, 3, F^.TupleScale, Flags);
    Exit(TX86FormEncoder.EncodeSelected(D, E, [Operands[0], Operands[1], Operands[2], TX86Operand.RegOp(TX86RegisterRef.Mask(Options.MaskID))]));
  end;
  if F^.Layout in [eolKrm, eolM2v] then
  begin
    D.ModRmOperandIdx := 1;
    D.OperandCount := 3;
    E := TDbEncodingInfo.Evex(F^.OpcodeMap, F^.MandatoryPrefix, F^.W, F^.VectorLength, -1, 2, F^.TupleScale, Flags);
    Exit(TX86FormEncoder.EncodeSelected(D, E, [Operands[0], Operands[1], TX86Operand.RegOp(TX86RegisterRef.Mask(0))]));
  end;
  if F^.Layout in [eolKvm, eolKvmi] then
  begin
    D.ModRmOperandIdx := 2;
    if F^.Layout = eolKvmi then
    begin
      D.ImmediateOperandIdx := 3;
      D.ImmKind := ikRaw8;
      D.ImmediateBytes := 1;
      D.OperandCount := 5;
      E := TDbEncodingInfo.Evex(F^.OpcodeMap, F^.MandatoryPrefix, F^.W, F^.VectorLength, 1, 4, F^.TupleScale, Flags);
      Exit(TX86FormEncoder.EncodeSelected(D, E, [Operands[0], Operands[1], Operands[2], Operands[3], TX86Operand.RegOp(TX86RegisterRef.Mask(Options.MaskID))]));
    end;
    D.OperandCount := 4;
    E := TDbEncodingInfo.Evex(F^.OpcodeMap, F^.MandatoryPrefix, F^.W, F^.VectorLength, 1, 3, F^.TupleScale, Flags);
    Exit(TX86FormEncoder.EncodeSelected(D, E, [Operands[0], Operands[1], Operands[2], TX86Operand.RegOp(TX86RegisterRef.Mask(Options.MaskID))]));
  end;
  if F^.Layout in [eolRm, eolMr, eolRr] then
  begin
    if F^.Layout in [eolMr, eolRr] then D.ModRegOperandIdx := 1;
    D.ModRmOperandIdx := 1 - D.ModRegOperandIdx;
    D.OperandCount := 3;
    E := TDbEncodingInfo.Evex(F^.OpcodeMap, F^.MandatoryPrefix, F^.W, F^.VectorLength, -1, 2, F^.TupleScale, Flags);
    Exit(TX86FormEncoder.EncodeSelected(D, E, [Operands[0], Operands[1], TX86Operand.RegOp(TX86RegisterRef.Mask(Options.MaskID))]));
  end;
  if F^.Layout = eolVmi then
  begin
    D.ModRMKind := mkFixedRegField;
    D.FixedRegValue := F^.FixedRegValue;
    D.ModRmOperandIdx := 1;
    D.ImmediateOperandIdx := 2;
    D.ImmKind := ikRaw8;
    D.ImmediateBytes := 1;
    D.OperandCount := 4;
    E := TDbEncodingInfo.Evex(F^.OpcodeMap, F^.MandatoryPrefix, F^.W, F^.VectorLength, 0, 3, F^.TupleScale, Flags);
    Exit(TX86FormEncoder.EncodeSelected(D, E, [Operands[0], Operands[1], Operands[2], TX86Operand.RegOp(TX86RegisterRef.Mask(Options.MaskID))]));
  end;
  if F^.Layout = eolRmi then
  begin
    D.ModRmOperandIdx := 1;
    D.ImmediateOperandIdx := 2;
    D.ImmKind := ikRaw8;
    D.ImmediateBytes := 1;
    D.OperandCount := 4;
    E := TDbEncodingInfo.Evex(F^.OpcodeMap, F^.MandatoryPrefix, F^.W, F^.VectorLength, -1, 3, F^.TupleScale, Flags);
    Exit(TX86FormEncoder.EncodeSelected(D, E, [Operands[0], Operands[1], Operands[2], TX86Operand.RegOp(TX86RegisterRef.Mask(Options.MaskID))]));
  end;
  if F^.Layout = eolRvmi then
  begin
    D.ModRmOperandIdx := 2;
    D.ImmediateOperandIdx := 3;
    D.ImmKind := ikRaw8;
    D.ImmediateBytes := 1;
    D.OperandCount := 5;
    E := TDbEncodingInfo.Evex(F^.OpcodeMap, F^.MandatoryPrefix, F^.W, F^.VectorLength, 1, 4, F^.TupleScale, Flags);
    Exit(TX86FormEncoder.EncodeSelected(D, E, [Operands[0], Operands[1], Operands[2], Operands[3], TX86Operand.RegOp(TX86RegisterRef.Mask(Options.MaskID))]));
  end;
  D.ModRmOperandIdx := 2;
  D.OperandCount := 4;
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

class function TEvexInstructionEncoder.Encode(const Mnemonic: string; const Operands: array of TX86Operand; const Options: TEvexOptions; Rounding: TEvexRoundingMode; SuppressExceptions: Boolean): TBytes;
begin
  Result := Encode(Mnemonic, Operands, Options, Rounding, SuppressExceptions, evlhAuto);
end;

class function TEvexInstructionEncoder.Encode(const Mnemonic: string; const Operands: array of TX86Operand; const Options: TEvexOptions; Rounding: TEvexRoundingMode; SuppressExceptions: Boolean; VectorLengthHint: TEvexVectorLengthHint): TBytes;
var
  F: Integer;
begin
  F := SelectForm(Mnemonic, Operands, Options, Rounding, SuppressExceptions, VectorLengthHint);
  if F < 0 then raise EX86EvexError.CreateFmt('Unsupported or ambiguous EVEX form or operands: %s', [Mnemonic]);
  Result := EncodeForm(F, Operands, Options, Rounding, SuppressExceptions);
end;

end.
