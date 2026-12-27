from __future__ import annotations

import argparse
import ctypes
import hashlib
import json
import os
import platform
import re
import subprocess
import sys
import tempfile
from pathlib import Path

from encoding_reference import assemble, require, run, statement, tool
import verify_evex_db
import verify_evex_runtime as runtime
import verify_opmask
import verify_opmask_runtime

ROOT = Path(__file__).resolve().parents[1]
UNITS = ['Types', 'InstructionDB', 'InstructionDB.Generated', 'X86.Model', 'X86.Addressing',
         'X86.Prefixes', 'X86.Encoding', 'Evex.Db', 'Evex.Db.Generated', 'Evex.Encoder',
         'Opmask.Db', 'Opmask.Db.Generated', 'Opmask.Encoder']


def build_probe(compiler: Path, units: Path, folder: Path, checked: bool) -> tuple[Path, list[str]]:
    folder.mkdir()
    for name in UNITS:
        src = ROOT / 'Source' / ('NativeAsm.' + name + '.pas')
        text = src.read_text(encoding='utf-8-sig').replace('System.SysUtils', 'SysUtils')
        (folder / src.name).write_text(text, encoding='utf-8')
    source = ROOT / 'Tests/Standalone/NativeAsm.EncodingProbe.dpr'
    (folder / source.name).write_text(source.read_text(encoding='utf-8-sig').replace('System.SysUtils', 'SysUtils'))
    flags = ['-n', '-Mdelphi', '-dWIN64', '-B', '-vew', '-Fu' + str(units / 'rtl'), '-Fu' + str(units / 'rtl-objpas'), '-Fu' + str(folder), '-Fi' + str(folder)]
    flags += ['-Cr', '-Co', '-gl'] if checked else ['-O2']
    exe = folder / 'encoding_probe'
    compiled = run([str(compiler), *flags, '-o' + str(exe), source.name], cwd=folder)
    require('Error:' not in compiled.stdout, 'FPC compiler error')
    tests = ROOT / 'Tests/DUnitX/NativeAsm.Tests.Opmask.pas'
    text = tests.read_text(encoding='utf-8-sig')
    methods = re.findall(r'\[Test\]\s+procedure\s+(\w+);', text)
    text = text.replace('System.SysUtils', 'SysUtils').replace('DUnitX.TestFramework', 'NativeAsm.ProbeAssertions')
    text = text.replace('[TestFixture]', '').replace('[Test]', '').replace('initialization\n  TDUnitX.RegisterTestFixture(TOpmaskTests);', '')
    (folder / tests.name).write_text(text, encoding='utf-8')
    (folder / verify_opmask.GOLDEN.name).write_bytes(verify_opmask.GOLDEN.read_bytes())
    expanded = ROOT / "Tests/DUnitX/NativeAsm.Tests.Opmask.Expanded.Golden.inc"
    (folder / expanded.name).write_bytes(expanded.read_bytes())
    shift = ROOT / "Tests/DUnitX/NativeAsm.Tests.Opmask.Shift.Golden.inc"
    (folder / shift.name).write_bytes(shift.read_bytes())
    (folder / 'NativeAsm.ProbeAssertions.pas').write_text('''unit NativeAsm.ProbeAssertions;
interface
uses SysUtils;
type Assert = class
  class procedure AreEqual(Expected, Actual: Integer); overload; static;
  class procedure AreEqual(const Expected, Actual: string); overload; static;
  class procedure IsTrue(Value: Boolean; const Message: string = ''); static;
  class procedure IsFalse(Value: Boolean; const Message: string = ''); static;
end;
implementation
class procedure Assert.AreEqual(Expected, Actual: Integer);
begin if Expected <> Actual then raise Exception.CreateFmt('Expected %d, actual %d', [Expected, Actual]); end;
class procedure Assert.AreEqual(const Expected, Actual: string);
begin if Expected <> Actual then raise Exception.Create('Expected ' + Expected + ', actual ' + Actual); end;
class procedure Assert.IsTrue(Value: Boolean; const Message: string);
begin if not Value then raise Exception.Create('Expected True: ' + Message); end;
class procedure Assert.IsFalse(Value: Boolean; const Message: string);
begin if Value then raise Exception.Create('Expected False: ' + Message); end;
end.
''')
    runner = "program checks; uses SysUtils, NativeAsm.Tests.Opmask; var T: TOpmaskTests; begin T := TOpmaskTests.Create; try\n"
    for name in methods:
        runner += f"Writeln('{name}'); T.{name};\n"
    runner += "finally T.Free; end; Writeln('All shared opmask check bodies passed'); end.\n"
    (folder / 'checks.dpr').write_text(runner)
    checks = folder / 'checks'
    compiled = run([str(compiler), *flags, '-o' + str(checks), 'checks.dpr'], cwd=folder)
    require('Error:' not in compiled.stdout, 'FPC check compile error')
    output = run([str(checks)])
    require(output.stdout.strip().endswith('All shared opmask check bodies passed'), 'Missing check completion marker')
    print(f'FPC {"range/overflow checked" if checked else "optimized -O2"}: {len(methods)} shared Opmask test bodies passed (assertion shim, NOT DUnitX)')
    arithmetic = ROOT / 'Tests/DUnitX/NativeAsm.Tests.EvexArithmetic.pas'
    text = arithmetic.read_text(encoding='utf-8-sig')
    arithmetic_methods = re.findall(r'\[Test\]\s+procedure\s+(\w+);', text)
    require(len(arithmetic_methods) == 30 and len(set(arithmetic_methods)) == 30, 'Expected 30 arithmetic test bodies')
    text = text.replace('System.SysUtils', 'SysUtils').replace('DUnitX.TestFramework', 'NativeAsm.ProbeAssertions')
    text = text.replace('[TestFixture]', '').replace('[Test]', '').replace('initialization\n  TDUnitX.RegisterTestFixture(TEvexArithmeticTests);', '')
    (folder / arithmetic.name).write_text(text, encoding='utf-8')
    for include in (ROOT / 'Tests/DUnitX').glob('NativeAsm.Tests.EvexFma.*.inc'):
        (folder / include.name).write_bytes(include.read_bytes())
    runner = 'program arithmetic_checks; uses SysUtils, NativeAsm.Tests.EvexArithmetic; var T: TEvexArithmeticTests; begin T := TEvexArithmeticTests.Create; try\n'
    runner += ''.join(f"Writeln('{name}'); T.{name};\n" for name in arithmetic_methods)
    runner += "finally T.Free; end; Writeln('All shared arithmetic check bodies passed'); end.\n"
    (folder / 'arithmetic_checks.dpr').write_text(runner)
    checks = folder / 'arithmetic_checks'
    compiled = run([str(compiler), *flags, '-o' + str(checks), 'arithmetic_checks.dpr'], cwd=folder)
    require('Error:' not in compiled.stdout, 'FPC arithmetic compile error')
    output = run([str(checks)])
    require(output.stdout.strip().endswith('All shared arithmetic check bodies passed'), 'Missing arithmetic completion marker')
    print(f'FPC {"checked" if checked else "optimized"}: {len(arithmetic_methods)} shared arithmetic test bodies passed (assertion shim, NOT DUnitX)')
    integer = ROOT / 'Tests/DUnitX/NativeAsm.Tests.EvexInteger.pas'
    text = integer.read_text(encoding='utf-8-sig')
    integer_methods = re.findall(r'\[Test\]\s+procedure\s+(\w+);', text)
    require(len(integer_methods) == 28 and len(set(integer_methods)) == 28, 'Expected 28 integer test bodies')
    text = text.replace('System.SysUtils', 'SysUtils').replace('DUnitX.TestFramework', 'NativeAsm.ProbeAssertions')
    text = text.replace('[TestFixture]', '').replace('[Test]', '').replace('initialization\n  TDUnitX.RegisterTestFixture(TEvexIntegerTests);', '')
    (folder / integer.name).write_text(text, encoding='utf-8')
    for suffix in ('Data', 'Families'):
        include = ROOT / f'Tests/DUnitX/NativeAsm.Tests.EvexInteger.{suffix}.inc'
        (folder / include.name).write_bytes(include.read_bytes())
    runner = 'program integer_checks; uses SysUtils, NativeAsm.Tests.EvexInteger; var T: TEvexIntegerTests; begin T := TEvexIntegerTests.Create; try\n'
    runner += ''.join(f"Writeln('{name}'); T.{name};\n" for name in integer_methods)
    runner += "finally T.Free; end; Writeln('All shared integer check bodies passed'); end.\n"
    (folder / 'integer_checks.dpr').write_text(runner)
    checks = folder / 'integer_checks'
    compiled = run([str(compiler), *flags, '-o' + str(checks), 'integer_checks.dpr'], cwd=folder)
    require('Error:' not in compiled.stdout, 'FPC integer compile error')
    output = run([str(checks)])
    require(output.stdout.strip().endswith('All shared integer check bodies passed'), 'Missing integer completion marker')
    print(f'FPC {"checked" if checked else "optimized"}: {len(integer_methods)} shared integer test bodies passed (assertion shim, NOT DUnitX)')
    permutation = ROOT / 'Tests/DUnitX/NativeAsm.Tests.EvexPermutation.pas'
    text = permutation.read_text(encoding='utf-8-sig')
    permutation_methods = re.findall(r'\[Test\]\s+procedure\s+(\w+);', text)
    require(len(permutation_methods) == len(set(permutation_methods)) == 20, 'Expected 20 permutation test bodies')
    text = text.replace('System.SysUtils', 'SysUtils').replace('DUnitX.TestFramework', 'NativeAsm.ProbeAssertions')
    text = text.replace('[TestFixture]', '').replace('[Test]', '').replace('initialization\n  TDUnitX.RegisterTestFixture(TEvexPermutationTests);', '')
    (folder / permutation.name).write_text(text, encoding='utf-8')
    for include in (ROOT / 'Tests/DUnitX').glob('NativeAsm.Tests.EvexPermutation.*.inc'):
        (folder / include.name).write_bytes(include.read_bytes())
    runner = 'program permutation_checks; uses SysUtils, NativeAsm.Tests.EvexPermutation; var T: TEvexPermutationTests; begin T := TEvexPermutationTests.Create; try\n'
    runner += ''.join(f"Writeln('{name}'); T.{name};\n" for name in permutation_methods)
    runner += "finally T.Free; end; Writeln('All shared permutation check bodies passed'); end.\n"
    (folder / 'permutation_checks.dpr').write_text(runner)
    checks = folder / 'permutation_checks'
    run([str(compiler), *flags, '-o' + str(checks), 'permutation_checks.dpr'], cwd=folder)
    output = run([str(checks)])
    require(output.stdout.strip().endswith('All shared permutation check bodies passed'), 'Permutation completion marker missing')
    print(f'FPC {"checked" if checked else "optimized"}: {len(permutation_methods)} shared permutation test bodies passed (assertion shim, NOT DUnitX)')
    immediate = ROOT / 'Tests/DUnitX/NativeAsm.Tests.EvexImmediate.pas'
    text = immediate.read_text(encoding='utf-8-sig')
    immediate_methods = re.findall(r'\[Test\]\s+procedure\s+(\w+);', text)
    require(len(immediate_methods) == len(set(immediate_methods)) == 19, 'Expected 19 immediate test bodies')
    text = text.replace('System.SysUtils', 'SysUtils').replace('DUnitX.TestFramework', 'NativeAsm.ProbeAssertions')
    text = text.replace('[TestFixture]', '').replace('[Test]', '').replace('initialization\n  TDUnitX.RegisterTestFixture(TEvexImmediateTests);', '')
    (folder / immediate.name).write_text(text, encoding='utf-8')
    for include in (ROOT / 'Tests/DUnitX').glob('NativeAsm.Tests.EvexImmediate.*.inc'):
        (folder / include.name).write_bytes(include.read_bytes())
    runner = 'program immediate_checks; uses SysUtils, NativeAsm.Tests.EvexImmediate; var T: TEvexImmediateTests; begin T := TEvexImmediateTests.Create; try\n'
    runner += ''.join(f"Writeln('{name}'); T.{name};\n" for name in immediate_methods)
    runner += "finally T.Free; end; Writeln('All shared immediate check bodies passed'); end.\n"
    (folder / 'immediate_checks.dpr').write_text(runner)
    checks = folder / 'immediate_checks'
    run([str(compiler), *flags, '-o' + str(checks), 'immediate_checks.dpr'], cwd=folder)
    output = run([str(checks)])
    require(output.stdout.strip().endswith('All shared immediate check bodies passed'), 'Immediate completion marker missing')
    print(f'FPC {"checked" if checked else "optimized"}: {len(immediate_methods)} shared immediate test bodies passed (assertion shim, NOT DUnitX)')
    fixed = ROOT / 'Tests/DUnitX/NativeAsm.Tests.EvexFixedImmediate.pas'
    text = fixed.read_text(encoding='utf-8-sig')
    fixed_methods = re.findall(r'\[Test\]\s+procedure\s+(\w+);', text)
    require(len(fixed_methods) == len(set(fixed_methods)) == 16, 'Expected 16 fixed immediate test bodies')
    text = text.replace('System.SysUtils', 'SysUtils').replace('DUnitX.TestFramework', 'NativeAsm.ProbeAssertions')
    text = text.replace('[TestFixture]', '').replace('[Test]', '').replace('initialization\n  TDUnitX.RegisterTestFixture(TEvexFixedImmediateTests);', '')
    (folder / fixed.name).write_text(text, encoding='utf-8')
    for include in (ROOT / 'Tests/DUnitX').glob('NativeAsm.Tests.EvexFixedImmediate.*.inc'):
        (folder / include.name).write_bytes(include.read_bytes())
    runner = 'program fixed_immediate_checks; uses SysUtils, NativeAsm.Tests.EvexFixedImmediate; var T: TEvexFixedImmediateTests; begin T := TEvexFixedImmediateTests.Create; try\n'
    runner += ''.join(f"Writeln('{name}'); T.{name};\n" for name in fixed_methods)
    runner += "finally T.Free; end; Writeln('All shared fixed immediate check bodies passed'); end.\n"
    (folder / 'fixed_immediate_checks.dpr').write_text(runner)
    checks = folder / 'fixed_immediate_checks'
    run([str(compiler), *flags, '-o' + str(checks), 'fixed_immediate_checks.dpr'], cwd=folder)
    output = run([str(checks)])
    require(output.stdout.strip().endswith('All shared fixed immediate check bodies passed'), 'Fixed immediate completion marker missing')
    print(f'FPC {"checked" if checked else "optimized"}: {len(fixed_methods)} shared fixed immediate test bodies passed (assertion shim, NOT DUnitX)')
    compare = ROOT / 'Tests/DUnitX/NativeAsm.Tests.EvexCompare.pas'
    text = compare.read_text(encoding='utf-8-sig')
    compare_methods = re.findall(r'\[Test\]\s+procedure\s+(\w+);', text)
    require(len(compare_methods) == len(set(compare_methods)) == 21, 'Expected 21 compare test bodies')
    text = text.replace('System.SysUtils', 'SysUtils').replace('DUnitX.TestFramework', 'NativeAsm.ProbeAssertions')
    text = text.replace('[TestFixture]', '').replace('[Test]', '').replace('initialization\n  TDUnitX.RegisterTestFixture(TEvexCompareTests);', '')
    (folder / compare.name).write_text(text, encoding='utf-8')
    for include in (ROOT / 'Tests/DUnitX').glob('NativeAsm.Tests.EvexCompare.*.inc'):
        (folder / include.name).write_bytes(include.read_bytes())
    runner = 'program compare_checks; uses SysUtils, NativeAsm.Tests.EvexCompare; var T: TEvexCompareTests; begin T := TEvexCompareTests.Create; try\n'
    runner += ''.join(f"Writeln('{name}'); T.{name};\n" for name in compare_methods)
    runner += "finally T.Free; end; Writeln('All shared compare check bodies passed'); end.\n"
    (folder / 'compare_checks.dpr').write_text(runner)
    checks = folder / 'compare_checks'
    run([str(compiler), *flags, '-o' + str(checks), 'compare_checks.dpr'], cwd=folder)
    output = run([str(checks)])
    require(output.stdout.strip().endswith('All shared compare check bodies passed'), 'Compare completion marker missing')
    print(f'FPC {"checked" if checked else "optimized"}: {len(compare_methods)} shared compare test bodies passed (assertion shim, NOT DUnitX)')
    tuples = ROOT / 'Tests/DUnitX/NativeAsm.Tests.EvexInsertExtract.pas'
    text = tuples.read_text(encoding='utf-8-sig')
    tuple_methods = re.findall(r'\[Test\]\s+procedure\s+(\w+);', text)
    require(len(tuple_methods) == len(set(tuple_methods)) == 18, 'Expected 18 insert/extract test bodies')
    text = text.replace('System.SysUtils', 'SysUtils').replace('DUnitX.TestFramework', 'NativeAsm.ProbeAssertions')
    text = text.replace('[TestFixture]', '').replace('[Test]', '').replace('initialization\n  TDUnitX.RegisterTestFixture(TEvexInsertExtractTests);', '')
    (folder / tuples.name).write_text(text, encoding='utf-8')
    for include in (ROOT / 'Tests/DUnitX').glob('NativeAsm.Tests.EvexInsertExtract.*.inc'):
        (folder / include.name).write_bytes(include.read_bytes())
    runner = 'program insert_extract_checks; uses SysUtils, NativeAsm.Tests.EvexInsertExtract; var T: TEvexInsertExtractTests; begin T := TEvexInsertExtractTests.Create; try\n'
    runner += ''.join(f"Writeln('{name}'); T.{name};\n" for name in tuple_methods)
    runner += "finally T.Free; end; Writeln('All shared insert/extract check bodies passed'); end.\n"
    (folder / 'insert_extract_checks.dpr').write_text(runner)
    checks = folder / 'insert_extract_checks'
    run([str(compiler), *flags, '-o' + str(checks), 'insert_extract_checks.dpr'], cwd=folder)
    output = run([str(checks)])
    require(output.stdout.strip().endswith('All shared insert/extract check bodies passed'), 'Insert/extract completion marker missing')
    print(f'FPC {"checked" if checked else "optimized"}: {len(tuple_methods)} shared insert/extract test bodies passed (assertion shim, NOT DUnitX)')
    dq = ROOT / 'Tests/DUnitX/NativeAsm.Tests.EvexDq.pas'
    text = dq.read_text(encoding='utf-8-sig')
    dq_methods = re.findall(r'\[Test\]\s+procedure\s+(\w+);', text)
    require(len(dq_methods) == len(set(dq_methods)) == 25, 'Expected 25 DQ test bodies')
    text = text.replace('System.SysUtils', 'SysUtils').replace('DUnitX.TestFramework', 'NativeAsm.ProbeAssertions')
    text = text.replace('[TestFixture]', '').replace('[Test]', '').replace('initialization\n  TDUnitX.RegisterTestFixture(TEvexDqTests);', '')
    (folder / dq.name).write_text(text, encoding='utf-8')
    for include in (ROOT / 'Tests/DUnitX').glob('NativeAsm.Tests.EvexDq.*.inc'):
        (folder / include.name).write_bytes(include.read_bytes())
    runner = 'program dq_checks; uses SysUtils, NativeAsm.Tests.EvexDq; var T: TEvexDqTests; begin T := TEvexDqTests.Create; try\n'
    runner += ''.join(f"Writeln('{name}'); T.{name};\n" for name in dq_methods)
    runner += "finally T.Free; end; Writeln('All shared DQ check bodies passed'); end.\n"
    (folder / 'dq_checks.dpr').write_text(runner)
    checks = folder / 'dq_checks'
    run([str(compiler), *flags, '-o' + str(checks), 'dq_checks.dpr'], cwd=folder)
    output = run([str(checks)])
    require(output.stdout.strip().endswith('All shared DQ check bodies passed'), 'DQ completion marker missing')
    print(f'FPC {"checked" if checked else "optimized"}: {len(dq_methods)} shared DQ test bodies passed (assertion shim, NOT DUnitX)')
    dq_convert = ROOT / 'Tests/DUnitX/NativeAsm.Tests.EvexDqConvert.pas'
    text = dq_convert.read_text(encoding='utf-8-sig')
    dq_convert_methods = re.findall(r'\[Test\]\s+procedure\s+(\w+);', text)
    require(len(dq_convert_methods) == len(set(dq_convert_methods)) == 15, 'Expected 15 DQ conversion test bodies')
    text = text.replace('System.SysUtils', 'SysUtils').replace('DUnitX.TestFramework', 'NativeAsm.ProbeAssertions')
    text = text.replace('[TestFixture]', '').replace('[Test]', '').replace('initialization\n  TDUnitX.RegisterTestFixture(TEvexDqConvertTests);', '')
    (folder / dq_convert.name).write_text(text, encoding='utf-8')
    for include in (ROOT / 'Tests/DUnitX').glob('NativeAsm.Tests.EvexDqConvert.*.inc'):
        (folder / include.name).write_bytes(include.read_bytes())
    runner = 'program dq_convert_checks; uses SysUtils, NativeAsm.Tests.EvexDqConvert; var T: TEvexDqConvertTests; begin T := TEvexDqConvertTests.Create; try\n'
    runner += ''.join(f"Writeln('{name}'); T.{name};\n" for name in dq_convert_methods)
    runner += "finally T.Free; end; Writeln('All shared DQ conversion check bodies passed'); end.\n"
    (folder / 'dq_convert_checks.dpr').write_text(runner)
    checks = folder / 'dq_convert_checks'
    run([str(compiler), *flags, '-o' + str(checks), 'dq_convert_checks.dpr'], cwd=folder)
    output = run([str(checks)])
    require(output.stdout.strip().endswith('All shared DQ conversion check bodies passed'), 'DQ conversion completion marker missing')
    print(f'FPC {"checked" if checked else "optimized"}: {len(dq_convert_methods)} shared DQ conversion test bodies passed (assertion shim, NOT DUnitX)')
    bw = ROOT / 'Tests/DUnitX/NativeAsm.Tests.EvexBw.pas'
    text = bw.read_text(encoding='utf-8-sig')
    bw_methods = re.findall(r'\[Test\]\s+procedure\s+(\w+);', text)
    require(len(bw_methods) == len(set(bw_methods)) == 12, 'Expected 12 BW test bodies')
    text = text.replace('System.SysUtils', 'SysUtils').replace('DUnitX.TestFramework', 'NativeAsm.ProbeAssertions')
    text = text.replace('[TestFixture]', '').replace('[Test]', '').replace('initialization\n  TDUnitX.RegisterTestFixture(TEvexBwTests);', '')
    (folder / bw.name).write_text(text, encoding='utf-8')
    for include in (ROOT / 'Tests/DUnitX').glob('NativeAsm.Tests.EvexBw.*.inc'):
        (folder / include.name).write_bytes(include.read_bytes())
    runner = 'program bw_checks; uses SysUtils, NativeAsm.Tests.EvexBw; var T: TEvexBwTests; begin T := TEvexBwTests.Create; try\n'
    runner += ''.join(f"Writeln('{name}'); T.{name};\n" for name in bw_methods)
    runner += "finally T.Free; end; Writeln('All shared BW check bodies passed'); end.\n"
    (folder / 'bw_checks.dpr').write_text(runner)
    checks = folder / 'bw_checks'
    run([str(compiler), *flags, '-o' + str(checks), 'bw_checks.dpr'], cwd=folder)
    output = run([str(checks)])
    require(output.stdout.strip().endswith('All shared BW check bodies passed'), 'BW completion marker missing')
    print(f'FPC {"checked" if checked else "optimized"}: {len(bw_methods)} shared BW test bodies passed (assertion shim, NOT DUnitX)')
    bw_pack = ROOT / 'Tests/DUnitX/NativeAsm.Tests.EvexBwPackMul.pas'
    text = bw_pack.read_text(encoding='utf-8-sig')
    bw_pack_methods = re.findall(r'\[Test\]\s+procedure\s+(\w+);', text)
    require(len(bw_pack_methods) == len(set(bw_pack_methods)) == 12, 'Expected 12 BW pack/multiply test bodies')
    text = text.replace('System.SysUtils', 'SysUtils').replace('DUnitX.TestFramework', 'NativeAsm.ProbeAssertions')
    text = text.replace('[TestFixture]', '').replace('[Test]', '').replace('initialization\n  TDUnitX.RegisterTestFixture(TEvexBwPackMulTests);', '')
    (folder / bw_pack.name).write_text(text, encoding='utf-8')
    for include in (ROOT / 'Tests/DUnitX').glob('NativeAsm.Tests.EvexBwPackMul.*.inc'):
        (folder / include.name).write_bytes(include.read_bytes())
    runner = 'program bw_pack_checks; uses SysUtils, NativeAsm.Tests.EvexBwPackMul; var T: TEvexBwPackMulTests; begin T := TEvexBwPackMulTests.Create; try\n'
    runner += ''.join(f"Writeln('{name}'); T.{name};\n" for name in bw_pack_methods)
    runner += "finally T.Free; end; Writeln('All shared BW pack/multiply check bodies passed'); end.\n"
    (folder / 'bw_pack_checks.dpr').write_text(runner)
    checks = folder / 'bw_pack_checks'
    run([str(compiler), *flags, '-o' + str(checks), 'bw_pack_checks.dpr'], cwd=folder)
    output = run([str(checks)])
    require(output.stdout.strip().endswith('All shared BW pack/multiply check bodies passed'), 'BW pack/multiply completion marker missing')
    print(f'FPC {"checked" if checked else "optimized"}: {len(bw_pack_methods)} shared BW pack/multiply test bodies passed (assertion shim, NOT DUnitX)')
    bw_compare = ROOT / 'Tests/DUnitX/NativeAsm.Tests.EvexBwCompare.pas'
    text = bw_compare.read_text(encoding='utf-8-sig')
    bw_compare_methods = re.findall(r'\[Test\]\s+procedure\s+(\w+);', text)
    require(len(bw_compare_methods) == len(set(bw_compare_methods)) == 14, 'Expected 14 BW compare test bodies')
    text = text.replace('System.SysUtils', 'SysUtils').replace('DUnitX.TestFramework', 'NativeAsm.ProbeAssertions')
    text = text.replace('[TestFixture]', '').replace('[Test]', '').replace('initialization\n  TDUnitX.RegisterTestFixture(TEvexBwCompareTests);', '')
    (folder / bw_compare.name).write_text(text, encoding='utf-8')
    for include in (ROOT / 'Tests/DUnitX').glob('NativeAsm.Tests.EvexBwCompare.*.inc'):
        (folder / include.name).write_bytes(include.read_bytes())
    runner = 'program bw_compare_checks; uses SysUtils, NativeAsm.Tests.EvexBwCompare; var T: TEvexBwCompareTests; begin T := TEvexBwCompareTests.Create; try\n'
    runner += ''.join(f"Writeln('{name}'); T.{name};\n" for name in bw_compare_methods)
    runner += "finally T.Free; end; Writeln('All shared BW compare check bodies passed'); end.\n"
    (folder / 'bw_compare_checks.dpr').write_text(runner)
    checks = folder / 'bw_compare_checks'
    run([str(compiler), *flags, '-o' + str(checks), 'bw_compare_checks.dpr'], cwd=folder)
    output = run([str(checks)])
    require(output.stdout.strip().endswith('All shared BW compare check bodies passed'), 'BW compare completion marker missing')
    print(f'FPC {"checked" if checked else "optimized"}: {len(bw_compare_methods)} shared BW test bodies passed (assertion shim, NOT DUnitX)')
    bw_shift = ROOT / 'Tests/DUnitX/NativeAsm.Tests.EvexBwShift.pas'
    text = bw_shift.read_text(encoding='utf-8-sig')
    bw_shift_methods = re.findall(r'\[Test\]\s+procedure\s+(\w+);', text)
    require(len(bw_shift_methods) == len(set(bw_shift_methods)) == 14, 'Expected 14 BW shift test bodies')
    text = text.replace('System.SysUtils', 'SysUtils').replace('DUnitX.TestFramework', 'NativeAsm.ProbeAssertions')
    text = text.replace('[TestFixture]', '').replace('[Test]', '').replace('initialization\n  TDUnitX.RegisterTestFixture(TEvexBwShiftTests);', '')
    (folder / bw_shift.name).write_text(text, encoding='utf-8')
    for include in (ROOT / 'Tests/DUnitX').glob('NativeAsm.Tests.EvexBwShift.*.inc'):
        (folder / include.name).write_bytes(include.read_bytes())
    runner = 'program bw_shift_checks; uses SysUtils, NativeAsm.Tests.EvexBwShift; var T: TEvexBwShiftTests; begin T := TEvexBwShiftTests.Create; try\n'
    runner += ''.join(f"Writeln('{name}'); T.{name};\n" for name in bw_shift_methods)
    runner += "finally T.Free; end; Writeln('All shared BW shift check bodies passed'); end.\n"
    (folder / 'bw_shift_checks.dpr').write_text(runner)
    checks = folder / 'bw_shift_checks'
    run([str(compiler), *flags, '-o' + str(checks), 'bw_shift_checks.dpr'], cwd=folder)
    output = run([str(checks)])
    require(output.stdout.strip().endswith('All shared BW shift check bodies passed'), 'BW shift completion marker missing')
    print(f'FPC {"checked" if checked else "optimized"}: {len(bw_shift_methods)} shared BW test bodies passed (assertion shim, NOT DUnitX)')
    text_fixture = ROOT / 'Tests/DUnitX/NativeAsm.Tests.EvexText.pas'
    text_source = text_fixture.read_text(encoding='utf-8-sig')
    text_methods = re.findall(r'\[Test\]\s+procedure\s+(\w+);', text_source)
    require(len(text_methods) == len(set(text_methods)) == 12, 'Expected 12 text-scanning test bodies')
    text_source = text_source.replace('System.SysUtils', 'SysUtils').replace('DUnitX.TestFramework', 'NativeAsm.ProbeAssertions')
    text_source = text_source.replace('[TestFixture]', '').replace('[Test]', '').replace('initialization\n  TDUnitX.RegisterTestFixture(TEvexTextTests);', '')
    (folder / text_fixture.name).write_text(text_source, encoding='utf-8')
    for inc in ('NativeAsm.Tests.EvexText.Data.inc', 'NativeAsm.Tests.EvexText.Golden.inc'):
        (folder / inc).write_bytes((ROOT / 'Tests/DUnitX' / inc).read_bytes())
    text_runner = 'program text_checks; uses SysUtils, NativeAsm.Tests.EvexText; var T: TEvexTextTests; begin T := TEvexTextTests.Create; try\n'
    text_runner += ''.join(f"Writeln('{name}'); T.{name};\n" for name in text_methods)
    text_runner += "finally T.Free; end; Writeln('All shared text check bodies passed'); end.\n"
    (folder / 'text_checks.dpr').write_text(text_runner)
    run([str(compiler), *flags, '-o' + str(folder / 'text_checks'), 'text_checks.dpr'], cwd=folder)
    require(run([str(folder / 'text_checks')]).stdout.strip().endswith('All shared text check bodies passed'), 'Text test body completion marker')
    print(f'FPC {"checked" if checked else "optimized"}: {len(text_methods)} shared text-scanning test bodies passed (assertion shim, NOT DUnitX)')
    bw_shuffle = ROOT / 'Tests/DUnitX/NativeAsm.Tests.EvexBwShuffle.pas'
    text = bw_shuffle.read_text(encoding='utf-8-sig')
    bw_shuffle_methods = re.findall(r'\[Test\]\s+procedure\s+(\w+);', text)
    require(len(bw_shuffle_methods) == len(set(bw_shuffle_methods)) == 12, 'Expected 12 BW shuffle test bodies')
    text = text.replace('System.SysUtils', 'SysUtils').replace('DUnitX.TestFramework', 'NativeAsm.ProbeAssertions')
    text = text.replace('[TestFixture]', '').replace('[Test]', '').replace('initialization\n  TDUnitX.RegisterTestFixture(TEvexBwShuffleTests);', '')
    (folder / bw_shuffle.name).write_text(text, encoding='utf-8')
    for include in (ROOT / 'Tests/DUnitX').glob('NativeAsm.Tests.EvexBwShuffle.*.inc'):
        (folder / include.name).write_bytes(include.read_bytes())
    runner = 'program bw_shuffle_checks; uses SysUtils, NativeAsm.Tests.EvexBwShuffle; var T: TEvexBwShuffleTests; begin T := TEvexBwShuffleTests.Create; try\n'
    runner += ''.join(f"Writeln('{name}'); T.{name};\n" for name in bw_shuffle_methods)
    runner += "finally T.Free; end; Writeln('All shared BW shuffle check bodies passed'); end.\n"
    (folder / 'bw_shuffle_checks.dpr').write_text(runner)
    checks = folder / 'bw_shuffle_checks'
    run([str(compiler), *flags, '-o' + str(checks), 'bw_shuffle_checks.dpr'], cwd=folder)
    output = run([str(checks)])
    require(output.stdout.strip().endswith('All shared BW shuffle check bodies passed'), 'BW shuffle completion marker missing')
    print(f'FPC {"checked" if checked else "optimized"}: {len(bw_shuffle_methods)} shared BW test bodies passed (assertion shim, NOT DUnitX)')
    new_fixture = ROOT / 'Tests/DUnitX/NativeAsm.Tests.EvexByteAlgorithms.pas'
    new_source = new_fixture.read_text(encoding='utf-8-sig')
    new_methods = re.findall(r'\[Test\] procedure (\w+);', new_source)
    require(len(new_methods) == len(set(new_methods)) == 9, 'Expected 9 byte algorithm test methods')
    new_source = new_source.replace('System.SysUtils', 'SysUtils').replace('DUnitX.TestFramework', 'NativeAsm.ProbeAssertions')
    new_source = new_source.replace('[TestFixture]', '').replace('[Test]', '').replace('initialization\n  TDUnitX.RegisterTestFixture(TEvexByteAlgorithmsTests);', '')
    (folder / new_fixture.name).write_text(new_source, encoding='utf-8')
    for inc in ('NativeAsm.Tests.EvexByteAlgorithms.Data.inc', 'NativeAsm.Tests.EvexByteAlgorithms.Golden.inc'):
        (folder / inc).write_bytes((ROOT / 'Tests/DUnitX' / inc).read_bytes())
    new_runner = 'program byte_algorithm_checks; uses SysUtils, NativeAsm.Tests.EvexByteAlgorithms; var T: TEvexByteAlgorithmsTests; begin T := TEvexByteAlgorithmsTests.Create; try\n'
    new_runner += ''.join(f"Writeln('{name}'); T.{name};\n" for name in new_methods)
    new_runner += "finally T.Free; end; Writeln('All byte algorithm test bodies passed'); end.\n"
    (folder / 'byte_algorithm_checks.dpr').write_text(new_runner, encoding='utf-8')
    run([str(compiler), *flags, '-o' + str(folder / 'byte_algorithm_checks'), 'byte_algorithm_checks.dpr'], cwd=folder)
    require(run([str(folder / 'byte_algorithm_checks')]).stdout.strip().endswith('All byte algorithm test bodies passed'), 'Byte algorithm tests incomplete')
    print(f'FPC {"checked" if checked else "optimized"}: {len(new_methods)} byte algorithm test methods passed (assertion shim, NOT DUnitX)')
    new_fixture = ROOT / 'Tests/DUnitX/NativeAsm.Tests.EvexVbmi.pas'
    new_source = new_fixture.read_text(encoding='utf-8-sig')
    new_methods = re.findall(r'\[Test\] procedure (\w+);', new_source)
    require(len(new_methods) == len(set(new_methods)) == 10, 'Expected 10 VBMI test methods')
    new_source = new_source.replace('System.SysUtils', 'SysUtils').replace('DUnitX.TestFramework', 'NativeAsm.ProbeAssertions')
    new_source = new_source.replace('[TestFixture]', '').replace('[Test]', '').replace('initialization\n  TDUnitX.RegisterTestFixture(TEvexVbmiTests);', '')
    (folder / new_fixture.name).write_text(new_source, encoding='utf-8')
    for inc in ('NativeAsm.Tests.EvexVbmi.Data.inc', 'NativeAsm.Tests.EvexVbmi.Golden.inc'):
        (folder / inc).write_bytes((ROOT / 'Tests/DUnitX' / inc).read_bytes())
    new_runner = 'program vbmi_checks; uses SysUtils, NativeAsm.Tests.EvexVbmi; var T: TEvexVbmiTests; begin T := TEvexVbmiTests.Create; try\n'
    new_runner += ''.join(f"Writeln('{name}'); T.{name};\n" for name in new_methods)
    new_runner += "finally T.Free; end; Writeln('All VBMI test bodies passed'); end.\n"
    (folder / 'vbmi_checks.dpr').write_text(new_runner, encoding='utf-8')
    run([str(compiler), *flags, '-o' + str(folder / 'vbmi_checks'), 'vbmi_checks.dpr'], cwd=folder)
    require(run([str(folder / 'vbmi_checks')]).stdout.strip().endswith('All VBMI test bodies passed'), 'Byte algorithm tests incomplete')
    print(f'FPC {"checked" if checked else "optimized"}: {len(new_methods)} VBMI test methods passed (assertion shim, NOT DUnitX)')
    shift = ROOT / 'Tests/DUnitX/NativeAsm.Tests.EvexVbmi2Shift.pas'
    shift_source = shift.read_text(encoding='utf-8-sig')
    shift_methods = re.findall(r'\[Test\]\s+procedure\s+(\w+);', shift_source)
    require(len(shift_methods) == len(set(shift_methods)) == 11, 'Expected 11 VBMI2 shift test methods')
    shift_source = shift_source.replace('System.SysUtils', 'SysUtils').replace('DUnitX.TestFramework', 'NativeAsm.ProbeAssertions')
    shift_source = shift_source.replace('[TestFixture]', '').replace('[Test]', '').replace('initialization\n  TDUnitX.RegisterTestFixture(TEvexVbmi2ShiftTests);', '')
    (folder / shift.name).write_text(shift_source, encoding='utf-8')
    for kind in ('Data', 'Golden'):
        inc = ROOT / f'Tests/DUnitX/NativeAsm.Tests.EvexVbmi2Shift.{kind}.inc'
        (folder / inc.name).write_bytes(inc.read_bytes())
    runner = 'program vbmi2_shift_checks; uses SysUtils, NativeAsm.Tests.EvexVbmi2Shift; var T: TEvexVbmi2ShiftTests; begin T := TEvexVbmi2ShiftTests.Create; try\n'
    runner += ''.join(f'T.{name};\n' for name in shift_methods)
    runner += "finally T.Free; end; Writeln('All VBMI2 shift test bodies passed'); end.\n"
    (folder / 'vbmi2_shift_checks.dpr').write_text(runner, encoding='utf-8')
    run([str(compiler), *flags, '-o' + str(folder / 'vbmi2_shift_checks'), 'vbmi2_shift_checks.dpr'], cwd=folder)
    require(run([str(folder / 'vbmi2_shift_checks')]).stdout.strip().endswith('All VBMI2 shift test bodies passed'), 'VBMI2 shift test methods incomplete')
    print(f'FPC {"checked" if checked else "optimized"}: {len(shift_methods)} VBMI2 shift tests passed (assertion shim, NOT DUnitX)')
    return exe, methods


