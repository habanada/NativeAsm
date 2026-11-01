unit NativeAsm.Opmask.Encoder;

{$ALIGN ON}
{$MINENUMSIZE 4}

interface

uses
  System.SysUtils,
  NativeAsm.X86.Model,
  NativeAsm.X86.Encoding;

type
  EX86OpmaskError = class(EX86EncodingError);

  TOpmaskInstructionEncoder = class sealed
  public
    class function SelectForm(const Mnemonic: string; const Operands: array of TX86Operand): Integer; static;
    class function EncodeForm(FormIndex: Integer; const Operands: array of TX86Operand): TBytes; static;
    class function Encode(const Mnemonic: string; const Operands: array of TX86Operand): TBytes; static;
  end;

implementation

uses
  NativeAsm.InstructionDB,
  NativeAsm.Opmask.Db;

function ValidMemory(const Operand: TX86Operand; Size: TX86MemorySize): Boolean;
var
  A: TX86Address;
  Width: TX86RegisterWidth;
begin
  Result := False;
  if (Operand.Kind <> xokMemory) or not Operand.Mem.IsValid or (Operand.Mem.Size <> Size) then Exit;
  A := Operand.Mem.Address;
  if not A.IsValid or A.IsVsib then Exit;
  if (Ord(A.Scale) < Ord(xs1)) or (Ord(A.Scale) > Ord(xs8)) then Exit;
  if A.IsAbsolute and (A.AddressSize = xas32) then
  begin
    if (A.Disp < Low(Int32)) or (A.Disp > Int64(High(Cardinal))) then Exit;
  end
  else if (A.Disp < Low(Int32)) or (A.Disp > High(Int32)) then Exit;
  if A.AddressSize = xas64 then Width := xrw64 else Width := xrw32;
  if A.HasBase and (not A.Base.IsLegacyGp or (A.Base.Width <> Width)) then Exit;
  if A.HasIndex then
  begin
    if not A.Index.IsLegacyGp or (A.Index.Width <> Width) or (A.Index.ID = 4) then Exit;
  end;
  Result := True;
end;

function OperandMatches(Kind: TOpmaskOperandKind; const Operand: TX86Operand): Boolean;
begin
  case Kind of
    ookMask: Result := (Operand.Kind = xokRegister) and Operand.Reg.IsValid and (Operand.Reg.Kind = xrkMask);
    ookGp32: Result := (Operand.Kind = xokRegister) and Operand.Reg.IsLegacyGp and (Operand.Reg.Width = xrw32);
    ookMemory16: Result := ValidMemory(Operand, xms16);
    ookMemory8: Result := ValidMemory(Operand, xms8);
    ookMemory32: Result := ValidMemory(Operand, xms32);
    ookMemory64: Result := ValidMemory(Operand, xms64);
    ookImm8: Result := (Operand.Kind = xokImmediate) and (Operand.Imm >= -128) and (Operand.Imm <= 255);
    ookGp64: Result := (Operand.Kind = xokRegister) and Operand.Reg.IsLegacyGp and (Operand.Reg.Width = xrw64);
  else
    Result := False;
  end;
end;

function FormMatches(const Form: TOpmaskDbForm; const Operands: array of TX86Operand): Boolean;
var
  I: Integer;
begin
  Result := False;
  if Length(Operands) <> Form.OperandCount then Exit;
  for I := 0 to High(Operands) do
    if not OperandMatches(Form.Operands[I], Operands[I]) then Exit;
  Result := True;
end;

class function TOpmaskInstructionEncoder.SelectForm(const Mnemonic: string; const Operands: array of TX86Operand): Integer;
var
  M, I, F: Integer;
begin
  Result := -1;
  M := TOpmaskInstructionDb.MnemonicIndexOf(Mnemonic);
  if M < 0 then Exit;
  for I := 0 to TOpmaskInstructionDb.MnemonicFormCount(M) - 1 do
  begin
    F := TOpmaskInstructionDb.MnemonicFormIndex(M, I);
    if FormMatches(TOpmaskInstructionDb.Form(F)^, Operands) then
    begin
      if Result >= 0 then raise EX86OpmaskError.Create('Ambiguous opmask form');
      Result := F;
    end;
  end;
end;

class function TOpmaskInstructionEncoder.EncodeForm(FormIndex: Integer; const Operands: array of TX86Operand): TBytes;
var
  F: POpmaskDbForm;
  D: TEncodingDescriptor;
  E: TDbEncodingInfo;
  L: TDbVectorLength;
begin
  F := TOpmaskInstructionDb.Form(FormIndex);
  if not FormMatches(F^, Operands) then raise EX86OpmaskError.Create('Invalid operands for opmask form');
  D := Default(TEncodingDescriptor);
  D.Opcode := F^.Opcode;
  D.OperandCount := F^.OperandCount;
  D.ModRMKind := mkFromOperands;
  if (F^.OperandCount = 3) and (F^.Operands[2] = ookImm8) then
  begin
    D.ImmediateOperandIdx := 2;
    D.ImmKind := ikRaw8;
    D.ImmediateBytes := 1;
  end;
  D.ModRegOperandIdx := F^.RegOperand;
  D.ModRmOperandIdx := F^.RmOperand;
  if F^.VexL then L := dbvl256 else L := dbvl128;
  E := TDbEncodingInfo.Vex(F^.OpcodeMap, F^.MandatoryPrefix, F^.W, L, F^.VvvvOperand);
  Result := TX86FormEncoder.EncodeSelected(D, E, Operands);
end;

class function TOpmaskInstructionEncoder.Encode(const Mnemonic: string; const Operands: array of TX86Operand): TBytes;
var
  F: Integer;
begin
  F := SelectForm(Mnemonic, Operands);
  if F < 0 then raise EX86OpmaskError.CreateFmt('Unsupported opmask form or operands: %s', [Mnemonic]);
  Result := EncodeForm(F, Operands);
end;

end.
