unit NativeAsm.X86.Model;

{$ALIGN ON}
{$MINENUMSIZE 4}

interface

uses
  System.SysUtils;

type
  EX86ModelError = class(Exception);

  TX86RegisterKind = (xrkNone, xrkGp, xrkVector, xrkMask, xrkMm);
  TX86RegisterWidth = (xrwNone, xrw8, xrw8High, xrw16, xrw32, xrw64, xrw128, xrw256, xrw512);

  TX86RegisterRef = record
    Kind: TX86RegisterKind;
    ID: Byte;
    Width: TX86RegisterWidth;
    class function Create(AKind: TX86RegisterKind; AID: Integer; AWidth: TX86RegisterWidth): TX86RegisterRef; static;
    class function Gp(AID: Integer; AWidth: TX86RegisterWidth): TX86RegisterRef; static;
    class function Vec(AID: Integer; AWidth: TX86RegisterWidth): TX86RegisterRef; static;
    class function Mask(AID: Integer): TX86RegisterRef; static;
    class function Mm(AID: Integer): TX86RegisterRef; static;
    function IsValid: Boolean;
    function IsLegacyGp: Boolean;
    function IsApxGp: Boolean;
    function IsVexVector: Boolean;
    function IsEvexVector: Boolean;
    function Low3: Byte;
    function Bit3: Byte;
    function Bit4: Byte;
  end;

  TX86Scale = (xs1 = 0, xs2 = 1, xs4 = 2, xs8 = 3);
  TX86AddressSize = (xasNone, xas32, xas64);

  TX86Address = record
    Base: TX86RegisterRef;
    Index: TX86RegisterRef;
    Scale: TX86Scale;
    Disp: Int64;
    HasBase: Boolean;
    HasIndex: Boolean;
    RipRelative: Boolean;
    AddressSize: TX86AddressSize;
    class function BaseDisp(const ABase: TX86RegisterRef; ADisp: Int64 = 0; AAddressSize: TX86AddressSize = xas64): TX86Address; static;
    class function BaseIndex(const ABase, AIndex: TX86RegisterRef; AScale: TX86Scale = xs1; ADisp: Int64 = 0; AAddressSize: TX86AddressSize = xas64): TX86Address; static;
    class function IndexOnly(const AIndex: TX86RegisterRef; AScale: TX86Scale = xs1; ADisp: Int64 = 0; AAddressSize: TX86AddressSize = xas64): TX86Address; static;
    class function Absolute(ADisp: Int64; AAddressSize: TX86AddressSize = xas64): TX86Address; static;
    class function Rip(ADisp: Int64 = 0): TX86Address; static;
    function IsValid: Boolean;
    function IsAbsolute: Boolean;
    function IsVsib: Boolean;
    function UsesIdBit4: Boolean;
  end;

  TX86MemorySize = (xmsUnspecified, xms8, xms16, xms32, xms64, xms128, xms256, xms512);

  TX86MemoryOperand = record
    Address: TX86Address;
    Size: TX86MemorySize;
    Alignment: Word;
    class function Create(const AAddress: TX86Address; ASize: TX86MemorySize = xmsUnspecified; AAlignment: Word = 0): TX86MemoryOperand; static;
    function IsValid: Boolean;
    function SizeBytes: Integer;
  end;

  TX86OperandKind = (xokNone, xokRegister, xokMemory, xokImmediate);

  TX86Operand = record
    Kind: TX86OperandKind;
    Reg: TX86RegisterRef;
    Mem: TX86MemoryOperand;
    Imm: Int64;
    class function RegOp(const AReg: TX86RegisterRef): TX86Operand; static;
    class function MemOp(const AMem: TX86MemoryOperand): TX86Operand; static;
    class function ImmOp(AValue: Int64): TX86Operand; static;
    function IsValid: Boolean;
  end;

implementation

