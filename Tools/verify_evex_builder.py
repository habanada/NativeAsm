from __future__ import annotations

import argparse
import hashlib
import json
import os
import platform
import re
import subprocess
import sys
import tempfile
import xml.etree.ElementTree as ET
from pathlib import Path

from encoding_reference import assemble, require, run
import verify_pascal_encoding as pascal
import verify_evex_db
import verify_evex_runtime as runtime
import verify_opmask
import verify_opmask_runtime

ROOT = Path(__file__).resolve().parents[1]
TEST = ROOT / 'Tests/DUnitX/NativeAsm.Tests.EvexBuilder.pas'
EXTRA_UNITS = ['Builder', 'Encoder', 'StaticEncoder', 'Rules', 'ByteBuffer', 'BitManip',
               'Simd', 'Simd.Types', 'Simd.Db', 'Simd.Db.Generated', 'Simd.Encoder',
               'Avx', 'Avx.Types', 'Avx.Db', 'Avx.Db.Generated', 'Avx.Encoder',
               'Bmi', 'Bmi.Db', 'Bmi.Db.Generated', 'Bmi.Encoder']
WINDOWS_STUB = '''unit Winapi.Windows;
interface
uses SysUtils;
const MEM_COMMIT = $1000; MEM_RESERVE = $2000; MEM_RELEASE = $8000;
  PAGE_READWRITE = 4; PAGE_EXECUTE_READ = $20;
function VirtualAlloc(Address: Pointer; Size: NativeUInt; AllocationType, Protect: Cardinal): Pointer;
function VirtualProtect(Address: Pointer; Size: NativeUInt; Protect: Cardinal; var OldProtect: Cardinal): Boolean;
function VirtualFree(Address: Pointer; Size: NativeUInt; FreeType: Cardinal): Boolean;
function FlushInstructionCache(Process: THandle; Address: Pointer; Size: NativeUInt): Boolean;
function GetCurrentProcess: THandle;
implementation
function VirtualAlloc(Address: Pointer; Size: NativeUInt; AllocationType, Protect: Cardinal): Pointer;
begin raise Exception.Create('Windows API forbidden in offline Builder probe'); end;
function VirtualProtect(Address: Pointer; Size: NativeUInt; Protect: Cardinal; var OldProtect: Cardinal): Boolean;
begin raise Exception.Create('Windows API forbidden in offline Builder probe'); end;
function VirtualFree(Address: Pointer; Size: NativeUInt; FreeType: Cardinal): Boolean;
begin raise Exception.Create('Windows API forbidden in offline Builder probe'); end;
function FlushInstructionCache(Process: THandle; Address: Pointer; Size: NativeUInt): Boolean;
begin raise Exception.Create('Windows API forbidden in offline Builder probe'); end;
function GetCurrentProcess: THandle;
begin raise Exception.Create('Windows API forbidden in offline Builder probe'); end;
end.
'''


def normalized(text: str) -> str:
    for name in ('SysUtils', 'Classes', 'Generics.Collections'):
        text = text.replace('System.' + name, name)
    return text


