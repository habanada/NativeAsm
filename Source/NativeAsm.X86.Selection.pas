unit NativeAsm.X86.Selection;

{$ALIGN ON}
{$MINENUMSIZE 4}

interface

uses
  System.SysUtils,
  NativeAsm.Types,
  NativeAsm.InstructionDB,
  NativeAsm.X86.Model;

type
  EX86SelectionError = class(EX86ModelError);

  TX86FormSelector = record
    class function FormMatches(FormIndex: Integer; const Operands: array of TX86Operand): Boolean; static;
    class function SelectForm(const Mnemonic: string; const Operands: array of TX86Operand): Integer; static;
  end;

implementation

type
  TX86OperandMap = array[0..7] of ShortInt;

function RegClassMatches(RegClass: TDbRegClass; const Reg: TX86RegisterRef): Boolean;
begin
  if not Reg.IsValid then Exit(False);
  case RegClass of
    rcGp8Any: Result := (Reg.Kind = xrkGp) and (Reg.Width in [xrw8, xrw8High]);
    rcGp8Lo: Result := (Reg.Kind = xrkGp) and (Reg.Width = xrw8);
    rcGp8Hi: Result := (Reg.Kind = xrkGp) and (Reg.Width = xrw8High);
    rcGp16: Result := (Reg.Kind = xrkGp) and (Reg.Width = xrw16);
    rcGp32: Result := (Reg.Kind = xrkGp) and (Reg.Width = xrw32);
    rcGp64: Result := (Reg.Kind = xrkGp) and (Reg.Width = xrw64);
    rcVec128: Result := (Reg.Kind = xrkVector) and (Reg.Width = xrw128);
    rcVec256: Result := (Reg.Kind = xrkVector) and (Reg.Width = xrw256);
    rcVec512: Result := (Reg.Kind = xrkVector) and (Reg.Width = xrw512);
  else
    Result := False;
  end;
end;

function MemClassMatches(MemClass: TDbMemClass; const Mem: TX86MemoryOperand): Boolean;
begin
  if not Mem.IsValid then Exit(False);
  case MemClass of
    mcUnspecified: Result := True;
    mc8: Result := Mem.Size in [xmsUnspecified, xms8];
    mc16: Result := Mem.Size in [xmsUnspecified, xms16];
    mc32: Result := Mem.Size in [xmsUnspecified, xms32];
    mc64: Result := Mem.Size in [xmsUnspecified, xms64];
    mc128: Result := Mem.Size in [xmsUnspecified, xms128];
    mc256: Result := Mem.Size in [xmsUnspecified, xms256];
    mc512: Result := Mem.Size in [xmsUnspecified, xms512];
  else
    Result := False;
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

function FixedRegisterMatches(const Spec: TDbOperandSpec; const Reg: TX86RegisterRef): Boolean;
var
  Width: TX86RegisterWidth;
begin
  if Reg.Kind <> xrkGp then Exit(False);
  case Spec.FixedRegType of
    rt8: Width := xrw8;
    rt8High: Width := xrw8High;
    rt16: Width := xrw16;
    rt32: Width := xrw32;
    rt64: Width := xrw64;
  else
    Exit(False);
  end;
  Result := (Reg.ID = Spec.FixedRegID) and (Reg.Width = Width);
end;

function OperandMatches(const Spec: TDbOperandSpec; const Operand: TX86Operand): Boolean;
begin
  Result := False;
  case Operand.Kind of
    xokRegister:
      begin
        if (Spec.Kinds and DB_OK_REG) = 0 then Exit;
        if (Spec.FixedFlags and DB_FO_HAS_REG) <> 0 then Exit(FixedRegisterMatches(Spec, Operand.Reg));
        Result := RegClassMatches(Spec.RegClass, Operand.Reg);
      end;
    xokMemory:
      begin
        if (Spec.Kinds and DB_OK_MEM) = 0 then Exit;
        Result := MemClassMatches(Spec.MemClass, Operand.Mem);
      end;
    xokImmediate:
      begin
        if (Spec.Kinds and DB_OK_IMM) = 0 then Exit;
        if (Spec.FixedFlags and DB_FO_HAS_IMMEDIATE) <> 0 then Exit(Operand.Imm = Spec.FixedImm);
        Result := ImmKindMatches(Spec.ImmKind, Operand.Imm);
      end;
  end;
