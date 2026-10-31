from __future__ import annotations

import argparse
import json
import re
import tempfile
from pathlib import Path

from encoding_reference import assemble, pascal_operand, require, statement
import generate_evex_db

ROOT = Path(__file__).resolve().parents[1]
NAMES = tuple('vpandd vpandq vpandnd vpandnq vpord vporq vpminsd vpminsq vpminud vpminuq vpmaxsd vpmaxsq vpmaxud vpmaxuq vpsllvd vpsllvq vpsrlvd vpsrlvq vpsravd vpsravq vprolvd vprolvq vprorvd vprorvq vpmulld vpmuldq vpmuludq'.split())
GROUPS = ('FamilyAllForms', 'FamilyRegisterBanks', 'FamilyMasks', 'FamilyTupleBoundaries', 'FamilyAddresses', 'FamilyAliases')
LEFT32 = (0, 0xFFFFFFFF, 0x80000000, 0x7FFFFFFF, 0xAAAAAAAA, 0x55555555, 0x01234567, 0xFEDCBA98, 0x00010000, 0xFFFF0000, 0x80000001, 0x7FFFFFFE, 1, 0xFFFFFFFE, 0x80000000, 0xFFFFFFFF)
RIGHT32 = (0, 1, 31, 32, 33, 63, 64, 65, 127, 128, 0xFFFFFFFF, 0x80000000, 0x7FFFFFFF, 0xFFFF0001, 0x55555555, 0xAAAAAAAA)
LEFT64 = (0, 0xFFFFFFFFFFFFFFFF, 0x8000000000000000, 0x7FFFFFFFFFFFFFFF, 0xAAAAAAAAAAAAAAAA, 0x5555555555555555, 0x0123456789ABCDEF, 0xFEDCBA9876543210, 0x00000000FFFFFFFF, 0xFFFFFFFF00000000, 0x1234567880000000, 0x9ABCDEF07FFFFFFF, 1, 0xFFFFFFFFFFFFFFFE, 0x8000000080000001, 0xFFFFFFFFFFFFFFFF)
RIGHT64 = (0, 1, 63, 64, 65, 31, 32, 33, 127, 128, 0x100000000, 0x8000000000000000, 0x7FFFFFFFFFFFFFFF, 0xFFFFFFFF80000000, 0x0000000080000001, 0x12345678FFFFFFFF)


def family_size(name: str) -> int:
    require(name in NAMES, 'Unreviewed integer family: ' + name)
    return 4 if name.endswith('d') and name != 'vpmuludq' else 8


