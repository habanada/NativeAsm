unit NativeAsm.Tests.Disassembler.X86_32_System;

interface

uses
  System.SysUtils,
  DUnitX.TestFramework,
  NativeAsm.Disassembler;

type
  [TestFixture]
  TDisassemblerX86_32_SystemTests = class
  private
    procedure Check(const Hex, Mnemonic: string);
    procedure CheckInvalid(const Hex: string);
  public
    [Test] procedure ValidGroup1;
    [Test] procedure ValidGroup2;
    [Test] procedure ValidGroup3;
    [Test] procedure ValidGroup4;
    [Test] procedure ValidGroup5;
    [Test] procedure ValidGroup6;
    [Test] procedure ValidGroup7;
    [Test] procedure ValidGroup8;
    [Test] procedure ValidGroup9;
    [Test] procedure ValidGroup10;
    [Test] procedure ValidGroup11;
    [Test] procedure ValidGroup12;
    [Test] procedure InvalidGroup1;
    [Test] procedure InvalidGroup2;
    [Test] procedure InvalidGroup3;
    [Test] procedure TargetAndMetadata;
  end;

implementation

function DecodeHex(const Hex: string): TBytes;
var I: Integer; S: string;
begin
  S := StringReplace(Hex, ' ', '', [rfReplaceAll]);
  SetLength(Result, Length(S) div 2);
  for I := 0 to High(Result) do Result[I] := Byte(StrToInt('$' + Copy(S, I * 2 + 1, 2)));
end;

procedure TDisassemblerX86_32_SystemTests.Check(const Hex, Mnemonic: string);
var Info: TNativeAsmDisasmInstruction; Code: TBytes;
begin
  Code := DecodeHex(Hex);
  Assert.IsTrue(TNativeAsmDisassembler.DecodeOne(Code, $400000, 0, Info, dm32));
  Assert.IsFalse(Info.IsData);
  Assert.AreEqual(Mnemonic, Info.Mnemonic);
  Assert.AreEqual(Integer(Length(Code)), Info.Size);
  Assert.AreEqual(-1, Info.FormIndex);
  Assert.AreEqual(Ord(ddbDecodeOnly), Ord(Info.Database));
  Assert.AreEqual('decode-only', Info.SourceEncoding);
end;

procedure TDisassemblerX86_32_SystemTests.CheckInvalid(const Hex: string);
var Info: TNativeAsmDisasmInstruction;
begin
  Assert.IsTrue(TNativeAsmDisassembler.DecodeOne(DecodeHex(Hex), $400000, 0, Info, dm32));
  Assert.IsTrue(Info.IsData);
  Assert.AreEqual(1, Info.Size);
end;

procedure TDisassemblerX86_32_SystemTests.ValidGroup1;
begin
  Check('0f 01 c1', 'vmcall');
  Check('0f 01 c2', 'vmlaunch');
  Check('0f 01 c3', 'vmresume');
  Check('0f 01 c4', 'vmxoff');
  Check('0f 01 c8', 'monitor');
  Check('0f 01 c9', 'mwait');
  Check('0f 01 ca', 'clac');
  Check('0f 01 cb', 'stac');
  Check('0f 01 d0', 'xgetbv');
  Check('0f 01 d1', 'xsetbv');
  Check('0f 01 d5', 'xend');
  Check('0f 01 d6', 'xtest');
  Check('0f 01 e8', 'serialize');
  Check('0f 01 ee', 'rdpkru');
  Check('0f 01 ef', 'wrpkru');
  Check('0f 01 f9', 'rdtscp');
  Check('0f 01 fc', 'clzero');
  Check('0f 05', 'syscall');
  Check('0f 07', 'sysret');
  Check('0f 37', 'getsec');
  Check('0f aa', 'rsm');
  Check('f3 0f 09', 'wbnoinvd');
  Check('f3 0f 1e fb', 'endbr32');
  Check('0f c7 f0', 'rdrand');
end;

