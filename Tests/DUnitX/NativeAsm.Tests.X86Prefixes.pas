unit NativeAsm.Tests.X86Prefixes;

interface

uses
  System.SysUtils,
  DUnitX.TestFramework,
  NativeAsm.X86.Model,
  NativeAsm.X86.Addressing,
  NativeAsm.X86.Prefixes;

type
  TPrefixProc = reference to procedure;

  [TestFixture]
  TX86PrefixTests = class
  private
    procedure ExpectPrefixError(const Proc: TPrefixProc);
  public
    [Test] procedure RexIsOmittedWhenUnused;
    [Test] procedure RexEncodesWAndRegisterExtensions;
    [Test] procedure RexIsForcedForLowByteRegisters;
    [Test] procedure RexRejectsApxAndHighByteConflict;
    [Test] procedure Rex2Map0EncodesExtendedGprs;
    [Test] procedure Rex2Map1EncodesWithoutEscapeByte;
    [Test] procedure Rex2MemoryEncodesR4X4B4;
    [Test] procedure Rex2RejectsVsib;
    [Test] procedure VexChoosesTwoAndThreeByteForms;
    [Test] procedure VexRejectsApxRegisters;
    [Test] procedure EvexVectorPrefixEncodesThirtyTwoVectorRegisters;
    [Test] procedure EvexMemoryEncodesApxBaseAndIndex;
    [Test] procedure EvexApxLegacyNddMatchesReference;
    [Test] procedure EvexApxVexMatchesReference;
    [Test] procedure EvexVsibSharesV4WithVvvv;
    [Test] procedure AddressSizePrefixIsPropagated;
    [Test] procedure PrefixValidationRejectsInvalidControlAndIndexes;
  end;

implementation

procedure TX86PrefixTests.ExpectPrefixError(const Proc: TPrefixProc);
var
  Raised: Boolean;
begin
  Raised := False;
  try
    Proc;
  except
    on EX86PrefixEncodingError do Raised := True;
  end;
  Assert.IsTrue(Raised, 'EX86PrefixEncodingError expected');
end;

procedure TX86PrefixTests.RexIsOmittedWhenUnused;
var
  P: TX86PrefixEncoding;
begin
  P := TX86PrefixEncoder.Rex(False, TX86PrefixOperands.RegReg(TX86RegisterRef.Gp(1, xrw64), TX86RegisterRef.Gp(0, xrw64)));
  Assert.AreEqual(Byte(0), P.PrefixSize);
  Assert.AreEqual(0, P.TotalPrefixSize);
end;

procedure TX86PrefixTests.RexEncodesWAndRegisterExtensions;
var
  P: TX86PrefixEncoding;
begin
  P := TX86PrefixEncoder.Rex(True, TX86PrefixOperands.RegReg(TX86RegisterRef.Gp(9, xrw64), TX86RegisterRef.Gp(8, xrw64)));
  Assert.AreEqual(Byte(1), P.PrefixSize);
  Assert.AreEqual(Byte($4D), P.Byte0);
end;

procedure TX86PrefixTests.RexIsForcedForLowByteRegisters;
var
  P: TX86PrefixEncoding;
begin
  P := TX86PrefixEncoder.Rex(False, TX86PrefixOperands.RegReg(TX86RegisterRef.Gp(0, xrw8), TX86RegisterRef.Gp(4, xrw8)));
  Assert.AreEqual(Byte($40), P.Byte0);
  P := TX86PrefixEncoder.Rex(False, TX86PrefixOperands.RegReg(TX86RegisterRef.Gp(0, xrw8High), TX86RegisterRef.Gp(3, xrw8)));
  Assert.AreEqual(Byte(0), P.PrefixSize);
end;

procedure TX86PrefixTests.RexRejectsApxAndHighByteConflict;
begin
  ExpectPrefixError(procedure begin TX86PrefixEncoder.Rex(True, TX86PrefixOperands.RegReg(TX86RegisterRef.Gp(16, xrw64), TX86RegisterRef.Gp(0, xrw64))); end);
  ExpectPrefixError(procedure begin TX86PrefixEncoder.Rex(False, TX86PrefixOperands.RegReg(TX86RegisterRef.Gp(0, xrw8High), TX86RegisterRef.Gp(8, xrw8))); end);
end;

procedure TX86PrefixTests.Rex2Map0EncodesExtendedGprs;
var
  P: TX86PrefixEncoding;
begin
  P := TX86PrefixEncoder.Rex2(xom0, True, TX86PrefixOperands.RegReg(TX86RegisterRef.Gp(17, xrw64), TX86RegisterRef.Gp(16, xrw64)));
  Assert.AreEqual(Byte($D5), P.Byte0);
  Assert.AreEqual(Byte($58), P.Byte1);
end;

procedure TX86PrefixTests.Rex2Map1EncodesWithoutEscapeByte;
var
  P: TX86PrefixEncoding;
