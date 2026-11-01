unit NativeAsm.Tests.Disassembler.Isa;

interface

uses
  System.SysUtils,
  DUnitX.TestFramework,
  NativeAsm.Disassembler;

type
  [TestFixture]
  TDisassemblerIsaTests = class
  private
    procedure Check(const Hex, Mnemonic: string; Database: TNativeAsmDisasmDatabase; Size: Integer);
    procedure CheckInvalid(const Hex: string);
  public
    [Test] procedure SystemAndPrivilege;
    [Test] procedure RandomAndCache;
    [Test] procedure LegacyShaAes;
    [Test] procedure LegacyMovbeCrcAdx;
    [Test] procedure AmxTileAndDot;
    [Test] procedure VexCryptography;
    [Test] procedure HighRegisterVariants1;
    [Test] procedure HighRegisterVariants2;
    [Test] procedure HighRegisterVariants3;
    [Test] procedure HighRegisterVariants4;
    [Test] procedure HighRegisterVariants5;
    [Test] procedure HighRegisterVariants6;
    [Test] procedure HighRegisterVariants7;
    [Test] procedure RejectInvalidMemoryAndRegisterModes;
    [Test] procedure RejectInvalidPrefixesAndReservedBits;
    [Test] procedure RejectTruncatedEncodings;
    [Test] procedure MixedStreamAndFormMetadata;
  end;

implementation

function ParseHex(const Hex: string): TBytes;
var I, Count: Integer; S: string;
begin
  S := StringReplace(Trim(Hex), ' ', '', [rfReplaceAll]);
  Assert.IsTrue((Length(S) > 0) and ((Length(S) and 1) = 0));
  Count := Length(S) div 2;
  SetLength(Result, Count);
  for I := 0 to Count - 1 do Result[I] := Byte(StrToInt('$' + Copy(S, I * 2 + 1, 2)));
end;

procedure TDisassemblerIsaTests.Check(const Hex, Mnemonic: string; Database: TNativeAsmDisasmDatabase; Size: Integer);
var Code: TBytes; Info: TNativeAsmDisasmInstruction; I: Integer;
begin
  Code := ParseHex(Hex);
  Assert.AreEqual(Size, Integer(Length(Code)));
  Assert.IsTrue(TNativeAsmDisassembler.DecodeOne(Code, $10000000, 0, Info));
  Assert.IsFalse(Info.IsData);
  Assert.AreEqual(Size, Info.Size);
  Assert.AreEqual(Mnemonic, Info.Mnemonic);
  Assert.IsTrue(Info.Database = Database);
  Assert.AreEqual(Size, Integer(Length(Info.Bytes)));
  Assert.AreEqual($10000000, Integer(Info.Address));
  Assert.AreEqual(0, Info.Offset);
  for I := 0 to Size - 1 do Assert.AreEqual(Integer(Code[I]), Integer(Info.Bytes[I]));
  if Database = ddbDecodeOnly then
  begin
    Assert.AreEqual(-1, Info.FormIndex);
    Assert.AreEqual('decode-only', Info.SourceEncoding);
    Assert.IsFalse(Info.HasNativeMetadata);
    Assert.IsTrue(Info.Extension <> '');
  end
  else Assert.IsTrue(Info.FormIndex >= 0);
end;

procedure TDisassemblerIsaTests.CheckInvalid(const Hex: string);
var Code: TBytes; Info: TNativeAsmDisasmInstruction;
begin
  Code := ParseHex(Hex);
  Assert.IsTrue(TNativeAsmDisassembler.DecodeOne(Code, $10000000, 0, Info));
  Assert.IsTrue(Info.IsData);
  Assert.AreEqual(1, Info.Size);
  Assert.AreEqual(-1, Info.FormIndex);
  Assert.AreEqual('db', Info.Mnemonic);
  Assert.IsTrue(Info.Database = ddbData);
  Assert.IsFalse(Info.HasTarget);
end;