procedure TDisassemblerX86_32_SystemTests.ValidGroup2;
begin
  Check('66 0f c7 f0', 'rdrand');
  Check('0f c7 f1', 'rdrand');
  Check('66 0f c7 f1', 'rdrand');
  Check('0f c7 f2', 'rdrand');
  Check('66 0f c7 f2', 'rdrand');
  Check('0f c7 f3', 'rdrand');
  Check('66 0f c7 f3', 'rdrand');
  Check('0f c7 f4', 'rdrand');
  Check('66 0f c7 f4', 'rdrand');
  Check('0f c7 f5', 'rdrand');
  Check('66 0f c7 f5', 'rdrand');
  Check('0f c7 f6', 'rdrand');
  Check('66 0f c7 f6', 'rdrand');
  Check('0f c7 f7', 'rdrand');
  Check('66 0f c7 f7', 'rdrand');
  Check('0f c7 f8', 'rdseed');
  Check('66 0f c7 f8', 'rdseed');
  Check('0f c7 f9', 'rdseed');
  Check('66 0f c7 f9', 'rdseed');
  Check('0f c7 fa', 'rdseed');
  Check('66 0f c7 fa', 'rdseed');
  Check('0f c7 fb', 'rdseed');
  Check('66 0f c7 fb', 'rdseed');
  Check('0f c7 fc', 'rdseed');
end;

procedure TDisassemblerX86_32_SystemTests.ValidGroup3;
begin
  Check('66 0f c7 fc', 'rdseed');
  Check('0f c7 fd', 'rdseed');
  Check('66 0f c7 fd', 'rdseed');
  Check('0f c7 fe', 'rdseed');
  Check('66 0f c7 fe', 'rdseed');
  Check('0f c7 ff', 'rdseed');
  Check('66 0f c7 ff', 'rdseed');
  Check('f3 0f c7 f8', 'rdpid');
  Check('f3 0f c7 f9', 'rdpid');
  Check('f3 0f c7 fa', 'rdpid');
  Check('f3 0f c7 fb', 'rdpid');
  Check('f3 0f c7 fc', 'rdpid');
  Check('f3 0f c7 fd', 'rdpid');
  Check('f3 0f c7 fe', 'rdpid');
  Check('f3 0f c7 ff', 'rdpid');
  Check('0f ae 20', 'xsave');
  Check('0f ae 21', 'xsave');
  Check('0f ae 22', 'xsave');
  Check('0f ae 23', 'xsave');
  Check('0f ae 24 24', 'xsave');
  Check('0f ae 25 78 56 34 12', 'xsave');
  Check('0f ae 65 10', 'xsave');
  Check('0f ae 66 f0', 'xsave');
  Check('0f ae 67 7f', 'xsave');
end;

procedure TDisassemblerX86_32_SystemTests.ValidGroup4;
begin
  Check('0f ae 64 8b 20', 'xsave');
  Check('0f ae 64 f2 c0', 'xsave');
  Check('0f ae a4 8b 34 12 00 00', 'xsave');
  Check('67 0f ae 20', 'xsave');
  Check('67 0f ae 21', 'xsave');
  Check('67 0f ae 22', 'xsave');
  Check('67 0f ae 23', 'xsave');
  Check('67 0f ae 60 20', 'xsave');
  Check('67 0f ae 63 f0', 'xsave');
  Check('67 0f ae 26 78 56', 'xsave');
  Check('64 0f ae 60 20', 'xsave');
  Check('65 0f ae 60 20', 'xsave');
  Check('0f ae 28', 'xrstor');
  Check('0f ae 29', 'xrstor');
  Check('0f ae 2a', 'xrstor');
  Check('0f ae 2b', 'xrstor');
  Check('0f ae 2c 24', 'xrstor');
  Check('0f ae 2d 78 56 34 12', 'xrstor');
  Check('0f ae 6d 10', 'xrstor');
  Check('0f ae 6e f0', 'xrstor');
  Check('0f ae 6f 7f', 'xrstor');
  Check('0f ae 6c 8b 20', 'xrstor');
  Check('0f ae 6c f2 c0', 'xrstor');
  Check('0f ae ac 8b 34 12 00 00', 'xrstor');
end;

