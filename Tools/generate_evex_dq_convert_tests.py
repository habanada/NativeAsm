from __future__ import annotations

import argparse
import json
import re
import tempfile
from pathlib import Path

from encoding_reference import assemble, pascal_operand, require, statement

ROOT = Path(__file__).resolve().parents[1]
FIRST_GOLDEN = 30842
SPECS = (
    ('vcvtqq2pd', 189, 1515, 'same', 64, 'er'),
    ('vcvtqq2ps', 190, 1524, 'narrow', 64, 'er'),
    ('vcvtuqq2pd', 191, 1533, 'same', 64, 'er'),
    ('vcvtuqq2ps', 192, 1542, 'narrow', 64, 'er'),
    ('vcvtpd2qq', 193, 1551, 'same', 64, 'er'),
    ('vcvtpd2uqq', 194, 1560, 'same', 64, 'er'),
    ('vcvttpd2qq', 195, 1569, 'same', 64, 'sae'),
    ('vcvttpd2uqq', 196, 1578, 'same', 64, 'sae'),
    ('vcvtps2qq', 197, 1587, 'widen', 32, 'er'),
    ('vcvtps2uqq', 198, 1596, 'widen', 32, 'er'),
    ('vcvttps2qq', 199, 1605, 'widen', 32, 'sae'),
    ('vcvttps2uqq', 200, 1614, 'widen', 32, 'sae'))
GROUPS = ('DqConvertAllForms', 'DqConvertRegisterBanks', 'DqConvertMasks', 'DqConvertBoundaries',
          'DqConvertAddresses', 'DqConvertAliases', 'DqConvertControls')


def vec(bits: int, index: int) -> str:
    return {128: 'xmm', 256: 'ymm', 512: 'zmm'}[bits] + str(index)


def mem(bits: int) -> str:
    return {64: 'qword', 128: 'xmmword', 256: 'ymmword', 512: 'zmmword'}[bits]