function ValidWidthForKind(AKind: TX86RegisterKind; AID: Integer; AWidth: TX86RegisterWidth): Boolean;
begin
  case AKind of
    xrkGp:
      Result := (AID >= 0) and (AID <= 31) and (AWidth in [xrw8, xrw8High, xrw16, xrw32, xrw64]) and ((AWidth <> xrw8High) or (AID <= 3));
    xrkVector:
      Result := (AID >= 0) and (AID <= 31) and (AWidth in [xrw128, xrw256, xrw512]);
    xrkMask:
      Result := (AID >= 0) and (AID <= 7) and (AWidth = xrw64);
    xrkMm:
      Result := (AID >= 0) and (AID <= 7) and (AWidth = xrw64);
  else
    Result := False;
  end;
end;

class function TX86RegisterRef.Create(AKind: TX86RegisterKind; AID: Integer; AWidth: TX86RegisterWidth): TX86RegisterRef;
begin
  if not ValidWidthForKind(AKind, AID, AWidth) then raise EX86ModelError.CreateFmt('Invalid x86 register kind=%d id=%d width=%d', [Ord(AKind), AID, Ord(AWidth)]);
  Result.Kind := AKind;
  Result.ID := Byte(AID);
  Result.Width := AWidth;
end;

class function TX86RegisterRef.Gp(AID: Integer; AWidth: TX86RegisterWidth): TX86RegisterRef;
begin
  Result := Create(xrkGp, AID, AWidth);
end;

class function TX86RegisterRef.Vec(AID: Integer; AWidth: TX86RegisterWidth): TX86RegisterRef;
begin
  Result := Create(xrkVector, AID, AWidth);
end;

class function TX86RegisterRef.Mask(AID: Integer): TX86RegisterRef;
begin
  Result := Create(xrkMask, AID, xrw64);
end;

class function TX86RegisterRef.Mm(AID: Integer): TX86RegisterRef;
begin
  Result := Create(xrkMm, AID, xrw64);
end;

function TX86RegisterRef.IsValid: Boolean;
begin
  Result := ValidWidthForKind(Kind, ID, Width);
end;

function TX86RegisterRef.IsLegacyGp: Boolean;
begin
  Result := (Kind = xrkGp) and IsValid and (ID <= 15);
end;

function TX86RegisterRef.IsApxGp: Boolean;
begin
  Result := (Kind = xrkGp) and IsValid and (ID >= 16);
end;

function TX86RegisterRef.IsVexVector: Boolean;
begin
  Result := (Kind = xrkVector) and IsValid and (ID <= 15) and (Width in [xrw128, xrw256]);
end;

function TX86RegisterRef.IsEvexVector: Boolean;
begin
  Result := (Kind = xrkVector) and IsValid;
end;

function TX86RegisterRef.Low3: Byte;
begin
  if not IsValid then raise EX86ModelError.Create('Invalid x86 register');
  Result := ID and 7;
end;

function TX86RegisterRef.Bit3: Byte;
begin
  if not IsValid then raise EX86ModelError.Create('Invalid x86 register');
  Result := (ID shr 3) and 1;
end;

function TX86RegisterRef.Bit4: Byte;
begin
  if not IsValid then raise EX86ModelError.Create('Invalid x86 register');
  Result := (ID shr 4) and 1;
end;

function AddressPartsValid(const ABase, AIndex: TX86RegisterRef; AHasBase, AHasIndex, ARipRelative: Boolean; AAddressSize: TX86AddressSize): Boolean;
begin
  if not (AAddressSize in [xas32, xas64]) then Exit(False);
  if ARipRelative then Exit((AAddressSize = xas64) and not AHasBase and not AHasIndex);
  if AHasBase and ((not ABase.IsValid) or (ABase.Kind <> xrkGp)) then Exit(False);
  if AHasIndex and ((not AIndex.IsValid) or not (AIndex.Kind in [xrkGp, xrkVector])) then Exit(False);
  Result := True;
end;

class function TX86Address.BaseDisp(const ABase: TX86RegisterRef; ADisp: Int64; AAddressSize: TX86AddressSize): TX86Address;
begin
  Result := Default(TX86Address);
  Result.Base := ABase;
  Result.Scale := xs1;
  Result.Disp := ADisp;
  Result.HasBase := True;
  Result.AddressSize := AAddressSize;
  if not Result.IsValid then raise EX86ModelError.Create('Invalid x86 base address');
end;

