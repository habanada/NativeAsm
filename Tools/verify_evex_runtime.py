from __future__ import annotations

import argparse
import ctypes
import hashlib
import json
import platform
import re
import shutil
import struct
import subprocess
import sys
import tempfile
import xml.etree.ElementTree as ET
from pathlib import Path

import generate_evex_integer_family_tests as families
import generate_evex_fma_family_tests as fma
import generate_evex_permutation_tests as permutation

ROOT = Path(__file__).resolve().parents[1]
UNIT = ROOT / 'Tests/DUnitX/NativeAsm.Tests.EvexRuntime.pas'
FIXTURE = ROOT / 'Tests/References/evex_runtime_fixture.s'
HOST = ROOT / 'Tests/References/evex_runtime_host.c'
VL_BYTES = {'dbvl128': 16, 'dbvl256': 32, 'dbvl512': 64}
REGS = {'dbvl128': 'xmm', 'dbvl256': 'ymm', 'dbvl512': 'zmm'}
MEM = {4: 'dword', 8: 'qword', 16: 'xmmword', 32: 'ymmword', 64: 'zmmword'}


def require(condition: bool, message: str) -> None:
    if not condition:
        raise RuntimeError(message)


def run(args: list[str], **kwargs) -> subprocess.CompletedProcess:
    result = subprocess.run(args, capture_output=True, text=True, **kwargs)
    require(result.returncode == 0, f'{args[0]} returned {result.returncode}\n{result.stdout}\n{result.stderr}')
    return result


def tool(name: str) -> str:
    result = shutil.which(name)
    require(result is not None, f'Required tool missing: {name}')
    return str(result)


def forms() -> list[dict]:
    text = (ROOT / 'Source/NativeAsm.Evex.Db.Generated.pas').read_text(encoding='utf-8-sig')
    names_block = re.search(r'CEvexMnemonicNames:.*?=\s*\((.*?)\);', text, re.S)
    require(names_block is not None, 'Mnemonic array missing')
    names = re.findall(r"'([^']+)'", names_block.group(1))
    result = []
    for raw in re.findall(r'\(MnemonicIndex:\s*\d+;[^\n]+\)', text):
        fields = dict(re.findall(r'(\w+):\s*([^;)]+)', raw))
        fields['name'] = names[int(fields['MnemonicIndex'])]
        fields['id'] = len(result)
        fields['needs_vl'] = fields['RequiresVL'] == 'True'
        fields['size'] = 0 if fields['RmKind'] == 'ermRegister' else int(fields['RmSize'].removeprefix('xms')) // 8
        fields['width'] = VL_BYTES[fields['RegisterLength']]
        result.append(fields)
    require(len(result) == 2097 and len(names) == 280, 'Unexpected EVEX inventory; review runtime coverage explicitly')
    return result


def static_check(db: list[dict]) -> None:
    raw = UNIT.read_bytes()
    text = raw.decode('utf-8-sig') + (ROOT / 'Tests/DUnitX/NativeAsm.Tests.EvexInteger.Oracle.inc').read_text(encoding='utf-8-sig') + (ROOT / 'Tests/DUnitX/NativeAsm.Tests.EvexPermutation.Oracle.inc').read_text(encoding='utf-8-sig')
    require(b'\n' not in raw.replace(b'\r\n', b''), 'Pascal source must use CRLF')
    declarations = re.findall(r'\[Test\]\s+procedure\s+(\w+);', text)
    implementations = re.findall(r'procedure TEvexRuntimeTests\.(\w+)\s*(?:;|\()', text)
    require(len(declarations) == 65 and len(set(declarations)) == 65, 'Expected 65 runtime fixture methods')
    require(all(implementations.count(name) == 1 for name in declarations), 'Missing/duplicate test implementation')
    guard = text.split('procedure TEvexRuntimeTests.RequireRuntime', 1)[1].split('procedure TEvexRuntimeTests.RunForm', 1)[0]
    require("GetEnvironmentVariable('NATIVEASM_EVEX_RUNTIME') <> '1'" in guard, 'Explicit runtime opt-in lost')
    require(guard.count('FailRuntimePrerequisite(') == 2 and 'Assert.Fail(Reason);' in text and 'TDUnitX.CurrentRunner.Log(TLogLevel.Information, Reason)' in text and 'TEvexCpuFeatures.Supports(Required)' in guard, 'Runtime prerequisite/gate contract')
    require('[Ignore' not in text and 'ETestIgnored' not in text and 'Assert.Pass' not in text,
            'Runtime tests must execute or report unmet prerequisites without being ignored or reported as passed')
    body = text.split('procedure TEvexRuntimeTests.RunForm', 1)[1].split('procedure TEvexRuntimeTests.VectorCase', 1)[0]
    require(body.index('RequireRuntime(') < body.index('TExecutableCode.Create'), 'Executable allocation before gate')
    require(body.index('TEvexCpuFeatures.SupportsForm') < body.index('TEvexInstructionEncoder.EncodeForm'), 'Per-form gate missing')
    require('finally\n      RestoreState.Run' in body.replace('\r\n', '\n'), 'Exception-path MXCSR restoration missing')
    require('TEvexInstructionEncoder.SelectForm' in body and 'TEvexInstructionEncoder.EncodeForm' in body, 'Must test real NativeASM encoder')
    require('PAGE_NOACCESS' in text and 'CompareMem(Base, @ExpectedMemory[0], MemorySize)' in text, 'Guard/full-memory oracle missing')
    transfer = text.split('function EncodeVectorTransfer', 1)[1].split('function BuildSetup', 1)[0]
    setup = text.split('function BuildSetup', 1)[1].split('function BuildFinish', 1)[0]
    finish = text.split('function BuildFinish', 1)[1].split('function BuildMxcsrAccess', 1)[0]
    require("TEvexInstructionEncoder.Encode('vmovups', [M, R])" in transfer and "TEvexInstructionEncoder.Encode('vmovups', [R, M])" in transfer, 'Transfers must use real VMOV encoder')
    require(setup.count('EncodeVectorTransfer(') == 4 and finish.count('EncodeVectorTransfer(') == 1, 'Production VMOV setup/finish coverage')
    require('EmitBytes(CLoadVectors)' not in setup and 'EmitBytes(CStoreVector)' not in finish, 'Raw VMOV bootstrap returned')
    mask_transfer = text.split('function EncodeMaskTransfer', 1)[1].split('function BuildSetup', 1)[0]
    require("TOpmaskInstructionEncoder.Encode('kmovw', [R, K])" in mask_transfer and "TOpmaskInstructionEncoder.Encode('kmovw', [K, R])" in mask_transfer, 'Transfers must use real KMOV encoder')
    require('EncodeMaskTransfer' in setup and 'EncodeMaskTransfer(True)' in finish, 'Production KMOV setup/finish coverage')
    require('EmitBytes(CLoadMask)' not in setup and 'EmitBytes(CStoreMask)' not in finish, 'Raw KMOV bootstrap returned')
    move = text.split('procedure TEvexRuntimeTests.MoveCase', 1)[1].split('procedure TEvexRuntimeTests.MoveGroup', 1)[0]
    require('CompareMem(Guard.Base, @ExpectedMemory[0], Length(ExpectedMemory))' in move, 'Move full-page memory oracle missing')
    require('Data.RequestedMxcsr := $1F85' in move and 'Cardinal($1F85), Cardinal(Data.ResultMxcsr)' in move, 'Move MXCSR preservation missing')
    require('Cardinal(Mask and $FFFF), Cardinal(Data.MaskAfter)' in move and 'if not Zeroing then Move(Data.Destination.Bytes' in move, 'Move mask/merge oracle missing')
    require('mod NativeUInt(Width)' in move and 'NativeInt(Offset) - NativeInt(Disp)' in move, 'Move effective-address alignment contract missing')
    vector_group = text.split('procedure TEvexRuntimeTests.VectorGroup', 1)[1].split('procedure TEvexRuntimeTests.VsibCase', 1)[0]
    require('Integer(94), Integer(Count)' in vector_group and 'Integer(47), Integer(Count)' in vector_group, 'Packed arithmetic runtime group inventory')
    for needs_vl, count in ((False, 47), (True, 94)):
        for kind in ('ermRegister', 'ermMemory', 'ermBroadcast'):
            require(sum(f['needs_vl'] == needs_vl and f['RmKind'] == kind and f['TupleKind'] != 'etkFullMem' and f['Layout'] in ('eolRvm', 'eolRm') for f in db[:543]) == count, 'Runtime vector group count disagrees with DB')
    require(sum(not f['needs_vl'] for f in db) == 725, 'Non-VL form count')
    require(sum(f['needs_vl'] for f in db) == 1372, 'VL-required form count')
    for suffix in ('dpr', 'dproj'):
        project = ROOT / f'Tests/NativeAsmDUnitXTests.{suffix}'
        data = project.read_bytes()
        require(b'\n' not in data.replace(b'\r\n', b''), f'{suffix} must use CRLF')
        require(data.count(b'DUnitX\\NativeAsm.Tests.EvexRuntime.pas') == 1, f'{suffix} integration count')
    ET.parse(ROOT / 'Tests/NativeAsmDUnitXTests.dproj')
    print('Static contracts: 65 methods, explicit opt-in, CPU/form gates, MXCSR finally, project integration OK')
    print('These text-level checks do not compile or execute Pascal.')