def family_inputs(size: int, rotation: int = 0) -> tuple[list[int], list[int]]:
    left, right = (LEFT32, RIGHT32) if size == 4 else (LEFT64, RIGHT64)
    return ([left[(i + rotation) % 16] for i in range(64 // size)], [right[(i + rotation) % 16] for i in range(64 // size)])


def family_expected(name: str, a: int, b: int) -> int:
    bits = family_size(name) * 8
    mask = (1 << bits) - 1
    signed = lambda v, n: v - (1 << n) if v & (1 << (n - 1)) else v
    if name.startswith('vpandn'):
        value = ~a & b
    elif name.startswith('vpand'):
        value = a & b
    elif name.startswith('vpor'):
        value = a | b
    elif name.startswith(('vpmin', 'vpmax')):
        x, y = (signed(a, bits), signed(b, bits)) if name[5] == 's' else (a, b)
        value = min(x, y) if name.startswith('vpmin') else max(x, y)
    elif name.startswith('vpsllv'):
        value = a << b if b < bits else 0
    elif name.startswith('vpsrlv'):
        value = a >> b if b < bits else 0
    elif name.startswith('vpsrav'):
        value = signed(a, bits) >> min(b, bits)
    elif name.startswith(('vprolv', 'vprorv')):
        count = b % bits
        value = ((a << count) | (a >> ((bits - count) % bits))) if name.startswith('vprolv') else ((a >> count) | (a << ((bits - count) % bits)))
    elif name == 'vpmulld':
        value = a * b
    elif name == 'vpmuldq':
        value = signed(a & 0xFFFFFFFF, 32) * signed(b & 0xFFFFFFFF, 32)
    elif name == 'vpmuludq':
        value = (a & 0xFFFFFFFF) * (b & 0xFFFFFFFF)
    else:
        raise ValueError(name)
    return value & mask


def reviewed() -> list[dict]:
    instructions, groups = generate_evex_db.parse_source(generate_evex_db.SOURCE.read_bytes())
    selected = instructions[44:71]
    require(tuple(i['mnemonic'] for i in selected) == NAMES, 'Existing ZMM2 mnemonic IDs changed')
    for item in selected:
        require(item['layout'] == 'rvm' and item['tuple'] == 'full' and item['extension'] == 'AVX512F' and item['pp'] == '66', 'Unreviewed family mechanism')
        require(not item['sae'] and not item['embedded_rounding'], 'Integer family cannot enable SAE/ER')
        require(item['broadcast_bits'] == family_size(item['mnemonic']) * 8 == 32 << item['w'], 'Integer element/W/broadcast metadata differs')
        require([g['vector_bits'] for g in groups if g['mnemonic'] == item['mnemonic']] == [128, 256, 512], 'Incomplete integer family widths')
    return instructions[40:71]


def positive_cases(names: tuple[str, ...] = NAMES, first_form: int = 300, size_fn=family_size) -> dict[str, list[tuple[str, int]]]:
    result = {group: [] for group in GROUPS}
    for n, name in enumerate(names):
        size = size_fn(name)
        for wi, (bits, vector, mem) in enumerate(((128, 'xmm', 'xmmword'), (256, 'ymm', 'ymmword'), (512, 'zmm', 'zmmword'))):
            def add(group: str, kind: int = 0, mask: int = 1, zero: bool = False, ids: tuple[int, int, int] = (17, 18, 31), address: str = 'r13+r12*4+64', addr32: bool = False) -> None:
                target = f'{vector}{ids[0]}' + (f'{{k{mask}}}' if mask else '') + ('{z}' if zero else '')
                rm = f'{vector}{ids[2]}' if kind == 0 else f'{mem} ptr [{address}]' if kind == 1 else f'{"dword" if size == 4 else "qword"} ptr [{address}]{{1to{bits // (size * 8)}}}'
                prefix = 'addr32 ' if addr32 else ''
                result[group].append((f'{prefix}{{evex}} {name} {target}, {vector}{ids[1]}, {rm}', first_form + n * 9 + wi * 3 + kind))
            for kind in range(3):
                for mask, zero in ((0, False), (1, False), (7, True)):
                    add('FamilyAllForms', kind, mask, zero)
            for idx in (range(32) if bits == 512 else (0, 7, 8, 15, 16, 23, 24, 31)):
                add('FamilyRegisterBanks', ids=(idx, (idx + 11) % 32, (idx * 7 + 3) % 32))
            for kind in range(3):
                for mask in range(1, 8):
                    for zero in (False, True):
                        add('FamilyMasks', kind, mask, zero)
            for kind in (1, 2):
                scale = bits // 8 if kind == 1 else size
                for disp in (-128 * scale, 127 * scale, -129 * scale, 128 * scale, scale + 1, -scale - 1, 0):
                    address = 'r13' + (f'+{disp}' if disp >= 0 else str(disp))
                    add('FamilyTupleBoundaries', kind, 3, True, address=address)
            for ids in ((0, 0, 0), (31, 31, 31), (17, 17, 2), (17, 2, 17), (2, 17, 17)):
                add('FamilyAliases', ids=ids)
        for address, addr32 in (('rip+64', False), ('rip-128', False), ('r12*4+64', False), ('64', False), ('2147483647', False), ('-2147483648', False), ('4294967295', True), ('r13d+r12d*8+508', False), ('r12d*4+64', False), ('rsp', False), ('rbp', False), ('r8+r9*2-123', False)):
            add('FamilyAddresses', 1, 7, False, address=address, addr32=addr32)
    return result


def negatives(names: tuple[str, ...] = NAMES, size_fn=family_size) -> dict:
    result = []
    for name in names:
        size = size_fn(name)
        for bits, v, other, mem in ((128, 'xmm', 'ymm', 'xmmword'), (256, 'ymm', 'zmm', 'ymmword'), (512, 'zmm', 'xmm', 'zmmword')):
            prefix = f'{{evex}} {name} '
            normal = f'{v}1{{k1}}, {v}2'
            invalid = {
                'too_few': f'{v}1{{k1}}, {v}2',
                'too_many': f'{normal}, {v}3, {v}4',
                'mixed_width': f'{normal}, {other}3',
                'gpr_source': f'{normal}, rax',
                'mask_source': f'{normal}, k2',
                'immediate_source': f'{normal}, 1',
                'memory_destination': f'{mem} ptr [rax]{{k1}}, {v}2, {v}3',
                'wrong_memory_width': f'{normal}, word ptr [rax]',
                'wrong_broadcast_count': f'{normal}, {"dword" if size == 4 else "qword"} ptr [rax]{{1to3}}',
                'mask_out_of_range': f'{v}1{{k8}}, {v}2, {v}3',
                'sae': f'{normal}, {v}3, {{sae}}',
                'rounding': f'{normal}, {v}3, {{rn-sae}}'
            }
            result.extend({'name': f'{name}_{bits}_{key}', 'asm': prefix + value} for key, value in invalid.items())
    return {'version': 1, 'cases': result}


def pascal_op(token: str) -> str:
    value = pascal_operand(token)
    value = re.sub(r'TX86Operand.RegOp\(TX86RegisterRef.Vec\((\d+), (xrw\d+)\)\)', r'V(\1, \2)', value)
    if value.startswith('TX86Operand.MemOp(TX86MemoryOperand.Create('):
        value = 'M(' + value[len('TX86Operand.MemOp(TX86MemoryOperand.Create('):-2] + ')'
    return value


def outputs(folder: Path) -> dict[Path, bytes]:
    data = reviewed()
    cases = positive_cases()
    statements = [asm for group in cases.values() for asm, _ in group]
    encoded = iter(assemble(statements, folder, 'integer_families'))
    metadata = [f"  Names: array[0..{len(data)-1}] of string = ({', '.join(repr(i['mnemonic']) for i in data)});",
                f"  ElementBits: array[0..{len(data)-1}] of Integer = ({', '.join(str(i['broadcast_bits']) for i in data)});",
                f"  Opcodes: array[0..{len(data)-1}] of Byte = ({', '.join('$'+i['opcode'] for i in data)});",
                f"  OpcodeMaps: array[0..{len(data)-1}] of TDbOpcodeMapEx = ({', '.join(generate_evex_db.MAPS[i['map']] for i in data)});"]
    golden = []
    for group, rows in cases.items():
        golden.append(f'procedure TEvexIntegerTests.{group};')
        parts = (len(rows) + 127) // 128
        for row_index, (asm, index) in enumerate(rows):
            if row_index % 128 == 0:
                golden.extend([f'  procedure Part{row_index // 128};', '  begin'])
            _, name, operands, options = statement(asm)
            value = next(encoded)
            hexes = ', '.join(f'${v:02X}' for v in value)
            ops = ', '.join(pascal_op(v) for v in operands)
            opts = f"O({options['mask']}, {str(options['zero'])}, {str(options['broadcast'])})"
            golden.append(f"    CheckBytes([{hexes}], Encode({index}, '{name}', [{ops}], {opts}));")
            if row_index % 128 == 127 or row_index == len(rows) - 1:
                golden.extend(['  end;', ''])
        golden.append('begin')
        golden.extend(f'  Part{i};' for i in range(parts))
        golden.extend(['end;', ''])
    oracle = ['procedure TEvexRuntimeTests.IntegerFamilyScalarOracleContract;',
              '  procedure Check(const Name: string; A, B, Expected: UInt64);',
              '  var', '    Left, Right, Output: TEvexRuntimeVector;', '    Actual: UInt64;', '    Size, I: Integer;', '  begin',
              '    Left := Default(TEvexRuntimeVector);', '    Right := Default(TEvexRuntimeVector);', '    FillChar(Output, SizeOf(Output), $CC);',
              '    Left.QWords[1] := A;', '    Right.QWords[2] := B;', '    Size := ElementBytes(Name);',
              '    IntegerFamilyElementExpected(Name, Output, Left, Right, 8, 16, Size);',
              '    if Size = 4 then Actual := Output.DWords[2] else Actual := Output.QWords[1];',
              "    Assert.AreEqual(Expected, Actual, Name + ' independent scalar oracle');",
              '    for I := 0 to 63 do', '      if (I < 8) or (I >= 8 + Size) then Assert.AreEqual(Integer($CC), Integer(Output.Bytes[I]));',
              '  end;', 'begin']
    for name in NAMES:
        left, right = (LEFT32, RIGHT32) if family_size(name) == 4 else (LEFT64, RIGHT64)
        for a, b in zip(left, right):
            oracle.append(f"  Check('{name}', UInt64(${a:016X}), UInt64(${b:016X}), UInt64(${family_expected(name,a,b):016X}));")
    oracle.extend(['end;', ''])
    reference = '.intel_syntax noprefix\n.text\n' + ''.join(f'evex_{1470+i}:\n  {asm}\n' for i, asm in enumerate(statements))
    paths = {
        ROOT/'Tests/DUnitX/NativeAsm.Tests.EvexInteger.Data.inc': '\r\n'.join(metadata)+'\r\n',
        ROOT/'Tests/DUnitX/NativeAsm.Tests.EvexInteger.Families.inc': '\r\n'.join(golden),
        ROOT/'Tests/DUnitX/NativeAsm.Tests.EvexInteger.Oracle.inc': '\r\n'.join(oracle),
        ROOT/'Tests/References/evex_integer_families_reference.s': reference,
        ROOT/'Tests/References/evex_integer_families_invalid.json': json.dumps(negatives(), indent=2)+'\n'
    }
    print(f'Integer family matrix: {len(NAMES)} mnemonics / {len(statements)} Golden sequences / {len(negatives()["cases"])} assembler negatives / {len(NAMES)*16} scalar oracle cases')
    return {path: text.encode('utf-8') for path, text in paths.items()}


def main() -> None:
    parser = argparse.ArgumentParser()
    parser.add_argument('--check', action='store_true')
    args = parser.parse_args()
    with tempfile.TemporaryDirectory(prefix='nativeasm-integer-families-') as tmp:
        for path, content in outputs(Path(tmp)).items():
            if args.check:
                require(path.is_file() and path.read_bytes() == content, 'Generated family test differs: ' + path.name)
            else:
                path.write_bytes(content)
    print('Integer family tests are reproducible' if args.check else 'Wrote integer family test data')


if __name__ == '__main__':
    main()
