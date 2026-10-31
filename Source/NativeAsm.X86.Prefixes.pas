unit NativeAsm.X86.Prefixes;

{$ALIGN ON}
{$MINENUMSIZE 4}

interface

uses
  System.SysUtils,
  NativeAsm.X86.Model,
  NativeAsm.X86.Addressing;

type
  EX86PrefixEncodingError = class(EX86ModelError);

  TX86OpcodeMap = (xom0 = 0, xom1 = 1, xom2 = 2, xom3 = 3, xom4 = 4, xom5 = 5, xom6 = 6, xom7 = 7);
  TX86MandatoryPrefix = (xmpNone = 0, xmp66 = 1, xmpF3 = 2, xmpF2 = 3);
  TX86EvexLength = (xel128 = 0, xel256 = 1, xel512 = 2);
  TX86EvexMode = (xemVector, xemApxLegacy, xemApxVex);
  TX86EvexRounding = (xerNone, xerNearest, xerDown, xerUp, xerTruncate);

  TX86VexControl = record
    OpcodeMap: TX86OpcodeMap;
    PP: TX86MandatoryPrefix;
    W: Boolean;
    L: Boolean;
    class function Create(AMap: TX86OpcodeMap; APP: TX86MandatoryPrefix; AW, AL: Boolean): TX86VexControl; static;
  end;

  TX86PrefixOperands = record
    HasReg: Boolean;
    RegField: TX86RegisterRef;
    HasRm: Boolean;
    RmField: TX86RegisterRef;
    HasAddress: Boolean;
    Address: TX86AddressEncoding;
    HasVvvv: Boolean;
    Vvvv: TX86RegisterRef;
    class function RegReg(const AReg, ARm: TX86RegisterRef): TX86PrefixOperands; static;
    class function RegMem(const AReg: TX86RegisterRef; const AAddress: TX86AddressEncoding): TX86PrefixOperands; static;
    class function RmReg(const ARm: TX86RegisterRef): TX86PrefixOperands; static;
    class function Memory(const AAddress: TX86AddressEncoding): TX86PrefixOperands; static;
    function WithVvvv(const AReg: TX86RegisterRef): TX86PrefixOperands;
  end;

  TX86EvexControl = record
    Mode: TX86EvexMode;
    OpcodeMap: TX86OpcodeMap;
    PP: TX86MandatoryPrefix;
    W: Boolean;
    VectorLength: TX86EvexLength;
    Zeroing: Boolean;
    BroadcastOrRounding: Boolean;
    MaskID: Byte;
    ND: Boolean;
    NF: Boolean;
    VexL: Boolean;
    class function Vector(AMap: TX86OpcodeMap; APP: TX86MandatoryPrefix; AW: Boolean; ALength: TX86EvexLength; AZeroing: Boolean = False; ABroadcastOrRounding: Boolean = False; AMaskID: Integer = 0): TX86EvexControl; static;
    class function ApxLegacy(APP: TX86MandatoryPrefix; AW, ANDFlag, ANF: Boolean): TX86EvexControl; static;
    class function ApxVex(AMap: TX86OpcodeMap; APP: TX86MandatoryPrefix; AW, AL, ANF: Boolean): TX86EvexControl; static;
  end;

  TX86PrefixEncoding = record
    AddressSizePrefix: Boolean;
    PrefixSize: Byte;
    Byte0: Byte;
    Byte1: Byte;
    Byte2: Byte;
    Byte3: Byte;
    function ByteAt(Index: Integer): Byte;
    function TotalPrefixSize: Integer;
  end;

  TX86PrefixEncoder = record
    class function Rex(AW: Boolean; const Operands: TX86PrefixOperands; AForce: Boolean = False): TX86PrefixEncoding; static;
    class function Rex2(AMap: TX86OpcodeMap; AW: Boolean; const Operands: TX86PrefixOperands): TX86PrefixEncoding; static;
    class function Vex(const Control: TX86VexControl; const Operands: TX86PrefixOperands): TX86PrefixEncoding; static;
    class function Evex(const Control: TX86EvexControl; const Operands: TX86PrefixOperands; Rounding: TX86EvexRounding = xerNone; SuppressExceptions: Boolean = False): TX86PrefixEncoding; static;
  end;