def widths(spec: tuple, wi: int) -> tuple[int, int, int]:
    bits = (128, 256, 512)[wi]
    shape = spec[3]
    if shape == 'widen':
        return bits, max(128, bits // 2), bits // 2
    if shape == 'narrow':
        return max(128, bits // 2), bits, bits
    return bits, bits, bits


def form(spec: tuple, wi: int, kind: int) -> int:
    return spec[2] + wi * 3 + kind


def asm(spec: tuple, wi: int, kind: int, mask: int = 1, zero: bool = False,
        dest: int = 17, src: int = 31, address: str = 'r13+r12*4+64', addr32: bool = False,
        control: str = '') -> str:
    name, _, _, _, element, _ = spec
    dest_bits, src_bits, memory_bits = widths(spec, wi)
    deco = (f'{{k{mask}}}' if mask else '') + ('{z}' if zero else '')
    if kind == 0:
        tail = vec(src_bits, src)
    elif kind == 1:
        tail = f'{mem(memory_bits)} ptr [{address}]'
    else:
        word = 'dword' if element == 32 else 'qword'
        tail = f'{word} ptr [{address}]{{1to{(128, 256, 512)[wi] // 64}}}'
    text = ('addr32 ' if addr32 else '') + f'{{evex}} {name} {vec(dest_bits, dest)}{deco}, {tail}'
    if control:
        text += f', {{{control}}}'
    return text


def positive_cases() -> dict[str, list[tuple[str, int]]]:
    result = {name: [] for name in GROUPS}
    for spec in SPECS:
        for wi in range(3):
            for kind in range(3):
                f = form(spec, wi, kind)
                for mask_id, zero in ((0, False), (1, False), (7, True)):
                    result['DqConvertAllForms'].append((asm(spec, wi, kind, mask_id, zero), f))
                for mask_id, zero in ((1, False), (7, False), (1, True), (7, True)):
                    result['DqConvertMasks'].append((asm(spec, wi, kind, mask_id, zero), f))
            for idx in ((0, 7, 8, 15, 16, 23, 24, 31) if wi < 2 else range(32)):
                result['DqConvertRegisterBanks'].append((asm(spec, wi, 0, 3, True, idx, (idx * 7 + 5) % 32), form(spec, wi, 0)))
            _, _, memory_bits = widths(spec, wi)
            for kind in (1, 2):
                scale = memory_bits // 8 if kind == 1 else spec[4] // 8
                for disp in (-128 * scale, 127 * scale, -129 * scale, 128 * scale, scale + 1, -scale - 1, 0):
                    address = 'r13' + (f'+{disp}' if disp >= 0 else str(disp))
                    result['DqConvertBoundaries'].append((asm(spec, wi, kind, 3, True, address=address), form(spec, wi, kind)))
            for ids in ((0, 0), (31, 31), (17, 17), (2, 17), (17, 2)):
                result['DqConvertAliases'].append((asm(spec, wi, 0, 1, False, ids[0], ids[1]), form(spec, wi, 0)))
        for address, addr32 in (('rip+64', False), ('rip-128', False), ('r12*4+64', False), ('64', False),
                                ('2147483647', False), ('-2147483648', False), ('4294967295', True),
                                ('r13d+r12d*8+508', False), ('r12d*4+64', False), ('rsp', False), ('rbp', False), ('r8+r9*2-123', False)):
            result['DqConvertAddresses'].append((asm(spec, 2, 1, 7, False, address=address, addr32=addr32), form(spec, 2, 1)))
        if spec[5] == 'er':
            for control in ('rn-sae', 'rd-sae', 'ru-sae', 'rz-sae'):
                result['DqConvertControls'].append((asm(spec, 2, 0, 7, True, control=control), form(spec, 2, 0)))
        else:
            result['DqConvertControls'].append((asm(spec, 2, 0, 7, True, control='sae'), form(spec, 2, 0)))
    return result


def negatives() -> dict:
    cases = []
    for spec in SPECS:
        name, _, _, shape, element, mode = spec
        for wi in range(3):
            dest_bits, src_bits, memory_bits = widths(spec, wi)
            dest = vec(dest_bits, 1)
            src = vec(src_bits, 2)
            wrong_dest = vec({128: 256, 256: 512, 512: 128}[dest_bits], 1)
            wrong_src = vec({128: 256, 256: 512, 512: 128}[src_bits], 2)
            if shape == 'narrow' and wi == 0: wrong_src = vec(512, 2)
            if shape == 'widen' and wi == 0: wrong_dest = vec(512, 1)
            count = (128, 256, 512)[wi] // 64
            wrong_count = 8 if shape == 'narrow' and wi == 0 else count * 2
            word = 'dword' if element == 32 else 'qword'
            base = f'{{evex}} {name} {dest}{{k1}}, {src}'
            items = {
                'wrong_dest_width': f'{{evex}} {name} {wrong_dest}{{k1}}, {src}',
                'wrong_src_width': f'{{evex}} {name} {dest}{{k1}}, {wrong_src}',
                'gpr_source': f'{{evex}} {name} {dest}{{k1}}, rax',
                'mask_source': f'{{evex}} {name} {dest}{{k1}}, k2',
                'memory_destination': f'{{evex}} {name} {mem(memory_bits)} ptr [rax]{{k1}}, {src}',
                'wrong_memory_width': f'{{evex}} {name} {dest}{{k1}}, word ptr [rax]',
                'wrong_broadcast_count': f'{{evex}} {name} {dest}{{k1}}, {word} ptr [rax]{{1to{wrong_count}}}',
                'mask_out_of_range': f'{{evex}} {name} {dest}{{k8}}, {src}',
                'zero_without_mask': f'{{evex}} {name} {dest}{{z}}, {src}',
                'too_few': f'{{evex}} {name} {dest}{{k1}}',
                'too_many': f'{{evex}} {name} {dest}{{k1}}, {src}, {src}'
            }
            if wi < 2:
                items['rounding_vl'] = base + ', {rn-sae}'
                items['sae_vl'] = base + ', {sae}'
            else:
                if mode == 'er': items['standalone_sae'] = base + ', {sae}'
                else: items['embedded_rounding'] = base + ', {rn-sae}'
                items['rounding_memory'] = f'{{evex}} {name} {dest}{{k1}}, {mem(memory_bits)} ptr [rax], {{rn-sae}}'
                items['sae_memory'] = f'{{evex}} {name} {dest}{{k1}}, {mem(memory_bits)} ptr [rax], {{sae}}'
            cases.extend({'name': f'{name}_{(128,256,512)[wi]}_{key}', 'asm': value} for key, value in items.items())
    source = {'version': 1, 'cases': cases}
    return source


def pascal_op(token: str) -> str:
    value = pascal_operand(token)
    value = re.sub(r'TX86Operand.RegOp\(TX86RegisterRef.Vec\((\d+), (xrw\d+)\)\)', r'V(\1, \2)', value)
    if value.startswith('TX86Operand.MemOp(TX86MemoryOperand.Create('):
        value = 'M(' + value[len('TX86Operand.MemOp(TX86MemoryOperand.Create('):-2] + ')'
    return value


def outputs(folder: Path) -> dict[Path, bytes]:
    groups = positive_cases()
    statements = [text for rows in groups.values() for text, _ in rows]
    codes = iter(assemble(statements, folder, 'dq_convert'))
    metadata = [
        f"  DqConvertNames: array[0..{len(SPECS)-1}] of string = ({', '.join(repr(s[0]) for s in SPECS)});",
        f"  DqConvertMnemonicIds: array[0..{len(SPECS)-1}] of Integer = ({', '.join(str(s[1]) for s in SPECS)});",
        f"  DqConvertFirstForms: array[0..{len(SPECS)-1}] of Integer = ({', '.join(str(s[2]) for s in SPECS)});",
        f"  DqConvertShape: array[0..{len(SPECS)-1}] of Integer = ({', '.join(str({'same':0,'widen':1,'narrow':2}[s[3]]) for s in SPECS)});",
        f"  DqConvertElementBits: array[0..{len(SPECS)-1}] of Integer = ({', '.join(str(s[4]) for s in SPECS)});",
        f"  DqConvertUsesEr: array[0..{len(SPECS)-1}] of Boolean = ({', '.join(str(s[5] == 'er') for s in SPECS)});"
    ]
    golden = []
    for group, rows in groups.items():
        golden.append(f'procedure TEvexDqConvertTests.{group};')
        parts = (len(rows) + 127) // 128
        for i, (text, index) in enumerate(rows):
            if i % 128 == 0:
                golden += [f'  procedure Part{i//128};', '  begin']
            _, name, ops, options = statement(text)
            value = next(codes)
            opts = f"O({options['mask']}, {str(options['zero'])}, {str(options['broadcast'])})"
            rounding = ('erNone', 'erNearest', 'erDown', 'erUp', 'erTruncate')[options['rounding']]
            golden.append(f"    CheckBytes([{', '.join(f'${b:02X}' for b in value)}], Encode({index}, '{name}', [{', '.join(pascal_op(op) for op in ops)}], {opts}, {rounding}, {str(options['sae'])}));")
            if i % 128 == 127 or i == len(rows) - 1:
                golden += ['  end;', '']
        golden += ['begin', *(f'  Part{i};' for i in range(parts)), 'end;', '']
    reference = '.intel_syntax noprefix\n.text\n' + ''.join(f'evex_{FIRST_GOLDEN+i}:\n  {s}\n' for i, s in enumerate(statements))
    invalid = negatives()
    with tempfile.TemporaryDirectory(prefix='nativeasm-dq-conv-neg-') as temp:
        work = Path(temp)
        divergence = [case for case in invalid['cases'] if case['name'].endswith('_zero_without_mask')]
        aliases = assemble([case['asm'].replace('{z}', '') for case in divergence], work, 'dq_convert_zero_alias')
        for case, value in zip(divergence, aliases): case['accepted_aliases'] = {'clang': value.hex()}
        gnu_rounding_aliases = {
            'vcvtqq2pd_256_rounding_vl': '62f1fa19e6ca',
            'vcvtqq2ps_256_rounding_vl': '62f1f8195bca',
            'vcvtuqq2pd_256_rounding_vl': '62f1fa197aca',
            'vcvtuqq2ps_256_rounding_vl': '62f1fb197aca',
            'vcvtpd2qq_256_rounding_vl': '62f1f9197bca',
            'vcvtpd2uqq_256_rounding_vl': '62f1f91979ca',
            'vcvtps2qq_256_rounding_vl': '62f179197bca',
            'vcvtps2uqq_256_rounding_vl': '62f1791979ca',
            'vcvttpd2qq_256_sae_vl': '62f1f9197aca',
            'vcvttpd2uqq_256_sae_vl': '62f1f91978ca',
            'vcvttps2qq_256_sae_vl': '62f179197aca',
            'vcvttps2uqq_256_sae_vl': '62f1791978ca'
        }
        by_name = {case['name']: case for case in invalid['cases']}
        for name, value in gnu_rounding_aliases.items(): by_name[name].setdefault('accepted_aliases', {})['as'] = value
    def pas(lines): return ('\r\n'.join(lines).rstrip('\r\n') + '\r\n').encode()
    return {
        ROOT/'Tests/DUnitX/NativeAsm.Tests.EvexDqConvert.Data.inc': pas(metadata),
        ROOT/'Tests/DUnitX/NativeAsm.Tests.EvexDqConvert.Golden.inc': pas(golden),
        ROOT/'Tests/References/evex_dq_convert_reference.s': reference.encode('ascii'),
        ROOT/'Tests/References/evex_dq_convert_invalid.json': (json.dumps(invalid, indent=2)+'\n').encode()
    }


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument('--check', action='store_true')
    args = parser.parse_args()
    with tempfile.TemporaryDirectory(prefix='nativeasm-dq-convert-') as temp:
        result = outputs(Path(temp))
        for path, data in result.items():
            if args.check:
                require(path.exists() and path.read_bytes() == data, 'Stale DQ conversion artifact: ' + str(path))
            else:
                path.write_bytes(data)
    print(f'DQ convert tests: {len(SPECS)} mnemonics, {sum(map(len, positive_cases().values()))} positive references, {len(negatives()["cases"])} external negatives; ' + ('reproducible' if args.check else 'generated'))
    return 0


if __name__ == '__main__':
    raise SystemExit(main())
