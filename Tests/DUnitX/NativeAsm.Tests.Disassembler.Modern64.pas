unit NativeAsm.Tests.Disassembler.Modern64;

interface

uses
  System.SysUtils,
  DUnitX.TestFramework,
  NativeAsm.Disassembler;

type
  [TestFixture]
  TDisassemblerModern64Tests = class
  private
    procedure Check(const Hex, Mnemonic, Extension: string);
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
    [Test] procedure ValidGroup13;
    [Test] procedure ValidGroup14;
    [Test] procedure ValidGroup15;
    [Test] procedure ValidGroup16;
    [Test] procedure ValidGroup17;
    [Test] procedure ValidGroup18;
    [Test] procedure ValidGroup19;
    [Test] procedure ValidGroup20;
    [Test] procedure ValidGroup21;
    [Test] procedure ValidGroup22;
    [Test] procedure InvalidGroup1;
    [Test] procedure InvalidGroup2;
    [Test] procedure ModeIsolation;
    [Test] procedure OperandSemantics;
  end;

implementation

function DecodeHex(const Hex: string): TBytes;
var I: Integer; S: string;
begin
  S := StringReplace(Hex, ' ', '', [rfReplaceAll]);
  SetLength(Result, Length(S) div 2);
  for I := 0 to High(Result) do Result[I] := Byte(StrToInt('$' + Copy(S, I * 2 + 1, 2)));
end;

procedure TDisassemblerModern64Tests.Check(const Hex, Mnemonic, Extension: string);
var Info: TNativeAsmDisasmInstruction; Code: TBytes;
begin
  Code := DecodeHex(Hex);
  Assert.IsTrue(TNativeAsmDisassembler.DecodeOne(Code, $400000, 0, Info, dm64));
  Assert.IsFalse(Info.IsData);
  Assert.AreEqual(Mnemonic, Info.Mnemonic);
  Assert.AreEqual(Integer(Length(Code)), Info.Size);
  Assert.AreEqual(Extension, Info.Extension);
  Assert.IsTrue(Info.Database = ddbDecodeOnly);
  Assert.AreEqual(-1, Info.FormIndex);
  Assert.AreEqual('decode-only', Info.SourceEncoding);
end;

procedure TDisassemblerModern64Tests.CheckInvalid(const Hex: string);
var Info: TNativeAsmDisasmInstruction;
begin
  Assert.IsTrue(TNativeAsmDisassembler.DecodeOne(DecodeHex(Hex), $400000, 0, Info, dm64));
  Assert.IsTrue(Info.IsData);
  Assert.AreEqual(1, Info.Size);
end;

procedure TDisassemblerModern64Tests.ValidGroup1;
begin
  Check('f3 0f 01 ec', 'uiret', 'UINTR');
  Check('f3 0f 01 ed', 'testui', 'UINTR');
  Check('f3 0f 01 ee', 'clui', 'UINTR');
  Check('f3 0f 01 ef', 'stui', 'UINTR');
  Check('f3 0f c7 f0', 'senduipi', 'UINTR');
  Check('f3 0f c7 f1', 'senduipi', 'UINTR');
  Check('f3 0f c7 f2', 'senduipi', 'UINTR');
  Check('f3 0f c7 f3', 'senduipi', 'UINTR');
  Check('f3 0f c7 f4', 'senduipi', 'UINTR');
  Check('f3 0f c7 f5', 'senduipi', 'UINTR');
  Check('f3 0f c7 f6', 'senduipi', 'UINTR');
  Check('f3 0f c7 f7', 'senduipi', 'UINTR');
  Check('f3 41 0f c7 f0', 'senduipi', 'UINTR');
  Check('f3 41 0f c7 f1', 'senduipi', 'UINTR');
  Check('f3 41 0f c7 f2', 'senduipi', 'UINTR');
  Check('f3 41 0f c7 f3', 'senduipi', 'UINTR');
  Check('f3 41 0f c7 f4', 'senduipi', 'UINTR');
  Check('f3 41 0f c7 f5', 'senduipi', 'UINTR');
  Check('f3 41 0f c7 f6', 'senduipi', 'UINTR');
  Check('f3 41 0f c7 f7', 'senduipi', 'UINTR');
  Check('f3 0f 3a f0 c0 00', 'hreset', 'HRESET');
  Check('f3 0f 3a f0 c0 01', 'hreset', 'HRESET');
  Check('f3 0f 3a f0 c0 02', 'hreset', 'HRESET');
  Check('f3 0f 3a f0 c0 03', 'hreset', 'HRESET');
end;

procedure TDisassemblerModern64Tests.ValidGroup2;
begin
  Check('f3 0f 3a f0 c0 07', 'hreset', 'HRESET');
  Check('f3 0f 3a f0 c0 0f', 'hreset', 'HRESET');
  Check('f3 0f 3a f0 c0 10', 'hreset', 'HRESET');
  Check('f3 0f 3a f0 c0 1f', 'hreset', 'HRESET');
  Check('f3 0f 3a f0 c0 3f', 'hreset', 'HRESET');
  Check('f3 0f 3a f0 c0 40', 'hreset', 'HRESET');
  Check('f3 0f 3a f0 c0 41', 'hreset', 'HRESET');
  Check('f3 0f 3a f0 c0 7f', 'hreset', 'HRESET');
  Check('f3 0f 3a f0 c0 80', 'hreset', 'HRESET');
  Check('f3 0f 3a f0 c0 81', 'hreset', 'HRESET');
  Check('f3 0f 3a f0 c0 fe', 'hreset', 'HRESET');
  Check('f3 0f 3a f0 c0 ff', 'hreset', 'HRESET');
  Check('f2 0f 01 c6', 'rdmsrlist', 'MSRLIST');
  Check('f3 0f 01 c6', 'wrmsrlist', 'MSRLIST');
  Check('f2 0f 00 f0', 'lkgs', 'LKGS');
  Check('f2 0f 00 f1', 'lkgs', 'LKGS');
  Check('f2 0f 00 f2', 'lkgs', 'LKGS');
  Check('f2 0f 00 f3', 'lkgs', 'LKGS');
  Check('f2 0f 00 f4', 'lkgs', 'LKGS');
  Check('f2 0f 00 f5', 'lkgs', 'LKGS');
  Check('f2 0f 00 f6', 'lkgs', 'LKGS');
  Check('f2 0f 00 f7', 'lkgs', 'LKGS');
  Check('f2 41 0f 00 f0', 'lkgs', 'LKGS');
  Check('f2 41 0f 00 f1', 'lkgs', 'LKGS');
end;

procedure TDisassemblerModern64Tests.ValidGroup3;
begin
  Check('f2 41 0f 00 f2', 'lkgs', 'LKGS');
  Check('f2 41 0f 00 f3', 'lkgs', 'LKGS');
  Check('f2 41 0f 00 f4', 'lkgs', 'LKGS');
  Check('f2 41 0f 00 f5', 'lkgs', 'LKGS');
  Check('f2 41 0f 00 f6', 'lkgs', 'LKGS');
  Check('f2 41 0f 00 f7', 'lkgs', 'LKGS');
  Check('f2 0f 00 30', 'lkgs', 'LKGS');
  Check('f2 0f 00 73 20', 'lkgs', 'LKGS');
  Check('f2 43 0f 00 74 8c 30', 'lkgs', 'LKGS');
  Check('f2 41 0f 00 75 e0', 'lkgs', 'LKGS');
  Check('f2 0f 00 35 34 12 00 00', 'lkgs', 'LKGS');
  Check('f2 0f 00 74 48 40', 'lkgs', 'LKGS');
  Check('f2 41 0f 00 74 d0 a0', 'lkgs', 'LKGS');
  Check('f2 0f 00 b0 78 56 34 12', 'lkgs', 'LKGS');
  Check('67 f2 0f 00 30', 'lkgs', 'LKGS');
  Check('67 f2 0f 00 74 91 20', 'lkgs', 'LKGS');
  Check('67 f2 43 0f 00 74 48 30', 'lkgs', 'LKGS');
  Check('0f 38 fc 08', 'aadd', 'RAO-INT');
  Check('0f 38 fc 4b 20', 'aadd', 'RAO-INT');
  Check('43 0f 38 fc 4c 8c 30', 'aadd', 'RAO-INT');
  Check('41 0f 38 fc 4d e0', 'aadd', 'RAO-INT');
  Check('0f 38 fc 0d 34 12 00 00', 'aadd', 'RAO-INT');
  Check('0f 38 fc 4c 48 40', 'aadd', 'RAO-INT');
  Check('41 0f 38 fc 4c d0 a0', 'aadd', 'RAO-INT');
