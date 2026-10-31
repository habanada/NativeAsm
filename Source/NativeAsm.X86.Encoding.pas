unit NativeAsm.X86.Encoding;

{$ALIGN ON}
{$MINENUMSIZE 4}

interface

uses
  System.SysUtils,
  NativeAsm.InstructionDB,
  NativeAsm.X86.Model,
  NativeAsm.X86.Addressing,
  NativeAsm.X86.Prefixes;

type
  EX86EncodingError = class(EX86ModelError);

  TX86FormEncoder = record
    class function EncodeForm(FormIndex: Integer; const Operands: array of TX86Operand): TBytes; static;
    class function EncodeSelected(const Descriptor: TEncodingDescriptor; const Encoding: TDbEncodingInfo; const Operands: array of TX86Operand): TBytes; static;
  end;

implementation

type
  TX86ModRMPlan = record
    Present: Boolean;
    FixedByte: Boolean;
    FixedValue: Byte;
    RegLow3: Byte;
    HasRmRegister: Boolean;
    RmRegister: TX86RegisterRef;
    HasAddress: Boolean;
    Address: TX86AddressEncoding;
  end;

procedure AppendByte(var Bytes: TBytes; Value: Byte);
var
  N: Integer;
begin
  N := Length(Bytes);
  SetLength(Bytes, N + 1);
  Bytes[N] := Value;
end;

procedure AppendCardinal(var Bytes: TBytes; Value: Cardinal);
var
  I: Integer;
begin
  for I := 0 to 3 do
  begin
    AppendByte(Bytes, Byte(Value));
    Value := Value shr 8;
  end;
end;

function ImmKindMatches(Kind: TImmKind; Value: Int64): Boolean;
begin
  case Kind of
    ikRaw8: Result := (Value >= -128) and (Value <= 255);
    ikSigned8: Result := (Value >= -128) and (Value <= 127);
    ikUnsigned8: Result := (Value >= 0) and (Value <= 255);
    ikRaw16: Result := (Value >= -32768) and (Value <= 65535);
    ikUnsigned16: Result := (Value >= 0) and (Value <= 65535);
    ikRaw32: Result := (Value >= Low(Integer)) and (Value <= Int64($FFFFFFFF));
    ikSigned32: Result := (Value >= Low(Integer)) and (Value <= High(Integer));
    ikUnsigned32: Result := (Value >= 0) and (Value <= Int64($FFFFFFFF));
    ikRaw64: Result := True;
  else
    Result := False;
  end;
end;

procedure EmitImmediate(var Bytes: TBytes; const Operands: array of TX86Operand; OperandIndex: Integer; Kind: TImmKind; ByteCount: Integer; const Name: string);
var
  O: TX86Operand;
  U: UInt64;
  I: Integer;
begin
  if ByteCount = 0 then Exit;
  if not (ByteCount in [1, 2, 4, 8]) then raise EX86EncodingError.CreateFmt('%s has invalid width %d', [Name, ByteCount]);
  if (OperandIndex < 0) or (OperandIndex > High(Operands)) then raise EX86EncodingError.CreateFmt('%s operand index %d is out of range', [Name, OperandIndex]);
  O := Operands[OperandIndex];
  if not O.IsValid then raise EX86EncodingError.CreateFmt('%s operand is invalid', [Name]);
  if O.Kind <> xokImmediate then raise EX86EncodingError.CreateFmt('%s operand must be an immediate', [Name]);
  if not ImmKindMatches(Kind, O.Imm) then raise EX86EncodingError.CreateFmt('%s value is out of range', [Name]);
  U := 0;
  Move(O.Imm, U, SizeOf(U));
  for I := 0 to ByteCount - 1 do AppendByte(Bytes, Byte(U shr (I * 8)));
end;

procedure AppendPrefix(var Bytes: TBytes; const Prefix: TX86PrefixEncoding);
var
  I: Integer;
begin
  for I := 0 to Prefix.PrefixSize - 1 do AppendByte(Bytes, Prefix.ByteAt(I));
end;

function MapToX86(Value: TDbOpcodeMapEx): TX86OpcodeMap;
begin
  Result := TX86OpcodeMap(Ord(Value));
end;

function PrefixToX86(Value: TMandatoryPrefix): TX86MandatoryPrefix;
begin
  case Value of
    mp66: Result := xmp66;
    mpF3: Result := xmpF3;
    mpF2: Result := xmpF2;
  else
    Result := xmpNone;
  end;
end;

function OperandHasGpWidth(const Operand: TX86Operand; Width: TX86RegisterWidth; MemorySize: TX86MemorySize): Boolean;
begin
  case Operand.Kind of
    xokRegister:
      Result := (Operand.Reg.Kind = xrkGp) and (Operand.Reg.Width = Width);
    xokMemory:
      Result := Operand.Mem.Size = MemorySize;
  else
    Result := False;
  end;
