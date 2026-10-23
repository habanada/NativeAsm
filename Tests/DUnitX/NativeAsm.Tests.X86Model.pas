unit NativeAsm.Tests.X86Model;

interface

uses
  System.SysUtils,
  DUnitX.TestFramework,
  NativeAsm.Types,
  NativeAsm.X86.Model,
  NativeAsm.X86.Legacy;

type
  TLocalProc = reference to procedure;

  [TestFixture]
  TX86ModelTests = class
  private
    procedure ExpectModelError(const Proc: TLocalProc);
  public
    [Test] procedure RegisterIdBitsCoverApxRange;
    [Test] procedure VectorAndMaskRangesAreExplicit;
    [Test] procedure InvalidRegisterCombinationsAreRejected;
    [Test] procedure CanonicalOperandKindsAreIndependent;
    [Test] procedure LegacyRegisterConversionPreservesIdentity;
    [Test] procedure AddressModelSupportsExtendedGpRegisters;
    [Test] procedure AddressModelSupportsVsib;
    [Test] procedure RipAddressIsDistinct;
    [Test] procedure AbsoluteAddressIsRepresentable;
    [Test] procedure LegacyMemoryRoundTripPreservesAddressAndSize;
    [Test] procedure ExtendedMemoryCannotFallBackToLegacyEncoding;
    [Test] procedure MemorySizesInclude512Bits;
    [Test] procedure DefaultModelValuesAreInvalid;
  end;

implementation

procedure TX86ModelTests.ExpectModelError(const Proc: TLocalProc);
var
  Raised: Boolean;
begin
  Raised := False;
  try
    Proc;
  except
    on EX86ModelError do Raised := True;
  end;
  Assert.IsTrue(Raised, 'EX86ModelError expected');
end;

procedure TX86ModelTests.RegisterIdBitsCoverApxRange;
var
  R: TX86RegisterRef;
begin
  R := TX86RegisterRef.Gp(15, xrw64);
  Assert.IsTrue(R.IsLegacyGp);
  Assert.IsTrue(not R.IsApxGp);
  Assert.IsTrue((R.Low3 = 7) and (R.Bit3 = 1) and (R.Bit4 = 0));
  R := TX86RegisterRef.Gp(16, xrw64);
  Assert.IsTrue(R.IsApxGp);
  Assert.IsTrue((R.Low3 = 0) and (R.Bit3 = 0) and (R.Bit4 = 1));
  R := TX86RegisterRef.Gp(31, xrw8);
  Assert.IsTrue(R.IsApxGp);
  Assert.IsTrue((R.Low3 = 7) and (R.Bit3 = 1) and (R.Bit4 = 1));
end;

procedure TX86ModelTests.VectorAndMaskRangesAreExplicit;
var
  V: TX86RegisterRef;
  K: TX86RegisterRef;
begin
  V := TX86RegisterRef.Vec(15, xrw256);
  Assert.IsTrue(V.IsVexVector and V.IsEvexVector);
  V := TX86RegisterRef.Vec(31, xrw512);
  Assert.IsTrue((not V.IsVexVector) and V.IsEvexVector and (V.Bit4 = 1));
  K := TX86RegisterRef.Mask(7);
  Assert.IsTrue(K.IsValid and (K.Kind = xrkMask));
end;

procedure TX86ModelTests.InvalidRegisterCombinationsAreRejected;
begin
  ExpectModelError(procedure begin TX86RegisterRef.Gp(32, xrw64); end);
  ExpectModelError(procedure begin TX86RegisterRef.Gp(4, xrw8High); end);
  ExpectModelError(procedure begin TX86RegisterRef.Vec(32, xrw512); end);
  ExpectModelError(procedure begin TX86RegisterRef.Vec(1, xrw64); end);
  ExpectModelError(procedure begin TX86RegisterRef.Mask(8); end);
end;

procedure TX86ModelTests.CanonicalOperandKindsAreIndependent;
var
  O: TX86Operand;
  M: TX86MemoryOperand;
  L: TOperand;
begin
  O := TX86Operand.RegOp(TX86RegisterRef.Gp(31, xrw64));
  Assert.IsTrue(O.IsValid and (O.Kind = xokRegister) and O.Reg.IsApxGp);
  M := TX86MemoryOperand.Create(TX86Address.BaseDisp(TX86RegisterRef.Gp(16, xrw64)), xms512);
  O := TX86Operand.MemOp(M);
  Assert.IsTrue(O.IsValid and (O.Kind = xokMemory) and O.Mem.Address.UsesIdBit4);
  O := TX86Operand.ImmOp(-123456789);
  Assert.IsTrue(O.IsValid and (O.Kind = xokImmediate) and (O.Imm = -123456789));
  L := R15.AsR64;
  O := X86OperandOf(L);
  Assert.IsTrue((O.Kind = xokRegister) and (O.Reg.ID = 15));
  L := LegacyOperandOf(O);
  Assert.IsTrue((L.Kind = otReg) and (L.Reg.ID = ridR15));
  O := TX86Operand.RegOp(TX86RegisterRef.Gp(16, xrw64));
  ExpectModelError(procedure begin LegacyOperandOf(O); end);
end;

procedure TX86ModelTests.LegacyRegisterConversionPreservesIdentity;
var
  R: TX86RegisterRef;
  L: TRegister;