begin
  P := TX86PrefixEncoder.Rex2(xom1, True, TX86PrefixOperands.RegReg(TX86RegisterRef.Gp(16, xrw64), TX86RegisterRef.Gp(17, xrw64)));
  Assert.AreEqual(Byte($D8), P.Byte1);
  ExpectPrefixError(procedure begin TX86PrefixEncoder.Rex2(xom2, True, TX86PrefixOperands.RegReg(TX86RegisterRef.Gp(16, xrw64), TX86RegisterRef.Gp(17, xrw64))); end);
end;

procedure TX86PrefixTests.Rex2MemoryEncodesR4X4B4;
var
  A: TX86AddressEncoding;
  P: TX86PrefixEncoding;
begin
  A := TX86AddressEncoder.Encode(TX86Address.BaseIndex(TX86RegisterRef.Gp(20, xrw64), TX86RegisterRef.Gp(21, xrw64), xs4, 8));
  P := TX86PrefixEncoder.Rex2(xom0, True, TX86PrefixOperands.RegMem(TX86RegisterRef.Gp(16, xrw64), A));
  Assert.AreEqual(Byte($78), P.Byte1);
end;

procedure TX86PrefixTests.Rex2RejectsVsib;
var
  A: TX86AddressEncoding;
begin
  A := TX86AddressEncoder.Encode(TX86Address.BaseIndex(TX86RegisterRef.Gp(0, xrw64), TX86RegisterRef.Vec(20, xrw512), xs2, 64));
  ExpectPrefixError(procedure begin TX86PrefixEncoder.Rex2(xom0, True, TX86PrefixOperands.RegMem(TX86RegisterRef.Gp(16, xrw64), A)); end);
end;

procedure TX86PrefixTests.VexChoosesTwoAndThreeByteForms;
var
  C: TX86VexControl;
  P: TX86PrefixEncoding;
  A: TX86AddressEncoding;
begin
  C := TX86VexControl.Create(xom1, xmpNone, False, False);
  P := TX86PrefixEncoder.Vex(C, TX86PrefixOperands.RegReg(TX86RegisterRef.Vec(1, xrw128), TX86RegisterRef.Vec(2, xrw128)).WithVvvv(TX86RegisterRef.Vec(3, xrw128)));
  Assert.IsTrue((P.PrefixSize = 2) and (P.Byte0 = $C5) and (P.Byte1 = $E0));
  A := TX86AddressEncoder.Encode(TX86Address.BaseIndex(TX86RegisterRef.Gp(12, xrw64), TX86RegisterRef.Gp(13, xrw64), xs4, $20));
  P := TX86PrefixEncoder.Vex(C, TX86PrefixOperands.RegMem(TX86RegisterRef.Vec(1, xrw128), A).WithVvvv(TX86RegisterRef.Vec(2, xrw128)));
  Assert.IsTrue((P.PrefixSize = 3) and (P.Byte0 = $C4) and (P.Byte1 = $81) and (P.Byte2 = $68));
end;

procedure TX86PrefixTests.VexRejectsApxRegisters;
var
  C: TX86VexControl;
begin
  C := TX86VexControl.Create(xom1, xmpNone, False, False);
  ExpectPrefixError(procedure begin TX86PrefixEncoder.Vex(C, TX86PrefixOperands.RegReg(TX86RegisterRef.Gp(16, xrw64), TX86RegisterRef.Gp(0, xrw64))); end);
  ExpectPrefixError(procedure begin TX86VexControl.Create(xom4, xmpNone, False, False); end);
end;

procedure TX86PrefixTests.EvexVectorPrefixEncodesThirtyTwoVectorRegisters;
var
  C: TX86EvexControl;
  O: TX86PrefixOperands;
  P: TX86PrefixEncoding;
begin
  C := TX86EvexControl.Vector(xom1, xmpNone, False, xel512);
  O := TX86PrefixOperands.RegReg(TX86RegisterRef.Vec(16, xrw512), TX86RegisterRef.Vec(18, xrw512)).WithVvvv(TX86RegisterRef.Vec(17, xrw512));
  P := TX86PrefixEncoder.Evex(C, O);
  Assert.IsTrue((P.Byte0 = $62) and (P.Byte1 = $A1) and (P.Byte2 = $74) and (P.Byte3 = $40));
end;

procedure TX86PrefixTests.EvexMemoryEncodesApxBaseAndIndex;
var
  A: TX86AddressEncoding;
  C: TX86EvexControl;
  P: TX86PrefixEncoding;
begin
  A := TX86AddressEncoder.Encode(TX86Address.BaseIndex(TX86RegisterRef.Gp(28, xrw64), TX86RegisterRef.Gp(29, xrw64), xs4, 64), 64);
  C := TX86EvexControl.Vector(xom1, xmpF3, False, xel512);
  P := TX86PrefixEncoder.Evex(C, TX86PrefixOperands.RegMem(TX86RegisterRef.Vec(20, xrw512), A));
  Assert.IsTrue((P.Byte1 = $89) and (P.Byte2 = $7A) and (P.Byte3 = $48));