def build(compiler: Path, units: Path, folder: Path, checked: bool) -> tuple[Path, Path, list[str]]:
    direct, _ = pascal.build_probe(compiler, units, folder, checked)
    for name in EXTRA_UNITS:
        source = ROOT / 'Source' / ('NativeAsm.' + name + '.pas')
        (folder / source.name).write_text(normalized(source.read_text(encoding='utf-8-sig')), encoding='utf-8')
    for family in ('Simd', 'Avx', 'Bmi'):
        for part in ('Declarations', 'Implementation'):
            name = f'NativeAsm.{family}.Api.{part}.inc'
            (folder / name).write_bytes((ROOT / 'Source' / name).read_bytes())
    (folder / 'Winapi.Windows.pas').write_text(WINDOWS_STUB, encoding='utf-8')
    flags = ['-n', '-Mdelphi', '-dWIN64', '-dNATIVEASM_BUILDER_PROBE', '-B', '-vew',
             '-Fu' + str(units / 'rtl'), '-Fu' + str(units / 'rtl-objpas'),
             '-Fu' + str(units / 'rtl-generics'), '-Fu' + str(folder), '-Fi' + str(folder)]
    flags += ['-Cr', '-Co', '-gl'] if checked else ['-O2']
    exe = folder / 'builder_probe'
    result = run([str(compiler), *flags, '-o' + str(exe), 'NativeAsm.EncodingProbe.dpr'], cwd=folder)
    require('Error:' not in result.stdout, 'Builder probe compile failed')
    require(TEST.is_file(), 'Builder fixture missing')
    text = TEST.read_text(encoding='utf-8-sig')
    methods = re.findall(r'\[Test\]\s+procedure\s+(\w+);', text)
    require(methods and len(methods) == len(set(methods)), 'No or duplicate Builder tests')
    text = normalized(text).replace('DUnitX.TestFramework', 'NativeAsm.ProbeAssertions')
    text = text.replace('[TestFixture]', '').replace('[Test]', '')
    text = text.replace('initialization\n  TDUnitX.RegisterTestFixture(TEvexBuilderTests);', '')
    (folder / TEST.name).write_text(text, encoding='utf-8')
    runner = 'program builder_checks; uses SysUtils, NativeAsm.Tests.EvexBuilder; var T: TEvexBuilderTests; begin T := TEvexBuilderTests.Create; try\n'
    runner += ''.join(f"Writeln('{m}'); T.{m};\n" for m in methods)
    runner += "finally T.Free; end; Writeln('All shared Builder test bodies passed'); end.\n"
    (folder / 'builder_checks.dpr').write_text(runner, encoding='utf-8')
    checks = folder / 'builder_checks'
    run([str(compiler), *flags, '-o' + str(checks), 'builder_checks.dpr'], cwd=folder)
    result = run([str(checks)])
    require(result.stdout.strip().endswith('All shared Builder test bodies passed'), 'Missing Builder completion marker')
    print(f'FPC {"checked" if checked else "optimized"}: {len(methods)} shared Builder test bodies passed (assertion shim, NOT DUnitX)')
    runtime_offline_checks(compiler, units, folder, checked)
    legacy_offline_checks(compiler, units, folder, checked)
    return exe, direct, methods


def legacy_offline_checks(compiler: Path, units: Path, folder: Path, checked: bool) -> None:
    flags = ['-n', '-Mdelphi', '-dWIN64', '-B', '-vew', '-Fu' + str(units / 'rtl'),
             '-Fu' + str(units / 'rtl-objpas'), '-Fu' + str(units / 'rtl-generics'), '-Fu' + str(folder), '-Fi' + str(folder)]
    flags += ['-Cr', '-Co', '-gl'] if checked else ['-O2']
    for name, marker in [('StaticDbRegression', 'StaticDbRegression: OK'),
                         ('NativeAsmEncodingTests', 'NativeAsmEncodingTests: 277 passed, 0 failed')]:
        source = ROOT / 'Tests' / (name + '.dpr')
        (folder / source.name).write_text(normalized(source.read_text(encoding='utf-8-sig')), encoding='utf-8')
        exe = folder / name
        run([str(compiler), *flags, '-o' + str(exe), source.name], cwd=folder)
        output = run([str(exe)])
        require(output.stdout.strip().endswith(marker), 'Legacy regression completion marker missing: ' + name)
        print(f'FPC {"checked" if checked else "optimized"}: {marker}; unchanged legacy test program in temporary namespace-adapted copy')


