from __future__ import annotations

import argparse
import hashlib
import json
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
SOURCE = ROOT / 'Tools' / 'evex_db.json'
OUTPUT = ROOT / 'Source' / 'NativeAsm.Evex.Db.Generated.pas'
MAPS = {'0F': 'dbom1', '0F38': 'dbom2', '0F3A': 'dbom3'}
PREFIXES = {'none': 'mpNone', '66': 'mp66', 'F2': 'mpF2', 'F3': 'mpF3'}
EXTENSIONS = {'AVX512F': 'eeAVX512F'}
VECTOR_NAMES = {128: 'xmm', 256: 'ymm', 512: 'zmm'}
LAYOUTS = {'rvm': 'eolRvm', 'gather': 'eolGather', 'scatter': 'eolScatter', 'rm': 'eolRm', 'move': 'eolRm'}
TUPLES = {'full': 'etkFull', 'half': 'etkHalf'}


def parse_source(data: bytes) -> tuple[list[dict], list[dict]]:
    source = json.loads(data.decode('utf-8'))
    if not isinstance(source, dict) or set(source) != {'version', 'instructions', 'form_groups'}:
        raise ValueError('Unsupported EVEX database schema')
    if type(source['version']) is not int or source['version'] != 5:
        raise ValueError('Unsupported EVEX database version')
    instructions = source['instructions']
    if not isinstance(instructions, list) or not instructions:
        raise ValueError('EVEX database must contain instructions')
    seen = set()
    for instruction in instructions:
        if not isinstance(instruction, dict):
            raise ValueError('Unexpected EVEX instruction entry')
        layout = instruction.get('layout')
        if not isinstance(layout, str) or layout not in LAYOUTS:
            raise ValueError('Unsupported EVEX operand layout')
        fields = {'mnemonic', 'extension', 'opcode', 'map', 'pp', 'w', 'layout'}
        fields |= {'broadcast_bits', 'embedded_rounding', 'tuple', 'sae'} if layout in ('rvm', 'rm') else {'store_opcode', 'element_bits', 'tuple'} if layout == 'move' else {'element_bits', 'index_bits'}
        if set(instruction) != fields:
            raise ValueError('Unexpected EVEX instruction fields')
        name = instruction['mnemonic']
        if not isinstance(name, str) or not name.isascii() or not name.islower() or not name.isalnum() or not name[0].isalpha() or name in seen:
            raise ValueError(f'Invalid or duplicate EVEX mnemonic: {name!r}')
        seen.add(name)
        for key, allowed in [('extension', EXTENSIONS), ('map', MAPS), ('pp', PREFIXES)]:
            if not isinstance(instruction[key], str) or instruction[key] not in allowed:
                raise ValueError(f'Unsupported EVEX {key} for {name}')
        if type(instruction['w']) is not int or instruction['w'] not in (0, 1):
            raise ValueError(f'Invalid EVEX.W for {name}')
        if layout in ('rvm', 'rm'):
            if type(instruction['broadcast_bits']) is not int or instruction['broadcast_bits'] not in (32, 64):
                raise ValueError(f'Invalid EVEX broadcast width for {name}')
            if type(instruction['embedded_rounding']) is not bool:
                raise ValueError(f'Invalid embedded rounding capability for {name}')
            if type(instruction['sae']) is not bool or (instruction['sae'] and instruction['embedded_rounding']):
                raise ValueError(f'Invalid standalone SAE capability for {name}')
            if not isinstance(instruction['tuple'], str) or instruction['tuple'] not in TUPLES:
                raise ValueError(f'Invalid EVEX tuple kind for {name}')
            if (layout == 'rvm') != (instruction['tuple'] == 'full'):
                raise ValueError(f'Unsupported EVEX layout/tuple combination for {name}')
            if layout == 'rm' and (instruction['broadcast_bits'] != 32 or instruction['embedded_rounding'] or instruction['w'] != 0 or instruction['map'] != '0F'):
                raise ValueError(f'Unsupported EVEX half-vector conversion for {name}')
        elif layout == 'move':
            if instruction['tuple'] != 'fullmem' or instruction['map'] != '0F':
                raise ValueError(f'Unsupported EVEX move tuple/map for {name}')
            if type(instruction['element_bits']) is not int or instruction['element_bits'] != 32 << instruction['w']:
                raise ValueError(f'EVEX move element width does not match W for {name}')
            store = instruction['store_opcode']
            if not isinstance(store, str) or len(store) != 2 or any(c not in '0123456789ABCDEF' for c in store):
                raise ValueError(f'Invalid EVEX store opcode for {name}')
        else:
            for key in ['element_bits', 'index_bits']:
                if type(instruction[key]) is not int or instruction[key] not in (32, 64):
                    raise ValueError(f'Invalid EVEX VSIB {key} for {name}')
            if instruction['map'] != '0F38' or instruction['pp'] != '66':
                raise ValueError(f'Invalid EVEX gather/scatter prefix for {name}')
            if instruction['w'] != int(instruction['element_bits'] == 64):
                raise ValueError(f'EVEX gather/scatter W does not match element width for {name}')
        opcode = instruction['opcode']
        if not isinstance(opcode, str) or len(opcode) != 2 or any(c not in '0123456789ABCDEF' for c in opcode):
            raise ValueError(f'Invalid EVEX opcode for {name}')
        if layout in ('gather', 'scatter'):
            op = int(opcode, 16)
            base = 0x90 if layout == 'gather' else 0xA0
            if op not in range(base, base + 4) or (op & 1) != int(instruction['index_bits'] == 64):
                raise ValueError(f'EVEX gather/scatter opcode does not match layout/index width for {name}')
        if layout == 'move':
            pair = (opcode, instruction['store_opcode'])
            floating = pair in [('10', '11'), ('28', '29')] and (instruction['pp'], instruction['w']) in [('none', 0), ('66', 1)]
            integer = pair == ('6F', '7F') and instruction['pp'] in ('66', 'F3')
            if not (floating or integer):
                raise ValueError(f'Unsupported EVEX move opcode/prefix combination for {name}')
        if layout == 'rm':
            allowed = {('5A', 'none', True), ('E6', 'F3', False)}
            if (opcode, instruction['pp'], instruction['sae']) not in allowed:
                raise ValueError(f'Unsupported EVEX half-vector opcode/control combination for {name}')
        if layout == 'rvm' and instruction['sae']:
            if instruction['map'] != '0F' or opcode not in ('5D', '5F') or (instruction['pp'], instruction['w'], instruction['broadcast_bits']) not in [('none', 0, 32), ('66', 1, 64)]:
                raise ValueError(f'Unsupported EVEX packed SAE opcode/control combination for {name}')
    if len(instructions) > 255:
        raise ValueError('EVEX mnemonic index range exceeded')
    groups = source['form_groups']
    if not isinstance(groups, list) or not groups or len(groups) * 3 > 65535:
        raise ValueError('Invalid EVEX form group count')
    seen_groups = set()
    for group in groups:
        if not isinstance(group, dict) or set(group) != {'mnemonic', 'vector_bits'}:
            raise ValueError('Unexpected EVEX form group fields')
        name, bits = group['mnemonic'], group['vector_bits']
        if not isinstance(name, str) or name not in seen:
            raise ValueError('EVEX form group references an unknown mnemonic')
        if type(bits) is not int or bits not in VECTOR_NAMES:
            raise ValueError(f'Unsupported EVEX vector width for {name}')
        if (name, bits) in seen_groups:
            raise ValueError(f'Duplicate EVEX form group for {name}/{bits}')
        seen_groups.add((name, bits))
    if {name for name, _ in seen_groups} != seen:
        raise ValueError('EVEX instruction has no form group')
    return instructions, groups