end;

procedure TDisassemblerModern64Tests.ValidGroup4;
begin
  Check('0f 38 fc 88 78 56 34 12', 'aadd', 'RAO-INT');
  Check('67 0f 38 fc 08', 'aadd', 'RAO-INT');
  Check('67 0f 38 fc 4c 91 20', 'aadd', 'RAO-INT');
  Check('67 43 0f 38 fc 4c 48 30', 'aadd', 'RAO-INT');
  Check('4c 0f 38 fc 08', 'aadd', 'RAO-INT');
  Check('4c 0f 38 fc 4b 20', 'aadd', 'RAO-INT');
  Check('4f 0f 38 fc 4c 8c 30', 'aadd', 'RAO-INT');
  Check('4d 0f 38 fc 4d e0', 'aadd', 'RAO-INT');
  Check('4c 0f 38 fc 0d 34 12 00 00', 'aadd', 'RAO-INT');
  Check('4c 0f 38 fc 4c 48 40', 'aadd', 'RAO-INT');
  Check('4d 0f 38 fc 4c d0 a0', 'aadd', 'RAO-INT');
  Check('4c 0f 38 fc 88 78 56 34 12', 'aadd', 'RAO-INT');
  Check('67 4c 0f 38 fc 08', 'aadd', 'RAO-INT');
  Check('67 4c 0f 38 fc 4c 91 20', 'aadd', 'RAO-INT');
  Check('67 4f 0f 38 fc 4c 48 30', 'aadd', 'RAO-INT');
  Check('66 0f 38 fc 08', 'aand', 'RAO-INT');
  Check('66 0f 38 fc 4b 20', 'aand', 'RAO-INT');
  Check('66 43 0f 38 fc 4c 8c 30', 'aand', 'RAO-INT');
  Check('66 41 0f 38 fc 4d e0', 'aand', 'RAO-INT');
  Check('66 0f 38 fc 0d 34 12 00 00', 'aand', 'RAO-INT');
  Check('66 0f 38 fc 4c 48 40', 'aand', 'RAO-INT');
  Check('66 41 0f 38 fc 4c d0 a0', 'aand', 'RAO-INT');
  Check('66 0f 38 fc 88 78 56 34 12', 'aand', 'RAO-INT');
  Check('67 66 0f 38 fc 08', 'aand', 'RAO-INT');
end;

procedure TDisassemblerModern64Tests.ValidGroup5;
begin
  Check('67 66 0f 38 fc 4c 91 20', 'aand', 'RAO-INT');
  Check('67 66 43 0f 38 fc 4c 48 30', 'aand', 'RAO-INT');
  Check('66 4c 0f 38 fc 08', 'aand', 'RAO-INT');
  Check('66 4c 0f 38 fc 4b 20', 'aand', 'RAO-INT');
  Check('66 4f 0f 38 fc 4c 8c 30', 'aand', 'RAO-INT');
  Check('66 4d 0f 38 fc 4d e0', 'aand', 'RAO-INT');
  Check('66 4c 0f 38 fc 0d 34 12 00 00', 'aand', 'RAO-INT');
  Check('66 4c 0f 38 fc 4c 48 40', 'aand', 'RAO-INT');
  Check('66 4d 0f 38 fc 4c d0 a0', 'aand', 'RAO-INT');
  Check('66 4c 0f 38 fc 88 78 56 34 12', 'aand', 'RAO-INT');
  Check('67 66 4c 0f 38 fc 08', 'aand', 'RAO-INT');
  Check('67 66 4c 0f 38 fc 4c 91 20', 'aand', 'RAO-INT');
  Check('67 66 4f 0f 38 fc 4c 48 30', 'aand', 'RAO-INT');
  Check('f2 0f 38 fc 08', 'aor', 'RAO-INT');
  Check('f2 0f 38 fc 4b 20', 'aor', 'RAO-INT');
  Check('f2 43 0f 38 fc 4c 8c 30', 'aor', 'RAO-INT');
  Check('f2 41 0f 38 fc 4d e0', 'aor', 'RAO-INT');
  Check('f2 0f 38 fc 0d 34 12 00 00', 'aor', 'RAO-INT');
  Check('f2 0f 38 fc 4c 48 40', 'aor', 'RAO-INT');
  Check('f2 41 0f 38 fc 4c d0 a0', 'aor', 'RAO-INT');
  Check('f2 0f 38 fc 88 78 56 34 12', 'aor', 'RAO-INT');
  Check('67 f2 0f 38 fc 08', 'aor', 'RAO-INT');
  Check('67 f2 0f 38 fc 4c 91 20', 'aor', 'RAO-INT');
  Check('67 f2 43 0f 38 fc 4c 48 30', 'aor', 'RAO-INT');
end;

procedure TDisassemblerModern64Tests.ValidGroup6;
begin
  Check('f2 4c 0f 38 fc 08', 'aor', 'RAO-INT');
  Check('f2 4c 0f 38 fc 4b 20', 'aor', 'RAO-INT');
  Check('f2 4f 0f 38 fc 4c 8c 30', 'aor', 'RAO-INT');
  Check('f2 4d 0f 38 fc 4d e0', 'aor', 'RAO-INT');
  Check('f2 4c 0f 38 fc 0d 34 12 00 00', 'aor', 'RAO-INT');
  Check('f2 4c 0f 38 fc 4c 48 40', 'aor', 'RAO-INT');
  Check('f2 4d 0f 38 fc 4c d0 a0', 'aor', 'RAO-INT');
  Check('f2 4c 0f 38 fc 88 78 56 34 12', 'aor', 'RAO-INT');
  Check('67 f2 4c 0f 38 fc 08', 'aor', 'RAO-INT');
  Check('67 f2 4c 0f 38 fc 4c 91 20', 'aor', 'RAO-INT');
  Check('67 f2 4f 0f 38 fc 4c 48 30', 'aor', 'RAO-INT');
  Check('f3 0f 38 fc 08', 'axor', 'RAO-INT');
  Check('f3 0f 38 fc 4b 20', 'axor', 'RAO-INT');
  Check('f3 43 0f 38 fc 4c 8c 30', 'axor', 'RAO-INT');
  Check('f3 41 0f 38 fc 4d e0', 'axor', 'RAO-INT');
  Check('f3 0f 38 fc 0d 34 12 00 00', 'axor', 'RAO-INT');
  Check('f3 0f 38 fc 4c 48 40', 'axor', 'RAO-INT');
  Check('f3 41 0f 38 fc 4c d0 a0', 'axor', 'RAO-INT');
  Check('f3 0f 38 fc 88 78 56 34 12', 'axor', 'RAO-INT');
  Check('67 f3 0f 38 fc 08', 'axor', 'RAO-INT');
  Check('67 f3 0f 38 fc 4c 91 20', 'axor', 'RAO-INT');
  Check('67 f3 43 0f 38 fc 4c 48 30', 'axor', 'RAO-INT');
  Check('f3 4c 0f 38 fc 08', 'axor', 'RAO-INT');
  Check('f3 4c 0f 38 fc 4b 20', 'axor', 'RAO-INT');