end;

procedure TX86PrefixTests.EvexApxLegacyNddMatchesReference;
var
  C: TX86EvexControl;
  O: TX86PrefixOperands;
  P: TX86PrefixEncoding;
begin
  C := TX86EvexControl.ApxLegacy(xmpNone, True, True, False);
  O := TX86PrefixOperands.RegReg(TX86RegisterRef.Gp(18, xrw64), TX86RegisterRef.Gp(17, xrw64)).WithVvvv(TX86RegisterRef.Gp(16, xrw64));
  P := TX86PrefixEncoder.Evex(C, O);
  Assert.IsTrue((P.Byte0 = $62) and (P.Byte1 = $EC) and (P.Byte2 = $FC) and (P.Byte3 = $10));
end;

procedure TX86PrefixTests.EvexApxVexMatchesReference;
var
  C: TX86EvexControl;
  O: TX86PrefixOperands;
  P: TX86PrefixEncoding;
begin
  C := TX86EvexControl.ApxVex(xom2, xmpNone, True, False, False);
  O := TX86PrefixOperands.RegReg(TX86RegisterRef.Gp(16, xrw64), TX86RegisterRef.Gp(18, xrw64)).WithVvvv(TX86RegisterRef.Gp(17, xrw64));
  P := TX86PrefixEncoder.Evex(C, O);
  Assert.IsTrue((P.Byte0 = $62) and (P.Byte1 = $EA) and (P.Byte2 = $F4) and (P.Byte3 = $00));
end;

procedure TX86PrefixTests.EvexVsibSharesV4WithVvvv;
var
  A: TX86AddressEncoding;
  C: TX86EvexControl;
  O: TX86PrefixOperands;
  P: TX86PrefixEncoding;
begin
  A := TX86AddressEncoder.Encode(TX86Address.BaseIndex(TX86RegisterRef.Gp(0, xrw64), TX86RegisterRef.Vec(20, xrw512), xs2, 64));
  C := TX86EvexControl.Vector(xom2, xmp66, False, xel512);
  O := TX86PrefixOperands.RegMem(TX86RegisterRef.Vec(1, xrw512), A).WithVvvv(TX86RegisterRef.Vec(16, xrw512));
  P := TX86PrefixEncoder.Evex(C, O);
  Assert.IsTrue((P.Byte3 and $08) = 0);
  ExpectPrefixError(procedure begin TX86PrefixEncoder.Evex(C, TX86PrefixOperands.RegMem(TX86RegisterRef.Vec(1, xrw512), A).WithVvvv(TX86RegisterRef.Vec(0, xrw512))); end);
end;

procedure TX86PrefixTests.AddressSizePrefixIsPropagated;
var
  A: TX86AddressEncoding;
  P: TX86PrefixEncoding;
begin
  A := TX86AddressEncoder.Encode(TX86Address.BaseDisp(TX86RegisterRef.Gp(0, xrw32), 0, xas32));
  P := TX86PrefixEncoder.Rex(False, TX86PrefixOperands.Memory(A));
  Assert.IsTrue(P.AddressSizePrefix);
  Assert.AreEqual(1, P.TotalPrefixSize);
  P := TX86PrefixEncoder.Rex2(xom0, False, TX86PrefixOperands.Memory(A));
  Assert.IsTrue(P.AddressSizePrefix);
  Assert.AreEqual(3, P.TotalPrefixSize);
end;

procedure TX86PrefixTests.PrefixValidationRejectsInvalidControlAndIndexes;
var
  P: TX86PrefixEncoding;
begin
  ExpectPrefixError(procedure begin TX86EvexControl.Vector(xom4, xmpNone, False, xel128); end);
  ExpectPrefixError(procedure begin TX86EvexControl.Vector(xom1, xmpNone, False, xel128, False, False, 8); end);
  ExpectPrefixError(procedure begin TX86EvexControl.ApxVex(xom4, xmpNone, False, False, False); end);
  ExpectPrefixError(procedure begin TX86PrefixEncoder.Evex(TX86EvexControl.Vector(xom1, xmpNone, False, xel128), TX86PrefixOperands.RegReg(TX86RegisterRef.Gp(0, xrw8High), TX86RegisterRef.Gp(1, xrw8))); end);
  P := TX86PrefixEncoder.Rex(True, TX86PrefixOperands.RegReg(TX86RegisterRef.Gp(0, xrw64), TX86RegisterRef.Gp(1, xrw64)));
  Assert.AreEqual(Byte($48), P.ByteAt(0));
  ExpectPrefixError(procedure begin P.ByteAt(1); end);
end;

initialization
  TDUnitX.RegisterTestFixture(TX86PrefixTests);

end.