implementation

function Bit(Value: Boolean): Byte;
begin
  if Value then Result := 1 else Result := 0;
end;

function InvBit(Value: Byte): Byte;
begin
  Result := Value xor 1;
end;

function IsHigh8(const R: TX86RegisterRef): Boolean;
begin
  Result := R.IsValid and (R.Kind = xrkGp) and (R.Width = xrw8High);
end;

function IsRexLow8(const R: TX86RegisterRef): Boolean;
begin
  Result := R.IsValid and (R.Kind = xrkGp) and (R.Width = xrw8) and (R.ID >= 4) and (R.ID <= 7);
end;

procedure ValidateOperandShape(const Operands: TX86PrefixOperands);
begin
  if Operands.HasRm and Operands.HasAddress then raise EX86PrefixEncodingError.Create('Register r/m and memory address are mutually exclusive');
  if Operands.HasReg and not Operands.RegField.IsValid then raise EX86PrefixEncodingError.Create('Invalid ModRM reg operand');
  if Operands.HasRm and not Operands.RmField.IsValid then raise EX86PrefixEncodingError.Create('Invalid ModRM r/m operand');
  if Operands.HasVvvv and not Operands.Vvvv.IsValid then raise EX86PrefixEncodingError.Create('Invalid EVEX/VEX vvvv operand');
end;

procedure ValidateLegacyFieldRegister(const R: TX86RegisterRef; AllowExtendedGp: Boolean);
begin
  if not R.IsValid then raise EX86PrefixEncodingError.Create('Invalid prefix register');
  case R.Kind of
    xrkGp:
      if (not AllowExtendedGp) and (R.ID > 15) then raise EX86PrefixEncodingError.Create('Register requires APX encoding');
    xrkVector:
      if R.ID > 15 then raise EX86PrefixEncodingError.Create('Vector register requires EVEX encoding');
    xrkMm:
      if R.ID > 7 then raise EX86PrefixEncodingError.Create('Invalid MMX register');
  else
    raise EX86PrefixEncodingError.Create('Register kind is not encodable by REX/REX2');
  end;
end;

procedure ValidateVexFieldRegister(const R: TX86RegisterRef);
begin
  if R.Kind = xrkMask then
  begin
    if not R.IsValid then raise EX86PrefixEncodingError.Create('Invalid VEX mask register');
  end
  else
    ValidateLegacyFieldRegister(R, False);
end;

procedure ValidateEvexFieldRegister(const R: TX86RegisterRef);
begin
  if not R.IsValid then raise EX86PrefixEncodingError.Create('Invalid EVEX register');
  if not (R.Kind in [xrkGp, xrkVector, xrkMask]) then raise EX86PrefixEncodingError.Create('Register kind is not encodable by EVEX');
  if IsHigh8(R) then raise EX86PrefixEncodingError.Create('High-byte GPR cannot be used with EVEX');
end;

function HasHigh8(const Operands: TX86PrefixOperands): Boolean;
begin
  Result := (Operands.HasReg and IsHigh8(Operands.RegField)) or (Operands.HasRm and IsHigh8(Operands.RmField)) or (Operands.HasVvvv and IsHigh8(Operands.Vvvv));
end;

procedure ValidateEvexControl(const Control: TX86EvexControl);
begin
  case Control.Mode of
    xemVector:
      begin
        if Control.OpcodeMap in [xom0, xom4] then raise EX86PrefixEncodingError.Create('EVEX vector encoding requires map 1..3 or 5..7');
        if Control.MaskID > 7 then raise EX86PrefixEncodingError.Create('EVEX mask id must be in range 0..7');
      end;
    xemApxLegacy:
      if Control.OpcodeMap <> xom4 then raise EX86PrefixEncodingError.Create('APX legacy EVEX encoding requires map 4');
    xemApxVex:
      if not (Control.OpcodeMap in [xom1, xom2, xom3]) then raise EX86PrefixEncodingError.Create('APX-promoted VEX encoding requires map 1..3');
  end;
end;

function RequiresRexLow8(const Operands: TX86PrefixOperands): Boolean;
begin
  Result := (Operands.HasReg and IsRexLow8(Operands.RegField)) or (Operands.HasRm and IsRexLow8(Operands.RmField));