def probe(exe: Path, requests: list[str]) -> list[tuple[int, bytes]]:
    output = run([str(exe)], input='\n'.join(requests) + '\n').stdout.splitlines()
    require(len(output) == len(requests), 'Pascal encoder output count mismatch')
    result = []
    for request, line in zip(requests, output):
        require(not line.startswith('ERROR|'), f'Pascal rejected {request}: {line}')
        form, code = line.split('|')
        result.append((int(form), bytes.fromhex(code)))
    return result


def memory_widths(db: list[dict]) -> dict[str, int]:
    return {f['name']: f['size']*8 for f in db if f['RmKind'] == 'ermVsib'}


def request_for(value: str, sizes: dict[str, int]) -> str:
    name = value.replace('addr32 ', '').replace('{evex} ', '').split()[0]
    request = statement(value, sizes.get(name, 0))[0]
    if not request.startswith('E|'):
        return request
    hint = 0
    broadcast = re.search(r'\{1to(\d+)\}', value)
    if broadcast:
        memory = re.search(r'\b(byte|word|dword|qword) ptr [^,}]*\{1to\d+\}', value)
        require(memory is not None, f'Cannot derive EVEX broadcast vector length: {value}')
        element = {'byte': 8, 'word': 16, 'dword': 32, 'qword': 64}[memory.group(1)]
        fields = request.split('|')
        first = fields[-1].split(';', 1)[0].split(':')
        destination = int(first[2]) if first[0] == 'V' else 0
        total = max(destination, element * int(broadcast.group(1)))
        require(total in (128, 256, 512), f'Invalid EVEX broadcast vector length: {value}')
        hint = {128: 1, 256: 2, 512: 3}[total]
    fields = request.split('|')
    return '|'.join(fields[:-1] + [str(hint), fields[-1]])


