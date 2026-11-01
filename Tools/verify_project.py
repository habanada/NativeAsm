#!/usr/bin/env python3
"""Cross-platform verification for the static NativeAsm instruction DB integration.

This intentionally does not replace the Delphi regression program in Tests/.
It verifies generator reproducibility and architectural integration without a
Delphi compiler.
"""
from __future__ import annotations

import re
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
SRC = ROOT / "Source"
BUILDER = SRC / "NativeAsm.Builder.pas"
STATIC = SRC / "NativeAsm.StaticEncoder.pas"
DB = SRC / "NativeAsm.InstructionDB.pas"
GEN = SRC / "NativeAsm.InstructionDB.Generated.pas"
TYPES = SRC / "NativeAsm.Types.pas"
SIMD_DB = SRC / "NativeAsm.Simd.Db.pas"
SIMD_GEN = SRC / "NativeAsm.Simd.Db.Generated.pas"
CPU = SRC / "NativeAsm.CpuFeatures.pas"
AVX_CPU = SRC / "NativeAsm.Avx.Cpu.pas"
BMI_CPU = SRC / "NativeAsm.Bmi.Cpu.pas"
DISASM = SRC / "NativeAsm.Disassembler.pas"
DEBUG = SRC / "NativeAsm.Debug.pas"
AVX_DB = SRC / "NativeAsm.Avx.Db.pas"
AVX_GEN = SRC / "NativeAsm.Avx.Db.Generated.pas"
PACKAGE = ROOT / "NativeAsm.dpk"
PACKAGE_PROJECT = ROOT / "NativeAsm.dproj"
GROUP_PROJECT = ROOT / "NativeAsm.groupproj"
JITALLOC = SRC / "NativeAsm.JitAlloc.pas"
EXTENSIONS = SRC / "NativeAsm.Extensions.pas"


def require(cond: bool, msg: str) -> None:
    if not cond:
        raise AssertionError(msg)


