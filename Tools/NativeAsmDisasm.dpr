{ NativeASM | Copyright (c) 2026 Selahattin Erkoc }
{ SPDX-License-Identifier: MIT }
program NativeAsmDisasm;

{$APPTYPE CONSOLE}

uses
  System.SysUtils,
  System.IOUtils,
  NativeAsm.InstructionDB in '..\Source\NativeAsm.InstructionDB.pas',
  NativeAsm.InstructionDB.Generated in '..\Source\NativeAsm.InstructionDB.Generated.pas',
  NativeAsm.Types in '..\Source\NativeAsm.Types.pas',
  NativeAsm.Disassembler in '..\Source\NativeAsm.Disassembler.pas',
  NativeAsm.Evex.Db in '..\Source\NativeAsm.Evex.Db.pas',
  NativeAsm.Opmask.Db in '..\Source\NativeAsm.Opmask.Db.pas';

function ParseBase(const S: string): NativeUInt;
var V: UInt64; T: string;
begin
  T := Trim(S);
  if T = '' then Exit(0);
  if Copy(T, 1, 1) = '$' then T := Copy(T, 2, MaxInt)
  else if SameText(Copy(T, 1, 2), '0x') then T := Copy(T, 3, MaxInt);
  if not TryStrToUInt64('$' + T, V) then raise EConvertError.CreateFmt('Invalid base address: %s', [S]);
  Result := NativeUInt(V);
end;

function SupportText(Value: TNativeSupport): string;
begin
  case Value of
    nsSupported: Result := 'supported';
    nsPartial: Result := 'partial';
    nsSourceOnly: Result := 'source-only';
  else
    Result := '?';
  end;
end;

var
  FileName: string;
  BaseAddress: NativeUInt;
  ShowMeta: Boolean;
  Mode: TNativeAsmDisasmMode;
  Code: TBytes;
  Items: TArray<TNativeAsmDisasmInstruction>;
  I: Integer;
begin
  try
    if ParamCount < 1 then
    begin
      Writeln('Usage: NativeAsmDisasm <file.bin> [base-address] [/meta] [/32|/64]');
      Halt(1);
    end;
    FileName := ParamStr(1);
    BaseAddress := 0;
    ShowMeta := False;
    Mode := dm64;
    for I := 2 to ParamCount do
      if SameText(ParamStr(I), '/meta') then ShowMeta := True
      else if SameText(ParamStr(I), '/32') then Mode := dm32
      else if SameText(ParamStr(I), '/64') then Mode := dm64
      else BaseAddress := ParseBase(ParamStr(I));
    Code := TFile.ReadAllBytes(FileName);
    Items := TNativeAsmDisassembler.DecodeAll(Code, BaseAddress, Mode);
    Writeln('NativeAsm InstructionDB Disassembler');
    Writeln('File      : ', FileName);
    Writeln('Size      : ', Length(Code), ' bytes');
    if Mode = dm32 then Writeln('Mode      : x86-32');
    Writeln('Base      : $', IntToHex(BaseAddress, SizeOf(Pointer) * 2));
    Writeln('DB        : ', TInstructionDb.MnemonicCount, ' mnemonics / ', TInstructionDb.FormCount, ' forms');
    Writeln('EVEX      : ', TEvexInstructionDb.MnemonicCount, ' mnemonics / ', TEvexInstructionDb.FormCount, ' forms');
    Writeln('Opmask    : ', TOpmaskInstructionDb.MnemonicCount, ' mnemonics / ', TOpmaskInstructionDb.FormCount, ' forms');
    Writeln;
    for I := 0 to High(Items) do
    begin
      Writeln(TNativeAsmDisassembler.FormatInstruction(Items[I]));
      if ShowMeta then
      begin
        Writeln('          database=', TNativeAsmDisassembler.DatabaseName(Items[I].Database), ' form=', Items[I].FormIndex, ' candidates=', Items[I].CandidateCount);
        if Items[I].HasNativeMetadata then Writeln('          support=', SupportText(Items[I].NativeSupport));
        if Items[I].SourceSignature <> '' then Writeln('          signature=', Items[I].SourceSignature);
        if Items[I].SourceEncoding <> '' then Writeln('          encoding=', Items[I].SourceEncoding);
        if Items[I].Extension <> '' then Writeln('          extension=', Items[I].Extension);
      end;
    end;
  except
    on E: Exception do
    begin
      Writeln(E.ClassName, ': ', E.Message);
      Halt(2);
    end;
  end;
end.