procedure TDisassemblerIsaTests.SystemAndPrivilege;
begin
  Check('0f 01 c1', 'vmcall', ddbDecodeOnly, 3);
  Check('0f 01 c2', 'vmlaunch', ddbDecodeOnly, 3);
  Check('0f 01 c3', 'vmresume', ddbDecodeOnly, 3);
  Check('0f 01 c4', 'vmxoff', ddbDecodeOnly, 3);
  Check('0f 01 c8', 'monitor', ddbDecodeOnly, 3);
  Check('0f 01 c9', 'mwait', ddbDecodeOnly, 3);
  Check('0f 01 ca', 'clac', ddbDecodeOnly, 3);
  Check('0f 01 cb', 'stac', ddbDecodeOnly, 3);
  Check('0f 01 d0', 'xgetbv', ddbCore, 3);
  Check('0f 01 d1', 'xsetbv', ddbDecodeOnly, 3);
  Check('0f 01 d5', 'xend', ddbDecodeOnly, 3);
  Check('0f 01 d6', 'xtest', ddbDecodeOnly, 3);
  Check('0f 01 e8', 'serialize', ddbCore, 3);
  Check('0f 01 ee', 'rdpkru', ddbCore, 3);
  Check('0f 01 ef', 'wrpkru', ddbCore, 3);
  Check('0f 01 f8', 'swapgs', ddbDecodeOnly, 3);
  Check('0f 01 f9', 'rdtscp', ddbCore, 3);
  Check('0f 01 fc', 'clzero', ddbDecodeOnly, 3);
  Check('0f 37', 'getsec', ddbDecodeOnly, 2);
  Check('f3 0f 09', 'wbnoinvd', ddbDecodeOnly, 3);
end;

procedure TDisassemblerIsaTests.RandomAndCache;
begin
  Check('66 0f c7 f0', 'rdrand', ddbCore, 4);
  Check('0f c7 f0', 'rdrand', ddbCore, 3);
  Check('49 0f c7 f1', 'rdrand', ddbCore, 4);
  Check('0f c7 f8', 'rdseed', ddbCore, 3);
  Check('49 0f c7 fa', 'rdseed', ddbCore, 4);
  Check('f3 0f c7 f8', 'rdpid', ddbCore, 4);
  Check('f3 41 0f c7 fc', 'rdpid', ddbCore, 5);
  Check('f3 0f ae c0', 'rdfsbase', ddbCore, 4);
  Check('f3 49 0f ae c0', 'rdfsbase', ddbCore, 5);
  Check('f3 49 0f ae c9', 'rdgsbase', ddbCore, 5);
  Check('f3 0f ae d2', 'wrfsbase', ddbCore, 4);
  Check('f3 49 0f ae da', 'wrgsbase', ddbCore, 5);
  Check('0f ae 38', 'clflush', ddbCore, 3);
  Check('66 43 0f ae 7c 8c 20', 'clflushopt', ddbCore, 7);
  Check('66 41 0f ae 77 20', 'clwb', ddbCore, 6);
  Check('0f ae 00', 'fxsave', ddbCore, 3);
  Check('41 0f ae 0a', 'fxrstor', ddbCore, 4);
  Check('0f ae 13', 'ldmxcsr', ddbSIMD, 3);
  Check('0f ae 5b 20', 'stmxcsr', ddbSIMD, 4);
  Check('0f ae 20', 'xsave', ddbCore, 3);
  Check('0f ae 2a', 'xrstor', ddbCore, 3);
  Check('0f ae 33', 'xsaveopt', ddbCore, 3);
  Check('41 0f c7 22', 'xsavec', ddbCore, 4);
  Check('41 0f c7 2b', 'xsaves', ddbCore, 4);
  Check('0f c7 18', 'xrstors', ddbCore, 3);
end;

