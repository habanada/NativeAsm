{ NativeASM | Copyright (c) 2026 Selahattin Erkoc }
{ SPDX-License-Identifier: MIT }
{ Test design and vectors adapted from AsmJit. See Tests/ASMJIT_TEST_SOURCE.md. }program NativeAsmDUnitXTests;

{$APPTYPE CONSOLE}

uses
  System.SysUtils,
  DUnitX.TestFramework,
  DUnitX.Loggers.Console,
  NativeAsm.Tests.AsmJit in 'DUnitX\NativeAsm.Tests.AsmJit.pas',
  NativeAsm.Tests.Unwind in 'DUnitX\NativeAsm.Tests.Unwind.pas',
  NativeAsm.Tests.X86Model in 'DUnitX\NativeAsm.Tests.X86Model.pas',
  NativeAsm.Tests.X86Addressing in 'DUnitX\NativeAsm.Tests.X86Addressing.pas',
  NativeAsm.Tests.X86Prefixes in 'DUnitX\NativeAsm.Tests.X86Prefixes.pas',
  NativeAsm.Tests.InstructionEncoding in 'DUnitX\NativeAsm.Tests.InstructionEncoding.pas',
  NativeAsm.Tests.X86Encoding in 'DUnitX\NativeAsm.Tests.X86Encoding.pas',
  NativeAsm.Tests.X86Selection in 'DUnitX\NativeAsm.Tests.X86Selection.pas',
  NativeAsm.Tests.X86Evex in 'DUnitX\NativeAsm.Tests.X86Evex.pas',
  NativeAsm.Tests.EvexRuntime in 'DUnitX\NativeAsm.Tests.EvexRuntime.pas',
  NativeAsm.Tests.Opmask in 'DUnitX\NativeAsm.Tests.Opmask.pas',
  NativeAsm.Tests.EvexBuilder in 'DUnitX\NativeAsm.Tests.EvexBuilder.pas',
  NativeAsm.Tests.EvexArithmetic in 'DUnitX\NativeAsm.Tests.EvexArithmetic.pas',
  NativeAsm.Tests.EvexInteger in 'DUnitX\NativeAsm.Tests.EvexInteger.pas',
  NativeAsm.Tests.EvexPermutation in 'DUnitX\NativeAsm.Tests.EvexPermutation.pas',
  NativeAsm.Tests.EvexImmediate in 'DUnitX\NativeAsm.Tests.EvexImmediate.pas',
  NativeAsm.Tests.EvexFixedImmediate in 'DUnitX\NativeAsm.Tests.EvexFixedImmediate.pas',
  NativeAsm.Tests.EvexCompare in 'DUnitX\NativeAsm.Tests.EvexCompare.pas',
  NativeAsm.Tests.EvexInsertExtract in 'DUnitX\NativeAsm.Tests.EvexInsertExtract.pas',
  NativeAsm.Tests.EvexDq in 'DUnitX\NativeAsm.Tests.EvexDq.pas',
  NativeAsm.Tests.EvexDqConvert in 'DUnitX\NativeAsm.Tests.EvexDqConvert.pas',
  NativeAsm.Tests.EvexBw in 'DUnitX\NativeAsm.Tests.EvexBw.pas',
  NativeAsm.Tests.EvexBwPackMul in 'DUnitX\NativeAsm.Tests.EvexBwPackMul.pas',
  NativeAsm.Tests.EvexBwCompare in 'DUnitX\NativeAsm.Tests.EvexBwCompare.pas',
  NativeAsm.Tests.EvexBwShift in 'DUnitX\NativeAsm.Tests.EvexBwShift.pas',
  NativeAsm.Tests.EvexBwShuffle in 'DUnitX\NativeAsm.Tests.EvexBwShuffle.pas',
  NativeAsm.Tests.EvexText in 'DUnitX\NativeAsm.Tests.EvexText.pas',
  NativeAsm.Tests.EvexByteAlgorithms in 'DUnitX\NativeAsm.Tests.EvexByteAlgorithms.pas',
  NativeAsm.Tests.EvexVbmi in 'DUnitX\NativeAsm.Tests.EvexVbmi.pas',
  NativeAsm.Tests.EvexVbmi2Shift in 'DUnitX\NativeAsm.Tests.EvexVbmi2Shift.pas',
  NativeAsm.Tests.Win64Frame in 'DUnitX\NativeAsm.Tests.Win64Frame.pas',
  NativeAsm.Tests.Disassembler.Extended in 'DUnitX\NativeAsm.Tests.Disassembler.Extended.pas',
  NativeAsm.Tests.Disassembler.Isa in 'DUnitX\NativeAsm.Tests.Disassembler.Isa.pas',
  NativeAsm.Tests.Disassembler.LegacyModern in 'DUnitX\NativeAsm.Tests.Disassembler.LegacyModern.pas',
  NativeAsm.Tests.Disassembler.AmdLegacy in 'DUnitX\NativeAsm.Tests.Disassembler.AmdLegacy.pas',
  NativeAsm.Tests.Disassembler.Amd32Rtm64 in 'DUnitX\NativeAsm.Tests.Disassembler.Amd32Rtm64.pas',
  NativeAsm.Tests.Disassembler.CryptoVnni in 'DUnitX\NativeAsm.Tests.Disassembler.CryptoVnni.pas',
  NativeAsm.Tests.Disassembler.Modern64 in 'DUnitX\NativeAsm.Tests.Disassembler.Modern64.pas',
  NativeAsm.Tests.Disassembler.X86_32_System in 'DUnitX\NativeAsm.Tests.Disassembler.X86_32_System.pas',
  NativeAsm.Tests.Disassembler.X86_32_Database in 'DUnitX\NativeAsm.Tests.Disassembler.X86_32_Database.pas',
  NativeAsm.Tests.Disassembler.X86_32_A2 in 'DUnitX\NativeAsm.Tests.Disassembler.X86_32_A2.pas',
  NativeAsm.Tests.Disassembler.Structured in 'DUnitX\NativeAsm.Tests.Disassembler.Structured.pas',
  NativeAsm.Tests.Disassembler.Neural in 'DUnitX\NativeAsm.Tests.Disassembler.Neural.pas',
  NativeAsm.Tests.Disassembler.FP16 in 'DUnitX\NativeAsm.Tests.Disassembler.FP16.pas',
  NativeAsm.Tests.Disassembler.FP16Conversion in 'DUnitX\NativeAsm.Tests.Disassembler.FP16Conversion.pas',
  NativeAsm.Tests.Disassembler.FP16Scalar in 'DUnitX\NativeAsm.Tests.Disassembler.FP16Scalar.pas',
  NativeAsm.Tests.Disassembler.FP16Rounding in 'DUnitX\NativeAsm.Tests.Disassembler.FP16Rounding.pas',
  NativeAsm.Tests.Disassembler.AMXExpansion in 'DUnitX\NativeAsm.Tests.Disassembler.AMXExpansion.pas',
  NativeAsm.Tests.Disassembler.X86_32 in 'DUnitX\NativeAsm.Tests.Disassembler.X86_32.pas',
  NativeAsm.Tests.Disassembler.X86_32_SIMD in 'DUnitX\NativeAsm.Tests.Disassembler.X86_32_SIMD.pas',
  NativeAsm.Tests.Disassembler.X86_32_Extended in 'DUnitX\NativeAsm.Tests.Disassembler.X86_32_Extended.pas',
  NativeAsm.Tests.Disassembler.X86_32_AVX in 'DUnitX\NativeAsm.Tests.Disassembler.X86_32_AVX.pas',
  NativeAsm.Tests.Disassembler.X86_32_Modern_Legacy in 'DUnitX\NativeAsm.Tests.Disassembler.X86_32_Modern_Legacy.pas',
  NativeAsm.Tests.Disassembler.X86_32_Modern_Vex in 'DUnitX\NativeAsm.Tests.Disassembler.X86_32_Modern_Vex.pas';

var
  Runner: ITestRunner;
  Results: IRunResults;
  Logger: ITestLogger;
begin
  try
    TDUnitX.CheckCommandLine;
    Runner := TDUnitX.CreateRunner;
    Runner.UseRTTI := True;
    Runner.FailsOnNoAsserts := False;
    Logger := TDUnitXConsoleLogger.Create(True);
    Runner.AddLogger(Logger);
    Results := Runner.Execute;
    if not Results.AllPassed then ExitCode := 1;
  except
    on E: Exception do
    begin
      Writeln(E.ClassName, ': ', E.Message);
      ExitCode := 1;
    end;
  end;
end.
