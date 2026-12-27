program NativeAsmEncodingProbe;

uses
  System.SysUtils,
{$IFDEF NATIVEASM_BUILDER_PROBE}
  NativeAsm.Builder,
{$ENDIF}
  NativeAsm.X86.Model,
  NativeAsm.Evex.Db,
  NativeAsm.Evex.Encoder,
  NativeAsm.Opmask.Encoder;

function Take(var Value: string; Separator: Char): string;
var
  P: Integer;
begin
  P := Pos(Separator, Value);
  if P = 0 then
  begin
    Result := Value;
    Value := '';
  end
  else
  begin
    Result := Copy(Value, 1, P - 1);
    Delete(Value, 1, P);
  end;
end;

function Width(Bits: Integer): TX86RegisterWidth;
begin
  case Bits of
    8: Result := xrw8;
    16: Result := xrw16;
    32: Result := xrw32;
    64: Result := xrw64;
    128: Result := xrw128;
    256: Result := xrw256;
    512: Result := xrw512;
  else
    raise EArgumentException.Create('Unsupported register width');
  end;
end;

function MemorySize(Bits: Integer): TX86MemorySize;
begin
  case Bits of
    8: Result := xms8;
    16: Result := xms16;
    32: Result := xms32;
    64: Result := xms64;
    128: Result := xms128;
    256: Result := xms256;
    512: Result := xms512;
  else
    raise EArgumentException.Create('Unsupported memory width');
  end;
end;

function ReadOperand(Value: string): TX86Operand;
var
  Kind, IndexKind: string;
  ID, Bits, AddressBits, BaseID, IndexID, IndexBits, ScaleValue: Integer;
  A: TX86Address;
begin
  Kind := Take(Value, ':');
  if Kind = 'I' then Exit(TX86Operand.ImmOp(StrToInt64(Take(Value, ':'))));
  if Kind <> 'M' then
  begin
    ID := StrToInt(Take(Value, ':'));
    Bits := StrToInt(Take(Value, ':'));
    if Kind = 'K' then Exit(TX86Operand.RegOp(TX86RegisterRef.Mask(ID)));
    if Kind = 'G' then Exit(TX86Operand.RegOp(TX86RegisterRef.Gp(ID, Width(Bits))));
    if Kind = 'V' then Exit(TX86Operand.RegOp(TX86RegisterRef.Vec(ID, Width(Bits))));
    raise EArgumentException.Create('Unsupported register kind');
  end;
  Bits := StrToInt(Take(Value, ':'));
  AddressBits := StrToInt(Take(Value, ':'));
  BaseID := StrToInt(Take(Value, ':'));
  IndexKind := Take(Value, ':');
  IndexID := StrToInt(Take(Value, ':'));
  IndexBits := StrToInt(Take(Value, ':'));
  ScaleValue := StrToInt(Take(Value, ':'));
  A := Default(TX86Address);
  case AddressBits of
    32: A.AddressSize := xas32;
    64: A.AddressSize := xas64;
  else
    raise EArgumentException.Create('Unsupported address width');
  end;
  case ScaleValue of
    1: A.Scale := xs1;
    2: A.Scale := xs2;
    4: A.Scale := xs4;
    8: A.Scale := xs8;
  else
    raise EArgumentException.Create('Unsupported scale');
  end;
  A.Disp := StrToInt64(Take(Value, ':'));
  A.RipRelative := StrToInt(Take(Value, ':')) <> 0;
  A.HasBase := BaseID >= 0;
  if A.HasBase then A.Base := TX86RegisterRef.Gp(BaseID, Width(AddressBits));
  A.HasIndex := IndexKind <> 'N';
  if IndexKind = 'G' then A.Index := TX86RegisterRef.Gp(IndexID, Width(IndexBits))
  else if IndexKind = 'V' then A.Index := TX86RegisterRef.Vec(IndexID, Width(IndexBits))
  else if IndexKind <> 'N' then raise EArgumentException.Create('Unsupported index kind');
  Result := TX86Operand.MemOp(TX86MemoryOperand.Create(A, MemorySize(Bits)));
end;

procedure Process(Value: string);
var
  Family, Mnemonic, Encoded: string;
  Options: TEvexOptions;
  Rounding: TEvexRoundingMode;
  Sae: Boolean;
  VectorLengthHint: TEvexVectorLengthHint;
  Operands: TArray<TX86Operand>;
  Bytes: TBytes;
  I, FormIndex: Integer;
{$IFDEF NATIVEASM_BUILDER_PROBE}
  Builder: TAsmBuilder;
{$ENDIF}
begin
  Family := Take(Value, '|');
  Mnemonic := Take(Value, '|');
  Options := Default(TEvexOptions);
  Rounding := erNone;
  Sae := False;
  VectorLengthHint := evlhAuto;
  if Family = 'E' then
  begin
    Options.MaskID := Byte(StrToInt(Take(Value, '|')));
    Options.Zeroing := StrToInt(Take(Value, '|')) <> 0;
    Options.Broadcast := StrToInt(Take(Value, '|')) <> 0;
    Rounding := TEvexRoundingMode(StrToInt(Take(Value, '|')));
    Sae := StrToInt(Take(Value, '|')) <> 0;
    VectorLengthHint := TEvexVectorLengthHint(StrToInt(Take(Value, '|')));
  end;
  Operands := nil;
  while Value <> '' do
  begin
    I := Length(Operands);
    SetLength(Operands, I + 1);
    Operands[I] := ReadOperand(Take(Value, ';'));
  end;
  if Family = 'E' then
  begin
    FormIndex := TEvexInstructionEncoder.SelectForm(Mnemonic, Operands, Options, Rounding, Sae, VectorLengthHint);
{$IFDEF NATIVEASM_BUILDER_PROBE}
    Builder := TAsmBuilder.New;
    try
      Builder.Evex(Mnemonic, Operands, Options, Rounding, Sae, VectorLengthHint);
      Bytes := Builder.Build;
    finally
      Builder.Free;
    end;
{$ELSE}
    Bytes := TEvexInstructionEncoder.EncodeForm(FormIndex, Operands, Options, Rounding, Sae);
{$ENDIF}
  end
  else if Family = 'K' then
  begin
    FormIndex := TOpmaskInstructionEncoder.SelectForm(Mnemonic, Operands);
{$IFDEF NATIVEASM_BUILDER_PROBE}
    Builder := TAsmBuilder.New;
    try
      Builder.Opmask(Mnemonic, Operands);
      Bytes := Builder.Build;
    finally
      Builder.Free;
    end;
{$ELSE}
    Bytes := TOpmaskInstructionEncoder.EncodeForm(FormIndex, Operands);
{$ENDIF}
  end
  else
    raise EArgumentException.Create('Unsupported instruction family');
  Encoded := '';
  for I := 0 to High(Bytes) do Encoded := Encoded + IntToHex(Bytes[I], 2);
  Writeln(FormIndex, '|', Encoded);
end;

var
  Line: string;
begin
  while not Eof(Input) do
  begin
    Readln(Line);
    try
      Process(Line);
    except
      on E: Exception do Writeln('ERROR|', E.ClassName, '|', E.Message);
    end;
  end;
end.