def assemble(source: str, stem: str, folder: Path) -> tuple[bytes, dict[str, int]]:
    path = folder / f'{stem}.s'
    path.write_text(source, encoding='ascii')
    blobs = []
    symbols = {}
    for name in ('as', 'clang'):
        obj = folder / f'{stem}_{name}.o'
        binary = folder / f'{stem}_{name}.bin'
        if name == 'as':
            run([tool('as'), '--64', '-o', str(obj), str(path)])
        else:
            run([tool('clang'), '-target', 'x86_64-unknown-linux-gnu', '-c', str(path), '-o', str(obj)])
        run([tool('objcopy'), '-O', 'binary', '--only-section=.text', str(obj), str(binary)])
        blobs.append(binary.read_bytes())
        require('R_X86_64_' not in run([tool('objdump'), '-r', str(obj)]).stdout, f'{stem}: unexpected relocation')
        if name == 'as':
            symbols = {n: int(v, 16) for v, n in re.findall(r'^([0-9a-fA-F]+)\s+\w\s+(\w+)$', run([tool('nm'), '-n', str(obj)]).stdout, re.M)}
            disassembly = run([tool('objdump'), '-d', '-Mintel', str(obj)]).stdout
            require('(bad)' not in disassembly, f'{stem}: undecodable instruction')
    require(blobs[0] == blobs[1], f'{stem}: GNU as / Clang byte mismatch')
    return blobs[0], symbols


def fixture_check(folder: Path) -> tuple[str, str]:
    source = FIXTURE.read_text(encoding='ascii')
    blob, symbols = assemble(source, 'fixture', folder)
    constants = {
        'CLoadVectors': 'runtime_load_vectors', 'CStoreVector': 'runtime_store_vector',
        'CLoadMask': 'runtime_load_mask', 'CStoreMask': 'runtime_store_mask',
        'CSetupGolden': 'runtime_setup', 'CFinishGolden': 'runtime_finish',
        'CMxcsrSaveGolden': 'mxcsr_save', 'CMxcsrRestoreGolden': 'mxcsr_restore'
    }
    text = UNIT.read_text(encoding='utf-8-sig')
    for name, symbol in constants.items():
        match = re.search(rf'{name}: array\[0\.\.(\d+)\] of Byte = \((.*?)\);', text, re.S)
        require(match is not None, f'{name} not found')
        value = bytes(int(v, 16) for v in re.findall(r'\$([0-9A-Fa-f]{2})', match.group(2)))
        require(len(value) == int(match.group(1)) + 1, f'{name} declared size')
        require(value == blob[symbols[symbol]:symbols[symbol + '_end']], f'{name} differs from both assemblers')
    def section(name: str) -> str:
        content = source.split(name + ':', 1)[1].split(name + '_end:', 1)[0]
        return '\n'.join(line for line in content.splitlines() if line.strip() and not line.strip().endswith(':'))
    print(f'Fixture: {len(blob)} bytes, 8 Pascal constants match GNU as and Clang')
    return section('runtime_setup'), section('runtime_finish')


