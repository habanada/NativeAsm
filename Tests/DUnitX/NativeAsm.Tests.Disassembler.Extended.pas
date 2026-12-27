unit NativeAsm.Tests.Disassembler.Extended;

interface

uses
  System.SysUtils,
  DUnitX.TestFramework,
  NativeAsm.Disassembler,
  NativeAsm.Opmask.Db,
  NativeAsm.Evex.Db;

type
  [TestFixture]
  TDisassemblerExtendedTests = class
  private
    procedure Check(const HexBytes, Name, Operands: string; FormID, Size: Integer; Database: TNativeAsmDisasmDatabase);
  public
    [Test] procedure EvexVectorBanksAndMasks;
    [Test] procedure EvexCompressedDisplacements;
    [Test] procedure EvexVbmiAndVbmi2;
    [Test] procedure OpmaskRegisterAndAddress32;
    [Test] procedure OpmaskFeatureMetadata;
    [Test] procedure DecodeOnlyWaitpkgAndClDemote;
    [Test] procedure DecodeOnlyDirectMemory;
    [Test] procedure DecodeOnlyPrefetch;
    [Test] procedure TruncatedAndUnknown;
    [Test] procedure MixedStreamAndAddresses;
    [Test] procedure DatabaseLabels;
  end;

implementation

function HexToBytes(const S: string): TBytes;
var I, Count: Integer; T: string;
begin
  T := StringReplace(Trim(S), ' ', '', [rfReplaceAll]);
  Count := Length(T) div 2;
  SetLength(Result, Count);
  for I := 0 to Count - 1 do Result[I] := Byte(StrToInt('$' + Copy(T, I * 2 + 1, 2)));
end;

procedure TDisassemblerExtendedTests.Check(const HexBytes, Name, Operands: string; FormID, Size: Integer; Database: TNativeAsmDisasmDatabase);
var Info: TNativeAsmDisasmInstruction; Code: TBytes;
begin
  Code := HexToBytes(HexBytes);
  Assert.IsTrue(TNativeAsmDisassembler.DecodeOne(Code, $10000000, 0, Info));
  Assert.IsFalse(Info.IsData);
  Assert.AreEqual(FormID, Info.FormIndex);
  Assert.AreEqual(Size, Info.Size);
  Assert.AreEqual(Integer(Length(Code)), Info.Size);
  Assert.AreEqual(Name, Info.Mnemonic);
  Assert.AreEqual(Operands, Info.OperandText);
  Assert.IsTrue(Info.Database = Database);
  Assert.AreEqual($10000000, Integer(Info.Address));
  Assert.AreEqual(0, Info.Offset);
  Assert.AreEqual(Size, Integer(Length(Info.Bytes)));
end;

procedure TDisassemblerExtendedTests.EvexVectorBanksAndMasks;
begin
  Check('62 81 6D 00 FC CF', 'vpaddb', 'xmm17, xmm18, xmm31', 1623, 6, ddbEvex);
  Check('62 81 6D 01 FC CF', 'vpaddb', 'xmm17{k1}, xmm18, xmm31', 1623, 6, ddbEvex);
  Check('62 81 6D 87 FC CF', 'vpaddb', 'xmm17{k7}{z}, xmm18, xmm31', 1623, 6, ddbEvex);
  Check('62 81 6D C7 FC CF', 'vpaddb', 'zmm17{k7}{z}, zmm18, zmm31', 1627, 6, ddbEvex);
end;

procedure TDisassemblerExtendedTests.EvexCompressedDisplacements;
begin
  Check('62 81 6D 87 FC 4C A5 04', 'vpaddb', 'xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+$40]', 1624, 8, ddbEvex);
  Check('62 81 6D C7 FC 4C A5 01', 'vpaddb', 'zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+$40]', 1628, 8, ddbEvex);
  Check('62 81 7E 48 70 CF 25', 'vpshufhw', 'zmm17, zmm31, $25', 1933, 7, ddbEvex);
end;