end;

class function TX86PrefixOperands.RegReg(const AReg, ARm: TX86RegisterRef): TX86PrefixOperands;
begin
  Result := Default(TX86PrefixOperands);
  Result.HasReg := True;
  Result.RegField := AReg;
  Result.HasRm := True;
  Result.RmField := ARm;
end;

class function TX86PrefixOperands.RegMem(const AReg: TX86RegisterRef; const AAddress: TX86AddressEncoding): TX86PrefixOperands;
begin
  Result := Default(TX86PrefixOperands);
  Result.HasReg := True;
  Result.RegField := AReg;
  Result.HasAddress := True;
  Result.Address := AAddress;
end;

class function TX86PrefixOperands.RmReg(const ARm: TX86RegisterRef): TX86PrefixOperands;
begin
  Result := Default(TX86PrefixOperands);
  Result.HasRm := True;
  Result.RmField := ARm;
end;

class function TX86PrefixOperands.Memory(const AAddress: TX86AddressEncoding): TX86PrefixOperands;
begin
  Result := Default(TX86PrefixOperands);
  Result.HasAddress := True;
  Result.Address := AAddress;
end;

function TX86PrefixOperands.WithVvvv(const AReg: TX86RegisterRef): TX86PrefixOperands;
begin
  Result := Self;
  Result.HasVvvv := True;
  Result.Vvvv := AReg;
end;

class function TX86VexControl.Create(AMap: TX86OpcodeMap; APP: TX86MandatoryPrefix; AW, AL: Boolean): TX86VexControl;
begin
  if not (AMap in [xom1, xom2, xom3]) then raise EX86PrefixEncodingError.Create('VEX encoding requires map 1..3');
  Result := Default(TX86VexControl);
  Result.OpcodeMap := AMap;
  Result.PP := APP;
  Result.W := AW;
  Result.L := AL;
end;

class function TX86EvexControl.Vector(AMap: TX86OpcodeMap; APP: TX86MandatoryPrefix; AW: Boolean; ALength: TX86EvexLength; AZeroing, ABroadcastOrRounding: Boolean; AMaskID: Integer): TX86EvexControl;
begin
  if AMap in [xom0, xom4] then raise EX86PrefixEncodingError.Create('EVEX vector encoding requires map 1..3 or 5..7');
  if (AMaskID < 0) or (AMaskID > 7) then raise EX86PrefixEncodingError.Create('EVEX mask id must be in range 0..7');
  Result := Default(TX86EvexControl);
  Result.Mode := xemVector;
  Result.OpcodeMap := AMap;
  Result.PP := APP;
  Result.W := AW;
  Result.VectorLength := ALength;
  Result.Zeroing := AZeroing;
  Result.BroadcastOrRounding := ABroadcastOrRounding;
  Result.MaskID := Byte(AMaskID);
end;

class function TX86EvexControl.ApxLegacy(APP: TX86MandatoryPrefix; AW, ANDFlag, ANF: Boolean): TX86EvexControl;
begin
  Result := Default(TX86EvexControl);
  Result.Mode := xemApxLegacy;
  Result.OpcodeMap := xom4;
  Result.PP := APP;
  Result.W := AW;
  Result.ND := ANDFlag;
  Result.NF := ANF;
end;

class function TX86EvexControl.ApxVex(AMap: TX86OpcodeMap; APP: TX86MandatoryPrefix; AW, AL, ANF: Boolean): TX86EvexControl;
begin
  if not (AMap in [xom1, xom2, xom3]) then raise EX86PrefixEncodingError.Create('APX-promoted VEX encoding requires map 1..3');
  Result := Default(TX86EvexControl);
  Result.Mode := xemApxVex;
  Result.OpcodeMap := AMap;
  Result.PP := APP;
  Result.W := AW;
  Result.VexL := AL;
  Result.NF := ANF;
end;

function TX86PrefixEncoding.ByteAt(Index: Integer): Byte;
begin
  if (Index < 0) or (Index >= PrefixSize) then raise EX86PrefixEncodingError.Create('Prefix byte index out of range');
  case Index of
    0: Result := Byte0;
    1: Result := Byte1;
    2: Result := Byte2;
  else
    Result := Byte3;
  end;
