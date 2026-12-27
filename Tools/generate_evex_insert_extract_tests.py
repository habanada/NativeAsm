from __future__ import annotations

import argparse
import json
import re
import tempfile
from pathlib import Path

from encoding_reference import assemble, pascal_operand, require, statement

ROOT = Path(__file__).resolve().parents[1]
FIRST_GOLDEN = 28454
SPECS = (
    ('vinsertf32x4', 164, 1386, 'insert', 128, (256, 512)),
    ('vinsertf64x4', 165, 1390, 'insert', 256, (512,)),
    ('vinserti32x4', 166, 1392, 'insert', 128, (256, 512)),
    ('vinserti64x4', 167, 1396, 'insert', 256, (512,)),
    ('vextractf32x4', 168, 1398, 'extract', 128, (256, 512)),
    ('vextractf64x4', 169, 1402, 'extract', 256, (512,)),
    ('vextracti32x4', 170, 1404, 'extract', 128, (256, 512)),
    ('vextracti64x4', 171, 1408, 'extract', 256, (512,)))
GROUPS = ('TupleAllForms', 'TupleRegisterBanks', 'TupleMasks', 'TupleImmediateValues', 'TupleBoundaries', 'TupleAddresses', 'TupleAliases')


def v(bits: int, index: int) -> str:
    return {128: 'xmm', 256: 'ymm', 512: 'zmm'}[bits] + str(index)


def ptr(bits: int) -> str:
    return {128: 'xmmword', 256: 'ymmword', 512: 'zmmword'}[bits]


def form_index(spec: tuple, width_pos: int, kind: int) -> int:
    return spec[2] + width_pos * 2 + kind


def asm(spec: tuple, width_pos: int, kind: int, imm: int = 1, dest: int = 5, src1: int = 17, rm: int = 31, mask: int = 1, zero: bool = False, address: str = 'r13+r12*4+64') -> str:
    name, _, _, direction, rm_bits, widths = spec
    bits = widths[width_pos]
    deco = (f'{{k{mask}}}' if mask else '') + ('{z}' if zero else '')
    if direction == 'insert':
        first = v(bits, dest) + deco
        source = v(bits, src1)
        tail = v(rm_bits, rm) if kind == 0 else f'{ptr(rm_bits)} ptr [{address}]'
        ops = [first, source, tail, str(imm)]
    else:
        first = (v(rm_bits, dest) + deco) if kind == 0 else f'{ptr(rm_bits)} ptr [{address}]' + (f'{{k{mask}}}' if mask else '')
        source = v(bits, src1)
        ops = [first, source, str(imm)]
    return '{evex} ' + name + ' ' + ', '.join(ops)


def positive_cases() -> dict[str, list[tuple[str, int]]]:
    groups = {name: [] for name in GROUPS}
    for spec in SPECS:
        for w in range(len(spec[5])):
            for kind in range(2):
                groups['TupleAllForms'].append((asm(spec, w, kind), form_index(spec, w, kind)))
            for d, s, r in ((0, 1, 2), (7, 15, 14), (16, 31, 30), (31, 16, 17)):
                groups['TupleRegisterBanks'].append((asm(spec, w, 0, 1, d, s, r), form_index(spec, w, 0)))
            if spec[3] == 'insert':
                for mask, zero in ((0, False), (1, False), (7, False), (1, True), (7, True)):
                    groups['TupleMasks'].append((asm(spec, w, 0, 2, 5, 17, 31, mask, zero), form_index(spec, w, 0)))
                    groups['TupleMasks'].append((asm(spec, w, 1, 2, 5, 17, 31, mask, zero), form_index(spec, w, 1)))
            else:
                for mask, zero in ((0, False), (1, False), (7, False), (1, True), (7, True)):
                    groups['TupleMasks'].append((asm(spec, w, 0, 2, 5, 17, 31, mask, zero), form_index(spec, w, 0)))
                for mask in (0, 1, 7):
                    groups['TupleMasks'].append((asm(spec, w, 1, 2, 5, 17, 31, mask, False), form_index(spec, w, 1)))
            for imm in (0, 1, 2, 3, 127, 128, 255):
                groups['TupleImmediateValues'].append((asm(spec, w, 0, imm), form_index(spec, w, 0)))
            scale = spec[4] // 8
            for disp in (127 * scale, 128 * scale, -128 * scale, -129 * scale):
                address = f'r13+{disp}' if disp >= 0 else f'r13-{abs(disp)}'
                groups['TupleBoundaries'].append((asm(spec, w, 1, 1, address=address), form_index(spec, w, 1)))
            for address in ('rax', 'r13+r12*4+64', 'r12*8+4660', 'rip+256'):
                groups['TupleAddresses'].append((asm(spec, w, 1, 1, address=address), form_index(spec, w, 1)))
            groups['TupleAliases'].append((asm(spec, w, 0, 1, 17, 17, 17), form_index(spec, w, 0)))
    return groups