end;

procedure TDisassemblerModern64Tests.ValidGroup7;
begin
  Check('f3 4f 0f 38 fc 4c 8c 30', 'axor', 'RAO-INT');
  Check('f3 4d 0f 38 fc 4d e0', 'axor', 'RAO-INT');
  Check('f3 4c 0f 38 fc 0d 34 12 00 00', 'axor', 'RAO-INT');
  Check('f3 4c 0f 38 fc 4c 48 40', 'axor', 'RAO-INT');
  Check('f3 4d 0f 38 fc 4c d0 a0', 'axor', 'RAO-INT');
  Check('f3 4c 0f 38 fc 88 78 56 34 12', 'axor', 'RAO-INT');
  Check('67 f3 4c 0f 38 fc 08', 'axor', 'RAO-INT');
  Check('67 f3 4c 0f 38 fc 4c 91 20', 'axor', 'RAO-INT');
  Check('67 f3 4f 0f 38 fc 4c 48 30', 'axor', 'RAO-INT');
  Check('c4 e2 69 e0 08', 'cmpoxadd', 'CMPCCXADD');
  Check('c4 e2 69 e0 4b 20', 'cmpoxadd', 'CMPCCXADD');
  Check('c4 82 69 e0 4c 8c 30', 'cmpoxadd', 'CMPCCXADD');
  Check('c4 c2 69 e0 4d e0', 'cmpoxadd', 'CMPCCXADD');
  Check('c4 e2 69 e0 0d 34 12 00 00', 'cmpoxadd', 'CMPCCXADD');
  Check('c4 e2 69 e0 4c 48 40', 'cmpoxadd', 'CMPCCXADD');
  Check('c4 c2 69 e0 4c d0 a0', 'cmpoxadd', 'CMPCCXADD');
  Check('c4 e2 69 e0 88 78 56 34 12', 'cmpoxadd', 'CMPCCXADD');
  Check('67 c4 e2 69 e0 08', 'cmpoxadd', 'CMPCCXADD');
  Check('67 c4 e2 69 e0 4c 91 20', 'cmpoxadd', 'CMPCCXADD');
  Check('67 c4 82 69 e0 4c 48 30', 'cmpoxadd', 'CMPCCXADD');
  Check('c4 62 a9 e0 08', 'cmpoxadd', 'CMPCCXADD');
  Check('c4 62 a9 e0 4b 20', 'cmpoxadd', 'CMPCCXADD');
  Check('c4 02 a9 e0 4c 8c 30', 'cmpoxadd', 'CMPCCXADD');
  Check('c4 42 a9 e0 4d e0', 'cmpoxadd', 'CMPCCXADD');
end;

procedure TDisassemblerModern64Tests.ValidGroup8;
begin
  Check('c4 62 a9 e0 0d 34 12 00 00', 'cmpoxadd', 'CMPCCXADD');
  Check('c4 62 a9 e0 4c 48 40', 'cmpoxadd', 'CMPCCXADD');
  Check('c4 42 a9 e0 4c d0 a0', 'cmpoxadd', 'CMPCCXADD');
  Check('c4 62 a9 e0 88 78 56 34 12', 'cmpoxadd', 'CMPCCXADD');
  Check('67 c4 62 a9 e0 08', 'cmpoxadd', 'CMPCCXADD');
  Check('67 c4 62 a9 e0 4c 91 20', 'cmpoxadd', 'CMPCCXADD');
  Check('67 c4 02 a9 e0 4c 48 30', 'cmpoxadd', 'CMPCCXADD');
  Check('c4 e2 69 e1 08', 'cmpnoxadd', 'CMPCCXADD');
  Check('c4 e2 69 e1 4b 20', 'cmpnoxadd', 'CMPCCXADD');
  Check('c4 82 69 e1 4c 8c 30', 'cmpnoxadd', 'CMPCCXADD');
  Check('c4 c2 69 e1 4d e0', 'cmpnoxadd', 'CMPCCXADD');
  Check('c4 e2 69 e1 0d 34 12 00 00', 'cmpnoxadd', 'CMPCCXADD');
  Check('c4 e2 69 e1 4c 48 40', 'cmpnoxadd', 'CMPCCXADD');
  Check('c4 c2 69 e1 4c d0 a0', 'cmpnoxadd', 'CMPCCXADD');
  Check('c4 e2 69 e1 88 78 56 34 12', 'cmpnoxadd', 'CMPCCXADD');
  Check('67 c4 e2 69 e1 08', 'cmpnoxadd', 'CMPCCXADD');
  Check('67 c4 e2 69 e1 4c 91 20', 'cmpnoxadd', 'CMPCCXADD');
  Check('67 c4 82 69 e1 4c 48 30', 'cmpnoxadd', 'CMPCCXADD');
  Check('c4 62 a9 e1 08', 'cmpnoxadd', 'CMPCCXADD');
  Check('c4 62 a9 e1 4b 20', 'cmpnoxadd', 'CMPCCXADD');
  Check('c4 02 a9 e1 4c 8c 30', 'cmpnoxadd', 'CMPCCXADD');
  Check('c4 42 a9 e1 4d e0', 'cmpnoxadd', 'CMPCCXADD');
  Check('c4 62 a9 e1 0d 34 12 00 00', 'cmpnoxadd', 'CMPCCXADD');
  Check('c4 62 a9 e1 4c 48 40', 'cmpnoxadd', 'CMPCCXADD');
end;

procedure TDisassemblerModern64Tests.ValidGroup9;
begin
  Check('c4 42 a9 e1 4c d0 a0', 'cmpnoxadd', 'CMPCCXADD');
  Check('c4 62 a9 e1 88 78 56 34 12', 'cmpnoxadd', 'CMPCCXADD');
  Check('67 c4 62 a9 e1 08', 'cmpnoxadd', 'CMPCCXADD');
  Check('67 c4 62 a9 e1 4c 91 20', 'cmpnoxadd', 'CMPCCXADD');
  Check('67 c4 02 a9 e1 4c 48 30', 'cmpnoxadd', 'CMPCCXADD');
  Check('c4 e2 69 e2 08', 'cmpbxadd', 'CMPCCXADD');
  Check('c4 e2 69 e2 4b 20', 'cmpbxadd', 'CMPCCXADD');
  Check('c4 82 69 e2 4c 8c 30', 'cmpbxadd', 'CMPCCXADD');
  Check('c4 c2 69 e2 4d e0', 'cmpbxadd', 'CMPCCXADD');
  Check('c4 e2 69 e2 0d 34 12 00 00', 'cmpbxadd', 'CMPCCXADD');
  Check('c4 e2 69 e2 4c 48 40', 'cmpbxadd', 'CMPCCXADD');
  Check('c4 c2 69 e2 4c d0 a0', 'cmpbxadd', 'CMPCCXADD');
  Check('c4 e2 69 e2 88 78 56 34 12', 'cmpbxadd', 'CMPCCXADD');
  Check('67 c4 e2 69 e2 08', 'cmpbxadd', 'CMPCCXADD');
  Check('67 c4 e2 69 e2 4c 91 20', 'cmpbxadd', 'CMPCCXADD');
  Check('67 c4 82 69 e2 4c 48 30', 'cmpbxadd', 'CMPCCXADD');
  Check('c4 62 a9 e2 08', 'cmpbxadd', 'CMPCCXADD');
  Check('c4 62 a9 e2 4b 20', 'cmpbxadd', 'CMPCCXADD');
  Check('c4 02 a9 e2 4c 8c 30', 'cmpbxadd', 'CMPCCXADD');
  Check('c4 42 a9 e2 4d e0', 'cmpbxadd', 'CMPCCXADD');
  Check('c4 62 a9 e2 0d 34 12 00 00', 'cmpbxadd', 'CMPCCXADD');
  Check('c4 62 a9 e2 4c 48 40', 'cmpbxadd', 'CMPCCXADD');
  Check('c4 42 a9 e2 4c d0 a0', 'cmpbxadd', 'CMPCCXADD');
  Check('c4 62 a9 e2 88 78 56 34 12', 'cmpbxadd', 'CMPCCXADD');