procedure TDisassemblerX86_32_SystemTests.ValidGroup5;
begin
  Check('67 0f ae 28', 'xrstor');
  Check('67 0f ae 29', 'xrstor');
  Check('67 0f ae 2a', 'xrstor');
  Check('67 0f ae 2b', 'xrstor');
  Check('67 0f ae 68 20', 'xrstor');
  Check('67 0f ae 6b f0', 'xrstor');
  Check('67 0f ae 2e 78 56', 'xrstor');
  Check('64 0f ae 68 20', 'xrstor');
  Check('65 0f ae 68 20', 'xrstor');
  Check('0f ae 30', 'xsaveopt');
  Check('0f ae 31', 'xsaveopt');
  Check('0f ae 32', 'xsaveopt');
  Check('0f ae 33', 'xsaveopt');
  Check('0f ae 34 24', 'xsaveopt');
  Check('0f ae 35 78 56 34 12', 'xsaveopt');
  Check('0f ae 75 10', 'xsaveopt');
  Check('0f ae 76 f0', 'xsaveopt');
  Check('0f ae 77 7f', 'xsaveopt');
  Check('0f ae 74 8b 20', 'xsaveopt');
  Check('0f ae 74 f2 c0', 'xsaveopt');
  Check('0f ae b4 8b 34 12 00 00', 'xsaveopt');
  Check('67 0f ae 30', 'xsaveopt');
  Check('67 0f ae 31', 'xsaveopt');
  Check('67 0f ae 32', 'xsaveopt');
end;

procedure TDisassemblerX86_32_SystemTests.ValidGroup6;
begin
  Check('67 0f ae 33', 'xsaveopt');
  Check('67 0f ae 70 20', 'xsaveopt');
  Check('67 0f ae 73 f0', 'xsaveopt');
  Check('67 0f ae 36 78 56', 'xsaveopt');
  Check('64 0f ae 70 20', 'xsaveopt');
  Check('65 0f ae 70 20', 'xsaveopt');
  Check('0f c7 18', 'xrstors');
  Check('0f c7 19', 'xrstors');
  Check('0f c7 1a', 'xrstors');
  Check('0f c7 1b', 'xrstors');
  Check('0f c7 1c 24', 'xrstors');
  Check('0f c7 1d 78 56 34 12', 'xrstors');
  Check('0f c7 5d 10', 'xrstors');
  Check('0f c7 5e f0', 'xrstors');
  Check('0f c7 5f 7f', 'xrstors');
  Check('0f c7 5c 8b 20', 'xrstors');
  Check('0f c7 5c f2 c0', 'xrstors');
  Check('0f c7 9c 8b 34 12 00 00', 'xrstors');
  Check('67 0f c7 18', 'xrstors');
  Check('67 0f c7 19', 'xrstors');
  Check('67 0f c7 1a', 'xrstors');
  Check('67 0f c7 1b', 'xrstors');
  Check('67 0f c7 58 20', 'xrstors');
  Check('67 0f c7 5b f0', 'xrstors');
end;

procedure TDisassemblerX86_32_SystemTests.ValidGroup7;
begin
  Check('67 0f c7 1e 78 56', 'xrstors');
  Check('64 0f c7 58 20', 'xrstors');
  Check('65 0f c7 58 20', 'xrstors');
  Check('0f c7 20', 'xsavec');
  Check('0f c7 21', 'xsavec');
  Check('0f c7 22', 'xsavec');
  Check('0f c7 23', 'xsavec');
  Check('0f c7 24 24', 'xsavec');
  Check('0f c7 25 78 56 34 12', 'xsavec');
  Check('0f c7 65 10', 'xsavec');
  Check('0f c7 66 f0', 'xsavec');
  Check('0f c7 67 7f', 'xsavec');
  Check('0f c7 64 8b 20', 'xsavec');
  Check('0f c7 64 f2 c0', 'xsavec');
  Check('0f c7 a4 8b 34 12 00 00', 'xsavec');
  Check('67 0f c7 20', 'xsavec');
  Check('67 0f c7 21', 'xsavec');
  Check('67 0f c7 22', 'xsavec');
  Check('67 0f c7 23', 'xsavec');
  Check('67 0f c7 60 20', 'xsavec');
  Check('67 0f c7 63 f0', 'xsavec');
  Check('67 0f c7 26 78 56', 'xsavec');
  Check('64 0f c7 60 20', 'xsavec');
  Check('65 0f c7 60 20', 'xsavec');
end;