end;

function ResolveW(const Encoding: TDbEncodingInfo; const Operands: array of TX86Operand): Boolean;
var
  I: Integer;
begin
  case Encoding.W of
    dbw1: Exit(True);
    dbw0, dbwIgnored: Exit(False);
  end;
  for I := 0 to High(Operands) do
    if OperandHasGpWidth(Operands[I], xrw64, xms64) then Exit(True);
  Result := False;
end;

function NeedsOperandSize66(const Descriptor: TEncodingDescriptor; const Operands: array of TX86Operand): Boolean;
var
  I: Integer;
begin
  if Descriptor.Raw66 then Exit(True);
  case Descriptor.Legacy66Policy of
    p66ForceOperandSize, p66MandatoryOpcode: Exit(True);
    p66ByResolvedGpWidth:
      begin
        for I := 0 to High(Operands) do
          if OperandHasGpWidth(Operands[I], xrw16, xms16) then Exit(True);
      end;
  end;
  Result := False;
end;

function OperandAt(const Operands: array of TX86Operand; Index: Integer; const Name: string): TX86Operand;
begin
  if (Index < 0) or (Index > High(Operands)) then raise EX86EncodingError.CreateFmt('%s operand index %d is out of range', [Name, Index]);
  Result := Operands[Index];
  if not Result.IsValid then raise EX86EncodingError.CreateFmt('%s operand is invalid', [Name]);
end;

function RegisterAt(const Operands: array of TX86Operand; Index: Integer; const Name: string): TX86RegisterRef;
var
  O: TX86Operand;
begin
  O := OperandAt(Operands, Index, Name);
  if O.Kind <> xokRegister then raise EX86EncodingError.CreateFmt('%s operand must be a register', [Name]);
  Result := O.Reg;
end;

procedure PlanRmOperand(var Plan: TX86ModRMPlan; var PrefixOperands: TX86PrefixOperands; const Operand: TX86Operand; Disp8Scale: Integer);
begin
  case Operand.Kind of
    xokRegister:
      begin
        Plan.HasRmRegister := True;
        Plan.RmRegister := Operand.Reg;
        PrefixOperands.HasRm := True;
        PrefixOperands.RmField := Operand.Reg;
      end;
    xokMemory:
      begin
        Plan.HasAddress := True;
        Plan.Address := TX86AddressEncoder.Encode(Operand.Mem.Address, Disp8Scale);
        PrefixOperands.HasAddress := True;
        PrefixOperands.Address := Plan.Address;
      end;
  else
    raise EX86EncodingError.Create('ModRM r/m operand must be register or memory');
  end;
end;

procedure BuildModRMPlan(const Descriptor: TEncodingDescriptor; const Encoding: TDbEncodingInfo; const Operands: array of TX86Operand; out Plan: TX86ModRMPlan; out PrefixOperands: TX86PrefixOperands);
var
  O: TX86Operand;
  R: TX86RegisterRef;
  Scale: Integer;
begin
  Plan := Default(TX86ModRMPlan);
  PrefixOperands := Default(TX86PrefixOperands);
  if Encoding.TupleScale = 0 then Scale := 1 else Scale := Encoding.TupleScale;
  case Descriptor.ModRMKind of
    mkNone:
      ;
    mkFixedByte:
      begin
        Plan.Present := True;
        Plan.FixedByte := True;
        Plan.FixedValue := Descriptor.FixedModRMByte;
      end;
    mkFromOperands:
      begin
        Plan.Present := True;
        R := RegisterAt(Operands, Descriptor.ModRegOperandIdx, 'ModRM reg');
        Plan.RegLow3 := R.Low3;
        PrefixOperands.HasReg := True;
        PrefixOperands.RegField := R;
        O := OperandAt(Operands, Descriptor.ModRmOperandIdx, 'ModRM r/m');
        PlanRmOperand(Plan, PrefixOperands, O, Scale);
      end;
    mkFixedRegField, mkIgnoredRegCanonicalZero:
      begin
        Plan.Present := True;
        if Descriptor.ModRMKind = mkFixedRegField then
        begin
          if Descriptor.FixedRegValue > 7 then raise EX86EncodingError.Create('Fixed ModRM reg field must be in range 0..7');
          Plan.RegLow3 := Descriptor.FixedRegValue;
        end
        else
          Plan.RegLow3 := 0;
        O := OperandAt(Operands, Descriptor.ModRmOperandIdx, 'ModRM r/m');
        PlanRmOperand(Plan, PrefixOperands, O, Scale);
      end;
  else
    raise EX86EncodingError.Create('Unsupported ModRM descriptor kind');
  end;
end;

