unit NativeAsm.Tests.Disassembler.X86_32_A2;

interface

uses
  System.SysUtils,
  DUnitX.TestFramework,
  NativeAsm.Disassembler;

type
  [TestFixture]
  TDisassemblerX8632A2Tests = class
  private
    procedure Check(const Hex, Mnemonic: string);
    procedure CheckInvalid(const Hex: string);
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
    [Test] procedure PositiveGroup11;
    [Test] procedure PositiveGroup12;
    [Test] procedure PositiveGroup13;
    [Test] procedure NegativeGroup1;
    [Test] procedure NegativeGroup2;
    [Test] procedure NegativeGroup3;
    [Test] procedure NegativeGroup4;
    [Test] procedure NegativeGroup5;
    [Test] procedure NegativeGroup6;
    [Test] procedure NegativeGroup7;
    [Test] procedure NegativeGroup8;
    [Test] procedure NegativeGroup9;
    [Test] procedure NegativeGroup10;
    [Test] procedure NegativeGroup11;
  end;

implementation

function DecodeHex(const Hex: string): TBytes;
var S: string; I: Integer;
begin
  S := StringReplace(Hex, ' ', '', [rfReplaceAll]);
  SetLength(Result, Length(S) div 2);
  for I := 0 to High(Result) do Result[I] := Byte(StrToInt('$' + Copy(S, I * 2 + 1, 2)));
end;

procedure TDisassemblerX8632A2Tests.Check(const Hex, Mnemonic: string);
var Info: TNativeAsmDisasmInstruction; Code: TBytes;
begin
  Code := DecodeHex(Hex);
  Assert.IsTrue(TNativeAsmDisassembler.DecodeOne(Code, $400000, 0, Info, dm32));
  Assert.IsFalse(Info.IsData);
  Assert.AreEqual(Mnemonic, Info.Mnemonic);
  Assert.AreEqual(Integer(Length(Code)), Info.Size);
end;

procedure TDisassemblerX8632A2Tests.CheckInvalid(const Hex: string);
var Info: TNativeAsmDisasmInstruction;
begin
  Assert.IsTrue(TNativeAsmDisassembler.DecodeOne(DecodeHex(Hex), $400000, 0, Info, dm32));
  Assert.IsTrue(Info.IsData);
  Assert.AreEqual(1, Info.Size);
end;

procedure TDisassemblerX8632A2Tests.PositiveGroup1;
begin
  Check('0f e0 ca', 'pavgb');
  Check('66 0f e0 ca', 'pavgb');
  Check('0f e3 ca', 'pavgw');
  Check('66 0f e3 ca', 'pavgw');
  Check('0f f5 ca', 'pmaddwd');
  Check('66 0f f5 ca', 'pmaddwd');
  Check('0f e5 ca', 'pmulhw');
  Check('66 0f e5 ca', 'pmulhw');
  Check('0f e4 ca', 'pmulhuw');
  Check('66 0f e4 ca', 'pmulhuw');
  Check('0f f6 ca', 'psadbw');
  Check('66 0f f6 ca', 'psadbw');
  Check('0f c4 c8 03', 'pinsrw');
  Check('66 0f c4 c8 03', 'pinsrw');
  Check('0f d7 c2', 'pmovmskb');
  Check('66 0f d7 c2', 'pmovmskb');
end;

procedure TDisassemblerX8632A2Tests.PositiveGroup2;
begin
  Check('66 0f f7 ca', 'maskmovdqu');
  Check('f2 0f 2d c1', 'cvtsd2si');
  Check('f3 0f 2d c1', 'cvtss2si');
  Check('f2 0f 2c c1', 'cvttsd2si');
  Check('f3 0f 2c c1', 'cvttss2si');
  Check('f2 0f 2a c8', 'cvtsi2sd');
  Check('f3 0f 2a c8', 'cvtsi2ss');
  Check('66 0f 78 c1 05 07', 'extrq');
  Check('f2 0f 78 ca 01 02', 'insertq');
  Check('c4 e2 79 17 ca', 'vptest');
  Check('c4 e2 7d 17 ca', 'vptest');
  Check('c4 e2 79 0e ca', 'vtestps');
  Check('c4 e2 7d 0e ca', 'vtestps');
  Check('c4 e2 79 0f ca', 'vtestpd');
  Check('c4 e2 7d 0f ca', 'vtestpd');
  Check('c5 f8 ae 10', 'vldmxcsr');