procedure TDisassemblerX86_32_SystemTests.ValidGroup8;
begin
  Check('0f c7 28', 'xsaves');
  Check('0f c7 29', 'xsaves');
  Check('0f c7 2a', 'xsaves');
  Check('0f c7 2b', 'xsaves');
  Check('0f c7 2c 24', 'xsaves');
  Check('0f c7 2d 78 56 34 12', 'xsaves');
  Check('0f c7 6d 10', 'xsaves');
  Check('0f c7 6e f0', 'xsaves');
  Check('0f c7 6f 7f', 'xsaves');
  Check('0f c7 6c 8b 20', 'xsaves');
  Check('0f c7 6c f2 c0', 'xsaves');
  Check('0f c7 ac 8b 34 12 00 00', 'xsaves');
  Check('67 0f c7 28', 'xsaves');
  Check('67 0f c7 29', 'xsaves');
  Check('67 0f c7 2a', 'xsaves');
  Check('67 0f c7 2b', 'xsaves');
  Check('67 0f c7 68 20', 'xsaves');
  Check('67 0f c7 6b f0', 'xsaves');
  Check('67 0f c7 2e 78 56', 'xsaves');
  Check('64 0f c7 68 20', 'xsaves');
  Check('65 0f c7 68 20', 'xsaves');
  Check('0f ae 26', 'xsave');
  Check('0f ae 27', 'xsave');
  Check('0f ae 2e', 'xrstor');
end;

procedure TDisassemblerX86_32_SystemTests.ValidGroup9;
begin
  Check('0f ae 2f', 'xrstor');
  Check('0f ae 36', 'xsaveopt');
  Check('0f ae 37', 'xsaveopt');
  Check('66 0f 1f 00', 'nop');
  Check('0f 1f 01', 'nop');
  Check('66 0f 1f 01', 'nop');
  Check('0f 1f 02', 'nop');
  Check('66 0f 1f 02', 'nop');
  Check('0f 1f 03', 'nop');
  Check('66 0f 1f 03', 'nop');
  Check('0f 1f 04 24', 'nop');
  Check('66 0f 1f 04 24', 'nop');
  Check('0f 1f 05 78 56 34 12', 'nop');
  Check('66 0f 1f 05 78 56 34 12', 'nop');
  Check('0f 1f 45 10', 'nop');
  Check('66 0f 1f 45 10', 'nop');
  Check('0f 1f 46 f0', 'nop');
  Check('66 0f 1f 46 f0', 'nop');
  Check('0f 1f 47 7f', 'nop');
  Check('66 0f 1f 47 7f', 'nop');
  Check('0f 1f 44 8b 20', 'nop');
  Check('66 0f 1f 44 8b 20', 'nop');
  Check('0f 1f 44 f2 c0', 'nop');
  Check('66 0f 1f 44 f2 c0', 'nop');
end;

procedure TDisassemblerX86_32_SystemTests.ValidGroup10;
begin
  Check('0f 1f 84 8b 34 12 00 00', 'nop');
  Check('66 0f 1f 84 8b 34 12 00 00', 'nop');
  Check('67 0f 1f 00', 'nop');
  Check('67 66 0f 1f 00', 'nop');
  Check('67 0f 1f 01', 'nop');
  Check('67 66 0f 1f 01', 'nop');
  Check('67 0f 1f 02', 'nop');
  Check('67 66 0f 1f 02', 'nop');
  Check('67 0f 1f 03', 'nop');
  Check('67 66 0f 1f 03', 'nop');
  Check('67 0f 1f 40 20', 'nop');
  Check('67 66 0f 1f 40 20', 'nop');
  Check('67 0f 1f 43 f0', 'nop');
  Check('67 66 0f 1f 43 f0', 'nop');
  Check('67 0f 1f 06 78 56', 'nop');
  Check('67 66 0f 1f 06 78 56', 'nop');
  Check('0f 1f c0', 'nop');
  Check('66 0f 1f c0', 'nop');
  Check('0f 1f c1', 'nop');
  Check('66 0f 1f c1', 'nop');
  Check('0f 1f c2', 'nop');
  Check('66 0f 1f c2', 'nop');
  Check('0f 1f c3', 'nop');
  Check('66 0f 1f c3', 'nop');
end;

procedure TDisassemblerX86_32_SystemTests.ValidGroup11;
begin
  Check('0f 1f c4', 'nop');
  Check('66 0f 1f c4', 'nop');
  Check('0f 1f c5', 'nop');
  Check('66 0f 1f c5', 'nop');
  Check('0f 1f c6', 'nop');
  Check('66 0f 1f c6', 'nop');
  Check('0f 1f c7', 'nop');
  Check('66 0f 1f c7', 'nop');
  Check('c6 f8 00', 'xabort');
  Check('c6 f8 01', 'xabort');
  Check('c6 f8 07', 'xabort');
  Check('c6 f8 7f', 'xabort');
  Check('c6 f8 80', 'xabort');
  Check('c6 f8 fe', 'xabort');
  Check('c6 f8 ff', 'xabort');
  Check('66 c7 f8 00 00', 'xbegin');
  Check('66 c7 f8 01 00', 'xbegin');
  Check('66 c7 f8 02 00', 'xbegin');
  Check('66 c7 f8 07 00', 'xbegin');
  Check('66 c7 f8 7f 00', 'xbegin');
  Check('66 c7 f8 80 00', 'xbegin');
  Check('66 c7 f8 34 12', 'xbegin');
  Check('66 c7 f8 ff ff', 'xbegin');
  Check('66 c7 f8 fe ff', 'xbegin');