def cases(db: list[dict]) -> list[dict]:
    result = []
    def add(f: dict, kind: str = 'vector', **options) -> None:
        result.append({'form': f['id'], 'kind': kind, 'mask': 0xA55A, 'zero': False,
                       'unmasked': False, 'guarded': False, 'null': False, 'disp': 0,
                       'mode': 0, 'rc': 0, 'sae': False, **options})
    vector = [f for f in db[:138] if f['Layout'] in ('eolRvm', 'eolRm') and f['TupleKind'] != 'etkFullMem']
    vsib = [f for f in db if f['RmKind'] == 'ermVsib']
    for f in vector:
        for zero in (False, True):
            add(f, zero=zero)
    for f in vsib:
        add(f, 'vsib')
    for f in vector:
        if not f['needs_vl']:
            add(f, mask=0)
            add(f, mask=0, zero=True)
            add(f, mask=0, unmasked=True)
        if f['RmKind'] in ('ermMemory', 'ermBroadcast'):
            add(f, guarded=True)
            add(f, guarded=True, zero=True)
    for f in vsib:
        if not f['needs_vl']:
            add(f, 'vsib', guarded=True)
            add(f, 'vsib', mask=0, null=True)
    for f in db[:138]:
        if not f['needs_vl'] and f['RmKind'] != 'ermRegister' and f['TupleKind'] != 'etkFullMem':
            n = int(f['TupleScale'])
            for disp in (-128*n, 127*n, -129*n, 128*n, n+1, -n-1):
                add(f, 'vsib' if f['RmKind'] == 'ermVsib' else 'vector', disp=disp)
    for f in vector:
        if f['needs_vl'] or f['RmKind'] != 'ermRegister':
            continue
        if f['name'] in ('vaddps', 'vaddpd'):
            for mode in range(5):
                for rc in range(4):
                    add(f, 'rounding', zero=True, mode=mode, rc=rc)
        if f['name'] in ('vminps', 'vminpd', 'vmaxps', 'vmaxpd', 'vcvtps2pd'):
            for sae in (False, True):
                add(f, 'sae', unmasked=True, mask=0, sae=sae)
        if f['name'] in ('vminps', 'vminpd', 'vmaxps', 'vmaxpd'):
            add(f, 'signedzero', unmasked=True, mask=0)
    require(len(result) == 740, 'Review runtime case count')
    require({c['form'] for c in result} == set(range(138)), 'Existing non-move runtime reference cases must retain all 138 original forms')
    old_cases = json.dumps(result, sort_keys=True, separators=(',', ':')).encode()
    require(hashlib.sha256(old_cases).hexdigest() == '970336e36e23ebe33e3b5d83ed0708eb95f51ab34dcc79ee675e3d86667db10c', 'Existing non-move runtime case metadata changed')
    old_instructions = '\n'.join(instruction(db[c['form']], c) for c in result).encode()
    require(hashlib.sha256(old_instructions).hexdigest() == '5638d1ce1f82013740455d586518de5441c37aae73a671a86abeae4499300683', 'Existing non-move runtime reference instructions changed')
    moves = [f for f in db[138:210] if f['TupleKind'] == 'etkFullMem']
    memory = [f for f in moves if f['RmKind'] == 'ermMemory']
    for f in moves:
        add(f, 'move')
        add(f, 'move', mask=0)
        add(f, 'move', mask=0, unmasked=True)
        add(f, 'move', mask=0xFFFF)
        if f['Layout'] != 'eolMr':
            add(f, 'move', zero=True)
            add(f, 'move', mask=0, zero=True)
    for f in memory:
        add(f, 'move', mask=0xFFFF, memory_mode=1)
        add(f, 'move', memory_mode=1)
    for f in memory:
        if f['name'] in ('vmovups', 'vmovupd', 'vmovdqu32', 'vmovdqu64'):
            add(f, 'move', mask=1, memory_mode=2)
            if f['Layout'] != 'eolMr':
                add(f, 'move', mask=1, zero=True, memory_mode=2)
    for f in memory:
        add(f, 'move', mask=0, memory_mode=3)
        if f['Layout'] != 'eolMr':
            add(f, 'move', mask=0, zero=True, memory_mode=3)
    for f in memory:
        n = int(f['TupleScale'])
        for disp in (-128*n, 127*n, -129*n, 128*n, n+1, -n-1):
            add(f, 'move', disp=disp)
    require(len(result) == 1616, 'Review extended runtime case count')
    require({c['form'] for c in result} == set(range(210)), 'Existing vector and move form coverage changed')
    require(hashlib.sha256(json.dumps(result, sort_keys=True, separators=(',', ':')).encode()).hexdigest() == '08bb2c7a8222e3f9ae73c30592a25a92d16ea9e0c028110c4b411ee7ad02a850', 'Existing vector and move case metadata changed')
    require(hashlib.sha256('\n'.join(instruction(db[c['form']], c) for c in result).encode()).hexdigest() == '44079da8c773c9294b56e0f4682b7e7a21c99e22c2ecde923ff3dee5fcc3a7d4', 'Existing vector and move reference instructions changed')
    for f in db[210:264]:
        require(f['Layout'] == 'eolRvm' and f['TupleKind'] == 'etkFull', 'Arithmetic coverage requires reviewed layout/tuple')
        for zero in (False, True):
            add(f, zero=zero)
        if not f['needs_vl']:
            add(f, mask=0)
            add(f, mask=0, zero=True)
            add(f, mask=0, unmasked=True)
        if f['RmKind'] in ('ermMemory', 'ermBroadcast'):
            add(f, guarded=True)
            add(f, guarded=True, zero=True)
            if not f['needs_vl']:
                n = int(f['TupleScale'])
                for disp in (-128*n, 127*n, -129*n, 128*n, n+1, -n-1):
                    add(f, disp=disp)
        if not f['needs_vl'] and f['RmKind'] == 'ermRegister':
            for mode in range(5):
                for rc in range(4):
                    add(f, 'arithmetic_rounding', zero=True, mode=mode, rc=rc)
            exceptions = ['invalid', 'divide_zero'] if f['name'].startswith('vdiv') else ['invalid']
            for exception in exceptions:
                for mode in (0, 1):
                    for scenario in range(5):
                        add(f, 'arithmetic_exception', exception=exception, mode=mode,
                            unmasked=scenario == 0, mask=0 if scenario in (1, 2) else 0xA55A, zero=scenario in (2, 4))
    require(len(result) == 2122, 'Review Floating-point arithmetic runtime case count')
    require(hashlib.sha256(json.dumps(result, sort_keys=True, separators=(',', ':')).encode()).hexdigest() == 'a2f48d8300324f579e366d2bbef8addb734bf9d9a4fd289cd961e39e9d00261e', 'Floating-point arithmetic case metadata changed')
    require(hashlib.sha256('\n'.join(instruction(db[c['form']], c) for c in result).encode()).hexdigest() == '2ca1b140456afaf9341647a01da02587ef7ca3f04819078a5e12c6ec774fb9f8', 'Floating-point arithmetic reference instructions changed')
    for f in db[264:300]:
        require(f['name'] in ('vpaddd', 'vpaddq', 'vpsubd', 'vpsubq') and f['Layout'] == 'eolRvm', 'Review integer runtime family')
        for zero in (False, True):
            add(f, zero=zero)
        if not f['needs_vl']:
            add(f, mask=0)
            add(f, mask=0, zero=True)
            add(f, mask=0, unmasked=True)
        if f['RmKind'] in ('ermMemory', 'ermBroadcast'):
            add(f, guarded=True)
            add(f, guarded=True, zero=True)
            if not f['needs_vl']:
                n = int(f['TupleScale'])
                for disp in (-128*n, 127*n, -129*n, 128*n, n+1, -n-1):
                    add(f, disp=disp)
    for f in db[264:300]:
        for rotation in range(8):
            add(f, 'integer', mask=0xFFFF, unmasked=True, rotation=rotation, memory_mode=0)
    for f in db[264:300]:
        if f['RmKind'] == 'ermRegister':
            for rc in range(4):
                for mode in range(5):
                    add(f, 'integer', rc=rc, unmasked=mode == 0, mask=0 if mode in (1, 2) else 0xA55A,
                        zero=mode in (2, 4), rotation=0, memory_mode=0)
    for f in db[264:300]:
        if f['RmKind'] in ('ermMemory', 'ermBroadcast'):
            for zero in (False, True):
                add(f, 'integer', mask=1, zero=zero, rotation=0, memory_mode=1)
    for f in db[264:300]:
        if f['RmKind'] in ('ermMemory', 'ermBroadcast'):
            for zero in (False, True):
                add(f, 'integer', mask=0, zero=zero, rotation=0, memory_mode=2)
    require(len(result) == 2950, 'Review Integer addition and subtraction runtime case count')
    require(hashlib.sha256(json.dumps(result, sort_keys=True, separators=(',', ':')).encode()).hexdigest() == 'db61e886fc6d45d7c50172df27bce288813e74f858ed18fa9034a1e0243e4e85', 'Integer addition and subtraction case metadata changed')
    require(hashlib.sha256('\n'.join(instruction(db[c['form']], c) for c in result).encode()).hexdigest() == 'ebccd2e6940648fcaa909f612b2dbb63cc6b28a207083ba523264e90f9c9e7d8', 'Integer addition and subtraction runtime instructions changed')
    for f in db[300:543]:
        require(f['name'] in families.NAMES and f['Layout'] == 'eolRvm', 'Review integer runtime family')
        for zero in (False, True):
            add(f, zero=zero)
        if not f['needs_vl']:
            add(f, mask=0)
            add(f, mask=0, zero=True)
            add(f, mask=0, unmasked=True)
        if f['RmKind'] in ('ermMemory', 'ermBroadcast'):
            add(f, guarded=True)
            add(f, guarded=True, zero=True)
            if not f['needs_vl']:
                n = int(f['TupleScale'])
                for disp in (-128*n, 127*n, -129*n, 128*n, n+1, -n-1):
                    add(f, disp=disp)
    for f in db[300:543]:
        for rotation in range(16):
            add(f, 'integer', mask=0xFFFF, unmasked=True, rotation=rotation, memory_mode=0)
    for f in db[300:543]:
        if f['RmKind'] == 'ermRegister':
            for rc in range(4):
                for mode in range(5):
                    add(f, 'integer', rc=rc, unmasked=mode == 0, mask=0 if mode in (1, 2) else 0xA55A,
                        zero=mode in (2, 4), rotation=0, memory_mode=0)
    for f in db[300:543]:
        if f['RmKind'] in ('ermMemory', 'ermBroadcast'):
            for zero in (False, True):
                add(f, 'integer', mask=1, zero=zero, rotation=0, memory_mode=1)
    for f in db[300:543]:
        if f['RmKind'] in ('ermMemory', 'ermBroadcast'):
            for zero in (False, True):
                add(f, 'integer', mask=0, zero=zero, rotation=0, memory_mode=2)
    require(len(result) == 10483, 'Review Integer family runtime case count')
    require(hashlib.sha256(json.dumps(result, sort_keys=True, separators=(',', ':')).encode()).hexdigest() == '2ec598bec8b5e8b90818ff84bad48612fa9b052cb939614d23d95f5f1d7e264a', 'Integer family runtime metadata changed')
    require(hashlib.sha256('\n'.join(instruction(db[c['form']], c) for c in result).encode()).hexdigest() == '574dece962f18b6e9530589e944c21f037d3ccc6765f79421a03028369efb2c1', 'Integer family runtime instructions changed')
    for f in db[543:867]:
        for pattern in range(fma.PATTERNS):
            for rc in range(4):
                add(f, 'fma', pattern=pattern, rc=rc, mask=0, unmasked=True, memory_mode=0)
    for f in db[543:867]:
        for rc in range(4):
            for pattern in (0, 6):
                for mode in range(4):
                    add(f, 'fma', pattern=pattern, rc=rc, mask=0 if mode < 2 else 0xA55A, zero=bool(mode % 2), memory_mode=0)
    for f in db[543:867]:
        if f['SupportsEmbeddedRounding'] == 'True':
            for pattern in range(fma.PATTERNS):
                for rc in range(4):
                    for rounding in range(1, 5):
                        add(f, 'fma', pattern=pattern, rc=rc, mode=rounding, mask=0, unmasked=True, memory_mode=0)
    for f in db[543:867]:
        if f['RmKind'] != 'ermRegister':
            for zero in (False, True):
                add(f, 'fma', pattern=0, mask=1, zero=zero, memory_mode=1)
    for f in db[543:867]:
        if f['RmKind'] != 'ermRegister':
            for zero in (False, True):
                add(f, 'fma', pattern=6, mask=0, zero=zero, memory_mode=2)
    for f in db[543:867]:
        if f['RmKind'] != 'ermRegister':
            scale = int(f['TupleScale'])
            for disp in (-128*scale, 127*scale, -129*scale, 128*scale, scale+1, -scale-1):
                add(f, 'fma', pattern=0, memory_mode=0, disp=disp)
    require(len(result) == 41731, 'Review Packed FMA runtime case count')
    require(hashlib.sha256(json.dumps(result, sort_keys=True, separators=(',', ':')).encode()).hexdigest() == '8ddfbd134c5f12bbb04ba4369a608784b5ae4f6adc5103313ded361a173e9472', 'Packed FMA runtime metadata changed')
    require(hashlib.sha256('\n'.join(instruction(db[c['form']], c) for c in result).encode()).hexdigest() == '569671209947b3b8a55c647b95c8b6e33fd8255ec3b99868572f454f03877ae4', 'Packed FMA runtime instructions changed')
    for f in db[867:1053]:
        for pattern in range(permutation.PATTERNS):
            add(f, 'permutation', pattern=pattern, mask=0, unmasked=True, memory_mode=0)
    for f in db[867:1053]:
        for rc in range(4):
            for mode in range(4):
                add(f, 'permutation', pattern=7, mask=0 if mode<2 else 0xA55A, zero=bool(mode%2), rc=rc, memory_mode=0)
    for f in db[867:1053]:
        if f['RmKind'] != 'ermRegister':
            for zero in (False, True):
                add(f, 'permutation', pattern=1, mask=1, zero=zero, memory_mode=1)
    for f in db[867:1053]:
        if f['RmKind'] != 'ermRegister':
            for zero in (False, True):
                add(f, 'permutation', pattern=1, mask=0, zero=zero, memory_mode=2)
    for f in db[867:1053]:
        if f['RmKind'] != 'ermRegister':
            scale = int(f['TupleScale'])
            for disp in (-128*scale, 127*scale, -129*scale, 128*scale, scale+1, -scale-1):
                add(f, 'permutation', pattern=4, memory_mode=0, disp=disp)
    require(len(result) == 47435, 'Review Permutation and unpack runtime case count')



    require({c['form'] for c in result} == set(range(1053)), 'Permutation and unpack runtime regression must retain all 1053 previously modeled forms')
    return result