end;

function TX86PrefixEncoding.TotalPrefixSize: Integer;
begin
  Result := PrefixSize + Ord(AddressSizePrefix);
end;

class function TX86PrefixEncoder.Rex(AW: Boolean; const Operands: TX86PrefixOperands; AForce: Boolean): TX86PrefixEncoding;
var
  R, X, B: Byte;
  NeedPrefix: Boolean;
begin
  ValidateOperandShape(Operands);
  if Operands.HasVvvv then raise EX86PrefixEncodingError.Create('REX has no vvvv field');
  if Operands.HasReg then ValidateLegacyFieldRegister(Operands.RegField, False);
  if Operands.HasRm then ValidateLegacyFieldRegister(Operands.RmField, False);
  if Operands.HasAddress and Operands.Address.IsVsib then raise EX86PrefixEncodingError.Create('REX cannot encode VSIB addressing');
  if Operands.HasAddress and ((Operands.Address.BaseBit4 <> 0) or (Operands.Address.IndexBit4 <> 0)) then raise EX86PrefixEncodingError.Create('Address requires APX encoding');
  R := 0;
  X := 0;
  B := 0;
  if Operands.HasReg then R := Operands.RegField.Bit3;
  if Operands.HasRm then B := Operands.RmField.Bit3;
  if Operands.HasAddress then
  begin
    B := Operands.Address.BaseBit3;
    X := Operands.Address.IndexBit3;
  end;
  NeedPrefix := AW or (R <> 0) or (X <> 0) or (B <> 0) or AForce or RequiresRexLow8(Operands);
  if NeedPrefix and HasHigh8(Operands) then raise EX86PrefixEncodingError.Create('High-byte GPR cannot be used with REX');
  Result := Default(TX86PrefixEncoding);
  if Operands.HasAddress then Result.AddressSizePrefix := Operands.Address.AddressSizePrefix;
  if not NeedPrefix then Exit;
  Result.PrefixSize := 1;
  Result.Byte0 := $40 or (Bit(AW) shl 3) or (R shl 2) or (X shl 1) or B;
end;

class function TX86PrefixEncoder.Rex2(AMap: TX86OpcodeMap; AW: Boolean; const Operands: TX86PrefixOperands): TX86PrefixEncoding;
var
  R3, R4, X3, X4, B3, B4: Byte;
begin
  ValidateOperandShape(Operands);
  if not (AMap in [xom0, xom1]) then raise EX86PrefixEncodingError.Create('REX2 supports only legacy maps 0 and 1');
  if Operands.HasVvvv then raise EX86PrefixEncodingError.Create('REX2 has no vvvv field');
  if HasHigh8(Operands) then raise EX86PrefixEncodingError.Create('High-byte GPR cannot be used with REX2');
  if Operands.HasReg then ValidateLegacyFieldRegister(Operands.RegField, True);
  if Operands.HasRm then ValidateLegacyFieldRegister(Operands.RmField, True);
  if Operands.HasAddress and Operands.Address.IsVsib then raise EX86PrefixEncodingError.Create('REX2 cannot encode VSIB addressing');
  R3 := 0; R4 := 0; X3 := 0; X4 := 0; B3 := 0; B4 := 0;
  if Operands.HasReg then
  begin
    R3 := Operands.RegField.Bit3;
    if Operands.RegField.Kind = xrkGp then R4 := Operands.RegField.Bit4;
  end;
  if Operands.HasRm then
  begin
    B3 := Operands.RmField.Bit3;
    if Operands.RmField.Kind = xrkGp then B4 := Operands.RmField.Bit4;
  end;
  if Operands.HasAddress then
  begin
    B3 := Operands.Address.BaseBit3;
    B4 := Operands.Address.BaseBit4;
    X3 := Operands.Address.IndexBit3;
    X4 := Operands.Address.IndexBit4;
  end;
  Result := Default(TX86PrefixEncoding);
  if Operands.HasAddress then Result.AddressSizePrefix := Operands.Address.AddressSizePrefix;
  Result.PrefixSize := 2;
  Result.Byte0 := $D5;
  Result.Byte1 := (Byte(AMap) shl 7) or (R4 shl 6) or (X4 shl 5) or (B4 shl 4) or (Bit(AW) shl 3) or (R3 shl 2) or (X3 shl 1) or B3;