procedure TDisassemblerIsaTests.LegacyShaAes;
begin
  Check('0f 38 c8 ca', 'sha1nexte', ddbSIMD, 4);
  Check('0f 38 c9 ca', 'sha1msg1', ddbSIMD, 4);
  Check('0f 38 ca ca', 'sha1msg2', ddbSIMD, 4);
  Check('0f 38 cb ca', 'sha256rnds2', ddbSIMD, 4);
  Check('0f 38 cc ca', 'sha256msg1', ddbSIMD, 4);
  Check('0f 38 cd ca', 'sha256msg2', ddbSIMD, 4);
  Check('0f 3a cc ca 04', 'sha1rnds4', ddbSIMD, 5);
  Check('66 0f 38 db ca', 'aesimc', ddbSIMD, 5);
  Check('66 0f 38 dc ca', 'aesenc', ddbSIMD, 5);
  Check('66 0f 38 dd ca', 'aesenclast', ddbSIMD, 5);
  Check('66 0f 38 de ca', 'aesdec', ddbSIMD, 5);
  Check('66 0f 38 df ca', 'aesdeclast', ddbSIMD, 5);
  Check('66 0f 3a df ca 37', 'aeskeygenassist', ddbSIMD, 6);
  Check('66 0f 3a 44 ca 11', 'pclmulqdq', ddbSIMD, 6);
  Check('66 0f 38 cf ca', 'gf2p8mulb', ddbDecodeOnly, 5);
  Check('66 0f 3a ce ca 42', 'gf2p8affineqb', ddbDecodeOnly, 6);
  Check('66 0f 3a cf ca 32', 'gf2p8affineinvqb', ddbDecodeOnly, 6);
end;

procedure TDisassemblerIsaTests.LegacyMovbeCrcAdx;
begin
  Check('41 0f 38 f0 42 40', 'movbe', ddbDecodeOnly, 6);
  Check('4d 0f 38 f0 01', 'movbe', ddbDecodeOnly, 5);
  Check('41 0f 38 f1 02', 'movbe', ddbDecodeOnly, 5);
  Check('4d 0f 38 f1 45 20', 'movbe', ddbDecodeOnly, 6);
  Check('f2 0f 38 f0 00', 'crc32', ddbSIMD, 5);
  Check('f2 4d 0f 38 f0 01', 'crc32', ddbSIMD, 6);
  Check('66 f2 41 0f 38 f1 00', 'crc32', ddbSIMD, 7);
  Check('f2 41 0f 38 f1 00', 'crc32', ddbSIMD, 6);
  Check('f2 4d 0f 38 f1 01', 'crc32', ddbSIMD, 6);
  Check('66 0f 38 f6 c1', 'adcx', ddbDecodeOnly, 5);
  Check('66 4d 0f 38 f6 c1', 'adcx', ddbDecodeOnly, 6);
  Check('f3 0f 38 f6 c1', 'adox', ddbDecodeOnly, 5);
  Check('f3 4d 0f 38 f6 c1', 'adox', ddbDecodeOnly, 6);
  Check('66 45 0f 38 dc 67 40', 'aesenc', ddbSIMD, 7);
  Check('45 0f 38 c9 54 24 40', 'sha1msg1', ddbSIMD, 7);
  Check('66 42 0f 38 cf 5c 53 20', 'gf2p8mulb', ddbDecodeOnly, 8);
end;

procedure TDisassemblerIsaTests.AmxTileAndDot;
begin
  Check('c4 e2 78 49 00', 'ldtilecfg', ddbDecodeOnly, 5);
  Check('c4 e2 79 49 03', 'sttilecfg', ddbDecodeOnly, 5);
  Check('c4 e2 7b 49 c8', 'tilezero', ddbDecodeOnly, 5);
  Check('c4 e2 78 49 c0', 'tilerelease', ddbDecodeOnly, 5);
  Check('c4 e2 7b 4b 0c 08', 'tileloadd', ddbDecodeOnly, 6);
  Check('c4 82 79 4b 54 08 20', 'tileloaddt1', ddbDecodeOnly, 7);
  Check('c4 82 7a 4b 1c 1a', 'tilestored', ddbDecodeOnly, 6);
  Check('c4 e2 62 5c ca', 'tdpbf16ps', ddbDecodeOnly, 5);
  Check('c4 e2 63 5e ca', 'tdpbssd', ddbDecodeOnly, 5);
  Check('c4 e2 62 5e ca', 'tdpbsud', ddbDecodeOnly, 5);
  Check('c4 e2 61 5e ca', 'tdpbusd', ddbDecodeOnly, 5);
  Check('c4 e2 60 5e ca', 'tdpbuud', ddbDecodeOnly, 5);
end;