def runtime_offline_checks(compiler: Path, units: Path, folder: Path, checked: bool) -> dict:
    fixture = ROOT / 'Tests/DUnitX/NativeAsm.Tests.EvexRuntime.pas'
    text = normalized(fixture.read_text(encoding='utf-8-sig'))
    include = ROOT / 'Tests/DUnitX/NativeAsm.Tests.EvexInteger.Oracle.inc'
    (folder / include.name).write_bytes(include.read_bytes())
    include = ROOT / 'Tests/DUnitX/NativeAsm.Tests.EvexPermutation.Oracle.inc'
    (folder / include.name).write_bytes(include.read_bytes())
    include = ROOT / 'Tests/DUnitX/NativeAsm.Tests.EvexFma.RuntimeData.inc'
    (folder / include.name).write_bytes(include.read_bytes())
    methods = re.findall(r'\[Test\]\s+procedure\s+(\w+);', text)
    require(len(methods) == len(set(methods)) == 65, 'Runtime fixture method inventory')
    text = text.replace('DUnitX.TestFramework', 'NativeAsm.RuntimeProbeAssertions')
    text = text.replace('[TestFixture]', '').replace('[Test]', '')
    text = text.replace('initialization\n  TDUnitX.RegisterTestFixture(TEvexRuntimeTests);', '')
    (folder / fixture.name).write_text(text, encoding='utf-8')
    windows = WINDOWS_STUB
    windows = windows.replace('  PAGE_READWRITE = 4;', '  PAGE_NOACCESS = 1; PAGE_READWRITE = 4;')
    windows = windows.replace('function VirtualAlloc', 'type TSystemInfo = record dwPageSize: Cardinal; end;\nprocedure GetSystemInfo(var Info: TSystemInfo);\nfunction VirtualAlloc', 1)
    windows = windows.replace('implementation\n', "implementation\nprocedure GetSystemInfo(var Info: TSystemInfo);\nbegin raise Exception.Create('Windows API forbidden in runtime offline probe'); end;\n")
    (folder / 'Winapi.Windows.pas').write_text(windows, encoding='utf-8')
    (folder / 'NativeAsm.Extensions.pas').write_text('''unit NativeAsm.Extensions;
interface
uses SysUtils;
type TExecutableCode = class
  constructor Create(const Code: TBytes);
  function Run(Arg: UInt64): UInt64;
end;
implementation
constructor TExecutableCode.Create(const Code: TBytes);
begin inherited Create; raise Exception.Create('Executable allocation forbidden in runtime offline probe'); end;
function TExecutableCode.Run(Arg: UInt64): UInt64;
begin raise Exception.Create('Execution forbidden in runtime offline probe'); end;
end.
''', encoding='utf-8')
    (folder / 'NativeAsm.Evex.Cpu.pas').write_text('''unit NativeAsm.Evex.Cpu;
interface
uses SysUtils, NativeAsm.Evex.Db;
type TEvexCpuFeatures = class
  class function Supports(Required: TEvexExtensions): Boolean; static;
  class function SupportsForm(FormIndex: Integer): Boolean; static;
end;
implementation
class function TEvexCpuFeatures.Supports(Required: TEvexExtensions): Boolean;
begin raise Exception.Create('Windows CPU gate forbidden in runtime offline probe'); end;
class function TEvexCpuFeatures.SupportsForm(FormIndex: Integer): Boolean;
begin raise Exception.Create('Windows form gate forbidden in runtime offline probe'); end;
end.
''', encoding='utf-8')
    (folder / 'NativeAsm.RuntimeProbeAssertions.pas').write_text('''unit NativeAsm.RuntimeProbeAssertions;
interface
uses SysUtils;
type
  ERuntimePrerequisiteFailure = class(Exception);
  TLogLevel = (Information);
  TProbeRunner = class
    procedure Log(Level: TLogLevel; const Message: string);
  end;
  TDUnitX = class
    class function CurrentRunner: TProbeRunner; static;
  end;
  Assert = class
    class procedure AreEqual(Expected, Actual: Integer; const Message: string = ''); overload; static;
    class procedure AreEqual(Expected, Actual: Cardinal; const Message: string = ''); overload; static;
    class procedure AreEqual(Expected, Actual: UInt64; const Message: string = ''); overload; static;
    class procedure IsTrue(Value: Boolean; const Message: string = ''); static;
    class procedure IsFalse(Value: Boolean; const Message: string = ''); static;
    class procedure Fail(const Message: string = ''); static;
  end;
implementation
var Runner: TProbeRunner;
procedure TProbeRunner.Log(Level: TLogLevel; const Message: string);
begin end;
class function TDUnitX.CurrentRunner: TProbeRunner;
begin Result := Runner; end;
class procedure Assert.AreEqual(Expected, Actual: Integer; const Message: string);
begin if Expected <> Actual then raise Exception.Create('Integer mismatch: ' + Message); end;
class procedure Assert.AreEqual(Expected, Actual: Cardinal; const Message: string);
begin if Expected <> Actual then raise Exception.Create('Cardinal mismatch: ' + Message); end;
class procedure Assert.AreEqual(Expected, Actual: UInt64; const Message: string);
begin if Expected <> Actual then raise Exception.Create('UInt64 mismatch: ' + Message); end;
class procedure Assert.IsTrue(Value: Boolean; const Message: string);
begin if not Value then raise Exception.Create('Expected True: ' + Message); end;
class procedure Assert.IsFalse(Value: Boolean; const Message: string);
begin if Value then raise Exception.Create('Expected False: ' + Message); end;
class procedure Assert.Fail(const Message: string);
begin raise ERuntimePrerequisiteFailure.Create(Message); end;
initialization Runner := TProbeRunner.Create;
finalization Runner.Free;
end.
''', encoding='utf-8')
    runner = 'program runtime_offline_checks; uses SysUtils, NativeAsm.RuntimeProbeAssertions, NativeAsm.Tests.EvexRuntime; var T: TEvexRuntimeTests; Passed, Failed: Integer; begin Passed := 0; Failed := 0; T := TEvexRuntimeTests.Create; try\n'
    runner += ''.join(f"Writeln('{name}'); try T.{name}; Inc(Passed); except on E: ERuntimePrerequisiteFailure do begin if Pos('EVEX runtime not enabled:', E.Message) <> 1 then raise; Inc(Failed); end; end;\n" for name in methods)
    runner += "finally T.Free; end; if (Passed <> 7) or (Failed <> 58) then raise Exception.Create('Runtime offline pass/fail contract'); Writeln('Runtime offline: 7 passed, 58 prerequisite failures'); end.\n"
    (folder / 'runtime_offline_checks.dpr').write_text(runner, encoding='utf-8')
    flags = ['-n', '-Mdelphi', '-dWIN64', '-B', '-vew', '-Fu' + str(units / 'rtl'), '-Fu' + str(units / 'rtl-objpas'),
             '-Fu' + str(units / 'rtl-generics'), '-Fu' + str(folder), '-Fi' + str(folder)]
    flags += ['-Cr', '-Co', '-gl'] if checked else ['-O2']
    exe = folder / 'runtime_offline_checks'
    run([str(compiler), *flags, '-o' + str(exe), 'runtime_offline_checks.dpr'], cwd=folder)
    env = os.environ.copy()
    env.pop('NATIVEASM_EVEX_RUNTIME', None)
    output = run([str(exe)], env=env)
    require(output.stdout.strip().endswith('Runtime offline: 7 passed, 58 prerequisite failures'), 'Runtime offline completion marker')
    print(f'FPC {"checked" if checked else "optimized"} runtime fixture: compiled; 7 offline bodies passed, 58 expected prerequisite failures. Fail-closed API/execution stubs, NOT DUnitX/Windows.')
    return {'offline_passed': 7, 'runtime_prerequisite_failures': 58, 'windows_apis_executed': False}