begin
  R := X86RegisterOf(R15.AsR32);
  Assert.IsTrue((R.Kind = xrkGp) and (R.ID = 15) and (R.Width = xrw32));
  R := X86RegisterOf(AH);
  Assert.IsTrue((R.ID = 0) and (R.Width = xrw8High));
  L := LegacyRegisterOf(TX86RegisterRef.Gp(15, xrw64));
  Assert.IsTrue((L.ID = ridR15) and (L.RegType = rt64));
  ExpectModelError(procedure begin LegacyRegisterOf(TX86RegisterRef.Gp(16, xrw64)); end);
end;

procedure TX86ModelTests.AddressModelSupportsExtendedGpRegisters;
var
  A: TX86Address;
begin
  A := TX86Address.BaseIndex(TX86RegisterRef.Gp(31, xrw64), TX86RegisterRef.Gp(30, xrw64), xs8, -128);
  Assert.IsTrue(A.IsValid and A.HasBase and A.HasIndex and not A.IsVsib);
  Assert.IsTrue(A.UsesIdBit4);
  Assert.IsTrue((A.Base.ID = 31) and (A.Index.ID = 30) and (A.Disp = -128));
end;

procedure TX86ModelTests.AddressModelSupportsVsib;
var
  A: TX86Address;
begin
  A := TX86Address.BaseIndex(TX86RegisterRef.Gp(3, xrw64), TX86RegisterRef.Vec(31, xrw512), xs4, 64);
  Assert.IsTrue(A.IsValid and A.IsVsib and A.UsesIdBit4);
  A := TX86Address.IndexOnly(TX86RegisterRef.Vec(5, xrw256), xs2, 4096);
  Assert.IsTrue(A.IsValid and A.IsVsib and not A.HasBase);
end;

procedure TX86ModelTests.RipAddressIsDistinct;
var
  A: TX86Address;
begin
  A := TX86Address.Rip(-16);
  Assert.IsTrue(A.IsValid and A.RipRelative and not A.HasBase and not A.HasIndex and (A.AddressSize = xas64));
end;

procedure TX86ModelTests.AbsoluteAddressIsRepresentable;
var
  A: TX86Address;
  M: TX86MemoryOperand;
begin
  A := TX86Address.Absolute($12345678, xas64);
  Assert.IsTrue(A.IsValid and A.IsAbsolute and not A.RipRelative and not A.HasBase and not A.HasIndex);
  M := TX86MemoryOperand.Create(A, xms64);
  ExpectModelError(procedure begin LegacyMemoryOf(M); end);
  A := TX86Address.Absolute($1234, xas32);
  Assert.IsTrue(A.IsValid and A.IsAbsolute and (A.AddressSize = xas32));
end;

procedure TX86ModelTests.LegacyMemoryRoundTripPreservesAddressAndSize;
var
  M, R: TMemory;
  X: TX86MemoryOperand;
begin
  M := TMemory.CreateSib(ridR13, ridR12, s4, -32, sz128);
  M.Alignment := 16;
  X := X86MemoryOf(M);
  Assert.IsTrue(X.IsValid and (X.Size = xms128) and (X.Alignment = 16));
  R := LegacyMemoryOf(X);
  Assert.IsTrue((R.Base = ridR13) and R.HasIndex and (R.Index = ridR12) and (R.Scale = s4) and (R.Disp = -32) and (R.Size = sz128) and (R.Alignment = 16));
  M := TMemory.CreateRip(1234, sz64);
  R := LegacyMemoryOf(X86MemoryOf(M));
  Assert.IsTrue(R.IsRipRelative and (R.Disp = 1234) and (R.Size = sz64));
end;

procedure TX86ModelTests.ExtendedMemoryCannotFallBackToLegacyEncoding;
var
  X: TX86MemoryOperand;
begin
  X := TX86MemoryOperand.Create(TX86Address.BaseDisp(TX86RegisterRef.Gp(16, xrw64)), xms64);
  ExpectModelError(procedure begin LegacyMemoryOf(X); end);
  X := TX86MemoryOperand.Create(TX86Address.BaseIndex(TX86RegisterRef.Gp(1, xrw64), TX86RegisterRef.Vec(2, xrw128)), xms128);
  ExpectModelError(procedure begin LegacyMemoryOf(X); end);
  X := TX86MemoryOperand.Create(TX86Address.BaseDisp(TX86RegisterRef.Gp(1, xrw64), 0, xas32), xms64);
  ExpectModelError(procedure begin LegacyMemoryOf(X); end);
end;

procedure TX86ModelTests.MemorySizesInclude512Bits;
var
  M: TX86MemoryOperand;
begin
  M := TX86MemoryOperand.Create(TX86Address.BaseDisp(TX86RegisterRef.Gp(0, xrw64)), xms512, 64);
  Assert.IsTrue(M.IsValid and (M.SizeBytes = 64) and (M.Alignment = 64));
end;

procedure TX86ModelTests.DefaultModelValuesAreInvalid;
var
  R: TX86RegisterRef;
  A: TX86Address;
  M: TX86MemoryOperand;
  O: TX86Operand;
begin
  R := Default(TX86RegisterRef);
  A := Default(TX86Address);
  M := Default(TX86MemoryOperand);
  O := Default(TX86Operand);
  Assert.IsTrue(not R.IsValid);
  Assert.IsTrue(not A.IsValid);
  Assert.IsTrue(not M.IsValid);
  Assert.IsTrue(not O.IsValid);
end;

initialization
  TDUnitX.RegisterTestFixture(TX86ModelTests);

end.
