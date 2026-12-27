unit NativeAsm.Tests.Disassembler.X86_32_Database;

interface

uses
  System.SysUtils,
  DUnitX.TestFramework,
  NativeAsm.Disassembler;

type
  [TestFixture]
  TDisassemblerX8632DatabaseTests = class
  private
    procedure Check(const Hex, Mnemonic: string);
    procedure CheckInvalid(const Hex: string);
    procedure CheckOperands(const Hex, Expected: string);
  public
    [Test] procedure PositiveGroup1;
    [Test] procedure PositiveGroup2;
    [Test] procedure PositiveGroup3;
    [Test] procedure PositiveGroup4;
    [Test] procedure PositiveGroup5;
    [Test] procedure PositiveGroup6;
    [Test] procedure PositiveGroup7;
    [Test] procedure PositiveGroup8;
    [Test] procedure PositiveGroup9;
    [Test] procedure PositiveGroup10;
    [Test] procedure NegativeGroup1;
    [Test] procedure DatabaseMetadata;
    [Test] procedure MemoryAddressing;
  end;

implementation

function DecodeHex(const Hex: string): TBytes;
var S: string; I: Integer;
begin
  S := StringReplace(Hex, ' ', '', [rfReplaceAll]);
  SetLength(Result, Length(S) div 2);
  for I := 0 to High(Result) do Result[I] := Byte(StrToInt('$' + Copy(S, I * 2 + 1, 2)));
end;

procedure TDisassemblerX8632DatabaseTests.Check(const Hex, Mnemonic: string);
var Info: TNativeAsmDisasmInstruction; Code: TBytes;
begin
  Code := DecodeHex(Hex);
  Assert.IsTrue(TNativeAsmDisassembler.DecodeOne(Code, $400000, 0, Info, dm32));
  Assert.IsFalse(Info.IsData);
  Assert.AreEqual(Mnemonic, Info.Mnemonic);
  Assert.AreEqual(Integer(Length(Code)), Info.Size);
end;

procedure TDisassemblerX8632DatabaseTests.CheckInvalid(const Hex: string);
var Info: TNativeAsmDisasmInstruction;
begin
  Assert.IsTrue(TNativeAsmDisassembler.DecodeOne(DecodeHex(Hex), $400000, 0, Info, dm32));
  Assert.IsTrue(Info.IsData);
  Assert.AreEqual(1, Info.Size);
end;

procedure TDisassemblerX8632DatabaseTests.CheckOperands(const Hex, Expected: string);
var Info: TNativeAsmDisasmInstruction;
begin
  Assert.IsTrue(TNativeAsmDisassembler.DecodeOne(DecodeHex(Hex), $400000, 0, Info, dm32));
  Assert.IsFalse(Info.IsData);
  Assert.AreEqual(Expected, Info.OperandText);
end;

procedure TDisassemblerX8632DatabaseTests.PositiveGroup1;
begin
  Check('66 0f 38 dc ca', 'aesenc');
  Check('66 0f 38 de d1', 'aesdec');
  Check('66 0f 38 dd ca', 'aesenclast');
  Check('66 0f 38 df d1', 'aesdeclast');
  Check('66 0f 38 db dc', 'aesimc');
  Check('66 0f 3a df ca 1b', 'aeskeygenassist');
  Check('0f 38 c9 ca', 'sha1msg1');
  Check('0f 38 ca ca', 'sha1msg2');
  Check('0f 38 c8 ca', 'sha1nexte');
  Check('0f 3a cc ca 02', 'sha1rnds4');
  Check('0f 38 cc ca', 'sha256msg1');
  Check('0f 38 cd ca', 'sha256msg2');
  Check('0f 38 cb ca', 'sha256rnds2');
  Check('f2 0f d6 ca', 'movdq2q');
  Check('f3 0f d6 ca', 'movq2dq');
  Check('0f 12 ca', 'movhlps');
end;

procedure TDisassemblerX8632DatabaseTests.PositiveGroup2;
begin
  Check('0f 16 ca', 'movlhps');
  Check('66 0f 16 08', 'movhpd');
  Check('66 0f 12 4c 4b 10', 'movlpd');
  Check('0f 16 08', 'movhps');
  Check('0f 12 0b', 'movlps');
  Check('66 0f e7 08', 'movntdq');
  Check('66 0f 38 2a 0b', 'movntdqa');
  Check('0f c3 08', 'movnti');
  Check('f3 0f 2b 08', 'movntss');
  Check('f2 0f 2b 08', 'movntsd');
  Check('f3 0f e6 ca', 'cvtdq2pd');
  Check('f2 0f e6 ca', 'cvtpd2dq');
  Check('66 0f 2d ca', 'cvtpd2pi');
  Check('66 0f 2a ca', 'cvtpi2pd');
  Check('0f 2a ca', 'cvtpi2ps');
  Check('0f 2d ca', 'cvtps2pi');