end;

class function TX86PrefixEncoder.Vex(const Control: TX86VexControl; const Operands: TX86PrefixOperands): TX86PrefixEncoding;
var
  R, X, B, V: Byte;
  UseTwoByte: Boolean;
begin
  if not (Control.OpcodeMap in [xom1, xom2, xom3]) then raise EX86PrefixEncodingError.Create('VEX encoding requires map 1..3');
  ValidateOperandShape(Operands);
  if Operands.HasReg then ValidateVexFieldRegister(Operands.RegField);
  if Operands.HasRm then ValidateVexFieldRegister(Operands.RmField);
  if Operands.HasVvvv then ValidateVexFieldRegister(Operands.Vvvv);
  if HasHigh8(Operands) then raise EX86PrefixEncodingError.Create('High-byte GPR cannot be used with VEX');
  if Operands.HasAddress and ((Operands.Address.BaseBit4 <> 0) or (Operands.Address.IndexBit4 <> 0)) then raise EX86PrefixEncodingError.Create('Address requires APX/EVEX encoding');
  R := 0; X := 0; B := 0; V := 0;
  if Operands.HasReg then R := Operands.RegField.Bit3;
  if Operands.HasRm then B := Operands.RmField.Bit3;
  if Operands.HasAddress then
  begin
    B := Operands.Address.BaseBit3;
    X := Operands.Address.IndexBit3;
  end;
  if Operands.HasVvvv then
  begin
    if Operands.Vvvv.ID > 15 then raise EX86PrefixEncodingError.Create('VEX vvvv register must be in range 0..15');
    V := Operands.Vvvv.ID and $0F;
  end;
  UseTwoByte := (Control.OpcodeMap = xom1) and not Control.W and (X = 0) and (B = 0);
  Result := Default(TX86PrefixEncoding);
  if Operands.HasAddress then Result.AddressSizePrefix := Operands.Address.AddressSizePrefix;
  if UseTwoByte then
  begin
    Result.PrefixSize := 2;
    Result.Byte0 := $C5;
    Result.Byte1 := (InvBit(R) shl 7) or (((V xor $0F) and $0F) shl 3) or (Bit(Control.L) shl 2) or Byte(Control.PP);
  end
  else
  begin
    Result.PrefixSize := 3;
    Result.Byte0 := $C4;
    Result.Byte1 := (InvBit(R) shl 7) or (InvBit(X) shl 6) or (InvBit(B) shl 5) or Byte(Control.OpcodeMap);
    Result.Byte2 := (Bit(Control.W) shl 7) or (((V xor $0F) and $0F) shl 3) or (Bit(Control.L) shl 2) or Byte(Control.PP);
  end;
end;

class function TX86PrefixEncoder.Evex(const Control: TX86EvexControl; const Operands: TX86PrefixOperands; Rounding: TX86EvexRounding; SuppressExceptions: Boolean): TX86PrefixEncoding;
var
  R3, R4, X3, X4, B3, B4, V4, VLow4, U, LL: Byte;