class function TX86Address.BaseIndex(const ABase, AIndex: TX86RegisterRef; AScale: TX86Scale; ADisp: Int64; AAddressSize: TX86AddressSize): TX86Address;
begin
  Result := Default(TX86Address);
  Result.Base := ABase;
  Result.Index := AIndex;
  Result.Scale := AScale;
  Result.Disp := ADisp;
  Result.HasBase := True;
  Result.HasIndex := True;
  Result.AddressSize := AAddressSize;
  if not Result.IsValid then raise EX86ModelError.Create('Invalid x86 base/index address');
end;

class function TX86Address.IndexOnly(const AIndex: TX86RegisterRef; AScale: TX86Scale; ADisp: Int64; AAddressSize: TX86AddressSize): TX86Address;
begin
  Result := Default(TX86Address);
  Result.Index := AIndex;
  Result.Scale := AScale;
  Result.Disp := ADisp;
  Result.HasIndex := True;
  Result.AddressSize := AAddressSize;
  if not Result.IsValid then raise EX86ModelError.Create('Invalid x86 index-only address');
end;

class function TX86Address.Absolute(ADisp: Int64; AAddressSize: TX86AddressSize): TX86Address;
begin
  Result := Default(TX86Address);
  Result.Scale := xs1;
  Result.Disp := ADisp;
  Result.AddressSize := AAddressSize;
  if not Result.IsValid then raise EX86ModelError.Create('Invalid x86 absolute address');
end;

class function TX86Address.Rip(ADisp: Int64): TX86Address;
begin
  Result := Default(TX86Address);
  Result.Scale := xs1;
  Result.Disp := ADisp;
  Result.RipRelative := True;
  Result.AddressSize := xas64;
end;

function TX86Address.IsValid: Boolean;
begin
  Result := AddressPartsValid(Base, Index, HasBase, HasIndex, RipRelative, AddressSize);
end;

function TX86Address.IsAbsolute: Boolean;
begin
  Result := IsValid and not RipRelative and not HasBase and not HasIndex;
end;

function TX86Address.IsVsib: Boolean;
begin
  Result := IsValid and HasIndex and (Index.Kind = xrkVector);
end;

function TX86Address.UsesIdBit4: Boolean;
begin
  Result := IsValid and ((HasBase and (Base.Bit4 <> 0)) or (HasIndex and (Index.Bit4 <> 0)));
end;

class function TX86MemoryOperand.Create(const AAddress: TX86Address; ASize: TX86MemorySize; AAlignment: Word): TX86MemoryOperand;
begin
  if not AAddress.IsValid then raise EX86ModelError.Create('Invalid x86 memory address');
  Result.Address := AAddress;
  Result.Size := ASize;
  Result.Alignment := AAlignment;
end;

function TX86MemoryOperand.IsValid: Boolean;
begin
  Result := Address.IsValid;
end;

function TX86MemoryOperand.SizeBytes: Integer;
begin
  case Size of
    xms8: Result := 1;
    xms16: Result := 2;
    xms32: Result := 4;
    xms64: Result := 8;
    xms128: Result := 16;
    xms256: Result := 32;
    xms512: Result := 64;
  else
    Result := 0;
  end;
end;

class function TX86Operand.RegOp(const AReg: TX86RegisterRef): TX86Operand;
begin
  if not AReg.IsValid then raise EX86ModelError.Create('Invalid x86 register operand');
  Result := Default(TX86Operand);
  Result.Kind := xokRegister;
  Result.Reg := AReg;
end;

class function TX86Operand.MemOp(const AMem: TX86MemoryOperand): TX86Operand;
begin
  if not AMem.IsValid then raise EX86ModelError.Create('Invalid x86 memory operand');
  Result := Default(TX86Operand);
  Result.Kind := xokMemory;
  Result.Mem := AMem;
end;

class function TX86Operand.ImmOp(AValue: Int64): TX86Operand;
begin
  Result := Default(TX86Operand);
  Result.Kind := xokImmediate;
  Result.Imm := AValue;
end;

function TX86Operand.IsValid: Boolean;
begin
  case Kind of
    xokRegister: Result := Reg.IsValid;
    xokMemory: Result := Mem.IsValid;
    xokImmediate: Result := True;
  else
    Result := False;
  end;
end;

end.