end;

procedure TDisassemblerX8632A2Tests.PositiveGroup3;
begin
  Check('c5 f8 ae 18', 'vstmxcsr');
  Check('c4 e2 e9 47 cb', 'vpsllvq');
  Check('c4 e2 ed 47 cb', 'vpsllvq');
  Check('c5 e9 15 cb', 'vunpckhpd');
  Check('c5 ed 15 cb', 'vunpckhpd');
  Check('c5 e8 15 cb', 'vunpckhps');
  Check('c5 ec 15 cb', 'vunpckhps');
  Check('c5 e9 14 cb', 'vunpcklpd');
  Check('c5 ed 14 cb', 'vunpcklpd');
  Check('c5 e8 14 cb', 'vunpcklps');
  Check('c5 ec 14 cb', 'vunpcklps');
  Check('c5 f9 2e ca', 'vucomisd');
  Check('c5 f8 2e ca', 'vucomiss');
  Check('c5 fa 16 ca', 'vmovshdup');
  Check('c5 fe 16 ca', 'vmovshdup');
  Check('c5 fa 12 ca', 'vmovsldup');
end;

procedure TDisassemblerX8632A2Tests.PositiveGroup4;
begin
  Check('c5 fe 12 ca', 'vmovsldup');
  Check('c4 e3 69 42 cb 01', 'vmpsadbw');
  Check('c4 e3 6d 42 cb 01', 'vmpsadbw');
  Check('c4 e2 79 1c ca', 'vpabsb');
  Check('c4 e2 7d 1c ca', 'vpabsb');
  Check('c4 e2 79 1d ca', 'vpabsw');
  Check('c4 e2 7d 1d ca', 'vpabsw');
  Check('c4 e2 79 1e ca', 'vpabsd');
  Check('c4 e2 7d 1e ca', 'vpabsd');
  Check('c4 e3 79 61 ca 01', 'vpcmpestri');
  Check('c4 e3 79 60 ca 01', 'vpcmpestrm');
  Check('c4 e3 79 63 ca 01', 'vpcmpistri');
  Check('c4 e3 79 62 ca 01', 'vpcmpistrm');
  Check('c4 e2 79 20 ca', 'vpmovsxbw');
  Check('c4 e2 79 22 ca', 'vpmovsxbq');
  Check('c4 e2 79 21 ca', 'vpmovsxbd');
end;

procedure TDisassemblerX8632A2Tests.PositiveGroup5;
begin
  Check('c4 e2 79 23 ca', 'vpmovsxwd');
  Check('c4 e2 79 24 ca', 'vpmovsxwq');
  Check('c4 e2 79 25 ca', 'vpmovsxdq');
  Check('c4 e2 79 30 ca', 'vpmovzxbw');
  Check('c4 e2 79 32 ca', 'vpmovzxbq');
  Check('c4 e2 79 31 ca', 'vpmovzxbd');
  Check('c4 e2 79 33 ca', 'vpmovzxwd');
  Check('c4 e2 79 34 ca', 'vpmovzxwq');
  Check('c4 e2 79 35 ca', 'vpmovzxdq');
  Check('c4 e2 69 96 cb', 'vfmaddsub132ps');
  Check('c4 e2 6d a6 cb', 'vfmaddsub213ps');
  Check('c4 e2 6d b6 cb', 'vfmaddsub231ps');
  Check('c4 e2 ed a6 cb', 'vfmaddsub213pd');
  Check('c4 e2 ed b6 cb', 'vfmaddsub231pd');
  Check('c4 e2 e9 97 cb', 'vfmsubadd132pd');
  Check('c4 e2 ed a7 cb', 'vfmsubadd213pd');