end;

procedure TDisassemblerModern64Tests.ValidGroup10;
begin
  Check('67 c4 62 a9 e2 08', 'cmpbxadd', 'CMPCCXADD');
  Check('67 c4 62 a9 e2 4c 91 20', 'cmpbxadd', 'CMPCCXADD');
  Check('67 c4 02 a9 e2 4c 48 30', 'cmpbxadd', 'CMPCCXADD');
  Check('c4 e2 69 e3 08', 'cmpaexadd', 'CMPCCXADD');
  Check('c4 e2 69 e3 4b 20', 'cmpaexadd', 'CMPCCXADD');
  Check('c4 82 69 e3 4c 8c 30', 'cmpaexadd', 'CMPCCXADD');
  Check('c4 c2 69 e3 4d e0', 'cmpaexadd', 'CMPCCXADD');
  Check('c4 e2 69 e3 0d 34 12 00 00', 'cmpaexadd', 'CMPCCXADD');
  Check('c4 e2 69 e3 4c 48 40', 'cmpaexadd', 'CMPCCXADD');
  Check('c4 c2 69 e3 4c d0 a0', 'cmpaexadd', 'CMPCCXADD');
  Check('c4 e2 69 e3 88 78 56 34 12', 'cmpaexadd', 'CMPCCXADD');
  Check('67 c4 e2 69 e3 08', 'cmpaexadd', 'CMPCCXADD');
  Check('67 c4 e2 69 e3 4c 91 20', 'cmpaexadd', 'CMPCCXADD');
  Check('67 c4 82 69 e3 4c 48 30', 'cmpaexadd', 'CMPCCXADD');
  Check('c4 62 a9 e3 08', 'cmpaexadd', 'CMPCCXADD');
  Check('c4 62 a9 e3 4b 20', 'cmpaexadd', 'CMPCCXADD');
  Check('c4 02 a9 e3 4c 8c 30', 'cmpaexadd', 'CMPCCXADD');
  Check('c4 42 a9 e3 4d e0', 'cmpaexadd', 'CMPCCXADD');
  Check('c4 62 a9 e3 0d 34 12 00 00', 'cmpaexadd', 'CMPCCXADD');
  Check('c4 62 a9 e3 4c 48 40', 'cmpaexadd', 'CMPCCXADD');
  Check('c4 42 a9 e3 4c d0 a0', 'cmpaexadd', 'CMPCCXADD');
  Check('c4 62 a9 e3 88 78 56 34 12', 'cmpaexadd', 'CMPCCXADD');
  Check('67 c4 62 a9 e3 08', 'cmpaexadd', 'CMPCCXADD');
  Check('67 c4 62 a9 e3 4c 91 20', 'cmpaexadd', 'CMPCCXADD');
end;

procedure TDisassemblerModern64Tests.ValidGroup11;
begin
  Check('67 c4 02 a9 e3 4c 48 30', 'cmpaexadd', 'CMPCCXADD');
  Check('c4 e2 69 e4 08', 'cmpexadd', 'CMPCCXADD');
  Check('c4 e2 69 e4 4b 20', 'cmpexadd', 'CMPCCXADD');
  Check('c4 82 69 e4 4c 8c 30', 'cmpexadd', 'CMPCCXADD');
  Check('c4 c2 69 e4 4d e0', 'cmpexadd', 'CMPCCXADD');
  Check('c4 e2 69 e4 0d 34 12 00 00', 'cmpexadd', 'CMPCCXADD');
  Check('c4 e2 69 e4 4c 48 40', 'cmpexadd', 'CMPCCXADD');
  Check('c4 c2 69 e4 4c d0 a0', 'cmpexadd', 'CMPCCXADD');
  Check('c4 e2 69 e4 88 78 56 34 12', 'cmpexadd', 'CMPCCXADD');
  Check('67 c4 e2 69 e4 08', 'cmpexadd', 'CMPCCXADD');
  Check('67 c4 e2 69 e4 4c 91 20', 'cmpexadd', 'CMPCCXADD');
  Check('67 c4 82 69 e4 4c 48 30', 'cmpexadd', 'CMPCCXADD');
  Check('c4 62 a9 e4 08', 'cmpexadd', 'CMPCCXADD');
  Check('c4 62 a9 e4 4b 20', 'cmpexadd', 'CMPCCXADD');
  Check('c4 02 a9 e4 4c 8c 30', 'cmpexadd', 'CMPCCXADD');
  Check('c4 42 a9 e4 4d e0', 'cmpexadd', 'CMPCCXADD');
  Check('c4 62 a9 e4 0d 34 12 00 00', 'cmpexadd', 'CMPCCXADD');
  Check('c4 62 a9 e4 4c 48 40', 'cmpexadd', 'CMPCCXADD');
  Check('c4 42 a9 e4 4c d0 a0', 'cmpexadd', 'CMPCCXADD');
  Check('c4 62 a9 e4 88 78 56 34 12', 'cmpexadd', 'CMPCCXADD');
  Check('67 c4 62 a9 e4 08', 'cmpexadd', 'CMPCCXADD');
  Check('67 c4 62 a9 e4 4c 91 20', 'cmpexadd', 'CMPCCXADD');
  Check('67 c4 02 a9 e4 4c 48 30', 'cmpexadd', 'CMPCCXADD');
  Check('c4 e2 69 e5 08', 'cmpnexadd', 'CMPCCXADD');
end;

procedure TDisassemblerModern64Tests.ValidGroup12;
begin
  Check('c4 e2 69 e5 4b 20', 'cmpnexadd', 'CMPCCXADD');
  Check('c4 82 69 e5 4c 8c 30', 'cmpnexadd', 'CMPCCXADD');
  Check('c4 c2 69 e5 4d e0', 'cmpnexadd', 'CMPCCXADD');
  Check('c4 e2 69 e5 0d 34 12 00 00', 'cmpnexadd', 'CMPCCXADD');
  Check('c4 e2 69 e5 4c 48 40', 'cmpnexadd', 'CMPCCXADD');
  Check('c4 c2 69 e5 4c d0 a0', 'cmpnexadd', 'CMPCCXADD');
  Check('c4 e2 69 e5 88 78 56 34 12', 'cmpnexadd', 'CMPCCXADD');
  Check('67 c4 e2 69 e5 08', 'cmpnexadd', 'CMPCCXADD');
  Check('67 c4 e2 69 e5 4c 91 20', 'cmpnexadd', 'CMPCCXADD');
  Check('67 c4 82 69 e5 4c 48 30', 'cmpnexadd', 'CMPCCXADD');
  Check('c4 62 a9 e5 08', 'cmpnexadd', 'CMPCCXADD');
  Check('c4 62 a9 e5 4b 20', 'cmpnexadd', 'CMPCCXADD');
  Check('c4 02 a9 e5 4c 8c 30', 'cmpnexadd', 'CMPCCXADD');
  Check('c4 42 a9 e5 4d e0', 'cmpnexadd', 'CMPCCXADD');
  Check('c4 62 a9 e5 0d 34 12 00 00', 'cmpnexadd', 'CMPCCXADD');
  Check('c4 62 a9 e5 4c 48 40', 'cmpnexadd', 'CMPCCXADD');
  Check('c4 42 a9 e5 4c d0 a0', 'cmpnexadd', 'CMPCCXADD');
  Check('c4 62 a9 e5 88 78 56 34 12', 'cmpnexadd', 'CMPCCXADD');
  Check('67 c4 62 a9 e5 08', 'cmpnexadd', 'CMPCCXADD');
  Check('67 c4 62 a9 e5 4c 91 20', 'cmpnexadd', 'CMPCCXADD');
  Check('67 c4 02 a9 e5 4c 48 30', 'cmpnexadd', 'CMPCCXADD');
  Check('c4 e2 69 e6 08', 'cmpbexadd', 'CMPCCXADD');
  Check('c4 e2 69 e6 4b 20', 'cmpbexadd', 'CMPCCXADD');
  Check('c4 82 69 e6 4c 8c 30', 'cmpbexadd', 'CMPCCXADD');