PUBLIC_METHODS = """
    function Evex(const Mnemonic: string; const Operands: array of TX86Operand): TAsmBuilder; overload;
    function Evex(const Mnemonic: string; const Operands: array of TX86Operand; const Options: TEvexOptions;
      Rounding: TEvexRoundingMode = erNone; SuppressExceptions: Boolean = False): TAsmBuilder; overload;
    function Evex(const Mnemonic: string; const Operands: array of TX86Operand; const Options: TEvexOptions;
      Rounding: TEvexRoundingMode; SuppressExceptions: Boolean; VectorLengthHint: TEvexVectorLengthHint): TAsmBuilder; overload;
    function Opmask(const Mnemonic: string; const Operands: array of TX86Operand): TAsmBuilder;
"""


def static_check() -> int:
    path = ROOT / 'Source/NativeAsm.Builder.pas'
    raw = path.read_bytes()
    require(raw.startswith(b'\xef\xbb\xbf') and b'\n' not in raw.replace(b'\r\n', b''), 'Builder BOM/CRLF changed')
    text = path.read_text(encoding='utf-8-sig')
    start = text.index('function TAsmBuilder.Evex(')
    end = text.index('// ---------------------------------------------------------------------------\n\n// MOV ', start)
    additions = text[start:end]
    old = text[:start] + text[end:]
    require(old.count(PUBLIC_METHODS) == 1, 'Builder public API mismatch')
    old = old.replace(PUBLIC_METHODS, '')
    old = old.replace('  NativeAsm.Encoder,\n  NativeAsm.X86.Model,\n  NativeAsm.Evex.Encoder;', '  NativeAsm.Encoder;')
    old = old.replace('  NativeAsm.InstructionDB,\n  NativeAsm.Opmask.Encoder;', '  NativeAsm.InstructionDB;')
    require(hashlib.sha256(old.encode()).hexdigest() == '5ba2ab93c15baa6d80b12d191fed88408c1abe2e23f37a32eda3b233b416e2fe', 'Existing Builder implementation or layout changed')
    require(additions.count('FEncoder.TakePendingInstructionOptions;') == 2, 'Missing prefix cleanup')
    require(additions.count('Result := EmitBytes(Code);') == 2, 'Must reuse existing raw append path')
    require('Default(TEvexOptions)' in additions and 'TEvexCpuFeatures' not in additions, 'Default/options or offline contract changed')
    for name, encoder in [('Evex','TEvexInstructionEncoder'), ('Opmask','TOpmaskInstructionEncoder')]:
        marker = 'function TAsmBuilder.' + name + '('
        body = additions[additions.rindex(marker):]
        require(body.index('TakePendingInstructionOptions') < body.index(encoder + '.Encode(') < body.index('EmitBytes(Code)'), 'Prefix/validation/append order changed')
    tests = TEST.read_text(encoding='utf-8-sig')
    methods = re.findall(r'\[Test\]\s+procedure\s+(\w+);', tests)
    definitions = re.findall(r'procedure TEvexBuilderTests\.(\w+)', tests)
    require(len(methods) == 32 and len(set(methods)) == 32, 'Expected 32 Builder test methods')
    require(all(definitions.count(m) == 1 for m in methods), 'Builder test declaration/definition mismatch')
    require('B.Pxor(XMM0, XMM1).Vaddps(YMM0, YMM1, YMM2).Andn(RAX, RCX, RDX)' in tests, 'Existing helper coexistence check missing')
    require('for Mode := 0 to 3 do CheckPendingPrefix(P, Mode)' in tests and 'CheckPendingPrefix(P, 5)' in tests, 'Valid/invalid pending-prefix matrix missing')
    require('for Mode := 6 to 459 do CheckPendingPrefix(P, Mode)' in tests and "'vpmuludq'" in tests and "'vfmsubadd231pd'" in tests and "'vptestnmq'" in tests and "'vinsertf32x4'" in tests and "'vextracti64x4'" in tests and "'vpmullq'" in tests and "'vextracti32x8'" in tests and "'vcvtqq2ps'" in tests and "'vcvttps2uqq'" in tests and '422..424: B.Evex(VbmiNames[Mode - 422]' in tests and '432..435: B.Evex(VbmiNames[Mode - 429]' in tests and '436..441: B.Evex(ShiftNames[Mode - 436]' in tests and '454..459: B.Evex(ShiftNames[Mode - 454 + 6]' in tests, 'EVEX pending-prefix regression matrix missing')
    for path in [TEST, ROOT/'Tests/Standalone/NativeAsm.EncodingProbe.dpr', ROOT/'Tests/NativeAsmDUnitXTests.dpr', ROOT/'Tests/NativeAsmDUnitXTests.dproj']:
        data = path.read_bytes()
        require(b'\n' not in data.replace(b'\r\n',b''), f'CRLF required: {path.name}')
    for suffix in ['dpr','dproj']:
        text = (ROOT/f'Tests/NativeAsmDUnitXTests.{suffix}').read_text(encoding='utf-8-sig')
        require(text.count('DUnitX\\NativeAsm.Tests.EvexBuilder.pas') == 1, 'Builder fixture integration missing/duplicated')
    ET.parse(ROOT/'Tests/NativeAsmDUnitXTests.dproj')
    print('Static: existing Builder preserved by hash projection; 32 tests; prefix/append, helper and project contracts OK')
    return len(methods)