def negatives() -> dict:
    cases = []
    for spec in SPECS:
        base = asm(spec, 0, 0, 1, 1, 2, 3, 2)
        mem = asm(spec, 0, 1, 1, 1, 2, 3, 2)
        name, _, _, direction, rm_bits, widths = spec
        bits = widths[0]
        wrong_vector = 128
        if direction == 'insert':
            cases.append(dict(name=name+'_wrong_dest_width', asm=base.replace(v(bits, 1), v(wrong_vector, 1), 1)))
            cases.append(dict(name=name+'_wrong_src1_width', asm=base.replace(v(bits, 2), v(wrong_vector, 2), 1)))
            wrong_rm = 256 if rm_bits == 128 else 128
            cases.append(dict(name=name+'_wrong_rm_width', asm=base.replace(v(rm_bits, 3), v(wrong_rm, 3), 1)))
            cases.append(dict(name=name+'_broadcast', asm=mem.replace(f'{ptr(rm_bits)} ptr [', ('dword' if rm_bits == 128 else 'qword')+' ptr [', 1).replace('], 1', ']'+('{1to8}' if bits == 256 else '{1to16}')+', 1')))
        else:
            wrong_rm = 256 if rm_bits == 128 else 128
            cases.append(dict(name=name+'_wrong_dest_width', asm=base.replace(v(rm_bits, 1), v(wrong_rm, 1), 1)))
            cases.append(dict(name=name+'_wrong_src_width', asm=base.replace(v(bits, 2), v(wrong_vector, 2), 1)))
            cases.append(dict(name=name+'_memory_zeroing', asm=mem.replace('{k2}', '{k2}{z}', 1)))
            cases.append(dict(name=name+'_wrong_memory_width', asm=mem.replace(ptr(rm_bits)+' ptr', ptr(wrong_rm)+' ptr', 1)))
        cases.append(dict(name=name+'_imm_256', asm=base.rsplit(',', 1)[0]+', 256'))
        cases.append(dict(name=name+'_imm_neg129', asm=base.rsplit(',', 1)[0]+', -129'))
        cases.append(dict(name=name+'_explicit_k0', asm=base.replace('{k2}', '{k0}', 1)))
        cases.append(dict(name=name+'_sae', asm=base.rsplit(',', 1)[0]+', {sae},'+base.rsplit(',', 1)[1]))
        cases.append(dict(name=name+'_rounding', asm=base.rsplit(',', 1)[0]+', {rn-sae},'+base.rsplit(',', 1)[1]))
    return {'version': 1, 'cases': cases}


def pascal_op(token: str) -> str:
    value = pascal_operand(token)
    value = re.sub(r'TX86Operand.RegOp\(TX86RegisterRef.Vec\((\d+), (xrw\d+)\)\)', r'V(\1, \2)', value)
    if value.startswith('TX86Operand.MemOp(TX86MemoryOperand.Create('):
        value = 'M(' + value[len('TX86Operand.MemOp(TX86MemoryOperand.Create('):-2] + ')'
    return value


def outputs(folder: Path) -> dict[Path, bytes]:
    groups = positive_cases()
    statements = [text for rows in groups.values() for text, _ in rows]
    codes = iter(assemble(statements, folder, 'insert_extract'))
    metadata = [
        f"  TupleNames: array[0..{len(SPECS)-1}] of string = ({', '.join(repr(s[0]) for s in SPECS)});",
        f"  TupleMnemonicIds: array[0..{len(SPECS)-1}] of Integer = ({', '.join(str(s[1]) for s in SPECS)});",
        f"  TupleFirstForms: array[0..{len(SPECS)-1}] of Integer = ({', '.join(str(s[2]) for s in SPECS)});",
        f"  TupleIsExtract: array[0..{len(SPECS)-1}] of Boolean = ({', '.join(str(s[3] == 'extract') for s in SPECS)});",
        f"  TupleRmBits: array[0..{len(SPECS)-1}] of Integer = ({', '.join(str(s[4]) for s in SPECS)});",
        f"  TupleWidthCounts: array[0..{len(SPECS)-1}] of Integer = ({', '.join(str(len(s[5])) for s in SPECS)});"
    ]
    golden = []
    for group, rows in groups.items():
        golden.append(f'procedure TEvexInsertExtractTests.{group};')
        parts = (len(rows) + 127) // 128
        for i, (text, index) in enumerate(rows):
            if i % 128 == 0:
                golden += [f'  procedure Part{i//128};', '  begin']
            _, name, ops, o = statement(text)
            value = next(codes)
            options = f"O({o['mask']}, {o['zero']})"
            golden.append(f"    CheckBytes([{', '.join(f'${b:02X}' for b in value)}], Encode({index}, '{name}', [{', '.join(pascal_op(op) for op in ops)}], {options}));")
            if i % 128 == 127 or i == len(rows)-1:
                golden += ['  end;', '']
        golden += ['begin', *(f'  Part{i};' for i in range(parts)), 'end;', '']
    reference = '.intel_syntax noprefix\n.text\n' + ''.join(f'evex_{FIRST_GOLDEN+i}:\n  {s}\n' for i, s in enumerate(statements))
    def pas(lines):
        return ('\r\n'.join(lines).rstrip('\r\n') + '\r\n').encode()
    return {
        ROOT / 'Tests/DUnitX/NativeAsm.Tests.EvexInsertExtract.Data.inc': pas(metadata),
        ROOT / 'Tests/DUnitX/NativeAsm.Tests.EvexInsertExtract.Golden.inc': pas(golden),
        ROOT / 'Tests/References/evex_insert_extract_reference.s': reference.encode('ascii'),
        ROOT / 'Tests/References/evex_insert_extract_invalid.json': (json.dumps(negatives(), indent=2) + '\n').encode()
    }


def main() -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument('--check', action='store_true')
    args = ap.parse_args()
    with tempfile.TemporaryDirectory(prefix='nativeasm-insert-extract-') as temp:
        result = outputs(Path(temp))
        for path, data in result.items():
            if args.check:
                require(path.exists() and path.read_bytes() == data, 'Stale insert/extract artifact: ' + str(path))
            else:
                path.write_bytes(data)
    print(f'Insert/extract tests: {len(SPECS)} mnemonics, {sum(map(len, positive_cases().values()))} positive references, {len(negatives()["cases"])} external negatives; ' + ('reproducible' if args.check else 'generated'))
    return 0


if __name__ == '__main__':
    raise SystemExit(main())