def comparable_request(request: str) -> str:
    fields = request.split('|')
    operands = []
    for token in fields[-1].split(';'):
        parts = token.split(':')
        if parts[0] == 'M' and parts[2] in ('32', '64') and parts[3:5] == ['-1', 'N'] and parts[9] == '0':
            parts[8] = str(int(parts[8]) & ((1 << int(parts[2])) - 1))
        operands.append(':'.join(parts))
    fields[-1] = ';'.join(operands)
    return '|'.join(fields)


CAPSTONE6_ALPHA11_SHA256 = '16254d38b85af67dd741e3ac1ce82693f33912c497c05dfe339f579a378a4d2b'


def capstone_abi(major: int, minor: int, fingerprint: str) -> tuple[type[ctypes.Structure], int]:
    require(ctypes.sizeof(ctypes.c_void_p) == 8, 'Capstone adapters require a 64-bit process')
    require(major == 3 or (major, minor) == (6, 0), f'Unsupported Capstone API {major}.{minor}')
    if major == 6:
        require(fingerprint == CAPSTONE6_ALPHA11_SHA256, 'Unverified Capstone 6 build: validate matching headers/ABI before accepting another library')
    fields = [('id', ctypes.c_uint)]
    if major == 6:
        fields += [('alias_id', ctypes.c_uint64)]
    fields += [('address', ctypes.c_uint64), ('size', ctypes.c_uint16),
               ('bytes', ctypes.c_ubyte*(24 if major == 6 else 16)), ('mnemonic', ctypes.c_char*32), ('op_str', ctypes.c_char*160)]
    if major == 6:
        fields += [('is_alias', ctypes.c_bool), ('usesAliasDetails', ctypes.c_bool), ('illegal', ctypes.c_bool)]
    fields += [('detail', ctypes.c_void_p)]
    class Insn(ctypes.Structure):
        _fields_ = fields
    return Insn, 4 if major == 6 else 3