procedure TDisassemblerExtendedTests.EvexVbmiAndVbmi2;
begin
  Check('62 82 45 40 8D CF', 'vpermb', 'zmm17, zmm23, zmm31', 2059, 6, ddbEvex);
  Check('62 83 45 40 71 CF 1B', 'vpshldd', 'zmm17, zmm23, zmm31, $1B', 2109, 7, ddbEvex);
end;

procedure TDisassemblerExtendedTests.OpmaskRegisterAndAddress32;
begin
  Check('C5 C4 42 C3', 'kandnw', 'k0, k7, k3', 0, 4, ddbOpmask);
  Check('67 C5 F8 90 78 7F', 'kmovw', 'k7, word ptr [eax+$7F]', 3, 6, ddbOpmask);
  Check('67 C5 F8 91 78 7F', 'kmovw', 'word ptr [eax+$7F], k7', 4, 6, ddbOpmask);
end;

procedure TDisassemblerExtendedTests.OpmaskFeatureMetadata;
const
  Expected: array[0..66] of TEvexExtension = (
    eeAVX512F, eeAVX512F, eeAVX512F, eeAVX512F, eeAVX512F, eeAVX512F,
    eeAVX512F, eeAVX512F, eeAVX512F, eeAVX512F, eeAVX512F, eeAVX512F,
    eeAVX512F, eeAVX512DQ, eeAVX512DQ, eeAVX512DQ, eeAVX512DQ, eeAVX512DQ,
    eeAVX512DQ, eeAVX512DQ, eeAVX512DQ, eeAVX512DQ, eeAVX512DQ, eeAVX512DQ,
    eeAVX512DQ, eeAVX512DQ, eeAVX512DQ, eeAVX512DQ, eeAVX512DQ, eeAVX512BW,
    eeAVX512BW, eeAVX512BW, eeAVX512BW, eeAVX512BW, eeAVX512BW, eeAVX512BW,
    eeAVX512BW, eeAVX512BW, eeAVX512BW, eeAVX512BW, eeAVX512BW, eeAVX512BW,
    eeAVX512BW, eeAVX512BW, eeAVX512BW, eeAVX512BW, eeAVX512BW, eeAVX512BW,
    eeAVX512BW, eeAVX512BW, eeAVX512BW, eeAVX512BW, eeAVX512BW, eeAVX512BW,
    eeAVX512BW, eeAVX512BW, eeAVX512BW, eeAVX512BW, eeAVX512BW, eeAVX512DQ,
    eeAVX512F, eeAVX512BW, eeAVX512BW, eeAVX512DQ, eeAVX512F, eeAVX512BW,
    eeAVX512BW
  );
  Codes: array[0..2] of string = ('c5 f8 90 c0', 'c5 f9 90 c0', 'c4 e1 f9 90 c0');
  Extensions: array[0..2] of string = ('AVX512F', 'AVX512DQ', 'AVX512BW');
var
  I: Integer;
  Info: TNativeAsmDisasmInstruction;
begin
  Assert.AreEqual(67, TOpmaskInstructionDb.FormCount);
  for I := 0 to 66 do
  begin
    Assert.IsTrue(TOpmaskInstructionDb.Form(I)^.Extension = Expected[I]);
    Assert.IsTrue(TOpmaskInstructionDb.RequiredExtensions(I) = [Expected[I]]);
  end;
  for I := 0 to High(Codes) do
  begin
    Assert.IsTrue(TNativeAsmDisassembler.DecodeOne(HexToBytes(Codes[I]), 0, 0, Info));
    Assert.IsFalse(Info.IsData);
    Assert.IsTrue(Info.Database = ddbOpmask);
    Assert.AreEqual(Extensions[I], Info.Extension);
  end;
end;

procedure TDisassemblerExtendedTests.DecodeOnlyWaitpkgAndClDemote;
begin
  Check('41 0F 1C 42 20', 'cldemote', 'byte ptr [r10+$20]', -1, 5, ddbDecodeOnly);
  Check('67 F3 0F AE F0', 'umonitor', 'eax', -1, 5, ddbDecodeOnly);
  Check('F2 0F AE F1', 'umwait', 'ecx', -1, 4, ddbDecodeOnly);
  Check('66 0F AE F3', 'tpause', 'ebx', -1, 4, ddbDecodeOnly);
end;

