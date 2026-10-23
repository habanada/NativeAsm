unit NativeAsm.Tests.X86Addressing;

interface

uses
  System.SysUtils,
  DUnitX.TestFramework,
  NativeAsm.X86.Model,
  NativeAsm.X86.Addressing;

type
  TAddressProc = reference to procedure;

  [TestFixture]
  TX86AddressingTests = class
  private
    procedure ExpectEncodingError(const Proc: TAddressProc);
  public
    [Test] procedure BaseAddressEncodesWithoutDisplacement;
    [Test] procedure LowThreeBaseFiveForcesZeroDisp8;
    [Test] procedure SibPreservesExtendedRegisterBits;
    [Test] procedure GpIndexFourIsRejectedButExtendedFourIsValid;
    [Test] procedure IndexOnlyUsesNoBaseSibAndDisp32;
    [Test] procedure Absolute64RequiresSignedDisp32;
    [Test] procedure Absolute32AcceptsFullUnsignedRange;
    [Test] procedure RipRelativeAlwaysUsesDisp32;
    [Test] procedure AddressSizeControlsRegisterWidth;
    [Test] procedure Disp8BoundariesAreCanonical;
    [Test] procedure CompressedDisp8UsesTupleScale;
    [Test] procedure VsibIndexFourIsNotNoIndexSentinel;
    [Test] procedure InvalidDisp8ScaleIsRejected;
    [Test] procedure DisplacementOverflowIsRejected;
    [Test] procedure ModRMAssemblyAndSizesAreStable;
  end;

implementation

procedure TX86AddressingTests.ExpectEncodingError(const Proc: TAddressProc);
var
  Raised: Boolean;
begin
  Raised := False;
  try
    Proc;
  except
    on EX86AddressEncodingError do Raised := True;
  end;
  Assert.IsTrue(Raised, 'EX86AddressEncodingError expected');
end;

procedure TX86AddressingTests.BaseAddressEncodesWithoutDisplacement;
var
  E: TX86AddressEncoding;
begin
  E := TX86AddressEncoder.Encode(TX86Address.BaseDisp(TX86RegisterRef.Gp(3, xrw64)));
  Assert.IsTrue((E.ModValue = 0) and (E.RmValue = 3) and not E.HasSib and (E.DispEncoding = xdeNone));
  Assert.AreEqual(Byte($03), E.ModRM(0));
end;

procedure TX86AddressingTests.LowThreeBaseFiveForcesZeroDisp8;
const
  IDs: array[0..3] of Integer = (5, 13, 21, 29);
var
  E: TX86AddressEncoding;
  I: Integer;
begin
  for I := Low(IDs) to High(IDs) do
  begin
    E := TX86AddressEncoder.Encode(TX86Address.BaseDisp(TX86RegisterRef.Gp(IDs[I], xrw64)));
    Assert.IsTrue((E.ModValue = 1) and (E.DispEncoding = xde8) and (E.Disp8Value = 0));
    Assert.AreEqual(Byte(5), E.RmValue);
  end;
end;

procedure TX86AddressingTests.SibPreservesExtendedRegisterBits;
var
  E: TX86AddressEncoding;
begin
  E := TX86AddressEncoder.Encode(TX86Address.BaseIndex(TX86RegisterRef.Gp(28, xrw64), TX86RegisterRef.Gp(30, xrw64), xs8));
  Assert.IsTrue(E.HasSib and (E.SibValue = $F4));
  Assert.IsTrue((E.BaseBit3 = 1) and (E.BaseBit4 = 1) and (E.IndexBit3 = 1) and (E.IndexBit4 = 1));
end;

procedure TX86AddressingTests.GpIndexFourIsRejectedButExtendedFourIsValid;
var
  E: TX86AddressEncoding;