def capstone_child(manifest: Path) -> int:
    content = json.loads(manifest.read_text())
    fingerprint = hashlib.sha256(Path(content['library']).read_bytes()).hexdigest()
    lib = ctypes.CDLL(content['library'])
    lib.cs_version.argtypes = [ctypes.POINTER(ctypes.c_int), ctypes.POINTER(ctypes.c_int)]
    lib.cs_version.restype = ctypes.c_uint
    major, minor = ctypes.c_int(), ctypes.c_int()
    lib.cs_version(ctypes.byref(major), ctypes.byref(minor))
    Insn, architecture = capstone_abi(major.value, minor.value, fingerprint)
    lib.cs_open.argtypes = [ctypes.c_int, ctypes.c_int, ctypes.POINTER(ctypes.c_size_t)]
    lib.cs_open.restype = ctypes.c_int
    lib.cs_disasm.argtypes = [ctypes.c_size_t, ctypes.c_void_p, ctypes.c_size_t, ctypes.c_uint64, ctypes.c_size_t, ctypes.POINTER(ctypes.POINTER(Insn))]
    lib.cs_disasm.restype = ctypes.c_size_t
    lib.cs_free.argtypes = [ctypes.POINTER(Insn), ctypes.c_size_t]
    lib.cs_free.restype = None
    lib.cs_close.argtypes = [ctypes.POINTER(ctypes.c_size_t)]
    lib.cs_close.restype = ctypes.c_int
    handle = ctypes.c_size_t()
    require(lib.cs_open(architecture, 8, ctypes.byref(handle)) == 0, 'Capstone x86-64 open failed')
    stats = {family: {'full_match': 0, 'no_decode': 0, 'mismatch': 0, 'address_format_normalized': 0} for family in ('EVEX','Opmask')}
    examples, mismatches = [], []
    try:
        for case in content['cases']:
            blob = bytes.fromhex(case['hex'])
            output = ctypes.POINTER(Insn)()
            count = lib.cs_disasm(handle.value, blob, len(blob), 0, 1, ctypes.byref(output))
            status, decoded, normalized, format_normalized = 'no_decode', '', '', False
            if count:
                try:
                    item = output[0]
                    decoded_mnemonic = item.mnemonic.decode('ascii')
                    decoded_operands = item.op_str.decode('ascii')
                    decoded = decoded_mnemonic + ' ' + decoded_operands
                    if verify_evex_db.compare_alias(case['asm'], decoded_mnemonic) or verify_evex_db.integer_compare_alias(case['asm'], decoded_mnemonic):
                        wanted = re.search(r'\b(v\w+)\s+', case['asm']).group(1)
                        immediate = re.search(r',\s*(-?(?:0x[0-9a-fA-F]+|\d+))\s*$', case['asm']).group(1)
                        decoded = wanted + ' ' + decoded_operands + ', ' + immediate
                    prefix = 'addr32 ' if blob[0] == 0x67 else ''
                    normalized = request_for(prefix + decoded, content['memory_widths'])
                    equal = comparable_request(normalized) == comparable_request(case['request'])
                    valid = not getattr(item, 'illegal', False) and bytes(item.bytes[:item.size]) == blob
                    status = 'full_match' if item.size == len(blob) and equal and valid else 'mismatch'
                    format_normalized = status == 'full_match' and normalized != case['request']
                except ValueError:
                    status = 'mismatch'
                finally:
                    lib.cs_free(output, count)
            family = 'Opmask' if case['request'].startswith('K|') else 'EVEX'
            stats[family][status] += 1
            stats[family]['address_format_normalized'] += int(format_normalized)
            if status == 'mismatch':
                mismatches.append({'expected': case['asm'], 'decoded': decoded, 'hex': case['hex']})
            if status != 'full_match' and len(examples) < 16:
                examples.append({'expected': case['asm'], 'decoded': decoded, 'hex': case['hex'], 'status': status})
    finally:
        require(lib.cs_close(ctypes.byref(handle)) == 0, 'Capstone close failed')
    print(json.dumps({'api': f'{major.value}.{minor.value}', 'sha256': fingerprint, 'architecture': architecture,
                      'instruction_struct_bytes': ctypes.sizeof(Insn), 'stats': stats, 'examples': examples, 'mismatches': mismatches}))
    return 0