def instruction(f: dict, c: dict) -> str:
    reg = lambda field, n: REGS[f[field]] + str(n)
    mask = '' if c['unmasked'] else '{k1}' + ('{z}' if c['zero'] else '')
    disp = c['disp']
    address = 'rdx' + (f" + {reg('VsibIndexLength', 3)}*{f['size']}" if f['RmKind'] == 'ermVsib' else '')
    if disp:
        address += f' {"+" if disp > 0 else "-"} {abs(disp)}'
    if f['RmKind'] == 'ermRegister':
        rm = reg('RmRegisterLength', 2)
    else:
        rm = f"[{address}]" if f['RmKind'] == 'ermVsib' else f"{MEM[f['size']]} ptr [{address}]"
        if f['RmKind'] == 'ermBroadcast':
            lanes = f['width'] // (8 if f['name'] in ('vcvtps2pd', 'vcvtdq2pd') else f['size'])
            rm += f'{{1to{lanes}}}'
    dst = reg('RegisterLength', 0)
    if f['Layout'] == 'eolRvm':
        operands = f"{dst}{mask}, {reg('VectorLength', 1)}, {rm}"
    elif f['Layout'] in ('eolScatter', 'eolMr'):
        operands = f'{rm}{mask}, {dst}'
    else:
        operands = f'{dst}{mask}, {rm}'
    if c['mode']:
        operands += ', {' + ('rn-sae', 'rd-sae', 'ru-sae', 'rz-sae')[c['mode'] - 1] + '}'
    elif c['sae']:
        operands += ', {sae}'
    prefix = '{evex} ' if c['unmasked'] and (f['TupleKind'] == 'etkFullMem' or f['needs_vl']) else ''
    return f"{prefix}{f['name']} {operands}"


def reference_kernels(db: list[dict], tests: list[dict], folder: Path, setup: str, finish: str) -> list[bytes]:
    bodies = list(dict.fromkeys(instruction(db[c['form']], c) for c in tests))
    source = ['.intel_syntax noprefix', '.text']
    for i, body in enumerate(bodies):
        source.extend([f'kernel_{i}:', setup, body, finish, f'kernel_{i}_end:'])
    blob, symbols = assemble('\n'.join(source) + '\n', 'kernels', folder)
    mapping = {body: blob[symbols[f'kernel_{i}']:symbols[f'kernel_{i}_end']] for i, body in enumerate(bodies)}
    print(f'Reference matrix: {len(tests)} cases, {len(bodies)} unique kernels, {len(blob)} bytes, {len({c["form"] for c in tests})}/{len(db)} runtime-modeled forms')
    print(f'Reference kernel SHA-256: {hashlib.sha256(blob).hexdigest()}')
    return [mapping[instruction(db[c['form']], c)] for c in tests]


def put(data: bytearray, offset: int, fmt: str, value) -> None:
    struct.pack_into('<' + fmt, data, offset, value)


def get(data: bytes | bytearray, offset: int, fmt: str):
    return struct.unpack_from('<' + fmt, data, offset)[0]


def element_size(name: str) -> int:
    if name in families.NAMES:
        return families.family_size(name)
    return 4 if name in ('vaddps', 'vminps', 'vmaxps', 'vpxord', 'vmulps', 'vsubps', 'vdivps', 'vpaddd', 'vpsubd') else 8