end;

procedure TDisassemblerX8632A2Tests.PositiveGroup6;
begin
  Check('c4 e2 ed b7 cb', 'vfmsubadd231pd');
  Check('c4 e2 6d a7 cb', 'vfmsubadd213ps');
  Check('c4 e2 6d b7 cb', 'vfmsubadd231ps');
  Check('c5 eb 5a cb', 'vcvtsd2ss');
  Check('c5 ea 5a cb', 'vcvtss2sd');
  Check('c5 fd e6 ca', 'vcvttpd2dq');
  Check('c5 fe 5b ca', 'vcvttps2dq');
  Check('c5 eb 7c cb', 'vhaddps');
  Check('c5 ef 7c cb', 'vhaddps');
  Check('c5 e9 7d cb', 'vhsubpd');
  Check('c5 ed 7d cb', 'vhsubpd');
  Check('c5 e8 16 08', 'vmovhps');
  Check('64 c5 f8 ae 54 88 20', 'vldmxcsr');
  Check('67 c5 f8 ae 58 10', 'vstmxcsr');
  Check('c4 e2 e1 91 0c d0', 'vpgatherqq');
  Check('c4 e2 e1 93 0c d0', 'vgatherqpd');
end;

procedure TDisassemblerX8632A2Tests.PositiveGroup7;
begin
  Check('66 0f ae 38', 'clflushopt');
  Check('66 0f ae 30', 'clwb');
  Check('0f 44 c3', 'cmove');
  Check('0f 45 c3', 'cmovne');
  Check('0f 96 c0', 'setbe');
  Check('0f 90 c0', 'seto');
  Check('66 0f e0 4c 88 20', 'pavgb');
  Check('66 0f e3 4c 88 20', 'pavgw');
  Check('66 0f f5 4c 88 20', 'pmaddwd');
  Check('66 0f e5 4c 88 20', 'pmulhw');
  Check('66 0f e4 4c 88 20', 'pmulhuw');
  Check('66 0f f6 4c 88 20', 'psadbw');
  Check('c4 e2 79 17 4c 88 20', 'vptest');
  Check('c4 e2 7d 17 4c 53 10', 'vptest');
  Check('c4 e2 79 0e 4c 88 20', 'vtestps');
  Check('c4 e2 7d 0e 4c 53 10', 'vtestps');
end;

procedure TDisassemblerX8632A2Tests.PositiveGroup8;
begin
  Check('c4 e2 79 0f 4c 88 20', 'vtestpd');
  Check('c4 e2 7d 0f 4c 53 10', 'vtestpd');
  Check('c5 fa 16 4c 88 20', 'vmovshdup');
  Check('c5 fe 16 4c 53 10', 'vmovshdup');
  Check('c5 fa 12 4c 88 20', 'vmovsldup');
  Check('c5 fe 12 4c 53 10', 'vmovsldup');
  Check('c4 e2 79 1c 4c 88 20', 'vpabsb');
  Check('c4 e2 7d 1c 4c 53 10', 'vpabsb');
  Check('c4 e2 79 1d 4c 88 20', 'vpabsw');
  Check('c4 e2 7d 1d 4c 53 10', 'vpabsw');
  Check('c4 e2 79 1e 4c 88 20', 'vpabsd');
  Check('c4 e2 7d 1e 4c 53 10', 'vpabsd');
  Check('c4 e3 79 61 4c 88 20 01', 'vpcmpestri');
  Check('c4 e3 79 60 4c 88 20 01', 'vpcmpestrm');
  Check('c4 e3 79 63 4c 88 20 01', 'vpcmpistri');
  Check('c4 e3 79 62 4c 88 20 01', 'vpcmpistrm');