end;

procedure TDisassemblerX8632DatabaseTests.PositiveGroup3;
begin
  Check('66 0f e6 ca', 'cvttpd2dq');
  Check('66 0f 2c ca', 'cvttpd2pi');
  Check('0f 2c ca', 'cvttps2pi');
  Check('66 0f 3a 17 c8 02', 'extractps');
  Check('66 0f 15 ca', 'unpckhpd');
  Check('66 0f 14 ca', 'unpcklpd');
  Check('0f 15 ca', 'unpckhps');
  Check('0f 14 ca', 'unpcklps');
  Check('64 66 0f e7 5c 88 20', 'movntdq');
  Check('64 66 0f 38 dc 4c 90 20', 'aesenc');
  Check('67 66 0f 38 dc 48 10', 'aesenc');
  Check('c5 e9 d0 cb', 'vaddsubpd');
  Check('c5 ef d0 cb', 'vaddsubps');
  Check('c4 e3 6d 4b cb 40', 'vblendvpd');
  Check('c4 e3 69 4a cb 40', 'vblendvps');
  Check('c4 e2 7d 1a 08', 'vbroadcastf128');
end;

procedure TDisassemblerX8632DatabaseTests.PositiveGroup4;
begin
  Check('c4 e2 7d 5a 4c 50 20', 'vbroadcasti128');
  Check('c4 e2 7d 19 ca', 'vbroadcastsd');
  Check('c4 e2 7d 18 ca', 'vbroadcastss');
  Check('c5 f9 2f ca', 'vcomisd');
  Check('c5 f8 2f ca', 'vcomiss');
  Check('c5 fe e6 ca', 'vcvtdq2pd');
  Check('c5 fc 5b ca', 'vcvtdq2ps');
  Check('c5 ff e6 ca', 'vcvtpd2dq');
  Check('c5 fd 5a ca', 'vcvtpd2ps');
  Check('c5 fd 5b ca', 'vcvtps2dq');
  Check('c5 fc 5a ca', 'vcvtps2pd');
  Check('c5 fb 2d c1', 'vcvtsd2si');
  Check('c5 eb 2a c8', 'vcvtsi2sd');
  Check('c5 ea 2a c8', 'vcvtsi2ss');
  Check('c5 fa 2d c2', 'vcvtss2si');
  Check('c5 fb 2c c2', 'vcvttsd2si');
end;

procedure TDisassemblerX8632DatabaseTests.PositiveGroup5;
begin
  Check('c5 fa 2c c2', 'vcvttss2si');
  Check('c4 e3 69 41 cb 12', 'vdppd');
  Check('c4 e3 6d 40 cb 12', 'vdpps');
  Check('c4 e3 7d 19 08 01', 'vextractf128');
  Check('c4 e3 7d 39 08 01', 'vextracti128');
  Check('c4 e3 79 17 c8 01', 'vextractps');
  Check('c4 e2 ed 96 cb', 'vfmaddsub132pd');
  Check('c4 e2 6d 97 cb', 'vfmsubadd132ps');
  Check('c5 ed 7c cb', 'vhaddpd');
  Check('c5 ef 7d cb', 'vhsubps');
  Check('c4 e3 6d 18 cb 01', 'vinsertf128');
  Check('c4 e3 6d 38 cb 01', 'vinserti128');
  Check('c4 e3 69 21 cb 01', 'vinsertps');
  Check('c5 ff f0 08', 'vlddqu');
  Check('c4 e2 6d 2d 08', 'vmaskmovpd');
  Check('c4 e2 6d 2c 08', 'vmaskmovps');
end;

procedure TDisassemblerX8632DatabaseTests.PositiveGroup6;
begin
  Check('c5 f9 6e c8', 'vmovd');
  Check('c5 ff 12 ca', 'vmovddup');
  Check('c5 e8 12 cb', 'vmovhlps');
  Check('c5 e9 16 08', 'vmovhpd');
  Check('c5 e8 16 cb', 'vmovlhps');
  Check('c5 e9 12 08', 'vmovlpd');
  Check('c5 e8 12 08', 'vmovlps');
  Check('c5 fd 50 c1', 'vmovmskpd');
  Check('c5 fc 50 c1', 'vmovmskps');
  Check('c5 fd e7 08', 'vmovntdq');
  Check('c4 e2 7d 2a 08', 'vmovntdqa');
  Check('c5 fa 7e ca', 'vmovq');
  Check('c5 eb 10 cb', 'vmovsd');
  Check('c5 ea 10 cb', 'vmovss');
  Check('c4 e2 6d 2b cb', 'vpackusdw');
  Check('c5 ed e0 cb', 'vpavgb');
