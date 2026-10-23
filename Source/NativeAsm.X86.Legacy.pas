unit NativeAsm.X86.Legacy;

{$ALIGN ON}
{$MINENUMSIZE 4}

interface

uses
  NativeAsm.Types,
  NativeAsm.X86.Model;

function X86RegisterOf(const R: TRegister): TX86RegisterRef;
function X86MemoryOf(const M: TMemory): TX86MemoryOperand;
function X86OperandOf(const O: TOperand): TX86Operand;
function LegacyRegisterOf(const R: TX86RegisterRef): TRegister;
function LegacyMemoryOf(const M: TX86MemoryOperand): TMemory;
function LegacyOperandOf(const O: TX86Operand): TOperand;

implementation

uses
  System.SysUtils;

function X86ScaleOf(S: TScale): TX86Scale;
begin
  case S of
    s1: Result := xs1;
    s2: Result := xs2;
    s4: Result := xs4;
    s8: Result := xs8;
  else
    raise EX86ModelError.Create('Legacy scale is invalid');
  end;
end;

function LegacyScaleOf(S: TX86Scale): TScale;
begin
  case S of
    xs1: Result := s1;
    xs2: Result := s2;
    xs4: Result := s4;
    xs8: Result := s8;
  else
    raise EX86ModelError.Create('Canonical scale is invalid');
  end;
end;

function X86RegisterOf(const R: TRegister): TX86RegisterRef;
var
  W: TX86RegisterWidth;
begin
  if not R.IsValid then raise EX86ModelError.CreateFmt('Legacy GPR id %d is invalid', [Ord(R.ID)]);
  case R.RegType of
    rt8: W := xrw8;
    rt8High: W := xrw8High;
    rt16: W := xrw16;
    rt32: W := xrw32;
    rt64: W := xrw64;
  else
    raise EX86ModelError.Create('Legacy GPR width is invalid');
  end;
  Result := TX86RegisterRef.Gp(Ord(R.ID), W);
end;

function X86MemoryOf(const M: TMemory): TX86MemoryOperand;
var
  A: TX86Address;
  S: TX86MemorySize;
begin
  if M.IsRipRelative then
    A := TX86Address.Rip(M.Disp)
  else if M.HasIndex then
    A := TX86Address.BaseIndex(TX86RegisterRef.Gp(Ord(M.Base), xrw64), TX86RegisterRef.Gp(Ord(M.Index), xrw64), X86ScaleOf(M.Scale), M.Disp)
  else
    A := TX86Address.BaseDisp(TX86RegisterRef.Gp(Ord(M.Base), xrw64), M.Disp);
  case M.Size of
    sz8: S := xms8;
    sz16: S := xms16;
    sz32: S := xms32;
    sz64: S := xms64;
    sz128: S := xms128;
  else
    S := xmsUnspecified;
  end;
  Result := TX86MemoryOperand.Create(A, S, M.Alignment);
end;

function X86OperandOf(const O: TOperand): TX86Operand;
begin
  case O.Kind of
    otReg: Result := TX86Operand.RegOp(X86RegisterOf(O.Reg));
    otMem: Result := TX86Operand.MemOp(X86MemoryOf(O.Mem));
    otImm: Result := TX86Operand.ImmOp(O.Imm);
  else
    raise EX86ModelError.Create('Legacy operand is invalid');
  end;
end;

function LegacyRegisterOf(const R: TX86RegisterRef): TRegister;
begin
  if not R.IsLegacyGp then raise EX86ModelError.Create('Legacy TRegister requires GPR0..GPR15');
  Result.ID := TRegID(R.ID);
  case R.Width of
    xrw8: Result.RegType := rt8;
    xrw8High: Result.RegType := rt8High;
    xrw16: Result.RegType := rt16;
    xrw32: Result.RegType := rt32;
    xrw64: Result.RegType := rt64;
  else
    raise EX86ModelError.Create('Legacy TRegister cannot represent this register width');
  end;
end;

function LegacyMemoryOf(const M: TX86MemoryOperand): TMemory;
var
  B, I: TRegID;
  S: TOperandSize;
begin
  if not M.IsValid then raise EX86ModelError.Create('Invalid x86 memory operand');
  if M.Address.AddressSize <> xas64 then raise EX86ModelError.Create('Legacy TMemory supports only 64-bit addressing');
  if (M.Address.Disp < Low(Integer)) or (M.Address.Disp > High(Integer)) then raise EX86ModelError.Create('Legacy TMemory displacement exceeds signed 32-bit range');
  if M.Alignment > High(Byte) then raise EX86ModelError.Create('Legacy TMemory alignment exceeds Byte range');
  case M.Size of
    xmsUnspecified: S := szUnspecified;
    xms8: S := sz8;
    xms16: S := sz16;
    xms32: S := sz32;
    xms64: S := sz64;
    xms128: S := sz128;
  else
    raise EX86ModelError.Create('Legacy TMemory cannot represent memory sizes above 128 bits');
  end;
  if M.Address.RipRelative then
    Result := TMemory.CreateRip(Integer(M.Address.Disp), S)
  else
  begin
    if not M.Address.HasBase then raise EX86ModelError.Create('Legacy TMemory requires a base register');
    if not M.Address.Base.IsLegacyGp then raise EX86ModelError.Create('Legacy TMemory base must be GPR0..GPR15');
    B := TRegID(M.Address.Base.ID);
    if M.Address.HasIndex then
    begin
      if not M.Address.Index.IsLegacyGp then raise EX86ModelError.Create('Legacy TMemory index must be GPR0..GPR15');
      I := TRegID(M.Address.Index.ID);
      Result := TMemory.CreateSib(B, I, LegacyScaleOf(M.Address.Scale), Integer(M.Address.Disp), S);
    end
    else
      Result := TMemory.Create(B, Integer(M.Address.Disp), S);
  end;
  Result.Alignment := Byte(M.Alignment);
end;

function LegacyOperandOf(const O: TX86Operand): TOperand;
begin
  if not O.IsValid then raise EX86ModelError.Create('Invalid x86 operand');
  case O.Kind of
    xokRegister: Result := LegacyRegisterOf(O.Reg);
    xokMemory: Result := LegacyMemoryOf(O.Mem);
    xokImmediate: Result := O.Imm;
  else
    raise EX86ModelError.Create('Canonical operand cannot be represented by legacy TOperand');
  end;
end;

end.