end;

function BuildOperandMap(FormIndex: Integer; const Operands: array of TX86Operand; out Map: TX86OperandMap): Boolean;
var
  D: PEncodingDescriptor;
  Spec: PDbOperandSpec;
  SourceIndex, ActualIndex, I: Integer;
begin
  for I := Low(Map) to High(Map) do Map[I] := -1;
  D := TInstructionDb.Form(FormIndex);
  if D^.OperandCount > Length(Map) then Exit(False);
  ActualIndex := 0;
  for SourceIndex := 0 to D^.OperandCount - 1 do
  begin
    Spec := TInstructionDb.Operand(FormIndex, SourceIndex);
    if (Spec^.FixedFlags and DB_FO_IS_IMPLICIT) <> 0 then Continue;
    if ActualIndex >= Length(Operands) then Exit(False);
    if not Operands[ActualIndex].IsValid then Exit(False);
    if not OperandMatches(Spec^, Operands[ActualIndex]) then Exit(False);
    Map[SourceIndex] := ActualIndex;
    Inc(ActualIndex);
  end;
  Result := ActualIndex = Length(Operands);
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
    case Operands[I].Kind of
      xokRegister:
        if (Operands[I].Reg.Kind = xrkGp) and (Operands[I].Reg.Width = xrw64) then Exit(True);
      xokMemory:
        if Operands[I].Mem.Size = xms64 then Exit(True);
    end;
  Result := False;
end;

function NeedsLegacyRex(const Encoding: TDbEncodingInfo; const Operands: array of TX86Operand): Boolean;
var
  I: Integer;
  R: TX86RegisterRef;
begin
  Result := ResolveW(Encoding, Operands);
  for I := 0 to High(Operands) do
    case Operands[I].Kind of
      xokRegister:
        begin
          R := Operands[I].Reg;
          if R.Kind = xrkGp then
            Result := Result or (R.ID >= 8) or ((R.Width = xrw8) and (R.ID >= 4))
          else if R.Kind = xrkVector then
            Result := Result or (R.ID >= 8);
        end;
      xokMemory:
        begin
          if Operands[I].Mem.Address.HasBase then Result := Result or (Operands[I].Mem.Address.Base.ID >= 8);
          if Operands[I].Mem.Address.HasIndex then Result := Result or (Operands[I].Mem.Address.Index.ID >= 8);
        end;
    end;
end;

function AddressWidthsValid(const Address: TX86Address): Boolean;
var
  Width: TX86RegisterWidth;
begin
  if Address.AddressSize = xas64 then Width := xrw64 else Width := xrw32;
  if Address.HasBase and ((Address.Base.Kind <> xrkGp) or (Address.Base.Width <> Width)) then Exit(False);
  if Address.HasIndex and (Address.Index.Kind = xrkGp) then
  begin
    if Address.Index.Width <> Width then Exit(False);
    if Address.Index.ID = 4 then Exit(False);
  end;
  Result := True;
end;

function FamilyAcceptsOperands(const Encoding: TDbEncodingInfo; const Operands: array of TX86Operand): Boolean;
var
  I: Integer;
  O: TX86Operand;
  R: TX86RegisterRef;
  HasHigh8: Boolean;
