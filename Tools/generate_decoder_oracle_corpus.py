from __future__ import annotations

import argparse
import ctypes
import hashlib
import json
from pathlib import Path

ROOT = Path(__file__).resolve().parent
CAPSTONE6_ALPHA11_SHA256 = '16254d38b85af67dd741e3ac1ce82693f33912c497c05dfe339f579a378a4d2b'


class Capstone6Instruction(ctypes.Structure):
    _fields_ = [('id', ctypes.c_uint32), ('alias_id', ctypes.c_uint64), ('address', ctypes.c_uint64),
                ('size', ctypes.c_uint16), ('bytes', ctypes.c_uint8 * 24), ('mnemonic', ctypes.c_char * 32),
                ('op_str', ctypes.c_char * 160), ('is_alias', ctypes.c_bool), ('usesAliasDetails', ctypes.c_bool),
                ('illegal', ctypes.c_bool), ('detail', ctypes.c_void_p)]


class Capstone6Reference:
    def __init__(self, library: Path):
        fingerprint = hashlib.sha256(library.read_bytes()).hexdigest()
        if fingerprint != CAPSTONE6_ALPHA11_SHA256:
            raise ValueError('Capstone shared library differs from the supplied ABI-verified Alpha11 build')
        self.lib = ctypes.CDLL(str(library.resolve()))
        self.lib.cs_version.argtypes = [ctypes.POINTER(ctypes.c_int), ctypes.POINTER(ctypes.c_int)]
        self.lib.cs_version.restype = ctypes.c_uint
        major, minor = ctypes.c_int(), ctypes.c_int()
        self.lib.cs_version(ctypes.byref(major), ctypes.byref(minor))
        if (major.value, minor.value) != (6, 0):
            raise ValueError('Only Capstone 6.0 Alpha11 supported')
        if (Capstone6Instruction.address.offset, Capstone6Instruction.size.offset, Capstone6Instruction.mnemonic.offset,
                Capstone6Instruction.op_str.offset, ctypes.sizeof(Capstone6Instruction)) != (16, 24, 50, 82, 256):
            raise ValueError('Capstone cs_insn layout mismatch')
        self.lib.cs_open.argtypes = [ctypes.c_int, ctypes.c_int, ctypes.POINTER(ctypes.c_size_t)]
        self.lib.cs_open.restype = ctypes.c_int
        self.lib.cs_disasm.argtypes = [ctypes.c_size_t, ctypes.c_void_p, ctypes.c_size_t, ctypes.c_uint64,
                                      ctypes.c_size_t, ctypes.POINTER(ctypes.POINTER(Capstone6Instruction))]
        self.lib.cs_disasm.restype = ctypes.c_size_t
        self.lib.cs_free.argtypes = [ctypes.POINTER(Capstone6Instruction), ctypes.c_size_t]
        self.lib.cs_close.argtypes = [ctypes.POINTER(ctypes.c_size_t)]
        self.handles = {}
        for mode in (32, 64):
            h = ctypes.c_size_t()
            if self.lib.cs_open(4, 4 if mode == 32 else 8, ctypes.byref(h)) != 0:
                raise ValueError(f'Capstone cs_open failed for {mode}')
            self.handles[mode] = h

    def decode(self, mode: int, raw: bytes) -> tuple[int, str, str]:
        data = ctypes.create_string_buffer(raw)
        result = ctypes.POINTER(Capstone6Instruction)()
        count = self.lib.cs_disasm(self.handles[mode], data, len(raw), 0x400000, 1, ctypes.byref(result))
        if not count:
            return 0, '-', '-'
        try:
            first = result.contents
            mnemonic = first.mnemonic.decode('ascii').lower()
            operands = first.op_str.decode('ascii') or '-'
            if first.size > 15 or first.size > len(raw) or not mnemonic:
                return 0, '-', '-'
            if any(x in mnemonic + operands for x in '|\r\n\t'):
                raise ValueError('Capstone reference output contains a forbidden field delimiter')
            return first.size, mnemonic, operands
        finally:
            self.lib.cs_free(result, count)

    def close(self) -> None:
        for handle in self.handles.values():
            self.lib.cs_close(ctypes.byref(handle))


def entries(family: str, negative: bool, oracle: Capstone6Reference | None) -> list[str]:
    suffix = 'negative' if negative else 'golden'
    source = ROOT / f'disasm_{family}_{suffix}.json'
    data = json.loads(source.read_text(encoding='utf-8-sig'))
    mode = 32 if family.startswith('x86_32') else 64
    kind = 'n' if negative else 'p'
    result = []
    for index, case in enumerate(data['cases']):
        raw = bytes.fromhex(case['hex'])
        if not 1 <= len(raw) <= 64:
            raise ValueError(f'{source.name}: case {index} length {len(raw)} out of bounds')
        mnemonic = '-' if negative else case.get('mnemonic', case.get('name'))
        if not mnemonic or any(x in str(mnemonic) for x in '|\r\n\t'):
            raise ValueError(f'{source.name}: case {index} invalid mnemonic')
        line = f'{mode}|{kind}|{family}|{raw.hex()}|{mnemonic.lower()}'
        if oracle:
            size, reference_name, operands = oracle.decode(mode, raw)
            line += f'|{size}|{reference_name}|{operands}'
        result.append(line)
    return result


def build(families: list[str], with_negative: bool, oracle: Capstone6Reference | None) -> tuple[str, dict]:
    lines = ['# NativeASM decoder oracle corpus v1', '# mode|p/n|family|hex|mnemonic|capstone_size|capstone_mnemonic|capstone_operands']
    totals = {'positive': 0, 'negative': 0, 'families': {}}
    for family in families:
        yes = entries(family, False, oracle)
        no = entries(family, True, oracle) if with_negative else []
        totals['positive'] += len(yes)
        totals['negative'] += len(no)
        totals['families'][family] = {'positive': len(yes), 'negative': len(no)}
        lines.extend(yes)
        lines.extend(no)
    text = '\n'.join(lines) + '\n'
    totals['sha256'] = hashlib.sha256(text.encode('utf-8')).hexdigest()
    return text, totals


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument('--out', type=Path, default=ROOT / 'decoder_oracle_corpus.tsv')
    parser.add_argument('--check', action='store_true')
    parser.add_argument('--positive-only', action='store_true')
    parser.add_argument('--mode', choices=('32', '64', 'both'), default='both')
    parser.add_argument('--capstone-lib', type=Path)
    args = parser.parse_args()
    candidates = sorted(p.stem.removeprefix('disasm_').removesuffix('_golden') for p in ROOT.glob('disasm_*_golden.json'))
    families = [name for name in candidates if (args.mode == 'both' or (name.startswith('x86_32') == (args.mode == '32')))]
    if not families:
        raise ValueError('No reference families for selected mode')
    oracle = Capstone6Reference(args.capstone_lib) if args.capstone_lib else None
    try:
        corpus, summary = build(families, not args.positive_only, oracle)
    finally:
        if oracle:
            oracle.close()
    if args.check:
        if not args.out.exists() or args.out.read_bytes() != corpus.encode('utf-8'):
            raise ValueError(f'Corpus differs or missing: {args.out}')
    else:
        args.out.write_bytes(corpus.encode('utf-8'))
    print(json.dumps(summary, indent=2))
    return 0


if __name__ == '__main__':
    raise SystemExit(main())