procedure AddOpcodeRegister(const Descriptor: TEncodingDescriptor; const Operands: array of TX86Operand; var PrefixOperands: TX86PrefixOperands; var Opcode: Byte);
var
  R: TX86RegisterRef;
begin
  if not Descriptor.OpcodePlusReg then Exit;
  if PrefixOperands.HasRm or PrefixOperands.HasAddress then raise EX86EncodingError.Create('Opcode+reg cannot share r/m prefix extension state');
  R := RegisterAt(Operands, Descriptor.OpcodeRegOperandIdx, 'Opcode register');
  PrefixOperands.HasRm := True;
  PrefixOperands.RmField := R;
  Opcode := Opcode + R.Low3;
end;

procedure AddVvvv(const Encoding: TDbEncodingInfo; const Operands: array of TX86Operand; var PrefixOperands: TX86PrefixOperands);
begin
  if Encoding.VvvvOperandIdx < 0 then Exit;
  PrefixOperands.HasVvvv := True;
  PrefixOperands.Vvvv := RegisterAt(Operands, Encoding.VvvvOperandIdx, 'vvvv');
end;

function MaskID(const Encoding: TDbEncodingInfo; const Operands: array of TX86Operand): Integer;
var
  R: TX86RegisterRef;
begin
  if Encoding.MaskOperandIdx < 0 then Exit(0);
  R := RegisterAt(Operands, Encoding.MaskOperandIdx, 'mask');
  if R.Kind <> xrkMask then raise EX86EncodingError.Create('Mask operand must be a mask register');
  Result := R.ID;
end;

function ResolveEvexLength(Value: TDbVectorLength): TX86EvexLength;
begin
  case Value of
    dbvl256: Result := xel256;
    dbvl512: Result := xel512;
  else
    Result := xel128;
  end;
end;

function ResolveEvexRounding(const Encoding: TDbEncodingInfo): TX86EvexRounding;
begin
  if not Encoding.HasFlag(DB_EF_EVEX_RC) then Exit(xerNone);
  case (Encoding.Flags and DB_EF_EVEX_RC_MASK) shr DB_EF_EVEX_RC_SHIFT of
    0: Result := xerNearest;
    1: Result := xerDown;
    2: Result := xerUp;
    3: Result := xerTruncate;
  else
    raise EX86EncodingError.Create('Invalid embedded rounding control');
  end;
end;

function ResolveVexL(Value: TDbVectorLength): Boolean;
begin
  Result := Value = dbvl256;
end;

procedure EmitExternalPrefixes(var Bytes: TBytes; AddressSize, OperandSize66: Boolean; MandatoryPrefix: TMandatoryPrefix; PrefixIsEmbedded: Boolean);
begin
  if AddressSize then AppendByte(Bytes, $67);
  if PrefixIsEmbedded then Exit;
  if OperandSize66 and (MandatoryPrefix <> mp66) then AppendByte(Bytes, $66);
  case MandatoryPrefix of
    mp66: AppendByte(Bytes, $66);
    mpF2: AppendByte(Bytes, $F2);
    mpF3: AppendByte(Bytes, $F3);
  end;
end;

procedure EmitLegacyOpcodeMap(var Bytes: TBytes; Map: TDbOpcodeMapEx);
begin
  case Map of
    dbom0: ;
    dbom1: AppendByte(Bytes, $0F);
    dbom2:
      begin
        AppendByte(Bytes, $0F);
        AppendByte(Bytes, $38);
      end;
    dbom3:
      begin
        AppendByte(Bytes, $0F);
        AppendByte(Bytes, $3A);
      end;
  else
    raise EX86EncodingError.Create('Legacy encoding supports opcode maps 0..3');
  end;
end;

procedure EmitModRM(var Bytes: TBytes; const Plan: TX86ModRMPlan);
var
  B: Byte;
begin
  if not Plan.Present then Exit;
  if Plan.FixedByte then
  begin
    AppendByte(Bytes, Plan.FixedValue);
    Exit;
  end;
  if Plan.HasRmRegister then
    AppendByte(Bytes, $C0 or (Plan.RegLow3 shl 3) or Plan.RmRegister.Low3)
  else if Plan.HasAddress then
  begin
    AppendByte(Bytes, Plan.Address.ModRM(Plan.RegLow3));
    if Plan.Address.HasSib then AppendByte(Bytes, Plan.Address.SibValue);
    case Plan.Address.DispEncoding of
      xde8:
        begin
          B := Byte(Plan.Address.Disp8Value);
          AppendByte(Bytes, B);
        end;
      xde32: AppendCardinal(Bytes, Plan.Address.Disp32Value);
    end;
  end
  else
    raise EX86EncodingError.Create('ModRM descriptor has no r/m source');
end;