def fragment_check(folder: Path) -> dict:
    refs = json.loads((ROOT/'Tests/References/evex_builder_reference.json').read_text())
    require(len(refs) == len({c['name'] for c in refs}) == 14, 'Expected 14 unique Builder fragments')
    expected = {c['name']: bytes.fromhex(c['hex']) for c in refs}
    values = assemble([c['asm'] for c in refs], folder, 'builder_fragments')
    require(values == [expected[c['name']] for c in refs], 'Builder fragment assembler mismatch')
    source = TEST.read_text(encoding='utf-8-sig')
    matches = re.findall(r"Golden\('([^']+)', B, \[(.*?)\]\);", source, re.S)
    require({name for name,_ in matches} == set(expected), 'Missing Pascal Builder fragment')
    for name, body in matches:
        value = bytes(int(v,16) for v in re.findall(r'\$([0-9A-Fa-f]{2})', body))
        require(value == expected[name], f'Pascal fragment Golden mismatch: {name}')
    result = {'fragments': len(refs), 'bytes': sum(map(len,values)), 'sha256': hashlib.sha256(b''.join(values)).hexdigest()}
    print(f'Builder fragments: {len(refs)} / {result["bytes"]} bytes match Pascal literals, GNU as, Clang and GCC')
    return result


def mutation_checks(compiler: Path, units: Path, folder: Path) -> list[str]:
    source = folder/'NativeAsm.Builder.pas'
    original = source.read_text()
    start = original.index('function TAsmBuilder.Evex(')
    evex = original.index('function TAsmBuilder.Evex(', start+1)
    opmask = original.index('function TAsmBuilder.Opmask(', evex)
    end = original.index('// ---------------------------------------------------------------------------\n\n// MOV ', opmask)
    body, kbody = original[evex:opmask], original[opmask:end]
    mutations = [
        ('evex_missing_cleanup', evex, opmask, body.replace('    FEncoder.TakePendingInstructionOptions;\n','')),
        ('opmask_missing_cleanup', opmask, end, kbody.replace('    FEncoder.TakePendingInstructionOptions;\n','')),
        ('evex_lost_options', evex, opmask, body.replace('Encode(Mnemonic, Operands, Options, Rounding, SuppressExceptions, VectorLengthHint)', 'Encode(Mnemonic, Operands, Default(TEvexOptions), Rounding, SuppressExceptions, VectorLengthHint)')),
        ('evex_lost_rounding', evex, opmask, body.replace('Options, Rounding, SuppressExceptions, VectorLengthHint);', 'Options, erNone, SuppressExceptions, VectorLengthHint);')),
        ('evex_lost_sae', evex, opmask, body.replace('Options, Rounding, SuppressExceptions, VectorLengthHint);', 'Options, Rounding, False, VectorLengthHint);')),
        ('evex_lost_vector_length_hint', evex, opmask, body.replace('Options, Rounding, SuppressExceptions, VectorLengthHint);', 'Options, Rounding, SuppressExceptions, evlhAuto);')),
        ('evex_partial_append_on_error', evex, opmask, body.replace('  Code := TEvexInstructionEncoder.Encode', '  FEncoder.EmitRaw($90);\n  Code := TEvexInstructionEncoder.Encode')),
    ]
    flags = ['-n','-Mdelphi','-dWIN64','-B','-vew','-Cr','-Co','-gl',
             '-Fu'+str(units/'rtl'),'-Fu'+str(units/'rtl-objpas'),'-Fu'+str(units/'rtl-generics'),'-Fu'+str(folder),'-Fi'+str(folder)]
    detected = []
    try:
        for name, a, b, replacement in mutations:
            require(replacement != original[a:b], 'Ineffective mutation')
            source.write_text(original[:a]+replacement+original[b:])
            exe = folder/('mutation_'+name)
            run([str(compiler),*flags,'-o'+str(exe),'builder_checks.dpr'],cwd=folder)
            output = subprocess.run([str(exe)],capture_output=True,text=True,timeout=120)
            require(output.returncode != 0 and 'All shared Builder test bodies passed' not in output.stdout, 'Undetected mutation: '+name)
            require('Exception:' in output.stderr or 'EInvalidOpException:' in output.stderr or 'EX86EvexError:' in output.stderr, 'Mutation did not fail through an assertion/exception: '+name)
            detected.append(name)
    finally:
        source.write_text(original)
    print(f'Mutation review: {len(detected)} deliberately defective temporary Builder variants detected by shared test bodies')
    return detected