procedure TDisassemblerExtendedTests.DecodeOnlyDirectMemory;
begin
  Check('0F 38 F9 07', 'movdiri', 'dword ptr [rdi], eax', -1, 4, ddbDecodeOnly);
  Check('4D 0F 38 F9 08', 'movdiri', 'qword ptr [r8], r9', -1, 5, ddbDecodeOnly);
  Check('66 0F 38 F8 02', 'movdir64b', 'rax, zmmword ptr [rdx]', -1, 5, ddbDecodeOnly);
  Check('F2 0F 38 F8 02', 'enqcmd', 'rax, zmmword ptr [rdx]', -1, 5, ddbDecodeOnly);
  Check('F3 41 0F 38 F8 5C 24 40', 'enqcmds', 'rbx, zmmword ptr [r12+$40]', -1, 8, ddbDecodeOnly);
end;

procedure TDisassemblerExtendedTests.DecodeOnlyPrefetch;
begin
  Check('0F 18 3D 10 00 00 00', 'prefetchit0', 'byte ptr [rip+$10]', -1, 7, ddbDecodeOnly);
  Check('0F 18 35 EF FF FF FF', 'prefetchit1', 'byte ptr [rip-$11]', -1, 7, ddbDecodeOnly);
  Check('0F 18 27', 'prefetchrst2', 'byte ptr [rdi]', -1, 3, ddbDecodeOnly);
end;

procedure TDisassemblerExtendedTests.TruncatedAndUnknown;
var Code: TBytes; Info: TNativeAsmDisasmInstruction; I: Integer;
begin
  Code := HexToBytes('62 F1 7C 48 58');
  for I := 0 to High(Code) do
  begin
    Assert.IsTrue(TNativeAsmDisassembler.DecodeOne(Code, 0, I, Info));
    Assert.IsTrue((Info.Size > 0) and (Info.Offset = I));
  end;
  Code := HexToBytes('0F 18');
  Assert.IsTrue(TNativeAsmDisassembler.DecodeOne(Code, 0, 0, Info));
  Assert.IsTrue(Info.IsData);
  Assert.AreEqual(1, Info.Size);
  Assert.AreEqual('db', Info.Mnemonic);
end;

procedure TDisassemblerExtendedTests.MixedStreamAndAddresses;
var Code: TBytes; Items: TArray<TNativeAsmDisasmInstruction>; I, Offset: Integer;
begin
  Code := HexToBytes('90 62 81 6D 00 FC CF C5 C4 42 C3 0F 38 F9 07 C3');
  Items := TNativeAsmDisassembler.DecodeAll(Code, $500000);
  Assert.AreEqual(5, Integer(Length(Items)));
  Offset := 0;
  for I := 0 to High(Items) do
  begin
    Assert.AreEqual(Offset, Items[I].Offset);
    Assert.AreEqual($500000 + Offset, Integer(Items[I].Address));
    Inc(Offset, Items[I].Size);
  end;
  Assert.AreEqual(Integer(Length(Code)), Offset);
  Assert.IsTrue(Items[1].Database = ddbEvex);
  Assert.IsTrue(Items[2].Database = ddbOpmask);
  Assert.IsTrue(Items[3].Database = ddbDecodeOnly);
  Assert.AreEqual('ret', Items[4].Mnemonic);
end;

procedure TDisassemblerExtendedTests.DatabaseLabels;
begin
  Assert.AreEqual('Core', TNativeAsmDisassembler.DatabaseName(ddbCore));
  Assert.AreEqual('SIMD', TNativeAsmDisassembler.DatabaseName(ddbSimd));
  Assert.AreEqual('AVX', TNativeAsmDisassembler.DatabaseName(ddbAvx));
  Assert.AreEqual('EVEX', TNativeAsmDisassembler.DatabaseName(ddbEvex));
  Assert.AreEqual('Opmask', TNativeAsmDisassembler.DatabaseName(ddbOpmask));
  Assert.AreEqual('DecodeOnly', TNativeAsmDisassembler.DatabaseName(ddbDecodeOnly));
end;

initialization
  TDUnitX.RegisterTestFixture(TDisassemblerExtendedTests);
end.