end;

procedure TDisassemblerX8632A2Tests.PositiveGroup9;
begin
  Check('c5 fd e6 4c 53 10', 'vcvttpd2dq');
  Check('c5 fe 5b 4c 53 10', 'vcvttps2dq');
  Check('66 0f e0 c3', 'pavgb');
  Check('66 0f e3 c3', 'pavgw');
  Check('66 0f f5 c3', 'pmaddwd');
  Check('66 0f e5 c3', 'pmulhw');
  Check('66 0f e4 c3', 'pmulhuw');
  Check('66 0f f6 c3', 'psadbw');
  Check('66 0f d7 c3', 'pmovmskb');
  Check('66 0f f7 c3', 'maskmovdqu');
  Check('f2 0f 78 c3 01 02', 'insertq');
  Check('c4 e2 79 17 c3', 'vptest');
  Check('c4 e2 7d 17 c3', 'vptest');
  Check('c4 e2 79 0e c3', 'vtestps');
  Check('c4 e2 7d 0e c3', 'vtestps');
  Check('c4 e2 79 0f c3', 'vtestpd');
end;

procedure TDisassemblerX8632A2Tests.PositiveGroup10;
begin
  Check('c4 e2 7d 0f c3', 'vtestpd');
  Check('c4 e2 e1 47 c3', 'vpsllvq');
  Check('c4 e2 e5 47 c3', 'vpsllvq');
  Check('c5 e1 15 c3', 'vunpckhpd');
  Check('c5 e5 15 c3', 'vunpckhpd');
  Check('c5 e0 15 c3', 'vunpckhps');
  Check('c5 e4 15 c3', 'vunpckhps');
  Check('c5 e1 14 c3', 'vunpcklpd');
  Check('c5 e5 14 c3', 'vunpcklpd');
  Check('c5 e0 14 c3', 'vunpcklps');
  Check('c5 e4 14 c3', 'vunpcklps');
  Check('c5 f9 2e c3', 'vucomisd');
  Check('c5 f8 2e c3', 'vucomiss');
  Check('c5 fa 16 c3', 'vmovshdup');
  Check('c5 fe 16 c3', 'vmovshdup');
  Check('c5 fa 12 c3', 'vmovsldup');
end;

procedure TDisassemblerX8632A2Tests.PositiveGroup11;
begin
  Check('c5 fe 12 c3', 'vmovsldup');
  Check('c4 e3 61 42 c3 01', 'vmpsadbw');
  Check('c4 e3 65 42 c3 01', 'vmpsadbw');
  Check('c4 e2 79 1c c3', 'vpabsb');
  Check('c4 e2 7d 1c c3', 'vpabsb');
  Check('c4 e2 79 1d c3', 'vpabsw');
  Check('c4 e2 7d 1d c3', 'vpabsw');
  Check('c4 e2 79 1e c3', 'vpabsd');
  Check('c4 e2 7d 1e c3', 'vpabsd');
  Check('c4 e3 79 61 c3 01', 'vpcmpestri');
  Check('c4 e3 79 60 c3 01', 'vpcmpestrm');
  Check('c4 e3 79 63 c3 01', 'vpcmpistri');
  Check('c4 e3 79 62 c3 01', 'vpcmpistrm');
  Check('c4 e2 79 20 c3', 'vpmovsxbw');
  Check('c4 e2 79 22 c3', 'vpmovsxbq');
  Check('c4 e2 79 21 c3', 'vpmovsxbd');
end;