def check_capstone(library: Path, asan: Path | None, cases: list[dict], sizes: dict, folder: Path) -> dict:
    manifest = folder / 'capstone.json'
    manifest.write_text(json.dumps({'library': str(library.resolve()), 'cases': cases, 'memory_widths': sizes}))
    env = os.environ.copy()
    if asan:
        env['LD_PRELOAD'] = str(asan.resolve())
        env['LD_LIBRARY_PATH'] = str(asan.resolve().parent) + (':' + env['LD_LIBRARY_PATH'] if env.get('LD_LIBRARY_PATH') else '')
        env['ASAN_OPTIONS'] = 'detect_leaks=0:abort_on_error=1'
    result = run([sys.executable, str(Path(__file__).resolve()), '--capstone-child', str(manifest)], env=env)
    report = json.loads(result.stdout)
    print(f'Capstone API {report["api"]}: {json.dumps(report["stats"], sort_keys=True)}')
    for example in report['examples'][:2] + report['mismatches'][:2]:
        print('CAPSTONE LIMITATION:', json.dumps(example))
    if any(v['no_decode'] or v['mismatch'] for v in report['stats'].values()):
        print('Capstone coverage INCOMPLETE: these are decoder discrepancies, not passed checks; assembler/Pascal byte checks remain separate.')
    return report