end;

procedure TDisassemblerX8632DatabaseTests.PositiveGroup7;
begin
  Check('c5 ed e3 cb', 'vpavgw');
  Check('c4 e3 6d 02 cb 02', 'vpblendd');
  Check('c4 e3 6d 4c cb 40', 'vpblendvb');
  Check('c4 e3 6d 0e cb 02', 'vpblendw');
  Check('c4 e2 7d 59 ca', 'vpbroadcastq');
  Check('c4 e2 6d 29 cb', 'vpcmpeqq');
  Check('c4 e2 6d 37 cb', 'vpcmpgtq');
  Check('c4 e3 7d 05 ca 02', 'vpermilpd');
  Check('c4 e3 7d 04 ca 02', 'vpermilps');
  Check('c4 e3 fd 01 ca 1b', 'vpermpd');
  Check('c4 e3 fd 00 ca 1b', 'vpermq');
  Check('c4 e3 79 14 c8 01', 'vpextrb');
  Check('c4 e3 79 16 c8 01', 'vpextrd');
  Check('c5 f9 c5 c1 01', 'vpextrw');
  Check('c4 e2 6d 02 cb', 'vphaddd');
  Check('c4 e2 6d 03 cb', 'vphaddsw');
end;

procedure TDisassemblerX8632DatabaseTests.PositiveGroup8;
begin
  Check('c4 e2 6d 01 cb', 'vphaddw');
  Check('c4 e2 79 41 ca', 'vphminposuw');
  Check('c4 e2 6d 06 cb', 'vphsubd');
  Check('c4 e2 6d 07 cb', 'vphsubsw');
  Check('c4 e2 6d 05 cb', 'vphsubw');
  Check('c4 e3 69 20 c8 01', 'vpinsrb');
  Check('c4 e3 69 22 c8 01', 'vpinsrd');
  Check('c5 e9 c4 c8 01', 'vpinsrw');
  Check('c4 e2 6d 04 cb', 'vpmaddubsw');
  Check('c5 ed f5 cb', 'vpmaddwd');
  Check('c4 e2 6d 8c 08', 'vpmaskmovd');
  Check('c4 e2 6d 3c cb', 'vpmaxsb');
  Check('c4 e2 6d 3d cb', 'vpmaxsd');
  Check('c4 e2 6d 3f cb', 'vpmaxud');
  Check('c4 e2 6d 3e cb', 'vpmaxuw');
  Check('c4 e2 6d 38 cb', 'vpminsb');
end;

procedure TDisassemblerX8632DatabaseTests.PositiveGroup9;
begin
  Check('c4 e2 6d 39 cb', 'vpminsd');
  Check('c4 e2 6d 3b cb', 'vpminud');
  Check('c4 e2 6d 3a cb', 'vpminuw');
  Check('c5 fd d7 c1', 'vpmovmskb');
  Check('c4 e2 7d 21 ca', 'vpmovsxbd');
  Check('c4 e2 7d 23 ca', 'vpmovsxwd');
  Check('c4 e2 7d 31 ca', 'vpmovzxbd');
  Check('c4 e2 7d 33 ca', 'vpmovzxwd');
  Check('c4 e2 6d 28 cb', 'vpmuldq');
  Check('c4 e2 6d 0b cb', 'vpmulhrsw');
  Check('c5 ed e4 cb', 'vpmulhuw');
  Check('c5 ed e5 cb', 'vpmulhw');
  Check('c5 ed f6 cb', 'vpsadbw');
  Check('c4 e2 6d 08 cb', 'vpsignb');
  Check('c4 e2 6d 0a cb', 'vpsignd');
  Check('c4 e2 6d 09 cb', 'vpsignw');
end;

