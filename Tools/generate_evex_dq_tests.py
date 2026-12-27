from __future__ import annotations

import argparse
import json
import re
import tempfile
from pathlib import Path

from encoding_reference import assemble, pascal_operand, require, statement

ROOT = Path(__file__).resolve().parents[1]
FIRST_GOLDEN = 28826
RVM_SPECS = (
    ('vandps', 172, 1410, 32), ('vandpd', 173, 1419, 64), ('vandnps', 174, 1428, 32),
    ('vandnpd', 175, 1437, 64), ('vorps', 176, 1446, 32), ('vorpd', 177, 1455, 64),
    ('vxorps', 178, 1464, 32), ('vxorpd', 179, 1473, 64), ('vpmullq', 180, 1482, 64))
TUPLE_SPECS = (
    ('vinsertf64x2', 181, 1491, 'insert', 128, (256, 512)),
    ('vinsertf32x8', 182, 1495, 'insert', 256, (512,)),
    ('vinserti64x2', 183, 1497, 'insert', 128, (256, 512)),
    ('vinserti32x8', 184, 1501, 'insert', 256, (512,)),
    ('vextractf64x2', 185, 1503, 'extract', 128, (256, 512)),
    ('vextractf32x8', 186, 1507, 'extract', 256, (512,)),
    ('vextracti64x2', 187, 1509, 'extract', 128, (256, 512)),
    ('vextracti32x8', 188, 1513, 'extract', 256, (512,)))
GROUPS = ('DqAllForms', 'DqRegisterBanks', 'DqMasks', 'DqBoundaries', 'DqAddresses', 'DqAliases',
          'DqTupleAllForms', 'DqTupleRegisterBanks', 'DqTupleMasks', 'DqTupleImmediateValues',
          'DqTupleBoundaries', 'DqTupleAddresses', 'DqTupleAliases')


def vec(bits: int, index: int) -> str:
    return {128: 'xmm', 256: 'ymm', 512: 'zmm'}[bits] + str(index)


def mem(bits: int) -> str:
    return {128: 'xmmword', 256: 'ymmword', 512: 'zmmword'}[bits]


def rvm_asm(spec: tuple, wi: int, kind: int, mask: int = 1, zero: bool = False,
            ids: tuple[int, int, int] = (17, 18, 31), address: str = 'r13+r12*4+64', addr32: bool = False) -> str:
    name, _, _, element = spec
    bits = (128, 256, 512)[wi]
    v = {128: 'xmm', 256: 'ymm', 512: 'zmm'}[bits]
    deco = (f'{{k{mask}}}' if mask else '') + ('{z}' if zero else '')
    if kind == 0:
        tail = f'{v}{ids[2]}'
    elif kind == 1:
        tail = f'{mem(bits)} ptr [{address}]'
    else:
        word = 'dword' if element == 32 else 'qword'
        tail = f'{word} ptr [{address}]{{1to{bits // element}}}'
    return ('addr32 ' if addr32 else '') + f'{{evex}} {name} {v}{ids[0]}{deco}, {v}{ids[1]}, {tail}'


def tuple_form(spec: tuple, wi: int, kind: int) -> int:
    return spec[2] + wi * 2 + kind


def tuple_asm(spec: tuple, wi: int, kind: int, imm: int = 1, dest: int = 5, src1: int = 17,
              rm: int = 31, mask: int = 1, zero: bool = False, address: str = 'r13+r12*4+64') -> str:
    name, _, _, direction, rm_bits, widths = spec
    bits = widths[wi]
    deco = (f'{{k{mask}}}' if mask else '') + ('{z}' if zero else '')
    if direction == 'insert':
        tail = vec(rm_bits, rm) if kind == 0 else f'{mem(rm_bits)} ptr [{address}]'
        ops = [vec(bits, dest) + deco, vec(bits, src1), tail, str(imm)]
    else:
        first = vec(rm_bits, dest) + deco if kind == 0 else f'{mem(rm_bits)} ptr [{address}]' + (f'{{k{mask}}}' if mask else '')
        ops = [first, vec(bits, src1), str(imm)]
    return '{evex} ' + name + ' ' + ', '.join(ops)