end;

procedure TDisassemblerX86_32_SystemTests.ValidGroup12;
begin
  Check('66 c7 f8 f9 ff', 'xbegin');
  Check('66 c7 f8 80 ff', 'xbegin');
  Check('66 c7 f8 cc ed', 'xbegin');
  Check('66 c7 f8 ff 7f', 'xbegin');
  Check('66 c7 f8 00 80', 'xbegin');
  Check('c7 f8 00 00 00 00', 'xbegin');
  Check('c7 f8 01 00 00 00', 'xbegin');
  Check('c7 f8 02 00 00 00', 'xbegin');
  Check('c7 f8 07 00 00 00', 'xbegin');
  Check('c7 f8 7f 00 00 00', 'xbegin');
  Check('c7 f8 80 00 00 00', 'xbegin');
  Check('c7 f8 34 12 00 00', 'xbegin');
  Check('c7 f8 ff ff ff ff', 'xbegin');
  Check('c7 f8 fe ff ff ff', 'xbegin');
  Check('c7 f8 f9 ff ff ff', 'xbegin');
  Check('c7 f8 80 ff ff ff', 'xbegin');
  Check('c7 f8 cc ed ff ff', 'xbegin');
  Check('c7 f8 ff 7f 00 00', 'xbegin');
  Check('c7 f8 00 80 ff ff', 'xbegin');
  Check('0f c7 30', 'vmptrld');
  Check('0f c7 38', 'vmptrst');
  Check('f3 0f ae 20', 'ptwrite');
end;

procedure TDisassemblerX86_32_SystemTests.InvalidGroup1;
begin
  CheckInvalid('0f 01');
  CheckInvalid('c6 f8');
  CheckInvalid('c7 f8');
  CheckInvalid('66 c7 f8');
  CheckInvalid('66 c7 f8 00');
  CheckInvalid('c7 f8 00 00 00');
  CheckInvalid('f0 c6 f8 01');
  CheckInvalid('f3 c6 f8 01');
  CheckInvalid('66 c6 f8 01');
  CheckInvalid('67 c6 f8 01');
  CheckInvalid('f2 c6 f8 01');
  CheckInvalid('67 c7 f8 00 00 00 00');
  CheckInvalid('f3 c7 f8 00 00 00 00');
  CheckInvalid('f0 c7 f8 00 00 00 00');
  CheckInvalid('f0 0f 01 ee');
  CheckInvalid('f3 0f 01 ee');
  CheckInvalid('66 0f 01 ee');
  CheckInvalid('f2 0f 01 ee');
  CheckInvalid('f0 0f 01 d5');
  CheckInvalid('66 0f 01 d5');
  CheckInvalid('f3 0f 01 d5');
  CheckInvalid('f0 0f 01 d6');
  CheckInvalid('f3 0f 01 d6');
  CheckInvalid('66 0f 01 d6');
  CheckInvalid('f0 0f c7 f0');
  CheckInvalid('f3 0f c7 f0');
  CheckInvalid('66 f3 0f c7 f8');
  CheckInvalid('66 0f ae 20');
  CheckInvalid('f0 0f ae 20');
  CheckInvalid('0f 1f 08');
  CheckInvalid('0f 1f 10');
  CheckInvalid('0f 1f 18');
end;