end;

procedure TDisassemblerModern64Tests.ValidGroup13;
begin
  Check('c4 c2 69 e6 4d e0', 'cmpbexadd', 'CMPCCXADD');
  Check('c4 e2 69 e6 0d 34 12 00 00', 'cmpbexadd', 'CMPCCXADD');
  Check('c4 e2 69 e6 4c 48 40', 'cmpbexadd', 'CMPCCXADD');
  Check('c4 c2 69 e6 4c d0 a0', 'cmpbexadd', 'CMPCCXADD');
  Check('c4 e2 69 e6 88 78 56 34 12', 'cmpbexadd', 'CMPCCXADD');
  Check('67 c4 e2 69 e6 08', 'cmpbexadd', 'CMPCCXADD');
  Check('67 c4 e2 69 e6 4c 91 20', 'cmpbexadd', 'CMPCCXADD');
  Check('67 c4 82 69 e6 4c 48 30', 'cmpbexadd', 'CMPCCXADD');
  Check('c4 62 a9 e6 08', 'cmpbexadd', 'CMPCCXADD');
  Check('c4 62 a9 e6 4b 20', 'cmpbexadd', 'CMPCCXADD');
  Check('c4 02 a9 e6 4c 8c 30', 'cmpbexadd', 'CMPCCXADD');
  Check('c4 42 a9 e6 4d e0', 'cmpbexadd', 'CMPCCXADD');
  Check('c4 62 a9 e6 0d 34 12 00 00', 'cmpbexadd', 'CMPCCXADD');
  Check('c4 62 a9 e6 4c 48 40', 'cmpbexadd', 'CMPCCXADD');
  Check('c4 42 a9 e6 4c d0 a0', 'cmpbexadd', 'CMPCCXADD');
  Check('c4 62 a9 e6 88 78 56 34 12', 'cmpbexadd', 'CMPCCXADD');
  Check('67 c4 62 a9 e6 08', 'cmpbexadd', 'CMPCCXADD');
  Check('67 c4 62 a9 e6 4c 91 20', 'cmpbexadd', 'CMPCCXADD');
  Check('67 c4 02 a9 e6 4c 48 30', 'cmpbexadd', 'CMPCCXADD');
  Check('c4 e2 69 e7 08', 'cmpaxadd', 'CMPCCXADD');
  Check('c4 e2 69 e7 4b 20', 'cmpaxadd', 'CMPCCXADD');
  Check('c4 82 69 e7 4c 8c 30', 'cmpaxadd', 'CMPCCXADD');
  Check('c4 c2 69 e7 4d e0', 'cmpaxadd', 'CMPCCXADD');
  Check('c4 e2 69 e7 0d 34 12 00 00', 'cmpaxadd', 'CMPCCXADD');
end;

procedure TDisassemblerModern64Tests.ValidGroup14;
begin
  Check('c4 e2 69 e7 4c 48 40', 'cmpaxadd', 'CMPCCXADD');
  Check('c4 c2 69 e7 4c d0 a0', 'cmpaxadd', 'CMPCCXADD');
  Check('c4 e2 69 e7 88 78 56 34 12', 'cmpaxadd', 'CMPCCXADD');
  Check('67 c4 e2 69 e7 08', 'cmpaxadd', 'CMPCCXADD');
  Check('67 c4 e2 69 e7 4c 91 20', 'cmpaxadd', 'CMPCCXADD');
  Check('67 c4 82 69 e7 4c 48 30', 'cmpaxadd', 'CMPCCXADD');
  Check('c4 62 a9 e7 08', 'cmpaxadd', 'CMPCCXADD');
  Check('c4 62 a9 e7 4b 20', 'cmpaxadd', 'CMPCCXADD');
  Check('c4 02 a9 e7 4c 8c 30', 'cmpaxadd', 'CMPCCXADD');
  Check('c4 42 a9 e7 4d e0', 'cmpaxadd', 'CMPCCXADD');
  Check('c4 62 a9 e7 0d 34 12 00 00', 'cmpaxadd', 'CMPCCXADD');
  Check('c4 62 a9 e7 4c 48 40', 'cmpaxadd', 'CMPCCXADD');
  Check('c4 42 a9 e7 4c d0 a0', 'cmpaxadd', 'CMPCCXADD');
  Check('c4 62 a9 e7 88 78 56 34 12', 'cmpaxadd', 'CMPCCXADD');
  Check('67 c4 62 a9 e7 08', 'cmpaxadd', 'CMPCCXADD');
  Check('67 c4 62 a9 e7 4c 91 20', 'cmpaxadd', 'CMPCCXADD');
  Check('67 c4 02 a9 e7 4c 48 30', 'cmpaxadd', 'CMPCCXADD');
  Check('c4 e2 69 e8 08', 'cmpsxadd', 'CMPCCXADD');
  Check('c4 e2 69 e8 4b 20', 'cmpsxadd', 'CMPCCXADD');
  Check('c4 82 69 e8 4c 8c 30', 'cmpsxadd', 'CMPCCXADD');
  Check('c4 c2 69 e8 4d e0', 'cmpsxadd', 'CMPCCXADD');
  Check('c4 e2 69 e8 0d 34 12 00 00', 'cmpsxadd', 'CMPCCXADD');
  Check('c4 e2 69 e8 4c 48 40', 'cmpsxadd', 'CMPCCXADD');
  Check('c4 c2 69 e8 4c d0 a0', 'cmpsxadd', 'CMPCCXADD');
end;

procedure TDisassemblerModern64Tests.ValidGroup15;
begin
  Check('c4 e2 69 e8 88 78 56 34 12', 'cmpsxadd', 'CMPCCXADD');
  Check('67 c4 e2 69 e8 08', 'cmpsxadd', 'CMPCCXADD');
  Check('67 c4 e2 69 e8 4c 91 20', 'cmpsxadd', 'CMPCCXADD');
  Check('67 c4 82 69 e8 4c 48 30', 'cmpsxadd', 'CMPCCXADD');
  Check('c4 62 a9 e8 08', 'cmpsxadd', 'CMPCCXADD');
  Check('c4 62 a9 e8 4b 20', 'cmpsxadd', 'CMPCCXADD');
  Check('c4 02 a9 e8 4c 8c 30', 'cmpsxadd', 'CMPCCXADD');
  Check('c4 42 a9 e8 4d e0', 'cmpsxadd', 'CMPCCXADD');
  Check('c4 62 a9 e8 0d 34 12 00 00', 'cmpsxadd', 'CMPCCXADD');
  Check('c4 62 a9 e8 4c 48 40', 'cmpsxadd', 'CMPCCXADD');
  Check('c4 42 a9 e8 4c d0 a0', 'cmpsxadd', 'CMPCCXADD');
  Check('c4 62 a9 e8 88 78 56 34 12', 'cmpsxadd', 'CMPCCXADD');
  Check('67 c4 62 a9 e8 08', 'cmpsxadd', 'CMPCCXADD');
  Check('67 c4 62 a9 e8 4c 91 20', 'cmpsxadd', 'CMPCCXADD');
  Check('67 c4 02 a9 e8 4c 48 30', 'cmpsxadd', 'CMPCCXADD');
  Check('c4 e2 69 e9 08', 'cmpnsxadd', 'CMPCCXADD');
  Check('c4 e2 69 e9 4b 20', 'cmpnsxadd', 'CMPCCXADD');
  Check('c4 82 69 e9 4c 8c 30', 'cmpnsxadd', 'CMPCCXADD');
  Check('c4 c2 69 e9 4d e0', 'cmpnsxadd', 'CMPCCXADD');
  Check('c4 e2 69 e9 0d 34 12 00 00', 'cmpnsxadd', 'CMPCCXADD');
  Check('c4 e2 69 e9 4c 48 40', 'cmpnsxadd', 'CMPCCXADD');
  Check('c4 c2 69 e9 4c d0 a0', 'cmpnsxadd', 'CMPCCXADD');
  Check('c4 e2 69 e9 88 78 56 34 12', 'cmpnsxadd', 'CMPCCXADD');
  Check('67 c4 e2 69 e9 08', 'cmpnsxadd', 'CMPCCXADD');