begin
  ExpectEncodingError(procedure begin TX86AddressEncoder.Encode(TX86Address.BaseIndex(TX86RegisterRef.Gp(0, xrw64), TX86RegisterRef.Gp(4, xrw64))); end);
  E := TX86AddressEncoder.Encode(TX86Address.BaseIndex(TX86RegisterRef.Gp(0, xrw64), TX86RegisterRef.Gp(12, xrw64)));
  Assert.IsTrue(E.HasSib and (E.IndexBit3 = 1) and (E.SibValue = $20));
end;

procedure TX86AddressingTests.IndexOnlyUsesNoBaseSibAndDisp32;
var
  E: TX86AddressEncoding;
begin
  E := TX86AddressEncoder.Encode(TX86Address.IndexOnly(TX86RegisterRef.Gp(9, xrw64), xs4, $12345678));
  Assert.IsTrue(E.HasSib and (E.ModValue = 0) and (E.RmValue = 4) and (E.SibValue = $8D));
  Assert.IsTrue((E.DispEncoding = xde32) and (E.Disp32Value = $12345678) and (E.IndexBit3 = 1));
end;

procedure TX86AddressingTests.Absolute64RequiresSignedDisp32;
var
  E: TX86AddressEncoding;
begin
  E := TX86AddressEncoder.Encode(TX86Address.Absolute($12345678, xas64));
  Assert.IsTrue(E.HasSib and (E.SibValue = $25) and (E.Disp32Value = $12345678));
  E := TX86AddressEncoder.Encode(TX86Address.Absolute(-2147483648, xas64));
  Assert.AreEqual(Cardinal($80000000), E.Disp32Value);
  ExpectEncodingError(procedure begin TX86AddressEncoder.Encode(TX86Address.Absolute(Int64($80000000), xas64)); end);
end;

procedure TX86AddressingTests.Absolute32AcceptsFullUnsignedRange;
var
  E: TX86AddressEncoding;
begin
  E := TX86AddressEncoder.Encode(TX86Address.Absolute(Int64($FFFFFFFF), xas32));
  Assert.IsTrue(E.AddressSizePrefix and E.HasSib and (E.SibValue = $25));
  Assert.AreEqual(Cardinal($FFFFFFFF), E.Disp32Value);
  ExpectEncodingError(procedure begin TX86AddressEncoder.Encode(TX86Address.Absolute(Int64($100000000), xas32)); end);
end;

procedure TX86AddressingTests.RipRelativeAlwaysUsesDisp32;
var
  E: TX86AddressEncoding;
begin
  E := TX86AddressEncoder.Encode(TX86Address.Rip($12345678), 64);
  Assert.IsTrue(E.RipRelative and not E.HasSib and (E.ModValue = 0) and (E.RmValue = 5));
  Assert.IsTrue((E.DispEncoding = xde32) and (E.Disp32Value = $12345678));
end;

procedure TX86AddressingTests.AddressSizeControlsRegisterWidth;
var
  E: TX86AddressEncoding;
begin
  E := TX86AddressEncoder.Encode(TX86Address.BaseIndex(TX86RegisterRef.Gp(0, xrw32), TX86RegisterRef.Gp(1, xrw32), xs4, 127, xas32));
  Assert.IsTrue(E.AddressSizePrefix and E.HasSib and (E.SibValue = $88));
  ExpectEncodingError(procedure begin TX86AddressEncoder.Encode(TX86Address.BaseDisp(TX86RegisterRef.Gp(0, xrw64), 0, xas32)); end);
  ExpectEncodingError(procedure begin TX86AddressEncoder.Encode(TX86Address.BaseDisp(TX86RegisterRef.Gp(0, xrw32), 0, xas64)); end);
end;

procedure TX86AddressingTests.Disp8BoundariesAreCanonical;
var
  E: TX86AddressEncoding;