def evex_native(exe: Path, db: list[dict], sizes: dict, folder: Path) -> None:
    runtime.static_check(db)
    setup, finish = runtime.fixture_check(folder)
    tests = runtime.cases(db)
    independent = runtime.reference_kernels(db, tests, folder, setup, finish)
    instructions = [runtime.instruction(db[c['form']], c) for c in tests]
    bodies = list(dict.fromkeys(instructions))
    generated = probe(exe, [request_for(s, sizes) for s in bodies])
    mapping = dict(zip(bodies, generated))
    for c, asm in zip(tests, instructions):
        require(mapping[asm][0] == c['form'], 'Runtime form selection disagrees with explicit database form')
    def wrapper(text: str) -> str:
        result = []
        for line in text.splitlines():
            value = line.strip()
            if value.startswith(('vmov', 'kmov')):
                _, blob = probe(exe, [request_for(value, sizes)])[0]
                result.append('.byte ' + ','.join(f'0x{b:02x}' for b in blob))
            else:
                result.append(line)
        return '\n'.join(result)
    prefix, suffix = wrapper(setup), wrapper(finish)
    source = ['.intel_syntax noprefix', '.text']
    for i, body in enumerate(bodies):
        source.extend([f'actual_{i}:', prefix, '.byte '+','.join(f'0x{b:02x}' for b in mapping[body][1]), suffix, f'actual_{i}_end:'])
    blob, symbols = runtime.assemble('\n'.join(source)+'\n', 'fpc_runtime', folder)
    kernels = {body: blob[symbols[f'actual_{i}']:symbols[f'actual_{i}_end']] for i, body in enumerate(bodies)}
    values = [kernels[body] for body in instructions]
    for i, (actual, expected) in enumerate(zip(values, independent)):
        require(actual == expected, f'FPC runtime kernel {i} mismatch: {instructions[i]} expected {expected.hex()} actual {actual.hex()}')
    require(len(values) == len(independent), 'FPC runtime kernel count mismatch')
    print('Runtime targets and all VMOV/KMOV scaffolding transfers now originate from the executed FPC production encoder.')
    runtime.native_reference(db, tests, values, folder)