end;

procedure TDisassemblerModern64Tests.ValidGroup16;
begin
  Check('67 c4 e2 69 e9 4c 91 20', 'cmpnsxadd', 'CMPCCXADD');
  Check('67 c4 82 69 e9 4c 48 30', 'cmpnsxadd', 'CMPCCXADD');
  Check('c4 62 a9 e9 08', 'cmpnsxadd', 'CMPCCXADD');
  Check('c4 62 a9 e9 4b 20', 'cmpnsxadd', 'CMPCCXADD');
  Check('c4 02 a9 e9 4c 8c 30', 'cmpnsxadd', 'CMPCCXADD');
  Check('c4 42 a9 e9 4d e0', 'cmpnsxadd', 'CMPCCXADD');
  Check('c4 62 a9 e9 0d 34 12 00 00', 'cmpnsxadd', 'CMPCCXADD');
  Check('c4 62 a9 e9 4c 48 40', 'cmpnsxadd', 'CMPCCXADD');
  Check('c4 42 a9 e9 4c d0 a0', 'cmpnsxadd', 'CMPCCXADD');
  Check('c4 62 a9 e9 88 78 56 34 12', 'cmpnsxadd', 'CMPCCXADD');
  Check('67 c4 62 a9 e9 08', 'cmpnsxadd', 'CMPCCXADD');
  Check('67 c4 62 a9 e9 4c 91 20', 'cmpnsxadd', 'CMPCCXADD');
  Check('67 c4 02 a9 e9 4c 48 30', 'cmpnsxadd', 'CMPCCXADD');
  Check('c4 e2 69 ea 08', 'cmppxadd', 'CMPCCXADD');
  Check('c4 e2 69 ea 4b 20', 'cmppxadd', 'CMPCCXADD');
  Check('c4 82 69 ea 4c 8c 30', 'cmppxadd', 'CMPCCXADD');
  Check('c4 c2 69 ea 4d e0', 'cmppxadd', 'CMPCCXADD');
  Check('c4 e2 69 ea 0d 34 12 00 00', 'cmppxadd', 'CMPCCXADD');
  Check('c4 e2 69 ea 4c 48 40', 'cmppxadd', 'CMPCCXADD');
  Check('c4 c2 69 ea 4c d0 a0', 'cmppxadd', 'CMPCCXADD');
  Check('c4 e2 69 ea 88 78 56 34 12', 'cmppxadd', 'CMPCCXADD');
  Check('67 c4 e2 69 ea 08', 'cmppxadd', 'CMPCCXADD');
  Check('67 c4 e2 69 ea 4c 91 20', 'cmppxadd', 'CMPCCXADD');
  Check('67 c4 82 69 ea 4c 48 30', 'cmppxadd', 'CMPCCXADD');
end;

procedure TDisassemblerModern64Tests.ValidGroup17;
begin
  Check('c4 62 a9 ea 08', 'cmppxadd', 'CMPCCXADD');
  Check('c4 62 a9 ea 4b 20', 'cmppxadd', 'CMPCCXADD');
  Check('c4 02 a9 ea 4c 8c 30', 'cmppxadd', 'CMPCCXADD');
  Check('c4 42 a9 ea 4d e0', 'cmppxadd', 'CMPCCXADD');
  Check('c4 62 a9 ea 0d 34 12 00 00', 'cmppxadd', 'CMPCCXADD');
  Check('c4 62 a9 ea 4c 48 40', 'cmppxadd', 'CMPCCXADD');
  Check('c4 42 a9 ea 4c d0 a0', 'cmppxadd', 'CMPCCXADD');
  Check('c4 62 a9 ea 88 78 56 34 12', 'cmppxadd', 'CMPCCXADD');
  Check('67 c4 62 a9 ea 08', 'cmppxadd', 'CMPCCXADD');
  Check('67 c4 62 a9 ea 4c 91 20', 'cmppxadd', 'CMPCCXADD');
  Check('67 c4 02 a9 ea 4c 48 30', 'cmppxadd', 'CMPCCXADD');
  Check('c4 e2 69 eb 08', 'cmpnpxadd', 'CMPCCXADD');
  Check('c4 e2 69 eb 4b 20', 'cmpnpxadd', 'CMPCCXADD');
  Check('c4 82 69 eb 4c 8c 30', 'cmpnpxadd', 'CMPCCXADD');
  Check('c4 c2 69 eb 4d e0', 'cmpnpxadd', 'CMPCCXADD');
  Check('c4 e2 69 eb 0d 34 12 00 00', 'cmpnpxadd', 'CMPCCXADD');
  Check('c4 e2 69 eb 4c 48 40', 'cmpnpxadd', 'CMPCCXADD');
  Check('c4 c2 69 eb 4c d0 a0', 'cmpnpxadd', 'CMPCCXADD');
  Check('c4 e2 69 eb 88 78 56 34 12', 'cmpnpxadd', 'CMPCCXADD');
  Check('67 c4 e2 69 eb 08', 'cmpnpxadd', 'CMPCCXADD');
  Check('67 c4 e2 69 eb 4c 91 20', 'cmpnpxadd', 'CMPCCXADD');
  Check('67 c4 82 69 eb 4c 48 30', 'cmpnpxadd', 'CMPCCXADD');
  Check('c4 62 a9 eb 08', 'cmpnpxadd', 'CMPCCXADD');
  Check('c4 62 a9 eb 4b 20', 'cmpnpxadd', 'CMPCCXADD');
end;