procedure TDisassemblerX8632A2Tests.PositiveGroup12;
begin
  Check('c4 e2 79 23 c3', 'vpmovsxwd');
  Check('c4 e2 79 24 c3', 'vpmovsxwq');
  Check('c4 e2 79 25 c3', 'vpmovsxdq');
  Check('c4 e2 79 30 c3', 'vpmovzxbw');
  Check('c4 e2 79 32 c3', 'vpmovzxbq');
  Check('c4 e2 79 31 c3', 'vpmovzxbd');
  Check('c4 e2 79 33 c3', 'vpmovzxwd');
  Check('c4 e2 79 34 c3', 'vpmovzxwq');
  Check('c4 e2 79 35 c3', 'vpmovzxdq');
  Check('c4 e2 61 96 c3', 'vfmaddsub132ps');
  Check('c4 e2 65 a6 c3', 'vfmaddsub213ps');
  Check('c4 e2 65 b6 c3', 'vfmaddsub231ps');
  Check('c4 e2 e5 a6 c3', 'vfmaddsub213pd');
  Check('c4 e2 e5 b6 c3', 'vfmaddsub231pd');
  Check('c4 e2 e1 97 c3', 'vfmsubadd132pd');
  Check('c4 e2 e5 a7 c3', 'vfmsubadd213pd');
end;

procedure TDisassemblerX8632A2Tests.PositiveGroup13;
begin
  Check('c4 e2 e5 b7 c3', 'vfmsubadd231pd');
  Check('c4 e2 65 a7 c3', 'vfmsubadd213ps');
  Check('c4 e2 65 b7 c3', 'vfmsubadd231ps');
  Check('c5 e3 5a c3', 'vcvtsd2ss');
  Check('c5 e2 5a c3', 'vcvtss2sd');
  Check('c5 fd e6 c3', 'vcvttpd2dq');
  Check('c5 fe 5b c3', 'vcvttps2dq');
  Check('c5 e3 7c c3', 'vhaddps');
  Check('c5 e7 7c c3', 'vhaddps');
  Check('c5 e1 7d c3', 'vhsubpd');
  Check('c5 e5 7d c3', 'vhsubpd');
  Check('c5 e0 16 00', 'vmovhps');
  Check('c4 e2 e1 91 04 d8', 'vpgatherqq');
  Check('c4 e2 e1 93 04 d8', 'vgatherqpd');
end;

procedure TDisassemblerX8632A2Tests.NegativeGroup1;
begin
  CheckInvalid('0f e0');
  CheckInvalid('66 0f e0');
  CheckInvalid('0f e3');
  CheckInvalid('66 0f e3');
  CheckInvalid('0f f5');
  CheckInvalid('66 0f f5');
  CheckInvalid('0f e5');
  CheckInvalid('66 0f e5');
  CheckInvalid('0f e4');
  CheckInvalid('66 0f e4');
  CheckInvalid('0f f6');
  CheckInvalid('66 0f f6');
  CheckInvalid('0f c4 c8');
  CheckInvalid('66 0f c4 c8');
  CheckInvalid('0f d7');
  CheckInvalid('66 0f d7');
end;

procedure TDisassemblerX8632A2Tests.NegativeGroup2;
begin
  CheckInvalid('66 0f f7');
  CheckInvalid('f2 0f 2d');
  CheckInvalid('f3 0f 2d');
  CheckInvalid('f2 0f 2c');
  CheckInvalid('f3 0f 2c');
  CheckInvalid('f2 0f 2a');
  CheckInvalid('f3 0f 2a');
  CheckInvalid('66 0f 78 c1 05');
  CheckInvalid('f2 0f 78 ca 01');
  CheckInvalid('c4 e2 79 17');
  CheckInvalid('c4 e2 7d 17');
  CheckInvalid('c4 e2 79 0e');
  CheckInvalid('c4 e2 7d 0e');
  CheckInvalid('c4 e2 79 0f');
  CheckInvalid('c4 e2 7d 0f');
  CheckInvalid('c5 f8 ae');
end;