procedure TDisassemblerIsaTests.VexCryptography;
begin
  Check('c4 e2 79 db ca', 'vaesimc', ddbDecodeOnly, 5);
  Check('c4 e2 69 dc cb', 'vaesenc', ddbDecodeOnly, 5);
  Check('c4 e2 6d dd cb', 'vaesenclast', ddbDecodeOnly, 5);
  Check('c4 e2 69 de cb', 'vaesdec', ddbDecodeOnly, 5);
  Check('c4 e2 6d df cb', 'vaesdeclast', ddbDecodeOnly, 5);
  Check('c4 e3 79 df ca 20', 'vaeskeygenassist', ddbDecodeOnly, 6);
  Check('c4 e3 69 44 cb 11', 'vpclmulqdq', ddbDecodeOnly, 6);
  Check('c4 e3 6d 44 cb 11', 'vpclmulqdq', ddbDecodeOnly, 6);
  Check('c4 e2 69 cf cb', 'vgf2p8mulb', ddbDecodeOnly, 5);
  Check('c4 e2 6d cf cb', 'vgf2p8mulb', ddbDecodeOnly, 5);
  Check('c4 e3 e9 ce cb 20', 'vgf2p8affineqb', ddbDecodeOnly, 6);
  Check('c4 e3 ed cf cb 10', 'vgf2p8affineinvqb', ddbDecodeOnly, 6);
end;

procedure TDisassemblerIsaTests.HighRegisterVariants1;
begin
  Check('66 45 0f 38 dc ef', 'aesenc', ddbSIMD, 6);
  Check('66 47 0f 38 dc 64 8d 20', 'aesenc', ddbSIMD, 8);
  Check('66 45 0f 38 dd ef', 'aesenclast', ddbSIMD, 6);
  Check('66 47 0f 38 dd 64 8d 20', 'aesenclast', ddbSIMD, 8);
  Check('66 45 0f 38 de ef', 'aesdec', ddbSIMD, 6);
  Check('66 47 0f 38 de 64 8d 20', 'aesdec', ddbSIMD, 8);
  Check('66 45 0f 38 df ef', 'aesdeclast', ddbSIMD, 6);
  Check('66 47 0f 38 df 64 8d 20', 'aesdeclast', ddbSIMD, 8);
  Check('66 45 0f 38 db ef', 'aesimc', ddbSIMD, 6);
  Check('66 47 0f 38 db 64 8d 20', 'aesimc', ddbSIMD, 8);
  Check('45 0f 38 c8 ef', 'sha1nexte', ddbSIMD, 5);
  Check('47 0f 38 c8 64 8d 20', 'sha1nexte', ddbSIMD, 7);
  Check('45 0f 38 c9 ef', 'sha1msg1', ddbSIMD, 5);
  Check('47 0f 38 c9 64 8d 20', 'sha1msg1', ddbSIMD, 7);
  Check('45 0f 38 ca ef', 'sha1msg2', ddbSIMD, 5);
  Check('47 0f 38 ca 64 8d 20', 'sha1msg2', ddbSIMD, 7);
  Check('45 0f 38 cb ef', 'sha256rnds2', ddbSIMD, 5);
  Check('47 0f 38 cb 64 8d 20', 'sha256rnds2', ddbSIMD, 7);
  Check('45 0f 38 cc ef', 'sha256msg1', ddbSIMD, 5);
  Check('47 0f 38 cc 64 8d 20', 'sha256msg1', ddbSIMD, 7);
end;

