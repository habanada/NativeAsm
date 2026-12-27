from __future__ import annotations

import argparse
import ctypes
import json
import struct
import subprocess
import sys
from pathlib import Path

from encoding_reference import assemble, require, run, tool
import verify_evex_runtime as runtime

PATTERNS = [0, 1, 0xFFFF, 0x8000, 0xA55A, 0x5AA5, 0xFFFF0000, 0x12345678]
FLAG_MASK = 0x8D5
PRESERVED_FLAGS = 0x890
SENTINEL = 0xCCCCCCCCCCCCCCCC


def specifications() -> list[dict]:
    result = []
    for name in ('kandw', 'kandnw', 'korw', 'kxorw', 'kxnorw', 'kunpckbw'):
        for dest in (2, 0, 1):
            result.append(dict(name=name, dest=dest, asm=f'{name} k{dest}, k0, k1'))
    for name in ('knotw', 'kmovw'):
        for dest in (2, 0):
            result.append(dict(name=name, dest=dest, asm=f'{name} k{dest}, k0'))
    result += [dict(name='load', dest=2, asm='kmovw k2, word ptr [rcx]'),
               dict(name='store', dest=-1, asm='kmovw word ptr [rcx+8], k0'),
               dict(name='from_gp', dest=2, asm='kmovw k2, eax'),
               dict(name='to_gp', dest=-1, asm='kmovw eax, k0'),
               dict(name='kortestw', dest=-1, asm='kortestw k0, k1')]
    return result


def instructions(case: dict, fault: str = '') -> list[str]:
    name = case['name']
    result = ['mov eax, dword ptr [rcx]', 'kmovw k0, eax', 'mov eax, dword ptr [rcx+4]',
              'kmovw k1, eax', 'kxnorw k2, k2, k2', 'mov eax, 127', 'add al, 1']
    if name == 'from_gp':
        result.append('mov eax, dword ptr [rcx]')
    target = case['asm']
    if fault == 'logic':
        target = target.replace('kandw', 'korw')
    elif fault == 'store':
        target = target.replace('[rcx+8]', '[rcx+9]')
    elif fault == 'flags':
        target = 'kandw k2, k0, k1'
    result.append(target)
    if case['dest'] >= 0:
        result.append(f'kmovw eax, k{case["dest"]}')
    if name not in ('store', 'kortestw'):
        result.append('mov qword ptr [rcx+8], rax')
    result += ['pushfq', 'pop rax', 'mov qword ptr [rcx+32], rax', 'kmovw eax, k0',
               'mov qword ptr [rcx+16], rax', 'kmovw eax, k1', 'mov qword ptr [rcx+24], rax', 'ret']
    return result


def expected(case: dict, a: int, b: int) -> bytes:
    name = case['name']
    x, y = a & 0xFFFF, b & 0xFFFF
    values = {'kandw': x & y, 'kandnw': (~x) & y, 'korw': x | y,
              'kxorw': x ^ y, 'kxnorw': (~(x ^ y)) & 0xFFFF,
              'kunpckbw': ((x & 0xFF) << 8) | (y & 0xFF), 'knotw': (~x) & 0xFFFF}
    value = values.get(name, x)
    source_a = value if case['dest'] == 0 else x
    source_b = value if case['dest'] == 1 else y
    output = SENTINEL if name == 'kortestw' else ((SENTINEL & ~0xFFFF) | x) if name == 'store' else value
    flags = (int((x | y) == 0xFFFF) | (int((x | y) == 0) << 6)) if name == 'kortestw' else PRESERVED_FLAGS
    return struct.pack('<IIQQQQQ', a, b, output, source_a, source_b, flags, SENTINEL)


def execute(lib: ctypes.CDLL, case: dict, code: bytes, a: int, b: int) -> bytes:
    data = ctypes.create_string_buffer(struct.pack('<IIQQQQQ', a, b, SENTINEL, SENTINEL, SENTINEL, SENTINEL, SENTINEL), 48)
    kernel = ctypes.create_string_buffer(code, len(code))
    result = lib.evex_reference_run(kernel, len(code), data, 0)
    require(result == 0, f'Opmask runtime host failure {result}: {case["asm"]}')
    actual = bytearray(data.raw)
    struct.pack_into('<Q', actual, 32, struct.unpack_from('<Q', actual, 32)[0] & FLAG_MASK)
    return bytes(actual)