def positive_cases() -> dict[str, list[tuple[str, int]]]:
    result = {name: [] for name in GROUPS}
    for ni, spec in enumerate(RVM_SPECS):
        first = spec[2]
        for wi, bits in enumerate((128, 256, 512)):
            for kind in range(3):
                result['DqAllForms'].append((rvm_asm(spec, wi, kind, 0, False), first + wi * 3 + kind))
                result['DqAllForms'].append((rvm_asm(spec, wi, kind, 1, False), first + wi * 3 + kind))
                result['DqAllForms'].append((rvm_asm(spec, wi, kind, 7, True), first + wi * 3 + kind))
            for idx in ((0, 7, 8, 15, 16, 23, 24, 31) if bits < 512 else range(32)):
                result['DqRegisterBanks'].append((rvm_asm(spec, wi, 0, 3, True, (idx, (idx + 11) % 32, (idx * 7 + 3) % 32)), first + wi * 3))
            for kind in range(3):
                for mask_id, zero in ((1, False), (7, False), (1, True), (7, True)):
                    result['DqMasks'].append((rvm_asm(spec, wi, kind, mask_id, zero), first + wi * 3 + kind))
            for kind in (1, 2):
                scale = bits // 8 if kind == 1 else spec[3] // 8
                for disp in (-128 * scale, 127 * scale, -129 * scale, 128 * scale, scale + 1, -scale - 1, 0):
                    address = 'r13' + (f'+{disp}' if disp >= 0 else str(disp))
                    result['DqBoundaries'].append((rvm_asm(spec, wi, kind, 3, True, address=address), first + wi * 3 + kind))
            for ids in ((0, 0, 0), (31, 31, 31), (17, 17, 2), (17, 2, 17), (2, 17, 17)):
                result['DqAliases'].append((rvm_asm(spec, wi, 0, 1, False, ids), first + wi * 3))
        for address, addr32 in (('rip+64', False), ('rip-128', False), ('r12*4+64', False), ('64', False),
                                ('2147483647', False), ('-2147483648', False), ('4294967295', True),
                                ('r13d+r12d*8+508', False), ('r12d*4+64', False), ('rsp', False), ('rbp', False), ('r8+r9*2-123', False)):
            result['DqAddresses'].append((rvm_asm(spec, 2, 1, 7, False, address=address, addr32=addr32), first + 7))
    for spec in TUPLE_SPECS:
        for wi in range(len(spec[5])):
            for kind in range(2):
                result['DqTupleAllForms'].append((tuple_asm(spec, wi, kind), tuple_form(spec, wi, kind)))
            for d, s, r in ((0, 1, 2), (7, 15, 14), (16, 31, 30), (31, 16, 17)):
                result['DqTupleRegisterBanks'].append((tuple_asm(spec, wi, 0, 1, d, s, r), tuple_form(spec, wi, 0)))
            if spec[3] == 'insert':
                for mask_id, zero in ((0, False), (1, False), (7, False), (1, True), (7, True)):
                    for kind in range(2):
                        result['DqTupleMasks'].append((tuple_asm(spec, wi, kind, 2, 5, 17, 31, mask_id, zero), tuple_form(spec, wi, kind)))
            else:
                for mask_id, zero in ((0, False), (1, False), (7, False), (1, True), (7, True)):
                    result['DqTupleMasks'].append((tuple_asm(spec, wi, 0, 2, 5, 17, 31, mask_id, zero), tuple_form(spec, wi, 0)))
                for mask_id in (0, 1, 7):
                    result['DqTupleMasks'].append((tuple_asm(spec, wi, 1, 2, 5, 17, 31, mask_id, False), tuple_form(spec, wi, 1)))
            for imm in (0, 1, 2, 3, 127, 128, 255):
                result['DqTupleImmediateValues'].append((tuple_asm(spec, wi, 0, imm), tuple_form(spec, wi, 0)))
            scale = spec[4] // 8
            for disp in (127 * scale, 128 * scale, -128 * scale, -129 * scale, scale + 1, -scale - 1):
                address = f'r13+{disp}' if disp >= 0 else f'r13-{abs(disp)}'
                result['DqTupleBoundaries'].append((tuple_asm(spec, wi, 1, 1, address=address), tuple_form(spec, wi, 1)))
            for address in ('rax', 'r13+r12*4+64', 'r12*8+4660', 'rip+256'):
                result['DqTupleAddresses'].append((tuple_asm(spec, wi, 1, 1, address=address), tuple_form(spec, wi, 1)))
            result['DqTupleAliases'].append((tuple_asm(spec, wi, 0, 1, 17, 17, 17), tuple_form(spec, wi, 0)))
    return result