procedure TDisassemblerIsaTests.HighRegisterVariants2;
begin
  Check('45 0f 38 cd ef', 'sha256msg2', ddbSIMD, 5);
  Check('47 0f 38 cd 64 8d 20', 'sha256msg2', ddbSIMD, 7);
  Check('66 45 0f 38 cf ef', 'gf2p8mulb', ddbDecodeOnly, 6);
  Check('66 47 0f 38 cf 64 8d 20', 'gf2p8mulb', ddbDecodeOnly, 8);
  Check('47 0f 3a cc 6c 54 20 00', 'sha1rnds4', ddbSIMD, 8);
  Check('47 0f 3a cc 6c 54 20 ff', 'sha1rnds4', ddbSIMD, 8);
  Check('66 47 0f 3a df 6c 54 20 00', 'aeskeygenassist', ddbSIMD, 9);
  Check('66 47 0f 3a df 6c 54 20 ff', 'aeskeygenassist', ddbSIMD, 9);
  Check('66 47 0f 3a 44 6c 54 20 00', 'pclmulqdq', ddbSIMD, 9);
  Check('66 47 0f 3a 44 6c 54 20 ff', 'pclmulqdq', ddbSIMD, 9);
  Check('66 47 0f 3a ce 6c 54 20 00', 'gf2p8affineqb', ddbDecodeOnly, 9);
  Check('66 47 0f 3a ce 6c 54 20 ff', 'gf2p8affineqb', ddbDecodeOnly, 9);
  Check('66 47 0f 3a cf 6c 54 20 00', 'gf2p8affineinvqb', ddbDecodeOnly, 9);
  Check('66 47 0f 3a cf 6c 54 20 ff', 'gf2p8affineinvqb', ddbDecodeOnly, 9);
  Check('c4 42 19 dc ef', 'vaesenc', ddbDecodeOnly, 5);
  Check('c4 02 11 dc 64 54 20', 'vaesenc', ddbDecodeOnly, 7);
  Check('c4 42 1d dc ef', 'vaesenc', ddbDecodeOnly, 5);
  Check('c4 02 15 dc 64 54 20', 'vaesenc', ddbDecodeOnly, 7);
  Check('c4 42 19 dd ef', 'vaesenclast', ddbDecodeOnly, 5);
  Check('c4 02 11 dd 64 54 20', 'vaesenclast', ddbDecodeOnly, 7);
end;

procedure TDisassemblerIsaTests.HighRegisterVariants3;
begin
  Check('c4 42 1d dd ef', 'vaesenclast', ddbDecodeOnly, 5);
  Check('c4 02 15 dd 64 54 20', 'vaesenclast', ddbDecodeOnly, 7);
  Check('c4 42 19 de ef', 'vaesdec', ddbDecodeOnly, 5);
  Check('c4 02 11 de 64 54 20', 'vaesdec', ddbDecodeOnly, 7);
  Check('c4 42 1d de ef', 'vaesdec', ddbDecodeOnly, 5);
  Check('c4 02 15 de 64 54 20', 'vaesdec', ddbDecodeOnly, 7);
  Check('c4 42 19 df ef', 'vaesdeclast', ddbDecodeOnly, 5);
  Check('c4 02 11 df 64 54 20', 'vaesdeclast', ddbDecodeOnly, 7);
  Check('c4 42 1d df ef', 'vaesdeclast', ddbDecodeOnly, 5);
  Check('c4 02 15 df 64 54 20', 'vaesdeclast', ddbDecodeOnly, 7);
  Check('c4 42 19 cf ef', 'vgf2p8mulb', ddbDecodeOnly, 5);
  Check('c4 02 11 cf 64 54 20', 'vgf2p8mulb', ddbDecodeOnly, 7);
  Check('c4 42 1d cf ef', 'vgf2p8mulb', ddbDecodeOnly, 5);
  Check('c4 02 15 cf 64 54 20', 'vgf2p8mulb', ddbDecodeOnly, 7);
  Check('c4 03 11 44 64 56 20 00', 'vpclmulqdq', ddbDecodeOnly, 8);
  Check('c4 03 11 44 64 56 20 ff', 'vpclmulqdq', ddbDecodeOnly, 8);
  Check('c4 03 15 44 64 56 20 00', 'vpclmulqdq', ddbDecodeOnly, 8);
  Check('c4 03 15 44 64 56 20 ff', 'vpclmulqdq', ddbDecodeOnly, 8);
  Check('c4 03 91 ce 64 56 20 00', 'vgf2p8affineqb', ddbDecodeOnly, 8);
  Check('c4 03 91 ce 64 56 20 ff', 'vgf2p8affineqb', ddbDecodeOnly, 8);
end;