class function TX86FormEncoder.EncodeForm(FormIndex: Integer; const Operands: array of TX86Operand): TBytes;
var
  D: PEncodingDescriptor;
  E: TDbEncodingInfo;
begin
  D := TInstructionDb.Form(FormIndex);
  E := TInstructionDb.EncodingInfo(FormIndex);
  Result := EncodeSelected(D^, E, Operands);
end;

class function TX86FormEncoder.EncodeSelected(const Descriptor: TEncodingDescriptor; const Encoding: TDbEncodingInfo; const Operands: array of TX86Operand): TBytes;
var
  Plan: TX86ModRMPlan;
  PrefixOperands: TX86PrefixOperands;
  Prefix: TX86PrefixEncoding;
  VexControl: TX86VexControl;
  EvexControl: TX86EvexControl;
  W, Operand66, EmbeddedPrefix: Boolean;
  Opcode: Byte;
  I: Integer;
begin
  if Descriptor.OperandCount <> Length(Operands) then raise EX86EncodingError.CreateFmt('Descriptor expects %d operands but received %d', [Descriptor.OperandCount, Length(Operands)]);
  for I := 0 to High(Operands) do if not Operands[I].IsValid then raise EX86EncodingError.CreateFmt('Operand %d is invalid', [I]);
  Encoding.Validate(Length(Operands));
  if Descriptor.HasFixup then raise EX86EncodingError.Create('Fixups are not supported by the canonical form encoder yet');
  BuildModRMPlan(Descriptor, Encoding, Operands, Plan, PrefixOperands);
  Opcode := Descriptor.Opcode;
  AddOpcodeRegister(Descriptor, Operands, PrefixOperands, Opcode);
  AddVvvv(Encoding, Operands, PrefixOperands);
  W := ResolveW(Encoding, Operands);
  Operand66 := NeedsOperandSize66(Descriptor, Operands);
  Prefix := Default(TX86PrefixEncoding);
  case Encoding.EffectivePrefix of
    dbpLegacyRex:
      Prefix := TX86PrefixEncoder.Rex(W, PrefixOperands);
    dbpRex2:
      Prefix := TX86PrefixEncoder.Rex2(MapToX86(Encoding.OpcodeMap), W, PrefixOperands);
    dbpVex:
      begin
        VexControl := TX86VexControl.Create(MapToX86(Encoding.OpcodeMap), PrefixToX86(Encoding.MandatoryPrefix), W, ResolveVexL(Encoding.VectorLength));
        Prefix := TX86PrefixEncoder.Vex(VexControl, PrefixOperands);
      end;
    dbpEvex:
      begin
        if Encoding.HasFlag(DB_EF_APX_LEGACY) then
          EvexControl := TX86EvexControl.ApxLegacy(PrefixToX86(Encoding.MandatoryPrefix), W, Encoding.HasFlag(DB_EF_EVEX_ND), Encoding.HasFlag(DB_EF_EVEX_NF))
        else if Encoding.HasFlag(DB_EF_APX_VEX) then
          EvexControl := TX86EvexControl.ApxVex(MapToX86(Encoding.OpcodeMap), PrefixToX86(Encoding.MandatoryPrefix), W, ResolveVexL(Encoding.VectorLength), Encoding.HasFlag(DB_EF_EVEX_NF))
        else
          EvexControl := TX86EvexControl.Vector(MapToX86(Encoding.OpcodeMap), PrefixToX86(Encoding.MandatoryPrefix), W, ResolveEvexLength(Encoding.VectorLength), Encoding.HasFlag(DB_EF_EVEX_ZERO), Encoding.HasFlag(DB_EF_EVEX_B), MaskID(Encoding, Operands));
        Prefix := TX86PrefixEncoder.Evex(EvexControl, PrefixOperands, ResolveEvexRounding(Encoding), Encoding.HasFlag(DB_EF_EVEX_SAE));
      end;
  end;
  Result := nil;
  EmbeddedPrefix := Encoding.EffectivePrefix in [dbpVex, dbpEvex];
  EmitExternalPrefixes(Result, Prefix.AddressSizePrefix or Descriptor.Raw67, Operand66, Encoding.MandatoryPrefix, EmbeddedPrefix);
  AppendPrefix(Result, Prefix);
  if Encoding.EffectivePrefix = dbpLegacyRex then EmitLegacyOpcodeMap(Result, Encoding.OpcodeMap);
  AppendByte(Result, Opcode);
  EmitModRM(Result, Plan);
  EmitImmediate(Result, Operands, Descriptor.ImmediateOperandIdx, Descriptor.ImmKind, Descriptor.ImmediateBytes, 'Immediate');
  EmitImmediate(Result, Operands, Descriptor.ImmediateOperandIdx2, Descriptor.ImmKind2, Descriptor.ImmediateBytes2, 'Second immediate');
end;

end.