procedure TDisassemblerModern64Tests.ValidGroup18;
begin
  Check('c4 02 a9 eb 4c 8c 30', 'cmpnpxadd', 'CMPCCXADD');
  Check('c4 42 a9 eb 4d e0', 'cmpnpxadd', 'CMPCCXADD');
  Check('c4 62 a9 eb 0d 34 12 00 00', 'cmpnpxadd', 'CMPCCXADD');
  Check('c4 62 a9 eb 4c 48 40', 'cmpnpxadd', 'CMPCCXADD');
  Check('c4 42 a9 eb 4c d0 a0', 'cmpnpxadd', 'CMPCCXADD');
  Check('c4 62 a9 eb 88 78 56 34 12', 'cmpnpxadd', 'CMPCCXADD');
  Check('67 c4 62 a9 eb 08', 'cmpnpxadd', 'CMPCCXADD');
  Check('67 c4 62 a9 eb 4c 91 20', 'cmpnpxadd', 'CMPCCXADD');
  Check('67 c4 02 a9 eb 4c 48 30', 'cmpnpxadd', 'CMPCCXADD');
  Check('c4 e2 69 ec 08', 'cmplxadd', 'CMPCCXADD');
  Check('c4 e2 69 ec 4b 20', 'cmplxadd', 'CMPCCXADD');
  Check('c4 82 69 ec 4c 8c 30', 'cmplxadd', 'CMPCCXADD');
  Check('c4 c2 69 ec 4d e0', 'cmplxadd', 'CMPCCXADD');
  Check('c4 e2 69 ec 0d 34 12 00 00', 'cmplxadd', 'CMPCCXADD');
  Check('c4 e2 69 ec 4c 48 40', 'cmplxadd', 'CMPCCXADD');
  Check('c4 c2 69 ec 4c d0 a0', 'cmplxadd', 'CMPCCXADD');
  Check('c4 e2 69 ec 88 78 56 34 12', 'cmplxadd', 'CMPCCXADD');
  Check('67 c4 e2 69 ec 08', 'cmplxadd', 'CMPCCXADD');
  Check('67 c4 e2 69 ec 4c 91 20', 'cmplxadd', 'CMPCCXADD');
  Check('67 c4 82 69 ec 4c 48 30', 'cmplxadd', 'CMPCCXADD');
  Check('c4 62 a9 ec 08', 'cmplxadd', 'CMPCCXADD');
  Check('c4 62 a9 ec 4b 20', 'cmplxadd', 'CMPCCXADD');
  Check('c4 02 a9 ec 4c 8c 30', 'cmplxadd', 'CMPCCXADD');
  Check('c4 42 a9 ec 4d e0', 'cmplxadd', 'CMPCCXADD');
end;

procedure TDisassemblerModern64Tests.ValidGroup19;
begin
  Check('c4 62 a9 ec 0d 34 12 00 00', 'cmplxadd', 'CMPCCXADD');
  Check('c4 62 a9 ec 4c 48 40', 'cmplxadd', 'CMPCCXADD');
  Check('c4 42 a9 ec 4c d0 a0', 'cmplxadd', 'CMPCCXADD');
  Check('c4 62 a9 ec 88 78 56 34 12', 'cmplxadd', 'CMPCCXADD');
  Check('67 c4 62 a9 ec 08', 'cmplxadd', 'CMPCCXADD');
  Check('67 c4 62 a9 ec 4c 91 20', 'cmplxadd', 'CMPCCXADD');
  Check('67 c4 02 a9 ec 4c 48 30', 'cmplxadd', 'CMPCCXADD');
  Check('c4 e2 69 ed 08', 'cmpgexadd', 'CMPCCXADD');
  Check('c4 e2 69 ed 4b 20', 'cmpgexadd', 'CMPCCXADD');
  Check('c4 82 69 ed 4c 8c 30', 'cmpgexadd', 'CMPCCXADD');
  Check('c4 c2 69 ed 4d e0', 'cmpgexadd', 'CMPCCXADD');
  Check('c4 e2 69 ed 0d 34 12 00 00', 'cmpgexadd', 'CMPCCXADD');
  Check('c4 e2 69 ed 4c 48 40', 'cmpgexadd', 'CMPCCXADD');
  Check('c4 c2 69 ed 4c d0 a0', 'cmpgexadd', 'CMPCCXADD');
  Check('c4 e2 69 ed 88 78 56 34 12', 'cmpgexadd', 'CMPCCXADD');
  Check('67 c4 e2 69 ed 08', 'cmpgexadd', 'CMPCCXADD');
  Check('67 c4 e2 69 ed 4c 91 20', 'cmpgexadd', 'CMPCCXADD');
  Check('67 c4 82 69 ed 4c 48 30', 'cmpgexadd', 'CMPCCXADD');
  Check('c4 62 a9 ed 08', 'cmpgexadd', 'CMPCCXADD');
  Check('c4 62 a9 ed 4b 20', 'cmpgexadd', 'CMPCCXADD');
  Check('c4 02 a9 ed 4c 8c 30', 'cmpgexadd', 'CMPCCXADD');
  Check('c4 42 a9 ed 4d e0', 'cmpgexadd', 'CMPCCXADD');
  Check('c4 62 a9 ed 0d 34 12 00 00', 'cmpgexadd', 'CMPCCXADD');
  Check('c4 62 a9 ed 4c 48 40', 'cmpgexadd', 'CMPCCXADD');
end;

procedure TDisassemblerModern64Tests.ValidGroup20;
begin
  Check('c4 42 a9 ed 4c d0 a0', 'cmpgexadd', 'CMPCCXADD');
  Check('c4 62 a9 ed 88 78 56 34 12', 'cmpgexadd', 'CMPCCXADD');
  Check('67 c4 62 a9 ed 08', 'cmpgexadd', 'CMPCCXADD');
  Check('67 c4 62 a9 ed 4c 91 20', 'cmpgexadd', 'CMPCCXADD');
  Check('67 c4 02 a9 ed 4c 48 30', 'cmpgexadd', 'CMPCCXADD');
  Check('c4 e2 69 ee 08', 'cmplexadd', 'CMPCCXADD');
  Check('c4 e2 69 ee 4b 20', 'cmplexadd', 'CMPCCXADD');
  Check('c4 82 69 ee 4c 8c 30', 'cmplexadd', 'CMPCCXADD');
  Check('c4 c2 69 ee 4d e0', 'cmplexadd', 'CMPCCXADD');
  Check('c4 e2 69 ee 0d 34 12 00 00', 'cmplexadd', 'CMPCCXADD');
  Check('c4 e2 69 ee 4c 48 40', 'cmplexadd', 'CMPCCXADD');
  Check('c4 c2 69 ee 4c d0 a0', 'cmplexadd', 'CMPCCXADD');
  Check('c4 e2 69 ee 88 78 56 34 12', 'cmplexadd', 'CMPCCXADD');
  Check('67 c4 e2 69 ee 08', 'cmplexadd', 'CMPCCXADD');
  Check('67 c4 e2 69 ee 4c 91 20', 'cmplexadd', 'CMPCCXADD');
  Check('67 c4 82 69 ee 4c 48 30', 'cmplexadd', 'CMPCCXADD');
  Check('c4 62 a9 ee 08', 'cmplexadd', 'CMPCCXADD');
  Check('c4 62 a9 ee 4b 20', 'cmplexadd', 'CMPCCXADD');
  Check('c4 02 a9 ee 4c 8c 30', 'cmplexadd', 'CMPCCXADD');
  Check('c4 42 a9 ee 4d e0', 'cmplexadd', 'CMPCCXADD');
  Check('c4 62 a9 ee 0d 34 12 00 00', 'cmplexadd', 'CMPCCXADD');
  Check('c4 62 a9 ee 4c 48 40', 'cmplexadd', 'CMPCCXADD');
  Check('c4 42 a9 ee 4c d0 a0', 'cmplexadd', 'CMPCCXADD');
  Check('c4 62 a9 ee 88 78 56 34 12', 'cmplexadd', 'CMPCCXADD');
end;