procedure TDisassemblerX8632A2Tests.NegativeGroup3;
begin
  CheckInvalid('c4 e2 e9 47');
  CheckInvalid('c4 e2 ed 47');
  CheckInvalid('c5 e9 15');
  CheckInvalid('c5 ed 15');
  CheckInvalid('c5 e8 15');
  CheckInvalid('c5 ec 15');
  CheckInvalid('c5 e9 14');
  CheckInvalid('c5 ed 14');
  CheckInvalid('c5 e8 14');
  CheckInvalid('c5 ec 14');
  CheckInvalid('c5 f9 2e');
  CheckInvalid('c5 f8 2e');
  CheckInvalid('c5 fa 16');
  CheckInvalid('c5 fe 16');
  CheckInvalid('c5 fa 12');
  CheckInvalid('c5 fe 12');
end;

procedure TDisassemblerX8632A2Tests.NegativeGroup4;
begin
  CheckInvalid('c4 e3 69 42 cb');
  CheckInvalid('c4 e3 6d 42 cb');
  CheckInvalid('c4 e2 79 1c');
  CheckInvalid('c4 e2 7d 1c');
  CheckInvalid('c4 e2 79 1d');
  CheckInvalid('c4 e2 7d 1d');
  CheckInvalid('c4 e2 79 1e');
  CheckInvalid('c4 e2 7d 1e');
  CheckInvalid('c4 e3 79 61 ca');
  CheckInvalid('c4 e3 79 60 ca');
  CheckInvalid('c4 e3 79 63 ca');
  CheckInvalid('c4 e3 79 62 ca');
  CheckInvalid('c4 e2 79 20');
  CheckInvalid('c4 e2 79 22');
  CheckInvalid('c4 e2 79 21');
  CheckInvalid('c4 e2 79 23');
end;

procedure TDisassemblerX8632A2Tests.NegativeGroup5;
begin
  CheckInvalid('c4 e2 79 24');
  CheckInvalid('c4 e2 79 25');
  CheckInvalid('c4 e2 79 30');
  CheckInvalid('c4 e2 79 32');
  CheckInvalid('c4 e2 79 31');
  CheckInvalid('c4 e2 79 33');
  CheckInvalid('c4 e2 79 34');
  CheckInvalid('c4 e2 79 35');
  CheckInvalid('c4 e2 69 96');
  CheckInvalid('c4 e2 6d a6');
  CheckInvalid('c4 e2 6d b6');
  CheckInvalid('c4 e2 ed a6');
  CheckInvalid('c4 e2 ed b6');
  CheckInvalid('c4 e2 e9 97');
  CheckInvalid('c4 e2 ed a7');
  CheckInvalid('c4 e2 ed b7');
end;

procedure TDisassemblerX8632A2Tests.NegativeGroup6;
begin
  CheckInvalid('c4 e2 6d a7');
  CheckInvalid('c4 e2 6d b7');
  CheckInvalid('c5 eb 5a');
  CheckInvalid('c5 ea 5a');
  CheckInvalid('c5 fd e6');
  CheckInvalid('c5 fe 5b');
  CheckInvalid('c5 eb 7c');
  CheckInvalid('c5 ef 7c');
  CheckInvalid('c5 e9 7d');
  CheckInvalid('c5 ed 7d');
  CheckInvalid('c5 e8 16');
  CheckInvalid('64 c5 f8 ae 54 88');
  CheckInvalid('67 c5 f8 ae 58');
  CheckInvalid('c4 e2 e1 91 0c');
  CheckInvalid('c4 e2 e1 93 0c');
  CheckInvalid('66 0f ae');
end;

