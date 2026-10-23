unit NativeAsm.X86.Addressing;

{$ALIGN ON}
{$MINENUMSIZE 4}

interface

uses
  System.SysUtils,
  NativeAsm.X86.Model;

type
  EX86AddressEncodingError = class(EX86ModelError);
  TX86DisplacementEncoding = (xdeNone, xde8, xde32);

  TX86AddressEncoding = record
    ModValue: Byte;
    RmValue: Byte;
    HasSib: Boolean;
    SibValue: Byte;
    DispEncoding: TX86DisplacementEncoding;
    Disp8Value: ShortInt;
    Disp32Value: Cardinal;
    Disp8Scale: Byte;
    AddressSizePrefix: Boolean;
    BaseBit3: Byte;
    BaseBit4: Byte;
    IndexBit3: Byte;
    IndexBit4: Byte;
    HasBase: Boolean;
    HasIndex: Boolean;
    IsVsib: Boolean;
    RipRelative: Boolean;
    function ModRM(RegLow3: Byte): Byte;
    function DisplacementSize: Integer;
    function UsesCompressedDisp8: Boolean;
  end;

  TX86AddressEncoder = record
    class function Encode(const Address: TX86Address; ADisp8Scale: Integer = 1): TX86AddressEncoding; static;
  end;

implementation

function FitsInt32(Value: Int64): Boolean;
begin
  Result := (Value >= Low(Int32)) and (Value <= High(Int32));
end;

function FitsAbsolute32(Value: Int64): Boolean;
begin
  Result := (Value >= Low(Int32)) and (Value <= Int64($FFFFFFFF));
end;

function RawDisp32(Value: Int64): Cardinal;
begin
  Result := Cardinal(Value and Int64($FFFFFFFF));
end;

function ValidDisp8Scale(Value: Integer): Boolean;
begin
  Result := (Value >= 1) and (Value <= 64) and ((Value and (Value - 1)) = 0);
end;

procedure ValidateAddressRegister(const R: TX86RegisterRef; AddressSize: TX86AddressSize; IsIndex: Boolean);
var
  RequiredWidth: TX86RegisterWidth;
begin
  if not R.IsValid then raise EX86AddressEncodingError.Create('Invalid address register');
  if R.Kind = xrkVector then
  begin
    if not IsIndex then raise EX86AddressEncodingError.Create('Vector register cannot be an address base');
    Exit;
  end;
  if R.Kind <> xrkGp then raise EX86AddressEncodingError.Create('Address register must be GPR or VSIB index');
  if AddressSize = xas64 then RequiredWidth := xrw64 else RequiredWidth := xrw32;
  if R.Width <> RequiredWidth then raise EX86AddressEncodingError.Create('Address register width does not match address size');
  if IsIndex and (R.ID = 4) then raise EX86AddressEncodingError.Create('RSP/ESP cannot be encoded as SIB index');
end;

function TryDisp8(Value: Int64; Scale: Integer; out Encoded: ShortInt): Boolean;
var
  Q: Int64;
begin
  Result := False;
  if (Value mod Scale) <> 0 then Exit;
  Q := Value div Scale;
  if (Q < Low(ShortInt)) or (Q > High(ShortInt)) then Exit;
  Encoded := ShortInt(Q);
  Result := True;
end;

procedure SetDisp32(var Result: TX86AddressEncoding; Value: Int64);
begin
  if not FitsInt32(Value) then raise EX86AddressEncodingError.Create('Address displacement does not fit signed 32 bits');
  Result.DispEncoding := xde32;
  Result.Disp32Value := RawDisp32(Value);
end;

function TX86AddressEncoding.ModRM(RegLow3: Byte): Byte;
begin
  if RegLow3 > 7 then raise EX86AddressEncodingError.Create('ModRM reg field must be in range 0..7');
  Result := (ModValue shl 6) or (RegLow3 shl 3) or RmValue;
end;

function TX86AddressEncoding.DisplacementSize: Integer;
begin
  case DispEncoding of
    xde8: Result := 1;
    xde32: Result := 4;
  else
    Result := 0;
  end;
end;

function TX86AddressEncoding.UsesCompressedDisp8: Boolean;
begin
  Result := (DispEncoding = xde8) and (Disp8Scale > 1);
end;

class function TX86AddressEncoder.Encode(const Address: TX86Address; ADisp8Scale: Integer): TX86AddressEncoding;
var
  Enc8: ShortInt;
  IndexBits, BaseBits: Byte;
begin
  if not Address.IsValid then raise EX86AddressEncodingError.Create('Invalid x86 address');
  if not ValidDisp8Scale(ADisp8Scale) then raise EX86AddressEncodingError.Create('Disp8 scale must be a power of two in range 1..64');
  Result := Default(TX86AddressEncoding);
  Result.Disp8Scale := Byte(ADisp8Scale);
  Result.AddressSizePrefix := Address.AddressSize = xas32;
  Result.HasBase := Address.HasBase;
  Result.HasIndex := Address.HasIndex;
  Result.IsVsib := Address.IsVsib;
  Result.RipRelative := Address.RipRelative;
  if Address.HasBase then
  begin
    ValidateAddressRegister(Address.Base, Address.AddressSize, False);
    Result.BaseBit3 := Address.Base.Bit3;
    Result.BaseBit4 := Address.Base.Bit4;
  end;
  if Address.HasIndex then
  begin
    ValidateAddressRegister(Address.Index, Address.AddressSize, True);
    Result.IndexBit3 := Address.Index.Bit3;
    Result.IndexBit4 := Address.Index.Bit4;
  end;
  if Address.RipRelative then
  begin
    Result.ModValue := 0;
    Result.RmValue := 5;
    SetDisp32(Result, Address.Disp);
    Exit;
  end;
  if not Address.HasBase then
  begin
    Result.ModValue := 0;
    Result.RmValue := 4;
    Result.HasSib := True;
    BaseBits := 5;
    if Address.HasIndex then IndexBits := Address.Index.Low3 else IndexBits := 4;
    Result.SibValue := (Byte(Address.Scale) shl 6) or (IndexBits shl 3) or BaseBits;
    if Address.IsAbsolute and (Address.AddressSize = xas32) then
    begin
      if not FitsAbsolute32(Address.Disp) then raise EX86AddressEncodingError.Create('32-bit absolute address does not fit 32 bits');
      Result.DispEncoding := xde32;
      Result.Disp32Value := RawDisp32(Address.Disp);
    end
    else
      SetDisp32(Result, Address.Disp);
    Exit;
  end;
  BaseBits := Address.Base.Low3;
  Result.HasSib := Address.HasIndex or (BaseBits = 4);
  if Result.HasSib then
  begin
    Result.RmValue := 4;
    if Address.HasIndex then IndexBits := Address.Index.Low3 else IndexBits := 4;
    Result.SibValue := (Byte(Address.Scale) shl 6) or (IndexBits shl 3) or BaseBits;
  end
  else
    Result.RmValue := BaseBits;
  if Address.Disp = 0 then
  begin
    if BaseBits = 5 then
    begin
      Result.ModValue := 1;
      Result.DispEncoding := xde8;
      Result.Disp8Value := 0;
    end
    else
      Result.ModValue := 0;
    Exit;
  end;
  if TryDisp8(Address.Disp, ADisp8Scale, Enc8) then
  begin
    Result.ModValue := 1;
    Result.DispEncoding := xde8;
    Result.Disp8Value := Enc8;
  end
  else
  begin
    Result.ModValue := 2;
    SetDisp32(Result, Address.Disp);
  end;
end;

end.