procedure TDisassemblerModern64Tests.ValidGroup21;
begin
  Check('67 c4 62 a9 ee 08', 'cmplexadd', 'CMPCCXADD');
  Check('67 c4 62 a9 ee 4c 91 20', 'cmplexadd', 'CMPCCXADD');
  Check('67 c4 02 a9 ee 4c 48 30', 'cmplexadd', 'CMPCCXADD');
  Check('c4 e2 69 ef 08', 'cmpgxadd', 'CMPCCXADD');
  Check('c4 e2 69 ef 4b 20', 'cmpgxadd', 'CMPCCXADD');
  Check('c4 82 69 ef 4c 8c 30', 'cmpgxadd', 'CMPCCXADD');
  Check('c4 c2 69 ef 4d e0', 'cmpgxadd', 'CMPCCXADD');
  Check('c4 e2 69 ef 0d 34 12 00 00', 'cmpgxadd', 'CMPCCXADD');
  Check('c4 e2 69 ef 4c 48 40', 'cmpgxadd', 'CMPCCXADD');
  Check('c4 c2 69 ef 4c d0 a0', 'cmpgxadd', 'CMPCCXADD');
  Check('c4 e2 69 ef 88 78 56 34 12', 'cmpgxadd', 'CMPCCXADD');
  Check('67 c4 e2 69 ef 08', 'cmpgxadd', 'CMPCCXADD');
  Check('67 c4 e2 69 ef 4c 91 20', 'cmpgxadd', 'CMPCCXADD');
  Check('67 c4 82 69 ef 4c 48 30', 'cmpgxadd', 'CMPCCXADD');
  Check('c4 62 a9 ef 08', 'cmpgxadd', 'CMPCCXADD');
  Check('c4 62 a9 ef 4b 20', 'cmpgxadd', 'CMPCCXADD');
  Check('c4 02 a9 ef 4c 8c 30', 'cmpgxadd', 'CMPCCXADD');
  Check('c4 42 a9 ef 4d e0', 'cmpgxadd', 'CMPCCXADD');
  Check('c4 62 a9 ef 0d 34 12 00 00', 'cmpgxadd', 'CMPCCXADD');
  Check('c4 62 a9 ef 4c 48 40', 'cmpgxadd', 'CMPCCXADD');
  Check('c4 42 a9 ef 4c d0 a0', 'cmpgxadd', 'CMPCCXADD');
  Check('c4 62 a9 ef 88 78 56 34 12', 'cmpgxadd', 'CMPCCXADD');
  Check('67 c4 62 a9 ef 08', 'cmpgxadd', 'CMPCCXADD');
  Check('67 c4 62 a9 ef 4c 91 20', 'cmpgxadd', 'CMPCCXADD');
end;

procedure TDisassemblerModern64Tests.ValidGroup22;
begin
  Check('67 c4 02 a9 ef 4c 48 30', 'cmpgxadd', 'CMPCCXADD');
end;

procedure TDisassemblerModern64Tests.InvalidGroup1;
begin
  CheckInvalid('f2 0f 01');
  CheckInvalid('f3 0f c7');
  CheckInvalid('f3 41 0f c7');
  CheckInvalid('f3 0f 3a f0 c0');
  CheckInvalid('f3 0f 3a f0');
  CheckInvalid('f2 0f 00');
  CheckInvalid('f2 41 0f 00');
  CheckInvalid('0f 38 fc');
  CheckInvalid('66 0f 38 fc');
  CheckInvalid('f2 0f 38 fc');
  CheckInvalid('f3 0f 38 fc');
  CheckInvalid('c4 e2 69 e4');
  CheckInvalid('c4 e2 69 e6');
  CheckInvalid('c4 e2 69 ef');
  CheckInvalid('c4 e2 69 e0');
  CheckInvalid('67 c4 e2 69 e4');
  CheckInvalid('0f 38 fc c8');
  CheckInvalid('66 0f 38 fc c8');
  CheckInvalid('f2 0f 38 fc c8');
  CheckInvalid('f3 0f 38 fc c8');
  CheckInvalid('c4 e2 69 e4 c8');
  CheckInvalid('c4 e2 69 e6 c8');
  CheckInvalid('f0 0f 38 fc 08');
  CheckInvalid('f0 66 0f 38 fc 08');
end;

procedure TDisassemblerModern64Tests.InvalidGroup2;
begin
  CheckInvalid('f0 f3 0f 01 ed');
  CheckInvalid('f0 f2 0f 01 c6');
  CheckInvalid('f0 f3 0f 3a f0 c0 00');
  CheckInvalid('c4 e2 69 e0 c8');
  CheckInvalid('c4 e2 69 e1 c8');
  CheckInvalid('c4 e2 69 e2 c8');
  CheckInvalid('c4 e2 69 e3 c8');
  CheckInvalid('c4 e2 69 e5 c8');
  CheckInvalid('c4 e2 69 e7 c8');
  CheckInvalid('c4 e2 69 e8 c8');
  CheckInvalid('c4 e2 69 e9 c8');
  CheckInvalid('c4 e2 69 ea c8');
  CheckInvalid('c4 e2 69 eb c8');
  CheckInvalid('c4 e2 69 ec c8');
  CheckInvalid('c4 e2 69 ed c8');
  CheckInvalid('c4 e2 69 ee c8');
  CheckInvalid('c4 e2 69 ef c8');
  CheckInvalid('f0 f3 0f 01 ec');
  CheckInvalid('f0 f3 0f 01 ee');
  CheckInvalid('f0 f3 0f 01 ef');
end;

procedure TDisassemblerModern64Tests.ModeIsolation;
var Info: TNativeAsmDisasmInstruction;
begin
  Assert.IsTrue(TNativeAsmDisassembler.DecodeOne(DecodeHex('f3 0f 01 ec'), $400000, 0, Info, dm32));
  Assert.IsTrue(Info.IsData);
  Assert.IsTrue(TNativeAsmDisassembler.DecodeOne(DecodeHex('f3 0f 01 ed'), $400000, 0, Info, dm32));
  Assert.IsTrue(Info.IsData);
  Assert.IsTrue(TNativeAsmDisassembler.DecodeOne(DecodeHex('f3 0f c7 f0'), $400000, 0, Info, dm32));
  Assert.IsTrue(Info.IsData);
  Assert.IsTrue(TNativeAsmDisassembler.DecodeOne(DecodeHex('f2 0f 01 c6'), $400000, 0, Info, dm32));
  Assert.IsTrue(Info.IsData);
end;

procedure TDisassemblerModern64Tests.OperandSemantics;
var Info: TNativeAsmDisasmInstruction;
begin
  Assert.IsTrue(TNativeAsmDisassembler.DecodeOne(DecodeHex('f3 41 0f c7 f7'), $400000, 0, Info, dm64));
  Assert.AreEqual('r15', Info.OperandText);
  Assert.IsTrue(TNativeAsmDisassembler.DecodeOne(DecodeHex('f2 41 0f 00 f0'), $400000, 0, Info, dm64));
  Assert.AreEqual('r8d', Info.OperandText);
  Assert.IsTrue(TNativeAsmDisassembler.DecodeOne(DecodeHex('f2 43 0f 00 74 8c 30'), $400000, 0, Info, dm64));
  Assert.AreEqual('word ptr [r12+r9*4+$30]', Info.OperandText);
  Assert.IsTrue(TNativeAsmDisassembler.DecodeOne(DecodeHex('f3 0f 3a f0 c0 80'), $400000, 0, Info, dm64));
  Assert.AreEqual('$80', Info.OperandText);
  Assert.IsTrue(TNativeAsmDisassembler.DecodeOne(DecodeHex('c4 e2 69 e4 08'), $400000, 0, Info, dm64));
  Assert.AreEqual('dword ptr [rax], ecx, edx', Info.OperandText);
  Assert.IsTrue(TNativeAsmDisassembler.DecodeOne(DecodeHex('67 c4 02 a9 ef 4c 48 30'), $400000, 0, Info, dm64));
  Assert.AreEqual('qword ptr [r8d+r9d*2+$30], r9, r10', Info.OperandText);
  Assert.IsTrue(TNativeAsmDisassembler.DecodeOne(DecodeHex('66 4f 0f 38 fc 4c 8c 30'), $400000, 0, Info, dm64));
  Assert.AreEqual('qword ptr [r12+r9*4+$30], r9', Info.OperandText);
  Assert.IsTrue(TNativeAsmDisassembler.DecodeOne(DecodeHex('67 f2 0f 38 fc 4c 91 20'), $400000, 0, Info, dm64));
  Assert.AreEqual('dword ptr [ecx+edx*4+$20], ecx', Info.OperandText);
end;

initialization
  TDUnitX.RegisterTestFixture(TDisassemblerModern64Tests);
end.