def main() -> int:
    parser = argparse.ArgumentParser(description='Execute the canonical Pascal encoder with FPC and compare actual bytes with independent assemblers.')
    parser.add_argument('--fpc', type=Path)
    parser.add_argument('--fpc-units', type=Path)
    parser.add_argument('--capstone', type=Path)
    parser.add_argument('--asan', type=Path)
    parser.add_argument('--native', action='store_true', help='Execute FPC-generated instructions in gated, isolated Linux reference hosts')
    parser.add_argument('--profile', choices=('both', 'checked', 'optimized'), default='both')
    parser.add_argument('--report', type=Path)
    parser.add_argument('--capstone-child', type=Path, help=argparse.SUPPRESS)
    args = parser.parse_args()
    if args.capstone_child:
        return capstone_child(args.capstone_child)
    require(args.fpc is not None and args.fpc_units is not None, '--fpc and --fpc-units are required')
    compiler, units = args.fpc.resolve(), args.fpc_units.resolve()
    require(compiler.is_file() and (units/'rtl/system.ppu').is_file(), 'Invalid FPC compiler/unit paths')
    print('FPC version:', run([str(compiler), '-iV']).stdout.strip())
    print('Temporary copies only: System.SysUtils -> SysUtils; WIN64 satisfies the model guard, NOT a Windows build. No Windows API units compiled.')
    db = runtime.forms()
    sizes = memory_widths(db)
    old_values, old_statements = verify_evex_db.golden_bytes()
    refs = verify_opmask.references()
    expanded = verify_opmask.expanded_references()
    shifted = verify_opmask.shift_references()
    statements = old_statements + [c['asm'] for c in refs] + [c['asm'] for c in expanded] + [c['asm'] for c in shifted] + verify_opmask.exhaustive()
    requests = [request_for(s, sizes) for s in statements]
    with tempfile.TemporaryDirectory(prefix='nativeasm-pascal-') as temp:
        folder = Path(temp)
        reference = assemble(statements, folder)
        require(reference[:len(old_values)] == old_values, 'EVEX Golden mismatch')
        require(reference[len(old_values):len(old_values)+len(refs)] == [bytes.fromhex(c['hex']) for c in refs], 'Opmask Golden mismatch')
        require(reference[len(old_values)+len(refs):len(old_values)+len(refs)+len(expanded)] == [bytes.fromhex(c['hex']) for c in expanded], 'Expanded Opmask Golden mismatch')
        require(reference[len(old_values)+len(refs)+len(expanded):len(old_values)+len(refs)+len(expanded)+len(shifted)] == [bytes.fromhex(c["hex"]) for c in shifted], "KSHIFT Golden mismatch")
        outputs = []
        profiles = (True, False) if args.profile == 'both' else (True,) if args.profile == 'checked' else (False,)
        for checked in profiles:
            exe, methods = build_probe(compiler, units, folder / ('checked' if checked else 'optimized'), checked)
            actual = probe(exe, requests)
            for i, ((form, value), expected) in enumerate(zip(actual, reference)):
                require(value == expected, f'Pascal byte mismatch at {i}: {statements[i]} expected {expected.hex()} actual {value.hex()}')
                if len(old_values) <= i < len(old_values)+len(refs):
                    require(form == refs[i-len(old_values)]['form'], 'Opmask form ID mismatch')
                if len(old_values)+len(refs) <= i < len(old_values)+len(refs)+len(expanded):
                    require(form == expanded[i-len(old_values)-len(refs)]['form'], 'Expanded opmask form ID mismatch')
                if len(old_values)+len(refs)+len(expanded) <= i < len(old_values)+len(refs)+len(expanded)+len(shifted):
                    require(form == shifted[i-len(old_values)-len(refs)-len(expanded)]['form'], 'KSHIFT form ID mismatch')
            require({f for f,_ in actual[:len(old_values)]} == set(range(2193)), 'EVEX form coverage incomplete')
            outputs.append(actual)
            print(f'FPC {"checked" if checked else "optimized"}: {len(actual)} actual instruction encodings / {sum(len(v) for _,v in actual)} bytes match GNU as, Clang and GCC')
        if len(outputs) == 2: require(outputs[0] == outputs[1], 'FPC checked/optimized mismatch')
        report = {'encodings_per_profile': len(statements), 'bytes_per_profile': sum(map(len,reference)), 'evex_forms':2193,'shared_vbmi2_shift_methods_per_profile':11,'shared_byte_algorithm_methods_per_profile':9,'shared_vbmi_methods_per_profile':10,'opmask_forms':67,'shared_text_test_methods_per_profile':12,'shared_opmask_test_methods_per_profile':len(methods),'shared_arithmetic_test_methods_per_profile':30,'shared_integer_test_methods_per_profile':28,'shared_immediate_test_methods_per_profile':19,'shared_fixed_immediate_test_methods_per_profile':16,'shared_compare_test_methods_per_profile':21,'shared_insert_extract_test_methods_per_profile':18,'shared_dq_test_methods_per_profile':25,'shared_dq_convert_test_methods_per_profile':15,'shared_bw_test_methods_per_profile':12,'shared_bw_pack_test_methods_per_profile':12,'shared_bw_compare_test_methods_per_profile':14,'shared_bw_shift_test_methods_per_profile':14,'shared_bw_shuffle_test_methods_per_profile':12,'sha256':hashlib.sha256(b''.join(reference)).hexdigest()}
        if args.capstone:
            cases = [dict(asm=s, request=r, hex=v.hex()) for s,r,v in zip(statements,requests,[value for _,value in outputs[-1]])]
            report['capstone'] = check_capstone(args.capstone,args.asan,cases,sizes,folder)
            report['capstone_complete'] = not any(v['no_decode'] or v['mismatch'] for v in report['capstone']['stats'].values())
        if args.native:
            require(sys.platform == 'linux' and platform.machine().lower() in ('x86_64','amd64'), 'Native checks require Linux x86_64')
            evex_native(exe,db,sizes,folder)
            report['opmask_runtime'] = verify_opmask_runtime.verify(exe,probe,request_for,folder)
        if args.report:
            args.report.write_text(json.dumps(report,indent=2)+'\n')
    print('No DCC64, DUnitX framework run, Windows CPU-gate or Windows exception/unwind verification.')
    return 0


if __name__ == '__main__':
    raise SystemExit(main())