def negatives() -> dict:
    cases = []
    for spec in RVM_SPECS:
        name, _, _, element = spec
        for bits, v, other, m in ((128, 'xmm', 'ymm', 'xmmword'), (256, 'ymm', 'zmm', 'ymmword'), (512, 'zmm', 'xmm', 'zmmword')):
            normal = f'{{evex}} {name} {v}1{{k1}}, {v}2'
            word = 'dword' if element == 32 else 'qword'
            count = bits // element
            bad = {
                'too_few': f'{v}1{{k1}}, {v}2',
                'too_many': f'{v}1{{k1}}, {v}2, {v}3, {v}4',
                'mixed_width': f'{v}1{{k1}}, {v}2, {other}3',
                'gpr_source': f'{v}1{{k1}}, {v}2, rax',
                'mask_source': f'{v}1{{k1}}, {v}2, k2',
                'memory_destination': f'{m} ptr [rax]{{k1}}, {v}2, {v}3',
                'wrong_memory_width': f'{v}1{{k1}}, {v}2, word ptr [rax]',
                'wrong_broadcast_count': f'{v}1{{k1}}, {v}2, {word} ptr [rax]{{1to{max(1, count // 2)}}}',
                'mask_out_of_range': f'{v}1{{k8}}, {v}2, {v}3',
                'zero_without_mask': f'{v}1{{z}}, {v}2, {v}3',
                'sae': f'{v}1{{k1}}, {v}2, {v}3, {{sae}}',
                'rounding': f'{v}1{{k1}}, {v}2, {v}3, {{rn-sae}}'
            }
            cases.extend({'name': f'{name}_{bits}_{key}', 'asm': '{evex} ' + name + ' ' + value} for key, value in bad.items())
    for spec in TUPLE_SPECS:
        name, _, _, direction, rm_bits, widths = spec
        base = tuple_asm(spec, 0, 0, 1, 1, 2, 3, 2)
        memory = tuple_asm(spec, 0, 1, 1, 1, 2, 3, 2)
        bits = widths[0]
        if direction == 'insert':
            wrong_vec = 128 if bits != 128 else 256
            wrong_rm = 256 if rm_bits == 128 else 128
            cases += [
                {'name': name+'_wrong_dest_width', 'asm': base.replace(vec(bits, 1), vec(wrong_vec, 1), 1)},
                {'name': name+'_wrong_src_width', 'asm': base.replace(vec(bits, 2), vec(wrong_vec, 2), 1)},
                {'name': name+'_wrong_rm_width', 'asm': base.replace(vec(rm_bits, 3), vec(wrong_rm, 3), 1)},
                {'name': name+'_broadcast', 'asm': memory.replace(mem(rm_bits)+' ptr', 'qword ptr', 1).replace('], 1', ']{1to8}, 1')}
            ]
        else:
            wrong_rm = 256 if rm_bits == 128 else 128
            wrong_vec = 128 if bits != 128 else 256
            cases += [
                {'name': name+'_wrong_dest_width', 'asm': base.replace(vec(rm_bits, 1), vec(wrong_rm, 1), 1)},
                {'name': name+'_wrong_src_width', 'asm': base.replace(vec(bits, 2), vec(wrong_vec, 2), 1)},
                {'name': name+'_memory_zeroing', 'asm': memory.replace('{k2}', '{k2}{z}', 1)},
                {'name': name+'_wrong_memory_width', 'asm': memory.replace(mem(rm_bits)+' ptr', mem(wrong_rm)+' ptr', 1)}
            ]
        cases += [
            {'name': name+'_imm_256', 'asm': base.rsplit(',', 1)[0]+', 256'},
            {'name': name+'_imm_neg129', 'asm': base.rsplit(',', 1)[0]+', -129'},
            {'name': name+'_explicit_k0', 'asm': base.replace('{k2}', '{k0}', 1)},
            {'name': name+'_sae', 'asm': base.rsplit(',', 1)[0]+', {sae},'+base.rsplit(',', 1)[1]},
            {'name': name+'_rounding', 'asm': base.rsplit(',', 1)[0]+', {rn-sae},'+base.rsplit(',', 1)[1]}
        ]
    cases += [
        {'name': 'vinsertf64x2_xmm_not_supported', 'asm': '{evex} vinsertf64x2 xmm1{k1}, xmm2, xmm3, 1'},
        {'name': 'vinsertf32x8_ymm_not_supported', 'asm': '{evex} vinsertf32x8 ymm1{k1}, ymm2, ymm3, 1'},
        {'name': 'vextractf64x2_xmm_not_supported', 'asm': '{evex} vextractf64x2 xmm1{k1}, xmm2, 1'},
    ]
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
    codes = iter(assemble(statements, folder, 'dq'))
    metadata = [
        f"  DqRvmNames: array[0..{len(RVM_SPECS)-1}] of string = ({', '.join(repr(s[0]) for s in RVM_SPECS)});",
        f"  DqRvmMnemonicIds: array[0..{len(RVM_SPECS)-1}] of Integer = ({', '.join(str(s[1]) for s in RVM_SPECS)});",
        f"  DqRvmFirstForms: array[0..{len(RVM_SPECS)-1}] of Integer = ({', '.join(str(s[2]) for s in RVM_SPECS)});",
        f"  DqRvmElementBits: array[0..{len(RVM_SPECS)-1}] of Integer = ({', '.join(str(s[3]) for s in RVM_SPECS)});",
        f"  DqTupleNames: array[0..{len(TUPLE_SPECS)-1}] of string = ({', '.join(repr(s[0]) for s in TUPLE_SPECS)});",
        f"  DqTupleMnemonicIds: array[0..{len(TUPLE_SPECS)-1}] of Integer = ({', '.join(str(s[1]) for s in TUPLE_SPECS)});",
        f"  DqTupleFirstForms: array[0..{len(TUPLE_SPECS)-1}] of Integer = ({', '.join(str(s[2]) for s in TUPLE_SPECS)});",
        f"  DqTupleIsExtract: array[0..{len(TUPLE_SPECS)-1}] of Boolean = ({', '.join(str(s[3] == 'extract') for s in TUPLE_SPECS)});",
        f"  DqTupleRmBits: array[0..{len(TUPLE_SPECS)-1}] of Integer = ({', '.join(str(s[4]) for s in TUPLE_SPECS)});",
        f"  DqTupleWidthCounts: array[0..{len(TUPLE_SPECS)-1}] of Integer = ({', '.join(str(len(s[5])) for s in TUPLE_SPECS)});"
    ]
    golden = []
    for group, rows in groups.items():
        golden.append(f'procedure TEvexDqTests.{group};')
        parts = (len(rows) + 127) // 128
        for i, (text, index) in enumerate(rows):
            if i % 128 == 0:
                golden += [f'  procedure Part{i//128};', '  begin']
            _, name, ops, options = statement(text)
            value = next(codes)
            opts = f"O({options['mask']}, {str(options['zero'])}, {str(options['broadcast'])})"
            golden.append(f"    CheckBytes([{', '.join(f'${b:02X}' for b in value)}], Encode({index}, '{name}', [{', '.join(pascal_op(op) for op in ops)}], {opts}));")
            if i % 128 == 127 or i == len(rows) - 1:
                golden += ['  end;', '']
        golden += ['begin', *(f'  Part{i};' for i in range(parts)), 'end;', '']
    reference = '.intel_syntax noprefix\n.text\n' + ''.join(f'evex_{FIRST_GOLDEN+i}:\n  {s}\n' for i, s in enumerate(statements))
    invalid = negatives()
    divergence = [case for case in invalid['cases'] if case['name'].endswith('_zero_without_mask')]
    aliases = assemble([case['asm'].replace('{z}', '') for case in divergence], folder, 'dq_clang_zero_alias')
    for case, value in zip(divergence, aliases): case['accepted_aliases'] = {'clang': value.hex()}
    def pas(lines): return ('\r\n'.join(lines).rstrip('\r\n') + '\r\n').encode()
    return {
        ROOT/'Tests/DUnitX/NativeAsm.Tests.EvexDq.Data.inc': pas(metadata),
        ROOT/'Tests/DUnitX/NativeAsm.Tests.EvexDq.Golden.inc': pas(golden),
        ROOT/'Tests/References/evex_dq_reference.s': reference.encode('ascii'),
        ROOT/'Tests/References/evex_dq_invalid.json': (json.dumps(invalid, indent=2)+'\n').encode()
    }


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument('--check', action='store_true')
    args = parser.parse_args()
    with tempfile.TemporaryDirectory(prefix='nativeasm-dq-') as temp:
        result = outputs(Path(temp))
        for path, data in result.items():
            if args.check:
                require(path.exists() and path.read_bytes() == data, 'Stale DQ artifact: ' + str(path))
            else:
                path.write_bytes(data)
    print(f'DQ tests: {len(RVM_SPECS)+len(TUPLE_SPECS)} mnemonics, {sum(map(len, positive_cases().values()))} positive references, {len(negatives()["cases"])} external negatives; ' + ('reproducible' if args.check else 'generated'))
    return 0


if __name__ == '__main__':
    raise SystemExit(main())
