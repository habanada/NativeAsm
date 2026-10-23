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
  TNativeAsmDisasmDatabase = (ddbCore, ddbSimd, ddbBmi, ddbAvx, ddbData);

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
  end;

  TNativeAsmDisassembler = class sealed
  public
    class function DecodeOne(const Code: TBytes; BaseAddress: NativeUInt; Offset: Integer; out Info: TNativeAsmDisasmInstruction): Boolean; static;
    class function DecodeAll(const Code: TBytes; BaseAddress: NativeUInt = 0): TArray<TNativeAsmDisasmInstruction>; static;
    class function FormatInstruction(const Info: TNativeAsmDisasmInstruction; ShowAddress: Boolean = True; ShowBytes: Boolean = True): string; static;
    class function FormatAll(const Code: TBytes; BaseAddress: NativeUInt = 0): string; static;
    class function DatabaseName(Database: TNativeAsmDisasmDatabase): string; static;
  end;

implementation

uses
  NativeAsm.Simd.Db,
  NativeAsm.Avx.Db,
  NativeAsm.Bmi.Db;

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
    EndPos: Integer;
  end;

  TDecodeCandidate = record
    Database: TNativeAsmDisasmDatabase;
    FormIndex: Integer;
    Prefix: TDecodePrefix;
    Vex: TVexPrefix;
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
    if not (Vex.Map in [1, 2, 3]) then Exit;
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

function TryDecodeCore(const Code: TBytes; FormIndex: Integer; const Prefix: TDecodePrefix; Map: TOpcodeMap; OpcodePos: Integer; out C: TDecodeCandidate): Boolean;
var D: PEncodingDescriptor; Op: Byte; Pos, FixBytes: Integer; ForceW: Boolean;
begin
  Result := False;
  C := Default(TDecodeCandidate);
  D := TInstructionDb.Form(FormIndex);
  if D^.OpcodeMap <> Map then Exit;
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
  if Prefix.Has67 <> FormNeeds67(D^) then Exit;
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
    if not ParseLegacyRM(Code, Pos, Prefix.Rex, C.RM) then Exit;
    if Prefix.HasF0 and C.RM.IsRegister then Exit;
    if not CoreOperandShapeMatches(FormIndex, D^, C.RM, Prefix.Rex) then Exit;
    Pos := C.RM.EndPos;
  end
  else
  begin
    if Prefix.HasF0 then Exit;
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

function SimdPrefixMatches(const D: TSimdEncodingDescriptor; const Prefix: TDecodePrefix): Boolean;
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
  Result := (Prefix.LegacyCount = Count) and not Prefix.HasF0 and not Prefix.Has67 and (PrefixByteCount(Prefix, $66) = E66) and (PrefixByteCount(Prefix, $F2) = EF2) and (PrefixByteCount(Prefix, $F3) = EF3);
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

function TryDecodeSimd(const Code: TBytes; FormIndex: Integer; const Prefix: TDecodePrefix; Map: TOpcodeMap; OpcodePos: Integer; out C: TDecodeCandidate): Boolean;
var D: PSimdEncodingDescriptor; Pos, Count0, Count1: Integer;
begin
  Result := False;
  C := Default(TDecodeCandidate);
  D := TSimdInstructionDb.Form(FormIndex);
  if not SimdPrefixMatches(D^, Prefix) then Exit;
  if ((Prefix.Rex and $08) <> 0) <> D^.RexW then Exit;
  if not SimdMapMatches(Map, D^.OpcodeMap) then Exit;
  if Code[OpcodePos] <> D^.Opcode then Exit;
  Pos := OpcodePos + 1;
  if D^.ModRMKind <> smkNone then
  begin
    if Pos >= Length(Code) then Exit;
    if (D^.ModRMKind = smkFixedReg) and (((Code[Pos] shr 3) and 7) <> D^.FixedRegValue) then Exit;
    if (D^.ModRMKind = smkFixedByte) and (Code[Pos] <> D^.FixedModRMByte) then Exit;
    if not ParseLegacyRM(Code, Pos, Prefix.Rex, C.RM) then Exit;
    if not SimdOperandShapeMatches(FormIndex, D^, C.RM, Prefix.Rex) then Exit;
    Pos := C.RM.EndPos;
  end
  else if not SimdOperandShapeMatches(FormIndex, D^, C.RM, Prefix.Rex) then Exit;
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

function TryDecodeAvx(const Code: TBytes; FormIndex: Integer; const Vex: TVexPrefix; out C: TDecodeCandidate): Boolean;
var D: PAvxEncodingDescriptor; Pos, Count: Integer; Spec: PAvxDbOperandSpec; Vsib: Boolean;
begin
  Result := False;
  C := Default(TDecodeCandidate);
  D := TAvxInstructionDb.Form(FormIndex);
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
    if not ParseRMEx(Code, Pos, Vex.R, Vex.X, Vex.B, Vsib, C.RM) then Exit;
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