begin
  Result := False;
  HasHigh8 := False;
  for I := 0 to High(Operands) do
  begin
    O := Operands[I];
    case O.Kind of
      xokRegister:
        begin
          R := O.Reg;
          HasHigh8 := HasHigh8 or ((R.Kind = xrkGp) and (R.Width = xrw8High));
          case Encoding.EffectivePrefix of
            dbpLegacyRex:
              if ((R.Kind in [xrkGp, xrkVector]) and (R.ID > 15)) then Exit;
            dbpRex2:
              begin
                if R.Kind <> xrkGp then Exit;
                if R.Width = xrw8High then Exit;
              end;
            dbpVex:
              begin
                if (R.Kind in [xrkGp, xrkVector]) and (R.ID > 15) then Exit;
                if (R.Kind = xrkGp) and (R.Width = xrw8High) then Exit;
              end;
            dbpEvex:
              if (R.Kind = xrkGp) and (R.Width = xrw8High) then Exit;
          end;
        end;
      xokMemory:
        begin
          if not AddressWidthsValid(O.Mem.Address) then Exit;
          if O.Mem.Address.HasBase then
          begin
            R := O.Mem.Address.Base;
            if (Encoding.EffectivePrefix in [dbpLegacyRex, dbpVex]) and (R.ID > 15) then Exit;
          end;
          if O.Mem.Address.HasIndex then
          begin
            R := O.Mem.Address.Index;
            if O.Mem.Address.IsVsib then
            begin
              if not (Encoding.EffectivePrefix in [dbpVex, dbpEvex]) then Exit;
              if (Encoding.EffectivePrefix = dbpVex) and (R.ID > 15) then Exit;
            end
            else if (Encoding.EffectivePrefix in [dbpLegacyRex, dbpVex]) and (R.ID > 15) then
              Exit;
          end;
        end;
    end;
  end;
  if HasHigh8 and (Encoding.EffectivePrefix <> dbpLegacyRex) then Exit;
  if HasHigh8 and NeedsLegacyRex(Encoding, Operands) then Exit;
  Result := True;
end;

function FormMatchesInternal(FormIndex: Integer; const Operands: array of TX86Operand; out Map: TX86OperandMap): Boolean;
var
  E: TDbEncodingInfo;
begin
  Result := BuildOperandMap(FormIndex, Operands, Map);
  if not Result then Exit;
  E := TInstructionDb.EncodingInfo(FormIndex);
  Result := FamilyAcceptsOperands(E, Operands);
end;

function MemoryKey(FormIndex: Integer; const Operands: array of TX86Operand; const Map: TX86OperandMap): UInt64;
var
  D: PEncodingDescriptor;
  Spec: PDbOperandSpec;
  I, A: Integer;
begin
  Result := 0;
  D := TInstructionDb.Form(FormIndex);
  for I := 0 to D^.OperandCount - 1 do
  begin
    A := Map[I];
    if (A < 0) or (Operands[A].Kind <> xokMemory) or (Operands[A].Mem.Size <> xmsUnspecified) then Continue;
    Spec := TInstructionDb.Operand(FormIndex, I);
    Result := Result or (UInt64(Ord(Spec^.MemClass)) shl (A * 4));
  end;
end;

function PrefixLength(FormIndex: Integer; const Operands: array of TX86Operand): Integer;
var
  D: PEncodingDescriptor;
  E: TDbEncodingInfo;
  I: Integer;
  Need66, Need67, NeedRex, Vex2: Boolean;
begin
  D := TInstructionDb.Form(FormIndex);
  E := TInstructionDb.EncodingInfo(FormIndex);
  Need66 := D^.Raw66 or (D^.MandatoryPrefix = mp66) or (D^.Legacy66Policy in [p66ForceOperandSize, p66MandatoryOpcode]);
  if D^.Legacy66Policy = p66ByResolvedGpWidth then
    for I := 0 to High(Operands) do
      case Operands[I].Kind of
        xokRegister: Need66 := Need66 or ((Operands[I].Reg.Kind = xrkGp) and (Operands[I].Reg.Width = xrw16));
        xokMemory: Need66 := Need66 or (Operands[I].Mem.Size = xms16);
      end;
  Need67 := D^.Raw67;
  for I := 0 to High(Operands) do
    if (Operands[I].Kind = xokMemory) and (Operands[I].Mem.Address.AddressSize = xas32) then Need67 := True;
  Result := Ord(Need67);
  case E.EffectivePrefix of
    dbpLegacyRex:
      begin
        if D^.MandatoryPrefix in [mpF2, mpF3] then Inc(Result);
        if Need66 then Inc(Result);
        case E.OpcodeMap of
          dbom1: Inc(Result);
          dbom2, dbom3: Inc(Result, 2);
        end;
        NeedRex := NeedsLegacyRex(E, Operands);
        if NeedRex then Inc(Result);
      end;
    dbpRex2:
      begin
        if D^.MandatoryPrefix in [mp66, mpF2, mpF3] then Inc(Result);
        Inc(Result, 2);
      end;
    dbpVex:
      begin
        Vex2 := (E.OpcodeMap = dbom1) and not ResolveW(E, Operands);
        if Vex2 then
          for I := 0 to High(Operands) do
            case Operands[I].Kind of
              xokRegister:
                if (Operands[I].Reg.Kind = xrkGp) and (Operands[I].Reg.ID >= 8) then Vex2 := False;
              xokMemory:
                if (Operands[I].Mem.Address.HasBase and (Operands[I].Mem.Address.Base.ID >= 8)) or
                   (Operands[I].Mem.Address.HasIndex and (Operands[I].Mem.Address.Index.ID >= 8)) then Vex2 := False;
            end;
        if Vex2 then Inc(Result, 2) else Inc(Result, 3);
      end;
    dbpEvex: Inc(Result, 4);
  end;
