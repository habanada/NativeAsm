program NativeAsmDecoderOracle;

{$APPTYPE CONSOLE}

uses
  System.SysUtils,
  System.Classes,
  System.IOUtils,
  NativeAsm.InstructionDB in '..\Source\NativeAsm.InstructionDB.pas',
  NativeAsm.InstructionDB.Generated in '..\Source\NativeAsm.InstructionDB.Generated.pas',
  NativeAsm.Types in '..\Source\NativeAsm.Types.pas',
  NativeAsm.Disassembler in '..\Source\NativeAsm.Disassembler.pas',
  NativeAsm.Evex.Db in '..\Source\NativeAsm.Evex.Db.pas',
  NativeAsm.Opmask.Db in '..\Source\NativeAsm.Opmask.Db.pas',
  NativeAsm.Oracle.Capstone in 'NativeAsm.Oracle.Capstone.pas';

type
  TOracleStats = record
    Cases: Int64;
    Positive: Int64;
    Negative: Int64;
    Fuzz: Int64;
    ExpectedPass: Int64;
    ExpectedFail: Int64;
    BothDecoded: Int64;
    BothUnknown: Int64;
    NativeOnly: Int64;
    CapstoneOnly: Int64;
    LengthDiff: Int64;
    MnemonicDiff: Int64;
    PrefixEquivalent: Int64;
    MnemonicAlias: Int64;
    OperandAlias: Int64;
    OperandDiff: Int64;
    OperandFormatOnly: Int64;
    OperandUnresolved: Int64;
  end;

  TFamilyStats = record
    Name: string;
    Is32: Boolean;
    Counters: TOracleStats;
  end;

var
  Families: TArray<TFamilyStats>;
  Oracle: TCapstoneOracle;
  Stats: array[Boolean] of TOracleStats;
  CorpusPath, DllPath, LogPath: string;
  LogFile: TStreamWriter;
  LogCount, MaxLog, FuzzCount: Integer;
  Seed: UInt64;
  Strict, StrictOperands, StrictCanonicalOperands: Boolean;
  Use32, Use64: Boolean;
  LogFilter: string;

function IsHexDigit(C: Char): Boolean;
begin
  Result := CharInSet(C, ['0'..'9', 'a'..'f', 'A'..'F']);
end;

function IsOperandWord(C: Char): Boolean;
begin
  Result := CharInSet(C, ['0'..'9', 'a'..'z', 'A'..'Z', '_']);
end;

function CanonicalHex(const Digits: string): string;
var
  I: Integer;
begin
  I := 1;
  while (I < Length(Digits)) and (Digits[I] = '0') do Inc(I);
  Result := '0x' + LowerCase(Copy(Digits, I, MaxInt));
end;

function CanonicalOperands(const Source: string): string;
var
  I, J, Start, N: Integer;
  Value: UInt64;
  Token: string;
  Prefix: Boolean;