function TryDecodeBmi(const Code: TBytes; FormIndex: Integer; const Vex: TVexPrefix; out C: TDecodeCandidate): Boolean;
var D: PBmiEncodingDescriptor; Pos, Count: Integer;
begin
  Result := False;
  C := Default(TDecodeCandidate);
  D := TBmiInstructionDb.Form(FormIndex);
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
    if not ParseRMEx(Code, Pos, Vex.R, Vex.X, Vex.B, False, C.RM) then Exit;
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

function GpRegName(Index, Bits: Integer; RexPresent: Boolean): string;
const
  R64: array[0..15] of string = ('rax','rcx','rdx','rbx','rsp','rbp','rsi','rdi','r8','r9','r10','r11','r12','r13','r14','r15');
  R32: array[0..15] of string = ('eax','ecx','edx','ebx','esp','ebp','esi','edi','r8d','r9d','r10d','r11d','r12d','r13d','r14d','r15d');
  R16: array[0..15] of string = ('ax','cx','dx','bx','sp','bp','si','di','r8w','r9w','r10w','r11w','r12w','r13w','r14w','r15w');
  R8L: array[0..15] of string = ('al','cl','dl','bl','spl','bpl','sil','dil','r8b','r9b','r10b','r11b','r12b','r13b','r14b','r15b');
  R8H: array[0..7] of string = ('al','cl','dl','bl','ah','ch','dh','bh');
begin
  if (Index < 0) or (Index > 15) then Exit('?');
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
  else if RM.HasBase then S := GpRegName(RM.BaseReg, 64, True);
  if RM.HasIndex then
  begin
    if S <> '' then S := S + '+';
    if IndexPrefix <> '' then S := S + IndexPrefix + IntToStr(RM.IndexReg) else S := S + GpRegName(RM.IndexReg, 64, True);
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
  Result := SizeName + '[' + S + ']';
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

procedure FillDecodedInfo(const Code: TBytes; BaseAddress, Address: NativeUInt; Offset, Candidates: Integer; const Best: TDecodeCandidate; out Info: TNativeAsmDisasmInstruction);
var DCore: PEncodingDescriptor; DSimd: PSimdEncodingDescriptor; DAvx: PAvxEncodingDescriptor; DBmi: PBmiEncodingDescriptor; N, RelBytes: Integer; Rel: Int64;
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
  N := Info.Size;
  SetLength(Info.Bytes, N);
  if N > 0 then Move(Code[Offset], Info.Bytes[0], N);
end;

class function TNativeAsmDisassembler.DecodeOne(const Code: TBytes; BaseAddress: NativeUInt; Offset: Integer; out Info: TNativeAsmDisasmInstruction): Boolean;
var
  Prefix: TDecodePrefix;
  Vex: TVexPrefix;
  Map: TOpcodeMap;
  OpcodePos, I, Candidates: Integer;
  C, Best: TDecodeCandidate;
  Bucket: TFormIndexArray;
begin
  Info := Default(TNativeAsmDisasmInstruction);
  Info.FormIndex := -1;
  Result := False;
  if (Offset < 0) or (Offset >= Length(Code)) then Exit;
  Best := Default(TDecodeCandidate);
  Best.FormIndex := -1;
  Best.Score := Low(Integer);
  Candidates := 0;
  if DecodeVex(Code, Offset, Vex) then
  begin
    Bucket := GAvxDecodeIndex[Vex.Map, Vex.PP, Code[Vex.OpcodePos]];
    for I := 0 to High(Bucket) do
      if TryDecodeAvx(Code, Bucket[I], Vex, C) and (C.EndPos - Offset <= 15) then
      begin
        Inc(Candidates);
        if C.Score > Best.Score then Best := C;
      end;
    Bucket := GBmiDecodeIndex[Vex.Map, Vex.PP, Code[Vex.OpcodePos]];
    for I := 0 to High(Bucket) do
      if TryDecodeBmi(Code, Bucket[I], Vex, C) and (C.EndPos - Offset <= 15) then
      begin
        Inc(Candidates);
        if C.Score > Best.Score then Best := C;
      end;
  end
  else
  begin
    Prefix := DecodePrefixes(Code, Offset);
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
    SetDataFallback(Code, BaseAddress, Offset, Info);
    Exit(True);
  end;
  FillDecodedInfo(Code, BaseAddress, BaseAddress + NativeUInt(Offset), Offset, Candidates, Best, Info);
  Result := True;
end;

class function TNativeAsmDisassembler.DecodeAll(const Code: TBytes; BaseAddress: NativeUInt): TArray<TNativeAsmDisasmInstruction>;
var Offset, N: Integer; Info: TNativeAsmDisasmInstruction;
begin
  SetLength(Result, 0);
  Offset := 0;
  while Offset < Length(Code) do
  begin
    if not DecodeOne(Code, BaseAddress, Offset, Info) then Break;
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

class function TNativeAsmDisassembler.FormatAll(const Code: TBytes; BaseAddress: NativeUInt): string;
var SB: TStringBuilder; Items: TArray<TNativeAsmDisasmInstruction>; I: Integer;
begin
  Items := DecodeAll(Code, BaseAddress);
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
  else
    Result := '';
  end;
end;

initialization
  BuildDecodeIndexes;

end.