end;

function ScoreForm(FormIndex: Integer; const Operands: array of TX86Operand; const Map: TX86OperandMap): Integer;
var
  D: PEncodingDescriptor;
  Spec: PDbOperandSpec;
  I, A, EncLen: Integer;
begin
  D := TInstructionDb.Form(FormIndex);
  EncLen := 1 + PrefixLength(FormIndex, Operands) + D^.ImmediateBytes + D^.ImmediateBytes2;
  if D^.ModRMKind <> mkNone then Inc(EncLen);
  Result := 10000 - EncLen * 32;
  if D^.SourceAlt then Inc(Result);
  if Length(Operands) > 0 then
  begin
    if Operands[0].Kind = xokRegister then
    begin
      if D^.SourceTag = efRM then Inc(Result, 2)
      else if D^.SourceTag = efOP then Inc(Result);
    end
    else if (Operands[0].Kind = xokMemory) and (D^.SourceTag in [efMR, efM]) then
      Inc(Result, 2);
  end;
  for I := 0 to D^.OperandCount - 1 do
  begin
    A := Map[I];
    if A < 0 then Continue;
    Spec := TInstructionDb.Operand(FormIndex, I);
    if (Operands[A].Kind = xokMemory) and (Operands[A].Mem.Size <> xmsUnspecified) and (Spec^.MemClass <> mcUnspecified) then Inc(Result);
  end;
end;

class function TX86FormSelector.FormMatches(FormIndex: Integer; const Operands: array of TX86Operand): Boolean;
var
  Map: TX86OperandMap;
begin
  Result := FormMatchesInternal(FormIndex, Operands, Map);
end;

class function TX86FormSelector.SelectForm(const Mnemonic: string; const Operands: array of TX86Operand): Integer;
var
  M, P, F, BestScore, Score: Integer;
  Map: TX86OperandMap;
  Key, SeenKey: UInt64;
  HaveKey, AmbiguousMemory: Boolean;
begin
  Result := -1;
  BestScore := Low(Integer);
  SeenKey := 0;
  HaveKey := False;
  AmbiguousMemory := False;
  M := TInstructionDb.MnemonicIndexOf(Mnemonic);
  if M < 0 then Exit;
  for P := 0 to TInstructionDb.MnemonicFormCount(M) - 1 do
  begin
    F := TInstructionDb.MnemonicFormIndex(M, P);
    if not FormMatchesInternal(F, Operands, Map) then Continue;
    Key := MemoryKey(F, Operands, Map);
    if Key <> 0 then
    begin
      if not HaveKey then
      begin
        SeenKey := Key;
        HaveKey := True;
      end
      else if Key <> SeenKey then
        AmbiguousMemory := True;
    end;
    Score := ScoreForm(F, Operands, Map);
    if Score > BestScore then
    begin
      BestScore := Score;
      Result := F;
    end;
  end;
  if AmbiguousMemory then raise EX86SelectionError.CreateFmt('Ambiguous unsized memory form for %s', [Mnemonic]);
end;

end.