procedure TDisassemblerIsaTests.HighRegisterVariants4;
begin
  Check('c4 03 95 ce 64 56 20 00', 'vgf2p8affineqb', ddbDecodeOnly, 8);
  Check('c4 03 95 ce 64 56 20 ff', 'vgf2p8affineqb', ddbDecodeOnly, 8);
  Check('c4 03 91 cf 64 56 20 00', 'vgf2p8affineinvqb', ddbDecodeOnly, 8);
  Check('c4 03 91 cf 64 56 20 ff', 'vgf2p8affineinvqb', ddbDecodeOnly, 8);
  Check('c4 03 95 cf 64 56 20 00', 'vgf2p8affineinvqb', ddbDecodeOnly, 8);
  Check('c4 03 95 cf 64 56 20 ff', 'vgf2p8affineinvqb', ddbDecodeOnly, 8);
  Check('c4 82 7b 4b 44 8d 40', 'tileloadd', ddbDecodeOnly, 7);
  Check('c4 82 7b 4b 74 8d 40', 'tileloadd', ddbDecodeOnly, 7);
  Check('c4 82 7b 4b 7c 8d 40', 'tileloadd', ddbDecodeOnly, 7);
  Check('c4 82 79 4b 44 8d 40', 'tileloaddt1', ddbDecodeOnly, 7);
  Check('c4 82 79 4b 74 8d 40', 'tileloaddt1', ddbDecodeOnly, 7);
  Check('c4 82 79 4b 7c 8d 40', 'tileloaddt1', ddbDecodeOnly, 7);
  Check('c4 82 7a 4b 44 8d 40', 'tilestored', ddbDecodeOnly, 7);
  Check('c4 82 7a 4b 74 8d 40', 'tilestored', ddbDecodeOnly, 7);
  Check('c4 82 7a 4b 7c 8d 40', 'tilestored', ddbDecodeOnly, 7);
  Check('c4 e2 6a 5c c1', 'tdpbf16ps', ddbDecodeOnly, 5);
  Check('c4 e2 52 5c fe', 'tdpbf16ps', ddbDecodeOnly, 5);
  Check('c4 e2 6a 5c e3', 'tdpbf16ps', ddbDecodeOnly, 5);
  Check('c4 e2 6b 5e c1', 'tdpbssd', ddbDecodeOnly, 5);
  Check('c4 e2 53 5e fe', 'tdpbssd', ddbDecodeOnly, 5);
end;

procedure TDisassemblerIsaTests.HighRegisterVariants5;
begin
  Check('c4 e2 6b 5e e3', 'tdpbssd', ddbDecodeOnly, 5);
  Check('c4 e2 6a 5e c1', 'tdpbsud', ddbDecodeOnly, 5);
  Check('c4 e2 52 5e fe', 'tdpbsud', ddbDecodeOnly, 5);
  Check('c4 e2 6a 5e e3', 'tdpbsud', ddbDecodeOnly, 5);
  Check('c4 e2 69 5e c1', 'tdpbusd', ddbDecodeOnly, 5);
  Check('c4 e2 51 5e fe', 'tdpbusd', ddbDecodeOnly, 5);
  Check('c4 e2 69 5e e3', 'tdpbusd', ddbDecodeOnly, 5);
  Check('c4 e2 68 5e c1', 'tdpbuud', ddbDecodeOnly, 5);
  Check('c4 e2 50 5e fe', 'tdpbuud', ddbDecodeOnly, 5);
  Check('c4 e2 68 5e e3', 'tdpbuud', ddbDecodeOnly, 5);
  Check('49 0f c7 f1', 'rdrand', ddbCore, 4);
  Check('49 0f c7 f4', 'rdrand', ddbCore, 4);
  Check('0f c7 f0', 'rdrand', ddbCore, 3);
  Check('49 0f c7 f9', 'rdseed', ddbCore, 4);
  Check('49 0f c7 fc', 'rdseed', ddbCore, 4);
  Check('0f c7 f8', 'rdseed', ddbCore, 3);
  Check('f3 49 0f ae c1', 'rdfsbase', ddbCore, 5);
  Check('f3 49 0f ae c4', 'rdfsbase', ddbCore, 5);
  Check('f3 0f ae c0', 'rdfsbase', ddbCore, 4);
  Check('f3 49 0f ae c9', 'rdgsbase', ddbCore, 5);
end;