def main() -> int:
    for directory in (SRC, ROOT / "Tests"):
        for path in directory.rglob("*"):
            if path.suffix.lower() not in (".pas", ".inc", ".dpr", ".dpk"):
                continue
            for number, line in enumerate(path.read_text(encoding="utf-8-sig").splitlines(), 1):
                require(len(line) <= 1023,
                        f"{path.relative_to(ROOT)}:{number} exceeds the Delphi line length limit")

    subprocess.run([sys.executable, str(ROOT / "Tools" / "verify_instruction_db.py")],
                   check=True, cwd=ROOT)

    source_text = "\n".join(p.read_text(encoding="utf-8", errors="replace")
                            for p in SRC.glob("*.pas"))
    # Comments document the JSON provenance, but runtime units must not import a
    # JSON library or open/read the source database.
    require("System.JSON" not in source_text,
            "runtime Source units unexpectedly depend on System.JSON")

    b = BUILDER.read_text(encoding="utf-8")
    s = STATIC.read_text(encoding="utf-8")
    d = DB.read_text(encoding="utf-8")
    g = GEN.read_text(encoding="utf-8")
    t = TYPES.read_text(encoding="utf-8")
    sd = SIMD_DB.read_text(encoding="utf-8")
    sg = SIMD_GEN.read_text(encoding="utf-8")
    cpu = CPU.read_text(encoding="utf-8")
    avx_cpu = AVX_CPU.read_text(encoding="utf-8")
    bmi_cpu = BMI_CPU.read_text(encoding="utf-8")
    disasm = DISASM.read_text(encoding="utf-8")
    debug = DEBUG.read_text(encoding="utf-8")
    avx_db = AVX_DB.read_text(encoding="utf-8")
    avx_gen = AVX_GEN.read_text(encoding="utf-8")
    package = PACKAGE.read_text(encoding="utf-8-sig")
    package_project = PACKAGE_PROJECT.read_text(encoding="utf-8-sig")
    group_project = GROUP_PROJECT.read_text(encoding="utf-8-sig")
    jitalloc = JITALLOC.read_text(encoding="utf-8")
    extensions = EXTENSIONS.read_text(encoding="utf-8")

    require("NativeAsm.StaticEncoder" in b,
            "Builder is not wired to StaticEncoder")
    require("function Lock: TAsmBuilder;" in b and "DB_AO_LOCK" in b,
            "Builder LOCK prefix API is missing")
    require("function Rep: TAsmBuilder;" in b and "function Repne: TAsmBuilder;" in b and "DB_AO_REP" in b,
            "Builder REP prefix API is missing")
    require("TakePendingInstructionOptions" in s and "DB_AO_LOCK" in s,
            "StaticEncoder LOCK prefix integration is missing")
    require("DB_AO_REP" in s and "DB_AO_REPNE" in s,
            "StaticEncoder REP prefix integration is missing")
    require("EffectivePrefix <> dbpLegacyRex" in s,
            "StaticEncoder must reject non-legacy DB forms")
    require("EffectivePrefix <> dbpLegacyRex" in disasm,
            "legacy disassembler must reject non-legacy DB forms")
    routed = len(re.findall(r"TStaticInstructionEncoder\.(?:Encode|EmitRelative8Placeholder|EmitRelative32Placeholder)", b))
    require(routed >= 40, f"too few Builder paths routed through static DB: {routed}")

    for dead in ("procedure TAsmBuilder.EmitArith(",
                 "procedure TAsmBuilder.EmitArithImm(",
                 "procedure TAsmBuilder.EmitShift("):
        require(dead not in b, f"dead manual encoding helper remains: {dead}")

    require("nrNoRelative8Fixup" in d and "nrNoIndirectJmpApi" in d,
            "fail-closed Native restrictions are missing")
    require("mkFixedByte" in d and "mkIgnoredRegCanonicalZero" in d,
            "required ModRM descriptor modes are missing")
    require("ImmediateOperandIdx2" in d and "ImmediateBytes2" in s,
            "second-immediate descriptor support is missing")
    require("EmitRelative8Placeholder" in s and "fkRelative8" in b,
            "rel8 label-fixup integration is missing")
    require("length-first" in s.lower(),
            "canonical static selector length-first policy is missing")
    require("CInstructionFormCount = 619;" in g,
            "unexpected generated form count")
    require("CInstructionLegacyFormCount = 613;" in g,
            "legacy generated form ordinals changed")
    require("CInstructionMnemonicCount = 187;" in g,
            "unexpected generated mnemonic count")
    require("CInstructionLegacyMnemonicCount = 184;" in g,
            "legacy generated mnemonic ordinals changed")
    require("CInstructionOperandCount = 1146;" in g,
            "unexpected generated operand count")
    require("CInstructionExtendedEncodingInfoCount = 6;" in g,
            "unexpected extended encoding descriptor count")
    require("sz128" in t and "Alignment     : Byte;" in t,
            "base 128-bit/alignment memory metadata was lost")
    require("NativeAsm.Rules" in s and "TAsmRuleValidator.Validate(Result, Operands);" in s,
            "base rule validation was lost from StaticEncoder")
    require("sePCLMULQDQ" in sd and "CSimdMnemonicCount = 275;" in sg and
            "CSimdFormCount = 338;" in sg and "CSimdOperandCount = 719;" in sg and
            "'pclmulqdq'" in sg, "PCLMULQDQ SIMD integration is incomplete")
    require("cfSSE2" in cpu and "cfSSSE3" in cpu and "cfSSE42" in cpu and
            "cfPOPCNT" in cpu and "cfPCLMULQDQ" in cpu and "cfRDRAND" in cpu and
            "cfRDSEED" in cpu and "cfRDPID" in cpu and "cfFSGSBASE" in cpu and
            "cfCLFLUSH" in cpu and "cfCLFLUSHOPT" in cpu and "cfCLWB" in cpu and
            "cfPREFETCHW" in cpu and "cfPREFETCHWT1" in cpu and "cfSERIALIZE" in cpu and
            "cfPKU" in cpu and "cfOSPKE" in cpu and "cfFXSR" in cpu and "cfXSAVE" in cpu and
            "cfOSXSAVE" in cpu and "cfXSAVEOPT" in cpu and "cfXSAVEC" in cpu and "cfXSAVES" in cpu and
            "cfAVX" in cpu and "cfAVX2" in cpu and "cfFMA" in cpu and "cfBMI2" in cpu and
            "cfSSE3" in cpu and "cfSSE41" in cpu and "cfSSE4A" in cpu and
            "HardwareSupports" in cpu and "FHardwareFeatures" in cpu and "FAvxRuntimeCached" in cpu and
            "DetectHardware" in cpu and "QueryAvx" in cpu and "QueryBmi" in cpu, "central CPU feature detection is incomplete")
    require(cpu.count("System.GetCPUID") <= 6 and "class procedure TCpuFeatures.DetectHardware" in cpu and
            "System.GetCPUID" not in cpu[cpu.find("class function TCpuFeatures.Supports"):],
            "CPU feature queries are not served from the central cache")
    require("seSSE3" in sd and "seSSE41" in sd and "seSSE4A" in sd,
            "SIMD DB feature groups required by central CPU detection are missing")
    require("NativeAsm.CpuFeatures" in avx_cpu and "TCpuFeatures.QueryAvx" in avx_cpu and
            "System.GetCPUID" not in avx_cpu and "ReadXcr0" not in avx_cpu and
            "NativeAsm.Builder" not in avx_cpu and "NativeAsm.Extensions" not in avx_cpu,
            "AVX CPU compatibility facade still contains independent detection logic")
    require("NativeAsm.CpuFeatures" in bmi_cpu and "TCpuFeatures.QueryBmi" in bmi_cpu and
            "System.GetCPUID" not in bmi_cpu,
            "BMI CPU compatibility facade still contains independent detection logic")
    require("TNativeAsmDisasmDatabase = (ddbCore, ddbSimd, ddbBmi, ddbAvx, ddbData, ddbEvex, ddbDecodeOnly, ddbOpmask)" in disasm and
            "NativeAsm.Simd.Db" in disasm and "NativeAsm.Avx.Db" in disasm and "NativeAsm.Bmi.Db" in disasm and "NativeAsm.Evex.Db" in disasm and "NativeAsm.Opmask.Db" in disasm,
            "Disassembler is not unified across Core/SIMD/BMI/AVX/EVEX/Opmask databases")
    require("ImmediateOperandIdx2" in disasm and "ImmediateBytes2" in disasm and
            "DecodeVex" in disasm and "AvxVsibIndexPrefix" in disasm and
            "ncNativeMultiByteNop" in disasm,
            "Disassembler coverage for second immediates/VEX/VSIB/canonical NOP is incomplete")
    require("DatabaseName" in disasm and "HasNativeMetadata" in disasm and "Extension: string" in disasm,
            "Disassembler metadata expansion is missing")
    require("XAcquireAllowed" in disasm and "XReleaseAllowed" in disasm and
            "DB_AO_XACQUIRE" in disasm and "DB_AO_XRELEASE" in disasm and "DB_AO_BND" in disasm and
            "xacquire " in disasm and "xrelease " in disasm and "bnd " in disasm,
            "Disassembler HLE/BND prefix semantics are incomplete")
    require("TAvxVexWPolicy = Byte" in avx_db and
            "VexW:avwIgnored" in avx_gen and "AvxVexWMatches" in disasm,
            "AVX WIG policy is not represented explicitly")
    require("GCoreDecodeIndex" in disasm and "GSimdDecodeIndex" in disasm and
            "GAvxDecodeIndex" in disasm and "GBmiDecodeIndex" in disasm and
            "BuildDecodeIndexes" in disasm, "Disassembler decode index is missing")
    require("C.EndPos - Offset <= 15" in disasm, "x86 15-byte instruction limit is not enforced")
    require("NativeAsm.Disassembler" in debug and "TNativeAsmDisassembler.DecodeOne" in debug and
            "DecodeOneInstruction" not in debug and "TAsmDecodePrefix" not in debug and
            "NativeAsm.InstructionDB" not in debug,
            "NativeAsm.Debug still contains an independent instruction decoder")
    require("IsCommitted" not in jitalloc and "TJitBatch = class" in jitalloc and
            "CommitWritableExecutable" in jitalloc and "BeginBatch" in jitalloc and
            "PagesOverlapWritableOutsideRange" in jitalloc and "IsExecutable" in jitalloc,
            "JIT allocator page-sealing/batch architecture is incomplete")
    require("FromBuilderBatch" in extensions and "Allocator.InstallCode(@Code[0], FSize, SMC)" in extensions and
            "FAllocator.PatchCode" in extensions and "InstallCode" in jitalloc and
            "PatchCode" in jitalloc and "RollbackInstalledAllocation" in jitalloc and
            "FlushInstructionCache" in jitalloc,
            "TExecutableCode is not wired to transactional JIT allocator semantics")
    source_units = sorted(p.stem for p in SRC.glob("*.pas"))
    package_units = re.findall(r"^\s*(NativeAsm(?:\.[A-Za-z0-9_]+)+)\s+in\s+'Source\\[^']+\.pas'", package, re.M)
    project_units = re.findall(r'<DCCReference Include="Source\\([^"<>]+)\.pas"\s*/>', package_project)
    require(sorted(package_units) == source_units and len(package_units) == len(set(package_units)),
            "runtime package unit list does not exactly match Source/*.pas")
    require(sorted(project_units) == source_units and len(project_units) == len(set(project_units)),
            "runtime package project unit list does not exactly match Source/*.pas")
    require(group_project.count('<Projects Include="NativeAsm.dproj">') == 1 and
            '<MSBuild Projects="NativeAsm.dproj"/>' in group_project and
            '<MSBuild Projects="NativeAsm.dproj" Targets="Clean"/>' in group_project and
            '<MSBuild Projects="NativeAsm.dproj" Targets="Make"/>' in group_project,
            "runtime group project does not reference NativeAsm.dproj consistently")

    test = (ROOT / "Tests" / "StaticDbRegression.dpr").read_text(encoding="utf-8")
    for case in ("mov rax,rbx", "add rax,1", "adc rax,rdx", "sbb r9,r10", "mul r8",
                 "xchg rax,rcx", "setz r8b", "movzx rax,word [rcx]", "div r8", "idiv r8",
                 "cqo", "cpuid", "xgetbv", "endbr64", "bt rax,rcx", "btc rax,rcx",
                 "btr r8,r9", "bts rax,7", "bts [rcx],rdx", "shld rax,rcx,cl",
                 "shrd rax,rcx,7", "lock add qword [rcx],rdx",
                 "lock bts qword [rcx],rdx", "cmpxchg rax,rcx",
                 "lock cmpxchg qword [r8+8],r9", "xadd rax,rcx",
                 "lock xadd qword [r8+8],r9", "cmpxchg8b qword [r8+16]",
                 "lock cmpxchg16b oword [r8+16]", "rep movsb", "rep movsq",
                 "rep stosq", "repne scasb", "repe cmpsq", "rdrand rax", "rdseed r8",
                 "rdpid rax", "rdpmc", "rdfsbase r8", "wrgsbase r8", "clflush [r8+8]",
                 "clflushopt [r8+8]", "clwb [r8+8]", "prefetchw [r8+8]",
                 "prefetchwt1 [r8+8]", "serialize", "rdpkru", "wrpkru", "int 80",
                 "fxsave [rax]", "fxsave64 [rax]", "fxrstor [r8+16]", "fxrstor64 [r8+16]",
                 "xsave [rax]", "xsave64 [rax]", "xrstor [r8+32]", "xrstor64 [r8+32]",
                 "xsaveopt [rax]", "xsaveopt64 [rax]", "xsavec [rax]", "xsavec64 [rax]",
                 "xsaves [rax]", "xsaves64 [rax]", "xrstors [r8+64]", "xrstors64 [r8+64]",
                 "enter 4660,31", "jrcxz rel8 fixup", "loop rel8 fixup",
                 "loope rel8 fixup", "loopne rel8 fixup", "jz rel32 fixup"):
        require(case in test, f"Delphi regression case missing: {case}")

    disasm_test = (ROOT / "Tests" / "DUnitX" / "NativeAsm.Tests.AsmJit.pas").read_text(encoding="utf-8-sig")
    for case in ("InstructionMapUnifiedDisassembler", "BreakpointValidationAvx",
                 "DisassemblerExpandedCore", "DisassemblerPrefixesAndStrings", "DisassemblerHleBnd",
                 "DisassemblerSimd", "DisassemblerAvxBmi", "DisassemblerAvxWig", "DisassemblerLengthLimit",
                 "DisassemblerVsib", "DisassemblerMixedDatabases", "DisassemblerCanonicalNop",
                 "JitAllocatorHardening", "JitAllocatorConcurrentCreate"):
        require(case in disasm_test, f"DUnitX disassembler regression missing: {case}")

    print(f"Project integration: OK ({routed} static Builder routes)")
    print("Runtime JSON/parser dependency: none")
    print("Delphi regression source: present")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