procedure TDisassemblerX8632A2Tests.NegativeGroup7;
begin
  CheckInvalid('0f 44');
  CheckInvalid('0f 45');
  CheckInvalid('0f 96');
  CheckInvalid('0f 90');
  CheckInvalid('66 0f e0 4c 88');
  CheckInvalid('66 0f e3 4c 88');
  CheckInvalid('66 0f f5 4c 88');
  CheckInvalid('66 0f e5 4c 88');
  CheckInvalid('66 0f e4 4c 88');
  CheckInvalid('66 0f f6 4c 88');
  CheckInvalid('c4 e2 79 17 4c 88');
  CheckInvalid('c4 e2 7d 17 4c 53');
  CheckInvalid('c4 e2 79 0e 4c 88');
  CheckInvalid('c4 e2 7d 0e 4c 53');
  CheckInvalid('c4 e2 79 0f 4c 88');
  CheckInvalid('c4 e2 7d 0f 4c 53');
end;

procedure TDisassemblerX8632A2Tests.NegativeGroup8;
begin
  CheckInvalid('c5 fa 16 4c 88');
  CheckInvalid('c5 fe 16 4c 53');
  CheckInvalid('c5 fa 12 4c 88');
  CheckInvalid('c5 fe 12 4c 53');
  CheckInvalid('c4 e2 79 1c 4c 88');
  CheckInvalid('c4 e2 7d 1c 4c 53');
  CheckInvalid('c4 e2 79 1d 4c 88');
  CheckInvalid('c4 e2 7d 1d 4c 53');
  CheckInvalid('c4 e2 79 1e 4c 88');
  CheckInvalid('c4 e2 7d 1e 4c 53');
  CheckInvalid('c4 e3 79 61 4c 88 20');
  CheckInvalid('c4 e3 79 60 4c 88 20');
  CheckInvalid('c4 e3 79 63 4c 88 20');
  CheckInvalid('c4 e3 79 62 4c 88 20');
  CheckInvalid('c5 fd e6 4c 53');
  CheckInvalid('c5 fe 5b 4c 53');
end;

procedure TDisassemblerX8632A2Tests.NegativeGroup9;
begin
  CheckInvalid('f2 0f 78 c3 01');
  CheckInvalid('c4 e2 e1 47');
  CheckInvalid('c4 e2 e5 47');
  CheckInvalid('c5 e1 15');
  CheckInvalid('c5 e5 15');
  CheckInvalid('c5 e0 15');
  CheckInvalid('c5 e4 15');
  CheckInvalid('c5 e1 14');
  CheckInvalid('c5 e5 14');
  CheckInvalid('c5 e0 14');
  CheckInvalid('c5 e4 14');
  CheckInvalid('c4 e3 61 42 c3');
  CheckInvalid('c4 e3 65 42 c3');
  CheckInvalid('c4 e3 79 61 c3');
  CheckInvalid('c4 e3 79 60 c3');
  CheckInvalid('c4 e3 79 63 c3');
end;

procedure TDisassemblerX8632A2Tests.NegativeGroup10;
begin
  CheckInvalid('c4 e3 79 62 c3');
  CheckInvalid('c4 e2 61 96');
  CheckInvalid('c4 e2 65 a6');
  CheckInvalid('c4 e2 65 b6');
  CheckInvalid('c4 e2 e5 a6');
  CheckInvalid('c4 e2 e5 b6');
  CheckInvalid('c4 e2 e1 97');
  CheckInvalid('c4 e2 e5 a7');
  CheckInvalid('c4 e2 e5 b7');
  CheckInvalid('c4 e2 65 a7');
  CheckInvalid('c4 e2 65 b7');
  CheckInvalid('c5 e3 5a');
  CheckInvalid('c5 e2 5a');
  CheckInvalid('c5 e3 7c');
  CheckInvalid('c5 e7 7c');
  CheckInvalid('c5 e1 7d');
end;

procedure TDisassemblerX8632A2Tests.NegativeGroup11;
begin
  CheckInvalid('c5 e5 7d');
  CheckInvalid('c5 e0 16');
  CheckInvalid('c4 e2 e1 91 04');
  CheckInvalid('c4 e2 e1 93 04');
end;

initialization
  TDUnitX.RegisterTestFixture(TDisassemblerX8632A2Tests);
end.