procedure TDisassemblerX86_32_SystemTests.InvalidGroup2;
begin
  CheckInvalid('0f 1f 20');
  CheckInvalid('0f 1f 28');
  CheckInvalid('0f 1f 30');
  CheckInvalid('0f 1f 38');
  CheckInvalid('f0 0f 1f 00');
  CheckInvalid('f3 0f 1f 00');
  CheckInvalid('0f 1e fb');
  CheckInvalid('f3 0f 1e fa');
  CheckInvalid('66 f3 0f 1e fb');
  CheckInvalid('0f ae f1');
  CheckInvalid('0f ae f2');
  CheckInvalid('0f ae f3');
  CheckInvalid('0f ae f4');
  CheckInvalid('0f ae f5');
  CheckInvalid('0f ae f6');
  CheckInvalid('0f ae f7');
  CheckInvalid('0f c7 d8');
  CheckInvalid('0f c7 d9');
  CheckInvalid('0f c7 da');
  CheckInvalid('0f c7 db');
  CheckInvalid('0f c7 dc');
  CheckInvalid('0f c7 dd');
  CheckInvalid('0f c7 de');
  CheckInvalid('0f c7 df');
  CheckInvalid('0f c7 e0');
  CheckInvalid('0f c7 e1');
  CheckInvalid('0f c7 e2');
  CheckInvalid('0f c7 e3');
  CheckInvalid('0f c7 e4');
  CheckInvalid('0f c7 e5');
  CheckInvalid('0f c7 e6');
  CheckInvalid('0f c7 e7');
end;

procedure TDisassemblerX86_32_SystemTests.InvalidGroup3;
begin
  CheckInvalid('0f c7 e8');
  CheckInvalid('0f c7 e9');
  CheckInvalid('0f c7 ea');
  CheckInvalid('0f c7 eb');
  CheckInvalid('0f c7 ec');
  CheckInvalid('0f c7 ed');
  CheckInvalid('0f c7 ee');
  CheckInvalid('0f c7 ef');
end;

procedure TDisassemblerX86_32_SystemTests.TargetAndMetadata;
var Info: TNativeAsmDisasmInstruction;
begin
  Assert.IsTrue(TNativeAsmDisassembler.DecodeOne(DecodeHex('c7 f8 00 00 00 00'), $400000, 0, Info, dm32));
  Assert.AreEqual('xbegin', Info.Mnemonic);
  Assert.IsTrue(Info.HasTarget);
  Assert.AreEqual(UInt64($400006), UInt64(Info.TargetAddress));
  Assert.AreEqual(6, Info.Size);
  Assert.IsTrue(TNativeAsmDisassembler.DecodeOne(DecodeHex('c7 f8 ff ff ff ff'), $400000, 0, Info, dm32));
  Assert.AreEqual('xbegin', Info.Mnemonic);
  Assert.IsTrue(Info.HasTarget);
  Assert.AreEqual(UInt64($400005), UInt64(Info.TargetAddress));
  Assert.AreEqual(6, Info.Size);
  Assert.IsTrue(TNativeAsmDisassembler.DecodeOne(DecodeHex('66 c7 f8 00 00'), $400000, 0, Info, dm32));
  Assert.AreEqual('xbegin', Info.Mnemonic);
  Assert.IsTrue(Info.HasTarget);
  Assert.AreEqual(UInt64($400005), UInt64(Info.TargetAddress));
  Assert.AreEqual(5, Info.Size);
  Assert.IsTrue(TNativeAsmDisassembler.DecodeOne(DecodeHex('0f c7 f0'), $400000, 0, Info, dm32));
  Assert.AreEqual('eax', Info.OperandText);
  Assert.IsTrue(TNativeAsmDisassembler.DecodeOne(DecodeHex('66 0f c7 f1'), $400000, 0, Info, dm32));
  Assert.AreEqual('cx', Info.OperandText);
  Assert.IsTrue(TNativeAsmDisassembler.DecodeOne(DecodeHex('f3 0f c7 f8'), $400000, 0, Info, dm32));
  Assert.AreEqual('eax', Info.OperandText);
  Assert.IsTrue(TNativeAsmDisassembler.DecodeOne(DecodeHex('0f ae 20'), $400000, 0, Info, dm32));
  Assert.AreEqual('[eax]', Info.OperandText);
  Assert.IsTrue(TNativeAsmDisassembler.DecodeOne(DecodeHex('67 0f ae 20'), $400000, 0, Info, dm32));
  Assert.AreEqual('[bx+si]', Info.OperandText);
  Assert.IsTrue(TNativeAsmDisassembler.DecodeOne(DecodeHex('0f 1f c0'), $400000, 0, Info, dm32));
  Assert.AreEqual('eax', Info.OperandText);
end;

initialization
  TDUnitX.RegisterTestFixture(TDisassemblerX86_32_SystemTests);
end.