procedure TDisassemblerX8632DatabaseTests.PositiveGroup10;
begin
  Check('c5 f5 73 fa 04', 'vpslldq');
  Check('c4 e2 6d 47 cb', 'vpsllvd');
  Check('c4 e2 6d 46 cb', 'vpsravd');
  Check('c5 f5 73 da 04', 'vpsrldq');
  Check('c4 e2 6d 45 cb', 'vpsrlvd');
  Check('c4 e2 ed 45 cb', 'vpsrlvq');
  Check('c4 e2 61 92 0c 90', 'vgatherdps');
  Check('c4 e2 65 92 0c 90', 'vgatherdps');
  Check('c4 e2 e1 92 0c 90', 'vgatherdpd');
  Check('c4 e2 61 90 0c 90', 'vpgatherdd');
  Check('c4 e2 65 90 0c 90', 'vpgatherdd');
  Check('c4 e2 e1 90 0c 90', 'vpgatherdq');
  Check('c4 e2 61 91 0c 90', 'vpgatherqd');
end;

procedure TDisassemblerX8632DatabaseTests.NegativeGroup1;
begin
  CheckInvalid('66 0f 38 dc');
  CheckInvalid('66 0f 3a 17 c8');
  CheckInvalid('67 66 0f 38 dc 48');
  CheckInvalid('c4 e2 7d 19');
  CheckInvalid('c4 e2 ed 96');
  CheckInvalid('c4 e3 6d 4c cb');
  CheckInvalid('c4 e3 fd 01 ca');
  CheckInvalid('c4 e2 6d 01');
  CheckInvalid('c5 e9 c4 c8');
  CheckInvalid('c4 e2 6d 3e');
  CheckInvalid('c4 e2 7d 23');
  CheckInvalid('c5 f5 73 da');
  CheckInvalid('c4 e2 65 90 0c');
end;

procedure TDisassemblerX8632DatabaseTests.DatabaseMetadata;
var Info: TNativeAsmDisasmInstruction;
begin
  Assert.IsTrue(TNativeAsmDisassembler.DecodeOne(DecodeHex('66 0f 38 dc ca'), $400000, 0, Info, dm32));
  Assert.IsFalse(Info.IsData);
  Assert.IsTrue(Info.Database = ddbSimd);
  Assert.IsTrue(Info.FormIndex >= 0);
  Assert.IsTrue(Info.SourceSignature <> '');
  Assert.IsTrue(TNativeAsmDisassembler.DecodeOne(DecodeHex('0f 38 c9 ca'), $400000, 0, Info, dm32));
  Assert.IsFalse(Info.IsData);
  Assert.IsTrue(Info.Database = ddbSimd);
  Assert.IsTrue(Info.FormIndex >= 0);
  Assert.IsTrue(Info.SourceSignature <> '');
  Assert.IsTrue(TNativeAsmDisassembler.DecodeOne(DecodeHex('66 0f e7 08'), $400000, 0, Info, dm32));
  Assert.IsFalse(Info.IsData);
  Assert.IsTrue(Info.Database = ddbSimd);
  Assert.IsTrue(Info.FormIndex >= 0);
  Assert.IsTrue(Info.SourceSignature <> '');
  Assert.IsTrue(TNativeAsmDisassembler.DecodeOne(DecodeHex('c4 e3 69 4a cb 40'), $400000, 0, Info, dm32));
  Assert.IsFalse(Info.IsData);
  Assert.IsTrue(Info.Database = ddbAvx);
  Assert.IsTrue(Info.FormIndex >= 0);
  Assert.IsTrue(Info.SourceSignature <> '');
  Assert.IsTrue(TNativeAsmDisassembler.DecodeOne(DecodeHex('c4 e2 6d 2b cb'), $400000, 0, Info, dm32));
  Assert.IsFalse(Info.IsData);
  Assert.IsTrue(Info.Database = ddbAvx);
  Assert.IsTrue(Info.FormIndex >= 0);
  Assert.IsTrue(Info.SourceSignature <> '');
  Assert.IsTrue(TNativeAsmDisassembler.DecodeOne(DecodeHex('c4 e2 61 92 0c 90'), $400000, 0, Info, dm32));
  Assert.IsFalse(Info.IsData);
  Assert.IsTrue(Info.Database = ddbAvx);
  Assert.IsTrue(Info.FormIndex >= 0);
  Assert.IsTrue(Info.SourceSignature <> '');
end;

procedure TDisassemblerX8632DatabaseTests.MemoryAddressing;
begin
  CheckOperands('64 66 0f e7 5c 88 20', 'xmmword ptr fs:[eax+ecx*4+$20], xmm3');
  CheckOperands('64 66 0f 38 dc 4c 90 20', 'xmm1, xmmword ptr fs:[eax+edx*4+$20]');
  CheckOperands('67 66 0f 38 dc 48 10', 'xmm1, xmmword ptr [bx+si+$10]');
end;

initialization
  TDUnitX.RegisterTestFixture(TDisassemblerX8632DatabaseTests);
end.