begin
  ValidateEvexControl(Control);
  ValidateOperandShape(Operands);
  LL := Byte(Control.VectorLength);
  if SuppressExceptions then
  begin
    if (Control.Mode <> xemVector) or (Control.VectorLength <> xel512) or not Control.BroadcastOrRounding or (Rounding <> xerNone) then
      raise EX86PrefixEncodingError.Create('Standalone SAE requires vector EVEX.512 with EVEX.b and without rounding control');
    if Operands.HasAddress or not Operands.HasRm then raise EX86PrefixEncodingError.Create('Standalone SAE requires a register r/m operand');
    if Operands.RmField.Kind <> xrkVector then raise EX86PrefixEncodingError.Create('Packed SAE requires a vector r/m operand');
    LL := 0;
  end;
  case Rounding of
    xerNone: ;
    xerNearest, xerDown, xerUp, xerTruncate:
      begin
        if (Control.Mode <> xemVector) or (Control.VectorLength <> xel512) or not Control.BroadcastOrRounding then
          raise EX86PrefixEncodingError.Create('Embedded rounding requires vector EVEX.512 with EVEX.b');
        if Operands.HasAddress or not Operands.HasRm then raise EX86PrefixEncodingError.Create('Embedded rounding requires a register r/m operand');
        if (Operands.RmField.Kind <> xrkVector) or (Operands.RmField.Width <> xrw512) then
          raise EX86PrefixEncodingError.Create('Packed embedded rounding requires a ZMM r/m operand');
        LL := Byte(Ord(Rounding) - 1);
      end;
  else
    raise EX86PrefixEncodingError.Create('Invalid embedded rounding control');
  end;
  if Operands.HasReg then ValidateEvexFieldRegister(Operands.RegField);
  if Operands.HasRm then ValidateEvexFieldRegister(Operands.RmField);
  if Operands.HasVvvv then
  begin
    ValidateEvexFieldRegister(Operands.Vvvv);
    if not (Operands.Vvvv.Kind in [xrkGp, xrkVector]) then raise EX86PrefixEncodingError.Create('EVEX vvvv must be GPR or vector register');
  end;
  if HasHigh8(Operands) then raise EX86PrefixEncodingError.Create('High-byte GPR cannot be used with EVEX');
  R3 := 0; R4 := 0; X3 := 0; X4 := 0; B3 := 0; B4 := 0; V4 := 0; VLow4 := 0;
  if Operands.HasReg then
  begin
    if Operands.RegField.Kind in [xrkGp, xrkVector] then
    begin
      R3 := Operands.RegField.Bit3;
      R4 := Operands.RegField.Bit4;
    end;
  end;
  if Operands.HasRm then
  begin
    case Operands.RmField.Kind of
      xrkGp:
        begin
          B3 := Operands.RmField.Bit3;
          B4 := Operands.RmField.Bit4;
        end;
      xrkVector:
        begin
          B3 := Operands.RmField.Bit3;
          X3 := Operands.RmField.Bit4;
        end;
    end;
  end;
  if Operands.HasAddress then
  begin
    B3 := Operands.Address.BaseBit3;
    B4 := Operands.Address.BaseBit4;
    if Operands.Address.HasIndex then
    begin
      X3 := Operands.Address.IndexBit3;
      if Operands.Address.IsVsib then V4 := Operands.Address.IndexBit4 else X4 := Operands.Address.IndexBit4;
    end;
  end;
  if Operands.HasVvvv then
  begin
    VLow4 := Operands.Vvvv.ID and $0F;
    if Operands.HasAddress and Operands.Address.IsVsib and (V4 <> Operands.Vvvv.Bit4) then raise EX86PrefixEncodingError.Create('EVEX V4 is shared by vvvv and VSIB index and values conflict');
    V4 := Operands.Vvvv.Bit4;
  end;
  if Operands.HasAddress and Operands.Address.HasIndex and not Operands.Address.IsVsib then U := InvBit(X4) else U := 1;
  Result := Default(TX86PrefixEncoding);
  if Operands.HasAddress then Result.AddressSizePrefix := Operands.Address.AddressSizePrefix;
  Result.PrefixSize := 4;
  Result.Byte0 := $62;
  Result.Byte1 := (InvBit(R3) shl 7) or (InvBit(X3) shl 6) or (InvBit(B3) shl 5) or (InvBit(R4) shl 4) or (B4 shl 3) or Byte(Control.OpcodeMap);
  Result.Byte2 := (Bit(Control.W) shl 7) or (((VLow4 xor $0F) and $0F) shl 3) or (U shl 2) or Byte(Control.PP);
  case Control.Mode of
    xemVector:
      Result.Byte3 := (Bit(Control.Zeroing) shl 7) or (LL shl 5) or (Bit(Control.BroadcastOrRounding) shl 4) or (InvBit(V4) shl 3) or Control.MaskID;
    xemApxLegacy:
      Result.Byte3 := (Bit(Control.ND) shl 4) or (InvBit(V4) shl 3) or (Bit(Control.NF) shl 2);
    xemApxVex:
      Result.Byte3 := (Bit(Control.VexL) shl 5) or (InvBit(V4) shl 3) or (Bit(Control.NF) shl 2);
  end;
end;

end.