def child(manifest: Path) -> int:
    content = json.loads(manifest.read_text())
    lib = ctypes.CDLL(content['library'])
    lib.evex_reference_gate.argtypes = [ctypes.c_int]
    lib.evex_reference_run.argtypes = [ctypes.c_void_p, ctypes.c_size_t, ctypes.c_void_p, ctypes.c_int]
    if not lib.evex_reference_gate(0):
        print(json.dumps({'passed': 0, 'skipped': len(content['cases'])*len(PATTERNS)**2, 'reason': 'AVX512F/XCR0 unavailable', 'negative_controls': 0}))
        return 77
    passed = 0
    for case, kernel in zip(content['cases'], content['kernels']):
        code = bytes.fromhex(kernel)
        for a in PATTERNS:
            for b in PATTERNS:
                actual = execute(lib, case, code, a, b)
                wanted = expected(case, a, b)
                require(actual == wanted, f'Runtime mismatch {case["asm"]}, A={a:08x} B={b:08x}: expected {wanted.hex()}, actual {actual.hex()}')
                passed += 1
    for case, kernel in content['negative_controls']:
        actual = execute(lib, case, bytes.fromhex(kernel), 0xA55A, 0x5AA5)
        require(actual != expected(case, 0xA55A, 0x5AA5), 'Opmask oracle accepted an intentionally defective kernel')
    print(json.dumps({'passed': passed, 'skipped': 0, 'negative_controls': len(content['negative_controls'])}))
    return 0


def verify(exe: Path, probe, request_for, folder: Path) -> dict:
    tests = specifications()
    sources = [instructions(c) for c in tests]
    controls = [(tests[0], 'logic'), (next(c for c in tests if c['name'] == 'store'), 'store'), (tests[-1], 'flags')]
    sources += [instructions(c, fault) for c, fault in controls]
    unique = list(dict.fromkeys(line for source in sources for line in source))
    independent = assemble(unique, folder, 'opmask_native_instructions')
    mapping = dict(zip(unique, independent))
    masks = [line for line in unique if line.startswith('k')]
    actual = probe(exe, [request_for(line, {}) for line in masks])
    for asm, (_, blob) in zip(masks, actual):
        require(blob == mapping[asm], f'Opmask runtime instruction differs from assembler: {asm}')
        mapping[asm] = blob
    kernels = [b''.join(mapping[line] for line in source) for source in sources]
    library = folder / 'opmask_runtime_host.so'
    run([tool('gcc'), '-std=c11', '-O2', '-Wall', '-Wextra', '-Werror', '-shared', '-fPIC', '-fno-tree-vectorize',
         '-mno-avx', '-mno-avx2', '-mno-avx512f', '-o', str(library), str(runtime.HOST)])
    manifest = folder / 'opmask_native.json'
    manifest.write_text(json.dumps({'library': str(library), 'cases': tests, 'kernels': [b.hex() for b in kernels[:len(tests)]],
                                    'negative_controls': [(c, b.hex()) for (c, _), b in zip(controls, kernels[len(tests):])]}))
    result = subprocess.run([sys.executable, str(Path(__file__).resolve()), '--native-child', str(manifest)], capture_output=True, text=True, timeout=120)
    require(result.returncode in (0,77), f'Opmask native child failed ({result.returncode})\n{result.stdout}\n{result.stderr}')
    report = json.loads(result.stdout)
    print(f'Opmask FPC-generated Linux runtime: {report["passed"]} passed, {report["skipped"]} skipped; {report["negative_controls"]} defective control kernels detected. NOT Windows execution.')
    return report


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description='Internal gated Linux runtime worker for verify_pascal_encoding.py --native')
    parser.add_argument('--native-child', type=Path, required=True)
    try:
        raise SystemExit(child(parser.parse_args().native_child))
    except (ValueError, OSError) as error:
        print(str(error), file=sys.stderr)
        raise SystemExit(1)