def generate(data: bytes) -> str:
    instructions, groups = parse_source(data)
    names = {item['mnemonic']: index for index, item in enumerate(instructions)}
    form_lines = []
    signature_lines = []
    indices = [[] for _ in instructions]
    for group in groups:
        index = names[group['mnemonic']]
        instruction = instructions[index]
        vector_bits = group['vector_bits']
        vector = VECTOR_NAMES[vector_bits]
        prefix = f"MnemonicIndex: {index}; Extension: {EXTENSIONS[instruction['extension']]}; OpcodeMap: {MAPS[instruction['map']]}; MandatoryPrefix: {PREFIXES[instruction['pp']]}; W: dbw{instruction['w']}; VectorLength: dbvl{vector_bits}; Opcode: ${instruction['opcode']}"
        name = instruction['mnemonic']
        layout = instruction['layout']
        if layout in ('rvm', 'rm'):
            bits = instruction['broadcast_bits']
            memory_bits = vector_bits if instruction['tuple'] == 'full' else vector_bits // 2
            rm_register_bits = max(128, memory_bits)
            variants = [('ermRegister', 'xmsUnspecified', 0, VECTOR_NAMES[rm_register_bits]), ('ermMemory', f'xms{memory_bits}', memory_bits // 8, f'm{memory_bits}'), ('ermBroadcast', f'xms{bits}', bits // 8, f'm{bits}bcst')]
            tuple_kind = TUPLES[instruction['tuple']]
            register_bits, index_length, index_size = vector_bits, 'dbvlNone', 'xmsUnspecified'
        elif layout == 'move':
            variants = [('ermRegister', 'xmsUnspecified', 0, vector), ('ermMemory', f'xms{vector_bits}', vector_bits // 8, f'm{vector_bits}'), ('ermMemory', f'xms{vector_bits}', vector_bits // 8, f'm{vector_bits}')]
            register_bits, rm_register_bits = vector_bits, vector_bits
            index_length, index_size, tuple_kind = 'dbvlNone', 'xmsUnspecified', 'etkFullMem'
        else:
            bits, index_bits = instruction['element_bits'], instruction['index_bits']
            lane_bits = max(bits, index_bits)
            register_bits = max(128, vector_bits * bits // lane_bits)
            index_vector_bits = max(128, vector_bits * index_bits // lane_bits)
            index_length, index_size = f'dbvl{index_vector_bits}', f'xms{index_bits}'
            argument = f'vm{index_bits}{VECTOR_NAMES[index_vector_bits][0]}'
            variants = [('ermVsib', f'xms{bits}', bits // 8, argument)]
            rm_register_bits, tuple_kind = None, 'etkTuple1Scalar'
        for variant_index, (kind, size, scale, argument) in enumerate(variants):
            store = layout == 'move' and variant_index == 2
            form_layout = 'eolMr' if store else LAYOUTS[layout]
            form_prefix = prefix.rsplit('Opcode: $', 1)[0] + 'Opcode: $' + instruction['store_opcode'] if store else prefix
            requires_vl = str(vector_bits != 512)
            rounding = str(layout == 'rvm' and instruction['embedded_rounding'] and vector_bits == 512 and kind == 'ermRegister')
            sae = str(layout in ('rvm', 'rm') and instruction['sae'] and vector_bits == 512 and kind == 'ermRegister')
            rm_length = f'dbvl{rm_register_bits}' if rm_register_bits and not store else 'dbvlNone'
            indices[index].append(len(form_lines))
            form_lines.append(f"    ({form_prefix}; RmKind: {kind}; RmSize: {size}; TupleScale: {scale}; RequiresVL: {requires_vl}; SupportsEmbeddedRounding: {rounding}; Layout: {form_layout}; RegisterLength: dbvl{register_bits}; VsibIndexLength: {index_length}; VsibIndexSize: {index_size}; RmRegisterLength: {rm_length}; SupportsSae: {sae}; TupleKind: {tuple_kind})")
            register = VECTOR_NAMES[register_bits]
            operands = f'{vector}, {vector}, {argument}' if layout == 'rvm' else f'{register}, {argument}' if layout in ('gather', 'rm', 'move') and not store else f'{argument}, {register}'
            signature_lines.append(f"    '{name} {operands}'")
    starts, flat_indices = [], []
    for values in indices:
        starts.append(len(flat_indices))
        flat_indices.extend(values)
    source_sha = hashlib.sha256(data).hexdigest()
    result = [
        'unit NativeAsm.Evex.Db.Generated;',
        '',
        '{$ALIGN ON}',
        '{$MINENUMSIZE 4}',
        '',
        'interface',
        '',
        'uses',
        '  NativeAsm.Evex.Db,',
        '  NativeAsm.InstructionDB,',
        '  NativeAsm.X86.Model;',
        '',
        'const',
        f"  CEvexDbSourceSha256 = '{source_sha}';",
        f'  CEvexMnemonicCount = {len(instructions)};',
        f'  CEvexFormCount = {len(form_lines)};',
        f'  CEvexMnemonicNames: array[0..{len(instructions) - 1}] of string = (',
        ',\r\n'.join(f"    '{item['mnemonic']}'" for item in instructions),
        '  );',
        f'  CEvexMnemonicLookupOrder: array[0..{len(instructions) - 1}] of Word = (',
        '    ' + ', '.join(str(i) for i in sorted(range(len(instructions)), key=lambda i: instructions[i]['mnemonic'])),
        '  );',
        f'  CEvexMnemonicFormStart: array[0..{len(instructions) - 1}] of Word = (',
        '    ' + ', '.join(str(i) for i in starts),
        '  );',
        f'  CEvexMnemonicFormCount: array[0..{len(instructions) - 1}] of Byte = (',
        '    ' + ', '.join(str(len(values)) for values in indices),
        '  );',
        f'  CEvexMnemonicFormIndices: array[0..{len(flat_indices) - 1}] of Word = (',
        '    ' + ', '.join(str(i) for i in flat_indices),
        '  );',
        f'  CEvexForms: array[0..{len(form_lines) - 1}] of TEvexDbForm = (',
        ',\r\n'.join(form_lines),
        '  );',
        f'  CEvexFormSignatures: array[0..{len(signature_lines) - 1}] of string = (',
        ',\r\n'.join(signature_lines),
        '  );',
        '',
        'implementation',
        '',
        'end.',
        ''
    ]
    return '\r\n'.join(result)


def main() -> None:
    parser = argparse.ArgumentParser()
    parser.add_argument('--check', action='store_true')
    args = parser.parse_args()
    target = generate(SOURCE.read_bytes()).encode('utf-8')
    if args.check:
        if not OUTPUT.exists() or OUTPUT.read_bytes() != target:
            raise SystemExit('Generated EVEX database differs from input')
        print('EVEX generated database is reproducible')
    else:
        OUTPUT.write_bytes(target)
        print(f'Wrote {OUTPUT.name}')


if __name__ == '__main__':
    main()