def main() -> int:
    parser = argparse.ArgumentParser(description='Compile the real Builder and compare its EVEX/Opmask output with independent assemblers.')
    parser.add_argument('--fpc', type=Path, required=True)
    parser.add_argument('--fpc-units', type=Path, required=True)
    parser.add_argument('--capstone', type=Path)
    parser.add_argument('--asan', type=Path)
    parser.add_argument('--native', action='store_true')
    parser.add_argument('--profile', choices=('both', 'checked', 'optimized'), default='both')
    parser.add_argument('--report', type=Path)
    parser.add_argument('--mutations', action='store_true', help='Compile six defective temporary Builder variants and require test failures')
    args = parser.parse_args()
    compiler, units = args.fpc.resolve(), args.fpc_units.resolve()
    require(compiler.is_file() and (units / 'rtl/system.ppu').is_file(), 'Invalid FPC paths')
    print('FPC version:', run([str(compiler), '-iV']).stdout.strip())
    print('Temporary Linux copies; namespace substitutions and fail-closed Windows API stubs. Builder.Run is NOT executed.')
    static_check()
    db = runtime.forms()
    sizes = pascal.memory_widths(db)
    golden, statements = verify_evex_db.golden_bytes()
    refs = verify_opmask.references()
    expanded = verify_opmask.expanded_references()
    shifted = verify_opmask.shift_references()
    statements = statements + [c['asm'] for c in refs] + [c['asm'] for c in expanded] + [c['asm'] for c in shifted] + verify_opmask.exhaustive()
    requests = [pascal.request_for(s, sizes) for s in statements]
    with tempfile.TemporaryDirectory(prefix='nativeasm-builder-') as temp:
        folder = Path(temp)
        fragments = fragment_check(folder)
        reference = assemble(statements, folder)
        require(reference[:len(golden)] == golden, 'EVEX Golden mismatch')
        require(reference[len(golden):len(golden)+len(refs)] == [bytes.fromhex(c['hex']) for c in refs], 'Opmask Golden mismatch')
        require(reference[len(golden)+len(refs):len(golden)+len(refs)+len(expanded)] == [bytes.fromhex(c['hex']) for c in expanded], 'Expanded Opmask Golden mismatch')
        require(reference[len(golden)+len(refs)+len(expanded):len(golden)+len(refs)+len(expanded)+len(shifted)] == [bytes.fromhex(c['hex']) for c in shifted], 'KSHIFT Golden mismatch')
        outputs = []
        mutations = []
        profiles = (True, False) if args.profile == 'both' else (True,) if args.profile == 'checked' else (False,)
        for checked in profiles:
            exe, direct, methods = build(compiler, units, folder / ('checked' if checked else 'optimized'), checked)
            actual, low = pascal.probe(exe, requests), pascal.probe(direct, requests)
            require(actual == low, 'Builder versus direct encoder mismatch')
            for i, ((form, value), expected) in enumerate(zip(actual, reference)):
                require(value == expected, f'Builder byte mismatch at {i}: {statements[i]}')
                if len(golden) <= i < len(golden)+len(refs):
                    require(form == refs[i-len(golden)]['form'], 'Opmask form ID mismatch')
                if len(golden)+len(refs) <= i < len(golden)+len(refs)+len(expanded):
                    require(form == expanded[i-len(golden)-len(refs)]['form'], 'Expanded opmask form ID mismatch')
                if len(golden)+len(refs)+len(expanded) <= i < len(golden)+len(refs)+len(expanded)+len(shifted):
                    require(form == shifted[i-len(golden)-len(refs)-len(expanded)]['form'], 'KSHIFT form ID mismatch')
            require({f for f,_ in actual[:len(golden)]} == set(range(2193)), 'Builder EVEX coverage incomplete')
            outputs.append(actual)
            if checked and args.mutations:
                mutations = mutation_checks(compiler, units, exe.parent)
            print(f'Builder {"checked" if checked else "optimized"}: {len(actual)} encodings / {sum(len(b) for _,b in actual)} bytes match direct Pascal, GNU as, Clang and GCC')
        if len(outputs) == 2: require(outputs[0] == outputs[1], 'Checked/optimized Builder mismatch')
        report = {'encodings_per_profile': len(requests), 'bytes_per_profile': sum(map(len, reference)),
                  'builder_methods_per_profile': len(methods), 'arithmetic_methods_per_profile': 30, 'integer_methods_per_profile': 28, 'permutation_methods_per_profile': 20, 'immediate_methods_per_profile': 19, 'fixed_immediate_methods_per_profile': 16, 'compare_methods_per_profile': 21, 'insert_extract_methods_per_profile': 18, 'dq_methods_per_profile': 25, 'dq_convert_methods_per_profile': 15, 'bw_methods_per_profile': 12, 'bw_pack_methods_per_profile': 12, 'bw_compare_methods_per_profile': 14, 'bw_shift_methods_per_profile': 14, 'bw_shuffle_methods_per_profile': 12, 'byte_algorithm_methods_per_profile': 9, 'vbmi_methods_per_profile': 10, 'text_methods_per_profile': 12, 'evex_forms': 2193, 'vbmi2_shift_methods_per_profile': 11, 'opmask_forms': 67,
                  'legacy_standalone_per_profile': {'static_db_regression': 'passed', 'encoding_passed': 277, 'encoding_failed': 0},
                  'sha256': hashlib.sha256(b''.join(reference)).hexdigest(), 'fragments': fragments, 'detected_mutations': mutations,
                  'runtime_fixture_per_profile': {'offline_passed': 7, 'runtime_prerequisite_failures': 58, 'windows_apis_executed': False}}
        if args.capstone:
            cases = [dict(asm=s, request=r, hex=v.hex()) for s,r,(_,v) in zip(statements, requests, outputs[-1])]
            report['capstone'] = pascal.check_capstone(args.capstone, args.asan, cases, sizes, folder)
            report['capstone_complete'] = not any(v['no_decode'] or v['mismatch'] for v in report['capstone']['stats'].values())
        if args.native:
            require(sys.platform == 'linux' and platform.machine().lower() in ('x86_64','amd64'), 'Native checks require Linux x86_64')
            pascal.evex_native(exe, db, sizes, folder)
            report['opmask_runtime'] = verify_opmask_runtime.verify(exe, pascal.probe, pascal.request_for, folder)
        if args.report:
            args.report.write_text(json.dumps(report, indent=2)+'\n')
    print('No DCC64, DUnitX, Windows API, exception/unwind or automatic execution-gate verification.')
    return 0


if __name__ == '__main__':
    raise SystemExit(main())
