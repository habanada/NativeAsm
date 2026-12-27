{ NativeASM | Copyright (c) 2026 Selahattin Erkoc }
{ SPDX-License-Identifier: MIT }
unit NativeAsm.Disassembler;

{$ALIGN ON}
{$MINENUMSIZE 4}
{$RTTI EXPLICIT METHODS([]) PROPERTIES([]) FIELDS([])}
{$WEAKLINKRTTI ON}

interface

uses
  System.SysUtils,
  System.Classes,
  NativeAsm.InstructionDB;

type
  TNativeAsmDisasmDatabase = (ddbCore, ddbSimd, ddbBmi, ddbAvx, ddbData, ddbEvex, ddbDecodeOnly, ddbOpmask);
  TNativeAsmDisasmMode = (dm32, dm64);

  TNativeAsmDisasmRegisterKind = (drkNone, drkGp, drkMm, drkXmm, drkYmm, drkZmm, drkMask);
  TNativeAsmDisasmOperandKind = (dokUnknown, dokRegister, dokMemory, dokImmediate, dokRelative);
  TNativeAsmDisasmRounding = (drNone, drNearest, drDown, drUp, drZero);
  TNativeAsmDisasmEncodingKind = (dekUnknown, dekLegacy, dekVex, dekEvex, dekRex2, dekApxEvex);

  TNativeAsmDisasmRegister = record
    Kind: TNativeAsmDisasmRegisterKind;
    Index: Integer;
    WidthBits: Integer;
    High8: Boolean;
  end;

  TNativeAsmDisasmMemory = record
    WidthBits: Integer;
    AddressBits: Integer;
    Segment: string;
    HasBase: Boolean;
    Base: TNativeAsmDisasmRegister;
    HasIndex: Boolean;
    Index: TNativeAsmDisasmRegister;
    Scale: Integer;
    Displacement: Int64;
    RipRelative: Boolean;
    Vsib: Boolean;
    BroadcastCount: Integer;
  end;

  TNativeAsmDisasmOperand = record
    Kind: TNativeAsmDisasmOperandKind;
    RegisterValue: TNativeAsmDisasmRegister;
    Memory: TNativeAsmDisasmMemory;
    WidthBits: Integer;
    Immediate: UInt64;
    SignedImmediate: Int64;
    ImmediateIsSigned: Boolean;
    MaskID: Byte;
    Zeroing: Boolean;
    Rounding: TNativeAsmDisasmRounding;
    SuppressExceptions: Boolean;
  end;

  TNativeAsmDisasmEncoding = record
    Kind: TNativeAsmDisasmEncodingKind;
    Has66: Boolean;
    Has67: Boolean;
    HasLock: Boolean;
    HasF2: Boolean;
    HasF3: Boolean;
    Rex: Byte;
    OpcodeMap: Byte;
    W: Byte;
    VectorBits: Integer;
    MaskID: Byte;
    Zeroing: Boolean;
    BBit: Boolean;
    HasModRM: Boolean;
    ModRM: Byte;
    Rex2: Byte;
    NonDestructive: Boolean;
    NoFlags: Boolean;
  end;

  TNativeAsmDisasmInstruction = record
    Address: NativeUInt;
    Offset: Integer;
    Size: Integer;
    Bytes: TBytes;
    Mnemonic: string;
    Text: string;
    OperandText: string;
    FormIndex: Integer;
    SourceSignature: string;
    SourceEncoding: string;
    NativeSupport: TNativeSupport;
    NativeRestriction: TNativeRestriction;
    NativeCanonicalization: TNativeCanonicalization;
    HasTarget: Boolean;
    TargetAddress: NativeUInt;
    CandidateCount: Integer;
    IsData: Boolean;
    Database: TNativeAsmDisasmDatabase;
    Extension: string;
    HasNativeMetadata: Boolean;
    Encoding: TNativeAsmDisasmEncoding;
    Operands: TArray<TNativeAsmDisasmOperand>;
    OperandsComplete: Boolean;
  end;

  TNativeAsmDisassembler = class sealed
  public
    class function DecodeOne(const Code: TBytes; BaseAddress: NativeUInt; Offset: Integer; out Info: TNativeAsmDisasmInstruction; Mode: TNativeAsmDisasmMode = dm64): Boolean; static;
    class function DecodeAll(const Code: TBytes; BaseAddress: NativeUInt = 0; Mode: TNativeAsmDisasmMode = dm64): TArray<TNativeAsmDisasmInstruction>; static;
    class function FormatInstruction(const Info: TNativeAsmDisasmInstruction; ShowAddress: Boolean = True; ShowBytes: Boolean = True): string; static;
    class function FormatAll(const Code: TBytes; BaseAddress: NativeUInt = 0; Mode: TNativeAsmDisasmMode = dm64): string; static;
    class function DatabaseName(Database: TNativeAsmDisasmDatabase): string; static;
  end;

implementation

uses
  NativeAsm.Simd.Db,
  NativeAsm.Avx.Db,
  NativeAsm.Bmi.Db,
  NativeAsm.Evex.Db,
  NativeAsm.X86.Model,
  NativeAsm.Opmask.Db;

type
  TDecodePrefix = record
    Has66: Boolean;
    Has67: Boolean;
    HasF0: Boolean;
    HasF2: Boolean;
    HasF3: Boolean;
    Rex: Byte;
    LegacyCount: Byte;
    Legacy: array[0..7] of Byte;
    Segment: string;
    Next: Integer;
  end;

  TVexPrefix = record
    Valid: Boolean;
    Size: Byte;
    Map: Byte;
    PP: Byte;
    W: Byte;
    L: Byte;
    R: Boolean;
    X: Boolean;
    B: Boolean;
    EncodedVvvv: Byte;
    Vvvv: Byte;
    OpcodePos: Integer;
  end;

  TEvexPrefix = record
    Valid: Boolean;
    Map: Byte;
    PP: Byte;
    W: Byte;
    LL: Byte;
    MaskID: Byte;
    Zeroing: Boolean;
    BBit: Boolean;
    R: Boolean;
    R4: Boolean;
    X: Boolean;
    B: Boolean;
    V4: Boolean;
    Vvvv: Byte;
    EncodedVvvv: Byte;
    OpcodePos: Integer;
  end;

  TDecodedRM = record
    Present: Boolean;
    IsRegister: Boolean;
    ModValue: Byte;
    RegField: Integer;
    RmField: Integer;
    HasSib: Boolean;
    HasBase: Boolean;
    HasIndex: Boolean;
    BaseReg: Integer;
    IndexReg: Integer;
    Scale: Integer;
    Disp: Int64;
    RipRelative: Boolean;
    Address32: Boolean;
    Address16: Boolean;
    Segment: string;
    EndPos: Integer;
  end;

  TDecodeCandidate = record
    Database: TNativeAsmDisasmDatabase;
    FormIndex: Integer;
    Prefix: TDecodePrefix;
    Vex: TVexPrefix;
    Evex: TEvexPrefix;
    OpcodePos: Integer;
    OpcodeByte: Byte;
    RM: TDecodedRM;
    ImmPos: Integer;
    ImmPos2: Integer;
    EndPos: Integer;
    Score: Integer;
  end;

  TFormIndexArray = TArray<Integer>;
  TLegacyDecodeIndex = array[TOpcodeMap, 0..255] of TFormIndexArray;
  TVexDecodeIndex = array[1..3, 0..3, 0..255] of TFormIndexArray;

var
  GCoreDecodeIndex: TLegacyDecodeIndex;
  GSimdDecodeIndex: TLegacyDecodeIndex;
  GAvxDecodeIndex: TVexDecodeIndex;
  GBmiDecodeIndex: TVexDecodeIndex;
  GOpmaskDecodeIndex: TVexDecodeIndex;
  GEvexDecodeIndex: TVexDecodeIndex;

function DecodePrefixes(const Code: TBytes; Start: Integer): TDecodePrefix;
var B: Byte;
begin
  Result := Default(TDecodePrefix);
  Result.Next := Start;
  while Result.Next < Length(Code) do
  begin
    B := Code[Result.Next];
    case B of
      $66:
        begin
          Result.Has66 := True;
          if Result.LegacyCount <= High(Result.Legacy) then Result.Legacy[Result.LegacyCount] := B;
          Inc(Result.LegacyCount);
        end;
      $67:
        begin
          Result.Has67 := True;
          if Result.LegacyCount <= High(Result.Legacy) then Result.Legacy[Result.LegacyCount] := B;
          Inc(Result.LegacyCount);
        end;
      $F0:
        begin
          Result.HasF0 := True;
          if Result.LegacyCount <= High(Result.Legacy) then Result.Legacy[Result.LegacyCount] := B;
          Inc(Result.LegacyCount);
        end;
      $F2:
        begin
          Result.HasF2 := True;
          if Result.LegacyCount <= High(Result.Legacy) then Result.Legacy[Result.LegacyCount] := B;
          Inc(Result.LegacyCount);
        end;
      $F3:
        begin
          Result.HasF3 := True;
          if Result.LegacyCount <= High(Result.Legacy) then Result.Legacy[Result.LegacyCount] := B;
          Inc(Result.LegacyCount);
        end;
      $40..$4F: Result.Rex := B;
    else
      Exit;
    end;
    Inc(Result.Next);
  end;
end;

function DecodePrefixes32(const Code: TBytes; Start: Integer): TDecodePrefix;
var B: Byte;
begin
  Result := Default(TDecodePrefix);
  Result.Next := Start;
  while (Result.Next < Length(Code)) and (Result.Next - Start < 15) do
  begin
    B := Code[Result.Next];
    case B of
      $66, $67, $F0, $F2, $F3:
        begin
          if (B = $66) and Result.Has66 then Break;
          if (B = $67) and Result.Has67 then Break;
          if (B = $F0) and Result.HasF0 then Break;
          if (B = $F2) and Result.HasF2 then Break;
          if (B = $F3) and Result.HasF3 then Break;
          if Result.LegacyCount >= Length(Result.Legacy) then Break;
          Result.Legacy[Result.LegacyCount] := B;
          Inc(Result.LegacyCount);
          case B of
            $66: Result.Has66 := True;
            $67: Result.Has67 := True;
            $F0: Result.HasF0 := True;
            $F2: Result.HasF2 := True;
            $F3: Result.HasF3 := True;
          end;
        end;
      $26, $2E, $36, $3E, $64, $65:
        begin
          if Result.Segment <> '' then Break;
          case B of
            $26: Result.Segment := 'es:';
            $2E: Result.Segment := 'cs:';
            $36: Result.Segment := 'ss:';
            $3E: Result.Segment := 'ds:';
            $64: Result.Segment := 'fs:';
            $65: Result.Segment := 'gs:';
          end;
        end;
    else
      Break;
    end;
    Inc(Result.Next);
  end;
end;

function DecodeVex(const Code: TBytes; Start: Integer; out Vex: TVexPrefix): Boolean;
var P2, P3: Byte;
begin
  Vex := Default(TVexPrefix);
  Result := False;
  if (Start < 0) or (Start >= Length(Code)) then Exit;
  if Code[Start] = $C5 then
  begin
    if Start + 2 >= Length(Code) then Exit;
    P2 := Code[Start + 1];
    Vex.Valid := True;
    Vex.Size := 2;
    Vex.Map := 1;
    Vex.R := (P2 and $80) = 0;
    Vex.X := False;
    Vex.B := False;
    Vex.EncodedVvvv := (P2 shr 3) and $0F;
    Vex.Vvvv := (not Vex.EncodedVvvv) and $0F;
    Vex.L := (P2 shr 2) and 1;
    Vex.PP := P2 and 3;
    Vex.W := 0;
    Vex.OpcodePos := Start + 2;
    Exit(True);
  end;
  if Code[Start] = $C4 then
  begin
    if Start + 3 >= Length(Code) then Exit;
    P2 := Code[Start + 1];
    P3 := Code[Start + 2];
    Vex.Map := P2 and $1F;
    if not (Vex.Map in [1, 2, 3, 5]) then Exit;
    Vex.Valid := True;
    Vex.Size := 3;
    Vex.R := (P2 and $80) = 0;
    Vex.X := (P2 and $40) = 0;
    Vex.B := (P2 and $20) = 0;
    Vex.EncodedVvvv := (P3 shr 3) and $0F;
    Vex.Vvvv := (not Vex.EncodedVvvv) and $0F;
    Vex.W := (P3 shr 7) and 1;
    Vex.L := (P3 shr 2) and 1;
    Vex.PP := P3 and 3;
    Vex.OpcodePos := Start + 3;
    Exit(True);
  end;
end;

function DecodeEvex(const Code: TBytes; Start: Integer; out Evex: TEvexPrefix): Boolean;
var P0, P1, P2: Byte;
begin
  Evex := Default(TEvexPrefix);
  Result := False;
  if (Start < 0) or (Start + 4 >= Length(Code)) or (Code[Start] <> $62) then Exit;
  P0 := Code[Start + 1];
  P1 := Code[Start + 2];
  P2 := Code[Start + 3];
  Evex.Map := P0 and 7;
  if ((P0 and $08) <> 0) or ((P1 and $04) = 0) or not (Evex.Map in [1, 2, 3, 5, 6]) then Exit;
  Evex.Valid := True;
  Evex.PP := P1 and 3;
  Evex.W := (P1 shr 7) and 1;
  Evex.R := (P0 and $80) = 0;
  Evex.R4 := (P0 and $10) = 0;
  Evex.X := (P0 and $40) = 0;
  Evex.B := (P0 and $20) = 0;
  Evex.EncodedVvvv := (P1 shr 3) and $0F;
  Evex.V4 := (P2 and $08) = 0;
  Evex.Vvvv := ((not Evex.EncodedVvvv) and $0F) or (Ord(Evex.V4) shl 4);
  Evex.LL := (P2 shr 5) and 3;
  Evex.MaskID := P2 and 7;
  Evex.Zeroing := (P2 and $80) <> 0;
  Evex.BBit := (P2 and $10) <> 0;
  Evex.OpcodePos := Start + 4;
  Result := True;
end;

function ReadUnsigned(const Code: TBytes; Pos, Count: Integer; out Value: UInt64): Boolean;
var I: Integer;
begin
  Result := False;
  Value := 0;
  if (Count < 0) or (Pos < 0) or (Pos + Count > Length(Code)) then Exit;
  for I := 0 to Count - 1 do Value := Value or (UInt64(Code[Pos + I]) shl (I * 8));
  Result := True;
end;

function ReadSigned(const Code: TBytes; Pos, Count: Integer; out Value: Int64): Boolean;
var
  U: UInt64;
  B: Byte;
  W: Word;
  C: Cardinal;
  S8: ShortInt;
  S16: SmallInt;
  S32: Integer;
begin
  Result := ReadUnsigned(Code, Pos, Count, U);
  if not Result then Exit;
  case Count of
    1: begin B := Byte(U); Move(B, S8, SizeOf(S8)); Value := S8; end;
    2: begin W := Word(U); Move(W, S16, SizeOf(S16)); Value := S16; end;
    4: begin C := Cardinal(U); Move(C, S32, SizeOf(S32)); Value := S32; end;
    8: Move(U, Value, SizeOf(Value));
  else
    Value := Int64(U);
  end;
end;

function RelativeAddress(BaseAddress: NativeUInt; EndOffset: Integer; Delta: Int64): NativeUInt;
begin
  Result := BaseAddress + NativeUInt(EndOffset);
  if Delta < 0 then Result := Result - NativeUInt(-Delta) else Result := Result + NativeUInt(Delta);
end;

function ParseRMEx(const Code: TBytes; Pos: Integer; RegExt, IndexExt, BaseExt, VsibIndex: Boolean; out RM: TDecodedRM): Boolean;
var M, RawRm, RawIndex, RawBase, DispSize: Integer; D: Int64;
begin
  Result := False;
  RM := Default(TDecodedRM);
  if Pos >= Length(Code) then Exit;
  M := Code[Pos];
  RM.Present := True;
  RM.ModValue := Byte(M shr 6);
  RM.RegField := ((M shr 3) and 7) or (Ord(RegExt) shl 3);
  RawRm := M and 7;
  RM.RmField := RawRm or (Ord(BaseExt) shl 3);
  Inc(Pos);
  if RM.ModValue = 3 then
  begin
    RM.IsRegister := True;
    RM.EndPos := Pos;
    Exit(True);
  end;
  DispSize := 0;
  if RawRm = 4 then
  begin
    if Pos >= Length(Code) then Exit;
    M := Code[Pos];
    Inc(Pos);
    RM.HasSib := True;
    RM.Scale := 1 shl (M shr 6);
    RawIndex := (M shr 3) and 7;
    RawBase := M and 7;
    if VsibIndex or not ((RawIndex = 4) and not IndexExt) then
    begin
      RM.HasIndex := True;
      RM.IndexReg := RawIndex or (Ord(IndexExt) shl 3);
    end;
    if (RM.ModValue = 0) and (RawBase = 5) then DispSize := 4
    else
    begin
      RM.HasBase := True;
      RM.BaseReg := RawBase or (Ord(BaseExt) shl 3);
    end;
  end
  else if (RM.ModValue = 0) and (RawRm = 5) then
  begin
    RM.RipRelative := True;
    DispSize := 4;
  end
  else
  begin
    RM.HasBase := True;
    RM.BaseReg := RM.RmField;
  end;
  if RM.ModValue = 1 then DispSize := 1 else if RM.ModValue = 2 then DispSize := 4;
  if DispSize > 0 then
  begin
    if not ReadSigned(Code, Pos, DispSize, D) then Exit;
    RM.Disp := D;
    Inc(Pos, DispSize);
  end;
  RM.EndPos := Pos;
  Result := True;
end;

function Parse32RM(const Code: TBytes; Pos: Integer; Address16: Boolean; out RM: TDecodedRM; VsibIndex: Boolean = False): Boolean; forward;

function ParseLegacyRM(const Code: TBytes; Pos: Integer; Rex: Byte; out RM: TDecodedRM): Boolean;
begin
  Result := ParseRMEx(Code, Pos, (Rex and $04) <> 0, (Rex and $02) <> 0, (Rex and $01) <> 0, False, RM);
end;

function MapOpcodeAt(const Code: TBytes; Pos: Integer; out Map: TOpcodeMap; out OpcodePos: Integer): Boolean;
begin
  Result := False;
  if Pos >= Length(Code) then Exit;
  if Code[Pos] <> $0F then begin Map := omPrimary; OpcodePos := Pos; Exit(True); end;
  Inc(Pos);
  if Pos >= Length(Code) then Exit;
  if Code[Pos] = $38 then begin Map := om0F38; Inc(Pos); end
  else if Code[Pos] = $3A then begin Map := om0F3A; Inc(Pos); end
  else Map := om0F;
  if Pos >= Length(Code) then Exit;
  OpcodePos := Pos;
  Result := True;
end;

function FormNeeds66(const D: TEncodingDescriptor): Boolean;
begin
  Result := D.Raw66 or (D.MandatoryPrefix = mp66) or (D.Legacy66Policy = p66ForceOperandSize) or (D.Legacy66Policy = p66MandatoryOpcode) or ((D.Legacy66Policy = p66ByResolvedGpWidth) and (D.ExpandedWidth = 16)) or (D.NativeCanonicalization = ncLea16Uses66);
end;

function FormNeeds67(const D: TEncodingDescriptor): Boolean;
begin
  Result := D.Raw67 and (D.NativeCanonicalization <> ncLea16Uses66);
end;

function XAcquireAllowed(const D: TEncodingDescriptor; const Prefix: TDecodePrefix): Boolean;
begin
  Result := (D.AllowedOptionsMask and DB_AO_XACQUIRE) <> 0;
  if Result and ((D.AllowedOptionsMask and DB_AO_LOCK) <> 0) and ((D.AllowedOptionsMask and DB_AO_ILOCK) = 0) then Result := Prefix.HasF0;
end;

function XReleaseAllowed(const D: TEncodingDescriptor; const Prefix: TDecodePrefix): Boolean;
begin
  Result := (D.AllowedOptionsMask and DB_AO_XRELEASE) <> 0;
  if Result and ((D.AllowedOptionsMask and DB_AO_LOCK) <> 0) and ((D.AllowedOptionsMask and DB_AO_ILOCK) = 0) then Result := Prefix.HasF0;
end;

function OptionalF2Allowed(const D: TEncodingDescriptor; const Prefix: TDecodePrefix): Boolean;
begin
  Result := ((D.AllowedOptionsMask and (DB_AO_REPNE or DB_AO_BND)) <> 0) or XAcquireAllowed(D, Prefix);
end;

function OptionalF3Allowed(const D: TEncodingDescriptor; const Prefix: TDecodePrefix): Boolean;
begin
  Result := ((D.AllowedOptionsMask and (DB_AO_REP or DB_AO_REP_IGNORE)) <> 0) or XReleaseAllowed(D, Prefix);
end;

function CoreOperandShapeMatches(FormIndex: Integer; const D: TEncodingDescriptor; const RM: TDecodedRM; Rex: Byte): Boolean;
var I: Integer; Spec: PDbOperandSpec;
begin
  Result := True;
  for I := 0 to D.OperandCount - 1 do
  begin
    Spec := TInstructionDb.Operand(FormIndex, I);
    if (Rex <> 0) and (Spec^.RegClass = rcGp8Hi) then Exit(False);
    if I = D.ModRegOperandIdx then
    begin
      if (Spec^.Kinds and DB_OK_REG) = 0 then Exit(False);
      Continue;
    end;
    if I = D.ModRmOperandIdx then
    begin
      if RM.IsRegister then
      begin
        if (Spec^.Kinds and DB_OK_REG) = 0 then Exit(False);
      end
      else if (Spec^.Kinds and DB_OK_MEM) = 0 then Exit(False);
      Continue;
    end;
    if I = D.OpcodeRegOperandIdx then
    begin
      if (Spec^.Kinds and DB_OK_REG) = 0 then Exit(False);
      Continue;
    end;
    if (I = D.ImmediateOperandIdx) or (I = D.ImmediateOperandIdx2) then
    begin
      if (Spec^.Kinds and DB_OK_IMM) = 0 then Exit(False);
      Continue;
    end;
    if I = D.FixupOperandIdx then
    begin
      if (Spec^.Kinds and DB_OK_REL) = 0 then Exit(False);
      Continue;
    end;
  end;
end;

function CoreForm32Allowed(FormIndex: Integer): Boolean;
var D: PEncodingDescriptor; I: Integer; Spec: PDbOperandSpec;
begin
  D := TInstructionDb.Form(FormIndex);
  Result := False;
  if (D^.SourceArch <> saAny) or (D^.ExpandedWidth = 64) or (D^.RexWPolicy = rwForce) then Exit;
  if (D^.OpcodeMap = om0F) and (D^.Opcode = $1E) and (TInstructionDb.MnemonicName(D^.MnemonicIndex) = 'endbr64') then Exit;
  for I := 0 to D^.OperandCount - 1 do
  begin
    Spec := TInstructionDb.Operand(FormIndex, I);
    if Spec^.RegClass in [rcGp64, rcVec256, rcVec512] then Exit;
  end;
  Result := True;
end;

function TryDecodeCore(const Code: TBytes; FormIndex: Integer; const Prefix: TDecodePrefix; Map: TOpcodeMap; OpcodePos: Integer; out C: TDecodeCandidate; Mode32: Boolean = False): Boolean;
var D: PEncodingDescriptor; Op: Byte; Pos, FixBytes: Integer; ForceW: Boolean;
begin
  Result := False;
  C := Default(TDecodeCandidate);
  D := TInstructionDb.Form(FormIndex);
  if D^.OpcodeMap <> Map then Exit;
  if Mode32 and not CoreForm32Allowed(FormIndex) then Exit;
  if Prefix.HasF0 and ((D^.AllowedOptionsMask and (DB_AO_LOCK or DB_AO_ILOCK)) = 0) then Exit;
  if Prefix.HasF2 then
  begin
    if (D^.MandatoryPrefix <> mpF2) and not OptionalF2Allowed(D^, Prefix) then Exit;
  end
  else if D^.MandatoryPrefix = mpF2 then Exit;
  if Prefix.HasF3 then
  begin
    if (D^.MandatoryPrefix <> mpF3) and not OptionalF3Allowed(D^, Prefix) then Exit;
  end
  else if D^.MandatoryPrefix = mpF3 then Exit;
  if Prefix.HasF2 and Prefix.HasF3 then Exit;
  if Prefix.Has66 <> FormNeeds66(D^) then
  begin
    if not ((D^.NativeCanonicalization = ncNativeMultiByteNop) and (D^.OpcodeMap = omPrimary) and (D^.Opcode = $90) and Prefix.Has66 and not D^.Raw66) then Exit;
  end;
  if Mode32 then
  begin
    if FormNeeds67(D^) and not Prefix.Has67 then Exit;
  end
  else if Prefix.Has67 <> FormNeeds67(D^) then Exit;
  ForceW := (D^.RexWPolicy = rwForce) or ((D^.RexWPolicy = rwByResolvedGpWidth) and (D^.ExpandedWidth = 64));
  if ((Prefix.Rex and $08) <> 0) <> ForceW then Exit;
  Op := Code[OpcodePos];
  if D^.OpcodePlusReg then begin if (Op and $F8) <> (D^.Opcode and $F8) then Exit; end
  else if Op <> D^.Opcode then Exit;
  Pos := OpcodePos + 1;
  if D^.ModRMKind <> mkNone then
  begin
    if Pos >= Length(Code) then Exit;
    if (D^.ModRMKind = mkFixedRegField) and (((Code[Pos] shr 3) and 7) <> D^.FixedRegValue) then Exit;
    if (D^.ModRMKind = mkIgnoredRegCanonicalZero) and (((Code[Pos] shr 3) and 7) <> 0) then Exit;
    if (D^.ModRMKind = mkFixedByte) and (Code[Pos] <> D^.FixedModRMByte) then Exit;
    if Mode32 and (D^.NativeCanonicalization = ncNativeMultiByteNop) and (D^.ModRMKind = mkFromOperands) and (((Code[Pos] shr 3) and 7) <> 0) then Exit;
    if Mode32 then
    begin
      if not Parse32RM(Code, Pos, Prefix.Has67, C.RM) then Exit;
      C.RM.Segment := Prefix.Segment;
      if (Prefix.Segment <> '') and C.RM.IsRegister then Exit;
    end
    else if not ParseLegacyRM(Code, Pos, Prefix.Rex, C.RM) then Exit;
    if Prefix.HasF0 and C.RM.IsRegister then Exit;
    if not CoreOperandShapeMatches(FormIndex, D^, C.RM, Prefix.Rex) then Exit;
    Pos := C.RM.EndPos;
  end
  else
  begin
    if Prefix.HasF0 or (Mode32 and (Prefix.Segment <> '')) then Exit;
    if not CoreOperandShapeMatches(FormIndex, D^, C.RM, Prefix.Rex) then Exit;
  end;
  C.ImmPos := Pos;
  C.ImmPos2 := Pos;
  if D^.HasFixup then
  begin
    case D^.FixupKind of
      dfkRelative8: FixBytes := 1;
      dfkRelative32: FixBytes := 4;
    else
      FixBytes := 0;
    end;
    Inc(Pos, FixBytes);
  end
  else
  begin
    C.ImmPos := Pos;
    Inc(Pos, D^.ImmediateBytes);
    C.ImmPos2 := Pos;
    Inc(Pos, D^.ImmediateBytes2);
  end;
  if Pos > Length(Code) then Exit;
  C.Database := ddbCore;
  C.FormIndex := FormIndex;
  C.Prefix := Prefix;
  C.OpcodePos := OpcodePos;
  C.OpcodeByte := Op;
  C.EndPos := Pos;
  C.Score := 400;
  case D^.NativeSupport of
    nsSupported: Inc(C.Score, 8);
    nsPartial: Inc(C.Score, 4);
    nsSourceOnly: Inc(C.Score, 2);
  end;
  if not D^.SourceAlt then Inc(C.Score, 2);
  if D^.ExpandedWidth <> 0 then Inc(C.Score);
  if D^.ModRMKind = mkFixedByte then Inc(C.Score, 8);
  if D^.ModRMKind = mkFixedRegField then Inc(C.Score, 4);
  Result := True;
end;

function PrefixByteCount(const Prefix: TDecodePrefix; B: Byte): Integer;
var I: Integer;
begin
  Result := 0;
  if Prefix.LegacyCount > Length(Prefix.Legacy) then Exit(-1);
  for I := 0 to Prefix.LegacyCount - 1 do if Prefix.Legacy[I] = B then Inc(Result);
end;

function SimdPrefixMatches(const D: TSimdEncodingDescriptor; const Prefix: TDecodePrefix; Mode32: Boolean = False): Boolean;
var E66, EF2, EF3, Count: Integer;
begin
  E66 := 0;
  EF2 := 0;
  EF3 := 0;
  Count := 0;
  if D.Prefix1 <> 0 then
  begin
    Inc(Count);
    if D.Prefix1 = $66 then Inc(E66) else if D.Prefix1 = $F2 then Inc(EF2) else if D.Prefix1 = $F3 then Inc(EF3) else Exit(False);
  end;
  if D.Prefix2 <> 0 then
  begin
    Inc(Count);
    if D.Prefix2 = $66 then Inc(E66) else if D.Prefix2 = $F2 then Inc(EF2) else if D.Prefix2 = $F3 then Inc(EF3) else Exit(False);
  end;
  Result := (Integer(Prefix.LegacyCount) - Ord(Mode32 and Prefix.Has67) = Count) and not Prefix.HasF0 and (Mode32 or not Prefix.Has67) and (PrefixByteCount(Prefix, $66) = E66) and (PrefixByteCount(Prefix, $F2) = EF2) and (PrefixByteCount(Prefix, $F3) = EF3);
end;

function SimdMapMatches(Map: TOpcodeMap; SimdMap: TSimdOpcodeMap): Boolean;
begin
  case SimdMap of
    somPrimary: Result := Map = omPrimary;
    som0F: Result := Map = om0F;
    som0F38: Result := Map = om0F38;
    som0F3A: Result := Map = om0F3A;
  else
    Result := False;
  end;
end;

function SimdRegClassValid(Index: Integer; RegClass: TSimdDbRegClass): Boolean;
begin
  case RegClass of
    srcXmm, srcGp8, srcGp16, srcGp32, srcGp64: Result := (Index >= 0) and (Index <= 15);
    srcMm: Result := (Index >= 0) and (Index <= 7);
  else
    Result := False;
  end;
end;

function SimdOperandShapeMatches(FormIndex: Integer; const D: TSimdEncodingDescriptor; const RM: TDecodedRM; Rex: Byte): Boolean;
var I: Integer; Spec: PSimdDbOperandSpec;
begin
  Result := True;
  for I := 0 to D.OperandCount - 1 do
  begin
    Spec := TSimdInstructionDb.Operand(FormIndex, I);
    if Spec^.Implicit then Continue;
    if I = D.ModRegOperandIdx then
    begin
      if ((Spec^.Kinds and SIMD_OK_REG) = 0) or not SimdRegClassValid(RM.RegField, Spec^.RegClass) then Exit(False);
      Continue;
    end;
    if I = D.ModRmOperandIdx then
    begin
      if RM.IsRegister then
      begin
        if ((Spec^.Kinds and SIMD_OK_REG) = 0) or not SimdRegClassValid(RM.RmField, Spec^.RegClass) then Exit(False);
      end
      else if (Spec^.Kinds and SIMD_OK_MEM) = 0 then Exit(False);
      Continue;
    end;
    if (I = D.Immediate0OperandIdx) or (I = D.Immediate1OperandIdx) then
    begin
      if (Spec^.Kinds and SIMD_OK_IMM) = 0 then Exit(False);
      Continue;
    end;
    if (Spec^.FixedKind <> sfkNone) then Continue;
  end;
end;

function TryDecodeSimd(const Code: TBytes; FormIndex: Integer; const Prefix: TDecodePrefix; Map: TOpcodeMap; OpcodePos: Integer; out C: TDecodeCandidate; Mode32: Boolean = False): Boolean;
var D: PSimdEncodingDescriptor; Pos, Count0, Count1: Integer;
begin
  Result := False;
  C := Default(TDecodeCandidate);
  D := TSimdInstructionDb.Form(FormIndex);
  if not SimdPrefixMatches(D^, Prefix, Mode32) then Exit;
  if Mode32 then
    for Pos := 0 to D^.OperandCount - 1 do
      if (TSimdInstructionDb.Operand(FormIndex, Pos)^.RegClass = srcGp64) or ((D^.Extension in [seBMI, seLZCNT]) and (TSimdInstructionDb.Operand(FormIndex, Pos)^.RegClass = srcGp16)) then Exit;
  if ((Prefix.Rex and $08) <> 0) <> D^.RexW then Exit;
  if not SimdMapMatches(Map, D^.OpcodeMap) then Exit;
  if Code[OpcodePos] <> D^.Opcode then Exit;
  Pos := OpcodePos + 1;
  if D^.ModRMKind <> smkNone then
  begin
    if Pos >= Length(Code) then Exit;
    if (D^.ModRMKind = smkFixedReg) and (((Code[Pos] shr 3) and 7) <> D^.FixedRegValue) then Exit;
    if (D^.ModRMKind = smkFixedByte) and (Code[Pos] <> D^.FixedModRMByte) then Exit;
    if Mode32 then
    begin
      if not Parse32RM(Code, Pos, Prefix.Has67, C.RM) then Exit;
      C.RM.Segment := Prefix.Segment;
      if (Prefix.Segment <> '') and C.RM.IsRegister then Exit;
    end
    else if not ParseLegacyRM(Code, Pos, Prefix.Rex, C.RM) then Exit;
    if not SimdOperandShapeMatches(FormIndex, D^, C.RM, Prefix.Rex) then Exit;
    Pos := C.RM.EndPos;
  end
  else
  begin
    if Mode32 and (Prefix.Segment <> '') then Exit;
    if not SimdOperandShapeMatches(FormIndex, D^, C.RM, Prefix.Rex) then Exit;
  end;
  Count0 := 0;
  Count1 := 0;
  C.ImmPos := Pos;
  if D^.Immediate0OperandIdx >= 0 then Count0 := TSimdInstructionDb.Operand(FormIndex, D^.Immediate0OperandIdx)^.ImmBytes;
  Inc(Pos, Count0);
  C.ImmPos2 := Pos;
  if D^.Immediate1OperandIdx >= 0 then Count1 := TSimdInstructionDb.Operand(FormIndex, D^.Immediate1OperandIdx)^.ImmBytes;
  Inc(Pos, Count1);
  if Pos > Length(Code) then Exit;
  C.Database := ddbSimd;
  C.FormIndex := FormIndex;
  C.Prefix := Prefix;
  C.OpcodePos := OpcodePos;
  C.OpcodeByte := Code[OpcodePos];
  C.EndPos := Pos;
  C.Score := 500 + D^.ExplicitOperandCount;
  if D^.ModRMKind = smkFixedByte then Inc(C.Score, 8);
  if D^.ModRMKind = smkFixedReg then Inc(C.Score, 4);
  Result := True;
end;

function AvxMapBits(M: TAvxOpcodeMap): Byte;
begin
  case M of
    aom0F: Result := 1;
    aom0F38: Result := 2;
    aom0F3A: Result := 3;
  else
    Result := 0;
  end;
end;

function BmiMapBits(M: TBmiOpcodeMap): Byte;
begin
  case M of
    bom0F38: Result := 2;
    bom0F3A: Result := 3;
  else
    Result := 0;
  end;
end;

function EvexPrefixBits(P: TMandatoryPrefix): Byte;
begin
  case P of
    mpNone, mpNP: Result := 0;
    mp66: Result := 1;
    mpF3: Result := 2;
    mpF2: Result := 3;
  else
    Result := 0;
  end;
end;

function SimdOpcodeMap(M: TSimdOpcodeMap): TOpcodeMap;
begin
  case M of
    somPrimary: Result := omPrimary;
    som0F: Result := om0F;
    som0F38: Result := om0F38;
    som0F3A: Result := om0F3A;
  else
    Result := omPrimary;
  end;
end;

procedure AddFormIndex(var Bucket: TFormIndexArray; FormIndex: Integer);
var N: Integer;
begin
  N := Length(Bucket);
  SetLength(Bucket, N + 1);
  Bucket[N] := FormIndex;
end;

procedure BuildDecodeIndexes;
var
  I, J, Op: Integer;
  DCore: PEncodingDescriptor;
  DSimd: PSimdEncodingDescriptor;
  DAvx: PAvxEncodingDescriptor;
  DBmi: PBmiEncodingDescriptor;
  DEvex: PEvexDbForm;
  DOpmask: POpmaskDbForm;
begin
  for I := 0 to TInstructionDb.FormCount - 1 do
  begin
    DCore := TInstructionDb.Form(I);
    if TInstructionDb.EncodingInfo(I).EffectivePrefix <> dbpLegacyRex then Continue;
    if DCore^.OpcodePlusReg then
      for J := 0 to 7 do
      begin
        Op := (DCore^.Opcode and $F8) or J;
        AddFormIndex(GCoreDecodeIndex[DCore^.OpcodeMap, Op], I);
      end
    else
      AddFormIndex(GCoreDecodeIndex[DCore^.OpcodeMap, DCore^.Opcode], I);
  end;
  for I := 0 to TSimdInstructionDb.FormCount - 1 do
  begin
    DSimd := TSimdInstructionDb.Form(I);
    AddFormIndex(GSimdDecodeIndex[SimdOpcodeMap(DSimd^.OpcodeMap), DSimd^.Opcode], I);
  end;
  for I := 0 to TAvxInstructionDb.FormCount - 1 do
  begin
    DAvx := TAvxInstructionDb.Form(I);
    AddFormIndex(GAvxDecodeIndex[AvxMapBits(DAvx^.OpcodeMap), DAvx^.VexPP, DAvx^.Opcode], I);
  end;
  for I := 0 to TBmiInstructionDb.FormCount - 1 do
  begin
    DBmi := TBmiInstructionDb.Form(I);
    AddFormIndex(GBmiDecodeIndex[BmiMapBits(DBmi^.OpcodeMap), DBmi^.VexPP, DBmi^.Opcode], I);
  end;
  for I := 0 to TEvexInstructionDb.FormCount - 1 do
  begin
    DEvex := TEvexInstructionDb.Form(I);
    AddFormIndex(GEvexDecodeIndex[Ord(DEvex^.OpcodeMap), EvexPrefixBits(DEvex^.MandatoryPrefix), DEvex^.Opcode], I);
  end;
  for I := 0 to TOpmaskInstructionDb.FormCount - 1 do
  begin
    DOpmask := TOpmaskInstructionDb.Form(I);
    AddFormIndex(GOpmaskDecodeIndex[Ord(DOpmask^.OpcodeMap), EvexPrefixBits(DOpmask^.MandatoryPrefix), DOpmask^.Opcode], I);
  end;
end;

function AvxRegClassValid(Index: Integer; RegClass: TAvxDbRegClass): Boolean;
begin
  case RegClass of
    arcXmm, arcYmm, arcGp32, arcGp64: Result := (Index >= 0) and (Index <= 15);
  else
    Result := False;
  end;
end;

function AvxIsVsibClass(MemClass: TAvxDbMemClass): Boolean;
begin
  Result := MemClass in [amcVm32x, amcVm32y, amcVm64x, amcVm64y];
end;

function AvxVexWMatches(Policy: TAvxVexWPolicy; W: Byte): Boolean;
begin
  case Policy of
    avw0: Result := W = 0;
    avw1: Result := W = 1;
    avwIgnored: Result := True;
  else
    Result := False;
  end;
end;

function AvxOperandShapeMatches(FormIndex: Integer; const D: TAvxEncodingDescriptor; const Vex: TVexPrefix; const RM: TDecodedRM): Boolean;
var I: Integer; Spec: PAvxDbOperandSpec;
begin
  Result := True;
  for I := 0 to D.OperandCount - 1 do
  begin
    Spec := TAvxInstructionDb.Operand(FormIndex, I);
    if I = D.ModRegOperandIdx then
    begin
      if ((Spec^.Kinds and AVX_OK_REG) = 0) or not AvxRegClassValid(RM.RegField, Spec^.RegClass) then Exit(False);
      Continue;
    end;
    if I = D.ModRmOperandIdx then
    begin
      if RM.IsRegister then
      begin
        if AvxIsVsibClass(Spec^.MemClass) then Exit(False);
        if ((Spec^.Kinds and AVX_OK_REG) = 0) or not AvxRegClassValid(RM.RmField, Spec^.RegClass) then Exit(False);
      end
      else if (Spec^.Kinds and AVX_OK_MEM) = 0 then Exit(False);
      Continue;
    end;
    if I = D.VvvvOperandIdx then
    begin
      if ((Spec^.Kinds and AVX_OK_REG) = 0) or not AvxRegClassValid(Vex.Vvvv, Spec^.RegClass) then Exit(False);
      Continue;
    end;
    if I = D.ImmediateOperandIdx then
    begin
      if D.FormTag = aefRVMS then
      begin
        if (Spec^.Kinds and AVX_OK_REG) = 0 then Exit(False);
      end
      else if (Spec^.Kinds and AVX_OK_IMM) = 0 then Exit(False);
      Continue;
    end;
  end;
end;

function TryDecodeAvx(const Code: TBytes; FormIndex: Integer; const Vex: TVexPrefix; out C: TDecodeCandidate; Mode32: Boolean = False; Address16: Boolean = False; const Segment: string = ''): Boolean;
var D: PAvxEncodingDescriptor; Pos, Count: Integer; Spec: PAvxDbOperandSpec; Vsib: Boolean;
begin
  Result := False;
  C := Default(TDecodeCandidate);
  D := TAvxInstructionDb.Form(FormIndex);
  if Mode32 then
  begin
    if Vex.R or Vex.X or Vex.B then Exit;
    if (D^.VvvvOperandIdx >= 0) and (Vex.Vvvv > 7) then Exit;
    for Pos := 0 to D^.OperandCount - 1 do
      if TAvxInstructionDb.Operand(FormIndex, Pos)^.RegClass = arcGp64 then Exit;
  end;
  if Vex.Map <> AvxMapBits(D^.OpcodeMap) then Exit;
  if Vex.PP <> D^.VexPP then Exit;
  if not AvxVexWMatches(D^.VexW, Vex.W) then Exit;
  if Vex.L <> D^.VexL then Exit;
  if Code[Vex.OpcodePos] <> D^.Opcode then Exit;
  if (D^.VvvvOperandIdx < 0) and (Vex.EncodedVvvv <> $0F) then Exit;
  Pos := Vex.OpcodePos + 1;
  if D^.ModRmOperandIdx >= 0 then
  begin
    Spec := TAvxInstructionDb.Operand(FormIndex, D^.ModRmOperandIdx);
    Vsib := AvxIsVsibClass(Spec^.MemClass);
    if Mode32 then
    begin
      if not Parse32RM(Code, Pos, Address16, C.RM, Vsib) then Exit;
      C.RM.Segment := Segment;
      if (Segment <> '') and C.RM.IsRegister then Exit;
    end
    else if not ParseRMEx(Code, Pos, Vex.R, Vex.X, Vex.B, Vsib, C.RM) then Exit;
    if (D^.ModRegFixed >= 0) and (C.RM.RegField <> D^.ModRegFixed) then Exit;
    Pos := C.RM.EndPos;
  end
  else if D^.ModRegFixed >= 0 then Exit;
  if not AvxOperandShapeMatches(FormIndex, D^, Vex, C.RM) then Exit;
  C.ImmPos := Pos;
  C.ImmPos2 := Pos;
  if D^.ImmediateOperandIdx >= 0 then
  begin
    if D^.FormTag = aefRVMS then Count := 1 else Count := TAvxInstructionDb.Operand(FormIndex, D^.ImmediateOperandIdx)^.ImmBytes;
    Inc(Pos, Count);
  end;
  if Pos > Length(Code) then Exit;
  if (D^.FormTag = aefRVMS) and (Code[C.ImmPos] and $0F <> 0) then Exit;
  C.Database := ddbAvx;
  C.FormIndex := FormIndex;
  C.Vex := Vex;
  C.OpcodePos := Vex.OpcodePos;
  C.OpcodeByte := Code[Vex.OpcodePos];
  C.EndPos := Pos;
  C.Score := 700 + D^.OperandCount;
  if D^.ModRegFixed >= 0 then Inc(C.Score, 4);
  if D^.Extension = aeAVX2 then Inc(C.Score, 2) else if D^.Extension = aeFMA then Inc(C.Score, 1);
  Result := True;
end;

function BmiRegClassValid(Index: Integer; RegClass: TBmiDbRegClass): Boolean;
begin
  case RegClass of
    brc32, brc64: Result := (Index >= 0) and (Index <= 15);
  else
    Result := False;
  end;
end;

function BmiOperandShapeMatches(FormIndex: Integer; const D: TBmiEncodingDescriptor; const Vex: TVexPrefix; const RM: TDecodedRM): Boolean;
var I: Integer; Spec: PBmiDbOperandSpec;
begin
  Result := True;
  for I := 0 to D.OperandCount - 1 do
  begin
    Spec := TBmiInstructionDb.Operand(FormIndex, I);
    if I = D.ModRegOperandIdx then
    begin
      if ((Spec^.Kinds and BMI_OK_REG) = 0) or not BmiRegClassValid(RM.RegField, Spec^.RegClass) then Exit(False);
      Continue;
    end;
    if I = D.ModRmOperandIdx then
    begin
      if RM.IsRegister then
      begin
        if ((Spec^.Kinds and BMI_OK_REG) = 0) or not BmiRegClassValid(RM.RmField, Spec^.RegClass) then Exit(False);
      end
      else if (Spec^.Kinds and BMI_OK_MEM) = 0 then Exit(False);
      Continue;
    end;
    if I = D.VvvvOperandIdx then
    begin
      if ((Spec^.Kinds and BMI_OK_REG) = 0) or not BmiRegClassValid(Vex.Vvvv, Spec^.RegClass) then Exit(False);
      Continue;
    end;
    if I = D.ImmediateOperandIdx then
    begin
      if (Spec^.Kinds and BMI_OK_IMM) = 0 then Exit(False);
      Continue;
    end;
  end;
end;

function TryDecodeBmi(const Code: TBytes; FormIndex: Integer; const Vex: TVexPrefix; out C: TDecodeCandidate; Mode32: Boolean = False; Address16: Boolean = False; const Segment: string = ''): Boolean;
var D: PBmiEncodingDescriptor; Pos, Count: Integer;
begin
  Result := False;
  C := Default(TDecodeCandidate);
  D := TBmiInstructionDb.Form(FormIndex);
  if Mode32 then
  begin
    if Vex.R or Vex.X or Vex.B or (Vex.W <> 0) or ((D^.VvvvOperandIdx >= 0) and (Vex.Vvvv > 7)) then Exit;
    for Pos := 0 to D^.OperandCount - 1 do
      if TBmiInstructionDb.Operand(FormIndex, Pos)^.RegClass = brc64 then Exit;
  end;
  if Vex.Size <> 3 then Exit;
  if Vex.Map <> BmiMapBits(D^.OpcodeMap) then Exit;
  if Vex.PP <> D^.VexPP then Exit;
  if Vex.W <> D^.VexW then Exit;
  if Vex.L <> 0 then Exit;
  if Code[Vex.OpcodePos] <> D^.Opcode then Exit;
  if (D^.VvvvOperandIdx < 0) and (Vex.EncodedVvvv <> $0F) then Exit;
  Pos := Vex.OpcodePos + 1;
  if D^.ModRmOperandIdx >= 0 then
  begin
    if Mode32 then
    begin
      if not Parse32RM(Code, Pos, Address16, C.RM) then Exit;
      C.RM.Segment := Segment;
      if (Segment <> '') and C.RM.IsRegister then Exit;
    end
    else if not ParseRMEx(Code, Pos, Vex.R, Vex.X, Vex.B, False, C.RM) then Exit;
    if (D^.ModRegFixed >= 0) and (C.RM.RegField <> D^.ModRegFixed) then Exit;
    Pos := C.RM.EndPos;
  end
  else if D^.ModRegFixed >= 0 then Exit;
  if not BmiOperandShapeMatches(FormIndex, D^, Vex, C.RM) then Exit;
  C.ImmPos := Pos;
  C.ImmPos2 := Pos;
  if D^.ImmediateOperandIdx >= 0 then
  begin
    Count := TBmiInstructionDb.Operand(FormIndex, D^.ImmediateOperandIdx)^.ImmBytes;
    Inc(Pos, Count);
  end;
  if Pos > Length(Code) then Exit;
  C.Database := ddbBmi;
  C.FormIndex := FormIndex;
  C.Vex := Vex;
  C.OpcodePos := Vex.OpcodePos;
  C.OpcodeByte := Code[Vex.OpcodePos];
  C.EndPos := Pos;
  C.Score := 800 + D^.OperandCount;
  if D^.ModRegFixed >= 0 then Inc(C.Score, 4);
  Result := True;
end;

function OpmaskRegMatches(Index: Integer; Kind: TOpmaskOperandKind): Boolean;
begin
  case Kind of
    ookMask: Result := (Index >= 0) and (Index <= 7);
    ookGp32, ookGp64: Result := (Index >= 0) and (Index <= 15);
  else
    Result := False;
  end;
end;

function TryDecodeOpmask(const Code: TBytes; FormIndex: Integer; const Vex: TVexPrefix; out C: TDecodeCandidate): Boolean;
var D: POpmaskDbForm; I, Pos: Integer; K: TOpmaskOperandKind; Rm: TDecodedRM;
begin
  Result := False;
  C := Default(TDecodeCandidate);
  D := TOpmaskInstructionDb.Form(FormIndex);
  if (Vex.Map <> Byte(Ord(D^.OpcodeMap))) or (Vex.PP <> EvexPrefixBits(D^.MandatoryPrefix)) then Exit;
  if (Vex.L <> Byte(Ord(D^.VexL))) or (Code[Vex.OpcodePos] <> D^.Opcode) then Exit;
  case D^.W of
    dbw0: if Vex.W <> 0 then Exit;
    dbw1: if Vex.W <> 1 then Exit;
  end;
  if (D^.VvvvOperand < 0) and (Vex.EncodedVvvv <> $0F) then Exit;
  Pos := Vex.OpcodePos + 1;
  if not ParseRMEx(Code, Pos, Vex.R, Vex.X, Vex.B, False, Rm) then Exit;
  for I := 0 to D^.OperandCount - 1 do
  begin
    K := D^.Operands[I];
    if I = D^.RegOperand then
    begin
      if not OpmaskRegMatches(Rm.RegField, K) then Exit;
    end
    else if I = D^.VvvvOperand then
    begin
      if not OpmaskRegMatches(Vex.Vvvv, K) then Exit;
    end
    else if I = D^.RmOperand then
    begin
      if Rm.IsRegister then
      begin
        if not OpmaskRegMatches(Rm.RmField, K) then Exit;
      end
      else if not (K in [ookMemory8, ookMemory16, ookMemory32, ookMemory64]) then Exit;
    end;
  end;
  Pos := Rm.EndPos;
  if (D^.OperandCount = 3) and (D^.Operands[2] = ookImm8) then Inc(Pos);
  if (Pos > Length(Code)) then Exit;
  C.Database := ddbOpmask;
  C.FormIndex := FormIndex;
  C.Vex := Vex;
  C.RM := Rm;
  C.OpcodePos := Vex.OpcodePos;
  C.OpcodeByte := D^.Opcode;
  C.ImmPos := Rm.EndPos;
  C.EndPos := Pos;
  C.Score := 850;
  Result := True;
end;

function EvexMatches(const Code: TBytes; FormIndex: Integer; const Prefix: TEvexPrefix; Address32: Boolean; out C: TDecodeCandidate; Mode32: Boolean = False; Address16: Boolean = False; const Segment: string = ''; Extra: PEvexDbForm = nil): Boolean;
var D: PEvexDbForm; RmPos, Pos: Integer; HasVvvv, Mem: Boolean; Rm: TDecodedRM;
begin
  Result := False;
  C := Default(TDecodeCandidate);
  if Extra <> nil then D := Extra else D := TEvexInstructionDb.Form(FormIndex);
  if (Byte(Ord(D^.OpcodeMap)) <> Prefix.Map) or (EvexPrefixBits(D^.MandatoryPrefix) <> Prefix.PP) then Exit;
  case D^.W of
    dbw0: if Prefix.W <> 0 then Exit;
    dbw1: if Prefix.W <> 1 then Exit;
  end;
  if Code[Prefix.OpcodePos] <> D^.Opcode then Exit;
  HasVvvv := D^.Layout in [eolRvm, eolRvmi, eolVmi, eolKvm, eolKvmi];
  if not HasVvvv and (Prefix.EncodedVvvv <> $0F) then Exit;
  RmPos := Prefix.OpcodePos + 1;
  if RmPos >= Length(Code) then Exit;
  Mem := (Code[RmPos] and $C0) <> $C0;
  if (D^.RmKind = ermRegister) = Mem then Exit;
  if (D^.RmKind = ermBroadcast) and not Prefix.BBit then Exit;
  if (D^.RmKind = ermMemory) and Prefix.BBit then Exit;
  if Mem then
  begin
    if not (D^.RmKind in [ermMemory, ermBroadcast, ermVsib]) then Exit;
    if Prefix.Zeroing and (D^.Layout in [eolMr, eolMri, eolScatter]) then Exit;
  end
  else if Prefix.BBit then
  begin
    if (D^.VectorLength <> dbvl512) or not (D^.SupportsEmbeddedRounding or D^.SupportsSae) then Exit;
  end;
  if Prefix.Zeroing and (Prefix.MaskID = 0) then Exit;
  if D^.Layout in [eolKrm, eolM2v] then
  begin
    if (Prefix.MaskID <> 0) or Prefix.Zeroing or Prefix.BBit then Exit;
  end;
  if D^.Layout in [eolGather, eolScatter] then
  begin
    if (Prefix.MaskID = 0) or Prefix.Zeroing or Prefix.BBit then Exit;
  end;
  if (D^.Layout in [eolKvm, eolKvmi]) and Prefix.Zeroing then Exit;
  if (D^.Layout = eolMr) and Prefix.Zeroing then Exit;
  if (D^.Layout = eolVmi) and (Prefix.Vvvv > 31) then Exit;
  if not Prefix.BBit or Mem then
  begin
    case D^.VectorLength of
      dbvl128: if Prefix.LL <> 0 then Exit;
      dbvl256: if Prefix.LL <> 1 then Exit;
      dbvl512: if Prefix.LL <> 2 then Exit;
    end;
  end;
  if not HasVvvv and (D^.RmKind <> ermVsib) and Prefix.V4 then Exit;
  if Mode32 then
  begin
    if Prefix.R or Prefix.R4 or Prefix.X or Prefix.B or Prefix.V4 then Exit;
    if Address16 and (D^.RmKind = ermVsib) then Exit;
    if not Parse32RM(Code, RmPos, Address16, Rm, D^.RmKind = ermVsib) then Exit;
    Rm.Segment := Segment;
  end
  else if not ParseRMEx(Code, RmPos, Prefix.R, Prefix.X, Prefix.B, D^.RmKind = ermVsib, Rm) then Exit;
  if not Mem then Rm.RmField := Rm.RmField or (Ord(Prefix.X) shl 4)
  else
  begin
    if (D^.RmKind = ermVsib) then
    begin
      if not Rm.HasIndex then Exit;
      Rm.IndexReg := Rm.IndexReg or (Ord(Prefix.V4) shl 4);
    end;
    if (Rm.ModValue = 1) then Rm.Disp := Rm.Disp * D^.TupleScale;
  end;
  Rm.Address32 := Address32;
  Rm.Address16 := Mode32 and Address16;
  if Address32 or Mode32 then Rm.RipRelative := False;
  Rm.RegField := Rm.RegField or (Ord(Prefix.R4) shl 4);
  if (D^.Layout = eolVmi) then
  begin
    if Rm.RegField <> D^.FixedRegValue then Exit;
  end;
  if (D^.Layout in [eolKrm, eolKvm, eolKvmi]) and (Rm.RegField > 7) then Exit;
  if (D^.Layout = eolM2v) and (Rm.RmField > 7) then Exit;
  if (D^.Layout = eolRr) and Mem then Exit;
  if (D^.Layout = eolMr) and not Mem then Exit;
  Pos := Rm.EndPos;
  if D^.Layout in [eolRmi, eolRvmi, eolVmi, eolKvmi, eolMri] then Inc(Pos);
  if (Pos > Length(Code)) or (Pos - (Prefix.OpcodePos - 4) > 15) then Exit;
  C.Database := ddbEvex;
  C.FormIndex := FormIndex;
  C.Evex := Prefix;
  C.RM := Rm;
  C.OpcodePos := Prefix.OpcodePos;
  C.OpcodeByte := D^.Opcode;
  C.ImmPos := Rm.EndPos;
  C.EndPos := Pos;
  C.Score := 900;
  if D^.W <> dbwIgnored then Inc(C.Score);
  if D^.RmKind = ermBroadcast then Inc(C.Score);
  Result := True;
end;

function GpRegName(Index, Bits: Integer; RexPresent: Boolean): string;
const
  R64: array[0..15] of string = ('rax','rcx','rdx','rbx','rsp','rbp','rsi','rdi','r8','r9','r10','r11','r12','r13','r14','r15');
  R32: array[0..15] of string = ('eax','ecx','edx','ebx','esp','ebp','esi','edi','r8d','r9d','r10d','r11d','r12d','r13d','r14d','r15d');
  R16: array[0..15] of string = ('ax','cx','dx','bx','sp','bp','si','di','r8w','r9w','r10w','r11w','r12w','r13w','r14w','r15w');
  R8L: array[0..15] of string = ('al','cl','dl','bl','spl','bpl','sil','dil','r8b','r9b','r10b','r11b','r12b','r13b','r14b','r15b');
  R8H: array[0..7] of string = ('al','cl','dl','bl','ah','ch','dh','bh');
begin
  if (Index < 0) or (Index > 31) then Exit('?');
  if Index >= 16 then
  begin
    case Bits of
      8: Result := 'r' + IntToStr(Index) + 'b';
      16: Result := 'r' + IntToStr(Index) + 'w';
      32: Result := 'r' + IntToStr(Index) + 'd';
      64: Result := 'r' + IntToStr(Index);
    else Result := '?';
    end;
    Exit;
  end;
  case Bits of
    8: if not RexPresent and (Index >= 4) and (Index <= 7) then Result := R8H[Index] else Result := R8L[Index];
    16: Result := R16[Index];
    32: Result := R32[Index];
    64: Result := R64[Index];
  else
    Result := '?';
  end;
end;

function CoreRegName(Index: Integer; RegClass: TDbRegClass; Rex: Byte): string;
begin
  case RegClass of
    rcGp8Any: Result := GpRegName(Index, 8, Rex <> 0);
    rcGp8Lo: Result := GpRegName(Index, 8, True);
    rcGp8Hi: if (Index >= 0) and (Index <= 7) then Result := GpRegName(Index, 8, False) else Result := '?';
    rcGp16: Result := GpRegName(Index, 16, Rex <> 0);
    rcGp32: Result := GpRegName(Index, 32, Rex <> 0);
    rcGp64: Result := GpRegName(Index, 64, Rex <> 0);
  else
    Result := '?';
  end;
end;

function SimdRegName(Index: Integer; RegClass: TSimdDbRegClass; Rex: Byte): string;
begin
  case RegClass of
    srcXmm: if (Index >= 0) and (Index <= 15) then Result := 'xmm' + IntToStr(Index) else Result := '?';
    srcMm: if (Index >= 0) and (Index <= 7) then Result := 'mm' + IntToStr(Index) else Result := '?';
    srcGp8: Result := GpRegName(Index, 8, Rex <> 0);
    srcGp16: Result := GpRegName(Index, 16, Rex <> 0);
    srcGp32: Result := GpRegName(Index, 32, Rex <> 0);
    srcGp64: Result := GpRegName(Index, 64, Rex <> 0);
  else
    Result := '?';
  end;
end;

function AvxRegName(Index: Integer; RegClass: TAvxDbRegClass): string;
begin
  case RegClass of
    arcXmm: if (Index >= 0) and (Index <= 15) then Result := 'xmm' + IntToStr(Index) else Result := '?';
    arcYmm: if (Index >= 0) and (Index <= 15) then Result := 'ymm' + IntToStr(Index) else Result := '?';
    arcGp32: Result := GpRegName(Index, 32, True);
    arcGp64: Result := GpRegName(Index, 64, True);
  else
    Result := '?';
  end;
end;

function BmiRegName(Index: Integer; RegClass: TBmiDbRegClass): string;
begin
  case RegClass of
    brc32: Result := GpRegName(Index, 32, True);
    brc64: Result := GpRegName(Index, 64, True);
  else
    Result := '?';
  end;
end;

function CoreMemSizeName(MemClass: TDbMemClass): string;
begin
  case MemClass of
    mc8: Result := 'byte ptr ';
    mc16: Result := 'word ptr ';
    mc32: Result := 'dword ptr ';
    mc64: Result := 'qword ptr ';
    mc128: Result := 'oword ptr ';
  else
    Result := '';
  end;
end;

function SimdMemSizeName(MemClass: TSimdDbMemClass): string;
begin
  case MemClass of
    smc8: Result := 'byte ptr ';
    smc16: Result := 'word ptr ';
    smc32: Result := 'dword ptr ';
    smc64: Result := 'qword ptr ';
    smc128: Result := 'xmmword ptr ';
  else
    Result := '';
  end;
end;

function AvxMemSizeName(MemClass: TAvxDbMemClass): string;
begin
  case MemClass of
    amc8: Result := 'byte ptr ';
    amc16: Result := 'word ptr ';
    amc32, amcVm32x, amcVm32y: Result := 'dword ptr ';
    amc64, amcVm64x, amcVm64y: Result := 'qword ptr ';
    amc128: Result := 'xmmword ptr ';
    amc256: Result := 'ymmword ptr ';
  else
    Result := '';
  end;
end;

function BmiMemSizeName(MemClass: TBmiDbMemClass): string;
begin
  case MemClass of
    bmc32: Result := 'dword ptr ';
    bmc64: Result := 'qword ptr ';
  else
    Result := '';
  end;
end;

function SignedHex(Value: Int64): string;
begin
  if Value < 0 then Result := '-$' + IntToHex(UInt64(-(Value + 1)) + 1, 1) else Result := '+$' + IntToHex(UInt64(Value), 1);
end;

function FormatMemoryEx(const RM: TDecodedRM; const SizeName, IndexPrefix: string): string;
var S: string;
begin
  S := '';
  if RM.RipRelative then S := 'rip'
  else if RM.HasBase then
  begin
    if RM.Address16 then S := GpRegName(RM.BaseReg, 16, False)
    else S := GpRegName(RM.BaseReg, 64 - Ord(RM.Address32) * 32, True);
  end;
  if RM.HasIndex then
  begin
    if S <> '' then S := S + '+';
    if IndexPrefix <> '' then S := S + IndexPrefix + IntToStr(RM.IndexReg)
    else if RM.Address16 then S := S + GpRegName(RM.IndexReg, 16, False)
    else S := S + GpRegName(RM.IndexReg, 64 - Ord(RM.Address32) * 32, True);
    if RM.Scale <> 1 then S := S + '*' + IntToStr(RM.Scale);
  end;
  if RM.Disp <> 0 then
  begin
    if S = '' then
    begin
      if RM.Disp < 0 then S := '-$' + IntToHex(UInt64(-(RM.Disp + 1)) + 1, 1) else S := '$' + IntToHex(UInt64(RM.Disp), 1);
    end
    else S := S + SignedHex(RM.Disp);
  end;
  if S = '' then S := '0';
  Result := SizeName + RM.Segment + '[' + S + ']';
end;

function ImmediateText(const Code: TBytes; Pos, Count: Integer; Kind: TImmKind): string;
var U: UInt64; S: Int64;
begin
  if not ReadUnsigned(Code, Pos, Count, U) then Exit('?');
  if Kind in [ikSigned8, ikSigned32] then
  begin
    if not ReadSigned(Code, Pos, Count, S) then Exit('?');
    if S < 0 then Exit('-$' + IntToHex(UInt64(-(S + 1)) + 1, 1));
  end;
  Result := '$' + IntToHex(U, 1);
end;

function ImmediateTextRaw(const Code: TBytes; Pos, Count: Integer): string;
var U: UInt64;
begin
  if not ReadUnsigned(Code, Pos, Count, U) then Exit('?');
  Result := '$' + IntToHex(U, 1);
end;

function FormatCoreOperand(const Code: TBytes; BaseAddress: NativeUInt; const C: TDecodeCandidate; OperandIndex: Integer): string;
var D: PEncodingDescriptor; Spec: PDbOperandSpec; RegIndex, Count: Integer; Rel: Int64; Target: NativeUInt;
begin
  D := TInstructionDb.Form(C.FormIndex);
  Spec := TInstructionDb.Operand(C.FormIndex, OperandIndex);
  if (Spec^.FixedFlags and DB_FO_HAS_REG) <> 0 then Exit(CoreRegName(Spec^.FixedRegID, Spec^.RegClass, C.Prefix.Rex));
  if OperandIndex = D^.ModRegOperandIdx then Exit(CoreRegName(C.RM.RegField, Spec^.RegClass, C.Prefix.Rex));
  if OperandIndex = D^.ModRmOperandIdx then
  begin
    if C.RM.IsRegister then Exit(CoreRegName(C.RM.RmField, Spec^.RegClass, C.Prefix.Rex));
    Exit(FormatMemoryEx(C.RM, CoreMemSizeName(Spec^.MemClass), ''));
  end;
  if OperandIndex = D^.OpcodeRegOperandIdx then
  begin
    RegIndex := (C.OpcodeByte and 7) or ((C.Prefix.Rex and 1) shl 3);
    Exit(CoreRegName(RegIndex, Spec^.RegClass, C.Prefix.Rex));
  end;
  if OperandIndex = D^.ImmediateOperandIdx then Exit(ImmediateText(Code, C.ImmPos, D^.ImmediateBytes, D^.ImmKind));
  if OperandIndex = D^.ImmediateOperandIdx2 then Exit(ImmediateText(Code, C.ImmPos2, D^.ImmediateBytes2, D^.ImmKind2));
  if OperandIndex = D^.FixupOperandIdx then
  begin
    case D^.FixupKind of
      dfkRelative8: Count := 1;
      dfkRelative32: Count := 4;
    else
      Count := 0;
    end;
    if not ReadSigned(Code, C.ImmPos, Count, Rel) then Exit('?');
    Target := RelativeAddress(BaseAddress, C.EndPos, Rel);
    Exit('$' + IntToHex(UInt64(Target), SizeOf(Pointer) * 2));
  end;
  if (Spec^.FixedFlags and DB_FO_HAS_IMMEDIATE) <> 0 then Exit('$' + IntToHex(UInt64(Spec^.FixedImm), 1));
  Result := '?';
end;

function FormatCorePrefix(const C: TDecodeCandidate; const D: TEncodingDescriptor; const Mnemonic: string): string;
begin
  Result := '';
  if C.Prefix.HasF2 and (D.MandatoryPrefix <> mpF2) then
  begin
    if XAcquireAllowed(D, C.Prefix) then Result := Result + 'xacquire '
    else if (D.AllowedOptionsMask and DB_AO_BND) <> 0 then Result := Result + 'bnd '
    else Result := Result + 'repne ';
  end;
  if C.Prefix.HasF3 and (D.MandatoryPrefix <> mpF3) then
  begin
    if XReleaseAllowed(D, C.Prefix) then Result := Result + 'xrelease '
    else if (Copy(Mnemonic, 1, 4) = 'cmps') or (Copy(Mnemonic, 1, 4) = 'scas') then Result := Result + 'repe '
    else Result := Result + 'rep ';
  end;
  if C.Prefix.HasF0 then Result := Result + 'lock ';
end;

function FormatCoreText(const Code: TBytes; BaseAddress: NativeUInt; const C: TDecodeCandidate; out OperandText: string): string;
var D: PEncodingDescriptor; Spec: PDbOperandSpec; I: Integer; Operand, Mnemonic: string;
begin
  D := TInstructionDb.Form(C.FormIndex);
  OperandText := '';
  for I := 0 to D^.OperandCount - 1 do
  begin
    Spec := TInstructionDb.Operand(C.FormIndex, I);
    if (Spec^.FixedFlags and DB_FO_IS_IMPLICIT) <> 0 then Continue;
    Operand := FormatCoreOperand(Code, BaseAddress, C, I);
    if OperandText = '' then OperandText := Operand else OperandText := OperandText + ', ' + Operand;
  end;
  Mnemonic := LowerCase(TInstructionDb.MnemonicName(D^.MnemonicIndex));
  Result := FormatCorePrefix(C, D^, Mnemonic) + Mnemonic;
  if OperandText <> '' then Result := Result + ' ' + OperandText;
end;

function FormatSimdOperand(const Code: TBytes; const C: TDecodeCandidate; OperandIndex: Integer): string;
var D: PSimdEncodingDescriptor; Spec: PSimdDbOperandSpec; Count: Integer;
begin
  D := TSimdInstructionDb.Form(C.FormIndex);
  Spec := TSimdInstructionDb.Operand(C.FormIndex, OperandIndex);
  if Spec^.FixedKind = sfkXmm then Exit('xmm' + IntToStr(Spec^.FixedID));
  if Spec^.FixedKind = sfkGp then Exit(SimdRegName(Spec^.FixedID, Spec^.RegClass, C.Prefix.Rex));
  if OperandIndex = D^.ModRegOperandIdx then Exit(SimdRegName(C.RM.RegField, Spec^.RegClass, C.Prefix.Rex));
  if OperandIndex = D^.ModRmOperandIdx then
  begin
    if C.RM.IsRegister then Exit(SimdRegName(C.RM.RmField, Spec^.RegClass, C.Prefix.Rex));
    Exit(FormatMemoryEx(C.RM, SimdMemSizeName(Spec^.MemClass), ''));
  end;
  if OperandIndex = D^.Immediate0OperandIdx then
  begin
    Count := Spec^.ImmBytes;
    Exit(ImmediateTextRaw(Code, C.ImmPos, Count));
  end;
  if OperandIndex = D^.Immediate1OperandIdx then
  begin
    Count := Spec^.ImmBytes;
    Exit(ImmediateTextRaw(Code, C.ImmPos2, Count));
  end;
  Result := '?';
end;

function FormatSimdText(const Code: TBytes; const C: TDecodeCandidate; out OperandText: string): string;
var D: PSimdEncodingDescriptor; Spec: PSimdDbOperandSpec; I: Integer; Operand: string;
begin
  D := TSimdInstructionDb.Form(C.FormIndex);
  OperandText := '';
  for I := 0 to D^.OperandCount - 1 do
  begin
    Spec := TSimdInstructionDb.Operand(C.FormIndex, I);
    if Spec^.Implicit then Continue;
    Operand := FormatSimdOperand(Code, C, I);
    if OperandText = '' then OperandText := Operand else OperandText := OperandText + ', ' + Operand;
  end;
  Result := LowerCase(TSimdInstructionDb.MnemonicName(D^.MnemonicIndex));
  if OperandText <> '' then Result := Result + ' ' + OperandText;
end;

function AvxVsibIndexPrefix(MemClass: TAvxDbMemClass): string;
begin
  case MemClass of
    amcVm32x, amcVm64x: Result := 'xmm';
    amcVm32y, amcVm64y: Result := 'ymm';
  else
    Result := '';
  end;
end;

function FormatAvxOperand(const Code: TBytes; const C: TDecodeCandidate; OperandIndex: Integer): string;
var D: PAvxEncodingDescriptor; Spec: PAvxDbOperandSpec; RegIndex: Integer;
begin
  D := TAvxInstructionDb.Form(C.FormIndex);
  Spec := TAvxInstructionDb.Operand(C.FormIndex, OperandIndex);
  if OperandIndex = D^.ModRegOperandIdx then Exit(AvxRegName(C.RM.RegField, Spec^.RegClass));
  if OperandIndex = D^.ModRmOperandIdx then
  begin
    if C.RM.IsRegister then Exit(AvxRegName(C.RM.RmField, Spec^.RegClass));
    Exit(FormatMemoryEx(C.RM, AvxMemSizeName(Spec^.MemClass), AvxVsibIndexPrefix(Spec^.MemClass)));
  end;
  if OperandIndex = D^.VvvvOperandIdx then Exit(AvxRegName(C.Vex.Vvvv, Spec^.RegClass));
  if OperandIndex = D^.ImmediateOperandIdx then
  begin
    if D^.FormTag = aefRVMS then
    begin
      RegIndex := Code[C.ImmPos] shr 4;
      Exit(AvxRegName(RegIndex, Spec^.RegClass));
    end;
    Exit(ImmediateTextRaw(Code, C.ImmPos, Spec^.ImmBytes));
  end;
  Result := '?';
end;

function FormatAvxText(const Code: TBytes; const C: TDecodeCandidate; out OperandText: string): string;
var D: PAvxEncodingDescriptor; I: Integer; Operand: string;
begin
  D := TAvxInstructionDb.Form(C.FormIndex);
  OperandText := '';
  for I := 0 to D^.OperandCount - 1 do
  begin
    Operand := FormatAvxOperand(Code, C, I);
    if OperandText = '' then OperandText := Operand else OperandText := OperandText + ', ' + Operand;
  end;
  Result := LowerCase(TAvxInstructionDb.MnemonicName(D^.MnemonicIndex));
  if OperandText <> '' then Result := Result + ' ' + OperandText;
end;

function FormatBmiOperand(const Code: TBytes; const C: TDecodeCandidate; OperandIndex: Integer): string;
var D: PBmiEncodingDescriptor; Spec: PBmiDbOperandSpec;
begin
  D := TBmiInstructionDb.Form(C.FormIndex);
  Spec := TBmiInstructionDb.Operand(C.FormIndex, OperandIndex);
  if OperandIndex = D^.ModRegOperandIdx then Exit(BmiRegName(C.RM.RegField, Spec^.RegClass));
  if OperandIndex = D^.ModRmOperandIdx then
  begin
    if C.RM.IsRegister then Exit(BmiRegName(C.RM.RmField, Spec^.RegClass));
    Exit(FormatMemoryEx(C.RM, BmiMemSizeName(Spec^.MemClass), ''));
  end;
  if OperandIndex = D^.VvvvOperandIdx then Exit(BmiRegName(C.Vex.Vvvv, Spec^.RegClass));
  if OperandIndex = D^.ImmediateOperandIdx then Exit(ImmediateTextRaw(Code, C.ImmPos, Spec^.ImmBytes));
  Result := '?';
end;

function FormatBmiText(const Code: TBytes; const C: TDecodeCandidate; out OperandText: string): string;
var D: PBmiEncodingDescriptor; I: Integer; Operand: string;
begin
  D := TBmiInstructionDb.Form(C.FormIndex);
  OperandText := '';
  for I := 0 to D^.OperandCount - 1 do
  begin
    Operand := FormatBmiOperand(Code, C, I);
    if OperandText = '' then OperandText := Operand else OperandText := OperandText + ', ' + Operand;
  end;
  Result := LowerCase(TBmiInstructionDb.MnemonicName(D^.MnemonicIndex));
  if OperandText <> '' then Result := Result + ' ' + OperandText;
end;

function SimdExtensionName(E: TSimdExtension): string;
begin
  case E of
    seSSE: Result := 'SSE';
    seSSE2: Result := 'SSE2';
    seSSE3: Result := 'SSE3';
    seSSSE3: Result := 'SSSE3';
    seSSE41: Result := 'SSE4.1';
    seSSE42: Result := 'SSE4.2';
    seSSE4A: Result := 'SSE4A';
    seAESNI: Result := 'AESNI';
    seSHA: Result := 'SHA';
    seLZCNT: Result := 'LZCNT';
    seBMI: Result := 'BMI';
    sePCLMULQDQ: Result := 'PCLMULQDQ';
  else
    Result := '';
  end;
end;

function AvxExtensionName(E: TAvxExtension): string;
begin
  case E of
    aeAVX: Result := 'AVX';
    aeAVX2: Result := 'AVX2';
    aeFMA: Result := 'FMA';
  else
    Result := '';
  end;
end;

function BmiExtensionName(E: TBmiExtension): string;
begin
  case E of
    beBMI1: Result := 'BMI1';
    beBMI2: Result := 'BMI2';
  else
    Result := '';
  end;
end;

function OpmaskOperandName(Index: Integer; Kind: TOpmaskOperandKind): string;
begin
  case Kind of
    ookMask: Result := 'k' + IntToStr(Index);
    ookGp32: Result := GpRegName(Index, 32, True);
    ookGp64: Result := GpRegName(Index, 64, True);
  else
    Result := '?';
  end;
end;

function OpmaskMemoryName(Kind: TOpmaskOperandKind): string;
begin
  case Kind of
    ookMemory8: Result := 'byte ptr ';
    ookMemory16: Result := 'word ptr ';
    ookMemory32: Result := 'dword ptr ';
    ookMemory64: Result := 'qword ptr ';
  else
    Result := '';
  end;
end;

function FormatOpmaskText(const Code: TBytes; const C: TDecodeCandidate; out OperandText: string): string;
var D: POpmaskDbForm; I: Integer; K: TOpmaskOperandKind; O: string;
begin
  D := TOpmaskInstructionDb.Form(C.FormIndex);
  OperandText := '';
  for I := 0 to D^.OperandCount - 1 do
  begin
    K := D^.Operands[I];
    if I = D^.RegOperand then O := OpmaskOperandName(C.RM.RegField, K)
    else if I = D^.VvvvOperand then O := OpmaskOperandName(C.Vex.Vvvv, K)
    else if I = D^.RmOperand then
    begin
      if C.RM.IsRegister then O := OpmaskOperandName(C.RM.RmField, K)
      else O := FormatMemoryEx(C.RM, OpmaskMemoryName(K), '');
    end
    else if K = ookImm8 then O := ImmediateTextRaw(Code, C.ImmPos, 1)
    else O := '?';
    if I > 0 then OperandText := OperandText + ', ';
    OperandText := OperandText + O;
  end;
  Result := TOpmaskInstructionDb.MnemonicName(D^.MnemonicIndex);
  if OperandText <> '' then Result := Result + ' ' + OperandText;
end;

function EvexVectorName(Index: Integer; Len: TDbVectorLength): string;
var Prefix: string;
begin
  if (Index < 0) or (Index > 31) then Exit('?');
  case Len of
    dbvl128: Prefix := 'xmm';
    dbvl256: Prefix := 'ymm';
    dbvl512: Prefix := 'zmm';
  else
    Exit('?');
  end;
  Result := Prefix + IntToStr(Index);
end;

function EvexMemoryName(MemSize: TX86MemorySize): string;
begin
  case MemSize of
    xms8: Result := 'byte ptr ';
    xms16: Result := 'word ptr ';
    xms32: Result := 'dword ptr ';
    xms64: Result := 'qword ptr ';
    xms128: Result := 'xmmword ptr ';
    xms256: Result := 'ymmword ptr ';
    xms512: Result := 'zmmword ptr ';
  else
    Result := '';
  end;
end;

function EvexLengthBits(Len: TDbVectorLength): Integer;
begin
  case Len of
    dbvl128: Result := 128;
    dbvl256: Result := 256;
    dbvl512: Result := 512;
  else
    Result := 0;
  end;
end;

function EvexMemoryBits(Size: TX86MemorySize): Integer;
begin
  if Size = xmsUnspecified then Exit(0);
  Result := 8 shl (Ord(Size) - 1);
end;

function FormatEvexText(const Code: TBytes; const C: TDecodeCandidate; out OperandText: string; Extra: PEvexDbForm = nil; const ExtraMnemonic: string = ''): string;
var D: PEvexDbForm; A: array[0..3] of string; N, I, DestIdx, VecBits, ElemBits: Integer; Src: string; Mem: Boolean;
begin
  if Extra <> nil then D := Extra else D := TEvexInstructionDb.Form(C.FormIndex);
  Mem := not C.RM.IsRegister;
  if C.RM.IsRegister then
  begin
    if D^.Layout = eolM2v then Src := 'k' + IntToStr(C.RM.RmField)
    else Src := EvexVectorName(C.RM.RmField, D^.RmRegisterLength);
  end
  else
  begin
    Src := FormatMemoryEx(C.RM, EvexMemoryName(D^.RmSize), '');
    if D^.RmKind = ermVsib then Src := FormatMemoryEx(C.RM, EvexMemoryName(D^.RmSize), LowerCase(Copy(EvexVectorName(0, D^.VsibIndexLength), 1, 3)));
    if D^.RmKind = ermBroadcast then
    begin
      VecBits := EvexLengthBits(D^.VectorLength);
      ElemBits := EvexMemoryBits(D^.RmSize);
      if (ElemBits > 0) and (VecBits >= ElemBits) then Src := Src + '{1to' + IntToStr(VecBits div ElemBits) + '}';
    end;
  end;
  N := 0;
  DestIdx := 0;
  case D^.Layout of
    eolRvm, eolRvmi:
      begin
        A[0] := EvexVectorName(C.RM.RegField, D^.RegisterLength);
        A[1] := EvexVectorName(C.Evex.Vvvv, D^.VectorLength);
        A[2] := Src;
        N := 3;
      end;
    eolKvm, eolKvmi:
      begin
        A[0] := 'k' + IntToStr(C.RM.RegField);
        A[1] := EvexVectorName(C.Evex.Vvvv, D^.VectorLength);
        A[2] := Src;
        N := 3;
      end;
    eolRmi:
      begin
        A[0] := EvexVectorName(C.RM.RegField, D^.RegisterLength);
        A[1] := Src;
        N := 2;
      end;
    eolVmi:
      begin
        A[0] := EvexVectorName(C.Evex.Vvvv, D^.RegisterLength);
        A[1] := Src;
        N := 2;
      end;
    eolRm, eolKrm:
      begin
        if D^.Layout = eolKrm then A[0] := 'k' + IntToStr(C.RM.RegField) else A[0] := EvexVectorName(C.RM.RegField, D^.RegisterLength);
        A[1] := Src;
        N := 2;
      end;
    eolM2v:
      begin
        A[0] := EvexVectorName(C.RM.RegField, D^.RegisterLength);
        A[1] := Src;
        N := 2;
      end;
    eolMr, eolRr, eolMri:
      begin
        A[0] := Src;
        A[1] := EvexVectorName(C.RM.RegField, D^.RegisterLength);
        N := 2;
      end;
    eolGather:
      begin
        A[0] := EvexVectorName(C.RM.RegField, D^.RegisterLength);
        A[1] := Src;
        N := 2;
      end;
    eolScatter:
      begin
        A[0] := Src;
        A[1] := EvexVectorName(C.RM.RegField, D^.RegisterLength);
        N := 2;
      end;
  end;
  if (C.Evex.MaskID <> 0) and (N > 0) then
  begin
    A[DestIdx] := A[DestIdx] + '{k' + IntToStr(C.Evex.MaskID) + '}';
    if C.Evex.Zeroing then A[DestIdx] := A[DestIdx] + '{z}';
  end;
  if C.Evex.BBit and not Mem and (N > 0) then
  begin
    if D^.SupportsEmbeddedRounding then
    begin
      case C.Evex.LL of
        0: A[N - 1] := A[N - 1] + '{rn-sae}';
        1: A[N - 1] := A[N - 1] + '{rd-sae}';
        2: A[N - 1] := A[N - 1] + '{ru-sae}';
        3: A[N - 1] := A[N - 1] + '{rz-sae}';
      end;
    end
    else if D^.SupportsSae then A[N - 1] := A[N - 1] + '{sae}';
  end;
  if D^.Layout in [eolRmi, eolRvmi, eolVmi, eolKvmi, eolMri] then
  begin
    A[N] := ImmediateTextRaw(Code, C.ImmPos, 1);
    Inc(N);
  end;
  OperandText := '';
  for I := 0 to N - 1 do
  begin
    if I <> 0 then OperandText := OperandText + ', ';
    OperandText := OperandText + A[I];
  end;
  if Extra <> nil then Result := ExtraMnemonic else Result := TEvexInstructionDb.MnemonicName(D^.MnemonicIndex);
  if OperandText <> '' then Result := Result + ' ' + OperandText;
end;

function EvexExtensionName(const D: TEvexDbForm): string;
begin
  case D.Extension of
    eeAVX512F: Result := 'AVX512F';
    eeAVX512DQ: Result := 'AVX512DQ';
    eeAVX512BW: Result := 'AVX512BW';
    eeAVX512VBMI: Result := 'AVX512VBMI';
    eeAVX512VBMI2: Result := 'AVX512VBMI2';
    eeAVX512VL: Result := 'AVX512VL';
  else
    Result := '';
  end;
  if D.RequiresVL then Result := Result + '+AVX512VL';
end;


function FinishDecodeOnly(const Code: TBytes; BaseAddress: NativeUInt; Offset, EndPos: Integer; const Name, OperandText, Extension: string; out Info: TNativeAsmDisasmInstruction): Boolean;
begin
  Result := (Name <> '') and (EndPos > Offset) and (EndPos - Offset <= 15) and (EndPos <= Length(Code));
  if not Result then Exit;
  Info := Default(TNativeAsmDisasmInstruction);
  Info.Address := BaseAddress + NativeUInt(Offset);
  Info.Offset := Offset;
  Info.Size := EndPos - Offset;
  Info.FormIndex := -1;
  Info.Database := ddbDecodeOnly;
  Info.Mnemonic := Name;
  Info.OperandText := OperandText;
  Info.Text := Name;
  if OperandText <> '' then Info.Text := Info.Text + ' ' + OperandText;
  Info.Extension := Extension;
  Info.SourceEncoding := 'decode-only';
  SetLength(Info.Bytes, Info.Size);
  Move(Code[Offset], Info.Bytes[0], Info.Size);
end;

function TryDecodeOnlyModern64(const Code: TBytes; BaseAddress: NativeUInt; Offset: Integer; out Info: TNativeAsmDisasmInstruction): Boolean;
var
  Prefix: TDecodePrefix;
  Vex: TVexPrefix;
  RM: TDecodedRM;
  Pos, Group, Bits: Integer;
  Name, Operands, Extension: string;
begin
  Result := False;
  Prefix := DecodePrefixes(Code, Offset);
  if (Prefix.Next - Offset > 5) or Prefix.HasF0 then Exit;
  Pos := Prefix.Next;
  if DecodeVex(Code, Pos, Vex) and (Integer(Prefix.LegacyCount) = Ord(Prefix.Has67)) and (Prefix.Rex = 0) and (not Prefix.Has66) and (not Prefix.HasF2) and (not Prefix.HasF3) and (Vex.Size = 3) and (Vex.Map = 2) and (Vex.PP = 1) and (Vex.L = 0) and (Code[Vex.OpcodePos] in [$E0..$EF]) then
  begin
    if not ParseRMEx(Code, Vex.OpcodePos + 1, Vex.R, Vex.X, Vex.B, False, RM) or RM.IsRegister then Exit;
    RM.Address32 := Prefix.Has67;
    if RM.Address32 then RM.RipRelative := False;
    case Code[Vex.OpcodePos] of
      $E0: Name := 'cmpoxadd';
      $E1: Name := 'cmpnoxadd';
      $E2: Name := 'cmpbxadd';
      $E3: Name := 'cmpaexadd';
      $E4: Name := 'cmpexadd';
      $E5: Name := 'cmpnexadd';
      $E6: Name := 'cmpbexadd';
      $E7: Name := 'cmpaxadd';
      $E8: Name := 'cmpsxadd';
      $E9: Name := 'cmpnsxadd';
      $EA: Name := 'cmppxadd';
      $EB: Name := 'cmpnpxadd';
      $EC: Name := 'cmplxadd';
      $ED: Name := 'cmpgexadd';
      $EE: Name := 'cmplexadd';
    else
      Name := 'cmpgxadd';
    end;
    if Vex.W = 1 then Bits := 64 else Bits := 32;
    if Bits = 64 then Operands := FormatMemoryEx(RM, 'qword ptr ', '')
    else Operands := FormatMemoryEx(RM, 'dword ptr ', '');
    Operands := Operands + ', ' + GpRegName(RM.RegField, Bits, True) + ', ' + GpRegName(Vex.Vvvv, Bits, True);
    Exit(FinishDecodeOnly(Code, BaseAddress, Offset, RM.EndPos, Name, Operands, 'CMPCCXADD', Info));
  end;
  if Pos + 1 >= Length(Code) then Exit;
  Name := '';
  Extension := '';
  Operands := '';
  if (Code[Pos] = $0F) and (Code[Pos + 1] = $01) and (Pos + 2 < Length(Code)) and (Prefix.LegacyCount = 1) and (Prefix.Rex = 0) and (not Prefix.Has66) and (not Prefix.Has67) then
  begin
    if Prefix.HasF3 and not Prefix.HasF2 then
      case Code[Pos + 2] of
        $EC: Name := 'uiret';
        $ED: Name := 'testui';
        $EE: Name := 'clui';
        $EF: Name := 'stui';
        $C6: Name := 'wrmsrlist';
      end
    else if Prefix.HasF2 and not Prefix.HasF3 and (Code[Pos + 2] = $C6) then Name := 'rdmsrlist';
    if Name <> '' then
    begin
      if (Name = 'rdmsrlist') or (Name = 'wrmsrlist') then Extension := 'MSRLIST' else Extension := 'UINTR';
      Exit(FinishDecodeOnly(Code, BaseAddress, Offset, Pos + 3, Name, '', Extension, Info));
    end;
  end;
  if (Code[Pos] = $0F) and (Code[Pos + 1] = $3A) and (Pos + 4 < Length(Code)) and (Code[Pos + 2] = $F0) and (Code[Pos + 3] = $C0) and (Prefix.LegacyCount = 1) and Prefix.HasF3 and not (Prefix.Has66 or Prefix.HasF2 or Prefix.Has67) and (Prefix.Rex = 0) then
    Exit(FinishDecodeOnly(Code, BaseAddress, Offset, Pos + 5, 'hreset', '$' + IntToHex(Code[Pos + 4], 2), 'HRESET', Info));
  if (Code[Pos] = $0F) and (Code[Pos + 1] = $C7) and (Pos + 2 < Length(Code)) and (Prefix.LegacyCount = 1) and Prefix.HasF3 and not (Prefix.Has66 or Prefix.HasF2 or Prefix.Has67) then
  begin
    Group := (Code[Pos + 2] shr 3) and 7;
    if (Group = 6) and ParseLegacyRM(Code, Pos + 2, Prefix.Rex, RM) and RM.IsRegister then
      Exit(FinishDecodeOnly(Code, BaseAddress, Offset, RM.EndPos, 'senduipi', GpRegName(RM.RmField, 64, True), 'UINTR', Info));
  end;
  if (Code[Pos] = $0F) and (Code[Pos + 1] = $00) and (Pos + 2 < Length(Code)) and Prefix.HasF2 and not (Prefix.Has66 or Prefix.HasF3) and (Prefix.LegacyCount - Ord(Prefix.Has67) = 1) and ((Code[Pos + 2] shr 3) and 7 = 6) then
  begin
    if not ParseLegacyRM(Code, Pos + 2, Prefix.Rex, RM) then Exit;
    RM.Address32 := Prefix.Has67;
    if RM.Address32 then RM.RipRelative := False;
    if RM.IsRegister then Operands := GpRegName(RM.RmField, 32, True)
    else Operands := FormatMemoryEx(RM, 'word ptr ', '');
    Exit(FinishDecodeOnly(Code, BaseAddress, Offset, RM.EndPos, 'lkgs', Operands, 'LKGS', Info));
  end;
  if (Code[Pos] = $0F) and (Code[Pos + 1] = $38) and (Pos + 3 < Length(Code)) and (Code[Pos + 2] = $FC) and not ((Prefix.Has66 and Prefix.HasF2) or (Prefix.Has66 and Prefix.HasF3) or (Prefix.HasF2 and Prefix.HasF3)) and (Prefix.LegacyCount - Ord(Prefix.Has67) = Ord(Prefix.Has66) + Ord(Prefix.HasF2) + Ord(Prefix.HasF3)) then
  begin
    if not ParseLegacyRM(Code, Pos + 3, Prefix.Rex, RM) or RM.IsRegister then Exit;
    RM.Address32 := Prefix.Has67;
    if RM.Address32 then RM.RipRelative := False;
    if Prefix.Has66 then Name := 'aand'
    else if Prefix.HasF2 then Name := 'aor'
    else if Prefix.HasF3 then Name := 'axor'
    else Name := 'aadd';
    if (Prefix.Rex and $08) <> 0 then Bits := 64 else Bits := 32;
    if Bits = 64 then Operands := FormatMemoryEx(RM, 'qword ptr ', '')
    else Operands := FormatMemoryEx(RM, 'dword ptr ', '');
    Operands := Operands + ', ' + GpRegName(RM.RegField, Bits, True);
    Exit(FinishDecodeOnly(Code, BaseAddress, Offset, RM.EndPos, Name, Operands, 'RAO-INT', Info));
  end;
end;

function TryDecodeOnlyExtended(const Code: TBytes; BaseAddress: NativeUInt; Offset: Integer; out Info: TNativeAsmDisasmInstruction): Boolean;
var
  Prefix: TDecodePrefix;
  Map: TOpcodeMap;
  RM: TDecodedRM;
  OpPos, Pos, Group, Width, ImmBytes, I: Integer;
  Op: Byte;
  Name, OperandText, Extension, Src, Dest: string;
  NeedRM, OnlyMem, OnlyReg, GpOperands, HasImm, Reversed: Boolean;
begin
  Result := False;
  Prefix := DecodePrefixes(Code, Offset);
  if (Prefix.Next - Offset > 10) or Prefix.HasF0 then Exit;
  Name := '';
  Extension := '';
  OperandText := '';
  NeedRM := False;
  OnlyMem := False;
  OnlyReg := False;
  GpOperands := False;
  HasImm := False;
  Reversed := False;
  ImmBytes := 0;
  if not MapOpcodeAt(Code, Prefix.Next, Map, OpPos) then Exit;
  Op := Code[OpPos];
  Pos := OpPos + 1;
  if (Map = om0F) and (not Prefix.Has66) and (not Prefix.HasF2) and (not Prefix.HasF3) and (Prefix.Rex = 0) and (not Prefix.Has67) then
  begin
    if Op = $01 then
    begin
      if Pos >= Length(Code) then Exit;
      case Code[Pos] of
        $C1: begin Name := 'vmcall'; Extension := 'VMX'; end;
        $C2: begin Name := 'vmlaunch'; Extension := 'VMX'; end;
        $C3: begin Name := 'vmresume'; Extension := 'VMX'; end;
        $C4: begin Name := 'vmxoff'; Extension := 'VMX'; end;
        $C8: begin Name := 'monitor'; Extension := 'MONITOR'; end;
        $C9: begin Name := 'mwait'; Extension := 'MONITOR'; end;
        $CA: begin Name := 'clac'; Extension := 'SMAP'; end;
        $CB: begin Name := 'stac'; Extension := 'SMAP'; end;
        $D0: begin Name := 'xgetbv'; Extension := 'XSAVE'; end;
        $D1: begin Name := 'xsetbv'; Extension := 'XSAVE'; end;
        $D5: begin Name := 'xend'; Extension := 'RTM'; end;
        $D6: begin Name := 'xtest'; Extension := 'RTM'; end;
        $E8: begin Name := 'serialize'; Extension := 'SERIALIZE'; end;
        $EE: begin Name := 'rdpkru'; Extension := 'PKU'; end;
        $EF: begin Name := 'wrpkru'; Extension := 'PKU'; end;
        $F8: begin Name := 'swapgs'; Extension := 'SYSCALL'; end;
        $F9: begin Name := 'rdtscp'; Extension := 'RDTSCP'; end;
        $FC: begin Name := 'clzero'; Extension := 'CLZERO'; end;
      end;
      if Name <> '' then Exit(FinishDecodeOnly(Code, BaseAddress, Offset, Pos + 1, Name, '', Extension, Info));
    end;
    if Op = $37 then Exit(FinishDecodeOnly(Code, BaseAddress, Offset, Pos, 'getsec', '', 'SMX', Info));
  end;
  if (Map = om0F) and (Op = $09) and Prefix.HasF3 and not (Prefix.Has66 or Prefix.HasF2) and (Prefix.Rex = 0) and not Prefix.Has67 then
    Exit(FinishDecodeOnly(Code, BaseAddress, Offset, Pos, 'wbnoinvd', '', 'WBNOINVD', Info));
  case Map of
    om0F:
      case Op of
        $C7:
          begin
            if Pos >= Length(Code) then Exit;
            Group := (Code[Pos] shr 3) and 7;
            if (Group = 6) and not (Prefix.HasF2 or Prefix.HasF3) then
            begin Name := 'rdrand'; Extension := 'RDRAND'; OnlyReg := True; GpOperands := True; end
            else if (Group = 7) and not (Prefix.HasF2 or Prefix.HasF3) then
            begin Name := 'rdseed'; Extension := 'RDSEED'; OnlyReg := True; GpOperands := True; end
            else if (Group = 7) and Prefix.HasF3 and not (Prefix.Has66 or Prefix.HasF2) then
            begin Name := 'rdpid'; Extension := 'RDPID'; OnlyReg := True; GpOperands := True; end
            else if not (Prefix.Has66 or Prefix.HasF2 or Prefix.HasF3) then
            begin
              case Group of
                3: begin Name := 'xrstors'; Extension := 'XSAVES'; OnlyMem := True; end;
                4: begin Name := 'xsavec'; Extension := 'XSAVEC'; OnlyMem := True; end;
                5: begin Name := 'xsaves'; Extension := 'XSAVES'; OnlyMem := True; end;
              end;
            end;
            if Name = '' then Exit;
            NeedRM := True;
          end;
        $AE:
          begin
            if Pos >= Length(Code) then Exit;
            Group := (Code[Pos] shr 3) and 7;
            if Prefix.HasF3 and not (Prefix.Has66 or Prefix.HasF2) and (Group <= 3) then
            begin
              case Group of
                0: begin Name := 'rdfsbase'; Extension := 'FSGSBASE'; end;
                1: begin Name := 'rdgsbase'; Extension := 'FSGSBASE'; end;
                2: begin Name := 'wrfsbase'; Extension := 'FSGSBASE'; end;
                3: begin Name := 'wrgsbase'; Extension := 'FSGSBASE'; end;
              end;
              OnlyReg := True; GpOperands := True;
            end
            else if Prefix.Has66 and not (Prefix.HasF2 or Prefix.HasF3) and (Group in [6, 7]) then
            begin
              if Group = 6 then begin Name := 'clwb'; Extension := 'CLWB'; end
              else begin Name := 'clflushopt'; Extension := 'CLFLUSHOPT'; end;
              OnlyMem := True;
            end
            else if not (Prefix.Has66 or Prefix.HasF2 or Prefix.HasF3) then
            begin
              case Group of
                0: begin Name := 'fxsave'; Extension := 'FXSR'; OnlyMem := True; end;
                1: begin Name := 'fxrstor'; Extension := 'FXSR'; OnlyMem := True; end;
                2: begin Name := 'ldmxcsr'; Extension := 'SSE'; OnlyMem := True; end;
                3: begin Name := 'stmxcsr'; Extension := 'SSE'; OnlyMem := True; end;
                4: begin Name := 'xsave'; Extension := 'XSAVE'; OnlyMem := True; end;
                5: begin Name := 'xrstor'; Extension := 'XSAVE'; OnlyMem := True; end;
                6: begin Name := 'xsaveopt'; Extension := 'XSAVEOPT'; OnlyMem := True; end;
                7: begin Name := 'clflush'; Extension := 'CLFLUSH'; OnlyMem := True; end;
              end;
            end;
            if Name = '' then Exit;
            NeedRM := True;
          end;
      end;
    om0F38:
      case Op of
        $C8..$CD:
          if not (Prefix.Has66 or Prefix.HasF2 or Prefix.HasF3) then
          begin
            case Op of
              $C8: Name := 'sha1nexte';
              $C9: Name := 'sha1msg1';
              $CA: Name := 'sha1msg2';
              $CB: Name := 'sha256rnds2';
              $CC: Name := 'sha256msg1';
              $CD: Name := 'sha256msg2';
            end;
            Extension := 'SHA'; NeedRM := True;
          end;
        $DB..$DF:
          if Prefix.Has66 and not (Prefix.HasF2 or Prefix.HasF3) then
          begin
            case Op of
              $DB: Name := 'aesimc';
              $DC: Name := 'aesenc';
              $DD: Name := 'aesenclast';
              $DE: Name := 'aesdec';
              $DF: Name := 'aesdeclast';
            end;
            Extension := 'AES'; NeedRM := True;
          end;
        $CF:
          if Prefix.Has66 and not (Prefix.HasF2 or Prefix.HasF3) then
          begin Name := 'gf2p8mulb'; Extension := 'GFNI'; NeedRM := True; end;
        $F0, $F1:
          begin
            if Prefix.HasF2 and not Prefix.HasF3 and not (Prefix.Has66 and (Op = $F0)) then
            begin Name := 'crc32'; Extension := 'SSE4.2'; NeedRM := True; GpOperands := True; end
            else if not (Prefix.HasF2 or Prefix.HasF3) then
            begin Name := 'movbe'; Extension := 'MOVBE'; NeedRM := True; GpOperands := True; OnlyMem := True; Reversed := Op = $F1; end;
          end;
        $F6:
          if (Prefix.Has66 xor Prefix.HasF3) and not Prefix.HasF2 then
          begin
            if Prefix.Has66 then Name := 'adcx' else Name := 'adox';
            Extension := 'ADX'; NeedRM := True; GpOperands := True;
          end;
      end;
    om0F3A:
      case Op of
        $CC:
          if not (Prefix.Has66 or Prefix.HasF2 or Prefix.HasF3) then
          begin Name := 'sha1rnds4'; Extension := 'SHA'; NeedRM := True; HasImm := True; end;
        $DF:
          if Prefix.Has66 and not (Prefix.HasF2 or Prefix.HasF3) then
          begin Name := 'aeskeygenassist'; Extension := 'AES'; NeedRM := True; HasImm := True; end;
        $44:
          if Prefix.Has66 and not (Prefix.HasF2 or Prefix.HasF3) then
          begin Name := 'pclmulqdq'; Extension := 'PCLMULQDQ'; NeedRM := True; HasImm := True; end;
        $CE, $CF:
          if Prefix.Has66 and not (Prefix.HasF2 or Prefix.HasF3) then
          begin
            if Op = $CE then Name := 'gf2p8affineqb' else Name := 'gf2p8affineinvqb';
            Extension := 'GFNI'; NeedRM := True; HasImm := True;
          end;
      end;
  end;
  if (Name = '') or not NeedRM then Exit;
  if not ParseLegacyRM(Code, Pos, Prefix.Rex, RM) then Exit;
  RM.Address32 := Prefix.Has67;
  if RM.Address32 then RM.RipRelative := False;
  if OnlyReg and not RM.IsRegister then Exit;
  if OnlyMem and RM.IsRegister then Exit;
  Pos := RM.EndPos;
  if HasImm then
  begin
    if Pos >= Length(Code) then Exit;
    ImmBytes := 1;
  end;
  if GpOperands then
  begin
    Width := 32;
    if (Prefix.Rex and $08) <> 0 then Width := 64
    else if Prefix.Has66 and not (Prefix.HasF2 or Prefix.HasF3) then Width := 16;
    if (Name = 'adcx') or (Name = 'adox') then
    begin
      Width := 32;
      if (Prefix.Rex and $08) <> 0 then Width := 64;
    end;
    if Name = 'rdpid' then Width := 64;
    if Name = 'crc32' then
    begin
      if Op = $F0 then I := 8
      else if Prefix.Has66 then I := 16
      else if (Prefix.Rex and $08) <> 0 then I := 64
      else I := 32;
      Dest := GpRegName(RM.RegField, Width, True);
      if RM.IsRegister then Src := GpRegName(RM.RmField, I, Prefix.Rex <> 0)
      else case I of
        8: Src := FormatMemoryEx(RM, 'byte ptr ', '');
        16: Src := FormatMemoryEx(RM, 'word ptr ', '');
        32: Src := FormatMemoryEx(RM, 'dword ptr ', '');
      else Src := FormatMemoryEx(RM, 'qword ptr ', '');
      end;
      OperandText := Dest + ', ' + Src;
    end
    else if (Name = 'rdrand') or (Name = 'rdseed') or (Name = 'rdpid') or (Name = 'rdfsbase') or (Name = 'rdgsbase') or (Name = 'wrfsbase') or (Name = 'wrgsbase') then
      OperandText := GpRegName(RM.RmField, Width, Prefix.Rex <> 0)
    else
    begin
      Dest := GpRegName(RM.RegField, Width, True);
      if RM.IsRegister then Src := GpRegName(RM.RmField, Width, Prefix.Rex <> 0)
      else case Width of
        16: Src := FormatMemoryEx(RM, 'word ptr ', '');
        32: Src := FormatMemoryEx(RM, 'dword ptr ', '');
      else Src := FormatMemoryEx(RM, 'qword ptr ', '');
      end;
      if Reversed then OperandText := Src + ', ' + Dest else OperandText := Dest + ', ' + Src;
    end;
  end
  else if (Name = 'clwb') or (Name = 'clflushopt') or (Name = 'clflush') then
    OperandText := FormatMemoryEx(RM, 'byte ptr ', '')
  else if (Name = 'ldmxcsr') or (Name = 'stmxcsr') then
    OperandText := FormatMemoryEx(RM, 'dword ptr ', '')
  else if OnlyMem or (Name = 'fxsave') or (Name = 'fxrstor') then
    OperandText := FormatMemoryEx(RM, 'byte ptr ', '')
  else
  begin
    Dest := 'xmm' + IntToStr(RM.RegField);
    if RM.IsRegister then Src := 'xmm' + IntToStr(RM.RmField)
    else Src := FormatMemoryEx(RM, 'xmmword ptr ', '');
    OperandText := Dest + ', ' + Src;

  end;
  if HasImm then OperandText := OperandText + ', $' + IntToHex(Code[Pos], 2);
  Result := FinishDecodeOnly(Code, BaseAddress, Offset, Pos + ImmBytes, Name, OperandText, Extension, Info);
end;


function TryDecodeOnlyVex(const Code: TBytes; BaseAddress: NativeUInt; Offset: Integer; out Info: TNativeAsmDisasmInstruction): Boolean;
var Prefix: TDecodePrefix; Vex: TVexPrefix; RM: TDecodedRM; Pos, ImmBytes: Integer; Op: Byte; Name, Ext, Dest, Src, OperandText, VecName, MemName: string; Amx, HasImm, Nds: Boolean;
begin
  Result := False;
  Prefix := DecodePrefixes(Code, Offset);
  if Prefix.Has66 or Prefix.HasF2 or Prefix.HasF3 or Prefix.HasF0 or (Prefix.Rex <> 0) or (Prefix.Next - Offset > 1) then Exit;
  if not DecodeVex(Code, Prefix.Next, Vex) or (Vex.Size <> 3) or (Vex.W <> 0) and (Vex.Map = 2) then Exit;
  Pos := Vex.OpcodePos;
  Op := Code[Pos];
  Inc(Pos);
  Name := '';
  Ext := '';
  HasImm := False;
  Nds := True;
  Amx := False;
  ImmBytes := 0;
  if (Vex.Map = 2) and (Vex.L = 0) and (Vex.W = 0) then
  begin
    case Op of
      $49:
        begin
          Amx := True;
          Ext := 'AMX-TILE';
          Nds := False;
          if Vex.PP = 0 then Name := 'ldtilecfg'
          else if Vex.PP = 1 then Name := 'sttilecfg'
          else if Vex.PP = 3 then Name := 'tilezero';
        end;
      $4B:
        begin
          Amx := True;
          Ext := 'AMX-TILE';
          Nds := False;
          if Vex.PP = 3 then Name := 'tileloadd'
          else if Vex.PP = 1 then Name := 'tileloaddt1'
          else if Vex.PP = 2 then Name := 'tilestored';
        end;
      $4A:
        begin
          Amx := True;
          Ext := 'AMX-MOVRS';
          Nds := False;
          if Vex.PP = 3 then Name := 'tileloaddrs'
          else if Vex.PP = 1 then Name := 'tileloaddrst1';
        end;
      $6C:
        begin
          Amx := True;
          Ext := 'AMX-COMPLEX';
          if Vex.PP = 0 then Name := 'tcmmrlfp16ps'
          else if Vex.PP = 1 then Name := 'tcmmimfp16ps';
        end;
      $5C:
        begin
          if Vex.PP = 2 then begin Name := 'tdpbf16ps'; Ext := 'AMX-BF16'; Amx := True; end
          else if Vex.PP = 3 then begin Name := 'tdpfp16ps'; Ext := 'AMX-FP16'; Amx := True; end;
        end;
      $5E:
        begin
          Amx := True;
          Ext := 'AMX-INT8';
          case Vex.PP of
            0: Name := 'tdpbuud';
            1: Name := 'tdpbusd';
            2: Name := 'tdpbsud';
            3: Name := 'tdpbssd';
          end;
        end;
    end;
  end;
  if (Vex.Map = 5) and (Vex.L = 0) and (Vex.W = 0) and (Op = $FD) then
  begin
    Amx := True;
    Ext := 'AMX-FP8';
    case Vex.PP of
      0: Name := 'tdpbf8ps';
      1: Name := 'tdphf8ps';
      2: Name := 'tdphbf8ps';
      3: Name := 'tdpbhf8ps';
    end;
  end;
  if (Name = '') and (Vex.PP = 1) then
  begin
    if (Vex.Map = 2) then
    begin
      case Op of
        $DB: if (Vex.L = 0) and (Vex.W = 0) then begin Name := 'vaesimc'; Ext := 'AES'; Nds := False; end;
        $DC: if Vex.W = 0 then begin Name := 'vaesenc'; Ext := 'VAES'; end;
        $DD: if Vex.W = 0 then begin Name := 'vaesenclast'; Ext := 'VAES'; end;
        $DE: if Vex.W = 0 then begin Name := 'vaesdec'; Ext := 'VAES'; end;
        $DF: if Vex.W = 0 then begin Name := 'vaesdeclast'; Ext := 'VAES'; end;
        $CF: if Vex.W = 0 then begin Name := 'vgf2p8mulb'; Ext := 'GFNI'; end;
      end;
    end
    else if Vex.Map = 3 then
    begin
      case Op of
        $DF: if (Vex.L = 0) and (Vex.W = 0) then begin Name := 'vaeskeygenassist'; Ext := 'AES'; Nds := False; HasImm := True; end;
        $44: if Vex.W = 0 then begin Name := 'vpclmulqdq'; Ext := 'VPCLMULQDQ'; HasImm := True; end;
        $CE: if Vex.W = 1 then begin Name := 'vgf2p8affineqb'; Ext := 'GFNI'; HasImm := True; end;
        $CF: if Vex.W = 1 then begin Name := 'vgf2p8affineinvqb'; Ext := 'GFNI'; HasImm := True; end;
      end;
    end;
  end;
  if Name = '' then Exit;
  if not ParseRMEx(Code, Pos, Vex.R, Vex.X, Vex.B, False, RM) then Exit;
  RM.Address32 := Prefix.Has67;
  if RM.Address32 then RM.RipRelative := False;
  Pos := RM.EndPos;
  if HasImm then
  begin
    if Pos >= Length(Code) then Exit;
    ImmBytes := 1;
  end;
  if Amx then
  begin
    if Vex.R or (RM.RegField > 7) then Exit;
    if (Name = 'ldtilecfg') and RM.IsRegister and (Code[Vex.OpcodePos + 1] = $C0) and (Vex.EncodedVvvv = 15) then
    begin
      Name := 'tilerelease';
      OperandText := '';
    end
    else if (Name = 'ldtilecfg') or (Name = 'sttilecfg') then
    begin
      if RM.IsRegister or (RM.RegField <> 0) or (Vex.EncodedVvvv <> 15) then Exit;
      OperandText := FormatMemoryEx(RM, 'byte ptr ', '');
    end
    else if Name = 'tilezero' then
    begin
      if (not RM.IsRegister) or (RM.RmField <> 0) or (Vex.EncodedVvvv <> 15) then Exit;
      OperandText := 'tmm' + IntToStr(RM.RegField);
    end
    else if (Name = 'tileloadd') or (Name = 'tileloaddt1') or (Name = 'tilestored') or (Name = 'tileloaddrs') or (Name = 'tileloaddrst1') then
    begin
      if RM.IsRegister or not RM.HasSib or not RM.HasIndex or (Vex.EncodedVvvv <> 15) then Exit;
      Src := FormatMemoryEx(RM, '', '');
      Dest := 'tmm' + IntToStr(RM.RegField);
      if Name = 'tilestored' then OperandText := Src + ', ' + Dest else OperandText := Dest + ', ' + Src;
    end
    else
    begin
      if (not RM.IsRegister) or Vex.B or (RM.RmField > 7) or (Vex.Vvvv > 7) then Exit;
      OperandText := 'tmm' + IntToStr(RM.RegField) + ', tmm' + IntToStr(RM.RmField) + ', tmm' + IntToStr(Vex.Vvvv);
    end;

  end
  else
  begin
    if not Nds and (Vex.EncodedVvvv <> 15) then Exit;
    if Vex.L = 0 then begin VecName := 'xmm'; MemName := 'xmmword ptr '; end
    else begin VecName := 'ymm'; MemName := 'ymmword ptr '; end;
    Dest := VecName + IntToStr(RM.RegField);
    if RM.IsRegister then Src := VecName + IntToStr(RM.RmField)
    else Src := FormatMemoryEx(RM, MemName, '');
    OperandText := Dest;
    if Nds then OperandText := OperandText + ', ' + VecName + IntToStr(Vex.Vvvv);
    OperandText := OperandText + ', ' + Src;
    if HasImm then OperandText := OperandText + ', $' + IntToHex(Code[Pos], 2);
  end;
  Result := FinishDecodeOnly(Code, BaseAddress, Offset, Pos + ImmBytes, Name, OperandText, Ext, Info);
end;

function TryDecodeOnlyX87(const Code: TBytes; BaseAddress: NativeUInt; Offset: Integer; out Info: TNativeAsmDisasmInstruction): Boolean;
const
  FloatOps: array[0..7] of string = ('fadd', 'fmul', 'fcom', 'fcomp', 'fsub', 'fsubr', 'fdiv', 'fdivr');
  IntegerOps: array[0..7] of string = ('fiadd', 'fimul', 'ficom', 'ficomp', 'fisub', 'fisubr', 'fidiv', 'fidivr');
  StackOps: array[0..7] of string = ('fadd', 'fmul', 'fcom', 'fcomp', 'fsub', 'fsubr', 'fdiv', 'fdivr');
  PopOps: array[0..7] of string = ('faddp', 'fmulp', '', '', 'fsubrp', 'fsubp', 'fdivrp', 'fdivp');
var
  Prefix: TDecodePrefix;
  RM: TDecodedRM;
  Op, B, Group, Pos: Integer;
  Name, OperandText, MemSize, St: string;
begin
  Result := False;
  Prefix := DecodePrefixes(Code, Offset);
  if Prefix.HasF0 or Prefix.HasF2 or Prefix.HasF3 or (Prefix.LegacyCount > 1 + Ord(Prefix.Has66)) or (Prefix.Next - Offset > 4) then Exit;
  Pos := Prefix.Next;
  if (Pos + 1 >= Length(Code)) or (Code[Pos] < $D8) or (Code[Pos] > $DF) then Exit;
  Op := Code[Pos];
  B := Code[Pos + 1];
  Group := (B shr 3) and 7;
  if not ParseLegacyRM(Code, Pos + 1, Prefix.Rex, RM) then Exit;
  if Prefix.Has66 and (RM.IsRegister or not (((Op = $D9) and (Group in [4, 6])) or ((Op = $DD) and (Group in [4, 6])))) then Exit;
  RM.Address32 := Prefix.Has67;
  if RM.Address32 then RM.RipRelative := False;
  Name := '';
  OperandText := '';
  MemSize := '';
  St := 'st(' + IntToStr(B and 7) + ')';
  if not RM.IsRegister then
  begin
    case Op of
      $D8: begin Name := FloatOps[Group]; MemSize := 'dword ptr '; end;
      $D9:
        begin
          case Group of
            0: begin Name := 'fld'; MemSize := 'dword ptr '; end;
            2: begin Name := 'fst'; MemSize := 'dword ptr '; end;
            3: begin Name := 'fstp'; MemSize := 'dword ptr '; end;
            4: begin Name := 'fldenv'; if Prefix.Has66 then MemSize := 'm14byte ptr ' else MemSize := 'm28byte ptr '; end;
            5: begin Name := 'fldcw'; MemSize := 'word ptr '; end;
            6: begin Name := 'fnstenv'; if Prefix.Has66 then MemSize := 'm14byte ptr ' else MemSize := 'm28byte ptr '; end;
            7: begin Name := 'fnstcw'; MemSize := 'word ptr '; end;
          end;
        end;
      $DA: begin Name := IntegerOps[Group]; MemSize := 'dword ptr '; end;
      $DB:
        begin
          case Group of
            0: begin Name := 'fild'; MemSize := 'dword ptr '; end;
            1: begin Name := 'fisttp'; MemSize := 'dword ptr '; end;
            2: begin Name := 'fist'; MemSize := 'dword ptr '; end;
            3: begin Name := 'fistp'; MemSize := 'dword ptr '; end;
            5: begin Name := 'fld'; MemSize := 'tbyte ptr '; end;
            7: begin Name := 'fstp'; MemSize := 'tbyte ptr '; end;
          end;
        end;
      $DC: begin Name := FloatOps[Group]; MemSize := 'qword ptr '; end;
      $DD:
        begin
          case Group of
            0: begin Name := 'fld'; MemSize := 'qword ptr '; end;
            1: begin Name := 'fisttp'; MemSize := 'qword ptr '; end;
            2: begin Name := 'fst'; MemSize := 'qword ptr '; end;
            3: begin Name := 'fstp'; MemSize := 'qword ptr '; end;
            4: begin Name := 'frstor'; if Prefix.Has66 then MemSize := 'm94byte ptr ' else MemSize := 'm108byte ptr '; end;
            6: begin Name := 'fnsave'; if Prefix.Has66 then MemSize := 'm94byte ptr ' else MemSize := 'm108byte ptr '; end;
            7: begin Name := 'fnstsw'; MemSize := 'word ptr '; end;
          end;
        end;
      $DE: begin Name := IntegerOps[Group]; MemSize := 'word ptr '; end;
      $DF:
        begin
          case Group of
            0: begin Name := 'fild'; MemSize := 'word ptr '; end;
            1: begin Name := 'fisttp'; MemSize := 'word ptr '; end;
            2: begin Name := 'fist'; MemSize := 'word ptr '; end;
            3: begin Name := 'fistp'; MemSize := 'word ptr '; end;
            4: begin Name := 'fbld'; MemSize := 'tbyte ptr '; end;
            5: begin Name := 'fild'; MemSize := 'qword ptr '; end;
            6: begin Name := 'fbstp'; MemSize := 'tbyte ptr '; end;
            7: begin Name := 'fistp'; MemSize := 'qword ptr '; end;
          end;
        end;
    end;
    if Name <> '' then OperandText := FormatMemoryEx(RM, MemSize, '');
  end
  else
  begin
    case Op of
      $D8: begin Name := StackOps[Group]; OperandText := 'st(0), ' + St; if Group in [2, 3] then OperandText := St; end;
      $D9:
        case B of
          $C0..$C7: begin Name := 'fld'; OperandText := St; end;
          $C8..$CF: begin Name := 'fxch'; OperandText := St; end;
          $D0: Name := 'fnop';
          $E0: Name := 'fchs';
          $E1: Name := 'fabs';
          $E4: Name := 'ftst';
          $E5: Name := 'fxam';
          $E8: Name := 'fld1';
          $E9: Name := 'fldl2t';
          $EA: Name := 'fldl2e';
          $EB: Name := 'fldpi';
          $EC: Name := 'fldlg2';
          $ED: Name := 'fldln2';
          $EE: Name := 'fldz';
          $F0: Name := 'f2xm1';
          $F1: Name := 'fyl2x';
          $F2: Name := 'fptan';
          $F3: Name := 'fpatan';
          $F4: Name := 'fxtract';
          $F5: Name := 'fprem1';
          $F6: Name := 'fdecstp';
          $F7: Name := 'fincstp';
          $F8: Name := 'fprem';
          $F9: Name := 'fyl2xp1';
          $FA: Name := 'fsqrt';
          $FB: Name := 'fsincos';
          $FC: Name := 'frndint';
          $FD: Name := 'fscale';
          $FE: Name := 'fsin';
          $FF: Name := 'fcos';
        end;
      $DA:
        begin
          case Group of
            0: Name := 'fcmovb';
            1: Name := 'fcmove';
            2: Name := 'fcmovbe';
            3: Name := 'fcmovu';
          end;
          if Name <> '' then OperandText := 'st(0), ' + St;
          if B = $E9 then begin Name := 'fucompp'; OperandText := ''; end;
        end;
      $DB:
        begin
          case Group of
            0: Name := 'fcmovnb';
            1: Name := 'fcmovne';
            2: Name := 'fcmovnbe';
            3: Name := 'fcmovnu';
          end;
          if Name <> '' then OperandText := 'st(0), ' + St;
          case B of
            $E2: begin Name := 'fnclex'; OperandText := ''; end;
            $E3: begin Name := 'fninit'; OperandText := ''; end;
          end;
          if B >= $E8 then
          begin
            if Group = 5 then Name := 'fucomi'
            else if Group = 6 then Name := 'fcomi';
            if Name <> '' then OperandText := 'st(0), ' + St;
          end;
        end;
      $DC:
        begin
          case Group of
            0: Name := 'fadd';
            1: Name := 'fmul';
            4: Name := 'fsubr';
            5: Name := 'fsub';
            6: Name := 'fdivr';
            7: Name := 'fdiv';
          end;
          if Name <> '' then OperandText := St + ', st(0)';
        end;
      $DD:
        begin
          case Group of
            0: Name := 'ffree';
            1: Name := 'fxch';
            2: Name := 'fst';
            3: Name := 'fstp';
            4: Name := 'fucom';
            5: Name := 'fucomp';
          end;
          if Name <> '' then OperandText := St;
        end;
      $DE:
        begin
          Name := PopOps[Group];
          if Name <> '' then OperandText := St + ', st(0)';
          if B = $D9 then begin Name := 'fcompp'; OperandText := ''; end;
        end;
      $DF:
        begin
          if Group = 0 then begin Name := 'ffreep'; OperandText := St; end;
          if B = $E0 then begin Name := 'fnstsw'; OperandText := 'ax'; end;
          if Group = 5 then begin Name := 'fucomip'; OperandText := 'st(0), ' + St; end;
          if Group = 6 then begin Name := 'fcomip'; OperandText := 'st(0), ' + St; end;
        end;
    end;
  end;
  if Name = '' then Exit;
  Result := FinishDecodeOnly(Code, BaseAddress, Offset, RM.EndPos, Name, OperandText, 'x87', Info);
end;

function TryDecodeOnlyCET(const Code: TBytes; BaseAddress: NativeUInt; Offset: Integer; out Info: TNativeAsmDisasmInstruction): Boolean;
var
  Prefix: TDecodePrefix;
  Map: TOpcodeMap;
  RM: TDecodedRM;
  OpPos, Pos, Group, Bits: Integer;
  Name, Operands: string;
begin
  Result := False;
  Prefix := DecodePrefixes(Code, Offset);
  if Prefix.HasF0 or Prefix.HasF2 or (Prefix.LegacyCount > 2) or (Prefix.Next - Offset > 5) then Exit;
  if not MapOpcodeAt(Code, Prefix.Next, Map, OpPos) then Exit;
  Pos := OpPos + 1;
  Name := '';
  Operands := '';
  if (Map = om0F) and (Code[OpPos] = $01) and Prefix.HasF3 and not Prefix.Has66 and (Prefix.Rex = 0) and not Prefix.Has67 then
  begin
    if Pos >= Length(Code) then Exit;
    if Code[Pos] = $E8 then Name := 'setssbsy'
    else if Code[Pos] = $EA then Name := 'saveprevssp';
    if Name <> '' then Exit(FinishDecodeOnly(Code, BaseAddress, Offset, Pos + 1, Name, '', 'CET-SS', Info));
  end;
  if (Pos >= Length(Code)) or not ParseLegacyRM(Code, Pos, Prefix.Rex, RM) then Exit;
  RM.Address32 := Prefix.Has67;
  if RM.Address32 then RM.RipRelative := False;
  Group := (Code[Pos] shr 3) and 7;
  if Map = om0F then
  begin
    if Prefix.HasF3 and not Prefix.Has66 then
    begin
      if (Code[OpPos] = $1E) and (Group = 1) and RM.IsRegister then
      begin
        if (Prefix.Rex and $08) <> 0 then begin Name := 'rdsspq'; Bits := 64; end
        else begin Name := 'rdsspd'; Bits := 32; end;
        Operands := GpRegName(RM.RmField, Bits, Prefix.Rex <> 0);
      end
      else if Code[OpPos] = $AE then
      begin
        if (Group = 5) and RM.IsRegister then
        begin
          if (Prefix.Rex and $08) <> 0 then begin Name := 'incsspq'; Bits := 64; end
          else begin Name := 'incsspd'; Bits := 32; end;
          Operands := GpRegName(RM.RmField, Bits, Prefix.Rex <> 0);
        end
        else if (Group = 6) and not RM.IsRegister then
        begin Name := 'clrssbsy'; Operands := FormatMemoryEx(RM, 'qword ptr ', ''); end;
      end
      else if (Code[OpPos] = $01) and (Group = 5) and not RM.IsRegister then
      begin Name := 'rstorssp'; Operands := FormatMemoryEx(RM, 'qword ptr ', ''); end;
    end;
  end
  else if (Map = om0F38) and (not Prefix.HasF3) and (not RM.IsRegister) then
  begin
    if (Code[OpPos] = $F6) and not Prefix.Has66 then Name := 'wrss'
    else if (Code[OpPos] = $F5) and Prefix.Has66 then Name := 'wruss';
    if Name <> '' then
    begin
      Bits := 32;
      if (Prefix.Rex and $08) <> 0 then Bits := 64;
      if Name = 'wrss' then
      begin
        if Bits = 64 then Name := 'wrssq' else Name := 'wrssd';
      end
      else if Bits = 64 then Name := 'wrussq' else Name := 'wrussd';
      if Bits = 64 then Operands := FormatMemoryEx(RM, 'qword ptr ', '')
      else Operands := FormatMemoryEx(RM, 'dword ptr ', '');
      Operands := Operands + ', ' + GpRegName(RM.RegField, Bits, Prefix.Rex <> 0);
    end;
  end;
  if Name = '' then Exit;
  Result := FinishDecodeOnly(Code, BaseAddress, Offset, RM.EndPos, Name, Operands, 'CET-SS', Info);
end;

function ThreeDNowName(Selector: Byte): string;
begin
  case Selector of
    $0C: Result := 'pi2fw';
    $0D: Result := 'pi2fd';
    $1C: Result := 'pf2iw';
    $1D: Result := 'pf2id';
    $8A: Result := 'pfnacc';
    $8E: Result := 'pfpnacc';
    $90: Result := 'pfcmpge';
    $94: Result := 'pfmin';
    $96: Result := 'pfrcp';
    $97: Result := 'pfrsqrt';
    $9A: Result := 'pfsub';
    $9E: Result := 'pfadd';
    $A0: Result := 'pfcmpgt';
    $A4: Result := 'pfmax';
    $A6: Result := 'pfrcpit1';
    $A7: Result := 'pfrsqit1';
    $AA: Result := 'pfsubr';
    $AE: Result := 'pfacc';
    $B0: Result := 'pfcmpeq';
    $B4: Result := 'pfmul';
    $B6: Result := 'pfrcpit2';
    $B7: Result := 'pmulhrw';
    $BB: Result := 'pswapd';
    $BF: Result := 'pavgusb';
  else
    Result := '';
  end;
end;

function TryDecodeOnlyRTM64(const Code: TBytes; BaseAddress: NativeUInt; Offset: Integer; out Info: TNativeAsmDisasmInstruction): Boolean;
var
  Pos, Count: Integer;
  Operand66: Boolean;
  Delta: Int64;
  Target: NativeUInt;
  Name, OperandText: string;
begin
  Result := False;
  Pos := Offset;
  Operand66 := False;
  if (Pos < Length(Code)) and (Code[Pos] = $66) then
  begin
    Operand66 := True;
    Inc(Pos);
  end;
  if Pos + 1 >= Length(Code) then Exit;
  if (Code[Pos] = $C6) and (Code[Pos + 1] = $F8) and not Operand66 then
  begin
    if Pos + 2 >= Length(Code) then Exit;
    Name := 'xabort';
    OperandText := '$' + IntToHex(Code[Pos + 2], 2);
    Exit(FinishDecodeOnly(Code, BaseAddress, Offset, Pos + 3, Name, OperandText, 'RTM', Info));
  end;
  if (Code[Pos] <> $C7) or (Code[Pos + 1] <> $F8) then Exit;
  if Operand66 then Count := 2 else Count := 4;
  if not ReadSigned(Code, Pos + 2, Count, Delta) then Exit;
  Pos := Pos + 2 + Count;
  Target := NativeUInt(Int64(BaseAddress) + Pos + Delta);
  OperandText := '$' + IntToHex(UInt64(Target), 16);
  Result := FinishDecodeOnly(Code, BaseAddress, Offset, Pos, 'xbegin', OperandText, 'RTM', Info);
  if Result then
  begin
    Info.HasTarget := True;
    Info.TargetAddress := Target;
  end;
end;

function TryDecodeOnlyAMD(const Code: TBytes; BaseAddress: NativeUInt; Offset: Integer; out Info: TNativeAsmDisasmInstruction): Boolean;
var
  Prefix: TDecodePrefix;
  RM: TDecodedRM;
  Pos, Map, Op, ImmPos, LastReg: Integer;
  P2, P3: Byte;
  R, X, B: Boolean;
  EncV, Vvvv, W, L, PP: Integer;
  Name, Operands, Src, Dst, SizeName: string;
  Is3D, Four, VariableShift, ImmediateRotate, Frcz: Boolean;
begin
  Result := False;
  Prefix := DecodePrefixes(Code, Offset);
  if (Prefix.Next - Offset > 2) or Prefix.HasF0 or Prefix.Has66 or Prefix.HasF2 or Prefix.HasF3 then Exit;
  Pos := Prefix.Next;
  if Pos >= Length(Code) then Exit;
  if (Code[Pos] = $0F) and (Pos + 1 < Length(Code)) and (Prefix.Rex = 0) then
  begin
    if Code[Pos + 1] = $0E then
      Exit(FinishDecodeOnly(Code, BaseAddress, Offset, Pos + 2, 'femms', '', '3DNow', Info));
    if Code[Pos + 1] = $0D then
    begin
      if not ParseLegacyRM(Code, Pos + 2, 0, RM) or RM.IsRegister then Exit;
      RM.Address32 := Prefix.Has67;
      if RM.Address32 then RM.RipRelative := False;
      if RM.RegField in [0, 1, 2] then
      begin
        if RM.RegField = 0 then Name := 'prefetch' else if RM.RegField = 1 then Name := 'prefetchw' else Name := 'prefetchwt1';
        Exit(FinishDecodeOnly(Code, BaseAddress, Offset, RM.EndPos, Name, FormatMemoryEx(RM, 'byte ptr ', ''), '3DNow', Info));
      end;
    end;
  end;
  Is3D := (Code[Pos] = $0F) and (Pos + 1 < Length(Code)) and (Code[Pos + 1] = $0F);
  if Is3D then
  begin
    if not ParseLegacyRM(Code, Pos + 2, Prefix.Rex, RM) then Exit;
    RM.Address32 := Prefix.Has67;
    if RM.Address32 then RM.RipRelative := False;
    if (RM.RegField > 7) or (RM.IsRegister and (RM.RmField > 7)) or (RM.EndPos >= Length(Code)) then Exit;
    Name := ThreeDNowName(Code[RM.EndPos]);
    if Name = '' then Exit;
    Dst := 'mm' + IntToStr(RM.RegField);
    if RM.IsRegister then Src := 'mm' + IntToStr(RM.RmField)
    else Src := FormatMemoryEx(RM, 'qword ptr ', '');
    Exit(FinishDecodeOnly(Code, BaseAddress, Offset, RM.EndPos + 1, Name, Dst + ', ' + Src, '3DNow', Info));
  end;
  if (Code[Pos] <> $8F) or (Prefix.Rex <> 0) or (Pos + 4 >= Length(Code)) then Exit;
  P2 := Code[Pos + 1];
  P3 := Code[Pos + 2];
  Map := P2 and $1F;
  if not (Map in [8, 9, 10]) then Exit;
  R := (P2 and $80) = 0;
  X := (P2 and $40) = 0;
  B := (P2 and $20) = 0;
  EncV := (P3 shr 3) and $0F;
  Vvvv := (not EncV) and $0F;
  W := (P3 shr 7) and 1;
  L := (P3 shr 2) and 1;
  PP := P3 and 3;
  if (PP <> 0) or (W <> 0) or (L <> 0) then Exit;
  Op := Code[Pos + 3];
  Name := '';
  Four := False;
  VariableShift := False;
  ImmediateRotate := False;
  Frcz := False;
  if Map = 8 then
  begin
    case Op of
        $85: Name := 'vpmacssww';
        $86: Name := 'vpmacsswd';
        $87: Name := 'vpmacssdql';
        $8E: Name := 'vpmacssdd';
        $8F: Name := 'vpmacssdqh';
        $95: Name := 'vpmacsww';
        $96: Name := 'vpmacswd';
        $97: Name := 'vpmacsdql';
        $9E: Name := 'vpmacsdd';
        $9F: Name := 'vpmacsdqh';
        $A2: Name := 'vpcmov';
        $A3: Name := 'vpperm';
        $A6: Name := 'vpmadcsswd';
        $B6: Name := 'vpmadcswd';
      $C0: Name := 'vprotb';
      $C1: Name := 'vprotw';
      $C2: Name := 'vprotd';
      $C3: Name := 'vprotq';
    end;
    Four := (Op in [$85..$87, $8E, $8F, $95..$97, $9E, $9F, $A2, $A3, $A6, $B6]);
    ImmediateRotate := Op in [$C0..$C3];
  end
  else if Map = 9 then
  begin
    case Op of
        $80: Name := 'vfrczps';
        $81: Name := 'vfrczpd';
        $82: Name := 'vfrczss';
        $83: Name := 'vfrczsd';
        $90: Name := 'vprotb';
        $91: Name := 'vprotw';
        $92: Name := 'vprotd';
        $93: Name := 'vprotq';
        $94: Name := 'vpshlb';
        $95: Name := 'vpshlw';
        $96: Name := 'vpshld';
        $97: Name := 'vpshlq';
        $98: Name := 'vpshab';
        $99: Name := 'vpshaw';
        $9A: Name := 'vpshad';
        $9B: Name := 'vpshaq';
    end;
    if Name = '' then
      case Op of
        $C1: Name := 'vphaddbw';
        $C2: Name := 'vphaddbd';
        $C3: Name := 'vphaddbq';
        $C6: Name := 'vphaddwd';
        $C7: Name := 'vphaddwq';
        $CB: Name := 'vphadddq';
        $D1: Name := 'vphaddubw';
        $D2: Name := 'vphaddubd';
        $D3: Name := 'vphaddubq';
        $D6: Name := 'vphadduwd';
        $D7: Name := 'vphadduwq';
        $DB: Name := 'vphaddudq';
        $E1: Name := 'vphsubbw';
        $E2: Name := 'vphsubwd';
        $E3: Name := 'vphsubdq';
      end;
    Frcz := Op in [$80..$83];
    VariableShift := Op in [$90..$9B];
  end;
  if Name = '' then Exit;
  if not (Four or VariableShift) and (EncV <> 15) then Exit;
  if not ParseRMEx(Code, Pos + 4, R, X, B, False, RM) then Exit;
  RM.Address32 := Prefix.Has67;
  if RM.Address32 then RM.RipRelative := False;
  Dst := 'xmm' + IntToStr(RM.RegField);
  SizeName := 'xmmword ptr ';
  if Frcz then
  begin
    if Op = $82 then SizeName := 'dword ptr '
    else if Op = $83 then SizeName := 'qword ptr ';
  end;
  if RM.IsRegister then Src := 'xmm' + IntToStr(RM.RmField)
  else Src := FormatMemoryEx(RM, SizeName, '');
  Operands := Dst + ', ';
  if Four then
  begin
    ImmPos := RM.EndPos;
    if ImmPos >= Length(Code) then Exit;
    if (Code[ImmPos] and $0F) <> 0 then Exit;
    LastReg := Code[ImmPos] shr 4;
    Operands := Operands + 'xmm' + IntToStr(Vvvv) + ', ' + Src + ', xmm' + IntToStr(LastReg);
    Exit(FinishDecodeOnly(Code, BaseAddress, Offset, ImmPos + 1, Name, Operands, 'XOP', Info));
  end;
  if VariableShift then Operands := Operands + Src + ', xmm' + IntToStr(Vvvv)
  else Operands := Operands + Src;
  if ImmediateRotate then
  begin
    ImmPos := RM.EndPos;
    if ImmPos >= Length(Code) then Exit;
    Operands := Operands + ', $' + IntToHex(Code[ImmPos], 2);
    Exit(FinishDecodeOnly(Code, BaseAddress, Offset, ImmPos + 1, Name, Operands, 'XOP', Info));
  end;
  Result := FinishDecodeOnly(Code, BaseAddress, Offset, RM.EndPos, Name, Operands, 'XOP', Info);
end;

function FP16RoundingSuffix(LL: Byte; Rounding: Boolean): string;
begin
  if not Rounding then Exit('{sae}');
  case LL of
    0: Result := '{rn-sae}';
    1: Result := '{rd-sae}';
    2: Result := '{ru-sae}';
    3: Result := '{rz-sae}';
  else
    Result := '';
  end;
end;

function TryDecodeOnlyFP16Scalar(const Code: TBytes; BaseAddress: NativeUInt; Offset: Integer; out Info: TNativeAsmDisasmInstruction): Boolean;
var
  Prefix: TDecodePrefix;
  Evex: TEvexPrefix;
  RM: TDecodedRM;
  Name, Kind, OperandText, Dst, Src, MemName: string;
  Bits, RegIndex, RmIndex, Scale, RoundKind: Integer;
begin
  Result := False;
  Prefix := DecodePrefixes(Code, Offset);
  if (Prefix.Next - Offset > 1) or Prefix.Has66 or Prefix.HasF0 or Prefix.HasF2 or Prefix.HasF3 or (Prefix.Rex <> 0) then Exit;
  if not DecodeEvex(Code, Prefix.Next, Evex) or (Evex.Map <> 5) and (Evex.Map <> 6) then Exit;
  Name := '';
  Kind := '';
  if (Evex.Map = 5) and (Evex.PP = 0) and (Evex.W = 0) then
    case Code[Evex.OpcodePos] of
      $1D: begin Name := 'vcvtss2sh'; Kind := 'rvm32'; end;
      $2E: begin Name := 'vucomish'; Kind := 'compare'; end;
      $2F: begin Name := 'vcomish'; Kind := 'compare'; end;
    end;
  if (Evex.Map = 5) and (Evex.PP = 3) and (Evex.W = 1) and (Code[Evex.OpcodePos] = $5A) then
  begin Name := 'vcvtsd2sh'; Kind := 'rvm64'; end;
  if (Evex.Map = 5) and (Evex.PP = 2) then
    case Code[Evex.OpcodePos] of
      $10: if Evex.W = 0 then begin Name := 'vmovsh'; Kind := 'mov'; end;
      $11: if Evex.W = 0 then begin Name := 'vmovsh'; Kind := 'store'; end;
      $2A: begin Name := 'vcvtsi2sh'; Kind := 'fromgp'; end;
      $2C: begin Name := 'vcvttsh2si'; Kind := 'togp'; end;
      $2D: begin Name := 'vcvtsh2si'; Kind := 'togp'; end;
      $5A: if Evex.W = 0 then begin Name := 'vcvtsh2sd'; Kind := 'rvm16'; end;
      $78: begin Name := 'vcvttsh2usi'; Kind := 'togp'; end;
      $79: begin Name := 'vcvtsh2usi'; Kind := 'togp'; end;
      $7B: begin Name := 'vcvtusi2sh'; Kind := 'fromgp'; end;
    end;
  if (Evex.Map = 6) and (Evex.PP = 0) and (Evex.W = 0) and (Code[Evex.OpcodePos] = $13) then
  begin Name := 'vcvtsh2ss'; Kind := 'rvm16'; end;
  if Name = '' then Exit;
  RoundKind := 0;
  if (Kind = 'compare') or (Kind = 'rvm16') or ((Kind = 'togp') and (Copy(Name, 1, 5) = 'vcvtt')) then RoundKind := 1
  else if (Kind = 'rvm32') or (Kind = 'rvm64') or (Kind = 'fromgp') or (Kind = 'togp') then RoundKind := 2;
  if (Kind = 'togp') or (Kind = 'compare') or (Kind = 'store') then
  begin
    if (Evex.EncodedVvvv <> 15) or Evex.V4 or Evex.Zeroing then Exit;
  end;
  if (Kind = 'togp') or (Kind = 'compare') or (Kind = 'fromgp') then
  begin
    if Evex.MaskID <> 0 then Exit;
  end;
  if (Kind = 'store') and (Evex.MaskID = 0) and Evex.Zeroing then Exit;
  if (Kind <> 'store') and Evex.Zeroing and (Evex.MaskID = 0) then Exit;
  if not ParseRMEx(Code, Evex.OpcodePos + 1, Evex.R, Evex.X, Evex.B, False, RM) then Exit;
  if Evex.BBit and (not RM.IsRegister or (RoundKind = 0)) then Exit;
  if (Evex.LL <> 0) and not (Evex.BBit and RM.IsRegister and (RoundKind <> 0)) then Exit;
  RM.Address32 := Prefix.Has67;
  if RM.Address32 then RM.RipRelative := False;
  RegIndex := RM.RegField or (Ord(Evex.R4) shl 4);
  RmIndex := RM.RmField;
  if RM.IsRegister then RmIndex := RmIndex or (Ord(Evex.X) shl 4);
  Bits := 16;
  if Kind = 'rvm32' then Bits := 32
  else if Kind = 'rvm64' then Bits := 64
  else if (Kind = 'togp') or (Kind = 'fromgp') then
  begin
    if Evex.W = 1 then Bits := 64 else Bits := 32;
  end;
  if (Kind = 'togp') and (RegIndex > 15) then Exit;
  if (Kind = 'fromgp') and RM.IsRegister and (RmIndex > 15) then Exit;
  if (Kind = 'store') and RM.IsRegister then Exit;
  if (Kind = 'mov') and not RM.IsRegister and ((Evex.EncodedVvvv <> 15) or Evex.V4) then Exit;
  if (Kind <> 'rvm16') and (Kind <> 'rvm32') and (Kind <> 'rvm64') and (Kind <> 'fromgp') and (Kind <> 'mov') and (Evex.EncodedVvvv <> 15) then Exit;
  if (Kind = 'compare') and (Evex.W <> 0) then Exit;
  if (Kind = 'mov') and (Evex.W <> 0) then Exit;
  if (Kind = 'store') and (Evex.W <> 0) then Exit;
  if RM.ModValue = 1 then
  begin
    if Kind = 'togp' then Scale := 2 else Scale := Bits div 8;
    RM.Disp := RM.Disp * Scale;
  end;
  if Kind = 'togp' then
  begin
    Dst := GpRegName(RegIndex, Bits, True);
    if RM.IsRegister then Src := 'xmm' + IntToStr(RmIndex)
    else Src := FormatMemoryEx(RM, 'word ptr ', '');
    OperandText := Dst + ', ' + Src;
  end
  else if Kind = 'compare' then
  begin
    Dst := 'xmm' + IntToStr(RegIndex);
    if RM.IsRegister then Src := 'xmm' + IntToStr(RmIndex)
    else Src := FormatMemoryEx(RM, 'word ptr ', '');
    OperandText := Dst + ', ' + Src;
  end
  else if Kind = 'store' then
  begin
    OperandText := FormatMemoryEx(RM, 'word ptr ', '');
    if Evex.MaskID <> 0 then OperandText := OperandText + '{k' + IntToStr(Evex.MaskID) + '}';
    OperandText := OperandText + ', xmm' + IntToStr(RegIndex);
  end
  else
  begin
    Dst := 'xmm' + IntToStr(RegIndex);
    if Evex.MaskID <> 0 then
    begin
      Dst := Dst + '{k' + IntToStr(Evex.MaskID) + '}';
      if Evex.Zeroing then Dst := Dst + '{z}';
    end;
    if Kind = 'fromgp' then
    begin
      if RM.IsRegister then Src := GpRegName(RmIndex, Bits, True)
      else if Bits = 64 then Src := FormatMemoryEx(RM, 'qword ptr ', '')
      else Src := FormatMemoryEx(RM, 'dword ptr ', '');
      OperandText := Dst + ', xmm' + IntToStr(Evex.Vvvv) + ', ' + Src;
    end
    else
    begin
      if RM.IsRegister then Src := 'xmm' + IntToStr(RmIndex)
      else
      begin
        if Bits = 64 then MemName := 'qword ptr '
        else if Bits = 32 then MemName := 'dword ptr '
        else MemName := 'word ptr ';
        Src := FormatMemoryEx(RM, MemName, '');
      end;
      OperandText := Dst;
      if RM.IsRegister or (Kind <> 'mov') then OperandText := OperandText + ', xmm' + IntToStr(Evex.Vvvv);
      OperandText := OperandText + ', ' + Src;
    end;
  end;
  if Evex.BBit then OperandText := OperandText + FP16RoundingSuffix(Evex.LL, RoundKind = 2);
  Result := FinishDecodeOnly(Code, BaseAddress, Offset, RM.EndPos, Name, OperandText, 'AVX512FP16', Info);
end;

function TryDecodeOnlyFP16Convert(const Code: TBytes; BaseAddress: NativeUInt; Offset: Integer; out Info: TNativeAsmDisasmInstruction): Boolean;
var
  Prefix: TDecodePrefix;
  Evex: TEvexPrefix;
  RM: TDecodedRM;
  Name, Kind, Vec, Dst, Src, SourceName, OperandText, MemSize: string;
  Bits, SourceBits, Scale, ImmPos, ElemBits, RoundKind: Integer;
  MaskTarget, HasImm, HasSecond: Boolean;
begin
  Result := False;
  Prefix := DecodePrefixes(Code, Offset);
  if (Prefix.Next - Offset > 1) or Prefix.Has66 or Prefix.HasF0 or Prefix.HasF2 or Prefix.HasF3 or (Prefix.Rex <> 0) then Exit;
  if not DecodeEvex(Code, Prefix.Next, Evex) or not (Evex.Map in [3, 5]) then Exit;
  Name := '';
  if (Evex.Map = 3) and (Evex.PP = 0) and (Evex.W = 0) then
    case Code[Evex.OpcodePos] of
      $66: Name := 'vfpclassph';
      $67: Name := 'vfpclasssh';
      $C2: Name := 'vcmpph';
    end;
  if (Evex.Map = 3) and (Evex.PP = 2) and (Evex.W = 0) then
    case Code[Evex.OpcodePos] of
      $C2: Name := 'vcmpsh';
    end;
  if (Evex.Map = 5) and (Evex.PP = 0) and (Evex.W = 0) then
    case Code[Evex.OpcodePos] of
      $5A: Name := 'vcvtph2pd';
      $5B: Name := 'vcvtdq2ph';
      $78: Name := 'vcvttph2udq';
      $79: Name := 'vcvtph2udq';
      $7C: Name := 'vcvttph2uw';
      $7D: Name := 'vcvtph2uw';
    end;
  if (Evex.Map = 5) and (Evex.PP = 0) and (Evex.W = 1) then
    case Code[Evex.OpcodePos] of
      $5B: Name := 'vcvtqq2ph';
    end;
  if (Evex.Map = 5) and (Evex.PP = 1) and (Evex.W = 0) then
    case Code[Evex.OpcodePos] of
      $5B: Name := 'vcvtph2dq';
      $78: Name := 'vcvttph2uqq';
      $79: Name := 'vcvtph2uqq';
      $7A: Name := 'vcvttph2qq';
      $7B: Name := 'vcvtph2qq';
      $7C: Name := 'vcvttph2w';
      $7D: Name := 'vcvtph2w';
    end;
  if (Evex.Map = 5) and (Evex.PP = 1) and (Evex.W = 1) then
    case Code[Evex.OpcodePos] of
      $5A: Name := 'vcvtpd2ph';
    end;
  if (Evex.Map = 5) and (Evex.PP = 2) and (Evex.W = 0) then
    case Code[Evex.OpcodePos] of
      $5B: Name := 'vcvttph2dq';
      $7D: Name := 'vcvtw2ph';
    end;
  if (Evex.Map = 5) and (Evex.PP = 3) and (Evex.W = 0) then
    case Code[Evex.OpcodePos] of
      $7A: Name := 'vcvtudq2ph';
      $7D: Name := 'vcvtuw2ph';
    end;
  if (Evex.Map = 5) and (Evex.PP = 3) and (Evex.W = 1) then
    case Code[Evex.OpcodePos] of
      $7A: Name := 'vcvtuqq2ph';
    end;
  if Name = '' then Exit;
  RoundKind := 0;
  if (Name = 'vcmpph') or (Name = 'vcmpsh') or (Name = 'vcvtph2pd') or (Copy(Name, 1, 5) = 'vcvtt') then RoundKind := 1
  else if (Copy(Name, 1, 4) = 'vcvt') then RoundKind := 2;
  Kind := '';
  if (Name = 'vfpclassph') then Kind := 'class';
  if (Name = 'vfpclasssh') then Kind := 'class_s';
  if (Name = 'vcmpph') then Kind := 'compare';
  if (Name = 'vcmpsh') then Kind := 'compare_s';
  if (Name = 'vcvtdq2ph') or (Name = 'vcvtudq2ph') then Kind := 'from32';
  if (Name = 'vcvtqq2ph') or (Name = 'vcvtuqq2ph') or (Name = 'vcvtpd2ph') then Kind := 'from64';
  if (Name = 'vcvtph2w') or (Name = 'vcvtph2uw') or (Name = 'vcvttph2w') or (Name = 'vcvttph2uw') or (Name = 'vcvtw2ph') or (Name = 'vcvtuw2ph') then Kind := 'int16';
  if (Name = 'vcvtph2dq') or (Name = 'vcvtph2udq') or (Name = 'vcvttph2dq') or (Name = 'vcvttph2udq') then Kind := 'to32';
  if (Name = 'vcvtph2qq') or (Name = 'vcvtph2uqq') or (Name = 'vcvttph2qq') or (Name = 'vcvttph2uqq') or (Name = 'vcvtph2pd') then Kind := 'to64';
  MaskTarget := (Kind = 'compare') or (Kind = 'compare_s') or (Kind = 'class') or (Kind = 'class_s');
  HasImm := MaskTarget;
  HasSecond := (Kind = 'compare') or (Kind = 'compare_s');
  if (not HasSecond) and ((Evex.EncodedVvvv <> 15) or Evex.V4) then Exit;
  if Evex.Zeroing and ((Evex.MaskID = 0) or MaskTarget) then Exit;
  if not ParseRMEx(Code, Evex.OpcodePos + 1, Evex.R, Evex.X, Evex.B, False, RM) then Exit;
  RM.RegField := RM.RegField or (Ord(Evex.R4) shl 4);
  if RM.IsRegister then RM.RmField := RM.RmField or (Ord(Evex.X) shl 4);
  RM.Address32 := Prefix.Has67;
  if RM.Address32 then RM.RipRelative := False;
  if MaskTarget and (RM.RegField > 7) then Exit;
  if Evex.BBit and RM.IsRegister and (RoundKind = 0) then Exit;
  if Evex.BBit and (not RM.IsRegister) and ((Kind = 'compare_s') or (Kind = 'class_s')) then Exit;
  if ((Kind = 'class_s') or (Kind = 'compare_s')) and (Evex.LL <> 0) and not (Evex.BBit and RM.IsRegister and (RoundKind <> 0)) then Exit;
  if (Evex.LL > 2) and not (Evex.BBit and RM.IsRegister and (RoundKind <> 0)) then Exit;
  Bits := 128 shl Evex.LL;
  if Evex.BBit and RM.IsRegister and (Kind <> 'compare_s') then Bits := 512;
  SourceBits := Bits;
  ElemBits := 16;
  if (Kind = 'to32') then begin SourceBits := Bits div 2; ElemBits := 16; end
  else if (Kind = 'to64') then begin SourceBits := Bits div 4; ElemBits := 16; end
  else if (Kind = 'from32') then ElemBits := 32
  else if (Kind = 'from64') then ElemBits := 64;
  if (Kind = 'compare_s') or (Kind = 'class_s') then SourceBits := 16;
  if RM.ModValue = 1 then
  begin
    if Evex.BBit then Scale := ElemBits div 8
    else Scale := SourceBits div 8;
    RM.Disp := RM.Disp * Scale;
  end;
  case Bits of
    128: Vec := 'xmm';
    256: Vec := 'ymm';
  else
    Vec := 'zmm';
  end;
  Dst := Vec + IntToStr(RM.RegField);
  if (Kind = 'from32') then begin if Bits = 512 then Dst := 'ymm' + IntToStr(RM.RegField) else Dst := 'xmm' + IntToStr(RM.RegField); end;
  if Kind = 'from64' then Dst := 'xmm' + IntToStr(RM.RegField);
  if MaskTarget then Dst := 'k' + IntToStr(RM.RegField);
  if Evex.MaskID <> 0 then
  begin
    Dst := Dst + '{k' + IntToStr(Evex.MaskID) + '}';
    if Evex.Zeroing then Dst := Dst + '{z}';
  end;
  SourceName := Vec;
  if Kind = 'to32' then SourceName := 'xmm';
  if (Kind = 'to32') and (Bits = 512) then SourceName := 'ymm';
  if Kind = 'to64' then SourceName := 'xmm';
  if RM.IsRegister then Src := SourceName + IntToStr(RM.RmField)
  else
  begin
    if Evex.BBit then
      case ElemBits of
        16: MemSize := 'word ptr ';
        32: MemSize := 'dword ptr ';
      else
        MemSize := 'qword ptr ';
      end
    else if (Kind = 'compare_s') or (Kind = 'class_s') then MemSize := 'word ptr '
    else if SourceBits = 32 then MemSize := 'dword ptr '
    else if SourceBits = 64 then MemSize := 'qword ptr '
    else if SourceBits = 128 then MemSize := 'xmmword ptr '
    else if SourceBits = 256 then MemSize := 'ymmword ptr '
    else MemSize := 'zmmword ptr ';
    Src := FormatMemoryEx(RM, MemSize, '');
    if Evex.BBit then Src := Src + '{1to' + IntToStr(SourceBits div ElemBits) + '}';
  end;
  OperandText := Dst;
  if HasSecond then OperandText := OperandText + ', ' + Vec + IntToStr(Evex.Vvvv);
  OperandText := OperandText + ', ' + Src;
  if Evex.BBit and RM.IsRegister then OperandText := OperandText + FP16RoundingSuffix(Evex.LL, RoundKind = 2);
  ImmPos := RM.EndPos;
  if HasImm then
  begin
    if ImmPos >= Length(Code) then Exit;
    OperandText := OperandText + ', $' + IntToHex(Code[ImmPos], 2);
    Inc(ImmPos);
  end;
  Result := FinishDecodeOnly(Code, BaseAddress, Offset, ImmPos, Name, OperandText, 'AVX512FP16', Info);
end;

function TryDecodeOnlyFP16(const Code: TBytes; BaseAddress: NativeUInt; Offset: Integer; out Info: TNativeAsmDisasmInstruction): Boolean;
var
  Prefix: TDecodePrefix;
  Evex: TEvexPrefix;
  RM: TDecodedRM;
  Name, Vec, Dst, Src, SourceName, OperandText, MemSize: string;
  Bits, Scale, ImmPos, RoundKind: Integer;
  Scalar, Unary, HasImm, Narrow, Wide: Boolean;
begin
  Result := False;
  Prefix := DecodePrefixes(Code, Offset);
  if (Prefix.Next - Offset > 1) or Prefix.Has66 or Prefix.HasF0 or Prefix.HasF2 or Prefix.HasF3 or (Prefix.Rex <> 0) then Exit;
  if not DecodeEvex(Code, Prefix.Next, Evex) or not (Evex.Map in [3, 5, 6]) then Exit;
  if Evex.W <> 0 then Exit;
  Name := '';
  if (Evex.Map = 3) and (Evex.PP = 0) then
    case Code[Evex.OpcodePos] of
      $08: Name := 'vrndscaleph';
      $0A: Name := 'vrndscalesh';
      $26: Name := 'vgetmantph';
      $27: Name := 'vgetmantsh';
      $56: Name := 'vreduceph';
      $57: Name := 'vreducesh';
    end;
  if (Evex.Map = 5) and (Evex.PP = 0) then
    case Code[Evex.OpcodePos] of
      $51: Name := 'vsqrtph';
      $58: Name := 'vaddph';
      $59: Name := 'vmulph';
      $5C: Name := 'vsubph';
      $5D: Name := 'vminph';
      $5E: Name := 'vdivph';
      $5F: Name := 'vmaxph';
    end;
  if (Evex.Map = 5) and (Evex.PP = 1) then
    case Code[Evex.OpcodePos] of
      $1D: Name := 'vcvtps2phx';
    end;
  if (Evex.Map = 5) and (Evex.PP = 2) then
    case Code[Evex.OpcodePos] of
      $51: Name := 'vsqrtsh';
      $58: Name := 'vaddsh';
      $59: Name := 'vmulsh';
      $5C: Name := 'vsubsh';
      $5D: Name := 'vminsh';
      $5E: Name := 'vdivsh';
      $5F: Name := 'vmaxsh';
    end;
  if (Evex.Map = 6) and (Evex.PP = 1) then
    case Code[Evex.OpcodePos] of
      $13: Name := 'vcvtph2psx';
      $2C: Name := 'vscalefph';
      $2D: Name := 'vscalefsh';
      $42: Name := 'vgetexpph';
      $43: Name := 'vgetexpsh';
      $4C: Name := 'vrcpph';
      $4D: Name := 'vrcpsh';
      $4E: Name := 'vrsqrtph';
      $4F: Name := 'vrsqrtsh';
      $96: Name := 'vfmaddsub132ph';
      $97: Name := 'vfmsubadd132ph';
      $98: Name := 'vfmadd132ph';
      $99: Name := 'vfmadd132sh';
      $9A: Name := 'vfmsub132ph';
      $9B: Name := 'vfmsub132sh';
      $9C: Name := 'vfnmadd132ph';
      $9D: Name := 'vfnmadd132sh';
      $9E: Name := 'vfnmsub132ph';
      $9F: Name := 'vfnmsub132sh';
      $A6: Name := 'vfmaddsub213ph';
      $A7: Name := 'vfmsubadd213ph';
      $A8: Name := 'vfmadd213ph';
      $A9: Name := 'vfmadd213sh';
      $AA: Name := 'vfmsub213ph';
      $AB: Name := 'vfmsub213sh';
      $AC: Name := 'vfnmadd213ph';
      $AD: Name := 'vfnmadd213sh';
      $AE: Name := 'vfnmsub213ph';
      $AF: Name := 'vfnmsub213sh';
      $B6: Name := 'vfmaddsub231ph';
      $B7: Name := 'vfmsubadd231ph';
      $B8: Name := 'vfmadd231ph';
      $B9: Name := 'vfmadd231sh';
      $BA: Name := 'vfmsub231ph';
      $BB: Name := 'vfmsub231sh';
      $BC: Name := 'vfnmadd231ph';
      $BD: Name := 'vfnmadd231sh';
      $BE: Name := 'vfnmsub231ph';
      $BF: Name := 'vfnmsub231sh';
    end;
  if Name = '' then Exit;
  RoundKind := 0;
  if (Name = 'vcvtph2psx') or (Name = 'vminph') or (Name = 'vmaxph') or (Name = 'vminsh') or (Name = 'vmaxsh') or (Copy(Name, 1, 8) = 'vgetmant') or (Copy(Name, 1, 9) = 'vrndscale') or (Copy(Name, 1, 7) = 'vreduce') or (Copy(Name, 1, 7) = 'vgetexp') then RoundKind := 1
  else if (Name = 'vcvtps2phx') or (Name = 'vsqrtph') or (Name = 'vsqrtsh') or (Name = 'vaddph') or (Name = 'vaddsh') or (Name = 'vsubph') or (Name = 'vsubsh') or (Name = 'vmulph') or (Name = 'vmulsh') or (Name = 'vdivph') or (Name = 'vdivsh') or (Name = 'vscalefph') or (Name = 'vscalefsh') or (Copy(Name, 1, 4) = 'vfma') or (Copy(Name, 1, 4) = 'vfms') or (Copy(Name, 1, 4) = 'vfnm') then RoundKind := 2;
  Scalar := False;
  Unary := False;
  HasImm := False;
  Narrow := False;
  Wide := False;
  if (Name = 'vcvtph2psx') then Wide := True
  else if (Name = 'vcvtps2phx') then begin Narrow := True; Unary := True; end
  else
  begin
    Scalar := (Copy(Name, Length(Name) - 1, 2) = 'sh');
    HasImm := (Copy(Name, 1, 8) = 'vgetmant') or (Copy(Name, 1, 9) = 'vrndscale') or (Copy(Name, 1, 7) = 'vreduce');
    Unary := (Name = 'vsqrtph') or (Name = 'vrcpph') or (Name = 'vrsqrtph') or (Name = 'vgetexpph') or ((not Scalar) and HasImm);
  end;
  if (Unary or Wide) and ((Evex.EncodedVvvv <> 15) or Evex.V4) then Exit;
  if Evex.Zeroing and (Evex.MaskID = 0) then Exit;
  if not ParseRMEx(Code, Evex.OpcodePos + 1, Evex.R, Evex.X, Evex.B, False, RM) then Exit;
  RM.RegField := RM.RegField or (Ord(Evex.R4) shl 4);
  if RM.IsRegister then RM.RmField := RM.RmField or (Ord(Evex.X) shl 4);
  RM.Address32 := Prefix.Has67;
  if RM.Address32 then RM.RipRelative := False;
  if Evex.BBit and RM.IsRegister and (RoundKind = 0) then Exit;
  if Evex.BBit and Scalar and not RM.IsRegister then Exit;
  if Scalar and (Evex.LL <> 0) and not (Evex.BBit and RM.IsRegister and (RoundKind <> 0)) then Exit;
  if (Evex.LL > 2) and not (Evex.BBit and RM.IsRegister and (RoundKind <> 0)) then Exit;
  Bits := 128 shl Evex.LL;
  if Evex.BBit and RM.IsRegister and not Scalar then Bits := 512;
  if RM.ModValue = 1 then
  begin
    if Scalar then Scale := 2
    else if Evex.BBit then
    begin
      Scale := 2;
      if Narrow then Scale := 4;
    end
    else if Wide then Scale := Bits div 16
    else Scale := Bits div 8;
    RM.Disp := RM.Disp * Scale;
  end;
  case Bits of
    128: Vec := 'xmm';
    256: Vec := 'ymm';
  else
    Vec := 'zmm';
  end;
  if Scalar then Vec := 'xmm';
  Dst := Vec + IntToStr(RM.RegField);
  if Narrow then
  begin
    if Bits = 512 then Dst := 'ymm' + IntToStr(RM.RegField)
    else Dst := 'xmm' + IntToStr(RM.RegField);
  end;
  if Evex.MaskID <> 0 then
  begin
    Dst := Dst + '{k' + IntToStr(Evex.MaskID) + '}';
    if Evex.Zeroing then Dst := Dst + '{z}';
  end;
  SourceName := Vec;
  if Wide then
  begin
    if Bits = 512 then SourceName := 'ymm' else SourceName := 'xmm';
  end;
  if RM.IsRegister then Src := SourceName + IntToStr(RM.RmField)
  else
  begin
    if Scalar or Evex.BBit then
    begin
      MemSize := 'word ptr ';
      if Narrow and Evex.BBit then MemSize := 'dword ptr ';
    end
    else if Wide then
      case Evex.LL of
        0: MemSize := 'qword ptr ';
        1: MemSize := 'xmmword ptr ';
      else
        MemSize := 'ymmword ptr ';
      end
    else
      case Evex.LL of
        0: MemSize := 'xmmword ptr ';
        1: MemSize := 'ymmword ptr ';
      else
        MemSize := 'zmmword ptr ';
      end;
    Src := FormatMemoryEx(RM, MemSize, '');
    if Evex.BBit then
    begin
      if Narrow then Src := Src + '{1to' + IntToStr(Bits div 32) + '}'
      else Src := Src + '{1to' + IntToStr(Bits div 16) + '}';
    end;
  end;
  OperandText := Dst;
  if not (Unary or Wide) then OperandText := OperandText + ', ' + Vec + IntToStr(Evex.Vvvv);
  OperandText := OperandText + ', ' + Src;
  if Evex.BBit and RM.IsRegister then OperandText := OperandText + FP16RoundingSuffix(Evex.LL, RoundKind = 2);
  ImmPos := RM.EndPos;
  if HasImm then
  begin
    if ImmPos >= Length(Code) then Exit;
    OperandText := OperandText + ', $' + IntToHex(Code[ImmPos], 2);
    Inc(ImmPos);
  end;
  Result := FinishDecodeOnly(Code, BaseAddress, Offset, ImmPos, Name, OperandText, 'AVX512FP16', Info);
end;

function TryDecodeOnlyAMXRow(const Code: TBytes; BaseAddress: NativeUInt; Offset: Integer; out Info: TNativeAsmDisasmInstruction): Boolean;
var
  Prefix: TDecodePrefix;
  Evex: TEvexPrefix;
  RM: TDecodedRM;
  Op, EndPos: Integer;
  Name, OperandText, ThirdOperand: string;
  HasImmediate: Boolean;
begin
  Result := False;
  Prefix := DecodePrefixes(Code, Offset);
  if Prefix.Has66 or Prefix.HasF0 or Prefix.HasF2 or Prefix.HasF3 or (Prefix.Rex <> 0) or (Prefix.Next - Offset > 1) then Exit;
  if not DecodeEvex(Code, Prefix.Next, Evex) then Exit;
  if (Evex.Map <> 2) and (Evex.Map <> 3) then Exit;
  if (Evex.W <> 0) or (Evex.LL <> 2) or Evex.BBit or Evex.Zeroing or (Evex.MaskID <> 0) or Evex.V4 then Exit;
  Op := Code[Evex.OpcodePos];
  Name := '';
  HasImmediate := Evex.Map = 3;
  if Evex.Map = 2 then
  begin
    case Op of
      $4A:
        case Evex.PP of
          1: Name := 'tilemovrow';
          2: Name := 'tcvtrowd2ps';
        end;
      $6D:
        case Evex.PP of
          0: Name := 'tcvtrowps2phh';
          1: Name := 'tcvtrowps2phl';
          2: Name := 'tcvtrowps2bf16l';
          3: Name := 'tcvtrowps2bf16h';
        end;
    end;
  end
  else
  begin
    case Op of
      $07:
        case Evex.PP of
          0: Name := 'tcvtrowps2phh';
          1: Name := 'tilemovrow';
          2: Name := 'tcvtrowd2ps';
          3: Name := 'tcvtrowps2bf16h';
        end;
      $77:
        case Evex.PP of
          2: Name := 'tcvtrowps2bf16l';
          3: Name := 'tcvtrowps2phl';
        end;
    end;
  end;
  if Name = '' then Exit;
  if not ParseRMEx(Code, Evex.OpcodePos + 1, Evex.R, Evex.X, Evex.B, False, RM) then Exit;
  if not RM.IsRegister or (RM.RmField > 7) or Evex.X then Exit;
  RM.RegField := RM.RegField or (Ord(Evex.R4) shl 4);
  EndPos := RM.EndPos;
  if HasImmediate then
  begin
    if (Evex.EncodedVvvv <> 15) or (EndPos >= Length(Code)) then Exit;
    ThirdOperand := '$' + IntToHex(Code[EndPos], 2);
    Inc(EndPos);
  end
  else ThirdOperand := GpRegName(Evex.Vvvv, 32, True);
  OperandText := 'zmm' + IntToStr(RM.RegField) + ', tmm' + IntToStr(RM.RmField) + ', ' + ThirdOperand;
  Result := FinishDecodeOnly(Code, BaseAddress, Offset, EndPos, Name, OperandText, 'AMX-AVX512', Info);
end;

function TryDecodeOnlyNeural(const Code: TBytes; BaseAddress: NativeUInt; Offset: Integer; out Info: TNativeAsmDisasmInstruction): Boolean;
var
  Prefix: TDecodePrefix;
  Evex: TEvexPrefix;
  Vex: TVexPrefix;
  RM: TDecodedRM;
  Op, VecBits, ElemBits, Scale: Integer;
  Name, Ext, Vec, Dst, Src, OperandText, MemSize: string;
  Unary, Bf16Narrow, MaskTarget, HasBroadcast: Boolean;
begin
  Result := False;
  Prefix := DecodePrefixes(Code, Offset);
  if (Prefix.Next - Offset > 1) or Prefix.Has66 or Prefix.HasF0 or Prefix.HasF2 or Prefix.HasF3 or (Prefix.Rex <> 0) then Exit;
  if DecodeEvex(Code, Prefix.Next, Evex) then
  begin
    if Evex.Map <> 2 then Exit;
    if Evex.LL > 2 then Exit;
    Op := Code[Evex.OpcodePos];
    Name := '';
    Ext := '';
    Unary := False;
    Bf16Narrow := False;
    MaskTarget := False;
    ElemBits := 0;
    HasBroadcast := True;
    if (Evex.PP = 1) and (Evex.W = 0) then
      case Op of
        $50: begin Name := 'vpdpbusd'; Ext := 'AVX512VNNI'; ElemBits := 32; end;
        $51: begin Name := 'vpdpbusds'; Ext := 'AVX512VNNI'; ElemBits := 32; end;
        $52: begin Name := 'vpdpwssd'; Ext := 'AVX512VNNI'; ElemBits := 32; end;
        $53: begin Name := 'vpdpwssds'; Ext := 'AVX512VNNI'; ElemBits := 32; end;
        $8F: begin Name := 'vpshufbitqmb'; Ext := 'AVX512BITALG'; MaskTarget := True; HasBroadcast := False; end;
        $54: begin Name := 'vpopcntb'; Ext := 'AVX512BITALG'; Unary := True; HasBroadcast := False; end;
        $55: begin Name := 'vpopcntd'; Ext := 'AVX512VPOPCNTDQ'; Unary := True; ElemBits := 32; end;
        $44: begin Name := 'vplzcntd'; Ext := 'AVX512CD'; Unary := True; ElemBits := 32; end;
      end;
    if (Evex.PP = 1) and (Evex.W = 1) then
      case Op of
        $54: begin Name := 'vpopcntw'; Ext := 'AVX512BITALG'; Unary := True; HasBroadcast := False; end;
        $55: begin Name := 'vpopcntq'; Ext := 'AVX512VPOPCNTDQ'; Unary := True; ElemBits := 64; end;
        $44: begin Name := 'vplzcntq'; Ext := 'AVX512CD'; Unary := True; ElemBits := 64; end;
        $B4: begin Name := 'vpmadd52luq'; Ext := 'AVX512IFMA'; ElemBits := 64; end;
        $B5: begin Name := 'vpmadd52huq'; Ext := 'AVX512IFMA'; ElemBits := 64; end;
        $83: begin Name := 'vpmultishiftqb'; Ext := 'AVX512VBMI'; ElemBits := 64; end;
      end;
    if (Evex.PP = 2) and (Evex.W = 0) and (Op = $52) then
    begin Name := 'vdpbf16ps'; Ext := 'AVX512BF16'; ElemBits := 32; end;
    if (Evex.PP = 3) and (Evex.W = 0) and (Op = $72) then
    begin Name := 'vcvtne2ps2bf16'; Ext := 'AVX512BF16'; ElemBits := 32; end;
    if (Evex.PP = 2) and (Evex.W = 0) and (Op = $72) then
    begin Name := 'vcvtneps2bf16'; Ext := 'AVX512BF16'; ElemBits := 32; Unary := True; Bf16Narrow := True; end;
    if Name = '' then Exit;
    VecBits := 128 shl Evex.LL;
    if Unary and ((Evex.EncodedVvvv <> 15) or Evex.V4) then Exit;
    if MaskTarget and Evex.Zeroing then Exit;
    if Evex.Zeroing and (Evex.MaskID = 0) then Exit;
    if not ParseRMEx(Code, Evex.OpcodePos + 1, Evex.R, Evex.X, Evex.B, False, RM) then Exit;
    RM.RegField := RM.RegField or (Ord(Evex.R4) shl 4);
    if RM.IsRegister then RM.RmField := RM.RmField or (Ord(Evex.X) shl 4);
    RM.Address32 := Prefix.Has67;
    if RM.Address32 then RM.RipRelative := False;
    if MaskTarget and (RM.RegField > 7) then Exit;
    if Evex.BBit and (RM.IsRegister or not HasBroadcast) then Exit;
    if RM.ModValue = 1 then
    begin
      Scale := VecBits div 8;
      if Evex.BBit then Scale := ElemBits div 8;
      RM.Disp := RM.Disp * Scale;
    end;
    case Evex.LL of
      0: Vec := 'xmm';
      1: Vec := 'ymm';
    else
      Vec := 'zmm';
    end;
    Dst := Vec + IntToStr(RM.RegField);
    if MaskTarget then Dst := 'k' + IntToStr(RM.RegField);
    if Bf16Narrow then
    begin
      if VecBits = 512 then Dst := 'ymm' + IntToStr(RM.RegField)
      else Dst := 'xmm' + IntToStr(RM.RegField);
    end;
    if Evex.MaskID <> 0 then
    begin
      Dst := Dst + '{k' + IntToStr(Evex.MaskID) + '}';
      if Evex.Zeroing then Dst := Dst + '{z}';
    end;
    if RM.IsRegister then Src := Vec + IntToStr(RM.RmField)
    else
    begin
      case Evex.LL of
        0: MemSize := 'xmmword ptr ';
        1: MemSize := 'ymmword ptr ';
      else
        MemSize := 'zmmword ptr ';
      end;
      if Evex.BBit then
      begin
        if ElemBits = 32 then MemSize := 'dword ptr '
        else MemSize := 'qword ptr ';
      end;
      Src := FormatMemoryEx(RM, MemSize, '');
      if Evex.BBit then Src := Src + '{1to' + IntToStr(VecBits div ElemBits) + '}';
    end;
    OperandText := Dst;
    if not Unary then OperandText := OperandText + ', ' + Vec + IntToStr(Evex.Vvvv);
    OperandText := OperandText + ', ' + Src;
    Exit(FinishDecodeOnly(Code, BaseAddress, Offset, RM.EndPos, Name, OperandText, Ext, Info));
  end;
  if not DecodeVex(Code, Prefix.Next, Vex) or (Vex.Map <> 2) or (Vex.PP <> 1) or (Vex.W <> 0) then Exit;
  case Code[Vex.OpcodePos] of
    $50: Name := 'vpdpbusd';
    $51: Name := 'vpdpbusds';
    $52: Name := 'vpdpwssd';
    $53: Name := 'vpdpwssds';
  else Exit;
  end;
  if not ParseRMEx(Code, Vex.OpcodePos + 1, Vex.R, Vex.X, Vex.B, False, RM) then Exit;
  RM.Address32 := Prefix.Has67;
  if RM.Address32 then RM.RipRelative := False;
  if Vex.L = 0 then begin Vec := 'xmm'; MemSize := 'xmmword ptr '; end
  else begin Vec := 'ymm'; MemSize := 'ymmword ptr '; end;
  if RM.IsRegister then Src := Vec + IntToStr(RM.RmField)
  else Src := FormatMemoryEx(RM, MemSize, '');
  OperandText := Vec + IntToStr(RM.RegField) + ', ' + Vec + IntToStr(Vex.Vvvv) + ', ' + Src;
  Result := FinishDecodeOnly(Code, BaseAddress, Offset, RM.EndPos, Name, OperandText, 'AVXVNNI', Info);
end;

function TryDecodeOnly(const Code: TBytes; BaseAddress: NativeUInt; Offset: Integer; out Info: TNativeAsmDisasmInstruction): Boolean;
var Prefix: TDecodePrefix; OpPos, Group, Bits: Integer; Map: TOpcodeMap; RM: TDecodedRM; Name, OperandText, Extension: string;
begin
  Result := TryDecodeOnlyFP16Scalar(Code, BaseAddress, Offset, Info);
  if Result then Exit;
  Result := TryDecodeOnlyFP16Convert(Code, BaseAddress, Offset, Info);
  if Result then Exit;
  Result := TryDecodeOnlyFP16(Code, BaseAddress, Offset, Info);
  if Result then Exit;
  Result := TryDecodeOnlyAMXRow(Code, BaseAddress, Offset, Info);
  if Result then Exit;
  Result := TryDecodeOnlyNeural(Code, BaseAddress, Offset, Info);
  if Result then Exit;
  Result := TryDecodeOnlyRTM64(Code, BaseAddress, Offset, Info);
  if Result then Exit;
  Result := TryDecodeOnlyAMD(Code, BaseAddress, Offset, Info);
  if Result then Exit;
  Result := TryDecodeOnlyCET(Code, BaseAddress, Offset, Info);
  if Result then Exit;
  Result := TryDecodeOnlyX87(Code, BaseAddress, Offset, Info);
  if Result then Exit;
  Result := TryDecodeOnlyVex(Code, BaseAddress, Offset, Info);
  if Result then Exit;
  Result := TryDecodeOnlyExtended(Code, BaseAddress, Offset, Info);
  if Result then Exit;
  Prefix := DecodePrefixes(Code, Offset);
  if (Prefix.Next - Offset > 10) or Prefix.HasF0 then Exit;
  if not MapOpcodeAt(Code, Prefix.Next, Map, OpPos) or (OpPos + 1 >= Length(Code)) then Exit;
  if not ParseLegacyRM(Code, OpPos + 1, Prefix.Rex, RM) then Exit;
  RM.Address32 := Prefix.Has67;
  if RM.Address32 then RM.RipRelative := False;
  Group := (Code[OpPos + 1] shr 3) and 7;
  Name := '';
  Extension := '';
  case Map of
    om0F:
      case Code[OpPos] of
        $AE:
          begin
            if (Group <> 6) or (not RM.IsRegister) then Exit;
            if Prefix.Has66 and not (Prefix.HasF2 or Prefix.HasF3) then Name := 'tpause'
            else if Prefix.HasF2 and not (Prefix.Has66 or Prefix.HasF3) then Name := 'umwait'
            else if Prefix.HasF3 and not (Prefix.Has66 or Prefix.HasF2) then Name := 'umonitor';
            Extension := 'WAITPKG';
          end;
        $1C:
          if (not RM.IsRegister) and not (Prefix.Has66 or Prefix.HasF2 or Prefix.HasF3) and (Group = 0) then
          begin
            Name := 'cldemote';
            Extension := 'CLDEMOTE';
          end;
        $18:
          if (not RM.IsRegister) and not (Prefix.Has66 or Prefix.HasF2 or Prefix.HasF3) then
          begin
            case Group of
              4: begin Name := 'prefetchrst2'; Extension := 'PREFETCHRST2'; end;
              6: begin Name := 'prefetchit1'; Extension := 'PREFETCHI'; end;
              7: begin Name := 'prefetchit0'; Extension := 'PREFETCHI'; end;
            end;
          end;
      end;
    om0F38:
      case Code[OpPos] of
        $F9:
          if (not RM.IsRegister) and not (Prefix.Has66 or Prefix.HasF2 or Prefix.HasF3) then
          begin
            Name := 'movdiri';
            Extension := 'MOVDIRI';
          end;
        $F8:
          if not RM.IsRegister then
          begin
            if Prefix.Has66 and not (Prefix.HasF2 or Prefix.HasF3) then
            begin
              Name := 'movdir64b';
              Extension := 'MOVDIR64B';
            end
            else if Prefix.HasF2 and not (Prefix.Has66 or Prefix.HasF3) then
            begin
              Name := 'enqcmd';
              Extension := 'ENQCMD';
            end
            else if Prefix.HasF3 and not (Prefix.Has66 or Prefix.HasF2) then
            begin
              Name := 'enqcmds';
              Extension := 'ENQCMD';
            end;
          end;
      end;
  end;
  if (Name = '') or (RM.EndPos - Offset > 15) then Exit;
  if RM.IsRegister then
  begin
    Bits := 32;
    if (Name = 'umonitor') and not Prefix.Has67 then Bits := 64;
    OperandText := GpRegName(RM.RmField, Bits, Prefix.Rex <> 0);
  end
  else if Name = 'movdiri' then
  begin
    Bits := 32;
    if (Prefix.Rex and $08) <> 0 then Bits := 64;
    if Bits = 64 then OperandText := FormatMemoryEx(RM, 'qword ptr ', '')
    else OperandText := FormatMemoryEx(RM, 'dword ptr ', '');
    OperandText := OperandText + ', ' + GpRegName(RM.RegField, Bits, True);
  end
  else if (Name = 'movdir64b') or (Name = 'enqcmd') or (Name = 'enqcmds') then
  begin
    if Prefix.Has67 then Bits := 32 else Bits := 64;
    OperandText := GpRegName(RM.RegField, Bits, True) + ', ' + FormatMemoryEx(RM, 'zmmword ptr ', '');
  end
  else OperandText := FormatMemoryEx(RM, 'byte ptr ', '');
  Info := Default(TNativeAsmDisasmInstruction);
  Info.Address := BaseAddress + NativeUInt(Offset);
  Info.Offset := Offset;
  Info.Size := RM.EndPos - Offset;
  Info.FormIndex := -1;
  Info.IsData := False;
  Info.Database := ddbDecodeOnly;
  Info.Mnemonic := Name;
  Info.OperandText := OperandText;
  Info.Text := Name + ' ' + OperandText;
  Info.Extension := Extension;
  Info.SourceEncoding := 'decode-only';
  SetLength(Info.Bytes, Info.Size);
  Move(Code[Offset], Info.Bytes[0], Info.Size);
  Result := True;
end;

procedure SetDataFallback(const Code: TBytes; BaseAddress: NativeUInt; Offset: Integer; out Info: TNativeAsmDisasmInstruction);
begin
  Info := Default(TNativeAsmDisasmInstruction);
  Info.Address := BaseAddress + NativeUInt(Offset);
  Info.Offset := Offset;
  Info.Size := 1;
  Info.Mnemonic := 'db';
  Info.Text := 'db $' + IntToHex(Code[Offset], 2);
  Info.FormIndex := -1;
  Info.IsData := True;
  Info.Database := ddbData;
  SetLength(Info.Bytes, 1);
  Info.Bytes[0] := Code[Offset];
end;

function StructuredRegister(Kind: TNativeAsmDisasmRegisterKind; Index, WidthBits: Integer): TNativeAsmDisasmOperand;
begin
  Result := Default(TNativeAsmDisasmOperand);
  Result.Kind := dokRegister;
  Result.RegisterValue.Kind := Kind;
  Result.RegisterValue.Index := Index;
  Result.RegisterValue.WidthBits := WidthBits;
  Result.WidthBits := WidthBits;
end;

function StructuredImmediate(const Code: TBytes; Pos, Count: Integer; Signed: Boolean): TNativeAsmDisasmOperand;
var U: UInt64; V: Int64;
begin
  Result := Default(TNativeAsmDisasmOperand);
  if (Count <= 0) or not ReadUnsigned(Code, Pos, Count, U) then Exit;
  Result.Kind := dokImmediate;
  Result.WidthBits := Count * 8;
  Result.Immediate := U;
  Result.ImmediateIsSigned := Signed;
  if Signed and ReadSigned(Code, Pos, Count, V) then Result.SignedImmediate := V;
end;

function StructuredMemory(const RM: TDecodedRM; WidthBits: Integer; IndexKind: TNativeAsmDisasmRegisterKind = drkGp; IndexBits: Integer = 0): TNativeAsmDisasmOperand;
var Bits: Integer;
begin
  Result := Default(TNativeAsmDisasmOperand);
  Result.Kind := dokMemory;
  Result.WidthBits := WidthBits;
  Result.Memory.WidthBits := WidthBits;
  if RM.Address16 then Bits := 16 else if RM.Address32 then Bits := 32 else Bits := 64;
  Result.Memory.AddressBits := Bits;
  Result.Memory.Segment := RM.Segment;
  Result.Memory.RipRelative := RM.RipRelative;
  Result.Memory.HasBase := RM.HasBase;
  if RM.HasBase then
  begin
    Result.Memory.Base.Kind := drkGp;
    Result.Memory.Base.Index := RM.BaseReg;
    Result.Memory.Base.WidthBits := Bits;
  end;
  Result.Memory.HasIndex := RM.HasIndex;
  if RM.HasIndex then
  begin
    Result.Memory.Index.Kind := IndexKind;
    Result.Memory.Index.Index := RM.IndexReg;
    if IndexBits = 0 then Result.Memory.Index.WidthBits := Bits else Result.Memory.Index.WidthBits := IndexBits;
    Result.Memory.Vsib := IndexKind <> drkGp;
  end;
  Result.Memory.Scale := RM.Scale;
  Result.Memory.Displacement := RM.Disp;
end;

function StructuredVectorKind(Bits: Integer): TNativeAsmDisasmRegisterKind;
begin
  case Bits of
    128: Result := drkXmm;
    256: Result := drkYmm;
    512: Result := drkZmm;
  else
    Result := drkNone;
  end;
end;

function StructuredEvexOperand(const Code: TBytes; const C: TDecodeCandidate; const D: TEvexDbForm): TArray<TNativeAsmDisasmOperand>;
var Src, Dest, Vvvv: TNativeAsmDisasmOperand; Bits, MemBits, IndexBits: Integer; IndexKind: TNativeAsmDisasmRegisterKind;
begin
  SetLength(Result, 0);
  Bits := EvexLengthBits(D.VectorLength);
  MemBits := EvexMemoryBits(D.RmSize);
  Dest := StructuredRegister(StructuredVectorKind(EvexLengthBits(D.RegisterLength)), C.RM.RegField, EvexLengthBits(D.RegisterLength));
  Vvvv := StructuredRegister(StructuredVectorKind(Bits), C.Evex.Vvvv, Bits);
  if C.RM.IsRegister then
  begin
    if D.Layout = eolM2v then Src := StructuredRegister(drkMask, C.RM.RmField, 64)
    else Src := StructuredRegister(StructuredVectorKind(EvexLengthBits(D.RmRegisterLength)), C.RM.RmField, EvexLengthBits(D.RmRegisterLength));
  end
  else
  begin
    IndexKind := drkGp;
    IndexBits := 0;
    if D.RmKind = ermVsib then
    begin
      IndexBits := EvexLengthBits(D.VsibIndexLength);
      IndexKind := StructuredVectorKind(IndexBits);
    end;
    Src := StructuredMemory(C.RM, MemBits, IndexKind, IndexBits);
    if D.RmKind = ermBroadcast then
      if (MemBits > 0) and (Bits >= MemBits) then Src.Memory.BroadcastCount := Bits div MemBits;
  end;
  case D.Layout of
    eolRvm, eolRvmi: Result := TArray<TNativeAsmDisasmOperand>.Create(Dest, Vvvv, Src);
    eolKvm, eolKvmi: Result := TArray<TNativeAsmDisasmOperand>.Create(StructuredRegister(drkMask, C.RM.RegField, 64), Vvvv, Src);
    eolRmi, eolRm, eolGather: Result := TArray<TNativeAsmDisasmOperand>.Create(Dest, Src);
    eolVmi: Result := TArray<TNativeAsmDisasmOperand>.Create(StructuredRegister(StructuredVectorKind(EvexLengthBits(D.RegisterLength)), C.Evex.Vvvv, EvexLengthBits(D.RegisterLength)), Src);
    eolKrm: Result := TArray<TNativeAsmDisasmOperand>.Create(StructuredRegister(drkMask, C.RM.RegField, 64), Src);
    eolM2v: Result := TArray<TNativeAsmDisasmOperand>.Create(Dest, Src);
    eolMr, eolRr, eolMri, eolScatter: Result := TArray<TNativeAsmDisasmOperand>.Create(Src, Dest);
  end;
  if Length(Result) > 0 then
  begin
    Result[0].MaskID := C.Evex.MaskID;
    Result[0].Zeroing := C.Evex.Zeroing;
  end;
  if C.Evex.BBit and C.RM.IsRegister and (Length(Result) > 0) then
  begin
    if D.SupportsEmbeddedRounding then
    begin
      Result[High(Result)].SuppressExceptions := True;
      case C.Evex.LL of
        0: Result[High(Result)].Rounding := drNearest;
        1: Result[High(Result)].Rounding := drDown;
        2: Result[High(Result)].Rounding := drUp;
        3: Result[High(Result)].Rounding := drZero;
      end;
    end
    else if D.SupportsSae then Result[High(Result)].SuppressExceptions := True;
  end;
  if D.Layout in [eolRmi, eolRvmi, eolVmi, eolKvmi, eolMri] then
  begin
    SetLength(Result, Length(Result) + 1);
    Result[High(Result)] := StructuredImmediate(Code, C.ImmPos, 1, False);
  end;
end;

procedure FillStructuredEncoding(const Code: TBytes; const C: TDecodeCandidate; out E: TNativeAsmDisasmEncoding);
begin
  E := Default(TNativeAsmDisasmEncoding);
  E.Has66 := C.Prefix.Has66;
  E.Has67 := C.Prefix.Has67;
  E.HasLock := C.Prefix.HasF0;
  E.HasF2 := C.Prefix.HasF2;
  E.HasF3 := C.Prefix.HasF3;
  E.Rex := C.Prefix.Rex;
  case C.Database of
    ddbEvex:
      begin
        E.Kind := dekEvex;
        E.OpcodeMap := C.Evex.Map;
        E.W := C.Evex.W;
        E.VectorBits := 0;
        E.MaskID := C.Evex.MaskID;
        E.Zeroing := C.Evex.Zeroing;
        E.BBit := C.Evex.BBit;
      end;
    ddbAvx, ddbBmi, ddbOpmask:
      begin
        E.Kind := dekVex;
        E.OpcodeMap := C.Vex.Map;
        E.W := C.Vex.W;
        E.VectorBits := 128 shl C.Vex.L;
      end;
    ddbCore, ddbSimd: E.Kind := dekLegacy;
  end;
  E.HasModRM := C.RM.Present;
  if E.HasModRM and (C.OpcodePos >= 0) and (C.OpcodePos < Length(Code)) then
  begin
    if C.Database = ddbEvex then
    begin
      if C.Evex.OpcodePos + 1 < Length(Code) then E.ModRM := Code[C.Evex.OpcodePos + 1];
    end
    else if C.Database in [ddbAvx, ddbBmi, ddbOpmask] then
    begin
      if C.Vex.OpcodePos + 1 < Length(Code) then E.ModRM := Code[C.Vex.OpcodePos + 1];
    end
    else if C.OpcodePos + 1 < Length(Code) then E.ModRM := Code[C.OpcodePos + 1];
  end;
end;

function StructuredCoreRegister(Index: Integer; RegClass: TDbRegClass; Rex: Byte = 0): TNativeAsmDisasmOperand;
begin
  case RegClass of
    rcGp8Any, rcGp8Lo, rcGp8Hi: Result := StructuredRegister(drkGp, Index, 8);
    rcGp16: Result := StructuredRegister(drkGp, Index, 16);
    rcGp32: Result := StructuredRegister(drkGp, Index, 32);
    rcGp64: Result := StructuredRegister(drkGp, Index, 64);
    rcVec128: Result := StructuredRegister(drkXmm, Index, 128);
    rcVec256: Result := StructuredRegister(drkYmm, Index, 256);
    rcVec512: Result := StructuredRegister(drkZmm, Index, 512);
  else
    Result := Default(TNativeAsmDisasmOperand);
  end;
  if Result.Kind = dokRegister then Result.RegisterValue.High8 := (RegClass = rcGp8Hi) or ((RegClass = rcGp8Any) and (Rex = 0) and (Index >= 4) and (Index <= 7));
end;

function StructuredCoreMemory(const RM: TDecodedRM; MemClass: TDbMemClass): TNativeAsmDisasmOperand;
var Bits: Integer;
begin
  case MemClass of
    mc8: Bits := 8;
    mc16: Bits := 16;
    mc32: Bits := 32;
    mc64: Bits := 64;
    mc128: Bits := 128;
    mc256: Bits := 256;
    mc512: Bits := 512;
  else
    Bits := 0;
  end;
  Result := StructuredMemory(RM, Bits);
end;

function StructuredSimdRegister(Index: Integer; RegClass: TSimdDbRegClass; Rex: Byte = 0): TNativeAsmDisasmOperand;
begin
  case RegClass of
    srcXmm: Result := StructuredRegister(drkXmm, Index, 128);
    srcMm: Result := StructuredRegister(drkMm, Index, 64);
    srcGp8: Result := StructuredRegister(drkGp, Index, 8);
    srcGp16: Result := StructuredRegister(drkGp, Index, 16);
    srcGp32: Result := StructuredRegister(drkGp, Index, 32);
    srcGp64: Result := StructuredRegister(drkGp, Index, 64);
  else
    Result := Default(TNativeAsmDisasmOperand);
  end;
  if Result.Kind = dokRegister then Result.RegisterValue.High8 := (RegClass = srcGp8) and (Rex = 0) and (Index >= 4) and (Index <= 7);
end;

function StructuredSimdMemory(const RM: TDecodedRM; MemClass: TSimdDbMemClass): TNativeAsmDisasmOperand;
var Bits: Integer;
begin
  case MemClass of
    smc8: Bits := 8;
    smc16: Bits := 16;
    smc32: Bits := 32;
    smc64: Bits := 64;
    smc128: Bits := 128;
  else
    Bits := 0;
  end;
  Result := StructuredMemory(RM, Bits);
end;

function StructuredAvxRegister(Index: Integer; RegClass: TAvxDbRegClass): TNativeAsmDisasmOperand;
begin
  case RegClass of
    arcXmm: Result := StructuredRegister(drkXmm, Index, 128);
    arcYmm: Result := StructuredRegister(drkYmm, Index, 256);
    arcGp32: Result := StructuredRegister(drkGp, Index, 32);
    arcGp64: Result := StructuredRegister(drkGp, Index, 64);
  else
    Result := Default(TNativeAsmDisasmOperand);
  end;
end;

function StructuredAvxMemory(const RM: TDecodedRM; MemClass: TAvxDbMemClass): TNativeAsmDisasmOperand;
var Bits, IndexBits: Integer; IndexKind: TNativeAsmDisasmRegisterKind;
begin
  IndexBits := 0;
  IndexKind := drkGp;
  case MemClass of
    amc8: Bits := 8;
    amc16: Bits := 16;
    amc32: Bits := 32;
    amc64: Bits := 64;
    amc128: Bits := 128;
    amc256: Bits := 256;
    amcVm32x: begin Bits := 32; IndexBits := 128; IndexKind := drkXmm; end;
    amcVm64x: begin Bits := 64; IndexBits := 128; IndexKind := drkXmm; end;
    amcVm32y: begin Bits := 32; IndexBits := 256; IndexKind := drkYmm; end;
    amcVm64y: begin Bits := 64; IndexBits := 256; IndexKind := drkYmm; end;
  else
    Bits := 0;
  end;
  Result := StructuredMemory(RM, Bits, IndexKind, IndexBits);
end;

function StructuredBmiRegister(Index: Integer; RegClass: TBmiDbRegClass): TNativeAsmDisasmOperand;
begin
  case RegClass of
    brc32: Result := StructuredRegister(drkGp, Index, 32);
    brc64: Result := StructuredRegister(drkGp, Index, 64);
  else
    Result := Default(TNativeAsmDisasmOperand);
  end;
end;

function StructuredOpmaskRegister(Index: Integer; Kind: TOpmaskOperandKind): TNativeAsmDisasmOperand;
begin
  case Kind of
    ookMask: Result := StructuredRegister(drkMask, Index, 64);
    ookGp32: Result := StructuredRegister(drkGp, Index, 32);
    ookGp64: Result := StructuredRegister(drkGp, Index, 64);
  else
    Result := Default(TNativeAsmDisasmOperand);
  end;
end;

procedure AddStructuredOperand(var Info: TNativeAsmDisasmInstruction; const Operand: TNativeAsmDisasmOperand);
var N: Integer;
begin
  if Operand.Kind = dokUnknown then Info.OperandsComplete := False;
  N := Length(Info.Operands);
  SetLength(Info.Operands, N + 1);
  Info.Operands[N] := Operand;
end;

procedure FillOtherStructuredOperands(const Code: TBytes; BaseAddress: NativeUInt; const C: TDecodeCandidate; var Info: TNativeAsmDisasmInstruction);
var DCore: PEncodingDescriptor; DSimd: PSimdEncodingDescriptor; DAvx: PAvxEncodingDescriptor; DBmi: PBmiEncodingDescriptor; DOpmask: POpmaskDbForm;
    SCore: PDbOperandSpec; SSimd: PSimdDbOperandSpec; SAvx: PAvxDbOperandSpec; SBmi: PBmiDbOperandSpec; O: TNativeAsmDisasmOperand;
    I, N, RegIndex: Integer; Rel: Int64; Kind: TOpmaskOperandKind;
begin
  Info.OperandsComplete := True;
  case C.Database of
    ddbCore:
      begin
        DCore := TInstructionDb.Form(C.FormIndex);
        for I := 0 to DCore^.OperandCount - 1 do
        begin
          SCore := TInstructionDb.Operand(C.FormIndex, I);
          if (SCore^.FixedFlags and DB_FO_IS_IMPLICIT) <> 0 then Continue;
          O := Default(TNativeAsmDisasmOperand);
          if (SCore^.FixedFlags and DB_FO_HAS_REG) <> 0 then
          begin
            O := Default(TNativeAsmDisasmOperand);
          end
          else if I = DCore^.ModRegOperandIdx then O := StructuredCoreRegister(C.RM.RegField, SCore^.RegClass, C.Prefix.Rex)
          else if I = DCore^.ModRmOperandIdx then
          begin
            if C.RM.IsRegister then O := StructuredCoreRegister(C.RM.RmField, SCore^.RegClass, C.Prefix.Rex)
            else O := StructuredCoreMemory(C.RM, SCore^.MemClass);
          end
          else if I = DCore^.OpcodeRegOperandIdx then
          begin
            RegIndex := (C.OpcodeByte and 7) or ((C.Prefix.Rex and 1) shl 3);
            O := StructuredCoreRegister(RegIndex, SCore^.RegClass, C.Prefix.Rex);
          end
          else if I = DCore^.ImmediateOperandIdx then O := StructuredImmediate(Code, C.ImmPos, DCore^.ImmediateBytes, DCore^.ImmKind in [ikSigned8, ikSigned32])
          else if I = DCore^.ImmediateOperandIdx2 then O := StructuredImmediate(Code, C.ImmPos2, DCore^.ImmediateBytes2, DCore^.ImmKind2 in [ikSigned8, ikSigned32])
          else if I = DCore^.FixupOperandIdx then
          begin
            if DCore^.FixupKind = dfkRelative8 then N := 1 else if DCore^.FixupKind = dfkRelative32 then N := 4 else N := 0;
            O := StructuredImmediate(Code, C.ImmPos, N, True);
            if (O.Kind = dokImmediate) and ReadSigned(Code, C.ImmPos, N, Rel) then
            begin
              O.Kind := dokRelative;
              O.Immediate := UInt64(RelativeAddress(BaseAddress, C.EndPos, Rel));
            end;
          end
          else if (SCore^.FixedFlags and DB_FO_HAS_IMMEDIATE) <> 0 then
          begin
            O.Kind := dokImmediate;
            O.Immediate := UInt64(SCore^.FixedImm);
            O.SignedImmediate := SCore^.FixedImm;
            O.ImmediateIsSigned := SCore^.FixedImm < 0;
          end;
          AddStructuredOperand(Info, O);
        end;
      end;
    ddbSimd:
      begin
        DSimd := TSimdInstructionDb.Form(C.FormIndex);
        for I := 0 to DSimd^.OperandCount - 1 do
        begin
          SSimd := TSimdInstructionDb.Operand(C.FormIndex, I);
          if SSimd^.Implicit then Continue;
          O := Default(TNativeAsmDisasmOperand);
          if SSimd^.FixedKind = sfkXmm then O := StructuredRegister(drkXmm, SSimd^.FixedID, 128)
          else if SSimd^.FixedKind = sfkGp then O := StructuredSimdRegister(SSimd^.FixedID, SSimd^.RegClass, C.Prefix.Rex)
          else if I = DSimd^.ModRegOperandIdx then O := StructuredSimdRegister(C.RM.RegField, SSimd^.RegClass, C.Prefix.Rex)
          else if I = DSimd^.ModRmOperandIdx then
          begin
            if C.RM.IsRegister then O := StructuredSimdRegister(C.RM.RmField, SSimd^.RegClass, C.Prefix.Rex)
            else O := StructuredSimdMemory(C.RM, SSimd^.MemClass);
          end
          else if I = DSimd^.Immediate0OperandIdx then O := StructuredImmediate(Code, C.ImmPos, SSimd^.ImmBytes, False)
          else if I = DSimd^.Immediate1OperandIdx then O := StructuredImmediate(Code, C.ImmPos2, SSimd^.ImmBytes, False);
          AddStructuredOperand(Info, O);
        end;
      end;
    ddbAvx:
      begin
        DAvx := TAvxInstructionDb.Form(C.FormIndex);
        for I := 0 to DAvx^.OperandCount - 1 do
        begin
          SAvx := TAvxInstructionDb.Operand(C.FormIndex, I);
          O := Default(TNativeAsmDisasmOperand);
          if I = DAvx^.ModRegOperandIdx then O := StructuredAvxRegister(C.RM.RegField, SAvx^.RegClass)
          else if I = DAvx^.ModRmOperandIdx then
          begin
            if C.RM.IsRegister then O := StructuredAvxRegister(C.RM.RmField, SAvx^.RegClass)
            else O := StructuredAvxMemory(C.RM, SAvx^.MemClass);
          end
          else if I = DAvx^.VvvvOperandIdx then O := StructuredAvxRegister(C.Vex.Vvvv, SAvx^.RegClass)
          else if I = DAvx^.ImmediateOperandIdx then
          begin
            if (DAvx^.FormTag = aefRVMS) and (C.ImmPos >= 0) and (C.ImmPos < Length(Code)) then O := StructuredAvxRegister(Code[C.ImmPos] shr 4, SAvx^.RegClass)
            else O := StructuredImmediate(Code, C.ImmPos, SAvx^.ImmBytes, False);
          end;
          AddStructuredOperand(Info, O);
        end;
      end;
    ddbBmi:
      begin
        DBmi := TBmiInstructionDb.Form(C.FormIndex);
        for I := 0 to DBmi^.OperandCount - 1 do
        begin
          SBmi := TBmiInstructionDb.Operand(C.FormIndex, I);
          O := Default(TNativeAsmDisasmOperand);
          if I = DBmi^.ModRegOperandIdx then O := StructuredBmiRegister(C.RM.RegField, SBmi^.RegClass)
          else if I = DBmi^.ModRmOperandIdx then
          begin
            if C.RM.IsRegister then O := StructuredBmiRegister(C.RM.RmField, SBmi^.RegClass)
            else if SBmi^.MemClass = bmc32 then O := StructuredMemory(C.RM, 32)
            else if SBmi^.MemClass = bmc64 then O := StructuredMemory(C.RM, 64);
          end
          else if I = DBmi^.VvvvOperandIdx then O := StructuredBmiRegister(C.Vex.Vvvv, SBmi^.RegClass)
          else if I = DBmi^.ImmediateOperandIdx then O := StructuredImmediate(Code, C.ImmPos, SBmi^.ImmBytes, False);
          AddStructuredOperand(Info, O);
        end;
      end;
    ddbOpmask:
      begin
        DOpmask := TOpmaskInstructionDb.Form(C.FormIndex);
        for I := 0 to DOpmask^.OperandCount - 1 do
        begin
          Kind := DOpmask^.Operands[I];
          O := Default(TNativeAsmDisasmOperand);
          if I = DOpmask^.RegOperand then O := StructuredOpmaskRegister(C.RM.RegField, Kind)
          else if I = DOpmask^.VvvvOperand then O := StructuredOpmaskRegister(C.Vex.Vvvv, Kind)
          else if I = DOpmask^.RmOperand then
          begin
            if C.RM.IsRegister then O := StructuredOpmaskRegister(C.RM.RmField, Kind)
            else
              case Kind of
                ookMemory8: O := StructuredMemory(C.RM, 8);
                ookMemory16: O := StructuredMemory(C.RM, 16);
                ookMemory32: O := StructuredMemory(C.RM, 32);
                ookMemory64: O := StructuredMemory(C.RM, 64);
              end;
          end
          else if Kind = ookImm8 then O := StructuredImmediate(Code, C.ImmPos, 1, False);
          AddStructuredOperand(Info, O);
        end;
      end;
  end;
end;

procedure FillDecodedInfo(const Code: TBytes; BaseAddress, Address: NativeUInt; Offset, Candidates: Integer; const Best: TDecodeCandidate; out Info: TNativeAsmDisasmInstruction);
var DCore: PEncodingDescriptor; DSimd: PSimdEncodingDescriptor; DAvx: PAvxEncodingDescriptor; DBmi: PBmiEncodingDescriptor; DEvex: PEvexDbForm; DOpmask: POpmaskDbForm; N, RelBytes: Integer; Rel: Int64;
begin
  Info := Default(TNativeAsmDisasmInstruction);
  Info.Address := Address;
  Info.Offset := Offset;
  Info.Size := Best.EndPos - Offset;
  Info.FormIndex := Best.FormIndex;
  Info.CandidateCount := Candidates;
  Info.Database := Best.Database;
  case Best.Database of
    ddbCore:
      begin
        DCore := TInstructionDb.Form(Best.FormIndex);
        Info.Mnemonic := LowerCase(TInstructionDb.MnemonicName(DCore^.MnemonicIndex));
        Info.Text := FormatCoreText(Code, BaseAddress, Best, Info.OperandText);
        Info.SourceSignature := TInstructionDb.SourceSignature(Best.FormIndex);
        Info.SourceEncoding := TInstructionDb.SourceEncoding(Best.FormIndex);
        Info.NativeSupport := DCore^.NativeSupport;
        Info.NativeRestriction := DCore^.NativeRestriction;
        Info.NativeCanonicalization := DCore^.NativeCanonicalization;
        Info.HasNativeMetadata := True;
        Info.Extension := 'Core';
        if DCore^.HasFixup then
        begin
          case DCore^.FixupKind of
            dfkRelative8: RelBytes := 1;
            dfkRelative32: RelBytes := 4;
          else
            RelBytes := 0;
          end;
          if ReadSigned(Code, Best.ImmPos, RelBytes, Rel) then
          begin
            Info.HasTarget := True;
            Info.TargetAddress := RelativeAddress(BaseAddress, Best.EndPos, Rel);
          end;
        end;
      end;
    ddbSimd:
      begin
        DSimd := TSimdInstructionDb.Form(Best.FormIndex);
        Info.Mnemonic := LowerCase(TSimdInstructionDb.MnemonicName(DSimd^.MnemonicIndex));
        Info.Text := FormatSimdText(Code, Best, Info.OperandText);
        Info.SourceSignature := TSimdInstructionDb.SourceSignature(Best.FormIndex);
        Info.SourceEncoding := TSimdInstructionDb.SourceEncoding(Best.FormIndex);
        Info.Extension := SimdExtensionName(DSimd^.Extension);
      end;
    ddbAvx:
      begin
        DAvx := TAvxInstructionDb.Form(Best.FormIndex);
        Info.Mnemonic := LowerCase(TAvxInstructionDb.MnemonicName(DAvx^.MnemonicIndex));
        Info.Text := FormatAvxText(Code, Best, Info.OperandText);
        Info.SourceSignature := TAvxInstructionDb.SourceSignature(Best.FormIndex);
        Info.SourceEncoding := TAvxInstructionDb.SourceEncoding(Best.FormIndex);
        Info.Extension := AvxExtensionName(DAvx^.Extension);
      end;
    ddbEvex:
      begin
        DEvex := TEvexInstructionDb.Form(Best.FormIndex);
        Info.Mnemonic := TEvexInstructionDb.MnemonicName(DEvex^.MnemonicIndex);
        Info.Text := FormatEvexText(Code, Best, Info.OperandText);
        Info.SourceSignature := TEvexInstructionDb.SourceSignature(Best.FormIndex);
        Info.SourceEncoding := 'EVEX';
        Info.Extension := EvexExtensionName(DEvex^);
      end;
    ddbOpmask:
      begin
        DOpmask := TOpmaskInstructionDb.Form(Best.FormIndex);
        Info.Mnemonic := TOpmaskInstructionDb.MnemonicName(DOpmask^.MnemonicIndex);
        Info.Text := FormatOpmaskText(Code, Best, Info.OperandText);
        Info.SourceSignature := TOpmaskInstructionDb.SourceSignature(Best.FormIndex);
        Info.SourceEncoding := 'VEX Opmask';
        case DOpmask^.Extension of
          eeAVX512F: Info.Extension := 'AVX512F';
          eeAVX512DQ: Info.Extension := 'AVX512DQ';
          eeAVX512BW: Info.Extension := 'AVX512BW';
        end;
      end;
    ddbBmi:
      begin
        DBmi := TBmiInstructionDb.Form(Best.FormIndex);
        Info.Mnemonic := LowerCase(TBmiInstructionDb.MnemonicName(DBmi^.MnemonicIndex));
        Info.Text := FormatBmiText(Code, Best, Info.OperandText);
        Info.SourceSignature := TBmiInstructionDb.SourceSignature(Best.FormIndex);
        Info.SourceEncoding := TBmiInstructionDb.SourceEncoding(Best.FormIndex);
        Info.Extension := BmiExtensionName(DBmi^.Extension);
      end;
  end;
  FillStructuredEncoding(Code, Best, Info.Encoding);
  if Best.Database = ddbEvex then
  begin
    DEvex := TEvexInstructionDb.Form(Best.FormIndex);
    Info.Operands := StructuredEvexOperand(Code, Best, DEvex^);
    Info.OperandsComplete := True;
    Info.Encoding.VectorBits := EvexLengthBits(DEvex^.VectorLength);
  end
  else FillOtherStructuredOperands(Code, BaseAddress, Best, Info);
  N := Info.Size;
  SetLength(Info.Bytes, N);
  if N > 0 then Move(Code[Offset], Info.Bytes[0], N);
end;


function Parse32RM(const Code: TBytes; Pos: Integer; Address16: Boolean; out RM: TDecodedRM; VsibIndex: Boolean): Boolean;
const
  B16: array[0..7] of Integer = (3, 3, 5, 5, -1, -1, 5, 3);
  I16: array[0..7] of Integer = (6, 7, 6, 7, 6, 7, -1, -1);
var
  M, R, S, B, DispSize: Integer;
  D: Int64;
  U: UInt64;
begin
  Result := False;
  RM := Default(TDecodedRM);
  RM.Scale := 1;
  if Pos >= Length(Code) then Exit;
  M := Code[Pos];
  Inc(Pos);
  RM.Present := True;
  RM.ModValue := M shr 6;
  RM.RegField := (M shr 3) and 7;
  R := M and 7;
  RM.RmField := R;
  RM.Address32 := not Address16;
  RM.Address16 := Address16;
  if RM.ModValue = 3 then
  begin
    RM.IsRegister := True;
    RM.EndPos := Pos;
    Exit(True);
  end;
  DispSize := 0;
  if Address16 then
  begin
    if (RM.ModValue = 0) and (R = 6) then DispSize := 2
    else
    begin
      RM.HasBase := B16[R] >= 0;
      if RM.HasBase then RM.BaseReg := B16[R];
      RM.HasIndex := I16[R] >= 0;
      if RM.HasIndex then RM.IndexReg := I16[R];
    end;
    if RM.ModValue = 1 then DispSize := 1 else if RM.ModValue = 2 then DispSize := 2;
  end
  else
  begin
    if R = 4 then
    begin
      if Pos >= Length(Code) then Exit;
      S := Code[Pos];
      Inc(Pos);
      RM.HasSib := True;
      RM.Scale := 1 shl (S shr 6);
      B := S and 7;
      RM.HasIndex := (((S shr 3) and 7) <> 4) or VsibIndex;
      if RM.HasIndex then RM.IndexReg := (S shr 3) and 7;
      RM.HasBase := (RM.ModValue <> 0) or (B <> 5);
      if RM.HasBase then RM.BaseReg := B else DispSize := 4;
    end
    else if (RM.ModValue = 0) and (R = 5) then DispSize := 4
    else
    begin
      RM.HasBase := True;
      RM.BaseReg := R;
    end;
    if RM.ModValue = 1 then DispSize := 1 else if RM.ModValue = 2 then DispSize := 4;
  end;
  if DispSize <> 0 then
  begin
    if (RM.ModValue = 0) and not RM.HasBase and not RM.HasIndex then
    begin
      if not ReadUnsigned(Code, Pos, DispSize, U) then Exit;
      RM.Disp := Int64(U);
    end
    else if not ReadSigned(Code, Pos, DispSize, D) then Exit
    else RM.Disp := D;
    Inc(Pos, DispSize);
  end;
  if VsibIndex and not RM.HasSib then Exit;
  RM.EndPos := Pos;
  Result := True;
end;

function Format32Memory(const RM: TDecodedRM; Address16: Boolean; const SizeName, Segment: string): string;
var S: string;
begin
  if not Address16 then Exit(SizeName + Segment + FormatMemoryEx(RM, '', ''));
  S := '';
  if RM.HasBase then S := GpRegName(RM.BaseReg, 16, False);
  if RM.HasIndex then
  begin
    if S <> '' then S := S + '+';
    S := S + GpRegName(RM.IndexReg, 16, False);
  end;
  if RM.Disp <> 0 then
  begin
    if S = '' then S := '$' + IntToHex(UInt64(RM.Disp), 1)
    else S := S + SignedHex(RM.Disp);
  end;
  if S = '' then S := '0';
  Result := SizeName + Segment + '[' + S + ']';
end;

function TryDecodeOnlyVmxPtwrite(const Code: TBytes; BaseAddress: NativeUInt; Offset: Integer; Mode: TNativeAsmDisasmMode; out Info: TNativeAsmDisasmInstruction): Boolean;
var
  Prefix: TDecodePrefix;
  RM: TDecodedRM;
  Pos, Group, Width: Integer;
  Rex: Byte;
  Name, OperandText, Extension: string;
begin
  Result := False;
  Prefix := DecodePrefixes32(Code, Offset);
  if Prefix.HasF0 or Prefix.Has66 or Prefix.HasF2 then Exit;
  Pos := Prefix.Next;
  Rex := 0;
  if (Mode = dm64) and (Pos < Length(Code)) and (Code[Pos] in [$40..$4F]) then
  begin
    Rex := Code[Pos];
    Inc(Pos);
  end;
  if (Pos + 2 >= Length(Code)) or (Code[Pos] <> $0F) or ((Rex and $04) <> 0) then Exit;
  if (Code[Pos + 1] <> $C7) and (Code[Pos + 1] <> $AE) then Exit;
  Group := (Code[Pos + 2] shr 3) and 7;
  if (Code[Pos + 1] = $C7) and not Prefix.HasF3 and (Group in [6, 7]) then
  begin
    if Group = 6 then Name := 'vmptrld' else Name := 'vmptrst';
    Extension := 'VMX';
    Width := 64;
  end
  else if (Code[Pos + 1] = $AE) and Prefix.HasF3 and (Group = 4) then
  begin
    Name := 'ptwrite';
    Extension := 'PTWRITE';
    Width := 32;
    if (Mode = dm64) and ((Rex and $08) <> 0) then Width := 64;
  end
  else Exit;
  if Mode = dm32 then
  begin
    if not Parse32RM(Code, Pos + 2, Prefix.Has67, RM) then Exit;
  end
  else
  begin
    if not ParseLegacyRM(Code, Pos + 2, Rex, RM) then Exit;
    RM.Address32 := Prefix.Has67;
    if RM.Address32 then RM.RipRelative := False;
  end;
  if (Extension = 'VMX') and RM.IsRegister then Exit;
  RM.Segment := Prefix.Segment;
  if RM.IsRegister then OperandText := GpRegName(RM.RmField, Width, Mode = dm64)
  else if Mode = dm32 then
  begin
    if Prefix.Has67 then
    begin
      if Width = 64 then OperandText := Format32Memory(RM, True, 'qword ptr ', Prefix.Segment)
      else OperandText := Format32Memory(RM, True, 'dword ptr ', Prefix.Segment);
    end
    else if Width = 64 then OperandText := FormatMemoryEx(RM, 'qword ptr ', '')
    else OperandText := FormatMemoryEx(RM, 'dword ptr ', '');
  end
  else if Width = 64 then OperandText := FormatMemoryEx(RM, 'qword ptr ', '')
  else OperandText := FormatMemoryEx(RM, 'dword ptr ', '');
  Result := FinishDecodeOnly(Code, BaseAddress, Offset, RM.EndPos, Name, OperandText, Extension, Info);
  if not Result then Exit;
  Info.Encoding.Kind := dekLegacy;
  Info.Encoding.Has67 := Prefix.Has67;
  Info.Encoding.HasF3 := Prefix.HasF3;
  Info.Encoding.Rex := Rex;
  Info.Encoding.W := Ord((Rex and $08) <> 0);
  Info.Encoding.HasModRM := True;
  Info.Encoding.ModRM := Code[Pos + 2];
  SetLength(Info.Operands, 1);
  if RM.IsRegister then Info.Operands[0] := StructuredRegister(drkGp, RM.RmField, Width)
  else Info.Operands[0] := StructuredMemory(RM, Width);
  Info.OperandsComplete := True;
end;

function TryDecodeOnlyKeyLocker(const Code: TBytes; BaseAddress: NativeUInt; Offset: Integer; Mode: TNativeAsmDisasmMode; out Info: TNativeAsmDisasmInstruction): Boolean;
var
  Pos, Op, Group, B: Integer;
  P67, PF3: Boolean;
  Rex: Byte;
  Segment, Name, Operands, Extension: string;
  RM: TDecodedRM;
begin
  Result := False;
  Pos := Offset;
  P67 := False;
  PF3 := False;
  Rex := 0;
  Segment := '';
  while (Pos < Length(Code)) and (Pos - Offset < 10) do
  begin
    B := Code[Pos];
    case B of
      $F3: begin if PF3 or (Rex <> 0) then Exit; PF3 := True; end;
      $67: begin if P67 or (Rex <> 0) then Exit; P67 := True; end;
      $26: begin if (Segment <> '') or (Rex <> 0) then Exit; Segment := 'es:'; end;
      $2E: begin if (Segment <> '') or (Rex <> 0) then Exit; Segment := 'cs:'; end;
      $36: begin if (Segment <> '') or (Rex <> 0) then Exit; Segment := 'ss:'; end;
      $3E: begin if (Segment <> '') or (Rex <> 0) then Exit; Segment := 'ds:'; end;
      $64: begin if (Segment <> '') or (Rex <> 0) then Exit; Segment := 'fs:'; end;
      $65: begin if (Segment <> '') or (Rex <> 0) then Exit; Segment := 'gs:'; end;
      $40..$4F: if Mode = dm64 then begin if Rex <> 0 then Exit; Rex := B; end else Break;
    else Break;
    end;
    Inc(Pos);
  end;
  if not PF3 or ((Rex and $08) <> 0) or (Pos + 3 >= Length(Code)) then Exit;
  if (Code[Pos] <> $0F) or (Code[Pos+1] <> $38) then Exit;
  Op := Code[Pos+2];
  if not (Op in [$D8, $DC, $DD, $DE, $DF, $FA, $FB]) then Exit;
  if Mode = dm32 then
  begin
    if not Parse32RM(Code, Pos+3, P67, RM) then Exit;
  end
  else
  begin
    if not ParseLegacyRM(Code, Pos+3, Rex, RM) then Exit;
    RM.Address32 := P67;
    if P67 then RM.RipRelative := False;
  end;
  Group := (Code[Pos+3] shr 3) and 7;
  Name := '';
  Operands := '';
  Extension := 'KEYLOCKER';
  case Op of
    $D8:
      begin
        if RM.IsRegister or (Group > 3) then Exit;
        case Group of
          0: Name := 'aesencwide128kl';
          1: Name := 'aesdecwide128kl';
          2: Name := 'aesencwide256kl';
          3: Name := 'aesdecwide256kl';
        end;
        Extension := 'KEYLOCKER-WIDE';
      end;
    $DC:
      if RM.IsRegister then Name := 'loadiwkey' else Name := 'aesenc128kl';
    $DD: Name := 'aesdec128kl';
    $DE: Name := 'aesenc256kl';
    $DF: Name := 'aesdec256kl';
    $FA: Name := 'encodekey128';
    $FB: Name := 'encodekey256';
  end;
  if (Op in [$DD, $DE, $DF]) and RM.IsRegister then Exit;
  if (Op in [$FA, $FB]) and not RM.IsRegister then Exit;
  if Op in [$FA, $FB] then
    Operands := GpRegName(RM.RegField, 32, Mode = dm64) + ', ' + GpRegName(RM.RmField, 32, Mode = dm64)
  else if (Op = $DC) and RM.IsRegister then
    Operands := 'xmm' + IntToStr(RM.RegField) + ', xmm' + IntToStr(RM.RmField)
  else
  begin
    if Mode = dm32 then Operands := Format32Memory(RM, P67, 'm384byte ptr ', Segment)
    else Operands := 'm384byte ptr ' + Segment + FormatMemoryEx(RM, '', '');
    if Op <> $D8 then Operands := 'xmm' + IntToStr(RM.RegField) + ', ' + Operands;
  end;
  Result := FinishDecodeOnly(Code, BaseAddress, Offset, RM.EndPos, Name, Operands, Extension, Info);
end;

function TryDecodeOnlyVnniInteger(const Code: TBytes; BaseAddress: NativeUInt; Offset: Integer; Mode: TNativeAsmDisasmMode; out Info: TNativeAsmDisasmInstruction): Boolean;
var
  Pos, B, Op: Integer;
  P67: Boolean;
  Segment, Name, Operands, Vec, SizeName, Extension, Source: string;
  Vex: TVexPrefix;
  RM: TDecodedRM;
begin
  Result := False;
  Pos := Offset;
  P67 := False;
  Segment := '';
  while (Pos < Length(Code)) and (Pos - Offset < 8) do
  begin
    B := Code[Pos];
    case B of
      $67: begin if P67 then Exit; P67 := True; end;
      $26: begin if Segment <> '' then Exit; Segment := 'es:'; end;
      $2E: begin if Segment <> '' then Exit; Segment := 'cs:'; end;
      $36: begin if Segment <> '' then Exit; Segment := 'ss:'; end;
      $3E: begin if Segment <> '' then Exit; Segment := 'ds:'; end;
      $64: begin if Segment <> '' then Exit; Segment := 'fs:'; end;
      $65: begin if Segment <> '' then Exit; Segment := 'gs:'; end;
    else Break;
    end;
    Inc(Pos);
  end;
  if (Pos + 4 >= Length(Code)) or (Code[Pos] <> $C4) then Exit;
  if not DecodeVex(Code, Pos, Vex) or (Vex.Map <> 2) or (Vex.W <> 0) then Exit;
  if Mode = dm32 then
  begin
    if Vex.R or Vex.X or Vex.B or ((Code[Pos+1] and $C0) <> $C0) then Exit;
  end;
  Op := Code[Vex.OpcodePos];
  Name := '';
  if Op in [$50, $51] then
  begin
    if Vex.PP = 0 then Name := 'vpdpbuud'
    else if Vex.PP = 2 then Name := 'vpdpbsud'
    else if Vex.PP = 3 then Name := 'vpdpbssd';
    Extension := 'AVX-VNNI-INT8';
  end
  else if Op in [$D2, $D3] then
  begin
    if Vex.PP = 0 then Name := 'vpdpwuud'
    else if Vex.PP = 1 then Name := 'vpdpwusd'
    else if Vex.PP = 2 then Name := 'vpdpwsud';
    Extension := 'AVX-VNNI-INT16';
  end
  else Exit;
  if Name = '' then Exit;
  if (Op = $51) or (Op = $D3) then Name := Name + 's';
  if Mode = dm32 then
  begin
    if not Parse32RM(Code, Vex.OpcodePos+1, P67, RM) then Exit;
  end
  else
  begin
    if not ParseRMEx(Code, Vex.OpcodePos+1, Vex.R, Vex.X, Vex.B, False, RM) then Exit;
    RM.Address32 := P67;
    if P67 then RM.RipRelative := False;
  end;
  if Vex.L = 0 then begin Vec := 'xmm'; SizeName := 'xmmword ptr '; end
  else begin Vec := 'ymm'; SizeName := 'ymmword ptr '; end;
  if RM.IsRegister then Source := Vec + IntToStr(RM.RmField)
  else if Mode = dm32 then Source := Format32Memory(RM, P67, SizeName, Segment)
  else Source := SizeName + Segment + FormatMemoryEx(RM, '', '');
  Operands := Vec + IntToStr(RM.RegField) + ', ' + Vec + IntToStr(Vex.Vvvv) + ', ' + Source;
  Result := FinishDecodeOnly(Code, BaseAddress, Offset, RM.EndPos, Name, Operands, Extension, Info);
end;

function TryDecodeOnlyModernVector(const Code: TBytes; BaseAddress: NativeUInt; Offset: Integer; Mode: TNativeAsmDisasmMode; out Info: TNativeAsmDisasmInstruction): Boolean;
var
  Prefix: TDecodePrefix;
  Vex: TVexPrefix;
  Evex: TEvexPrefix;
  RM: TDecodedRM;
  D: TEvexDbForm;
  C: TDecodeCandidate;
  Op, Bits, DestBits, SourceBits, ImmBytes, EndPos: Integer;
  Name, Extension, Dest, Source, Operands, SizeName: string;
  Unary, RegOnly, MemoryOnly: Boolean;
  U: UInt64;
  DstOperand, VvvvOperand, SrcOperand: TNativeAsmDisasmOperand;
  function VectorName(Index, Width: Integer): string;
  begin
    if Width = 128 then Result := 'xmm' + IntToStr(Index)
    else if Width = 256 then Result := 'ymm' + IntToStr(Index)
    else Result := 'zmm' + IntToStr(Index);
  end;
begin
  Result := False;
  Prefix := DecodePrefixes32(Code, Offset);
  if Prefix.Has66 or Prefix.HasF0 or Prefix.HasF2 or Prefix.HasF3 or (Prefix.Rex <> 0) or (Prefix.Next - Offset > 6) then Exit;
  if DecodeVex(Code, Prefix.Next, Vex) and (Vex.Size = 3) and (Vex.Map in [2, 3]) then
  begin
    if (Mode = dm32) and (Vex.R or Vex.X or Vex.B or ((Code[Prefix.Next + 1] and $C0) <> $C0)) then Exit;
    Op := Code[Vex.OpcodePos];
    Name := '';
    Extension := '';
    Unary := False;
    RegOnly := False;
    MemoryOnly := False;
    ImmBytes := 0;
    Bits := 128 shl Vex.L;
    DestBits := Bits;
    SourceBits := Bits;
    if (Vex.Map = 2) and (Vex.PP = 1) and (Vex.W = 1) then
      case Op of
        $B4: begin Name := 'vpmadd52luq'; Extension := 'AVX-IFMA'; end;
        $B5: begin Name := 'vpmadd52huq'; Extension := 'AVX-IFMA'; end;
      end;
    if (Vex.Map = 2) and (Vex.W = 0) then
    begin
      if Op = $B0 then
      begin
        case Vex.PP of
          0: Name := 'vcvtneoph2ps';
          1: Name := 'vcvtneeph2ps';
          2: Name := 'vcvtneebf162ps';
          3: Name := 'vcvtneobf162ps';
        end;
        Unary := True;
        MemoryOnly := True;
        Extension := 'AVX-NE-CONVERT';
      end
      else if Op = $B1 then
      begin
        case Vex.PP of
          1: Name := 'vbcstnesh2ps';
          2: Name := 'vbcstnebf162ps';
        end;
        if Name <> '' then
        begin
          Unary := True;
          MemoryOnly := True;
          SourceBits := 16;
          Extension := 'AVX-NE-CONVERT';
        end;
      end
      else if (Op = $72) and (Vex.PP = 2) then
      begin
        Name := 'vcvtneps2bf16';
        Unary := True;
        DestBits := 128;
        Extension := 'AVX-NE-CONVERT';
      end
      else if (Vex.PP = 3) and (Vex.L = 1) then
        case Op of
          $CC: begin Name := 'vsha512msg1'; Unary := True; RegOnly := True; SourceBits := 128; Extension := 'AVX-SHA512'; end;
          $CD: begin Name := 'vsha512msg2'; Unary := True; RegOnly := True; Extension := 'AVX-SHA512'; end;
          $CB: begin Name := 'vsha512rnds2'; RegOnly := True; SourceBits := 128; Extension := 'AVX-SHA512'; end;
        end;
      if (Op = $DA) and (Vex.L = 0) then
        case Vex.PP of
          0: begin Name := 'vsm3msg1'; Extension := 'AVX-SM3'; end;
          1: begin Name := 'vsm3msg2'; Extension := 'AVX-SM3'; end;
        end;
      if Op = $DA then
        case Vex.PP of
          2: begin Name := 'vsm4key4'; Extension := 'AVX-SM4'; end;
          3: begin Name := 'vsm4rnds4'; Extension := 'AVX-SM4'; end;
        end;
    end;
    if (Vex.Map = 3) and (Vex.W = 0) and (Vex.L = 0) and (Vex.PP = 1) and (Op = $DE) then
    begin
      Name := 'vsm3rnds2';
      Extension := 'AVX-SM3';
      ImmBytes := 1;
    end;
    if Name = '' then Exit;
    if Unary then
    begin
      if Vex.EncodedVvvv <> 15 then Exit;
    end
    else if (Mode = dm32) and (Vex.Vvvv > 7) then Exit;
    if Mode = dm32 then
    begin
      if not Parse32RM(Code, Vex.OpcodePos + 1, Prefix.Has67, RM) then Exit;
      RM.Segment := Prefix.Segment;
    end
    else
    begin
      if not ParseRMEx(Code, Vex.OpcodePos + 1, Vex.R, Vex.X, Vex.B, False, RM) then Exit;
      RM.Address32 := Prefix.Has67;
      RM.Segment := Prefix.Segment;
      if Prefix.Has67 then RM.RipRelative := False;
    end;
    if (RegOnly and not RM.IsRegister) or (MemoryOnly and RM.IsRegister) then Exit;
    if (Prefix.Segment <> '') and RM.IsRegister then Exit;
    EndPos := RM.EndPos + ImmBytes;
    if (EndPos > Length(Code)) or (EndPos - Offset > 15) then Exit;
    U := 0;
    if (ImmBytes <> 0) and not ReadUnsigned(Code, RM.EndPos, ImmBytes, U) then Exit;
    Dest := VectorName(RM.RegField, DestBits);
    DstOperand := StructuredRegister(StructuredVectorKind(DestBits), RM.RegField, DestBits);
    VvvvOperand := StructuredRegister(StructuredVectorKind(Bits), Vex.Vvvv, Bits);
    if RM.IsRegister then
    begin
      Source := VectorName(RM.RmField, SourceBits);
      SrcOperand := StructuredRegister(StructuredVectorKind(SourceBits), RM.RmField, SourceBits);
    end
    else
    begin
      case SourceBits of
        16: SizeName := 'word ptr ';
        128: SizeName := 'xmmword ptr ';
        256: SizeName := 'ymmword ptr ';
      else Exit;
      end;
      if Mode = dm32 then Source := Format32Memory(RM, Prefix.Has67, SizeName, Prefix.Segment)
      else Source := FormatMemoryEx(RM, SizeName, '');
      SrcOperand := StructuredMemory(RM, SourceBits);
    end;
    if Unary then Operands := Dest + ', ' + Source
    else Operands := Dest + ', ' + VectorName(Vex.Vvvv, Bits) + ', ' + Source;
    if ImmBytes <> 0 then Operands := Operands + ', $' + IntToHex(U, 2);
    Result := FinishDecodeOnly(Code, BaseAddress, Offset, EndPos, Name, Operands, Extension, Info);
    if Result then
    begin
      if Unary then Info.Operands := TArray<TNativeAsmDisasmOperand>.Create(DstOperand, SrcOperand)
      else Info.Operands := TArray<TNativeAsmDisasmOperand>.Create(DstOperand, VvvvOperand, SrcOperand);
      if ImmBytes <> 0 then
      begin
        SetLength(Info.Operands, Length(Info.Operands) + 1);
        Info.Operands[High(Info.Operands)] := StructuredImmediate(Code, RM.EndPos, ImmBytes, False);
      end;
      Info.OperandsComplete := True;
      Info.Encoding.Kind := dekVex;
      Info.Encoding.OpcodeMap := Vex.Map;
      Info.Encoding.W := Vex.W;
      Info.Encoding.VectorBits := Bits;
      Info.Encoding.Has67 := Prefix.Has67;
      Info.Encoding.HasModRM := True;
      Info.Encoding.ModRM := Code[Vex.OpcodePos + 1];
    end;
    Exit;
  end;
  if not DecodeEvex(Code, Prefix.Next, Evex) or (Evex.Map <> 2) or not (Evex.PP in [2, 3]) or (Evex.W <> 0) or (Evex.LL > 2) or (Code[Evex.OpcodePos] <> $DA) then Exit;
  if (Evex.MaskID <> 0) or Evex.Zeroing or Evex.BBit then Exit;
  if (Mode = dm32) and (Evex.R or Evex.R4 or Evex.X or Evex.B or Evex.V4) then Exit;
  if Evex.OpcodePos + 1 >= Length(Code) then Exit;
  D := Default(TEvexDbForm);
  D.OpcodeMap := TDbOpcodeMapEx(Evex.Map);
  D.Opcode := $DA;
  if Evex.PP = 2 then begin Name := 'vsm4key4'; D.MandatoryPrefix := mpF3; end
  else begin Name := 'vsm4rnds4'; D.MandatoryPrefix := mpF2; end;
  D.W := dbw0;
  D.VectorLength := TDbVectorLength(Ord(dbvl128) + Evex.LL);
  D.RegisterLength := D.VectorLength;
  D.RmRegisterLength := D.VectorLength;
  D.RmSize := TX86MemorySize(Ord(xms128) + Evex.LL);
  D.TupleScale := 16 shl Evex.LL;
  D.Layout := eolRvm;
  if (Code[Evex.OpcodePos + 1] and $C0) = $C0 then D.RmKind := ermRegister else D.RmKind := ermMemory;
  if not EvexMatches(Code, -1, Evex, ((Mode = dm32) and not Prefix.Has67) or ((Mode = dm64) and Prefix.Has67), C, Mode = dm32, (Mode = dm32) and Prefix.Has67, Prefix.Segment, @D) then Exit;
  C.RM.Segment := Prefix.Segment;
  C.Prefix := Prefix;
  FormatEvexText(Code, C, Operands, @D, Name);
  Result := FinishDecodeOnly(Code, BaseAddress, Offset, C.EndPos, Name, Operands, 'AVX10.2-SM4', Info);
  if Result then
  begin
    FillStructuredEncoding(Code, C, Info.Encoding);
    Info.Encoding.VectorBits := EvexLengthBits(D.VectorLength);
    Info.Operands := StructuredEvexOperand(Code, C, D);
    Info.OperandsComplete := True;
  end;
end;

function TryDecodeOnlyApxRex2(const Code: TBytes; BaseAddress: NativeUInt; Offset: Integer; out Info: TNativeAsmDisasmInstruction): Boolean;
const
  AluNames: array[0..7] of string = ('add', 'or', 'adc', 'sbb', 'and', 'sub', 'xor', 'cmp');
  ConditionNames: array[0..15] of string = ('o', 'no', 'b', 'ae', 'e', 'ne', 'be', 'a', 's', 'ns', 'p', 'np', 'l', 'ge', 'le', 'g');
var
  Prefix: TDecodePrefix;
  RM: TDecodedRM;
  P, Op, Payload, Bits, SourceBits, ImmBytes, EndPos, RegIndex, Group, RegHigh: Integer;
  Name, Operands, Source, Dest: string;
  A, B: TNativeAsmDisasmOperand;
  U: UInt64;
  HasModRM, RegFirst, HasImm, IsByte: Boolean;
  function WidthName(Width: Integer): string;
  begin
    case Width of
      8: Result := 'byte ptr ';
      16: Result := 'word ptr ';
      32: Result := 'dword ptr ';
      64: Result := 'qword ptr ';
    else Result := '';
    end;
  end;
  function RmText(Width: Integer): string;
  begin
    if RM.IsRegister then Result := GpRegName(RM.RmField, Width, True)
    else Result := FormatMemoryEx(RM, WidthName(Width), '');
  end;
  function RmOperand(Width: Integer): TNativeAsmDisasmOperand;
  begin
    if RM.IsRegister then Result := StructuredRegister(drkGp, RM.RmField, Width)
    else Result := StructuredMemory(RM, Width);
  end;
begin
  Result := False;
  Prefix := DecodePrefixes32(Code, Offset);
  if Prefix.HasF0 or Prefix.HasF2 or Prefix.HasF3 or (Prefix.Next - Offset > 6) then Exit;
  if (Prefix.Next < Offset) or (Prefix.Next + 2 >= Length(Code)) or (Code[Prefix.Next] <> $D5) then Exit;
  Payload := Code[Prefix.Next + 1];
  P := Prefix.Next + 2;
  Op := Code[P];
  Bits := 32;
  if Prefix.Has66 then Bits := 16 else if (Payload and $08) <> 0 then Bits := 64;
  Name := '';
  HasModRM := True;
  RegFirst := False;
  HasImm := False;
  IsByte := False;
  ImmBytes := 0;
  SourceBits := Bits;
  if (Payload and $80) <> 0 then
  begin
    if (Op >= $40) and (Op <= $4F) then
    begin
      Name := 'cmov' + ConditionNames[Op and 15];
      RegFirst := True;
      if Bits = 8 then Exit;
    end
    else if (Op >= $90) and (Op <= $9F) then
    begin
      Name := 'set' + ConditionNames[Op and 15];
      SourceBits := 8;
    end
    else
      case Op of
        $AF: begin Name := 'imul'; RegFirst := True; end;
        $B6, $B7: begin Name := 'movzx'; RegFirst := True; if Op = $B6 then SourceBits := 8 else SourceBits := 16; end;
        $BE, $BF: begin Name := 'movsx'; RegFirst := True; if Op = $BE then SourceBits := 8 else SourceBits := 16; end;
        $A3: begin Name := 'bt'; end;
        $AB: begin Name := 'bts'; end;
        $B3: begin Name := 'btr'; end;
        $BB: begin Name := 'btc'; end;
        $B1: begin Name := 'cmpxchg'; end;
        $C1: begin Name := 'xadd'; end;
      end;
    if (Name = 'movzx') or (Name = 'movsx') then
      if Bits <= SourceBits then Exit;
  end
  else
  begin
    if (Op <= $3B) and ((Op and 7) <= 3) then
    begin
      Name := AluNames[Op shr 3];
      RegFirst := (Op and 2) <> 0;
      IsByte := (Op and 1) = 0;
    end
    else if (Op >= $50) and (Op <= $5F) then
    begin
      if ((Payload and $6E) <> 0) or ((Payload and $08) <> 0) then Exit;
      HasModRM := False;
      if Op < $58 then Name := 'push' else Name := 'pop';
      if Prefix.Has66 then Bits := 16 else Bits := 64;
    end
    else if (Op >= $B8) and (Op <= $BF) then
    begin
      if (Payload and $66) <> 0 then Exit;
      Name := 'mov';
      HasModRM := False;
      HasImm := True;
      if Bits = 16 then ImmBytes := 2 else if Bits = 64 then ImmBytes := 8 else ImmBytes := 4;
    end
    else
      case Op of
        $88, $89, $8A, $8B: begin Name := 'mov'; RegFirst := (Op and 2) <> 0; IsByte := (Op and 1) = 0; end;
        $8D: begin Name := 'lea'; RegFirst := True; end;
        $84, $85: begin Name := 'test'; IsByte := Op = $84; end;
        $86, $87: begin Name := 'xchg'; IsByte := Op = $86; end;
        $63: begin if (Payload and $08) = 0 then Exit; Name := 'movsxd'; RegFirst := True; end;
        $80, $81, $83: begin HasImm := True; if Op = $80 then IsByte := True; if Op = $81 then begin if Bits = 16 then ImmBytes := 2 else ImmBytes := 4; end else ImmBytes := 1; end;
        $F6, $F7: begin if Op = $F6 then IsByte := True; end;
        $FE, $FF: begin if Op = $FE then IsByte := True; end;
      end;
  end;
  if not HasModRM then
  begin
    RegIndex := (Op and 7) or ((Payload and 1) shl 3) or (Payload and $10);
    EndPos := P + 1 + ImmBytes;
    if (EndPos > Length(Code)) or (EndPos - Offset > 15) then Exit;
    Operands := GpRegName(RegIndex, Bits, True);
    A := StructuredRegister(drkGp, RegIndex, Bits);
    if HasImm then
    begin
      if not ReadUnsigned(Code, P + 1, ImmBytes, U) then Exit;
      Operands := Operands + ', $' + IntToHex(U, 1);
    end;
    if not FinishDecodeOnly(Code, BaseAddress, Offset, EndPos, Name, Operands, 'APX-REX2', Info) then Exit;
    SetLength(Info.Operands, 1 + Ord(HasImm));
    Info.Operands[0] := A;
    if HasImm then Info.Operands[1] := StructuredImmediate(Code, P + 1, ImmBytes, False);
  end
  else
  begin
    if not ParseRMEx(Code, P + 1, (Payload and $04) <> 0, (Payload and $02) <> 0, (Payload and 1) <> 0, False, RM) then Exit;
    RegHigh := (Payload and $40) shr 2;
    Inc(RM.RegField, RegHigh);
    if RM.IsRegister then Inc(RM.RmField, Payload and $10)
    else
    begin
      if RM.HasBase then Inc(RM.BaseReg, Payload and $10);
      if RM.HasIndex then Inc(RM.IndexReg, (Payload and $20) shr 1)
      else if RM.HasSib and ((Code[P + 2] and $38) = $20) and ((Payload and $20) <> 0) then
      begin
        RM.HasIndex := True;
        RM.IndexReg := 20;
      end;
    end;
    RM.Address32 := Prefix.Has67;
    RM.Segment := Prefix.Segment;
    if Prefix.Has67 then RM.RipRelative := False;
    if (Prefix.Segment <> '') and RM.IsRegister then Exit;
    if IsByte then Bits := 8;
    if Name = 'movsxd' then SourceBits := 32 else if SourceBits = 32 then SourceBits := Bits;
    if (Payload and $80) <> 0 then
    begin
      if (Op >= $90) and (Op <= $9F) then
      begin
        if RM.RegField <> 0 then Exit;
        Operands := RmText(8);
        A := RmOperand(8);
        B := Default(TNativeAsmDisasmOperand);
      end
      else
      begin
        if (Name = '') or (Bits < SourceBits) then Exit;
        Dest := GpRegName(RM.RegField, Bits, True);
        Source := RmText(SourceBits);
        A := StructuredRegister(drkGp, RM.RegField, Bits);
        B := RmOperand(SourceBits);
        if RegFirst then Operands := Dest + ', ' + Source else Operands := Source + ', ' + Dest;
      end;
    end
    else
    begin
      Group := (Code[P + 1] shr 3) and 7;
      if Op in [$80, $81, $83, $F6, $F7, $FE, $FF] then
      begin
        if (Payload and $44) <> 0 then Exit;
        if Op in [$80, $81, $83] then Name := AluNames[Group]
        else if Op in [$F6, $F7] then
        begin
          case Group of
            0: begin Name := 'test'; HasImm := True; if IsByte then ImmBytes := 1 else if Bits = 16 then ImmBytes := 2 else ImmBytes := 4; end;
            2: Name := 'not';
            3: Name := 'neg';
          end;
        end
        else if (Op = $FE) and (Group <= 1) then
        begin
          if Group = 0 then Name := 'inc' else Name := 'dec';
        end
        else if Op = $FF then
          case Group of
            0: Name := 'inc';
            1: Name := 'dec';
            2: begin Name := 'call'; Bits := 64; end;
            4: begin Name := 'jmp'; Bits := 64; end;
            6: begin Name := 'push'; Bits := 64; if Prefix.Has66 then Bits := 16; end;
          end;
        if Name = '' then Exit;
        Operands := RmText(Bits);
        A := RmOperand(Bits);
        B := Default(TNativeAsmDisasmOperand);
      end
      else
      begin
        if Name = '' then Exit;
        if Name = 'lea' then
        begin
          if RM.IsRegister then Exit;
          Source := FormatMemoryEx(RM, '', '');
          B := StructuredMemory(RM, 0);
        end
        else begin Source := RmText(SourceBits); B := RmOperand(SourceBits); end;
        Dest := GpRegName(RM.RegField, Bits, True);
        A := StructuredRegister(drkGp, RM.RegField, Bits);
        if RegFirst then Operands := Dest + ', ' + Source else Operands := Source + ', ' + Dest;
        if not RegFirst then begin A := B; B := StructuredRegister(drkGp, RM.RegField, Bits); end;
      end;
    end;
    EndPos := RM.EndPos + ImmBytes;
    if (EndPos > Length(Code)) or (EndPos - Offset > 15) then Exit;
    if HasImm then
    begin
      if not ReadUnsigned(Code, RM.EndPos, ImmBytes, U) then Exit;
      Operands := Operands + ', $' + IntToHex(U, 1);
    end;
    if not FinishDecodeOnly(Code, BaseAddress, Offset, EndPos, Name, Operands, 'APX-REX2', Info) then Exit;
    if (Op in [$80, $81, $83, $F6, $F7, $FE, $FF]) or (((Payload and $80) <> 0) and (Op >= $90) and (Op <= $9F)) then
    begin
      SetLength(Info.Operands, 1 + Ord(HasImm));
      Info.Operands[0] := A;
      if HasImm then Info.Operands[1] := StructuredImmediate(Code, RM.EndPos, ImmBytes, Op = $83);
    end
    else
    begin
      SetLength(Info.Operands, 2);
      Info.Operands[0] := A;
      Info.Operands[1] := B;
    end;
  end;
  Info.OperandsComplete := True;
  Info.Encoding.Kind := dekRex2;
  Info.Encoding.Rex2 := Payload;
  Info.Encoding.W := Ord((Payload and $08) <> 0);
  Info.Encoding.Has66 := Prefix.Has66;
  Info.Encoding.Has67 := Prefix.Has67;
  Info.Encoding.OpcodeMap := Ord((Payload and $80) <> 0);
  Info.Encoding.HasModRM := HasModRM;
  if HasModRM then Info.Encoding.ModRM := Code[P + 1];
  Result := True;
end;

function TryDecodeOnlyApxEvex(const Code: TBytes; BaseAddress: NativeUInt; Offset: Integer; out Info: TNativeAsmDisasmInstruction): Boolean;
const
  AluNames: array[0..7] of string = ('add', 'or', 'adc', 'sbb', 'and', 'sub', 'xor', '');
  ShiftNames: array[0..7] of string = ('rol', 'ror', '', '', 'shl', 'shr', '', 'sar');
var
  Prefix: TDecodePrefix;
  RM: TDecodedRM;
  P, P0, P1, P2, Op, Bits, ImmBytes, EndPos, DestIndex, Group, BaseOpcode, RegHigh, RMHigh, IndexHigh: Integer;
  Name, Operands, Source1, Source2, SizeText: string;
  A, B, C: TNativeAsmDisasmOperand;
  HasImmediate, HasSecondSource, IsShift, NoFlags, RegFirst, HasCl: Boolean;
  function WidthName(Width: Integer): string;
  begin
    case Width of
      8: Result := 'byte ptr ';
      16: Result := 'word ptr ';
      32: Result := 'dword ptr ';
      64: Result := 'qword ptr ';
    else Result := '';
    end;
  end;
  function RMText: string;
  begin
    if RM.IsRegister then Result := GpRegName(RM.RmField, Bits, True)
    else Result := FormatMemoryEx(RM, WidthName(Bits), '');
  end;
  function RMOperand: TNativeAsmDisasmOperand;
  begin
    if RM.IsRegister then Result := StructuredRegister(drkGp, RM.RmField, Bits)
    else Result := StructuredMemory(RM, Bits);
  end;
begin
  Result := False;
  Prefix := DecodePrefixes32(Code, Offset);
  if Prefix.Has66 or Prefix.HasF0 or Prefix.HasF2 or Prefix.HasF3 or (Prefix.Rex <> 0) or (Prefix.Next - Offset > 6) then Exit;
  P := Prefix.Next;
  if (P < Offset) or (P + 5 >= Length(Code)) or (Code[P] <> $62) then Exit;
  P0 := Code[P + 1];
  P1 := Code[P + 2];
  P2 := Code[P + 3];
  if ((P0 and 7) <> 4) or ((P1 and 3) > 1) or ((P2 and $E3) <> 0) or ((P2 and $10) = 0) then Exit;
  if ((P1 and 1) <> 0) and ((P1 and $80) <> 0) then Exit;
  NoFlags := (P2 and 4) <> 0;
  DestIndex := ((not (P1 shr 3)) and 15) or (Ord((P2 and 8) = 0) shl 4);
  Op := Code[P + 4];
  Bits := 32;
  if (P1 and 1) <> 0 then Bits := 16 else if (P1 and $80) <> 0 then Bits := 64;
  Name := '';
  HasImmediate := False;
  HasSecondSource := False;
  IsShift := False;
  HasCl := False;
  ImmBytes := 0;
  RegFirst := False;
  BaseOpcode := Op and $F8;
  if (BaseOpcode <= $30) and ((Op and 7) <= 3) then
  begin
    Name := AluNames[Op shr 3];
    RegFirst := (Op and 2) <> 0;
    HasSecondSource := True;
    if (Op and 1) = 0 then Bits := 8;
  end
  else if Op in [$80, $81, $83] then
  begin
    HasImmediate := True;
    if Op = $80 then Bits := 8;
    if Op = $81 then begin if Bits = 16 then ImmBytes := 2 else ImmBytes := 4; end else ImmBytes := 1;
  end
  else if Op in [$F6, $F7, $FE, $FF] then
  begin
    if Op in [$F6, $FE] then Bits := 8;
  end
  else if Op in [$C0, $C1, $D0, $D1, $D2, $D3] then
  begin
    IsShift := True;
    if Op in [$C0, $D0, $D2] then Bits := 8;
    HasImmediate := Op in [$C0, $C1, $D0, $D1];
    HasCl := Op in [$D2, $D3];
    if Op in [$C0, $C1] then ImmBytes := 1;
  end
  else if Op = $AF then
  begin
    Name := 'imul';
    RegFirst := True;
    HasSecondSource := True;
  end;
  if (Name = '') and not (Op in [$80, $81, $83, $F6, $F7, $FE, $FF, $C0, $C1, $D0, $D1, $D2, $D3]) then Exit;
  if not ParseRMEx(Code, P + 5, (P0 and $80) = 0, (P0 and $40) = 0, (P0 and $20) = 0, False, RM) then Exit;
  RegHigh := Ord((P0 and $10) = 0) shl 4;
  RMHigh := Ord((P0 and 8) <> 0) shl 4;
  IndexHigh := Ord((P1 and 4) = 0) shl 4;
  Inc(RM.RegField, RegHigh);
  if RM.IsRegister then Inc(RM.RmField, RMHigh)
  else
  begin
    if RM.HasBase then Inc(RM.BaseReg, RMHigh);
    if RM.HasIndex then Inc(RM.IndexReg, IndexHigh)
    else if RM.HasSib and (IndexHigh <> 0) and ((Code[P + 6] and $38) = $20) then
    begin
      RM.HasIndex := True;
      RM.IndexReg := 20;
    end;
  end;
  RM.Address32 := Prefix.Has67;
  RM.Segment := Prefix.Segment;
  if Prefix.Has67 then RM.RipRelative := False;
  if (Prefix.Segment <> '') and RM.IsRegister then Exit;
  if Op in [$80, $81, $83, $F6, $F7, $FE, $FF, $C0, $C1, $D0, $D1, $D2, $D3] then
  begin
    if (RM.RegField <> ((Code[P + 5] shr 3) and 7)) then Exit;
    Group := (Code[P + 5] shr 3) and 7;
    if Op in [$80, $81, $83] then Name := AluNames[Group]
    else if Op in [$F6, $F7] then
    begin
      if Group = 2 then Name := 'not' else if Group = 3 then Name := 'neg';
    end
    else if Op in [$FE, $FF] then
    begin
      if Group = 0 then Name := 'inc' else if Group = 1 then Name := 'dec';
    end
    else if IsShift then Name := ShiftNames[Group];
    if Name = '' then Exit;
  end;
  if NoFlags and ((Name = 'adc') or (Name = 'sbb') or (Name = 'not')) then Exit;
  if (Bits = 8) and ((P1 and $81) <> 0) then Exit;
  EndPos := RM.EndPos + ImmBytes;
  if (EndPos > Length(Code)) or (EndPos - Offset > 15) then Exit;
  SizeText := GpRegName(DestIndex, Bits, True);
  A := StructuredRegister(drkGp, DestIndex, Bits);
  B := RMOperand;
  Source1 := RMText;
  Source2 := '';
  C := Default(TNativeAsmDisasmOperand);
  if HasSecondSource then
  begin
    Source2 := GpRegName(RM.RegField, Bits, True);
    C := StructuredRegister(drkGp, RM.RegField, Bits);
    if RegFirst then
    begin
      Source2 := Source1;
      C := B;
      Source1 := GpRegName(RM.RegField, Bits, True);
      B := StructuredRegister(drkGp, RM.RegField, Bits);
    end;
  end;
  if HasImmediate then
  begin
    if Op in [$D0, $D1] then
    begin
      Source2 := '1';
      C := Default(TNativeAsmDisasmOperand);
      C.Kind := dokImmediate;
      C.WidthBits := 8;
      C.Immediate := 1;
    end
    else
    begin
      Source2 := ImmediateTextRaw(Code, RM.EndPos, ImmBytes);
      C := StructuredImmediate(Code, RM.EndPos, ImmBytes, Op = $83);
    end;
  end;
  if HasCl then
  begin
    Source2 := 'cl';
    C := StructuredRegister(drkGp, 1, 8);
  end;
  Operands := SizeText + ', ' + Source1;
  if HasSecondSource or HasImmediate or HasCl then Operands := Operands + ', ' + Source2;
  if not FinishDecodeOnly(Code, BaseAddress, Offset, EndPos, Name, Operands, 'APX-EVEX-NDD', Info) then Exit;
  SetLength(Info.Operands, 2 + Ord(HasSecondSource or HasImmediate or HasCl));
  Info.Operands[0] := A;
  Info.Operands[1] := B;
  if Length(Info.Operands) = 3 then Info.Operands[2] := C;
  Info.OperandsComplete := True;
  Info.Encoding.Kind := dekApxEvex;
  Info.Encoding.NonDestructive := True;
  Info.Encoding.NoFlags := NoFlags;
  Info.Encoding.OpcodeMap := 4;
  Info.Encoding.W := Byte((P1 shr 7) and 1);
  Info.Encoding.Has66 := (P1 and 1) <> 0;
  Info.Encoding.Has67 := Prefix.Has67;
  Info.Encoding.HasModRM := True;
  Info.Encoding.ModRM := Code[P + 5];
  if NoFlags then Info.Text := '{nf} ' + Info.Text;
  Result := True;
end;

function TryDecodeOnly32Extended(const Code: TBytes; BaseAddress: NativeUInt; Offset: Integer; out Info: TNativeAsmDisasmInstruction): Boolean;
const
  FloatOps: array[0..7] of string = ('fadd', 'fmul', 'fcom', 'fcomp', 'fsub', 'fsubr', 'fdiv', 'fdivr');
  IntOps: array[0..7] of string = ('fiadd', 'fimul', 'ficom', 'ficomp', 'fisub', 'fisubr', 'fidiv', 'fidivr');
  StackMath: array[0..7] of string = ('fadd', 'fmul', '', '', 'fsubr', 'fsub', 'fdivr', 'fdiv');
  StackPop: array[0..7] of string = ('faddp', 'fmulp', '', '', 'fsubrp', 'fsubp', 'fdivrp', 'fdivp');
  X87Singles: array[0..31] of string = ('fchs', 'fabs', '', '', 'ftst', 'fxam', '', '', 'fld1', 'fldl2t', 'fldl2e', 'fldpi', 'fldlg2', 'fldln2', 'fldz', '', 'f2xm1', 'fyl2x', 'fptan', 'fpatan', 'fxtract', 'fprem1', 'fdecstp', 'fincstp', 'fprem', 'fyl2xp1', 'fsqrt', 'fsincos', 'frndint', 'fscale', 'fsin', 'fcos');
var
  Pos, B, Op, Op2, Group, Width, Reg: Integer;
  Prefix66, Prefix67, PrefixLock, PrefixF2, PrefixF3: Boolean;
  Segment, Name, Operands, Left, Right, SizeName: string;
  RM: TDecodedRM;
  U: UInt64;
  function TakeRM: Boolean;
  begin
    Result := Parse32RM(Code, Pos, Prefix67, RM);
    if Result then Pos := RM.EndPos;
  end;
  function MemName(Bits: Integer): string;
  begin
    case Bits of
      16: SizeName := 'word ptr ';
      32: SizeName := 'dword ptr ';
      48: SizeName := 'fword ptr ';
      64: SizeName := 'qword ptr ';
      80: SizeName := 'tbyte ptr ';
      112: SizeName := 'm14byte ptr ';
      224: SizeName := 'm28byte ptr ';
      512: SizeName := 'm512byte ptr ';
      752: SizeName := 'm94byte ptr ';
      864: SizeName := 'm108byte ptr ';
    else
      SizeName := '';
    end;
    Result := Format32Memory(RM, Prefix67, SizeName, Segment);
  end;
  function GprRM(Bits: Integer): string;
  begin
    if RM.IsRegister then Result := GpRegName(RM.RmField, Bits, False) else Result := MemName(Bits);
  end;
  function StName(Index: Integer): string;
  begin
    Result := 'st(' + IntToStr(Index) + ')';
  end;
begin
  Result := False;
  Pos := Offset;
  Prefix66 := False;
  Prefix67 := False;
  PrefixLock := False;
  PrefixF2 := False;
  PrefixF3 := False;
  Segment := '';
  while (Pos < Length(Code)) and (Pos - Offset < 15) do
  begin
    B := Code[Pos];
    case B of
      $66: Prefix66 := True;
      $67: Prefix67 := True;
      $F0: PrefixLock := True;
      $F2: PrefixF2 := True;
      $F3: PrefixF3 := True;
      $26: Segment := 'es:';
      $2E: Segment := 'cs:';
      $36: Segment := 'ss:';
      $3E: Segment := 'ds:';
      $64: Segment := 'fs:';
      $65: Segment := 'gs:';
    else
      Break;
    end;
    Inc(Pos);
  end;
  if PrefixF2 or PrefixF3 or (Pos >= Length(Code)) then Exit;
  Op := Code[Pos];
  Inc(Pos);
  Name := '';
  Operands := '';
  if Op in [$D8..$DF] then
  begin
    if not TakeRM then Exit;
    Group := RM.RegField;
    Reg := RM.RmField;
    if Prefix66 and (RM.IsRegister or not (((Op = $D9) and (Group in [4, 6])) or ((Op = $DD) and (Group in [4, 6])))) then Exit;
    if not RM.IsRegister then
    begin
      case Op of
        $D8, $DC: Name := FloatOps[Group];
        $DA, $DE: Name := IntOps[Group];
        $D9: case Group of
          0: Name := 'fld';
          2: Name := 'fst';
          3: Name := 'fstp';
          4: Name := 'fldenv';
          5: Name := 'fldcw';
          6: Name := 'fnstenv';
          7: Name := 'fnstcw';
        end;
        $DB: case Group of
          0: Name := 'fild';
          1: Name := 'fisttp';
          2: Name := 'fist';
          3: Name := 'fistp';
          5: Name := 'fld';
          7: Name := 'fstp';
        end;
        $DD: case Group of
          0: Name := 'fld';
          1: Name := 'fisttp';
          2: Name := 'fst';
          3: Name := 'fstp';
          4: Name := 'frstor';
          6: Name := 'fnsave';
          7: Name := 'fnstsw';
        end;
        $DF: case Group of
          0: Name := 'fild';
          1: Name := 'fisttp';
          2: Name := 'fist';
          3: Name := 'fistp';
          4: Name := 'fbld';
          5: Name := 'fild';
          6: Name := 'fbstp';
          7: Name := 'fistp';
        end;
      end;
      if Name = '' then Exit;
      case Op of
        $D8: Width := 32;
        $DC: Width := 64;
        $DA: Width := 32;
        $DE: Width := 16;
        $D9: if Group in [4, 6] then begin if Prefix66 then Width := 112 else Width := 224; end
             else if Group in [5, 7] then Width := 16 else Width := 32;
        $DB: if Group in [5, 7] then Width := 80 else Width := 32;
        $DD: if Group in [4, 6] then begin if Prefix66 then Width := 752 else Width := 864; end
             else if Group = 7 then Width := 16 else Width := 64;
        $DF: if Group in [4, 6] then Width := 80 else if Group in [5, 7] then Width := 64 else Width := 16;
      else
        Exit;
      end;
      Operands := MemName(Width);
    end
    else
    begin
      case Op of
        $D8:
          begin
            Name := FloatOps[Group];
            if Group in [2, 3] then Operands := StName(Reg) else Operands := 'st(0), ' + StName(Reg);
          end;
        $D9:
          begin
            if Group = 0 then begin Name := 'fld'; Operands := StName(Reg); end
            else if Group = 1 then begin Name := 'fxch'; Operands := StName(Reg); end
            else if (RM.RegField = 2) and (Reg = 0) then Name := 'fnop'
            else if Group = 2 then Exit;
            if Code[Pos - 1] >= $E0 then Name := X87Singles[Code[Pos - 1] - $E0];
          end;
        $DA:
          begin
            case Group of
              0: Name := 'fcmovb';
              1: Name := 'fcmove';
              2: Name := 'fcmovbe';
              3: Name := 'fcmovu';
              5: if Reg = 1 then Name := 'fucompp';
            end;
            if Group <= 3 then Operands := 'st(0), ' + StName(Reg);
          end;
        $DB:
          begin
            case Group of
              0: Name := 'fcmovnb';
              1: Name := 'fcmovne';
              2: Name := 'fcmovnbe';
              3: Name := 'fcmovnu';
              4: if Reg = 2 then Name := 'fnclex' else if Reg = 3 then Name := 'fninit';
              5: Name := 'fucomi';
              6: Name := 'fcomi';
            end;
            if Group in [0..3, 5, 6] then Operands := 'st(0), ' + StName(Reg);
          end;
        $DC:
          begin
            Name := StackMath[Group];
            Operands := StName(Reg) + ', st(0)';
          end;
        $DD:
          begin
            case Group of
              0: Name := 'ffree';
              2: Name := 'fst';
              3: Name := 'fstp';
              4: Name := 'fucom';
              5: Name := 'fucomp';
            end;
            Operands := StName(Reg);
          end;
        $DE:
          begin
            Name := StackPop[Group];
            Operands := StName(Reg) + ', st(0)';
            if (Group = 3) and (Reg = 1) then begin Name := 'fcompp'; Operands := ''; end;
          end;
        $DF:
          begin
            if (Group = 4) and (Reg = 0) then begin Name := 'fnstsw'; Operands := 'ax'; end
            else if Group = 5 then begin Name := 'fucomip'; Operands := 'st(0), ' + StName(Reg); end
            else if Group = 6 then begin Name := 'fcomip'; Operands := 'st(0), ' + StName(Reg); end;
          end;
      end;
      if Name = '' then Exit;
    end;
  end
  else if Op = $0F then
  begin
    if Pos >= Length(Code) then Exit;
    Op2 := Code[Pos];
    Inc(Pos);
    case Op2 of
      $06: Name := 'clts';
      $08: Name := 'invd';
      $09: Name := 'wbinvd';
      $0B: Name := 'ud2';
      $00, $01:
        begin
          if not TakeRM then Exit;
          Group := RM.RegField;
          if Op2 = $00 then
          begin
            case Group of
              0: Name := 'sldt';
              1: Name := 'str';
              2: Name := 'lldt';
              3: Name := 'ltr';
              4: Name := 'verr';
              5: Name := 'verw';
            end;
            Operands := GprRM(16);
          end
          else
          begin
            case Group of
              0: Name := 'sgdt';
              1: Name := 'sidt';
              2: Name := 'lgdt';
              3: Name := 'lidt';
              4: Name := 'smsw';
              6: Name := 'lmsw';
              7: Name := 'invlpg';
            end;
            if (Group in [0..3, 7]) and RM.IsRegister then Exit;
            if Group in [0..3] then Operands := MemName(48)
            else if Group = 7 then Operands := Format32Memory(RM, Prefix67, '', Segment)
            else Operands := GprRM(16);
          end;
        end;
      $02, $03:
        begin
          if not TakeRM then Exit;
          if Op2 = $02 then Name := 'lar' else Name := 'lsl';
          if Prefix66 then Width := 16 else Width := 32;
          Operands := GpRegName(RM.RegField, Width, False) + ', ' + GprRM(16);
        end;
      $18:
        begin
          if not TakeRM or RM.IsRegister then Exit;
          case RM.RegField of
            0: Name := 'prefetchnta';
            1: Name := 'prefetcht0';
            2: Name := 'prefetcht1';
            3: Name := 'prefetcht2';
          end;
          Operands := Format32Memory(RM, Prefix67, '', Segment);
        end;
      $20..$23:
        begin
          if not TakeRM or not RM.IsRegister or Prefix66 then Exit;
          if Op2 in [$20, $22] then
          begin
            if not (RM.RegField in [0, 2, 3, 4]) then Exit;
            Right := 'cr' + IntToStr(RM.RegField);
          end
          else Right := 'dr' + IntToStr(RM.RegField);
          Name := 'mov';
          Left := GpRegName(RM.RmField, 32, False);
          if Op2 in [$22, $23] then Operands := Right + ', ' + Left else Operands := Left + ', ' + Right;
        end;
      $A4, $A5, $AC, $AD:
        begin
          if not TakeRM then Exit;
          if Op2 in [$A4, $A5] then Name := 'shld' else Name := 'shrd';
          if Prefix66 then Width := 16 else Width := 32;
          Operands := GprRM(Width) + ', ' + GpRegName(RM.RegField, Width, False) + ', ';
          if Op2 in [$A4, $AC] then
          begin
            if not ReadUnsigned(Code, Pos, 1, U) then Exit;
            Inc(Pos);
            Operands := Operands + '$' + IntToHex(U, 2);
          end
          else Operands := Operands + 'cl';
        end;
      $B2, $B4, $B5:
        begin
          if not TakeRM or RM.IsRegister then Exit;
          case Op2 of
            $B2: Name := 'lss';
            $B4: Name := 'lfs';
            $B5: Name := 'lgs';
          end;
          if Prefix66 then Width := 16 else Width := 32;
          if Width = 16 then Operands := GpRegName(RM.RegField, Width, False) + ', ' + MemName(32)
          else Operands := GpRegName(RM.RegField, Width, False) + ', ' + MemName(48);
        end;
      $BC, $BD:
        begin
          if not TakeRM then Exit;
          if Op2 = $BC then Name := 'bsf' else Name := 'bsr';
          if Prefix66 then Width := 16 else Width := 32;
          Operands := GpRegName(RM.RegField, Width, False) + ', ' + GprRM(Width);
        end;
      $C7:
        begin
          if not TakeRM or RM.IsRegister or (RM.RegField <> 1) or Prefix66 then Exit;
          Name := 'cmpxchg8b';
          Operands := MemName(64);
        end;
      $AE:
        begin
          if not TakeRM then Exit;
          Group := RM.RegField;
          if RM.IsRegister then
          begin
            if Code[Pos - 1] = $E8 then Name := 'lfence'
            else if Code[Pos - 1] = $F0 then Name := 'mfence'
            else if Code[Pos - 1] = $F8 then Name := 'sfence';
          end
          else
          begin
            case Group of
              0: Name := 'fxsave';
              1: Name := 'fxrstor';
              2: Name := 'ldmxcsr';
              3: Name := 'stmxcsr';
              7: if Prefix66 then Name := 'clflushopt' else Name := 'clflush';
            end;
            if Group in [0, 1] then Operands := MemName(512)
            else if Group in [2, 3] then Operands := MemName(32)
            else if Name = 'clflushopt' then Operands := Format32Memory(RM, Prefix67, 'byte ptr ', Segment)
            else Operands := Format32Memory(RM, Prefix67, '', Segment);
          end;
        end;
    end;
  end;
  if (Name = '') or (Pos - Offset > 15) or (PrefixLock and (Name <> 'cmpxchg8b')) then Exit;
  Result := FinishDecodeOnly(Code, BaseAddress, Offset, Pos, Name, Operands, 'X86-32', Info);
  if Result and PrefixLock then Info.Text := 'lock ' + Info.Text;
end;

function TryDecodeOnly32Simd(const Code: TBytes; BaseAddress: NativeUInt; Offset: Integer; out Info: TNativeAsmDisasmInstruction): Boolean;
var
  Pos, Op, PP, B, SourceWidth, DestWidth, Group: Integer;
  Prefix67, PrefixLock, Address16, Reverse, GprSource, GprDest, Immediate: Boolean;
  Segment, Name, Left, Right, Operands, RegKind, MemorySize: string;
  RM: TDecodedRM;
  U: UInt64;
  function RegisterName(Index: Integer): string;
  begin
    Result := RegKind + IntToStr(Index);
  end;
  function SourceName: string;
  begin
    if GprSource and RM.IsRegister then Exit(GpRegName(RM.RmField, 32, False));
    if RM.IsRegister then Exit(RegisterName(RM.RmField));
    case SourceWidth of
      8: MemorySize := 'byte ptr ';
      16: MemorySize := 'word ptr ';
      32: MemorySize := 'dword ptr ';
      64: MemorySize := 'qword ptr ';
      128: MemorySize := 'xmmword ptr ';
    else
      Exit('');
    end;
    Result := Format32Memory(RM, Address16, MemorySize, Segment);
  end;
  function DestName: string;
  begin
    if GprDest and RM.IsRegister then Exit(GpRegName(RM.RmField, 32, False));
    if RM.IsRegister then Exit(RegisterName(RM.RmField));
    case DestWidth of
      32: MemorySize := 'dword ptr ';
      64: MemorySize := 'qword ptr ';
      128: MemorySize := 'xmmword ptr ';
    else
      Exit('');
    end;
    Result := Format32Memory(RM, Address16, MemorySize, Segment);
  end;
begin
  Result := False;
  Pos := Offset;
  PP := 0;
  Prefix67 := False;
  PrefixLock := False;
  Segment := '';
  while (Pos < Length(Code)) and (Pos - Offset < 15) do
  begin
    B := Code[Pos];
    if B = $67 then Prefix67 := True
    else if B = $F0 then PrefixLock := True
    else if B in [$66, $F2, $F3] then
    begin
      if PP <> 0 then Exit;
      if B = $66 then PP := 1 else if B = $F3 then PP := 2 else PP := 3;
    end
    else if B = $26 then Segment := 'es:'
    else if B = $2E then Segment := 'cs:'
    else if B = $36 then Segment := 'ss:'
    else if B = $3E then Segment := 'ds:'
    else if B = $64 then Segment := 'fs:'
    else if B = $65 then Segment := 'gs:'
    else Break;
    Inc(Pos);
  end;
  if PrefixLock or (Pos + 2 > Length(Code)) then Exit;
  if Code[Pos] <> $0F then Exit;
  Op := Code[Pos + 1];
  Inc(Pos, 2);
  Name := '';
  RegKind := 'xmm';
  SourceWidth := 128;
  DestWidth := 128;
  Reverse := False;
  GprSource := False;
  GprDest := False;
  Immediate := False;
  Address16 := Prefix67;
  case Op of
    $10, $11:
      begin
        case PP of
          0: Name := 'movups';
          1: Name := 'movupd';
          2: begin Name := 'movss'; SourceWidth := 32; DestWidth := 32; end;
          3: begin Name := 'movsd'; SourceWidth := 64; DestWidth := 64; end;
        end;
        Reverse := Op = $11;
      end;
    $28, $29:
      begin
        if PP > 1 then Exit;
        if PP = 0 then Name := 'movaps' else Name := 'movapd';
        Reverse := Op = $29;
      end;
    $2B:
      begin
        if PP > 1 then Exit;
        if PP = 0 then Name := 'movntps' else Name := 'movntpd';
        Reverse := True;
      end;
    $2E, $2F:
      begin
        if PP > 1 then Exit;
        if Op = $2E then Name := 'ucomis' else Name := 'comis';
        if PP = 0 then begin Name := Name + 's'; SourceWidth := 32; end
        else begin Name := Name + 'd'; SourceWidth := 64; end;
      end;
    $50:
      begin
        if PP > 1 then Exit;
        if PP = 0 then Name := 'movmskps' else Name := 'movmskpd';
      end;
    $51, $52, $53, $54..$59, $5C..$5F:
      begin
        case Op of
          $51: Name := 'sqrt';
          $52: Name := 'rsqrt';
          $53: Name := 'rcp';
          $54: Name := 'and';
          $55: Name := 'andn';
          $56: Name := 'or';
          $57: Name := 'xor';
          $58: Name := 'add';
          $59: Name := 'mul';
          $5C: Name := 'sub';
          $5D: Name := 'min';
          $5E: Name := 'div';
          $5F: Name := 'max';
        end;
        if Op in [$54..$57] then
        begin
          if PP > 1 then Exit;
          if PP = 0 then Name := Name + 'ps' else Name := Name + 'pd';
        end
        else
        begin
          if (Op in [$52, $53]) and (PP in [1, 3]) then Exit;
          case PP of
            0: Name := Name + 'ps';
            1: Name := Name + 'pd';
            2: begin Name := Name + 'ss'; SourceWidth := 32; end;
            3: begin Name := Name + 'sd'; SourceWidth := 64; end;
          end;
        end;
      end;
    $5A:
      begin
        case PP of
          0: begin Name := 'cvtps2pd'; SourceWidth := 64; end;
          1: begin Name := 'cvtpd2ps'; SourceWidth := 128; end;
          2: begin Name := 'cvtss2sd'; SourceWidth := 32; end;
          3: begin Name := 'cvtsd2ss'; SourceWidth := 64; end;
        end;
      end;
    $5B:
      begin
        case PP of
          0: Name := 'cvtdq2ps';
          1: Name := 'cvtps2dq';
          2: Name := 'cvttps2dq';
        else Exit;
        end;
      end;
    $6E, $7E:
      begin
        if PP > 1 then Exit;
        Name := 'movd';
        SourceWidth := 32;
        DestWidth := 32;
        GprSource := True;
        GprDest := True;
        Reverse := Op = $7E;
        if PP = 0 then RegKind := 'mm';
      end;
    $6F, $7F:
      begin
        case PP of
          0: begin Name := 'movq'; RegKind := 'mm'; SourceWidth := 64; DestWidth := 64; end;
          1: Name := 'movdqa';
          2: Name := 'movdqu';
        else Exit;
        end;
        Reverse := Op = $7F;
      end;
    $60..$6D:
      begin
        if PP > 1 then Exit;
        case Op of
          $60: Name := 'punpcklbw';
          $61: Name := 'punpcklwd';
          $62: Name := 'punpckldq';
          $63: Name := 'packsswb';
          $64: Name := 'pcmpgtb';
          $65: Name := 'pcmpgtw';
          $66: Name := 'pcmpgtd';
          $67: Name := 'packuswb';
          $68: Name := 'punpckhbw';
          $69: Name := 'punpckhwd';
          $6A: Name := 'punpckhdq';
          $6B: Name := 'packssdw';
          $6C: Name := 'punpcklqdq';
          $6D: Name := 'punpckhqdq';
        end;
        if (PP = 0) and (Op in [$6C, $6D]) then Exit;
        if PP = 0 then begin RegKind := 'mm'; SourceWidth := 64; if Op in [$60..$62] then SourceWidth := 32; end;
      end;
    $70:
      begin
        case PP of
          0: begin Name := 'pshufw'; RegKind := 'mm'; SourceWidth := 64; end;
          1: Name := 'pshufd';
          2: Name := 'pshufhw';
          3: Name := 'pshuflw';
        end;
        Immediate := True;
      end;
    $C4:
      begin
        if PP <> 0 then Exit;
        Name := 'pinsrw';
        RegKind := 'mm';
        SourceWidth := 16;
        GprSource := True;
        Immediate := True;
      end;
    $D7:
      begin
        if PP <> 0 then Exit;
        Name := 'pmovmskb';
        RegKind := 'mm';
      end;
    $E0, $E3..$E5, $F5, $F6:
      begin
        if PP <> 0 then Exit;
        case Op of
          $E0: Name := 'pavgb';
          $E3: Name := 'pavgw';
          $E4: Name := 'pmulhuw';
          $E5: Name := 'pmulhw';
          $F5: Name := 'pmaddwd';
          $F6: Name := 'psadbw';
        end;
        RegKind := 'mm';
        SourceWidth := 64;
      end;
    $74..$76:
      begin
        if PP > 1 then Exit;
        case Op of
          $74: Name := 'pcmpeqb';
          $75: Name := 'pcmpeqw';
          $76: Name := 'pcmpeqd';
        end;
        if PP = 0 then begin RegKind := 'mm'; SourceWidth := 64; end;
      end;
    $71..$73:
      begin
        if PP > 1 then Exit;
        Immediate := True;
        if PP = 0 then RegKind := 'mm';
      end;
    $C2:
      begin
        case PP of
          0: Name := 'cmpps';
          1: Name := 'cmppd';
          2: begin Name := 'cmpss'; SourceWidth := 32; end;
          3: begin Name := 'cmpsd'; SourceWidth := 64; end;
        end;
        Immediate := True;
      end;
    $C6:
      begin
        if PP > 1 then Exit;
        if PP = 0 then Name := 'shufps' else Name := 'shufpd';
        Immediate := True;
      end;
    $D1..$D5, $D8..$DF, $E1, $E2, $E8..$EF, $F1..$F4, $F8..$FE:
      begin
        if PP > 1 then Exit;
        case Op of
          $D1: Name := 'psrlw';
          $D2: Name := 'psrld';
          $D3: Name := 'psrlq';
          $D4: Name := 'paddq';
          $D5: Name := 'pmullw';
          $D8: Name := 'psubusb';
          $D9: Name := 'psubusw';
          $DA: Name := 'pminub';
          $DB: Name := 'pand';
          $DC: Name := 'paddusb';
          $DD: Name := 'paddusw';
          $DE: Name := 'pmaxub';
          $DF: Name := 'pandn';
          $E1: Name := 'psraw';
          $E2: Name := 'psrad';
          $E8: Name := 'psubsb';
          $E9: Name := 'psubsw';
          $EA: Name := 'pminsw';
          $EB: Name := 'por';
          $EC: Name := 'paddsb';
          $ED: Name := 'paddsw';
          $EE: Name := 'pmaxsw';
          $EF: Name := 'pxor';
          $F1: Name := 'psllw';
          $F2: Name := 'pslld';
          $F3: Name := 'psllq';
          $F4: Name := 'pmuludq';
          $F8: Name := 'psubb';
          $F9: Name := 'psubw';
          $FA: Name := 'psubd';
          $FB: Name := 'psubq';
          $FC: Name := 'paddb';
          $FD: Name := 'paddw';
          $FE: Name := 'paddd';
        end;
        if PP = 0 then begin RegKind := 'mm'; SourceWidth := 64; end;
      end;
  end;
  if (Name = '') and not (Op in [$71..$73]) then Exit;
  if not Parse32RM(Code, Pos, Address16, RM) then Exit;
  Pos := RM.EndPos;
  if (Op = $2B) and RM.IsRegister then Exit;
  if (Op = $D7) and not RM.IsRegister then Exit;
  if Op = $D7 then Operands := GpRegName(RM.RegField, 32, False) + ', ' + RegisterName(RM.RmField)
  else if (Op = $50) or (Op in [$71..$73]) then
  begin
    if not RM.IsRegister then Exit;
    if Op = $50 then
    begin
      Operands := GpRegName(RM.RegField, 32, False) + ', xmm' + IntToStr(RM.RmField);
    end
    else
    begin
      Group := RM.RegField;
      case Group of
        2: Name := 'psrl';
        3: if (Op = $73) and (PP = 1) then Name := 'psrldq' else Exit;
        4: Name := 'psra';
        6: Name := 'psll';
        7: if (Op = $73) and (PP = 1) then Name := 'pslldq' else Exit;
      else Exit;
      end;
      if (Group = 4) and (Op = $73) then Exit;
      if Group in [2, 4, 6] then
      begin
        if Op = $71 then Name := Name + 'w' else if Op = $72 then Name := Name + 'd' else Name := Name + 'q';
      end;
      Operands := RegisterName(RM.RmField);
    end;
  end
  else
  begin
    if Reverse then
    begin
      Left := DestName;
      Right := RegisterName(RM.RegField);
    end
    else
    begin
      Left := RegisterName(RM.RegField);
      Right := SourceName;
    end;
    Operands := Left + ', ' + Right;
  end;
  if Immediate then
  begin
    if not ReadUnsigned(Code, Pos, 1, U) then Exit;
    Operands := Operands + ', $' + IntToHex(U, 2);
    Inc(Pos);
  end;
  if Pos - Offset > 15 then Exit;
  Result := FinishDecodeOnly(Code, BaseAddress, Offset, Pos, Name, Operands, 'X86-32', Info);
end;

function TryDecodeOnly32ModernVex(const Code: TBytes; BaseAddress: NativeUInt; Offset: Integer; out Info: TNativeAsmDisasmInstruction): Boolean;
var
  Pos, B, Op, Map, PP, Bits, SourceBits, ImmBytes, Form: Integer;
  Address16, Scalar: Boolean;
  Segment, Name, Operands, Left, Right, SizeName, Extension: string;
  Vex: TVexPrefix;
  RM: TDecodedRM;
  U: UInt64;
  function MemSource: string;
  begin
    case SourceBits of
      8: SizeName := 'byte ptr ';
      16: SizeName := 'word ptr ';
      32: SizeName := 'dword ptr ';
      64: SizeName := 'qword ptr ';
      128: SizeName := 'xmmword ptr ';
      256: SizeName := 'ymmword ptr ';
    else Exit('');
    end;
    Result := Format32Memory(RM, Address16, SizeName, Segment);
  end;
begin
  Result := False;
  Pos := Offset;
  Address16 := False;
  Segment := '';
  while (Pos < Length(Code)) and (Pos - Offset < 15) do
  begin
    B := Code[Pos];
    case B of
      $67: Address16 := True;
      $26: Segment := 'es:';
      $2E: Segment := 'cs:';
      $36: Segment := 'ss:';
      $3E: Segment := 'ds:';
      $64: Segment := 'fs:';
      $65: Segment := 'gs:';
    else Break;
    end;
    Inc(Pos);
  end;
  if (Pos + 3 >= Length(Code)) or (Code[Pos] <> $C4) or ((Code[Pos + 1] and $C0) <> $C0) then Exit;
  if not DecodeVex(Code, Pos, Vex) or Vex.R or Vex.X or Vex.B then Exit;
  Map := Vex.Map;
  PP := Vex.PP;
  if not (Map in [2, 3]) then Exit;
  Op := Code[Vex.OpcodePos];
  Bits := 128 + 128 * Integer(Vex.L);
  SourceBits := Bits;
  Name := '';
  Extension := '';
  ImmBytes := 0;
  Form := 0;
  Scalar := False;
  if (Map = 2) and (PP = 1) and (((Op >= $98) and (Op <= $9F)) or ((Op >= $A8) and (Op <= $AF)) or ((Op >= $B8) and (Op <= $BF))) then
  begin
    Extension := 'FMA3';
    case Op and 7 of
      0, 1: Name := 'vfmadd';
      2, 3: Name := 'vfmsub';
      4, 5: Name := 'vfnmadd';
      6, 7: Name := 'vfnmsub';
    end;
    if (Op >= $98) and (Op <= $9F) then Name := Name + '132'
    else if (Op >= $A8) and (Op <= $AF) then Name := Name + '213'
    else Name := Name + '231';
    Scalar := (Op and 1) <> 0;
    if Scalar and (Vex.L <> 0) then Exit;
    if Scalar then
    begin
      if Vex.W = 0 then begin Name := Name + 'ss'; SourceBits := 32; end
      else begin Name := Name + 'sd'; SourceBits := 64; end;
    end
    else if Vex.W = 0 then Name := Name + 'ps' else Name := Name + 'pd';
  end
  else if (Map = 2) and (PP = 1) and (Op = $13) and (Vex.W = 0) and (Vex.EncodedVvvv = 15) then
  begin
    Name := 'vcvtph2ps';
    Extension := 'F16C';
    Form := 1;
    SourceBits := Bits div 2;
  end
  else if (Map = 3) and (PP = 1) and (Op = $1D) and (Vex.W = 0) and (Vex.EncodedVvvv = 15) then
  begin
    Name := 'vcvtps2ph';
    Extension := 'F16C';
    Form := 2;
    SourceBits := Bits div 2;
    ImmBytes := 1;
  end
  else if (Vex.W = 0) and (Vex.L = 0) then
  begin
    if (Map = 2) and (PP = 0) then
    begin
      case Op of
        $F2: begin Name := 'andn'; Form := 3; Extension := 'BMI1'; end;
        $F7: begin Name := 'bextr'; Form := 3; Extension := 'BMI1'; end;
        $F5: begin Name := 'bzhi'; Form := 3; Extension := 'BMI2'; end;
        $F3: begin
          Form := 4;
          Extension := 'BMI1';
        end;
      end;
    end
    else if (Map = 2) and (Op = $F6) and (PP = 3) then begin Name := 'mulx'; Form := 3; Extension := 'BMI2'; end
    else if (Map = 2) and (Op = $F5) and (PP in [2, 3]) then
    begin
      if PP = 2 then Name := 'pext' else Name := 'pdep';
      Form := 3;
      Extension := 'BMI2';
    end
    else if (Map = 2) and (Op = $F7) and (PP in [1, 2, 3]) then
    begin
      case PP of
        1: Name := 'shlx';
        2: Name := 'sarx';
        3: Name := 'shrx';
      end;
      Form := 3;
      Extension := 'BMI2';
    end
    else if (Map = 3) and (Op = $F0) and (PP = 3) and (Vex.EncodedVvvv = 15) then
    begin
      Name := 'rorx';
      Form := 5;
      ImmBytes := 1;
      Extension := 'BMI2';
    end;
  end;
  if (Name = '') and (Form <> 4) then Exit;
  if (Form <> 1) and (Form <> 2) and (Form <> 5) and (Vex.Vvvv >= 8) then Exit;
  if not Parse32RM(Code, Vex.OpcodePos + 1, Address16, RM) then Exit;
  if Form = 4 then
  begin
    case RM.RegField of
      1: Name := 'blsr';
      2: Name := 'blsmsk';
      3: Name := 'blsi';
    else Exit;
    end;
    if Vex.Vvvv >= 8 then Exit;
  end;
  Pos := RM.EndPos;
  if not ReadUnsigned(Code, Pos, ImmBytes, U) then Exit;
  Inc(Pos, ImmBytes);
  if Pos - Offset > 15 then Exit;
  if Form in [3, 4, 5] then
  begin
    if Form = 4 then Left := GpRegName(Vex.Vvvv, 32, False)
    else Left := GpRegName(RM.RegField, 32, False);
    if RM.IsRegister then Right := GpRegName(RM.RmField, 32, False)
    else begin SourceBits := 32; Right := MemSource; end;
    if Form = 3 then
    begin
      if Name = 'mulx' then Operands := Left + ', ' + GpRegName(Vex.Vvvv, 32, False) + ', ' + Right
      else if (Name = 'bextr') or (Name = 'andn') or (Name = 'bzhi') or (Name = 'pext') or (Name = 'pdep') or (Name = 'shlx') or (Name = 'shrx') or (Name = 'sarx') then
      begin
        if (Name = 'bextr') or (Name = 'bzhi') or (Name = 'shlx') or (Name = 'shrx') or (Name = 'sarx') then Operands := Left + ', ' + Right + ', ' + GpRegName(Vex.Vvvv, 32, False)
        else Operands := Left + ', ' + GpRegName(Vex.Vvvv, 32, False) + ', ' + Right;
      end;
    end
    else Operands := Left + ', ' + Right;
  end
  else if Form = 2 then
  begin
    Left := 'xmm' + IntToStr(RM.RmField);
    if not RM.IsRegister then Left := MemSource;
    if Vex.L = 0 then Right := 'xmm' + IntToStr(RM.RegField) else Right := 'ymm' + IntToStr(RM.RegField);
    Operands := Left + ', ' + Right;
  end
  else
  begin
    if Scalar or (Bits = 128) then Left := 'xmm' + IntToStr(RM.RegField)
    else Left := 'ymm' + IntToStr(RM.RegField);
    if RM.IsRegister then
    begin
      if (Form = 1) or Scalar or (Bits = 128) then Right := 'xmm' + IntToStr(RM.RmField)
      else Right := 'ymm' + IntToStr(RM.RmField);
    end
    else Right := MemSource;
    if Form = 1 then Operands := Left + ', ' + Right
    else if Scalar or (Bits = 128) then Operands := Left + ', xmm' + IntToStr(Vex.Vvvv) + ', ' + Right
    else Operands := Left + ', ymm' + IntToStr(Vex.Vvvv) + ', ' + Right;
  end;
  if ImmBytes <> 0 then Operands := Operands + ', $' + IntToHex(U, 2);
  Result := FinishDecodeOnly(Code, BaseAddress, Offset, Pos, Name, Operands, Extension, Info);
end;

function TryDecodeOnly32ModernLegacy(const Code: TBytes; BaseAddress: NativeUInt; Offset: Integer; out Info: TNativeAsmDisasmInstruction): Boolean;
var
  Pos, Op, PP, B, Map, ImmBytes, Form, SourceWidth: Integer;
  Address16, Mm, MemoryOnly, XmmZero: Boolean;
  Segment, Name, Left, Right, Operands, RegKind, MemKind, Extension: string;
  RM: TDecodedRM;
  U: UInt64;
  function SourceName: string;
  begin
    if RM.IsRegister then
    begin
      Exit(RegKind + IntToStr(RM.RmField));
    end;
    case SourceWidth of
      8: MemKind := 'byte ptr ';
      16: MemKind := 'word ptr ';
      32: MemKind := 'dword ptr ';
      64: MemKind := 'qword ptr ';
      128: MemKind := 'xmmword ptr ';
    else Exit('');
    end;
    Result := Format32Memory(RM, Address16, MemKind, Segment);
  end;
begin
  Result := False;
  Pos := Offset;
  PP := 0;
  Address16 := False;
  Segment := '';
  while (Pos < Length(Code)) and (Pos - Offset < 15) do
  begin
    B := Code[Pos];
    if B = $67 then Address16 := True
    else if B in [$66, $F2, $F3] then
    begin
      if PP <> 0 then Exit;
      if B = $66 then PP := 1 else if B = $F3 then PP := 2 else PP := 3;
    end
    else if B = $26 then Segment := 'es:'
    else if B = $2E then Segment := 'cs:'
    else if B = $36 then Segment := 'ss:'
    else if B = $3E then Segment := 'ds:'
    else if B = $64 then Segment := 'fs:'
    else if B = $65 then Segment := 'gs:'
    else Break;
    Inc(Pos);
  end;
  if Pos + 1 >= Length(Code) then Exit;
  if Code[Pos] <> $0F then Exit;
  Op := Code[Pos + 1];
  Inc(Pos, 2);
  Map := 1;
  if Op in [$38, $3A] then
  begin
    if Pos >= Length(Code) then Exit;
    if Op = $38 then Map := 2 else Map := 3;
    Op := Code[Pos];
    Inc(Pos);
  end;
  Name := '';
  Form := 0;
  ImmBytes := 0;
  SourceWidth := 128;
  XmmZero := False;
  MemoryOnly := False;
  Mm := False;
  Extension := 'SSE3';
  if Map = 1 then
  begin
    case Op of
      $12: if PP = 3 then begin Name := 'movddup'; SourceWidth := 64; end else if PP = 2 then Name := 'movsldup';
      $16: if PP = 2 then Name := 'movshdup';
      $F0: if PP = 3 then begin Name := 'lddqu'; MemoryOnly := True; end;
      $D0: if PP in [1, 3] then begin if PP = 1 then Name := 'addsubpd' else Name := 'addsubps'; end;
      $7C: if PP in [1, 3] then begin if PP = 1 then Name := 'haddpd' else Name := 'haddps'; end;
      $7D: if PP in [1, 3] then begin if PP = 1 then Name := 'hsubpd' else Name := 'hsubps'; end;
      $C5: if PP = 1 then begin Name := 'pextrw'; Form := 5; ImmBytes := 1; SourceWidth := 16; Extension := 'SSE2'; end;
      $B8: if PP = 2 then begin Name := 'popcnt'; Form := 1; SourceWidth := 32; Extension := 'POPCNT'; end;
      $BC: if PP = 2 then begin Name := 'tzcnt'; Form := 1; SourceWidth := 32; Extension := 'BMI1'; end;
      $BD: if PP = 2 then begin Name := 'lzcnt'; Form := 1; SourceWidth := 32; Extension := 'ABM'; end;
    end;
  end
  else if Map = 2 then
  begin
    if (Op in [$00..$0B, $1C..$1E]) and (PP in [0, 1]) then
    begin
      Extension := 'SSSE3';
      Mm := PP = 0;
      if Mm then SourceWidth := 64;
      case Op of
        $00: Name := 'pshufb';
        $01: Name := 'phaddw';
        $02: Name := 'phaddd';
        $03: Name := 'phaddsw';
        $04: Name := 'pmaddubsw';
        $05: Name := 'phsubw';
        $06: Name := 'phsubd';
        $07: Name := 'phsubsw';
        $08: Name := 'psignb';
        $09: Name := 'psignw';
        $0A: Name := 'psignd';
        $0B: Name := 'pmulhrsw';
        $1C: Name := 'pabsb';
        $1D: Name := 'pabsw';
        $1E: Name := 'pabsd';
      end;
    end
    else if PP = 1 then
    begin
      Extension := 'SSE4.1';
      case Op of
        $10: begin Name := 'pblendvb'; XmmZero := True; end;
        $14: begin Name := 'blendvps'; XmmZero := True; end;
        $15: begin Name := 'blendvpd'; XmmZero := True; end;
        $17: Name := 'ptest';
        $20..$25: begin
          case Op of
            $20: begin Name := 'pmovsxbw'; SourceWidth := 64; end;
            $21: begin Name := 'pmovsxbd'; SourceWidth := 32; end;
            $22: begin Name := 'pmovsxbq'; SourceWidth := 16; end;
            $23: begin Name := 'pmovsxwd'; SourceWidth := 64; end;
            $24: begin Name := 'pmovsxwq'; SourceWidth := 32; end;
            $25: begin Name := 'pmovsxdq'; SourceWidth := 64; end;
          end;
        end;
        $28: Name := 'pmuldq';
        $29: Name := 'pcmpeqq';
        $2B: Name := 'packusdw';
        $30..$35: begin
          case Op of
            $30: begin Name := 'pmovzxbw'; SourceWidth := 64; end;
            $31: begin Name := 'pmovzxbd'; SourceWidth := 32; end;
            $32: begin Name := 'pmovzxbq'; SourceWidth := 16; end;
            $33: begin Name := 'pmovzxwd'; SourceWidth := 64; end;
            $34: begin Name := 'pmovzxwq'; SourceWidth := 32; end;
            $35: begin Name := 'pmovzxdq'; SourceWidth := 64; end;
          end;
        end;
        $38: Name := 'pminsb';
        $39: Name := 'pminsd';
        $3A: Name := 'pminuw';
        $3B: Name := 'pminud';
        $3C: Name := 'pmaxsb';
        $3D: Name := 'pmaxsd';
        $3E: Name := 'pmaxuw';
        $3F: Name := 'pmaxud';
        $40: Name := 'pmulld';
        $41: Name := 'phminposuw';
        $37: begin Name := 'pcmpgtq'; Extension := 'SSE4.2'; end;
      end;
    end;
    if (PP = 3) and (Op in [$F0, $F1]) then
    begin
      Name := 'crc32';
      Form := 2;
      Extension := 'SSE4.2';
      SourceWidth := 8;
      if Op = $F1 then SourceWidth := 32;
    end;
  end
  else if Map = 3 then
  begin
    if Op = $0F then
    begin
      if not (PP in [0, 1]) then Exit;
      Name := 'palignr';
      Extension := 'SSSE3';
      Mm := PP = 0;
      if Mm then SourceWidth := 64;
    end
    else if PP = 1 then
    begin
      Extension := 'SSE4.1';
      case Op of
        $08: Name := 'roundps';
        $09: Name := 'roundpd';
        $0A: begin Name := 'roundss'; SourceWidth := 32; end;
        $0B: begin Name := 'roundsd'; SourceWidth := 64; end;
        $0C: Name := 'blendps';
        $0D: Name := 'blendpd';
        $0E: Name := 'pblendw';
        $14: begin Name := 'pextrb'; Form := 3; SourceWidth := 8; end;
        $15: begin Name := 'pextrw'; Form := 3; SourceWidth := 16; end;
        $16: begin Name := 'pextrd'; Form := 3; SourceWidth := 32; end;
        $20: begin Name := 'pinsrb'; Form := 4; SourceWidth := 8; end;
        $21: begin Name := 'insertps'; SourceWidth := 32; end;
        $22: begin Name := 'pinsrd'; Form := 4; SourceWidth := 32; end;
        $40: Name := 'dpps';
        $41: Name := 'dppd';
        $42: Name := 'mpsadbw';
        $60: begin Name := 'pcmpestrm'; Extension := 'SSE4.2'; end;
        $61: begin Name := 'pcmpestri'; Extension := 'SSE4.2'; end;
        $62: begin Name := 'pcmpistrm'; Extension := 'SSE4.2'; end;
        $63: begin Name := 'pcmpistri'; Extension := 'SSE4.2'; end;
      end;
    end;
    ImmBytes := 1;
  end;
  if Name = '' then Exit;
  if Mm then RegKind := 'mm' else RegKind := 'xmm';
  if (Form in [1, 2]) then RegKind := '';
  if not Parse32RM(Code, Pos, Address16, RM) then Exit;
  if MemoryOnly and RM.IsRegister then Exit;
  if (Form = 5) and not RM.IsRegister then Exit;
  Pos := RM.EndPos;
  if not ReadUnsigned(Code, Pos, ImmBytes, U) then Exit;
  Inc(Pos, ImmBytes);
  if Pos - Offset > 15 then Exit;
  if Form = 5 then
  begin
    Left := GpRegName(RM.RegField, 32, False);
    Right := 'xmm' + IntToStr(RM.RmField);
  end
  else if Form in [1, 2] then
  begin
    Left := GpRegName(RM.RegField, 32, False);
    if RM.IsRegister then begin if SourceWidth = 8 then Right := GpRegName(RM.RmField, 8, False) else Right := GpRegName(RM.RmField, 32, False); end else Right := SourceName;
  end
  else
  begin
    Left := RegKind + IntToStr(RM.RegField);
    if Form = 3 then
    begin
      if RM.IsRegister then Left := GpRegName(RM.RmField, 32, False) else begin if SourceWidth = 8 then MemKind := 'byte ptr ' else if SourceWidth = 16 then MemKind := 'word ptr ' else MemKind := 'dword ptr '; Left := Format32Memory(RM, Address16, MemKind, Segment); end;
      Right := RegKind + IntToStr(RM.RegField);
    end
    else if Form = 4 then
    begin
      Right := SourceName;
      if RM.IsRegister then Right := GpRegName(RM.RmField, 32, False);
    end
    else Right := SourceName;
  end;
  Operands := Left + ', ' + Right;
  if XmmZero then Operands := Operands + ', xmm0';
  if ImmBytes <> 0 then Operands := Operands + ', $' + IntToHex(U, 2);
  Result := FinishDecodeOnly(Code, BaseAddress, Offset, Pos, Name, Operands, Extension, Info);
end;

function TryDecodeOnly32Avx(const Code: TBytes; BaseAddress: NativeUInt; Offset: Integer; out Info: TNativeAsmDisasmInstruction): Boolean;
var
  Pos, Op, Map, PP, Bits, SourceBits, Kind, ImmBytes, B: Integer;
  Address16, Scalar, Store, MemoryOnly: Boolean;
  Segment, Name, Operands, Left, Right, SourceKind, SizeName, Extension: string;
  Vex: TVexPrefix;
  RM: TDecodedRM;
  U: UInt64;
  function VectorName(Index: Integer): string;
  begin
    if Scalar or (Bits = 128) then Result := 'xmm' + IntToStr(Index)
    else Result := 'ymm' + IntToStr(Index);
  end;
  function SourceName: string;
  begin
    if RM.IsRegister then
    begin
      if SourceKind <> '' then Exit(SourceKind + IntToStr(RM.RmField));
      Exit(VectorName(RM.RmField));
    end;
    case SourceBits of
      8: SizeName := 'byte ptr ';
      16: SizeName := 'word ptr ';
      32: SizeName := 'dword ptr ';
      64: SizeName := 'qword ptr ';
      128: SizeName := 'xmmword ptr ';
      256: SizeName := 'ymmword ptr ';
    else Exit('');
    end;
    Result := Format32Memory(RM, Address16, SizeName, Segment);
  end;
begin
  Result := False;
  Pos := Offset;
  Address16 := False;
  Segment := '';
  while (Pos < Length(Code)) and (Pos - Offset < 15) do
  begin
    B := Code[Pos];
    case B of
      $67: Address16 := True;
      $26: Segment := 'es:';
      $2E: Segment := 'cs:';
      $36: Segment := 'ss:';
      $3E: Segment := 'ds:';
      $64: Segment := 'fs:';
      $65: Segment := 'gs:';
    else Break;
    end;
    Inc(Pos);
  end;
  if Pos + 2 >= Length(Code) then Exit;
  if not (Code[Pos] in [$C4, $C5]) or ((Code[Pos + 1] and $C0) <> $C0) then Exit;
  if not DecodeVex(Code, Pos, Vex) or (Vex.Map > 3) or Vex.R or Vex.X or Vex.B or (Vex.W <> 0) then Exit;
  if (Vex.OpcodePos - Offset > 13) then Exit;
  Op := Code[Vex.OpcodePos];
  Map := Vex.Map;
  PP := Vex.PP;
  Bits := 128 + 128 * Integer(Vex.L);
  Scalar := False;
  Store := False;
  MemoryOnly := False;
  SourceBits := Bits;
  SourceKind := '';
  Kind := 0;
  Name := '';
  ImmBytes := 0;
  if Map = 1 then
  begin
    case Op of
      $77:
        begin
          if (PP <> 0) or (Vex.EncodedVvvv <> 15) then Exit;
          if Vex.L = 0 then Name := 'vzeroupper' else Name := 'vzeroall';
          Exit(FinishDecodeOnly(Code, BaseAddress, Offset, Vex.OpcodePos + 1, Name, '', 'AVX', Info));
        end;
      $10, $11, $28, $29, $6F, $7F:
        begin
          Kind := 1;
          Store := Op in [$11, $29, $7F];
          case Op of
            $10, $11: case PP of 0: Name := 'vmovups'; 1: Name := 'vmovupd'; end;
            $28, $29: case PP of 0: Name := 'vmovaps'; 1: Name := 'vmovapd'; end;
            $6F, $7F: case PP of 1: Name := 'vmovdqa'; 2: Name := 'vmovdqu'; end;
          end;
        end;
      $2B:
        begin
          Kind := 1;
          Store := True;
          MemoryOnly := True;
          case PP of 0: Name := 'vmovntps'; 1: Name := 'vmovntpd'; end;
        end;
      $51..$59, $5C..$5F:
        begin
          Kind := 0;
          case Op of
            $51: Name := 'vsqrt';
            $52: Name := 'vrsqrt';
            $53: Name := 'vrcp';
            $54: Name := 'vand';
            $55: Name := 'vandn';
            $56: Name := 'vor';
            $57: Name := 'vxor';
            $58: Name := 'vadd';
            $59: Name := 'vmul';
            $5C: Name := 'vsub';
            $5D: Name := 'vmin';
            $5E: Name := 'vdiv';
            $5F: Name := 'vmax';
          end;
          if (Op in [$52..$53]) and (PP in [1, 3]) then Exit;
          if (Op in [$54..$57]) and (PP > 1) then Exit;
          if PP = 0 then Name := Name + 'ps'
          else if PP = 1 then Name := Name + 'pd'
          else if PP = 2 then Name := Name + 'ss'
          else Name := Name + 'sd';
          Scalar := PP >= 2;
          if Scalar and (Vex.L <> 0) then Exit;
          if Scalar then if PP = 2 then SourceBits := 32 else SourceBits := 64;
          if (Op in [$51..$53]) and not Scalar then Kind := 1;
        end;
      $60..$6D, $74..$76, $D1..$D5, $D8..$DF, $E1..$E2, $E8..$EF, $F1..$F4, $F8..$FE:
        begin
          if PP <> 1 then Exit;
          case Op of
            $60: Name := 'vpunpcklbw';
            $61: Name := 'vpunpcklwd';
            $62: Name := 'vpunpckldq';
            $63: Name := 'vpacksswb';
            $64: Name := 'vpcmpgtb';
            $65: Name := 'vpcmpgtw';
            $66: Name := 'vpcmpgtd';
            $67: Name := 'vpackuswb';
            $68: Name := 'vpunpckhbw';
            $69: Name := 'vpunpckhwd';
            $6A: Name := 'vpunpckhdq';
            $6B: Name := 'vpackssdw';
            $6C: Name := 'vpunpcklqdq';
            $6D: Name := 'vpunpckhqdq';
            $74: Name := 'vpcmpeqb';
            $75: Name := 'vpcmpeqw';
            $76: Name := 'vpcmpeqd';
            $D1: Name := 'vpsrlw';
            $D2: Name := 'vpsrld';
            $D3: Name := 'vpsrlq';
            $D4: Name := 'vpaddq';
            $D5: Name := 'vpmullw';
            $D8: Name := 'vpsubusb';
            $D9: Name := 'vpsubusw';
            $DA: Name := 'vpminub';
            $DB: Name := 'vpand';
            $DC: Name := 'vpaddusb';
            $DD: Name := 'vpaddusw';
            $DE: Name := 'vpmaxub';
            $DF: Name := 'vpandn';
            $E1: Name := 'vpsraw';
            $E2: Name := 'vpsrad';
            $E8: Name := 'vpsubsb';
            $E9: Name := 'vpsubsw';
            $EA: Name := 'vpminsw';
            $EB: Name := 'vpor';
            $EC: Name := 'vpaddsb';
            $ED: Name := 'vpaddsw';
            $EE: Name := 'vpmaxsw';
            $EF: Name := 'vpxor';
            $F1: Name := 'vpsllw';
            $F2: Name := 'vpslld';
            $F3: Name := 'vpsllq';
            $F4: Name := 'vpmuludq';
            $F8: Name := 'vpsubb';
            $F9: Name := 'vpsubw';
            $FA: Name := 'vpsubd';
            $FB: Name := 'vpsubq';
            $FC: Name := 'vpaddb';
            $FD: Name := 'vpaddw';
            $FE: Name := 'vpaddd';
          end;
        end;
      $C6:
        begin
          if PP = 0 then Name := 'vshufps' else if PP = 1 then Name := 'vshufpd';
          Kind := 0;
          ImmBytes := 1;
        end;
      $70:
        begin
          case PP of
            1: Name := 'vpshufd';
            2: Name := 'vpshufhw';
            3: Name := 'vpshuflw';
          end;
          Kind := 1;
          ImmBytes := 1;
        end;
    end;
  end
  else if Map = 2 then
  begin
    if PP <> 1 then Exit;
    case Op of
      $00: Name := 'vpshufb';
      $16: Name := 'vpermps';
      $36: Name := 'vpermd';
      $40: Name := 'vpmulld';
      $58, $78, $79:
        begin
          Kind := 1;
          SourceKind := 'xmm';
          case Op of
            $58: begin Name := 'vpbroadcastd'; SourceBits := 32; end;
            $78: begin Name := 'vpbroadcastb'; SourceBits := 8; end;
            $79: begin Name := 'vpbroadcastw'; SourceBits := 16; end;
          end;
        end;
    end;
    if (Op in [$16, $36]) and (Vex.L = 0) then Exit;
  end
  else if Map = 3 then
  begin
    if PP <> 1 then Exit;
    ImmBytes := 1;
    case Op of
      $06: begin Name := 'vperm2f128'; if Vex.L = 0 then Exit; end;
      $46: begin Name := 'vperm2i128'; if Vex.L = 0 then Exit; end;
      $0C: Name := 'vblendps';
      $0D: Name := 'vblendpd';
      $0F: Name := 'vpalignr';
      $08: begin Name := 'vroundps'; Kind := 1; end;
      $09: begin Name := 'vroundpd'; Kind := 1; end;
      $0A: begin Name := 'vroundss'; Scalar := True; SourceBits := 32; if Vex.L <> 0 then Exit; end;
      $0B: begin Name := 'vroundsd'; Scalar := True; SourceBits := 64; if Vex.L <> 0 then Exit; end;
    end;
  end;
  if Name = '' then Exit;
  if (Map = 1) and (Op in [$D1..$D3, $E1..$E2, $F1..$F3]) then begin SourceKind := 'xmm'; SourceBits := 128; end;
  if (Kind = 1) and (Vex.EncodedVvvv <> 15) then Exit;
  if (Kind = 0) and (Vex.Vvvv >= 8) then Exit;
  if not Parse32RM(Code, Vex.OpcodePos + 1, Address16, RM) then Exit;
  if MemoryOnly and RM.IsRegister then Exit;
  Pos := RM.EndPos;
  if not ReadUnsigned(Code, Pos, ImmBytes, U) then Exit;
  Inc(Pos, ImmBytes);
  if Pos - Offset > 15 then Exit;
  Left := VectorName(RM.RegField);
  Right := SourceName;
  if Store then Operands := Right + ', ' + Left
  else if Kind = 1 then Operands := Left + ', ' + Right
  else Operands := Left + ', ' + VectorName(Vex.Vvvv) + ', ' + Right;
  if ImmBytes <> 0 then Operands := Operands + ', $' + IntToHex(U, 2);
  Extension := 'AVX';
  if ((Map = 2) and ((Vex.L <> 0) or (Op in [$16, $36, $58, $78, $79]))) or ((Map = 1) and (Vex.L <> 0) and (Op in [$60..$6D, $74..$76, $D1..$D5, $D8..$DF, $E1..$E2, $E8..$EF, $F1..$F4, $F8..$FE])) or ((Map = 3) and (Vex.L <> 0) and (Op in [$0F, $46])) then Extension := 'AVX2';
  Result := FinishDecodeOnly(Code, BaseAddress, Offset, Pos, Name, Operands, Extension, Info);
end;

function TryDecodeOnly32XOP(const Code: TBytes; BaseAddress: NativeUInt; Offset: Integer; out Info: TNativeAsmDisasmInstruction): Boolean;
var
  Pos, Map, Op, EncV, Vvvv, W, L, PP, ImmPos, LastReg: Integer;
  P2, P3: Byte;
  Prefix67, Four, VariableShift, ImmediateRotate, Frcz: Boolean;
  Segment, Name, Operands, Src, Dst, SizeName: string;
  RM: TDecodedRM;
begin
  Result := False;
  Pos := Offset;
  Prefix67 := False;
  Segment := '';
  while (Pos < Length(Code)) and (Pos - Offset < 15) do
  begin
    case Code[Pos] of
      $67: Prefix67 := True;
      $26: Segment := 'es:';
      $2E: Segment := 'cs:';
      $36: Segment := 'ss:';
      $3E: Segment := 'ds:';
      $64: Segment := 'fs:';
      $65: Segment := 'gs:';
    else
      Break;
    end;
    Inc(Pos);
  end;
  if (Pos + 4 >= Length(Code)) or (Code[Pos] <> $8F) then Exit;
  P2 := Code[Pos + 1];
  P3 := Code[Pos + 2];
  if (P2 and $E0) <> $E0 then Exit;
  Map := P2 and $1F;
  if not (Map in [8, 9]) then Exit;
  EncV := (P3 shr 3) and $0F;
  Vvvv := (not EncV) and $0F;
  W := (P3 shr 7) and 1;
  L := (P3 shr 2) and 1;
  PP := P3 and 3;
  if (PP <> 0) or (W <> 0) or (L <> 0) then Exit;
  Op := Code[Pos + 3];
  Name := '';
  Four := False;
  VariableShift := False;
  ImmediateRotate := False;
  Frcz := False;
  if Map = 8 then
  begin
    case Op of
        $85: Name := 'vpmacssww';
        $86: Name := 'vpmacsswd';
        $87: Name := 'vpmacssdql';
        $8E: Name := 'vpmacssdd';
        $8F: Name := 'vpmacssdqh';
        $95: Name := 'vpmacsww';
        $96: Name := 'vpmacswd';
        $97: Name := 'vpmacsdql';
        $9E: Name := 'vpmacsdd';
        $9F: Name := 'vpmacsdqh';
        $A2: Name := 'vpcmov';
        $A3: Name := 'vpperm';
        $A6: Name := 'vpmadcsswd';
        $B6: Name := 'vpmadcswd';
      $C0: Name := 'vprotb';
      $C1: Name := 'vprotw';
      $C2: Name := 'vprotd';
      $C3: Name := 'vprotq';
    end;
    Four := (Op in [$85..$87, $8E, $8F, $95..$97, $9E, $9F, $A2, $A3, $A6, $B6]);
    ImmediateRotate := Op in [$C0..$C3];
  end
  else if Map = 9 then
  begin
    case Op of
        $80: Name := 'vfrczps';
        $81: Name := 'vfrczpd';
        $82: Name := 'vfrczss';
        $83: Name := 'vfrczsd';
        $90: Name := 'vprotb';
        $91: Name := 'vprotw';
        $92: Name := 'vprotd';
        $93: Name := 'vprotq';
        $94: Name := 'vpshlb';
        $95: Name := 'vpshlw';
        $96: Name := 'vpshld';
        $97: Name := 'vpshlq';
        $98: Name := 'vpshab';
        $99: Name := 'vpshaw';
        $9A: Name := 'vpshad';
        $9B: Name := 'vpshaq';
    end;
    if Name = '' then
      case Op of
        $C1: Name := 'vphaddbw';
        $C2: Name := 'vphaddbd';
        $C3: Name := 'vphaddbq';
        $C6: Name := 'vphaddwd';
        $C7: Name := 'vphaddwq';
        $CB: Name := 'vphadddq';
        $D1: Name := 'vphaddubw';
        $D2: Name := 'vphaddubd';
        $D3: Name := 'vphaddubq';
        $D6: Name := 'vphadduwd';
        $D7: Name := 'vphadduwq';
        $DB: Name := 'vphaddudq';
        $E1: Name := 'vphsubbw';
        $E2: Name := 'vphsubwd';
        $E3: Name := 'vphsubdq';
      end;
    Frcz := Op in [$80..$83];
    VariableShift := Op in [$90..$9B];
  end;
  if Name = '' then Exit;
  if not (Four or VariableShift) and (EncV <> 15) then Exit;
  if (Four or VariableShift) and (Vvvv > 7) then Exit;
  if not Parse32RM(Code, Pos + 4, Prefix67, RM) then Exit;
  Dst := 'xmm' + IntToStr(RM.RegField);
  SizeName := 'xmmword ptr ';
  if Frcz then
  begin
    if Op = $82 then SizeName := 'dword ptr '
    else if Op = $83 then SizeName := 'qword ptr ';
  end;
  if RM.IsRegister then Src := 'xmm' + IntToStr(RM.RmField)
  else Src := Format32Memory(RM, Prefix67, SizeName, Segment);
  Operands := Dst + ', ';
  if Four then
  begin
    ImmPos := RM.EndPos;
    if ImmPos >= Length(Code) then Exit;
    if (Code[ImmPos] and $0F) <> 0 then Exit;
    LastReg := Code[ImmPos] shr 4;
    if LastReg > 7 then Exit;
    Operands := Operands + 'xmm' + IntToStr(Vvvv) + ', ' + Src + ', xmm' + IntToStr(LastReg);
    Exit(FinishDecodeOnly(Code, BaseAddress, Offset, ImmPos + 1, Name, Operands, 'XOP', Info));
  end;
  if VariableShift then Operands := Operands + Src + ', xmm' + IntToStr(Vvvv)
  else Operands := Operands + Src;
  if ImmediateRotate then
  begin
    ImmPos := RM.EndPos;
    if ImmPos >= Length(Code) then Exit;
    Operands := Operands + ', $' + IntToHex(Code[ImmPos], 2);
    Exit(FinishDecodeOnly(Code, BaseAddress, Offset, ImmPos + 1, Name, Operands, 'XOP', Info));
  end;
  Result := FinishDecodeOnly(Code, BaseAddress, Offset, RM.EndPos, Name, Operands, 'XOP', Info);
end;

function TryDecodeOnly32AMD(const Code: TBytes; BaseAddress: NativeUInt; Offset: Integer; out Info: TNativeAsmDisasmInstruction): Boolean;
var
  Pos, B, Group: Integer;
  Address16: Boolean;
  Segment, Name, Operands, Source: string;
  RM: TDecodedRM;
begin
  Result := False;
  Pos := Offset;
  Address16 := False;
  Segment := '';
  while (Pos < Length(Code)) and (Pos - Offset < 15) do
  begin
    B := Code[Pos];
    case B of
      $67: Address16 := True;
      $26: Segment := 'es:';
      $2E: Segment := 'cs:';
      $36: Segment := 'ss:';
      $3E: Segment := 'ds:';
      $64: Segment := 'fs:';
      $65: Segment := 'gs:';
    else
      Break;
    end;
    Inc(Pos);
  end;
  if (Pos + 1 >= Length(Code)) or (Code[Pos] <> $0F) then Exit;
  if Code[Pos + 1] = $0E then
    Exit(FinishDecodeOnly(Code, BaseAddress, Offset, Pos + 2, 'femms', '', '3DNow', Info));
  if not (Code[Pos + 1] in [$0D, $0F]) then Exit;
  if not Parse32RM(Code, Pos + 2, Address16, RM) then Exit;
  Group := RM.RegField;
  if Code[Pos + 1] = $0D then
  begin
    if RM.IsRegister or not (Group in [0, 1, 2]) then Exit;
    if Group = 0 then Name := 'prefetch' else if Group = 1 then Name := 'prefetchw' else Name := 'prefetchwt1';
    Operands := Format32Memory(RM, Address16, 'byte ptr ', Segment);
    Exit(FinishDecodeOnly(Code, BaseAddress, Offset, RM.EndPos, Name, Operands, '3DNow', Info));
  end;
  if RM.EndPos >= Length(Code) then Exit;
  Name := ThreeDNowName(Code[RM.EndPos]);
  if Name = '' then Exit;
  if RM.IsRegister then Source := 'mm' + IntToStr(RM.RmField)
  else Source := Format32Memory(RM, Address16, 'qword ptr ', Segment);
  Operands := 'mm' + IntToStr(Group) + ', ' + Source;
  Result := FinishDecodeOnly(Code, BaseAddress, Offset, RM.EndPos + 1, Name, Operands, '3DNow', Info);
end;

function TryDecodeOnly32System(const Code: TBytes; BaseAddress: NativeUInt; Offset: Integer; out Info: TNativeAsmDisasmInstruction): Boolean;
var
  Pos, Op, Group, Count: Integer;
  P66, P67, PF3: Boolean;
  Segment, Name, Operands, Extension: string;
  RM: TDecodedRM;
  Delta: Int64;
  Target: NativeUInt;
  B: Byte;
begin
  Result := False;
  Pos := Offset;
  P66 := False;
  P67 := False;
  PF3 := False;
  Segment := '';
  while (Pos < Length(Code)) and (Pos - Offset < 15) do
  begin
    B := Code[Pos];
    case B of
      $66: begin if P66 then Exit; P66 := True; end;
      $67: begin if P67 then Exit; P67 := True; end;
      $F3: begin if PF3 then Exit; PF3 := True; end;
      $26: begin if Segment <> '' then Exit; Segment := 'es:'; end;
      $2E: begin if Segment <> '' then Exit; Segment := 'cs:'; end;
      $36: begin if Segment <> '' then Exit; Segment := 'ss:'; end;
      $3E: begin if Segment <> '' then Exit; Segment := 'ds:'; end;
      $64: begin if Segment <> '' then Exit; Segment := 'fs:'; end;
      $65: begin if Segment <> '' then Exit; Segment := 'gs:'; end;
    else Break;
    end;
    Inc(Pos);
  end;
  if Pos + 1 >= Length(Code) then Exit;
  Name := '';
  Operands := '';
  Extension := 'SYSTEM';
  if not (P66 or P67 or PF3) and (Segment = '') and (Code[Pos] = $C6) and (Code[Pos + 1] = $F8) then
  begin
    if Pos + 2 >= Length(Code) then Exit;
    Exit(FinishDecodeOnly(Code, BaseAddress, Offset, Pos + 3, 'xabort', '$' + IntToHex(Code[Pos + 2], 2), 'RTM', Info));
  end;
  if not (P67 or PF3) and (Segment = '') and (Code[Pos] = $C7) and (Code[Pos + 1] = $F8) then
  begin
    if P66 then Count := 2 else Count := 4;
    if not ReadSigned(Code, Pos + 2, Count, Delta) then Exit;
    Pos := Pos + 2 + Count;
    Target := NativeUInt(UInt64(Int64(BaseAddress) + Pos + Delta) and $FFFFFFFF);
    Result := FinishDecodeOnly(Code, BaseAddress, Offset, Pos, 'xbegin', '$' + IntToHex(UInt64(Target), 8), 'RTM', Info);
    if Result then begin Info.HasTarget := True; Info.TargetAddress := Target; end;
    Exit;
  end;
  if Code[Pos] <> $0F then Exit;
  Op := Code[Pos + 1];
  Inc(Pos, 2);
  if (Op = $1F) and not PF3 then
  begin
    if not Parse32RM(Code, Pos, P67, RM) or (RM.RegField <> 0) then Exit;
    if P66 then Count := 16 else Count := 32;
    if RM.IsRegister then Operands := GpRegName(RM.RmField, Count, False)
    else if P66 then Operands := Format32Memory(RM, P67, 'word ptr ', Segment)
    else Operands := Format32Memory(RM, P67, 'dword ptr ', Segment);
    Exit(FinishDecodeOnly(Code, BaseAddress, Offset, RM.EndPos, 'nop', Operands, 'NOP', Info));
  end;
  if not (P66 or P67) and (Segment = '') and PF3 and (Op = $1E) and (Pos < Length(Code)) and (Code[Pos] = $FB) then
    Exit(FinishDecodeOnly(Code, BaseAddress, Offset, Pos + 1, 'endbr32', '', 'CET', Info));
  if not (P66 or P67) and (Segment = '') and (Op = $09) and PF3 then
    Exit(FinishDecodeOnly(Code, BaseAddress, Offset, Pos, 'wbnoinvd', '', 'WBNOINVD', Info));
  if not (P66 or P67 or PF3) and (Segment = '') then
  begin
    if (Op = $01) and (Pos < Length(Code)) then
    begin
      case Code[Pos] of
        $C1: begin Name := 'vmcall'; Extension := 'VMX'; end;
        $C2: begin Name := 'vmlaunch'; Extension := 'VMX'; end;
        $C3: begin Name := 'vmresume'; Extension := 'VMX'; end;
        $C4: begin Name := 'vmxoff'; Extension := 'VMX'; end;
        $C8: Name := 'monitor';
        $C9: Name := 'mwait';
        $CA: begin Name := 'clac'; Extension := 'SMAP'; end;
        $CB: begin Name := 'stac'; Extension := 'SMAP'; end;
        $D0: begin Name := 'xgetbv'; Extension := 'XSAVE'; end;
        $D1: begin Name := 'xsetbv'; Extension := 'XSAVE'; end;
        $D5: begin Name := 'xend'; Extension := 'RTM'; end;
        $D6: begin Name := 'xtest'; Extension := 'RTM'; end;
        $E8: Name := 'serialize';
        $EE: begin Name := 'rdpkru'; Extension := 'PKU'; end;
        $EF: begin Name := 'wrpkru'; Extension := 'PKU'; end;
        $F9: Name := 'rdtscp';
        $FC: Name := 'clzero';
      end;
      if Name <> '' then Exit(FinishDecodeOnly(Code, BaseAddress, Offset, Pos + 1, Name, '', Extension, Info));
    end;
    case Op of
      $05: Name := 'syscall';
      $06: Name := 'clts';
      $07: Name := 'sysret';
      $08: Name := 'invd';
      $09: Name := 'wbinvd';
      $30: Name := 'wrmsr';
      $31: Name := 'rdtsc';
      $32: Name := 'rdmsr';
      $33: Name := 'rdpmc';
      $34: Name := 'sysenter';
      $35: Name := 'sysexit';
      $37: Name := 'getsec';
      $A2: Name := 'cpuid';
      $AA: Name := 'rsm';
    end;
    if Name <> '' then Exit(FinishDecodeOnly(Code, BaseAddress, Offset, Pos, Name, '', Extension, Info));
  end;
  if (Op = $C7) and (Segment = '') and not P67 and not (P66 and PF3) and
     (Pos < Length(Code)) and ((Code[Pos] and $C0) = $C0) then
  begin
    if not Parse32RM(Code, Pos, False, RM) then Exit;
    Group := RM.RegField;
    if PF3 then begin if Group <> 7 then Exit; Name := 'rdpid'; Extension := 'RDPID'; end
    else if Group = 6 then begin Name := 'rdrand'; Extension := 'RDRAND'; end
    else if Group = 7 then begin Name := 'rdseed'; Extension := 'RDSEED'; end
    else Exit;
    if P66 then Count := 16 else Count := 32;
    Operands := GpRegName(RM.RmField, Count, False);
    Exit(FinishDecodeOnly(Code, BaseAddress, Offset, RM.EndPos, Name, Operands, Extension, Info));
  end;
  if not (P66 or PF3) and (Op in [$AE, $C7]) then
  begin
    if not Parse32RM(Code, Pos, P67, RM) or RM.IsRegister then Exit;
    Group := RM.RegField;
    if Op = $AE then
      case Group of
        4: Name := 'xsave';
        5: Name := 'xrstor';
        6: Name := 'xsaveopt';
      end
    else
      case Group of
        3: Name := 'xrstors';
        4: Name := 'xsavec';
        5: Name := 'xsaves';
      end;
    if Name = '' then Exit;
    Operands := Format32Memory(RM, P67, '', Segment);
    Exit(FinishDecodeOnly(Code, BaseAddress, Offset, RM.EndPos, Name, Operands, 'XSAVE', Info));
  end;
end;

function TryDecodeOnly32(const Code: TBytes; BaseAddress: NativeUInt; Offset: Integer; out Info: TNativeAsmDisasmInstruction): Boolean;
const
  Arithmetic: array[0..7] of string = ('add', 'or', 'adc', 'sbb', 'and', 'sub', 'xor', 'cmp');
  Conditions: array[0..15] of string = ('o', 'no', 'b', 'ae', 'e', 'ne', 'be', 'a', 's', 'ns', 'p', 'np', 'l', 'ge', 'le', 'g');
  Shifts: array[0..7] of string = ('rol', 'ror', 'rcl', 'rcr', 'shl', 'shr', 'shl', 'sar');
  Unary: array[0..7] of string = ('test', '', 'not', 'neg', 'mul', 'imul', 'div', 'idiv');
  SegNames: array[0..5] of string = ('es', 'cs', 'ss', 'ds', 'fs', 'gs');
var
  Pos, Op, Op2, W, Bits, R, Group, ImmBytes, RelativeBytes, EndPos: Integer;
  Prefix66, Prefix67, PrefixLock, PrefixF2, PrefixF3, Address16, LockAllowed: Boolean;
  Segment, Name, Operands, Left, Right, MemorySize: string;
  RM: TDecodedRM;
  U: UInt64;
  D: Int64;
  Target: NativeUInt;
  HasTarget: Boolean;
  function TakeRM: Boolean;
  begin
    Result := Parse32RM(Code, Pos, Address16, RM);
    if Result then Pos := RM.EndPos;
  end;
  function RName(Index, Width: Integer): string;
  begin
    Result := GpRegName(Index, Width, False);
  end;
  function RMName(Width: Integer; const OverrideSize: string): string;
  var N: string;
  begin
    if RM.IsRegister then Exit(RName(RM.RmField, Width));
    N := OverrideSize;
    if N = '' then
      case Width of
        8: N := 'byte ptr ';
        16: N := 'word ptr ';
        32: N := 'dword ptr ';
        48: N := 'fword ptr ';
        64: N := 'qword ptr ';
      end;
    Result := Format32Memory(RM, Address16, N, Segment);
  end;
  function ConsumeImmediate(Count: Integer; out Text: string): Boolean;
  begin
    Result := ReadUnsigned(Code, Pos, Count, U);
    if not Result then Exit;
    Text := '$' + IntToHex(U, 1);
    Inc(Pos, Count);
  end;
  function TakeRelative(Count: Integer): Boolean;
  begin
    Result := ReadSigned(Code, Pos, Count, D);
    if not Result then Exit;
    Inc(Pos, Count);
    if Prefix66 and (Count = 2) then Target := NativeUInt(UInt64(Int64(BaseAddress) + Pos + D) and $FFFF)
    else Target := NativeUInt(UInt64(Int64(BaseAddress) + Pos + D) and $FFFFFFFF);
    HasTarget := True;
    Operands := '$' + IntToHex(UInt64(Target), 8);
  end;
begin
  Result := False;
  if (Offset < 0) or (Offset >= Length(Code)) then Exit;
  Pos := Offset;
  Prefix66 := False;
  Prefix67 := False;
  PrefixLock := False;
  PrefixF2 := False;
  PrefixF3 := False;
  Segment := '';
  Name := '';
  Operands := '';
  HasTarget := False;
  LockAllowed := False;
  while (Pos < Length(Code)) and (Pos - Offset < 15) do
  begin
    case Code[Pos] of
      $66: Prefix66 := True;
      $67: Prefix67 := True;
      $F0: PrefixLock := True;
      $F2: begin PrefixF2 := True; PrefixF3 := False; end;
      $F3: begin PrefixF3 := True; PrefixF2 := False; end;
      $26: Segment := 'es:';
      $2E: Segment := 'cs:';
      $36: Segment := 'ss:';
      $3E: Segment := 'ds:';
      $64: Segment := 'fs:';
      $65: Segment := 'gs:';
    else
      Break;
    end;
    Inc(Pos);
  end;
  if Pos >= Length(Code) then Exit;
  Op := Code[Pos];
  Inc(Pos);
  Address16 := Prefix67;
  W := 32;
  if Prefix66 then W := 16;
  R := Op and 7;
  ImmBytes := 0;
  RelativeBytes := 0;
  RM := Default(TDecodedRM);
  if (Op <= $3D) and ((Op and 7) in [4, 5]) then
  begin
    Name := Arithmetic[(Op shr 3) and 7];
    Bits := W;
    if (Op and 1) = 0 then Bits := 8;
    Left := RName(0, Bits);
    ImmBytes := Bits div 8;
  end
  else if (Op <= $3B) and ((Op and 7) <= 3) then
  begin
    Name := Arithmetic[(Op shr 3) and 7];
    Bits := W;
    if (Op and 1) = 0 then Bits := 8;
    if not TakeRM then Exit;
    if (Op and 2) = 0 then Operands := RMName(Bits, '') + ', ' + RName(RM.RegField, Bits)
    else Operands := RName(RM.RegField, Bits) + ', ' + RMName(Bits, '');
    LockAllowed := ((Op and 2) = 0) and not RM.IsRegister and (Name <> 'cmp');
  end
  else case Op of
    $06: begin Name := 'push'; Operands := 'es'; end;
    $07: begin Name := 'pop'; Operands := 'es'; end;
    $0E: begin Name := 'push'; Operands := 'cs'; end;
    $16: begin Name := 'push'; Operands := 'ss'; end;
    $17: begin Name := 'pop'; Operands := 'ss'; end;
    $1E: begin Name := 'push'; Operands := 'ds'; end;
    $1F: begin Name := 'pop'; Operands := 'ds'; end;
    $27: Name := 'daa';
    $2F: Name := 'das';
    $37: Name := 'aaa';
    $3F: Name := 'aas';
    $40..$47: begin Name := 'inc'; Operands := RName(R, W); end;
    $48..$4F: begin Name := 'dec'; Operands := RName(R, W); end;
    $50..$57: begin Name := 'push'; Operands := RName(R, W); end;
    $58..$5F: begin Name := 'pop'; Operands := RName(R, W); end;
    $60: if W = 16 then Name := 'pusha' else Name := 'pushad';
    $61: if W = 16 then Name := 'popa' else Name := 'popad';
    $63:
      begin
        Name := 'arpl';
        if not TakeRM then Exit;
        Operands := RMName(16, '') + ', ' + RName(RM.RegField, 16);
      end;
    $68, $6A: begin Name := 'push'; if Op = $6A then ImmBytes := 1 else ImmBytes := W div 8; end;
    $69, $6B:
      begin
        Name := 'imul';
        if not TakeRM then Exit;
        Left := RName(RM.RegField, W) + ', ' + RMName(W, '');
        if Op = $6B then ImmBytes := 1 else ImmBytes := W div 8;
      end;
    $6C..$6F:
      case Op of
        $6C: Name := 'insb';
        $6D: if W = 16 then Name := 'insw' else Name := 'insd';
        $6E: Name := 'outsb';
        $6F: if W = 16 then Name := 'outsw' else Name := 'outsd';
      end;
    $70..$7F: begin Name := 'j' + Conditions[Op and 15]; RelativeBytes := 1; end;
    $80, $81, $83:
      begin
        if not TakeRM then Exit;
        Name := Arithmetic[RM.RegField];
        Bits := W;
        if Op = $80 then Bits := 8;
        Left := RMName(Bits, '');
        if Op = $81 then ImmBytes := Bits div 8 else ImmBytes := 1;
        LockAllowed := not RM.IsRegister and (Name <> 'cmp');
      end;
    $84..$87:
      begin
        if not TakeRM then Exit;
        Bits := W;
        if (Op and 1) = 0 then Bits := 8;
        if Op < $86 then Name := 'test' else Name := 'xchg';
        Operands := RMName(Bits, '') + ', ' + RName(RM.RegField, Bits);
        LockAllowed := (Name = 'xchg') and not RM.IsRegister;
      end;
    $88..$8B:
      begin
        Name := 'mov';
        if not TakeRM then Exit;
        Bits := W;
        if (Op and 1) = 0 then Bits := 8;
        if (Op and 2) = 0 then Operands := RMName(Bits, '') + ', ' + RName(RM.RegField, Bits)
        else Operands := RName(RM.RegField, Bits) + ', ' + RMName(Bits, '');
      end;
    $8C, $8E:
      begin
        if not TakeRM or (RM.RegField > 5) or ((Op = $8E) and (RM.RegField = 1)) then Exit;
        Name := 'mov';
        if Op = $8C then Operands := RMName(16, '') + ', ' + SegNames[RM.RegField]
        else Operands := SegNames[RM.RegField] + ', ' + RMName(16, '');
      end;
    $8D:
      begin
        Name := 'lea';
        if not TakeRM or RM.IsRegister then Exit;
        Operands := RName(RM.RegField, W) + ', ' + Format32Memory(RM, Address16, '', Segment);
      end;
    $8F:
      begin
        Name := 'pop';
        if not TakeRM or (RM.RegField <> 0) then Exit;
        Operands := RMName(W, '');
      end;
    $90: begin if PrefixF3 then begin Name := 'pause'; PrefixF3 := False; end else Name := 'nop'; end;
    $91..$97: begin Name := 'xchg'; Operands := RName(0, W) + ', ' + RName(R, W); end;
    $98: if W = 16 then Name := 'cbw' else Name := 'cwde';
    $99: if W = 16 then Name := 'cwd' else Name := 'cdq';
    $9A, $EA:
      begin
        if Op = $9A then Name := 'call' else Name := 'jmp';
        if not ConsumeImmediate(W div 8, Left) or not ConsumeImmediate(2, Right) then Exit;
        Operands := Right + ':' + Left;
      end;
    $9C: if W = 16 then Name := 'pushf' else Name := 'pushfd';
    $9D: if W = 16 then Name := 'popf' else Name := 'popfd';
    $9E: Name := 'sahf';
    $9F: Name := 'lahf';
    $A0..$A3:
      begin
        Name := 'mov';
        Bits := W;
        if (Op and 1) = 0 then Bits := 8;
        if not ConsumeImmediate(4 - Ord(Address16) * 2, Right) then Exit;
        MemorySize := 'dword ptr ';
        if Bits = 8 then MemorySize := 'byte ptr ' else if Bits = 16 then MemorySize := 'word ptr ';
        if (Op and 2) = 0 then Operands := RName(0, Bits) + ', ' + MemorySize + Segment + '[' + Right + ']'
        else Operands := MemorySize + Segment + '[' + Right + '], ' + RName(0, Bits);
      end;
    $A8, $A9:
      begin
        Name := 'test';
        Bits := W;
        if Op = $A8 then Bits := 8;
        Left := RName(0, Bits);
        ImmBytes := Bits div 8;
      end;
    $A4..$A7, $AA..$AF:
      begin
        case Op of
          $A4: Name := 'movsb';
          $A5: if W = 16 then Name := 'movsw' else Name := 'movsd';
          $A6: Name := 'cmpsb';
          $A7: if W = 16 then Name := 'cmpsw' else Name := 'cmpsd';
          $AA: Name := 'stosb';
          $AB: if W = 16 then Name := 'stosw' else Name := 'stosd';
          $AC: Name := 'lodsb';
          $AD: if W = 16 then Name := 'lodsw' else Name := 'lodsd';
          $AE: Name := 'scasb';
          $AF: if W = 16 then Name := 'scasw' else Name := 'scasd';
        else
          Exit;
        end;
      end;
    $B0..$B7: begin Name := 'mov'; Left := RName(R, 8); ImmBytes := 1; end;
    $B8..$BF: begin Name := 'mov'; Left := RName(R, W); ImmBytes := W div 8; end;
    $C0, $C1, $D0..$D3:
      begin
        if not TakeRM then Exit;
        Name := Shifts[RM.RegField];
        Bits := W;
        if (Op and 1) = 0 then Bits := 8;
        Left := RMName(Bits, '');
        if Op in [$C0, $C1] then ImmBytes := 1
        else if Op in [$D0, $D1] then Operands := Left + ', 1'
        else Operands := Left + ', cl';
      end;
    $C2, $CA: begin if Op = $C2 then Name := 'ret' else Name := 'retf'; ImmBytes := 2; end;
    $C3: Name := 'ret';
    $CB: Name := 'retf';
    $C4, $C5, $62:
      begin
        if not TakeRM or RM.IsRegister then Exit;
        if Op = $C4 then Name := 'les' else if Op = $C5 then Name := 'lds' else Name := 'bound';
        if Op = $62 then MemorySize := 'qword ptr ' else MemorySize := 'fword ptr ';
        if W = 16 then MemorySize := 'dword ptr ';
        Operands := RName(RM.RegField, W) + ', ' + RMName(W, MemorySize);
      end;
    $C6, $C7:
      begin
        if not TakeRM or (RM.RegField <> 0) then Exit;
        Name := 'mov';
        Bits := W;
        if Op = $C6 then Bits := 8;
        Left := RMName(Bits, '');
        ImmBytes := Bits div 8;
      end;
    $C8:
      begin
        Name := 'enter';
        if not ConsumeImmediate(2, Left) or not ConsumeImmediate(1, Right) then Exit;
        Operands := Left + ', ' + Right;
      end;
    $C9: Name := 'leave';
    $CC: Name := 'int3';
    $CD: begin Name := 'int'; ImmBytes := 1; end;
    $CE: Name := 'into';
    $CF: if W = 16 then Name := 'iretw' else Name := 'iretd';
    $D4, $D5: begin if Op = $D4 then Name := 'aam' else Name := 'aad'; ImmBytes := 1; end;
    $D7: Name := 'xlat';
    $9B: Name := 'wait';
    $E0..$E3:
      begin
        case Op of
          $E0: Name := 'loopne';
          $E1: Name := 'loope';
          $E2: Name := 'loop';
          $E3: if Address16 then Name := 'jcxz' else Name := 'jecxz';
        end;
        RelativeBytes := 1;
      end;
    $E4..$E7:
      begin
        if (Op and 1) = 0 then Bits := 8 else Bits := W;
        if Op in [$E4, $E5] then Name := 'in' else Name := 'out';
        if not ConsumeImmediate(1, Right) then Exit;
        if Op in [$E4, $E5] then Operands := RName(0, Bits) + ', ' + Right
        else Operands := Right + ', ' + RName(0, Bits);
      end;
    $EC..$EF:
      begin
        if (Op and 1) = 0 then Bits := 8 else Bits := W;
        if Op in [$EC, $ED] then begin Name := 'in'; Operands := RName(0, Bits) + ', dx'; end
        else begin Name := 'out'; Operands := 'dx, ' + RName(0, Bits); end;
      end;
    $E8: begin Name := 'call'; if Prefix66 then RelativeBytes := 2 else RelativeBytes := 4; end;
    $E9: begin Name := 'jmp'; if Prefix66 then RelativeBytes := 2 else RelativeBytes := 4; end;
    $EB: begin Name := 'jmp'; RelativeBytes := 1; end;
    $F6, $F7:
      begin
        if not TakeRM then Exit;
        Name := Unary[RM.RegField];
        if Name = '' then Exit;
        Bits := W;
        if Op = $F6 then Bits := 8;
        Left := RMName(Bits, '');
        if RM.RegField = 0 then ImmBytes := Bits div 8 else Operands := Left;
        LockAllowed := not RM.IsRegister and ((Name = 'not') or (Name = 'neg'));
      end;
    $F4: Name := 'hlt';
    $F5: Name := 'cmc';
    $F8: Name := 'clc';
    $F9: Name := 'stc';
    $FA: Name := 'cli';
    $FB: Name := 'sti';
    $FC: Name := 'cld';
    $FD: Name := 'std';
    $FE, $FF:
      begin
        if not TakeRM then Exit;
        Group := RM.RegField;
        if Group > 6 then Exit;
        if Op = $FE then begin if Group > 1 then Exit; Bits := 8; end else Bits := W;
        case Group of
          0: Name := 'inc';
          1: Name := 'dec';
          2, 3: Name := 'call';
          4, 5: Name := 'jmp';
          6: Name := 'push';
        end;
        if (Group in [3, 5]) and RM.IsRegister then Exit;
        if Group in [3, 5] then
        begin
          if W = 16 then MemorySize := 'dword ptr ' else MemorySize := 'fword ptr ';
          Operands := RMName(Bits, MemorySize);
        end
        else Operands := RMName(Bits, '');
        LockAllowed := (Group <= 1) and not RM.IsRegister;
      end;
    $0F:
      begin
        if Pos >= Length(Code) then Exit;
        Op2 := Code[Pos];
        Inc(Pos);
        case Op2 of
          $1F:
            begin
              if not TakeRM or (RM.RegField <> 0) then Exit;
              Name := 'nop';
              Operands := RMName(W, '');
            end;
          $30: Name := 'wrmsr';
          $31: Name := 'rdtsc';
          $32: Name := 'rdmsr';
          $33: Name := 'rdpmc';
          $34: Name := 'sysenter';
          $35: Name := 'sysexit';
          $A2: Name := 'cpuid';
          $A0: begin Name := 'push'; Operands := 'fs'; end;
          $A1: begin Name := 'pop'; Operands := 'fs'; end;
          $A8: begin Name := 'push'; Operands := 'gs'; end;
          $A9: begin Name := 'pop'; Operands := 'gs'; end;
          $C8..$CF: begin if Prefix66 then Exit; Name := 'bswap'; Operands := RName(Op2 and 7, 32); end;
          $40..$4F:
            begin
              Name := 'cmov' + Conditions[Op2 and 15];
              if not TakeRM then Exit;
              Operands := RName(RM.RegField, W) + ', ' + RMName(W, '');
            end;
          $80..$8F:
            begin
              Name := 'j' + Conditions[Op2 and 15];
              if Prefix66 then RelativeBytes := 2 else RelativeBytes := 4;
            end;
          $90..$9F:
            begin
              Name := 'set' + Conditions[Op2 and 15];
              if not TakeRM then Exit;
              Operands := RMName(8, '');
            end;
          $A3, $AB, $B3, $BB:
            begin
              case Op2 of
                $A3: Name := 'bt';
                $AB: Name := 'bts';
                $B3: Name := 'btr';
                $BB: Name := 'btc';
              end;
              if not TakeRM then Exit;
              Operands := RMName(W, '') + ', ' + RName(RM.RegField, W);
              LockAllowed := not RM.IsRegister and (Op2 <> $A3);
            end;
          $AF:
            begin
              Name := 'imul';
              if not TakeRM then Exit;
              Operands := RName(RM.RegField, W) + ', ' + RMName(W, '');
            end;
          $B0, $B1, $C0, $C1:
            begin
              if Op2 in [$B0, $B1] then Name := 'cmpxchg' else Name := 'xadd';
              if not TakeRM then Exit;
              Bits := W;
              if (Op2 and 1) = 0 then Bits := 8;
              Operands := RMName(Bits, '') + ', ' + RName(RM.RegField, Bits);
              LockAllowed := not RM.IsRegister;
            end;
          $B6, $B7, $BE, $BF:
            begin
              if Op2 in [$B6, $B7] then Name := 'movzx' else Name := 'movsx';
              if not TakeRM then Exit;
              Bits := 8;
              if (Op2 and 1) = 1 then Bits := 16;
              if W <= Bits then Exit;
              Operands := RName(RM.RegField, W) + ', ' + RMName(Bits, '');
            end;
          $BA:
            begin
              if not TakeRM then Exit;
              Group := RM.RegField;
              case Group of
                4: Name := 'bt';
                5: Name := 'bts';
                6: Name := 'btr';
                7: Name := 'btc';
              else
                Exit;
              end;
              Left := RMName(W, '');
              ImmBytes := 1;
              LockAllowed := not RM.IsRegister and (Group <> 4);
            end;
        end;
      end;
  end;
  if Name = '' then Exit;
  if PrefixLock and not LockAllowed then Exit;
  if PrefixF2 or PrefixF3 then
  begin
    if not (Op in [$A4..$A7, $AA..$AF, $6C..$6F]) then Exit;
  end;
  if ImmBytes <> 0 then
  begin
    if not ConsumeImmediate(ImmBytes, Right) then Exit;
    if (ImmBytes = 1) and (Op in [$6A, $6B, $83]) and (U >= $80) then Right := IntToStr(Integer(U) - $100);
    if Left <> '' then Operands := Left + ', ' + Right else Operands := Right;
  end;
  if RelativeBytes <> 0 then if not TakeRelative(RelativeBytes) then Exit;
  EndPos := Pos;
  if EndPos - Offset > 15 then Exit;
  Result := FinishDecodeOnly(Code, BaseAddress, Offset, EndPos, Name, Operands, 'X86-32', Info);
  if Result and PrefixLock then Info.Text := 'lock ' + Info.Text;
  if Result and PrefixF2 then Info.Text := 'repne ' + Info.Text;
  if Result and PrefixF3 then Info.Text := 'rep ' + Info.Text;
  if Result and HasTarget then
  begin
    Info.HasTarget := True;
    Info.TargetAddress := Target;
  end;
end;

function TryDecodeOnly32EvexMissing(const Code: TBytes; BaseAddress: NativeUInt; Offset: Integer; out Info: TNativeAsmDisasmInstruction): Boolean;
var Prefix: TDecodePrefix; Evex: TEvexPrefix; D: TEvexDbForm; C: TDecodeCandidate; Op: Byte; Name, Operands, Extension: string;
begin
  Result := False;
  Prefix := DecodePrefixes32(Code, Offset);
  if Prefix.Has66 or Prefix.HasF0 or Prefix.HasF2 or Prefix.HasF3 or (Prefix.Next - Offset > 6) then Exit;
  if not DecodeEvex(Code, Prefix.Next, Evex) or not (Evex.Map in [1, 2]) or (Evex.LL > 2) then Exit;
  if Evex.R or Evex.R4 or Evex.X or Evex.B or Evex.V4 then Exit;
  D := Default(TEvexDbForm);
  D.OpcodeMap := TDbOpcodeMapEx(Evex.Map);
  case Evex.PP of
    0: D.MandatoryPrefix := mpNone;
    1: D.MandatoryPrefix := mp66;
    2: D.MandatoryPrefix := mpF3;
    3: D.MandatoryPrefix := mpF2;
  end;
  if Evex.W = 0 then D.W := dbw0 else D.W := dbw1;
  D.VectorLength := TDbVectorLength(Ord(dbvl128) + Evex.LL);
  D.RegisterLength := D.VectorLength;
  D.RmRegisterLength := D.VectorLength;
  D.RmSize := TX86MemorySize(Ord(xms128) + Evex.LL);
  D.TupleScale := 16 shl Evex.LL;
  D.RmKind := ermRegister;
  D.Layout := eolRvm;
  Extension := 'AVX512F';
  Op := Code[Evex.OpcodePos];
  Name := '';
  if (Evex.Map = 1) and (Evex.LL = 0) then
  begin
    if (Evex.PP = 3) and (Evex.W = 1) then
      case Op of
        $5F: Name := 'vmaxsd';
        $5D: Name := 'vminsd';
      end;
    if (Evex.PP = 2) and (Evex.W = 0) then
      case Op of
        $58: Name := 'vaddss';
        $59: Name := 'vmulss';
      end;
  end;
  if Evex.Map = 2 then
  begin
    if (Evex.PP = 1) and (Evex.W = 1) then
      case Op of
        $75: begin Name := 'vpermi2w'; Extension := 'AVX512BW'; end;
        $7D: begin Name := 'vpermt2w'; Extension := 'AVX512BW'; end;
        $83: begin Name := 'vpmultishiftqb'; Extension := 'AVX512VBMI'; end;
        $8D: begin Name := 'vpermw'; Extension := 'AVX512BW'; end;
      end;
    if (Evex.PP = 1) and (Evex.W = 0) then
      case Op of
        $50: begin Name := 'vpdpbusd'; Extension := 'AVX512VNNI'; end;
        $51: begin Name := 'vpdpbusds'; Extension := 'AVX512VNNI'; end;
        $52: begin Name := 'vpdpwssd'; Extension := 'AVX512VNNI'; end;
        $53: begin Name := 'vpdpwssds'; Extension := 'AVX512VNNI'; end;
        $CF: begin Name := 'vgf2p8mulb'; Extension := 'GFNI'; end;
        $88: begin Name := 'vexpandps'; D.Layout := eolRm; D.RmKind := ermMemory; D.TupleScale := 4; end;
        $8A: begin Name := 'vcompressps'; D.Layout := eolMr; D.RmKind := ermMemory; D.TupleScale := 4; end;
      end;
    if (Evex.PP = 2) and (Op = $38) then
    begin
      if Evex.W = 0 then Name := 'vpmovm2d' else Name := 'vpmovm2q';
      D.Layout := eolM2v;
      Extension := 'AVX512DQ';
    end;
    if (Evex.PP = 2) and (Evex.W = 0) then
      case Op of
        $31: begin Name := 'vpmovdb'; D.RmSize := TX86MemorySize(Ord(xms32) + Evex.LL); D.TupleScale := 4 shl Evex.LL; end;
        $33: begin Name := 'vpmovdw'; D.RmSize := TX86MemorySize(Ord(xms64) + Evex.LL); D.TupleScale := 8 shl Evex.LL; end;
        $35: begin Name := 'vpmovqd'; D.RmSize := TX86MemorySize(Ord(xms64) + Evex.LL); D.TupleScale := 8 shl Evex.LL; end;
        $11: begin Name := 'vpmovusdb'; D.RmSize := TX86MemorySize(Ord(xms32) + Evex.LL); D.TupleScale := 4 shl Evex.LL; end;
        $10: begin Name := 'vpmovuswb'; D.RmSize := TX86MemorySize(Ord(xms64) + Evex.LL); D.TupleScale := 8 shl Evex.LL; end;
        $20: begin Name := 'vpmovswb'; D.RmSize := TX86MemorySize(Ord(xms64) + Evex.LL); D.TupleScale := 8 shl Evex.LL; end;
      end;
    if (Evex.PP = 2) and (Evex.W = 0) and (Op in [$31, $33, $35, $11, $10, $20]) then
    begin
      D.Layout := eolMr;
      D.RmKind := ermMemory;
      Extension := 'AVX512BW';
    end;
  end;
  if Name = '' then Exit;
  D.Opcode := Op;
  if not EvexMatches(Code, -1, Evex, not Prefix.Has67, C, True, Prefix.Has67, Prefix.Segment, @D) then Exit;
  FormatEvexText(Code, C, Operands, @D, Name);
  Result := FinishDecodeOnly(Code, BaseAddress, Offset, C.EndPos, Name, Operands, Extension, Info);
  if Result then
  begin
    C.Prefix := Prefix;
    FillStructuredEncoding(Code, C, Info.Encoding);
    Info.Encoding.VectorBits := EvexLengthBits(D.VectorLength);
    Info.Operands := StructuredEvexOperand(Code, C, D);
    Info.OperandsComplete := True;
  end;
end;

function TryDecodeDatabase32(const Code: TBytes; BaseAddress: NativeUInt; Offset: Integer; out Info: TNativeAsmDisasmInstruction): Boolean;
var Prefix: TDecodePrefix; Vex: TVexPrefix; Evex: TEvexPrefix; Map: TOpcodeMap; OpcodePos, I, Candidates: Integer; C, Best: TDecodeCandidate; Bucket: TFormIndexArray;
begin
  Result := False;
  Prefix := DecodePrefixes32(Code, Offset);
  Best := Default(TDecodeCandidate);
  Best.FormIndex := -1;
  Best.Score := Low(Integer);
  Candidates := 0;
  if (Prefix.Next - Offset > 10) or Prefix.HasF0 and (Prefix.HasF2 or Prefix.HasF3) then Exit;
  if DecodeEvex(Code, Prefix.Next, Evex) and not (Prefix.Has66 or Prefix.HasF0 or Prefix.HasF2 or Prefix.HasF3) and (Prefix.Next - Offset <= 6) and not (Evex.R or Evex.R4 or Evex.X or Evex.B or Evex.V4) then
  begin
    if Evex.Map in [1, 2, 3] then
    begin
      Bucket := GEvexDecodeIndex[Evex.Map, Evex.PP, Code[Evex.OpcodePos]];
      for I := 0 to High(Bucket) do
        if EvexMatches(Code, Bucket[I], Evex, not Prefix.Has67, C, True, Prefix.Has67, Prefix.Segment) and (C.EndPos - Offset <= 15) then
        begin
          Inc(Candidates);
          if C.Score > Best.Score then Best := C;
        end;
    end;
  end
  else if DecodeVex(Code, Prefix.Next, Vex) and not (Prefix.Has66 or Prefix.HasF0 or Prefix.HasF2 or Prefix.HasF3) and (Prefix.Next - Offset <= 6) then
  begin
    if Vex.Map in [1, 2, 3] then
    begin
      Bucket := GAvxDecodeIndex[Vex.Map, Vex.PP, Code[Vex.OpcodePos]];
      for I := 0 to High(Bucket) do
        if TryDecodeAvx(Code, Bucket[I], Vex, C, True, Prefix.Has67, Prefix.Segment) and (C.EndPos - Offset <= 15) then
        begin
          Inc(Candidates);
          if C.Score > Best.Score then Best := C;
        end;
      Bucket := GBmiDecodeIndex[Vex.Map, Vex.PP, Code[Vex.OpcodePos]];
      for I := 0 to High(Bucket) do
        if TryDecodeBmi(Code, Bucket[I], Vex, C, True, Prefix.Has67, Prefix.Segment) and (C.EndPos - Offset <= 15) then
        begin
          Inc(Candidates);
          if C.Score > Best.Score then Best := C;
        end;
    end;
  end
  else if MapOpcodeAt(Code, Prefix.Next, Map, OpcodePos) then
  begin
    Bucket := GCoreDecodeIndex[Map, Code[OpcodePos]];
    for I := 0 to High(Bucket) do
      if TryDecodeCore(Code, Bucket[I], Prefix, Map, OpcodePos, C, True) and (C.EndPos - Offset <= 15) then
      begin
        Inc(Candidates);
        if C.Score > Best.Score then Best := C;
      end;
    Bucket := GSimdDecodeIndex[Map, Code[OpcodePos]];
    for I := 0 to High(Bucket) do
      if TryDecodeSimd(Code, Bucket[I], Prefix, Map, OpcodePos, C, True) and (C.EndPos - Offset <= 15) then
      begin
        Inc(Candidates);
        if C.Score > Best.Score then Best := C;
      end;
  end;
  if Best.FormIndex < 0 then Exit;
  Best.Prefix := Prefix;
  FillDecodedInfo(Code, BaseAddress, BaseAddress + NativeUInt(Offset), Offset, Candidates, Best, Info);
  if (Best.Database = ddbEvex) and (Best.Evex.Map = 3) and (Best.Evex.PP = 1) and (Best.ImmPos >= 0) and (Best.ImmPos < Length(Code)) and (Code[Best.ImmPos] = 4) and
    ((Info.Mnemonic = 'vpcmpd') or (Info.Mnemonic = 'vpcmpud') or (Info.Mnemonic = 'vpcmpq') or (Info.Mnemonic = 'vpcmpuq') or
     (Info.Mnemonic = 'vpcmpb') or (Info.Mnemonic = 'vpcmpub') or (Info.Mnemonic = 'vpcmpw') or (Info.Mnemonic = 'vpcmpuw')) then
  begin
    if Copy(Info.OperandText, Length(Info.OperandText) - 3, 4) = ', $4' then
    begin
      SetLength(Info.OperandText, Length(Info.OperandText) - 4);
      Info.Mnemonic := 'vpcmpneq' + Copy(Info.Mnemonic, 6, MaxInt);
      Info.Text := Info.Mnemonic + ' ' + Info.OperandText;
      if Length(Info.Operands) > 0 then SetLength(Info.Operands, Length(Info.Operands) - 1);
    end;
  end;
  Result := True;
end;

class function TNativeAsmDisassembler.DecodeOne(const Code: TBytes; BaseAddress: NativeUInt; Offset: Integer; out Info: TNativeAsmDisasmInstruction; Mode: TNativeAsmDisasmMode): Boolean;
var
  Prefix: TDecodePrefix;
  Vex: TVexPrefix;
  Evex: TEvexPrefix;
  Map: TOpcodeMap;
  OpcodePos, I, Candidates: Integer;
  C, Best: TDecodeCandidate;
  Bucket: TFormIndexArray;
begin
  Info := Default(TNativeAsmDisasmInstruction);
  Info.FormIndex := -1;
  Result := False;
  if (Offset < 0) or (Offset >= Length(Code)) then Exit;
  if Mode = dm32 then
  begin
    if TryDecodeOnlyVmxPtwrite(Code, BaseAddress, Offset, Mode, Info) then Exit(True);
  if TryDecodeOnlyKeyLocker(Code, BaseAddress, Offset, Mode, Info) then Exit(True);
    if TryDecodeOnlyVnniInteger(Code, BaseAddress, Offset, Mode, Info) then Exit(True);
    if TryDecodeOnlyModernVector(Code, BaseAddress, Offset, Mode, Info) then Exit(True);
    if not TryDecodeOnly32XOP(Code, BaseAddress, Offset, Info) then
      if not TryDecodeOnly32AMD(Code, BaseAddress, Offset, Info) then
        if not TryDecodeOnly32ModernVex(Code, BaseAddress, Offset, Info) and not TryDecodeOnly32ModernLegacy(Code, BaseAddress, Offset, Info) and not TryDecodeOnly32Avx(Code, BaseAddress, Offset, Info) and not TryDecodeOnly32Extended(Code, BaseAddress, Offset, Info) and not TryDecodeOnly32Simd(Code, BaseAddress, Offset, Info) and not TryDecodeOnly32(Code, BaseAddress, Offset, Info) and not TryDecodeOnly32System(Code, BaseAddress, Offset, Info) and not TryDecodeDatabase32(Code, BaseAddress, Offset, Info) and not TryDecodeOnly32EvexMissing(Code, BaseAddress, Offset, Info) then SetDataFallback(Code, BaseAddress, Offset, Info);
    Exit(True);
  end;
  if TryDecodeOnlyVmxPtwrite(Code, BaseAddress, Offset, Mode, Info) then Exit(True);
  if TryDecodeOnlyKeyLocker(Code, BaseAddress, Offset, Mode, Info) then Exit(True);
  if TryDecodeOnlyVnniInteger(Code, BaseAddress, Offset, Mode, Info) then Exit(True);
  if TryDecodeOnlyModernVector(Code, BaseAddress, Offset, Mode, Info) then Exit(True);
  if TryDecodeOnlyApxEvex(Code, BaseAddress, Offset, Info) then Exit(True);
  if TryDecodeOnlyApxRex2(Code, BaseAddress, Offset, Info) then Exit(True);
  if TryDecodeOnlyModern64(Code, BaseAddress, Offset, Info) then Exit(True);
  Best := Default(TDecodeCandidate);
  Best.FormIndex := -1;
  Best.Score := Low(Integer);
  Candidates := 0;
  Prefix := DecodePrefixes(Code, Offset);
  if DecodeEvex(Code, Prefix.Next, Evex) and not (Prefix.Has66 or Prefix.HasF0 or Prefix.HasF2 or Prefix.HasF3) and (Prefix.Rex = 0) and (Prefix.Next - Offset <= 1) then
  begin
    SetLength(Bucket, 0);
    if Evex.Map in [1, 2, 3] then Bucket := GEvexDecodeIndex[Evex.Map, Evex.PP, Code[Evex.OpcodePos]];
    for I := 0 to High(Bucket) do
      if EvexMatches(Code, Bucket[I], Evex, Prefix.Has67, C) and (C.EndPos - Offset <= 15) then
      begin
        C.Prefix := Prefix;
        Inc(Candidates);
        if C.Score > Best.Score then Best := C;
      end;
  end
  else if DecodeVex(Code, Prefix.Next, Vex) and not (Prefix.Has66 or Prefix.HasF0 or Prefix.HasF2 or Prefix.HasF3) and (Prefix.Rex = 0) and (Prefix.Next - Offset <= 1) then
  begin
    if Vex.Map in [1, 2, 3] then
    begin
      Bucket := GAvxDecodeIndex[Vex.Map, Vex.PP, Code[Vex.OpcodePos]];
      for I := 0 to High(Bucket) do
        if TryDecodeAvx(Code, Bucket[I], Vex, C) and (C.EndPos - Offset <= 15) then
        begin
          if Prefix.Has67 then begin C.RM.Address32 := True; C.RM.RipRelative := False; end;
          Inc(Candidates);
          if C.Score > Best.Score then Best := C;
        end;
      Bucket := GOpmaskDecodeIndex[Vex.Map, Vex.PP, Code[Vex.OpcodePos]];
      for I := 0 to High(Bucket) do
        if TryDecodeOpmask(Code, Bucket[I], Vex, C) and (C.EndPos - Offset <= 15) then
        begin
          if Prefix.Has67 then begin C.RM.Address32 := True; C.RM.RipRelative := False; end;
          Inc(Candidates);
          if C.Score > Best.Score then Best := C;
        end;
      Bucket := GBmiDecodeIndex[Vex.Map, Vex.PP, Code[Vex.OpcodePos]];
      for I := 0 to High(Bucket) do
        if TryDecodeBmi(Code, Bucket[I], Vex, C) and (C.EndPos - Offset <= 15) then
        begin
          if Prefix.Has67 then begin C.RM.Address32 := True; C.RM.RipRelative := False; end;
          Inc(Candidates);
          if C.Score > Best.Score then Best := C;
        end;
    end;
  end
  else
  begin
    if MapOpcodeAt(Code, Prefix.Next, Map, OpcodePos) then
    begin
      Bucket := GCoreDecodeIndex[Map, Code[OpcodePos]];
      for I := 0 to High(Bucket) do
        if TryDecodeCore(Code, Bucket[I], Prefix, Map, OpcodePos, C) and (C.EndPos - Offset <= 15) then
        begin
          Inc(Candidates);
          if C.Score > Best.Score then Best := C;
        end;
      Bucket := GSimdDecodeIndex[Map, Code[OpcodePos]];
      for I := 0 to High(Bucket) do
        if TryDecodeSimd(Code, Bucket[I], Prefix, Map, OpcodePos, C) and (C.EndPos - Offset <= 15) then
        begin
          Inc(Candidates);
          if C.Score > Best.Score then Best := C;
        end;
    end;
  end;
  if Best.FormIndex < 0 then
  begin
    if TryDecodeOnly(Code, BaseAddress, Offset, Info) then Exit(True);
    SetDataFallback(Code, BaseAddress, Offset, Info);
    Exit(True);
  end;
  Best.Prefix := Prefix;
  FillDecodedInfo(Code, BaseAddress, BaseAddress + NativeUInt(Offset), Offset, Candidates, Best, Info);
  Result := True;
end;

class function TNativeAsmDisassembler.DecodeAll(const Code: TBytes; BaseAddress: NativeUInt; Mode: TNativeAsmDisasmMode): TArray<TNativeAsmDisasmInstruction>;
var Offset, N: Integer; Info: TNativeAsmDisasmInstruction;
begin
  SetLength(Result, 0);
  Offset := 0;
  while Offset < Length(Code) do
  begin
    if not DecodeOne(Code, BaseAddress, Offset, Info, Mode) then Break;
    N := Length(Result);
    SetLength(Result, N + 1);
    Result[N] := Info;
    if Info.Size <= 0 then Break;
    Inc(Offset, Info.Size);
  end;
end;

function BytesText(const Bytes: TBytes): string;
var I: Integer;
begin
  Result := '';
  for I := 0 to High(Bytes) do
  begin
    if Result <> '' then Result := Result + ' ';
    Result := Result + IntToHex(Bytes[I], 2);
  end;
end;

class function TNativeAsmDisassembler.FormatInstruction(const Info: TNativeAsmDisasmInstruction; ShowAddress, ShowBytes: Boolean): string;
var B: string;
begin
  Result := '+$' + IntToHex(Info.Offset, 4) + '  ';
  if ShowAddress then Result := Result + '$' + IntToHex(UInt64(Info.Address), SizeOf(Pointer) * 2) + '  ';
  if ShowBytes then
  begin
    B := BytesText(Info.Bytes);
    Result := Result + B;
    if Length(B) < 35 then Result := Result + StringOfChar(' ', 35 - Length(B)) else Result := Result + ' ';
  end;
  Result := Result + Info.Text;
end;

class function TNativeAsmDisassembler.FormatAll(const Code: TBytes; BaseAddress: NativeUInt; Mode: TNativeAsmDisasmMode): string;
var SB: TStringBuilder; Items: TArray<TNativeAsmDisasmInstruction>; I: Integer;
begin
  Items := DecodeAll(Code, BaseAddress, Mode);
  SB := TStringBuilder.Create;
  try
    for I := 0 to High(Items) do SB.AppendLine(FormatInstruction(Items[I]));
    Result := SB.ToString;
  finally
    SB.Free;
  end;
end;

class function TNativeAsmDisassembler.DatabaseName(Database: TNativeAsmDisasmDatabase): string;
begin
  case Database of
    ddbCore: Result := 'Core';
    ddbSimd: Result := 'SIMD';
    ddbBmi: Result := 'BMI';
    ddbAvx: Result := 'AVX';
    ddbData: Result := 'Data';
    ddbEvex: Result := 'EVEX';
    ddbDecodeOnly: Result := 'DecodeOnly';
    ddbOpmask: Result := 'Opmask';
  else
    Result := '';
  end;
end;

initialization
  BuildDecodeIndexes;

end.