procedure TDisassemblerIsaTests.HighRegisterVariants6;
begin
  Check('f3 49 0f ae cc', 'rdgsbase', ddbCore, 5);
  Check('f3 0f ae c8', 'rdgsbase', ddbCore, 4);
  Check('f3 49 0f ae d1', 'wrfsbase', ddbCore, 5);
  Check('f3 49 0f ae d4', 'wrfsbase', ddbCore, 5);
  Check('f3 0f ae d0', 'wrfsbase', ddbCore, 4);
  Check('f3 49 0f ae d9', 'wrgsbase', ddbCore, 5);
  Check('f3 49 0f ae dc', 'wrgsbase', ddbCore, 5);
  Check('f3 0f ae d8', 'wrgsbase', ddbCore, 4);
  Check('66 4d 0f 38 f6 e1', 'adcx', ddbDecodeOnly, 6);
  Check('66 4f 0f 38 f6 44 95 20', 'adcx', ddbDecodeOnly, 8);
  Check('66 41 0f 38 f6 14 24', 'adcx', ddbDecodeOnly, 7);
  Check('f3 4d 0f 38 f6 e1', 'adox', ddbDecodeOnly, 6);
  Check('f3 4f 0f 38 f6 44 95 20', 'adox', ddbDecodeOnly, 8);
  Check('f3 41 0f 38 f6 14 24', 'adox', ddbDecodeOnly, 7);
  Check('43 0f 38 f0 54 94 20', 'movbe', ddbDecodeOnly, 7);
  Check('66 41 0f 38 f1 45 00', 'movbe', ddbDecodeOnly, 7);
  Check('66 41 0f 38 f0 04 24', 'movbe', ddbDecodeOnly, 7);
  Check('4f 0f 38 f1 64 ce 7f', 'movbe', ddbDecodeOnly, 7);
  Check('f2 0f 38 f0 c0', 'crc32', ddbSIMD, 5);
  Check('f2 4d 0f 38 f1 c1', 'crc32', ddbSIMD, 6);
end;

procedure TDisassemblerIsaTests.HighRegisterVariants7;
begin
  Check('66 f2 41 0f 38 f1 42 20', 'crc32', ddbSIMD, 8);
  Check('f2 4d 0f 38 f1 d4', 'crc32', ddbSIMD, 6);
  Check('f2 43 0f 38 f0 44 4a 20', 'crc32', ddbSIMD, 8);
  Check('43 0f ae 7c 8c 20', 'clflush', ddbCore, 6);
  Check('66 43 0f ae 7c 8c 20', 'clflushopt', ddbCore, 7);
  Check('66 43 0f ae 74 8c 20', 'clwb', ddbCore, 7);
  Check('43 0f ae 44 8c 20', 'fxsave', ddbCore, 6);
  Check('43 0f ae 4c 8c 20', 'fxrstor', ddbCore, 6);
  Check('43 0f ae 64 8c 20', 'xsave', ddbCore, 6);
  Check('43 0f ae 6c 8c 20', 'xrstor', ddbCore, 6);
  Check('43 0f ae 74 8c 20', 'xsaveopt', ddbCore, 6);
  Check('43 0f c7 64 8c 20', 'xsavec', ddbCore, 6);
  Check('43 0f c7 6c 8c 20', 'xsaves', ddbCore, 6);
  Check('43 0f c7 5c 8c 20', 'xrstors', ddbCore, 6);
  Check('c4 82 79 db 44 54 20', 'vaesimc', ddbDecodeOnly, 7);
  Check('c4 02 79 db 7c 54 20', 'vaesimc', ddbDecodeOnly, 7);
  Check('c4 83 79 df 44 54 20 7f', 'vaeskeygenassist', ddbDecodeOnly, 8);
  Check('c4 03 79 df 7c 54 20 7f', 'vaeskeygenassist', ddbDecodeOnly, 8);
end;

procedure TDisassemblerIsaTests.RejectInvalidMemoryAndRegisterModes;
begin
  CheckInvalid('0f c7 30');
  CheckInvalid('0f c7 38');
  CheckInvalid('f3 0f c7 38');
  CheckInvalid('f3 0f c7 f0');
  CheckInvalid('f3 0f ae 00');
  CheckInvalid('f3 0f ae 10');
  CheckInvalid('0f ae c0');
  CheckInvalid('0f ae d0');
  CheckInvalid('0f c7 e0');
  CheckInvalid('0f c7 e8');
  CheckInvalid('0f c7 d8');
  CheckInvalid('0f 38 f0 c0');
  CheckInvalid('0f 38 f1 c0');