begin
  Result := '';
  I := 1;
  N := Length(Source);
  while I <= N do
  begin
    if CharInSet(Source[I], [' ', #9, #10, #13]) then
    begin
      J := I;
      while (J <= N) and CharInSet(Source[J], [' ', #9, #10, #13]) do Inc(J);
      if (Result <> '') and (J <= N) and IsOperandWord(Result[Length(Result)]) and IsOperandWord(Source[J]) then
        Result := Result + ' ';
      I := J;
      Continue;
    end;
    Prefix := Source[I] = '$';
    if (not Prefix) and (Source[I] = '0') and (I < N) then Prefix := CharInSet(Source[I + 1], ['x', 'X']);
    if Prefix then
    begin
      if Source[I] = '$' then Start := I + 1 else Start := I + 2;
      J := Start;
      while (J <= N) and IsHexDigit(Source[J]) do Inc(J);
      if (J > Start) and ((J > N) or not IsOperandWord(Source[J])) then
      begin
        Result := Result + CanonicalHex(Copy(Source, Start, J - Start));
        I := J;
        Continue;
      end;
    end;
    if CharInSet(Source[I], ['0'..'9']) then
    begin
      J := I;
      while (J <= N) and CharInSet(Source[J], ['0'..'9']) do Inc(J);
      if (J > N) or not IsOperandWord(Source[J]) then
      begin
        Token := Copy(Source, I, J - I);
        if TryStrToUInt64(Token, Value) then Result := Result + CanonicalHex(IntToHex(Value, 1))
        else Result := Result + Token;
        I := J;
        Continue;
      end;
    end;
    if IsOperandWord(Source[I]) then
    begin
      J := I;
      while (J <= N) and IsOperandWord(Source[J]) do Inc(J);
      Result := Result + LowerCase(Copy(Source, I, J - I));
      I := J;
      Continue;
    end;
    Result := Result + LowerCase(Source[I]);
    Inc(I);
  end;
end;

function OperandsCanonicallyEqual(const Left, Right: string): Boolean;
begin
  Result := SameText(CanonicalOperands(Left), CanonicalOperands(Right));
end;

function MnemonicPrefixEquivalent(const Item: TNativeAsmDisasmInstruction; const ReferenceMnemonic: string): Boolean;
var
  I: Integer;
  PrefixName: string;
begin
  Result := False;
  I := LastDelimiter(' ', ReferenceMnemonic);
  if I = 0 then Exit;
  PrefixName := LowerCase(Copy(ReferenceMnemonic, 1, I - 1));
  if (PrefixName <> 'lock') and (PrefixName <> 'rep') and (PrefixName <> 'repe') and (PrefixName <> 'repne') then Exit;
  if not SameText(Copy(ReferenceMnemonic, I + 1, MaxInt), Item.Mnemonic) then Exit;
  if not SameText(Copy(Item.Text, 1, Length(ReferenceMnemonic)), ReferenceMnemonic) then Exit;
  if Length(Item.Text) <= Length(ReferenceMnemonic) then Exit(Length(Item.Text) = Length(ReferenceMnemonic));
  Result := Item.Text[Length(ReferenceMnemonic) + 1] = ' ';
end;

function MnemonicPresentationAlias(const Item: TNativeAsmDisasmInstruction; const ReferenceMnemonic: string; const Data: TBytes; Is32: Boolean): Boolean;
var A, B: string;
begin
  A := LowerCase(Item.Mnemonic);
  B := LowerCase(ReferenceMnemonic);
  Result := (A = 'fucomip') and (B = 'fucompi') or (A = 'fcomip') and (B = 'fcompi');
  if Result then Exit;
  if Is32 then
  begin
    Result := (A = 'pushad') and (B = 'pushal') or (A = 'popad') and (B = 'popal') or (A = 'xlat') and (B = 'xlatb') or (A = 'jmp') and (B = 'ljmp') or (A = 'call') and (B = 'lcall');
    if Result then Exit;
    if (Length(Data) >= 4) and (Data[High(Data)] = 0) then
    begin
      Result := (A = 'cmpps') and (B = 'cmpeqps') or (A = 'cmppd') and (B = 'cmpeqpd') or (A = 'cmpss') and (B = 'cmpeqss') or (A = 'cmpsd') and (B = 'cmpeqsd');
      if Result then Exit;
    end;
  end;
  Result := False;
end;

function OperandPresentationAlias(const Item: TNativeAsmDisasmInstruction; const Ref: TCapstoneDecoded; const Data: TBytes; Is32: Boolean): Boolean;
var A, B, Name, Reduced: string;
  function WithoutNativeSize(const Value: string): string;
  var Q: string;
  begin
    Q := LowerCase(Value);
    Q := StringReplace(Q, 'm14byte ptr ', '', [rfReplaceAll]);
    Q := StringReplace(Q, 'm28byte ptr ', '', [rfReplaceAll]);
    Q := StringReplace(Q, 'm94byte ptr ', '', [rfReplaceAll]);
    Q := StringReplace(Q, 'm108byte ptr ', '', [rfReplaceAll]);
    Q := StringReplace(Q, 'm512byte ptr ', '', [rfReplaceAll]);
    Q := StringReplace(Q, 'fword ptr ', '', [rfReplaceAll]);
    Q := StringReplace(Q, 'dword ptr ', '', [rfReplaceAll]);
    Result := Q;
  end;
begin
  Result := False;
  Name := LowerCase(Item.Mnemonic);
  A := LowerCase(Trim(Item.OperandText));
  B := LowerCase(Trim(Ref.Operands));
  if (Name = 'fld') or (Name = 'fstp') then
    if OperandsCanonicallyEqual(StringReplace(A, 'tbyte ptr ', 'xword ptr ', [rfReplaceAll]), B) then Exit(True);
  if (Name = 'sha256rnds2') and (Length(B) > 6) and (Copy(B, Length(B) - 5, 6) = ', xmm0') then
    if OperandsCanonicallyEqual(A, Copy(B, 1, Length(B) - 6)) then Exit(True);
  if Is32 and (Name = 'xchg') and (Length(Data) in [1, 2]) and (Data[High(Data)] in [$91..$97]) then
  begin
    if Pos(',', B) > 1 then
      if OperandsCanonicallyEqual(A, Copy(B, Pos(',', B) + 2, MaxInt) + ', ' + Copy(B, 1, Pos(',', B) - 1)) then Exit(True);
  end;
  if (Length(Name) > 0) and (Name[1] = 'f') then
  begin
    if (Name = 'fadd') or (Name = 'fmul') or (Name = 'fsub') or (Name = 'fsubr') or (Name = 'fdiv') or (Name = 'fdivr') or (Name = 'faddp') or (Name = 'fmulp') or (Name = 'fsubp') or (Name = 'fsubrp') or (Name = 'fdivp') or (Name = 'fdivrp') or (Name = 'fucomi') or (Name = 'fcomi') or (Name = 'fucomip') or (Name = 'fcomip') then
    begin
      if (Copy(A, 1, 7) = 'st(0), ') and OperandsCanonicallyEqual(Copy(A, 8, MaxInt), B) then Exit(True);
      if (Length(A) >= 7) and (Copy(A, Length(A) - 6, 7) = ', st(0)') and OperandsCanonicallyEqual(Copy(A, 1, Length(A) - 7), B) then Exit(True);
    end;
  end;
  if Is32 and ((Name = 'cmpps') or (Name = 'cmppd') or (Name = 'cmpss') or (Name = 'cmpsd')) and (Length(Data) >= 4) and (Data[High(Data)] = 0) then
    if (Length(A) >= 5) and (Copy(A, Length(A) - 4, 5) = ', $00') and OperandsCanonicallyEqual(Copy(A, 1, Length(A) - 5), B) then Exit(True);
  if (Name = 'prefetchw') or (Name = 'prefetchnta') or (Name = 'prefetcht0') or (Name = 'prefetcht1') or (Name = 'prefetcht2') or (Name = 'clflush') or (Name = 'clflushopt') or (Name = 'clwb') or (Name = 'invlpg') then
  begin
    Reduced := StringReplace(B, 'byte ptr ', '', [rfReplaceAll]);
    if OperandsCanonicallyEqual(A, Reduced) then Exit(True);
  end;
  if (Name = 'xsave') or (Name = 'xrstor') or (Name = 'xsaveopt') or (Name = 'xsavec') or (Name = 'xsaves') or (Name = 'xrstors') then
  begin
    Reduced := StringReplace(B, 'ptr ', '', [rfReplaceAll]);
    if OperandsCanonicallyEqual(A, Reduced) then Exit(True);
  end;
  if (Name = 'fldenv') or (Name = 'fnstenv') or (Name = 'fxsave') or (Name = 'fxrstor') or (Name = 'sgdt') or (Name = 'sidt') or (Name = 'lgdt') or (Name = 'lidt') or (Name = 'les') or (Name = 'lds') or (Name = 'lss') or (Name = 'lfs') or (Name = 'lgs') then
  begin
    if (Pos('ptr ', B) = 0) or (Name = 'les') or (Name = 'lds') or (Name = 'lss') or (Name = 'lfs') or (Name = 'lgs') then
    begin
      Reduced := StringReplace(B, 'ptr ', '', [rfReplaceAll]);
      if OperandsCanonicallyEqual(WithoutNativeSize(A), Reduced) then Exit(True);
    end;
  end;
end;

function MatchesLogFilter(const Filter, Category: string): Boolean;
begin
  if Filter = 'all' then Exit(True);
  if Filter = 'diagnostic' then Exit((Category <> 'OPERANDS_FORMAT') and (Category <> 'OPERANDS_ALIAS') and (Category <> 'MNEMONIC_ALIAS'));
  if Filter = 'unresolved' then Exit(Category = 'OPERANDS_UNRESOLVED');
  if Filter = 'mnemonic' then Exit(Category = 'MNEMONIC');
  Result := Category = 'OPERANDS_FORMAT';
end;

procedure CheckLogFilter(const Filter, Category: string; Expected: Boolean);
begin
  if MatchesLogFilter(Filter, Category) <> Expected then
    raise Exception.CreateFmt('Oracle log filter mismatch: %s/%s', [Filter, Category]);
end;

procedure CheckOperandPair(const Left, Right: string; Expected: Boolean);
begin
  if OperandsCanonicallyEqual(Left, Right) <> Expected then
    raise Exception.Create('Operand canonicalization mismatch: ' + Left + ' / ' + Right);
end;

procedure OperandSelfTest;
begin
  CheckOperandPair('mm2, qword ptr [rax+$10]', 'mm2, qword ptr [rax + 0x10]', True);
  CheckOperandPair('xmm5, xmmword ptr fs:[edx+eax*8+$24], $73', 'XMM5, XMMWORD PTR FS:[EDX + EAX*8 + 0x24], 115', True);
  CheckOperandPair('eax, $0000', 'eax, 0', True);
  CheckOperandPair('zmm1{k1}{z}, [r9+$0020]{1to8}', 'ZMM1{K1}{Z}, [R9 + 0x20]{1to8}', True);
  CheckOperandPair('eax, dword ptr [rax]', 'eax, qword ptr [rax]', False);
  CheckOperandPair('eax, dword ptr [rax]', 'ecx, dword ptr [rax]', False);
  CheckOperandPair('eax, [rax+rcx*4]', 'eax, [rax+rcx*8]', False);
  CheckOperandPair('eax, fs:[rax]', 'eax, gs:[rax]', False);
  CheckOperandPair('eax, [rax-$10]', 'eax, [rax+$10]', False);
  CheckOperandPair('eax, $73', 'eax, 116', False);
  CheckOperandPair('zmm1{k1}', 'zmm1{k2}', False);
  CheckOperandPair('eax, [rax]', 'eax, [rax], 1', False);
  CheckOperandPair('eax, xmmword ptr [rax]', 'eax, xmmwordptr [rax]', False);
  CheckOperandPair('eax, $FFFFFFFFFFFFFFFF', 'eax, -1', False);
  CheckOperandPair('zmm1{1to8}', 'zmm1{1to16}', False);
  Writeln('Operand canonicalization self-test: 15 passed');
  CheckLogFilter('all', 'OPERANDS_FORMAT', True);
  CheckLogFilter('diagnostic', 'OPERANDS_FORMAT', False);
  CheckLogFilter('diagnostic', 'OPERANDS_ALIAS', False);
  CheckLogFilter('diagnostic', 'MNEMONIC_ALIAS', False);
  CheckLogFilter('diagnostic', 'OPERANDS_UNRESOLVED', True);
  CheckLogFilter('diagnostic', 'MNEMONIC', True);
  CheckLogFilter('diagnostic', 'LENGTH', True);
  CheckLogFilter('diagnostic', 'NATIVE_EXPECTATION', True);
  CheckLogFilter('unresolved', 'OPERANDS_UNRESOLVED', True);
  CheckLogFilter('unresolved', 'MNEMONIC', False);
  CheckLogFilter('mnemonic', 'MNEMONIC', True);
  CheckLogFilter('mnemonic', 'OPERANDS_UNRESOLVED', False);
  CheckLogFilter('format', 'OPERANDS_FORMAT', True);
  CheckLogFilter('format', 'LENGTH', False);
  Writeln('Oracle log filter self-test: 14 passed');
end;

procedure PrefixSelfTest;
var Item: TNativeAsmDisasmInstruction;
begin
  Item := Default(TNativeAsmDisasmInstruction);
  Item.Mnemonic := 'add';
  Item.Text := 'lock add dword ptr [eax], ecx';
  if not MnemonicPrefixEquivalent(Item, 'lock add') then raise Exception.Create('Missing LOCK recognition');
  if MnemonicPrefixEquivalent(Item, 'rep add') then raise Exception.Create('Incorrect REP recognition');
  if MnemonicPrefixEquivalent(Item, 'lock inc') then raise Exception.Create('Incorrect mnemonic recognition');
  if MnemonicPrefixEquivalent(Item, 'lock addx') then raise Exception.Create('Incorrect prefix boundary');
  Item.Mnemonic := 'movsb';
  Item.Text := 'rep movsb';
  if not MnemonicPrefixEquivalent(Item, 'rep movsb') then raise Exception.Create('Missing REP recognition');
  Item.Text := 'movsb';
  if MnemonicPrefixEquivalent(Item, 'rep movsb') then raise Exception.Create('Missing prefix accepted');
  Item.Mnemonic := 'scasb';
  Item.Text := 'repne scasb';
  if not MnemonicPrefixEquivalent(Item, 'repne scasb') then raise Exception.Create('Missing REPNE recognition');
  Writeln('Prefix mnemonic self-test: 7 passed');
end;

procedure SemanticAliasSelfTest;
var Item: TNativeAsmDisasmInstruction; Ref: TCapstoneDecoded;
begin
  Item := Default(TNativeAsmDisasmInstruction);
  Ref := Default(TCapstoneDecoded);
  Item.Mnemonic := 'fadd';
  Item.OperandText := 'st(0), st(3)';
  Ref.Operands := 'st(3)';
  if not OperandPresentationAlias(Item, Ref, TBytes.Create($D8, $C3), True) then raise Exception.Create('x87 implicit ST0');
  Ref.Operands := 'st(2)';
  if OperandPresentationAlias(Item, Ref, TBytes.Create($D8, $C3), True) then raise Exception.Create('x87 register mismatch');
  Item.Mnemonic := 'faddp';
  Item.OperandText := 'st(3), st(0)';
  Ref.Operands := 'st(3)';
  if not OperandPresentationAlias(Item, Ref, TBytes.Create($DE, $C3), False) then raise Exception.Create('x87 trailing ST0');
  Item.Mnemonic := 'fld';
  Item.OperandText := 'tbyte ptr [rax]';
  Ref.Operands := 'xword ptr [rax]';
  if not OperandPresentationAlias(Item, Ref, TBytes.Create($DB, $28), False) then raise Exception.Create('x87 80-bit alias');
  Item.Mnemonic := 'sha256rnds2';
  Item.OperandText := 'xmm1, xmm2';
  Ref.Operands := 'xmm1, xmm2, xmm0';
  if not OperandPresentationAlias(Item, Ref, TBytes.Create($0F, $38, $CB, $CA), False) then raise Exception.Create('SHA implicit XMM0');
  Ref.Operands := 'xmm1, xmm2, xmm1';
  if OperandPresentationAlias(Item, Ref, TBytes.Create($0F, $38, $CB, $CA), False) then raise Exception.Create('SHA incorrect register');
  Item.Mnemonic := 'xchg';
  Item.OperandText := 'eax, ecx';
  Ref.Operands := 'ecx, eax';
  if not OperandPresentationAlias(Item, Ref, TBytes.Create($91), True) then raise Exception.Create('XCHG order');
  if OperandPresentationAlias(Item, Ref, TBytes.Create($89, $C8), True) then raise Exception.Create('XCHG opcode guard');
  Item.Mnemonic := 'cmpps';
  Item.OperandText := 'xmm0, xmm1, $00';
  Ref.Operands := 'xmm0, xmm1';
  if not OperandPresentationAlias(Item, Ref, TBytes.Create($0F, $C2, $C1, $00), True) then raise Exception.Create('CMP predicate immediate');
  if OperandPresentationAlias(Item, Ref, TBytes.Create($0F, $C2, $C1, $01), True) then raise Exception.Create('CMP predicate guard');
  Item.Mnemonic := 'prefetcht0';
  Item.OperandText := '[eax]';
  Ref.Operands := 'byte ptr [eax]';
  if not OperandPresentationAlias(Item, Ref, TBytes.Create($0F, $18, $08), True) then raise Exception.Create('PREFETCH size');
  Item.Mnemonic := 'fldenv';
  Item.OperandText := 'm28byte ptr [rax]';
  Ref.Operands := '[rax]';
  if not OperandPresentationAlias(Item, Ref, TBytes.Create($D9, $20), False) then raise Exception.Create('FLDENV size hint');
  Item.Mnemonic := 'frstor';
  Item.OperandText := 'm108byte ptr [rax]';
  Ref.Operands := 'dword ptr [rax]';
  if OperandPresentationAlias(Item, Ref, TBytes.Create($DD, $20), False) then raise Exception.Create('FRSTOR architecture width');
  Item.Mnemonic := 'lar';
  Item.OperandText := 'eax, bx';
  Ref.Operands := 'eax, ebx';
  if OperandPresentationAlias(Item, Ref, TBytes.Create($0F, $02, $C3), True) then raise Exception.Create('LAR register width');
  Item.Mnemonic := 'clrssbsy';
  Item.OperandText := 'qword ptr [rax]';
  Ref.Operands := 'dword ptr [rax]';
  if OperandPresentationAlias(Item, Ref, TBytes.Create($F3, $0F, $AE, $30), False) then raise Exception.Create('CET width');
  Item.Mnemonic := 'cmpps';
  if not MnemonicPresentationAlias(Item, 'cmpeqps', TBytes.Create($0F, $C2, $C1, $00), True) then raise Exception.Create('CMP mnemonic');
  if MnemonicPresentationAlias(Item, 'cmpeqps', TBytes.Create($0F, $C2, $C1, $01), True) then raise Exception.Create('CMP mnemonic guard');
  Item.Mnemonic := 'fucomip';
  if not MnemonicPresentationAlias(Item, 'fucompi', TBytes.Create($DF, $E8), False) then raise Exception.Create('x87 mnemonic alias');
  Writeln('Semantic alias self-test: 18 passed');
end;

function Option(const S, Key: string; out Value: string): Boolean;
begin
  Result := SameText(Copy(S, 1, Length(Key)), Key);
  if Result then Value := Copy(S, Length(Key) + 1, MaxInt);
end;

function HexBytes(const Source: string): TBytes;
var
  H: string;
  I, N: Integer;
  C: Char;
begin
  H := '';
  for C in Source do
    if CharInSet(C, ['0'..'9', 'a'..'f', 'A'..'F']) then H := H + C
    else if not CharInSet(C, [' ', #9]) then raise Exception.Create('Invalid hex character');
  if (Length(H) = 0) or Odd(Length(H)) or (Length(H) > 128) then raise Exception.Create('Invalid instruction length');
  N := Length(H) div 2;
  SetLength(Result, N);
  for I := 0 to N - 1 do Result[I] := Byte(StrToInt('$' + Copy(H, I * 2 + 1, 2)));
end;

function BytesHex(const Data: TBytes): string;
var
  B: Byte;
begin
  Result := '';
  for B in Data do Result := Result + IntToHex(B, 2);
end;

function NextRandom: UInt64;
begin
  Seed := Seed xor (Seed shl 13);
  Seed := Seed xor (Seed shr 7);
  Seed := Seed xor (Seed shl 17);
  Result := Seed;
end;

procedure LogResult(const Category, Family, ByteText, NativeText, ReferenceText: string; Is32: Boolean);
var
  Line: string;
begin
  if not MatchesLogFilter(LogFilter, Category) then Exit;
  if LogCount >= MaxLog then Exit;
  Inc(LogCount);
  if Is32 then Line := '32' else Line := '64';
  Line := Line + #9 + Family + #9 + Category + #9 + ByteText + #9 + NativeText + #9 + ReferenceText;
  Writeln(Line);
  if Assigned(LogFile) then LogFile.WriteLine(Line);
end;

function FamilyIndex(const Name: string; Is32: Boolean): Integer;
var
  I: Integer;
begin
  for I := 0 to High(Families) do
    if (Families[I].Is32 = Is32) and SameText(Families[I].Name, Name) then Exit(I);
  Result := Length(Families);
  SetLength(Families, Result + 1);
  Families[Result].Name := Name;
  Families[Result].Is32 := Is32;
end;

procedure UpdateFamily(Index: Integer; const Before: TOracleStats; Is32: Boolean);
var
  S: TOracleStats;
begin
  S := Stats[Is32];
  with Families[Index].Counters do
  begin
    Inc(Cases, S.Cases - Before.Cases);
    Inc(Positive, S.Positive - Before.Positive);
    Inc(Negative, S.Negative - Before.Negative);
    Inc(Fuzz, S.Fuzz - Before.Fuzz);
    Inc(ExpectedPass, S.ExpectedPass - Before.ExpectedPass);
    Inc(ExpectedFail, S.ExpectedFail - Before.ExpectedFail);
    Inc(BothDecoded, S.BothDecoded - Before.BothDecoded);
    Inc(BothUnknown, S.BothUnknown - Before.BothUnknown);
    Inc(NativeOnly, S.NativeOnly - Before.NativeOnly);
    Inc(CapstoneOnly, S.CapstoneOnly - Before.CapstoneOnly);
    Inc(LengthDiff, S.LengthDiff - Before.LengthDiff);
    Inc(MnemonicDiff, S.MnemonicDiff - Before.MnemonicDiff);
    Inc(PrefixEquivalent, S.PrefixEquivalent - Before.PrefixEquivalent);
    Inc(MnemonicAlias, S.MnemonicAlias - Before.MnemonicAlias);
    Inc(OperandAlias, S.OperandAlias - Before.OperandAlias);
    Inc(OperandDiff, S.OperandDiff - Before.OperandDiff);
    Inc(OperandFormatOnly, S.OperandFormatOnly - Before.OperandFormatOnly);
    Inc(OperandUnresolved, S.OperandUnresolved - Before.OperandUnresolved);
  end;
end;

procedure CompareCase(const Data: TBytes; Is32: Boolean; const Kind, Family, Expected: string; const Cached: TCapstoneDecoded);
var
  Item: TNativeAsmDisasmInstruction;
  Ref: TCapstoneDecoded;
  NativeOK, NativeKnown, NativeExpected, RefKnown: Boolean;
  Mode: TNativeAsmDisasmMode;
  NativeText, RefText, ByteText: string;
  Index: Integer;
  Before: TOracleStats;
begin
  Index := FamilyIndex(Family, Is32);
  Before := Stats[Is32];
  if Is32 then Mode := dm32 else Mode := dm64;
  NativeOK := TNativeAsmDisassembler.DecodeOne(Data, $400000, 0, Item, Mode);
  Ref := Cached;
  if Assigned(Oracle) then Ref := Oracle.Decode(Data, $400000, Is32);
  NativeKnown := NativeOK and not Item.IsData and (Item.Size >= 1) and (Item.Size <= 15) and (Item.Size <= Length(Data));
  RefKnown := Ref.Valid;
  ByteText := BytesHex(Data);
  Inc(Stats[Is32].Cases);
  NativeText := 'db';
  if NativeKnown then NativeText := LowerCase(Item.Text) + ' size=' + IntToStr(Item.Size);
  RefText := 'unknown';
  if RefKnown then RefText := Ref.Mnemonic + ' ' + Ref.Operands + ' size=' + IntToStr(Ref.Size);
  NativeExpected := True;
  if Kind = 'p' then
  begin
    Inc(Stats[Is32].Positive);
    NativeExpected := NativeKnown and (Item.Size = Length(Data)) and SameText(Item.Mnemonic, Expected);
  end
  else if Kind = 'n' then
  begin
    Inc(Stats[Is32].Negative);
    NativeExpected := NativeOK and Item.IsData and (Item.Size = 1);
  end
  else Inc(Stats[Is32].Fuzz);
  if Kind <> 'f' then
  begin
    if NativeExpected then Inc(Stats[Is32].ExpectedPass)
    else
    begin
      Inc(Stats[Is32].ExpectedFail);
      LogResult('NATIVE_EXPECTATION', Family, ByteText, NativeText, Expected, Is32);
    end;
  end;
  if NativeKnown and RefKnown then
  begin
    Inc(Stats[Is32].BothDecoded);
    if Item.Size <> Ref.Size then
    begin
      Inc(Stats[Is32].LengthDiff);
      LogResult('LENGTH', Family, ByteText, NativeText, RefText, Is32);
    end
    else if MnemonicPrefixEquivalent(Item, Ref.Mnemonic) then Inc(Stats[Is32].PrefixEquivalent)
    else if MnemonicPresentationAlias(Item, Ref.Mnemonic, Data, Is32) then
    begin
      Inc(Stats[Is32].MnemonicAlias);
      LogResult('MNEMONIC_ALIAS', Family, ByteText, NativeText, RefText, Is32);
    end
    else if not SameText(Item.Mnemonic, Ref.Mnemonic) then
    begin
      Inc(Stats[Is32].MnemonicDiff);
      LogResult('MNEMONIC', Family, ByteText, NativeText, RefText, Is32);
    end;
    if not SameText(Trim(Item.OperandText), Trim(Ref.Operands)) then
    begin
      Inc(Stats[Is32].OperandDiff);
      if OperandsCanonicallyEqual(Item.OperandText, Ref.Operands) then
      begin
        Inc(Stats[Is32].OperandFormatOnly);
        LogResult('OPERANDS_FORMAT', Family, ByteText, NativeText, RefText, Is32);
      end
      else if OperandPresentationAlias(Item, Ref, Data, Is32) then
      begin
        Inc(Stats[Is32].OperandAlias);
        LogResult('OPERANDS_ALIAS', Family, ByteText, NativeText, RefText, Is32);
      end
      else
      begin
        Inc(Stats[Is32].OperandUnresolved);
        LogResult('OPERANDS_UNRESOLVED', Family, ByteText, NativeText, RefText, Is32);
      end;
    end;
  end
  else if NativeKnown then Inc(Stats[Is32].NativeOnly)
  else if RefKnown then Inc(Stats[Is32].CapstoneOnly)
  else Inc(Stats[Is32].BothUnknown);
  UpdateFamily(Index, Before, Is32);
end;

procedure LoadCorpus(const Path: string);
var
  Reader: TStreamReader;
  Parts: TArray<string>;
  Line: string;
  LineNo: Integer;
  Is32: Boolean;
  Cached: TCapstoneDecoded;
begin
  Reader := TStreamReader.Create(Path, TEncoding.UTF8, True);
  try
    LineNo := 0;
    while not Reader.EndOfStream do
    begin
      Line := Reader.ReadLine;
      Inc(LineNo);
      if Line = '' then Continue;
      if Line[1] = '#' then Continue;
      Parts := Line.Split(['|']);
      if (Length(Parts) <> 5) and (Length(Parts) <> 8) then raise Exception.CreateFmt('Invalid corpus line %d', [LineNo]);
      if (Parts[0] <> '32') and (Parts[0] <> '64') then raise Exception.CreateFmt('Invalid mode on line %d', [LineNo]);
      Is32 := Parts[0] = '32';
      if (Is32 and not Use32) or ((not Is32) and not Use64) then Continue;
      if (Parts[1] <> 'p') and (Parts[1] <> 'n') then raise Exception.CreateFmt('Invalid case kind on line %d', [LineNo]);
      Cached := Default(TCapstoneDecoded);
      if Length(Parts) = 8 then
      begin
        Cached.Size := StrToInt(Parts[5]);
        Cached.Valid := Cached.Size > 0;
        if Cached.Valid then
        begin
          Cached.Mnemonic := Parts[6];
          if Parts[7] <> '-' then Cached.Operands := Parts[7];
        end;
      end
      else if not Assigned(Oracle) then raise Exception.CreateFmt('Corpus lacks embedded oracle on line %d', [LineNo]);
      CompareCase(HexBytes(Parts[3]), Is32, Parts[1], Parts[2], Parts[4], Cached);
    end;
  finally
    Reader.Free;
  end;
end;

procedure FuzzMode(Is32: Boolean; Count: Integer);
var
  Data: TBytes;
  I, J, Size, K: Integer;
  B: UInt64;
begin
  for I := 0 to Count - 1 do
  begin
    Size := Integer(NextRandom mod 15) + 1;
    SetLength(Data, Size);
    for J := 0 to Size - 1 do
    begin
      B := NextRandom;
      Data[J] := Byte(B and $FF);
    end;
    K := I mod 8;
    if Size > 1 then
      case K of
        0: Data[0] := $66;
        1: Data[0] := $67;
        2: Data[0] := $F0;
        3: Data[0] := $F3;
        4: Data[0] := $C4;
        5: Data[0] := $C5;
        6: Data[0] := $62;
        7: Data[0] := $0F;
      end;
    CompareCase(Data, Is32, 'f', 'fuzz', '', Default(TCapstoneDecoded));
  end;
end;

procedure PrintStats(Is32: Boolean);
var
  S: TOracleStats;
  M: string;
begin
  S := Stats[Is32];
  if Is32 then M := 'x86-32' else M := 'x86-64';
  Writeln(M, ' cases=', S.Cases, ' positive=', S.Positive, ' negative=', S.Negative, ' fuzz=', S.Fuzz);
  Writeln('  native_expectations: pass=', S.ExpectedPass, ' fail=', S.ExpectedFail);
  Writeln('  oracle_overlap: both=', S.BothDecoded, ' neither=', S.BothUnknown, ' native_only=', S.NativeOnly, ' capstone_only=', S.CapstoneOnly);
  Writeln('  overlap_differences: length=', S.LengthDiff, ' mnemonic=', S.MnemonicDiff, ' prefix_equivalent=', S.PrefixEquivalent, ' mnemonic_alias=', S.MnemonicAlias, ' operand_text=', S.OperandDiff, ' format_only=', S.OperandFormatOnly, ' operand_alias=', S.OperandAlias, ' unresolved=', S.OperandUnresolved);
end;

procedure PrintFamilies;
var
  I: Integer;
  S: TOracleStats;
  ModeText: string;
begin
  Writeln('Per-family measurements:');
  for I := 0 to High(Families) do
  begin
    S := Families[I].Counters;
    if Families[I].Is32 then ModeText := '32' else ModeText := '64';
    Writeln('  ', ModeText, ' ', Families[I].Name, ' cases=', S.Cases, ' expected_fail=', S.ExpectedFail,
      ' oracle_overlap=', S.BothDecoded, ' capstone_only=', S.CapstoneOnly, ' native_only=', S.NativeOnly,
      ' length_diff=', S.LengthDiff, ' mnemonic_diff=', S.MnemonicDiff, ' prefix_equivalent=', S.PrefixEquivalent, ' mnemonic_alias=', S.MnemonicAlias, ' operand_diff=', S.OperandDiff, ' format_only=', S.OperandFormatOnly, ' operand_alias=', S.OperandAlias, ' unresolved=', S.OperandUnresolved);
  end;
end;

procedure Usage;
begin
  Writeln('NativeAsmDecoderOracle --corpus=<oracle_cases.tsv> [--capstone=<absolute Win64 capstone.dll>] [--mode=32|64|both]');
  Writeln('  [--fuzz=100000] [--seed=12345] [--maxlog=100] [--log=<diff.tsv>] [--strict] [--strict-operands]');
  Writeln('  [--strict-canonical-operands] [--selftest-operands] [--log-filter=all|diagnostic|unresolved|mnemonic|format]');
  Writeln('Exit codes: 0=all native corpus expectations passed; 2=corpus failures; 3=strict oracle mismatch; 4=setup/error');
end;

function Main: Integer;
var
  I, ExitCode: Integer;
  S, Value: string;
  Fuzz64Seed: UInt64;
  Failures, Differences: Int64;
  SelfTestOperands: Boolean;
begin
  Result := 0;
  DllPath := '';
  CorpusPath := '';
  LogPath := '';
  Use32 := True;
  Use64 := True;
  FuzzCount := 0;
  Seed := 88172645463325252;
  MaxLog := 100;
  LogFilter := 'all';
  Strict := False;
  StrictOperands := False;
  StrictCanonicalOperands := False;
  SelfTestOperands := False;
  for I := 1 to ParamCount do
  begin
    S := ParamStr(I);
    if Option(S, '--capstone=', Value) then DllPath := Value
    else if Option(S, '--corpus=', Value) then CorpusPath := Value
    else if Option(S, '--log=', Value) then LogPath := Value
    else if Option(S, '--log-filter=', Value) then
    begin
      LogFilter := LowerCase(Value);
      if (LogFilter <> 'all') and (LogFilter <> 'diagnostic') and (LogFilter <> 'unresolved') and
        (LogFilter <> 'mnemonic') and (LogFilter <> 'format') then raise Exception.Create('Invalid log filter');
    end
    else if Option(S, '--fuzz=', Value) then FuzzCount := StrToInt(Value)
    else if Option(S, '--seed=', Value) then Seed := StrToUInt64(Value)
    else if Option(S, '--maxlog=', Value) then MaxLog := StrToInt(Value)
    else if Option(S, '--mode=', Value) then
    begin
      if not SameText(Value, 'both') and not SameText(Value, '32') and not SameText(Value, '64') then raise Exception.Create('Invalid mode');
      Use32 := SameText(Value, 'both') or SameText(Value, '32');
      Use64 := SameText(Value, 'both') or SameText(Value, '64');
    end
    else if SameText(S, '--strict') then Strict := True
    else if SameText(S, '--strict-operands') then StrictOperands := True
    else if SameText(S, '--strict-canonical-operands') then StrictCanonicalOperands := True
    else if SameText(S, '--selftest-operands') then SelfTestOperands := True
    else if SameText(S, '--help') then
    begin
      Usage;
      Exit;
    end
    else raise Exception.Create('Unknown option: ' + S);
  end;
  if SelfTestOperands then
  begin
    OperandSelfTest;
    PrefixSelfTest;
    SemanticAliasSelfTest;
    Exit(0);
  end;
  if (DllPath <> '') and ((not TPath.IsPathRooted(DllPath)) or (not FileExists(DllPath))) then
    raise Exception.Create('Supply an absolute path to a Win64 Capstone 6.0 DLL');
  if (CorpusPath = '') and (FuzzCount = 0) then raise Exception.Create('Supply a corpus or nonzero fuzz count');
  if (FuzzCount < 0) or (MaxLog < 0) or (Seed = 0) then raise Exception.Create('Invalid count, log limit or zero seed');
  if (FuzzCount > 0) and (DllPath = '') then raise Exception.Create('Fuzz requires a live Capstone Win64 DLL');
  if DllPath <> '' then Oracle := TCapstoneOracle.Create(DllPath);
  try
    if Assigned(Oracle) then Writeln('NativeASM decoder / live Capstone ', Oracle.Version)
    else Writeln('NativeASM decoder / cached Capstone 6.0 Alpha11 references');
    if LogPath <> '' then LogFile := TStreamWriter.Create(LogPath, False, TEncoding.UTF8);
    try
      if CorpusPath <> '' then LoadCorpus(CorpusPath);
      Fuzz64Seed := Seed;
      if Use32 then FuzzMode(True, FuzzCount);
      Seed := Fuzz64Seed;
      if Use64 then FuzzMode(False, FuzzCount);
      if Use32 then PrintStats(True);
      if Use64 then PrintStats(False);
      PrintFamilies;
      Failures := Stats[True].ExpectedFail + Stats[False].ExpectedFail;
      Differences := Stats[True].LengthDiff + Stats[False].LengthDiff + Stats[True].MnemonicDiff + Stats[False].MnemonicDiff;
      ExitCode := 0;
      if Failures > 0 then ExitCode := 2
      else if (Strict and (Differences > 0)) or (StrictOperands and (Stats[True].OperandDiff + Stats[False].OperandDiff > 0)) or
        (StrictCanonicalOperands and (Stats[True].OperandUnresolved + Stats[False].OperandUnresolved > 0)) then ExitCode := 3;
      Writeln('Exit code: ', ExitCode);
      Result := ExitCode;
    finally
      LogFile.Free;
    end;
  finally
    Oracle.Free;
  end;
end;

var
  Status: Integer;
begin
  try
    Status := Main;
    if Status <> 0 then Halt(Status);
  except
    on E: Exception do
    begin
      Writeln(E.ClassName, ': ', E.Message);
      Usage;
      Halt(4);
    end;
  end;
end.