def integer_inputs(size: int, rotation: int = 0) -> tuple[list[int], list[int]]:
    if size == 4:
        left = [0xFFFFFFFF, 0x7FFFFFFF, 0x80000000, 0, 0x12345678, 0xFFFFFF00, 0xFFFFFFFF, 0x00010000]
        right = [1, 1, 1, 1, 0xFEDCBA98, 0x100, 0xFFFFFFFF, 0x00010001]
    else:
        left = [0xFFFFFFFFFFFFFFFF, 0x7FFFFFFFFFFFFFFF, 0x8000000000000000, 0, 0x0123456789ABCDEF,
                0xFFFFFFFF00000000, 0xFFFFFFFFFFFFFFFF, 0x0000000100000000]
        right = [1, 1, 1, 1, 0xFEDCBA9876543210, 0x0000000100000000, 0xFFFFFFFFFFFFFFFF, 0x0000000100000001]
    return ([left[(i+rotation) % 8] for i in range(64//size)], [right[(i+rotation) % 8] for i in range(64//size)])


def vector_oracle(f: dict, c: dict, data: bytearray) -> bytes:
    name, width = f['name'], f['width']
    size = element_size(name)
    data[128:192] = b'\xa5' * 64
    data[256:320] = b'\xcc' * 64
    if name in families.NAMES:
        left, right = families.family_inputs(size, c.get('rotation', 0))
        for i, (a, b) in enumerate(zip(left, right)):
            put(data, i*size, 'I' if size == 4 else 'Q', a)
            put(data, 64+i*size, 'I' if size == 4 else 'Q', b)
    elif name in ('vpaddd', 'vpaddq', 'vpsubd', 'vpsubq'):
        left, right = integer_inputs(size, c.get('rotation', 0))
        for i, (a, b) in enumerate(zip(left, right)):
            put(data, i*size, 'I' if size == 4 else 'Q', a)
            put(data, 64+i*size, 'I' if size == 4 else 'Q', b)
    elif name in ('vcvtps2pd', 'vcvtdq2pd'):
        for i in range(16):
            value = i - 8 + 0.5 if name == 'vcvtps2pd' else i - 8
            if name == 'vcvtdq2pd' and i < 2:
                value = (-2147483648, 2147483647)[i]
            put(data, 64 + i*4, 'f' if name == 'vcvtps2pd' else 'i', value)
    else:
        fmt = 'f' if size == 4 else 'd'
        for i in range(64 // size):
            if name == 'vpxord':
                put(data, i*4, 'I', 0xA5A50000 | i)
                put(data, 64+i*4, 'I', 0x5A5A8000 | (16-i))
            elif name == 'vpxorq':
                put(data, i*8, 'Q', 0xA5A5000055AA0000 | i)
                put(data, 64+i*8, 'Q', 0x5A5A8000AA550000 | (8-i))
            else:
                put(data, i*size, fmt, i - (8 if size == 4 else 4))
                right = ((1 << (i % 4)) * (-1 if i & 2 else 1)) if name.startswith('vdiv') else (7 if size == 4 else 3) - 2*i
                put(data, 64+i*size, fmt, right)
    expected = bytearray(64)
    for i in range(width // size):
        offset = i*size
        if not c['unmasked'] and not c['mask'] & (1 << i):
            if not c['zero']:
                expected[offset:offset+size] = data[128+offset:128+offset+size]
            continue
        j = 0 if f['RmKind'] == 'ermBroadcast' else i
        fmt = 'f' if size == 4 else 'd'
        if name in families.NAMES:
            integer = 'I' if size == 4 else 'Q'
            value = families.family_expected(name, get(data, offset, integer), get(data, 64+j*size, integer))
            put(expected, offset, integer, value)
        elif name in ('vpaddd', 'vpaddq', 'vpsubd', 'vpsubq'):
            integer = 'I' if size == 4 else 'Q'
            a, b = get(data, offset, integer), get(data, 64+j*size, integer)
            value = a + b if name.startswith('vpadd') else a - b
            put(expected, offset, integer, value % (1 << (size*8)))
        elif name in ('vpxord', 'vpxorq'):
            integer = 'I' if size == 4 else 'Q'
            put(expected, offset, integer, get(data, offset, integer) ^ get(data, 64+j*size, integer))
        elif name in ('vcvtps2pd', 'vcvtdq2pd'):
            put(expected, offset, 'd', get(data, 64+j*4, 'f' if name == 'vcvtps2pd' else 'i'))
        else:
            a, b = get(data, offset, fmt), get(data, 64+j*size, fmt)
            value = a + b if name.startswith('vadd') else a * b if name.startswith('vmul') else a - b if name.startswith('vsub') else a / b if name.startswith('vdiv') else min(a, b) if name.startswith('vmin') else max(a, b)
            put(expected, offset, fmt, value)
    return bytes(expected)


def arithmetic_oracle(f: dict, c: dict, data: bytearray) -> tuple[bytes, int]:
    name, size = f['name'], element_size(f['name'])
    fmt, sign_bit = ('I' if size == 4 else 'Q'), 1 << (size*8-1)
    one = 0x3F800000 if size == 4 else 0x3FF0000000000000
    infinity = 0x7F800000 if size == 4 else 0x7FF0000000000000
    expected = bytearray(64)
    data[128:192] = b'\xa5' * 64
    data[256:320] = b'\xcc' * 64
    rounding = c['rc'] if c['mode'] == 0 else c['mode'] - 1
    requested = 0x1F81 | (c['rc'] << 13)
    raised = 0
    if c['kind'] == 'arithmetic_exception':
        requested = 0x1F81 if c['exception'] == 'divide_zero' else 0x1F84
    for i in range(64 // size):
        sign = sign_bit if i & 2 else 0
        active = c['unmasked'] or bool(c['mask'] & (1 << i))
        if c['kind'] == 'arithmetic_rounding':
            if name.startswith('vmul'):
                a, b, lower = (one + 1) | sign, one + 1, (one + 2) | sign
            elif name.startswith('vsub'):
                a = one | sign
                b = (0x33800000 if size == 4 else 0x3CA0000000000000) | (sign ^ sign_bit)
                lower = a
            else:
                a, b = one | sign, 0x40400000 if size == 4 else 0x4008000000000000
                lower = (0x3EAAAAAA if size == 4 else 0x3FD5555555555555) | sign
            increment = (rounding == 1 and bool(sign)) or (rounding == 2 and not sign)
            increment |= rounding == 0 and name.startswith('vdiv') and size == 4
            value, flag = lower + int(increment), 0x20
        elif c['exception'] == 'divide_zero':
            a, b, value, flag = one | sign, 0, infinity | sign, 4
        else:
            a = (infinity | sign) if name.startswith(('vmul', 'vsub')) else 0
            b = a if name.startswith('vsub') else 0
            value, flag = (0xFFC00000 if size == 4 else 0xFFF8000000000000), 1
        put(data, i*size, fmt, a)
        put(data, 64+i*size, fmt, b)
        if active:
            put(expected, i*size, fmt, value)
            raised |= flag
        elif not c['zero']:
            expected[i*size:(i+1)*size] = data[128+i*size:128+(i+1)*size]
    put(data, 328, 'I', requested)
    return bytes(expected), requested | (raised if c['mode'] == 0 else 0)


def special_oracle(f: dict, c: dict, data: bytearray) -> tuple[bytes, int]:
    if c['kind'] in ('arithmetic_rounding', 'arithmetic_exception'):
        return arithmetic_oracle(f, c, data)
    size = element_size(f['name'])
    fmt = 'I' if size == 4 else 'Q'
    expected = bytearray(64)
    requested = 0x1F80
    if c['kind'] == 'rounding':
        requested = 0x1F81 | (c['rc'] << 13)
        rounding = c['rc'] if c['mode'] == 0 else c['mode'] - 1
        for i in range(64 // size):
            negative = bool(i & 2)
            sign = (1 << (size*8-1)) if negative else 0
            a = (0x3F800000 if size == 4 else 0x3FF0000000000000) | sign
            b = (0x33800000 if size == 4 else 0x3CA0000000000000) | sign
            put(data, i*size, fmt, a)
            put(data, 64+i*size, fmt, b)
            if c['mask'] & (1 << i):
                away = (rounding == 1 and negative) or (rounding == 2 and not negative)
                put(expected, i*size, fmt, a + int(away))
        result = requested | (0x20 if c['mode'] == 0 else 0)
    elif c['kind'] == 'sae':
        requested = 0x1F84
        if f['name'] == 'vcvtps2pd':
            for i in range(8):
                put(data, 64+i*4, 'I', 0x7F800001)
                put(expected, i*8, 'Q', 0x7FF8000020000000)
        else:
            for i in range(64 // size):
                put(data, i*size, fmt, 0x7F800001 if size == 4 else 0x7FF0000000000001)
                value = 0x40000000 if size == 4 else 0x4000000000000000
                put(data, 64+i*size, fmt, value)
                put(expected, i*size, fmt, value)
        result = requested | (0 if c['sae'] else 1)
    else:
        for i in range(64 // size):
            sign = 1 << (size*8-1)
            put(data, i*size, fmt, sign if i % 2 == 0 else 0)
            put(data, 64+i*size, fmt, sign if i % 2 else 0)
        expected[:] = data[64:128]
        result = requested
    put(data, 328, 'I', requested)
    return bytes(expected), result


def native_case(lib, f: dict, c: dict, code: bytes, index: int) -> None:
    data = bytearray(352)
    put(data, 320, 'I', c['mask'])
    put(data, 328, 'I', 0x1F80)
    mxcsr = 0x1F80
    allocation = None
    guard = None
    memory_expected = None
    memory_size = 0
    memory_base = 0
    try:
        if c['kind'] == 'vector':
            expected = vector_oracle(f, c, data)
            if f['RmKind'] != 'ermRegister':
                if c['guarded']:
                    page = ctypes.c_size_t()
                    guard = lib.evex_reference_guard(ctypes.byref(page))
                    require(bool(guard), 'Guard allocation failed')
                    memory_base = guard + page.value - f['size']
                else:
                    allocation = ctypes.create_string_buffer(b'\xd3' * 32768, 32768)
                    memory_base = ctypes.addressof(allocation) + 16384
                ctypes.memmove(memory_base + c['disp'], bytes(data[64:64+f['size']]), f['size'])
                put(data, 344, 'Q', memory_base)
        elif c['kind'] == 'integer':
            expected = vector_oracle(f, c, data)
            mxcsr = 0x1F85 | (c['rc'] << 13)
            put(data, 328, 'I', mxcsr)
            if f['RmKind'] != 'ermRegister':
                memory_mode = c['memory_mode']
                size = element_size(f['name'])
                if memory_mode == 0:
                    memory_size = f['size'] + 32
                    allocation = ctypes.create_string_buffer(memory_size)
                    memory_base = ctypes.addressof(allocation)
                    offset = 16
                    memory_expected = bytearray(b'\xd3' * memory_size)
                    memory_expected[offset:offset+f['size']] = data[64:64+f['size']]
                elif memory_mode == 1:
                    require(c['mask'] == 1 and not c['unmasked'], 'Masked integer guard fixture')
                    page = ctypes.c_size_t()
                    guard = lib.evex_reference_guard(ctypes.byref(page))
                    require(bool(guard), 'Guard allocation failed')
                    memory_base, memory_size = guard, page.value
                    offset = memory_size - size
                    memory_expected = bytearray(b'\xd3' * memory_size)
                    memory_expected[offset:offset+size] = data[64:64+size]
                else:
                    require(memory_mode == 2 and c['mask'] == 0 and not c['unmasked'], 'Null integer fixture')
                if memory_mode != 2:
                    ctypes.memmove(memory_base, bytes(memory_expected), memory_size)
                    put(data, 344, 'Q', memory_base+offset)
        elif c['kind'] == 'permutation':
            n = int(f['MnemonicIndex']) - 107
            size = permutation.size(f['name'])
            fmt = 'I' if size == 4 else 'Q'
            d,l,r = permutation.inputs(n,c['pattern'])
            for lane in range(64//size):
                put(data,128+lane*size,fmt,d[lane])
                put(data,lane*size,fmt,l[lane])
                put(data,64+lane*size,fmt,r[lane])
            mxcsr = 0x1F85 | (c['rc'] << 13)
            put(data,328,'I',mxcsr)
            expected = bytearray(permutation.expected(n,f['width'],c['pattern'],f['RmKind']=='ermBroadcast'))
            for lane in range(f['width']//size):
                if not c['unmasked'] and not (c['mask'] & (1 << lane)):
                    expected[lane*size:(lane+1)*size] = bytes(size) if c['zero'] else data[128+lane*size:128+(lane+1)*size]
            if f['RmKind'] != 'ermRegister':
                mode = c['memory_mode']
                if mode == 0:
                    memory_size, offset = 32768, 16384+c['disp']
                    allocation = ctypes.create_string_buffer(memory_size)
                    memory_base = ctypes.addressof(allocation)
                else:
                    require(mode in (1,2) and c['disp']==0, 'Permutation guard mode')
                    page = ctypes.c_size_t()
                    guard = lib.evex_reference_guard(ctypes.byref(page))
                    require(bool(guard), 'Permutation guard allocation failed')
                    memory_base, memory_size = guard, page.value
                    offset = memory_size-f['size'] if mode==1 else memory_size
                memory_expected = bytearray(b'\xd3'*memory_size)
                if mode != 2:
                    memory_expected[offset:offset+f['size']] = data[64:64+f['size']]
                else:
                    require(c['mask']==0 and not c['unmasked'], 'Permutation E4NF fault fixture')
                ctypes.memmove(memory_base,bytes(memory_expected),memory_size)
                put(data,344,'Q',memory_base+offset-c['disp'])
        elif c['kind'] == 'fma':
            n = (f['id'] - 543) // 9
            size = fma.element_size(f['name'])
            fmt = 'I' if size == 4 else 'Q'
            for lane in range(64 // size):
                d, l, r = fma.input_lane(n, c['pattern'], lane)
                put(data, 128+lane*size, fmt, d)
                put(data, lane*size, fmt, l)
                put(data, 64+lane*size, fmt, r)
            mxcsr = 0x1F84 | (c['rc'] << 13)
            put(data, 328, 'I', mxcsr)
            values, flags = fma.oracle(n, c['pattern'], f['RmKind'] == 'ermBroadcast', c['mode']-1 if c['mode'] else c['rc'])
            expected = bytearray(64)
            for lane in range(f['width'] // size):
                if c['unmasked'] or c['mask'] & (1 << lane):
                    put(expected, lane*size, fmt, values[lane])
                    if not c['mode']: mxcsr |= flags[lane]
                elif not c['zero']:
                    expected[lane*size:(lane+1)*size] = data[128+lane*size:128+(lane+1)*size]
            if f['RmKind'] != 'ermRegister':
                memory_mode = c['memory_mode']
                if memory_mode == 0:
                    memory_size, offset = 32768, 16384+c['disp']
                    allocation = ctypes.create_string_buffer(memory_size)
                    memory_base = ctypes.addressof(allocation)
                    memory_expected = bytearray(b'\xd3' * memory_size)
                    memory_expected[offset:offset+f['size']] = data[64:64+f['size']]
                elif memory_mode == 1:
                    require(c['mask'] == 1 and not c['unmasked'] and c['disp'] == 0, 'Masked FMA guard fixture')
                    page = ctypes.c_size_t()
                    guard = lib.evex_reference_guard(ctypes.byref(page))
                    require(bool(guard), 'Guard allocation failed')
                    memory_base, memory_size = guard, page.value
                    offset = memory_size-size
                    memory_expected = bytearray(b'\xd3' * memory_size)
                    memory_expected[offset:offset+size] = data[64:64+size]
                else:
                    require(memory_mode == 2 and c['mask'] == 0 and not c['unmasked'] and c['disp'] == 0, 'Null FMA fixture')
                if memory_mode != 2:
                    ctypes.memmove(memory_base, bytes(memory_expected), memory_size)
                    put(data, 344, 'Q', memory_base+offset-c['disp'])
        elif c['kind'] == 'move':
            mxcsr = 0x1F85
            put(data, 328, 'I', mxcsr)
            data[64:128] = bytes((i*29+17) & 255 for i in range(64))
            data[128:192] = bytes((i*7+3) & 255 for i in range(64))
            put(data, 64, 'I', 0x7F800001)
            put(data, 72, 'Q', 0x7FF0000000000001)
            put(data, 128, 'I', 0x80000000)
            store = f['Layout'] == 'eolMr'
            size = 8 if f['W'] == 'dbw1' else 4
            unaligned = f['name'] in ('vmovups', 'vmovupd', 'vmovdqu32', 'vmovdqu64')
            memory_mode = c.get('memory_mode', 0)
            expected = bytearray(data[128:192] if store else bytes(64))
            offset = 0
            if f['RmKind'] == 'ermMemory':
                page = ctypes.c_size_t()
                guard = lib.evex_reference_guard(ctypes.byref(page))
                require(bool(guard), 'Move guard allocation failed')
                memory_base, memory_size = guard, page.value
                memory_expected = bytearray(b'\xd3' * memory_size)
                offset = 512 + int(unaligned) if memory_mode == 0 else memory_size-f['width'] if memory_mode == 1 else memory_size-size if memory_mode == 2 else 0
                if memory_mode != 3:
                    require(unaligned or (memory_base+offset) % f['width'] == 0, 'Aligned move address')
                    put(data, 344, 'Q', memory_base+offset-c['disp'])
                    if not store:
                        count = min(f['width'], memory_size-offset)
                        memory_expected[offset:offset+count] = data[64:64+count]
                ctypes.memmove(memory_base, bytes(memory_expected), memory_size)
            for i in range(f['width']//size):
                active = c['unmasked'] or bool(c['mask'] & (1 << i))
                start, end = i*size, (i+1)*size
                if store and active:
                    require(memory_mode != 3 and offset+end <= memory_size, 'Move store active lane outside memory')
                    memory_expected[offset+start:offset+end] = data[128+start:128+end]
                elif not store and active:
                    require(f['RmKind'] == 'ermRegister' or (memory_mode != 3 and offset+end <= memory_size), 'Move load active lane outside memory')
                    expected[start:end] = data[64+start:64+end]
                elif not store and not c['zero']:
                    expected[start:end] = data[128+start:128+end]
        elif c['kind'] == 'vsib':
            data[128:192] = bytes((i*7+3) & 255 for i in range(64))
            size = f['size']
            index_size = int(f['VsibIndexSize'].removeprefix('xms')) // 8
            lanes = VL_BYTES[f['VectorLength']] // max(size, index_size)
            if c['guarded']:
                page = ctypes.c_size_t()
                guard = lib.evex_reference_guard(ctypes.byref(page))
                require(bool(guard), 'Guard allocation failed')
                memory_base, memory_size, base_offset = guard, page.value, 512
            else:
                allocation = ctypes.create_string_buffer(32768)
                memory_base, memory_size, base_offset = ctypes.addressof(allocation), 32768, 16384
            memory_expected = bytearray((i*29+17) & 255 for i in range(memory_size))
            ctypes.memmove(memory_base, bytes(memory_expected), memory_size)
            if not c['null']:
                put(data, 344, 'Q', memory_base+base_offset)
            expected = bytearray(data[128:192] if f['Layout'] == 'eolScatter' else bytes(64))
            for i in range(lanes):
                active = bool(c['mask'] & (1 << i))
                ix = page.value // size if c['guarded'] and not active else i*2-16
                put(data, 192+i*index_size, 'i' if index_size == 4 else 'q', ix)
                offset = base_offset + ix*size + c['disp']
                if active:
                    require(not c['null'] and 0 <= offset <= memory_size-size, 'Invalid active VSIB reference address')
                    if f['Layout'] == 'eolGather':
                        expected[i*size:(i+1)*size] = memory_expected[offset:offset+size]
                    else:
                        memory_expected[offset:offset+size] = data[128+i*size:128+(i+1)*size]
                elif f['Layout'] == 'eolGather':
                    expected[i*size:(i+1)*size] = data[128+i*size:128+(i+1)*size]
        else:
            expected, mxcsr = special_oracle(f, c, data)
        before = bytes(data)
        context = (ctypes.c_ubyte * 352).from_buffer(data)
        code_buffer = ctypes.create_string_buffer(code, len(code))
        if c['kind'] == 'permutation' and c['memory_mode'] == 2:
            status = lib.evex_reference_expect_fault(code_buffer, len(code), context, int(f['needs_vl']), memory_base+memory_size, memory_base+2*memory_size)
            require(status == 0, f'Permutation E4NF did not fault at guarded operand: status {status}, form {f["id"]}')
            require(ctypes.string_at(memory_base,memory_size)==memory_expected, 'Permutation fault changed memory')
            return
        status = lib.evex_reference_run(code_buffer, len(code), context, int(f['needs_vl']))
        label = f"case {index}: {c['kind']} / {instruction(f, c)}"
        require(status == 0, f'{label}: native helper status {status}')
        require(data[256:320] == expected, f'{label}: vector mismatch\nexpected {bytes(expected).hex()}\nactual   {data[256:320].hex()}')
        require(data[:256] == before[:256] and data[320:324] == before[320:324] and data[344:352] == before[344:352], f'{label}: input clobbered')
        require(get(data, 324, 'I') == (0 if c['kind'] == 'vsib' else c['mask'] & 0xFFFF), f'{label}: mask writeback')
        require(get(data, 336, 'I') == mxcsr, f"{label}: MXCSR {get(data, 336, 'I'):04x} != {mxcsr:04x}")
        require(get(data, 332, 'I') == get(data, 340, 'I'), f'{label}: MXCSR not restored')
        if memory_expected is not None:
            require(ctypes.string_at(memory_base, memory_size) == memory_expected, f'{label}: memory image / inactive lanes changed')
    finally:
        if guard:
            require(lib.evex_reference_guard_free(guard, page.value) == 0, 'Guard release failed')


def native_child(manifest: Path) -> int:
    content = json.loads(manifest.read_text())
    lib = ctypes.CDLL(content['library'])
    lib.evex_reference_gate.argtypes = [ctypes.c_int]
    lib.evex_reference_gate.restype = ctypes.c_int
    lib.evex_reference_run.argtypes = [ctypes.c_void_p, ctypes.c_size_t, ctypes.c_void_p, ctypes.c_int]
    lib.evex_reference_run.restype = ctypes.c_int
    lib.evex_reference_guard.argtypes = [ctypes.POINTER(ctypes.c_size_t)]
    lib.evex_reference_guard.restype = ctypes.c_void_p
    lib.evex_reference_guard_free.argtypes = [ctypes.c_void_p, ctypes.c_size_t]
    lib.evex_reference_guard_free.restype = ctypes.c_int
    lib.evex_reference_expect_fault.argtypes = [ctypes.c_void_p, ctypes.c_size_t, ctypes.c_void_p, ctypes.c_int, ctypes.c_size_t, ctypes.c_size_t]
    lib.evex_reference_expect_fault.restype = ctypes.c_int
    if not lib.evex_reference_gate(0):
        print('SKIP: native reference requires AVX512F and XSAVE/OSXSAVE/XCR0 state; no EVEX executed', flush=True)
        return 77
    passed, skipped = 0, 0
    for i, c in enumerate(content['cases']):
        f = content['forms'][c['form']]
        if not lib.evex_reference_gate(int(f['needs_vl'])):
            skipped += 1
            continue
        print(f"native case {i}: {c['kind']} form {f['id']}", flush=True)
        native_case(lib, f, c, bytes.fromhex(content['kernels'][i]), i)
        passed += 1
    print(f'Native Linux reference execution: {passed} passed, {skipped} skipped; NOT Delphi/Windows execution', flush=True)
    return 0


def native_arithmetic_controls(db: list[dict], tests: list[dict], folder: Path, library: Path) -> None:
    selections = [
        ('wrong_multiply_opcode', 'vmulps', 'vector', 0, 0, False, 'vector mismatch'),
        ('reversed_subtract_sources', 'vsubps', 'vector', 0, 0, False, 'vector mismatch'),
        ('lost_rounding', 'vdivps', 'arithmetic_rounding', 3, 3, False, 'vector mismatch'),
        ('lost_sae', 'vmulpd', 'arithmetic_exception', 1, 0, True, 'MXCSR')]
    setup, finish = fixture_check(folder)
    selected, assembly = [], ['.intel_syntax noprefix', '.text']
    for name, mnemonic, kind, mode, rc, unmasked, diagnostic in selections:
        matching = [c for c in tests if db[c['form']]['name'] == mnemonic and c['kind'] == kind
                    and not db[c['form']]['needs_vl'] and db[c['form']]['RmKind'] == 'ermRegister'
                    and c['mode'] == mode and c['rc'] == rc and c['unmasked'] == unmasked
                    and (not c['zero'] or kind == 'arithmetic_rounding')]
        require(bool(matching), 'Missing arithmetic control case: ' + name)
        case = matching[0]
        original = instruction(db[case['form']], case)
        if name == 'wrong_multiply_opcode': defective = original.replace('vmulps', 'vaddps', 1)
        elif name == 'reversed_subtract_sources': defective = original.replace('zmm1, zmm2', 'zmm2, zmm1', 1)
        else: defective = re.sub(r',?\s*\{r[nudz]-sae\}', '', original)
        require(original != defective, 'Ineffective arithmetic control: ' + name)
        assembly.extend([name + ':', setup, defective, finish, name + '_end:'])
        selected.append((name, case, diagnostic))
    blob, symbols = assemble('\n'.join(assembly) + '\n', 'arithmetic_controls', folder)
    for name, case, diagnostic in selected:
        code = blob[symbols[name]:symbols[name + '_end']]
        manifest = folder / (name + '.json')
        manifest.write_text(json.dumps({'library': str(library), 'forms': db, 'cases': [case], 'kernels': [code.hex()]}))
        result = subprocess.run([sys.executable, str(Path(__file__).resolve()), '--native-child', str(manifest)], capture_output=True, text=True, timeout=120)
        if result.returncode == 77:
            print('SKIP: arithmetic defect controls need AVX512F; no controls counted as detected')
            return
        require(result.returncode == 1 and diagnostic in result.stderr, 'Arithmetic control did not fail through the expected oracle: ' + name + '\n' + result.stdout + result.stderr)
    print('Arithmetic negative controls: 4 defective kernels detected by result/exception oracles, not by crashes')


def native_integer_controls(db: list[dict], tests: list[dict], folder: Path, library: Path) -> None:
    setup, finish = fixture_check(folder)
    controls = [('wrong_add_opcode', 'vpaddd', False), ('reversed_integer_subtract', 'vpsubq', False),
                ('wrong_element_width', 'vpaddq', False), ('lost_integer_zeroing', 'vpsubd', True)]
    for name, mnemonic, zero in controls:
        c = next(c for c in tests if c['kind'] == 'integer' and db[c['form']]['name'] == mnemonic
                 and db[c['form']]['RmKind'] == 'ermRegister' and not db[c['form']]['needs_vl']
                 and c['zero'] == zero and c['mask'] == 0xA55A and not c['unmasked'])
        body = instruction(db[c['form']], c)
        if name == 'wrong_add_opcode': defective = body.replace('vpaddd', 'vpsubd', 1)
        elif name == 'reversed_integer_subtract': defective = body.replace('zmm1, zmm2', 'zmm2, zmm1', 1)
        elif name == 'wrong_element_width': defective = body.replace('vpaddq', 'vpaddd', 1)
        else: defective = body.replace('{z}', '', 1)
        require(defective != body, 'Ineffective integer defect control')
        blob, _ = assemble('.intel_syntax noprefix\n.text\n'+setup+'\n'+defective+'\n'+finish+'\n', name, folder)
        manifest = folder / (name+'.json')
        manifest.write_text(json.dumps({'library': str(library), 'forms': db, 'cases': [c], 'kernels': [blob.hex()]}))
        result = subprocess.run([sys.executable, str(Path(__file__).resolve()), '--native-child', str(manifest)], capture_output=True, text=True, timeout=120)
        if result.returncode == 77:
            print('SKIP: integer defect controls need AVX512F; not counted as detected')
            return
        require(result.returncode == 1 and 'vector mismatch' in result.stderr, 'Integer control failed to detect wrong result: '+name+'\n'+result.stdout+result.stderr)
    print('Integer negative controls: 4 defective kernels detected by vector oracles, not by crashes')


def native_integer_family_controls(db: list[dict], tests: list[dict], folder: Path, library: Path) -> None:
    setup, finish = fixture_check(folder)
    controls = [('reversed_andnot', 'vpandnd', None), ('unsigned_min_instead_of_signed', 'vpminsd', 'vpminud'),
                ('signed_max_instead_of_unsigned', 'vpmaxuq', 'vpmaxsq'), ('logical_instead_of_arithmetic_shift', 'vpsravq', 'vpsrlvq'),
                ('shift_instead_of_rotation', 'vprolvd', 'vpsllvd'), ('rotate_wrong_direction', 'vprorvq', 'vprolvq'),
                ('unsigned_instead_of_signed_product', 'vpmuldq', 'vpmuludq'), ('wrong_product_element_width', 'vpmulld', 'vpmuldq')]
    for name, mnemonic, replacement in controls:
        c = next(c for c in tests if c['kind'] == 'integer' and db[c['form']]['name'] == mnemonic
                 and db[c['form']]['RmKind'] == 'ermRegister' and not db[c['form']]['needs_vl']
                 and c['unmasked'] and c['rotation'] == 8)
        body = instruction(db[c['form']], c)
        defective = body.replace(mnemonic, replacement, 1) if replacement else body.replace('zmm1, zmm2', 'zmm2, zmm1', 1)
        require(defective != body, 'Ineffective integer family defect control')
        blob, _ = assemble('.intel_syntax noprefix\n.text\n'+setup+'\n'+defective+'\n'+finish+'\n', name, folder)
        manifest = folder / (name+'.json')
        manifest.write_text(json.dumps({'library': str(library), 'forms': db, 'cases': [c], 'kernels': [blob.hex()]}))
        result = subprocess.run([sys.executable, str(Path(__file__).resolve()), '--native-child', str(manifest)], capture_output=True, text=True, timeout=120)
        if result.returncode == 77:
            print('SKIP: integer family controls need AVX512F; not counted as detected')
            return
        require(result.returncode == 1 and 'vector mismatch' in result.stderr, 'Integer family control failed to detect wrong result: '+name+'\n'+result.stdout+result.stderr)
    print('Integer family negative controls: 8 defective kernels detected by vector oracles, not by crashes')


def native_fma_controls(db: list[dict], tests: list[dict], folder: Path, library: Path) -> None:
    setup, finish = fixture_check(folder)
    controls = [
        ('wrong_132_order', 'vfmadd132ps', 0, 0, 0, False, 'vfmadd213ps', 'vector mismatch'),
        ('swapped_213_sources', 'vfmadd213pd', 0, 0, 0, False, None, 'vector mismatch'),
        ('lost_negative_product', 'vfnmadd231ps', 0, 0, 0, False, 'vfmadd231ps', 'vector mismatch'),
        ('wrong_addend_sign', 'vfnmsub213pd', 0, 0, 0, False, 'vfnmadd213pd', 'vector mismatch'),
        ('reversed_alternating_parity', 'vfmaddsub132ps', 0, 0, 0, False, 'vfmsubadd132ps', 'vector mismatch'),
        ('wrong_fma_element_width', 'vfmadd231pd', 0, 0, 0, False, 'vfmadd231ps', 'vector mismatch'),
        ('separately_rounded_mul_add', 'vfmadd132ps', 1, 0, 0, False, None, 'vector mismatch'),
        ('lost_fma_rounding', 'vfmadd213pd', 2, 3, 1, False, None, 'vector mismatch'),
        ('lost_fma_sae', 'vfmadd132ps', 6, 1, 0, False, None, 'MXCSR'),
        ('lost_fma_zeroing', 'vfmsub231ps', 0, 0, 0, True, None, 'vector mismatch')]
    for name, mnemonic, pattern, mode, rc, zero, replacement, diagnostic in controls:
        c = next(c for c in tests if c['kind'] == 'fma' and db[c['form']]['name'] == mnemonic
                 and not db[c['form']]['needs_vl'] and db[c['form']]['RmKind'] == 'ermRegister'
                 and c['pattern'] == pattern and c['mode'] == mode and c['rc'] == rc
                 and c['unmasked'] == (not zero) and c['zero'] == zero and c['mask'] == 0)
        original = instruction(db[c['form']], c)
        if replacement:
            defective = original.replace(mnemonic, replacement, 1)
        elif name == 'swapped_213_sources':
            defective = original.replace('zmm1, zmm2', 'zmm2, zmm1', 1)
        elif name == 'separately_rounded_mul_add':
            defective = 'vmulps zmm0, zmm0, zmm2\nvaddps zmm0, zmm0, zmm1'
        elif name == 'lost_fma_zeroing':
            defective = original.replace('{z}', '', 1)
        else:
            defective = re.sub(r',?\s*\{r[nudz]-sae\}', '', original)
        require(defective != original, 'Ineffective FMA defect control: '+name)
        blob, _ = assemble('.intel_syntax noprefix\n.text\n'+setup+'\n'+defective+'\n'+finish+'\n', name, folder)
        manifest = folder / (name+'.json')
        manifest.write_text(json.dumps({'library': str(library), 'forms': db, 'cases': [c], 'kernels': [blob.hex()]}))
        result = subprocess.run([sys.executable, str(Path(__file__).resolve()), '--native-child', str(manifest)], capture_output=True, text=True, timeout=120)
        if result.returncode == 77:
            print('SKIP: FMA defect controls require AVX512F; not counted as detected')
            return
        require(result.returncode == 1 and diagnostic in result.stderr, 'FMA control did not detect expected error: '+name+'\n'+result.stdout+result.stderr)
    print('FMA negative controls: 10 defective kernels detected by results/flags, including separate mul/add, not by crashes')


def native_permutation_controls(db: list[dict], tests: list[dict], folder: Path, library: Path) -> None:
    setup, finish = fixture_check(folder)
    controls = [
        ('swapped_i2_t2_roles', 'vpermi2d', 1, True, False, 'vpermt2d'),
        ('swapped_i2_tables', 'vpermi2q', 1, True, False, None),
        ('lost_i2_merge_indices', 'vpermi2d', 7, False, False, None),
        ('lost_t2_first_table', 'vpermt2d', 0, True, False, None),
        ('wrong_permutation_width', 'vpermd', 1, True, False, 'vpermq'),
        ('wrong_permilpd_control_bit', 'vpermilpd', 1, True, False, None),
        ('unpack_low_high_swap', 'vunpcklps', 0, True, False, 'vunpckhps'),
        ('lost_128bit_lane_boundary', 'vpermilps', 1, True, False, None),
        ('lost_permutation_zeroing', 'vpermt2pd', 7, False, True, None)]
    for name, mnemonic, pattern, unmasked, zero, replacement in controls:
        c = next(c for c in tests if c['kind'] == 'permutation' and db[c['form']]['name'] == mnemonic
                 and not db[c['form']]['needs_vl'] and db[c['form']]['RmKind'] == 'ermRegister'
                 and c['pattern'] == pattern and c['unmasked'] == unmasked and c['zero'] == zero
                 and c['mask'] == 0 and c['rc'] == 0)
        original = instruction(db[c['form']], c)
        if replacement:
            defective = original.replace(mnemonic, replacement, 1)
        elif name == 'swapped_i2_tables':
            defective = original.replace('zmm1, zmm2', 'zmm2, zmm1', 1)
        elif name in ('lost_i2_merge_indices', 'lost_t2_first_table'):
            defective = 'vpxord zmm0, zmm0, zmm0\n' + original
        elif name == 'wrong_permilpd_control_bit':
            defective = 'vpsllq zmm2, zmm2, 1\n' + original
        elif name == 'lost_128bit_lane_boundary':
            defective = 'vpermps zmm0, zmm2, zmm1'
        else:
            defective = original.replace('{z}', '', 1)
        require(defective != original, 'Ineffective permutation defect: ' + name)
        blob, _ = assemble('.intel_syntax noprefix\n.text\n'+setup+'\n'+defective+'\n'+finish+'\n', name, folder)
        manifest = folder / (name+'.json')
        manifest.write_text(json.dumps({'library': str(library), 'forms': db, 'cases': [c], 'kernels': [blob.hex()]}))
        result = subprocess.run([sys.executable, str(Path(__file__).resolve()), '--native-child', str(manifest)], capture_output=True, text=True, timeout=120)
        if result.returncode == 77:
            print('SKIP: permutation controls require AVX512F; not counted as detected')
            return
        require(result.returncode == 1 and 'vector mismatch' in result.stderr, 'Permutation defect not detected by vector oracle: '+name+'\n'+result.stdout+result.stderr)
    print('Permutation negative controls: 9 defective kernels detected by vector oracles, not by crashes')


def native_fault_controls(folder: Path, library: Path) -> None:
    lib = ctypes.CDLL(str(library))
    lib.evex_reference_gate.argtypes = [ctypes.c_int]
    lib.evex_reference_gate.restype = ctypes.c_int
    if not lib.evex_reference_gate(0):
        print('SKIP: guarded-fault host controls require AVX512F; not counted as detected')
        return
    lib.evex_reference_guard.argtypes = [ctypes.POINTER(ctypes.c_size_t)]
    lib.evex_reference_guard.restype = ctypes.c_void_p
    lib.evex_reference_guard_free.argtypes = [ctypes.c_void_p, ctypes.c_size_t]
    lib.evex_reference_guard_free.restype = ctypes.c_int
    lib.evex_reference_expect_fault.argtypes = [ctypes.c_void_p, ctypes.c_size_t, ctypes.c_void_p, ctypes.c_int, ctypes.c_size_t, ctypes.c_size_t]
    lib.evex_reference_expect_fault.restype = ctypes.c_int
    page = ctypes.c_size_t()
    guard = lib.evex_reference_guard(ctypes.byref(page))
    require(bool(guard), 'Fault control guard allocation failed')
    try:
        context = ctypes.c_size_t(guard+page.value)
        samples = [('expected_guard_fault', 'mov rax, [rcx]\nmov rax, [rax]\nret', guard+page.value, guard+2*page.value, 0),
                   ('no_fault_is_failure', 'ret', guard+page.value, guard+2*page.value, 5),
                   ('wrong_fault_address', 'mov rax, [rcx]\nmov rax, [rax]\nret', guard, guard+page.value, 6),
                   ('illegal_opcode_is_failure', 'ud2', guard+page.value, guard+2*page.value, 6)]
        for name, body, lower, upper, expected in samples:
            blob, _ = assemble('.intel_syntax noprefix\n.text\n'+body+'\n', name, folder)
            code = ctypes.create_string_buffer(blob, len(blob))
            status = lib.evex_reference_expect_fault(code, len(blob), ctypes.byref(context), 0, lower, upper)
            require(status == expected, f'Guarded-fault host control failed: {name} status {status}')
    finally:
        require(lib.evex_reference_guard_free(guard,page.value)==0, 'Fault control guard release failed')
    print('Guarded-fault host controls: expected address accepted; no fault, wrong address and illegal instruction rejected')


def native_reference(db: list[dict], tests: list[dict], kernels: list[bytes], folder: Path) -> None:
    require(sys.platform == 'linux' and platform.machine().lower() in ('x86_64', 'amd64'), 'Native reference runner supports Linux x86_64 only')
    library = folder / 'evex_runtime_host.so'
    run([tool('gcc'), '-std=c11', '-O2', '-Wall', '-Wextra', '-Werror', '-shared', '-fPIC', '-fno-tree-vectorize',
         '-mno-avx', '-mno-avx2', '-mno-avx512f', '-o', str(library), str(HOST)])
    manifest = folder / 'native.json'
    manifest.write_text(json.dumps({'library': str(library), 'forms': db, 'cases': tests, 'kernels': [b.hex() for b in kernels]}))
    result = subprocess.run([sys.executable, str(Path(__file__).resolve()), '--native-child', str(manifest)], capture_output=True, text=True, timeout=120)
    if result.returncode == 77:
        print(result.stdout.strip())
        return
    require(result.returncode == 0, f'Native reference child failed ({result.returncode})\n' + '\n'.join(result.stdout.splitlines()[-5:]) + '\n' + result.stderr)
    print(result.stdout.splitlines()[-1])
    native_arithmetic_controls(db, tests, folder, library)
    native_integer_controls(db, tests, folder, library)
    native_integer_family_controls(db, tests, folder, library)
    native_fma_controls(db, tests, folder, library)
    native_permutation_controls(db, tests, folder, library)
    native_fault_controls(folder, library)


def main() -> int:
    parser = argparse.ArgumentParser(description='EVEX runtime test source, assembler references and optional independent Linux reference execution')
    parser.add_argument('--assemblers', action='store_true')
    parser.add_argument('--native-reference', action='store_true', help='Execute independently assembled references in a gated isolated Linux child, not NativeASM')
    parser.add_argument('--native-child', type=Path, help=argparse.SUPPRESS)
    args = parser.parse_args()
    if args.native_child:
        return native_child(args.native_child)
    db = forms()
    static_check(db)
    tests = cases(db)
    print(f'Runtime case specification: {len(tests)} cases, {len(db)} forms; DUnitX execution still required')
    if args.assemblers or args.native_reference:
        with tempfile.TemporaryDirectory(prefix='nativeasm_evex_runtime_') as temp:
            folder = Path(temp)
            setup, finish = fixture_check(folder)
            kernels = reference_kernels(db, tests, folder, setup, finish)
            if args.native_reference:
                native_reference(db, tests, kernels, folder)
    print('No DCC64 build, DUnitX execution or Windows CPU-gate validation performed by this tool.')
    return 0


if __name__ == '__main__':
    try:
        raise SystemExit(main())
    except (OSError, RuntimeError, ValueError, subprocess.TimeoutExpired) as error:
        print(f'FAIL: {error}', file=sys.stderr)
        raise SystemExit(1)