begin
  E := TX86AddressEncoder.Encode(TX86Address.BaseDisp(TX86RegisterRef.Gp(0, xrw64), 127));
  Assert.IsTrue((E.DispEncoding = xde8) and (E.Disp8Value = 127));
  E := TX86AddressEncoder.Encode(TX86Address.BaseDisp(TX86RegisterRef.Gp(0, xrw64), -128));
  Assert.IsTrue((E.DispEncoding = xde8) and (E.Disp8Value = -128));
  Assert.AreEqual(xde32, TX86AddressEncoder.Encode(TX86Address.BaseDisp(TX86RegisterRef.Gp(0, xrw64), 128)).DispEncoding);
  Assert.AreEqual(xde32, TX86AddressEncoder.Encode(TX86Address.BaseDisp(TX86RegisterRef.Gp(0, xrw64), -129)).DispEncoding);
end;

procedure TX86AddressingTests.CompressedDisp8UsesTupleScale;
var
  E: TX86AddressEncoding;
begin
  E := TX86AddressEncoder.Encode(TX86Address.BaseDisp(TX86RegisterRef.Gp(0, xrw64), 8128), 64);
  Assert.IsTrue((E.ModValue = 1) and (E.DispEncoding = xde8) and (E.Disp8Value = 127) and E.UsesCompressedDisp8);
  E := TX86AddressEncoder.Encode(TX86Address.BaseDisp(TX86RegisterRef.Gp(0, xrw64), -8192), 64);
  Assert.AreEqual(ShortInt(-128), E.Disp8Value);
  E := TX86AddressEncoder.Encode(TX86Address.BaseDisp(TX86RegisterRef.Gp(0, xrw64), 8192), 64);
  Assert.IsTrue((E.ModValue = 2) and (E.DispEncoding = xde32) and not E.UsesCompressedDisp8);
end;

procedure TX86AddressingTests.VsibIndexFourIsNotNoIndexSentinel;
var
  E: TX86AddressEncoding;
begin
  E := TX86AddressEncoder.Encode(TX86Address.BaseIndex(TX86RegisterRef.Gp(0, xrw64), TX86RegisterRef.Vec(20, xrw512), xs2, 64));
  Assert.IsTrue(E.IsVsib and E.HasIndex and E.HasSib and (E.SibValue = $60));
  Assert.IsTrue((E.IndexBit3 = 0) and (E.IndexBit4 = 1));
end;

procedure TX86AddressingTests.InvalidDisp8ScaleIsRejected;
begin
  ExpectEncodingError(procedure begin TX86AddressEncoder.Encode(TX86Address.BaseDisp(TX86RegisterRef.Gp(0, xrw64)), 0); end);
  ExpectEncodingError(procedure begin TX86AddressEncoder.Encode(TX86Address.BaseDisp(TX86RegisterRef.Gp(0, xrw64)), 3); end);
  ExpectEncodingError(procedure begin TX86AddressEncoder.Encode(TX86Address.BaseDisp(TX86RegisterRef.Gp(0, xrw64)), 128); end);
end;

procedure TX86AddressingTests.DisplacementOverflowIsRejected;
begin
  ExpectEncodingError(procedure begin TX86AddressEncoder.Encode(TX86Address.BaseDisp(TX86RegisterRef.Gp(0, xrw64), Int64(High(Int32)) + 1)); end);
  ExpectEncodingError(procedure begin TX86AddressEncoder.Encode(TX86Address.Rip(Int64(Low(Int32)) - 1)); end);
end;

procedure TX86AddressingTests.ModRMAssemblyAndSizesAreStable;
var
  E: TX86AddressEncoding;
begin
  E := TX86AddressEncoder.Encode(TX86Address.BaseIndex(TX86RegisterRef.Gp(12, xrw64), TX86RegisterRef.Gp(13, xrw64), xs4, 127));
  Assert.AreEqual(Byte($44), E.ModRM(0));
  Assert.AreEqual(Byte($AC), E.SibValue);
  Assert.AreEqual(1, E.DisplacementSize);
  ExpectEncodingError(procedure begin E.ModRM(8); end);
end;

initialization
  TDUnitX.RegisterTestFixture(TX86AddressingTests);

end.