end;

procedure TDisassemblerIsaTests.RejectInvalidPrefixesAndReservedBits;
begin
  CheckInvalid('66 f2 0f 38 f0 00');
  CheckInvalid('f3 0f 38 f1 00');
  CheckInvalid('0f 38 f6 c1');
  CheckInvalid('66 f3 0f 38 f6 c1');
  CheckInvalid('0f 38 dc c2');
  CheckInvalid('66 0f 38 c9 c2');
  CheckInvalid('0f 38 cf c2');
  CheckInvalid('66 0f 3a 44 c2');
  CheckInvalid('0f 3a cc c2');
  CheckInvalid('66 0f 3a ce c2');
  CheckInvalid('66 0f 3a df c2');
  CheckInvalid('0f 38 c9');
  CheckInvalid('c4 e2 78 4b 0c 08');
  CheckInvalid('c4 e2 7b 4b c8');
  CheckInvalid('c4 e2 7a 4b d0');
  CheckInvalid('c4 e2 7b 4b 08');
  CheckInvalid('c4 e2 7b 49 c1');
  CheckInvalid('c4 e2 78 49 c1');
  CheckInvalid('c4 62 7b 49 c8');
  CheckInvalid('c4 e2 fb 49 c8');
  CheckInvalid('c4 e2 7d db ca');
  CheckInvalid('c4 e2 69 db ca');
  CheckInvalid('c4 e2 68 dc cb');
  CheckInvalid('c4 e2 69 dc');
  CheckInvalid('c4 e3 e9 ce cb');
  CheckInvalid('c4 e3 69 44 cb');
  CheckInvalid('c4 e2 63 5e 0a');
  CheckInvalid('c4 62 63 5e ca');
end;

procedure TDisassemblerIsaTests.RejectTruncatedEncodings;
begin
  CheckInvalid('66 0f 38 dc');
  CheckInvalid('0f c7');
  CheckInvalid('f3 0f ae');
  CheckInvalid('c4 e3 69 ce cb 20');
end;

procedure TDisassemblerIsaTests.MixedStreamAndFormMetadata;
var Code: TBytes; Bytes: TBytes; Info: TNativeAsmDisasmInstruction; Items: TArray<TNativeAsmDisasmInstruction>; Offs, I, J, N: Integer;
begin
  Code := ParseHex('90 0F 01 C1 C4 E2 7B 49 C8 C4 E2 69 DC CB 62 81 6D 00 FC CF 66 0F 38 DC CA C3');
  Items := TNativeAsmDisassembler.DecodeAll(Code, $400000);
  Assert.AreEqual(7, Integer(Length(Items)));
  Offs := 0;
  for I := 0 to High(Items) do
  begin
    Assert.AreEqual(Offs, Items[I].Offset);
    Assert.AreEqual($400000 + Offs, Integer(Items[I].Address));
    Assert.IsFalse(Items[I].IsData);
    Assert.IsTrue(Items[I].Size > 0);
    Inc(Offs, Items[I].Size);
  end;
  Assert.AreEqual(Integer(Length(Code)), Offs);
  Assert.AreEqual('vmcall', Items[1].Mnemonic);
  Assert.AreEqual('tilezero', Items[2].Mnemonic);
  Assert.AreEqual('vaesenc', Items[3].Mnemonic);
  Assert.AreEqual('vpaddb', Items[4].Mnemonic);
  Assert.AreEqual('aesenc', Items[5].Mnemonic);
  Assert.AreEqual('ret', Items[6].Mnemonic);
  Assert.IsTrue(Items[4].Database = ddbEvex);
  Assert.IsTrue(Items[3].Database = ddbDecodeOnly);
  Assert.AreEqual('tmm1', Items[2].OperandText);
  Assert.AreEqual('xmm1, xmm2, xmm3', Items[3].OperandText);
  Assert.AreEqual('xmm1, xmm2', Items[5].OperandText);
end;

initialization
  TDUnitX.RegisterTestFixture(TDisassemblerIsaTests);
end.
