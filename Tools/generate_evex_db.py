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
EXTENSIONS = {'AVX512F': 'eeAVX512F', 'AVX512DQ': 'eeAVX512DQ', 'AVX512BW': 'eeAVX512BW', 'AVX512VBMI': 'eeAVX512VBMI', 'AVX512VBMI2': 'eeAVX512VBMI2'}
VECTOR_NAMES = {128: 'xmm', 256: 'ymm', 512: 'zmm'}
LAYOUTS = {'rvm': 'eolRvm', 'gather': 'eolGather', 'scatter': 'eolScatter', 'rm': 'eolRm', 'convert': 'eolRm', 'move': 'eolRm', 'rmi': 'eolRmi', 'rvmi': 'eolRvmi', 'vmi': 'eolVmi', 'kvm': 'eolKvm', 'kvmi': 'eolKvmi', 'insert': 'eolRvmi', 'extract': 'eolMri', 'mask_extract': 'eolKrm', 'mask_expand': 'eolM2v', 'scalar_broadcast': 'eolRm', 'packed_abs': 'eolRm', 'compress': 'eolRm', 'expand': 'eolRm'}
TUPLES = {'full': 'etkFull', 'half': 'etkHalf', 'tuple4': 'etkTuple4', 'tuple2': 'etkTuple2', 'tuple8': 'etkTuple8'}
VECTOR_LAYOUTS = ('rvm', 'rm', 'convert', 'rmi', 'rvmi', 'vmi', 'kvm', 'kvmi', 'packed_abs')
BW_ENCODINGS = {
    'vpaddb': ('0F', 'FC'),
    'vpaddw': ('0F', 'FD'),
    'vpsubb': ('0F', 'F8'),
    'vpsubw': ('0F', 'F9'),
    'vpaddsb': ('0F', 'EC'),
    'vpaddsw': ('0F', 'ED'),
    'vpaddusb': ('0F', 'DC'),
    'vpaddusw': ('0F', 'DD'),
    'vpsubsb': ('0F', 'E8'),
    'vpsubsw': ('0F', 'E9'),
    'vpsubusb': ('0F', 'D8'),
    'vpsubusw': ('0F', 'D9'),
    'vpavgb': ('0F', 'E0'),
    'vpavgw': ('0F', 'E3'),
    'vpminsb': ('0F38', '38'),
    'vpminsw': ('0F', 'EA'),
    'vpminub': ('0F', 'DA'),
    'vpminuw': ('0F38', '3A'),
    'vpmaxsb': ('0F38', '3C'),
    'vpmaxsw': ('0F', 'EE'),
    'vpmaxub': ('0F', 'DE'),
    'vpmaxuw': ('0F38', '3E'),
    'vpmullw': ('0F', 'D5'),
    'vpmulhw': ('0F', 'E5'),
    'vpmulhuw': ('0F', 'E4'),
    'vpmulhrsw': ('0F38', '0B'),
    'vpmaddwd': ('0F', 'F5'),
    'vpmaddubsw': ('0F38', '04'),
    'vpacksswb': ('0F', '63'),
    'vpackuswb': ('0F', '67'),
    'vpackssdw': ('0F', '6B'),
    'vpackusdw': ('0F38', '2B'),
    'vpunpcklbw': ('0F', '60'),
    'vpunpcklwd': ('0F', '61'),
    'vpunpckhbw': ('0F', '68'),
    'vpunpckhwd': ('0F', '69'),
    'vpshufb': ('0F38', '00'),
}

BW_IMMEDIATE_SHUFFLES = {
    'vpshufhw': ('rmi', '0F', '70', 'F3', 0),
    'vpshuflw': ('rmi', '0F', '70', 'F2', 0),
    'vpalignr': ('rvmi', '0F3A', '0F', '66', 0),
}

BW_WORD_SHIFTS = {
    'vpsllw': ('vmi', '0F', '71', 0, 6),
    'vpsrlw': ('vmi', '0F', '71', 0, 2),
    'vpsraw': ('vmi', '0F', '71', 0, 4),
    'vpsllvw': ('rvm', '0F38', '12', 1, None),
    'vpsrlvw': ('rvm', '0F38', '10', 1, None),
    'vpsravw': ('rvm', '0F38', '11', 1, None),
}

BW_K_ENCODINGS = {
    'vpcmpeqb': ('kvm', '0F', '74', 0),
    'vpcmpeqw': ('kvm', '0F', '75', 0),
    'vpcmpgtb': ('kvm', '0F', '64', 0),
    'vpcmpgtw': ('kvm', '0F', '65', 0),
    'vpcmpb': ('kvmi', '0F3A', '3F', 0),
    'vpcmpub': ('kvmi', '0F3A', '3E', 0),
    'vpcmpw': ('kvmi', '0F3A', '3F', 1),
    'vpcmpuw': ('kvmi', '0F3A', '3E', 1),
    'vptestmb': ('kvm', '0F38', '26', 0),
    'vptestmw': ('kvm', '0F38', '26', 1),
    'vptestnmb': ('kvm', '0F38', '26', 0),
    'vptestnmw': ('kvm', '0F38', '26', 1),
}


BW_MASK_CONVERSIONS = {
    'vpmovb2m': ('mask_extract', '29', 0),
    'vpmovw2m': ('mask_extract', '29', 1),
    'vpmovm2b': ('mask_expand', '28', 0),
    'vpmovm2w': ('mask_expand', '28', 1),
}

VBMI_PERMUTES = {'vpermb': '8D', 'vpermi2b': '75', 'vpermt2b': '7D'}
VBMI2_SHIFT = {
    **{f'vpshld{suffix}': ('rvmi', '70' if suffix == 'w' else '71', w, bcst) for suffix,w,bcst in [('w',1,0),('d',0,32),('q',1,64)]},
    **{f'vpshrd{suffix}': ('rvmi', '72' if suffix == 'w' else '73', w, bcst) for suffix,w,bcst in [('w',1,0),('d',0,32),('q',1,64)]},
    **{f'vpshldv{suffix}': ('rvm', '70' if suffix == 'w' else '71', w, bcst) for suffix,w,bcst in [('w',1,0),('d',0,32),('q',1,64)]},
    **{f'vpshrdv{suffix}': ('rvm', '72' if suffix == 'w' else '73', w, bcst) for suffix,w,bcst in [('w',1,0),('d',0,32),('q',1,64)]},
}
VBMI2_PACK = {'vpcompressb': ('compress', '63', 0), 'vpcompressw': ('compress', '63', 1), 'vpexpandb': ('expand', '62', 0), 'vpexpandw': ('expand', '62', 1)}

BW_BYTE_MOVES = {'vmovdqu8': 0, 'vmovdqu16': 1}

SCALAR_BROADCAST = {'vpbroadcastb': (8, '78', 0, 'AVX512BW'), 'vpbroadcastw': (16, '79', 0, 'AVX512BW'), 'vpbroadcastd': (32, '58', 0, 'AVX512F'), 'vpbroadcastq': (64, '59', 1, 'AVX512F')}
PACKED_ABS = {'vpabsb': ('1C', 0, 0, 'AVX512BW'), 'vpabsw': ('1D', 0, 0, 'AVX512BW'), 'vpabsd': ('1E', 0, 32, 'AVX512F'), 'vpabsq': ('1F', 1, 64, 'AVX512F')}


def encoding_fields(layout: str) -> set[str]:
    fields = {'opcode', 'map', 'pp', 'w', 'layout'}
    if layout in VECTOR_LAYOUTS:
        result = fields | {'broadcast_bits', 'embedded_rounding', 'tuple', 'sae'}
        if layout == 'convert': result.add('shape')
        if layout == 'vmi': result.add('fixed_reg')
        return result
    if layout == 'scalar_broadcast': return fields | {'element_bits'}
    if layout in ('compress', 'expand'): return fields
    if layout in ('mask_extract', 'mask_expand'):
        return fields
    if layout == 'move':
        return fields | {'store_opcode', 'element_bits', 'tuple'}
    if layout in ('insert', 'extract'):
        return fields | {'rm_bits', 'tuple'}
    return fields | {'element_bits', 'index_bits'}


def validate_encoding(item: dict, name: str, layout: str) -> None:
    for key, allowed in [('map', MAPS), ('pp', PREFIXES)]:
        if not isinstance(item[key], str) or item[key] not in allowed:
            raise ValueError(f'Unsupported EVEX {key} for {name}')
    if type(item['w']) is not int or item['w'] not in (0, 1):
        raise ValueError(f'Invalid EVEX.W for {name}')
    opcode = item['opcode']
    if not isinstance(opcode, str) or len(opcode) != 2 or any(c not in '0123456789ABCDEF' for c in opcode):
        raise ValueError(f'Invalid EVEX opcode for {name}')
    if layout in ('compress', 'expand'):
        if item['extension'] != 'AVX512VBMI2' or (layout, opcode, item['w']) != VBMI2_PACK.get(name) or item['map'] != '0F38' or item['pp'] != '66':
            raise ValueError(f'Invalid VBMI2 compress/expand encoding for {name}')
        return
    if layout == 'scalar_broadcast':
        expected = SCALAR_BROADCAST.get(name)
        if not expected or (item['element_bits'], opcode, item['w'], item['extension']) != expected or item['map'] != '0F38' or item['pp'] != '66':
            raise ValueError(f'Invalid scalar broadcast encoding for {name}')
        return
    if layout in VECTOR_LAYOUTS:
        if item.get('extension') == 'AVX512VBMI2':
            expected = VBMI2_SHIFT.get(name)
            if not expected or (layout, opcode, item['w'], item['broadcast_bits']) != expected or item['map'] != ('0F3A' if layout == 'rvmi' else '0F38') or item['pp'] != '66' or item['tuple'] != 'full' or item['embedded_rounding'] or item['sae']:
                raise ValueError(f'Invalid VBMI2 funnel shift encoding for {name}')
            return
        if item.get('extension') == 'AVX512VBMI':
            if layout != 'rvm' or opcode != VBMI_PERMUTES.get(name) or item['map'] != '0F38' or item['pp'] != '66' or item['w'] != 0 or item['broadcast_bits'] != 0 or item['tuple'] != 'full' or item['embedded_rounding'] or item['sae']:
                raise ValueError(f'Invalid VBMI permute encoding for {name}')
            return
        if layout == 'packed_abs':
            if (opcode, item['w'], item['broadcast_bits'], item['extension']) != PACKED_ABS.get(name) or item['map'] != '0F38' or item['pp'] != '66' or item['tuple'] != 'full' or item['sae'] or item['embedded_rounding']:
                raise ValueError(f'Invalid packed absolute encoding for {name}')
            return
        if type(item['broadcast_bits']) is not int or item['broadcast_bits'] not in (0, 32, 64):
            raise ValueError(f'Invalid EVEX broadcast width for {name}')
        if item['broadcast_bits'] == 0 and not (item.get('extension') == 'AVX512BW' and layout in ('rvm', 'rmi', 'rvmi', 'vmi', 'kvm', 'kvmi') and item['tuple'] == 'full' and not item['embedded_rounding'] and not item['sae']):
            raise ValueError(f'Unsupported non-broadcast EVEX family for {name}')
        if item.get('extension') == 'AVX512BW':
            if not ((layout == 'rvm' and (item['map'], item['opcode']) == BW_ENCODINGS.get(name) and item['w'] == 0 and item['pp'] == '66') or ((layout, item['map'], item['opcode'], item['w']) == BW_K_ENCODINGS.get(name) and item['pp'] == ('F3' if name in ('vptestnmb', 'vptestnmw') else '66')) or ((layout, item['map'], item['opcode'], item['w'], item.get('fixed_reg')) == BW_WORD_SHIFTS.get(name) and item['pp'] == '66') or (layout, item['map'], item['opcode'], item['pp'], item['w']) == BW_IMMEDIATE_SHUFFLES.get(name)) or item['tuple'] != 'full' or item['broadcast_bits'] != 0 or item['embedded_rounding'] or item['sae']:
                raise ValueError(f'Invalid AVX512BW full-vector encoding for {name}')
        if type(item['embedded_rounding']) is not bool:
            raise ValueError(f'Invalid embedded rounding capability for {name}')
        if type(item['sae']) is not bool or (item['sae'] and item['embedded_rounding']):
            raise ValueError(f'Invalid standalone SAE capability for {name}')
        if not isinstance(item['tuple'], str) or item['tuple'] not in TUPLES:
            raise ValueError(f'Invalid EVEX tuple kind for {name}')
        if layout in ('rvm', 'rmi', 'rvmi', 'vmi', 'kvm', 'kvmi') and item['tuple'] != 'full':
            raise ValueError(f'Unsupported EVEX layout/tuple combination for {name}')
        if layout == 'rm' and item['tuple'] != 'half':
            raise ValueError(f'Unsupported EVEX layout/tuple combination for {name}')
        if layout == 'convert':
            shape = item['shape']
            if shape not in ('same', 'widen', 'narrow'):
                raise ValueError(f'Invalid EVEX conversion shape for {name}')
            if item['tuple'] != ('half' if shape == 'widen' else 'full'):
                raise ValueError(f'EVEX conversion tuple does not match shape for {name}')
            allowed = {
                ('E6', 'F3', 1, 64, 'same', True, False),
                ('5B', 'none', 1, 64, 'narrow', True, False),
                ('7A', 'F3', 1, 64, 'same', True, False),
                ('7A', 'F2', 1, 64, 'narrow', True, False),
                ('7B', '66', 1, 64, 'same', True, False),
                ('79', '66', 1, 64, 'same', True, False),
                ('7A', '66', 1, 64, 'same', False, True),
                ('78', '66', 1, 64, 'same', False, True),
                ('7B', '66', 0, 32, 'widen', True, False),
                ('79', '66', 0, 32, 'widen', True, False),
                ('7A', '66', 0, 32, 'widen', False, True),
                ('78', '66', 0, 32, 'widen', False, True)
            }
            key = (opcode, item['pp'], item['w'], item['broadcast_bits'], shape, item['embedded_rounding'], item['sae'])
            if item['map'] != '0F' or key not in allowed:
                raise ValueError(f'Unsupported AVX-512DQ packed conversion encoding for {name}')
        if layout in ('rmi', 'rvmi', 'vmi') and (item['embedded_rounding'] or item['sae']):
            raise ValueError(f'Immediate EVEX layout does not support SAE/ER for {name}')
        if layout == 'kvm' and (item['embedded_rounding'] or item['sae']):
            raise ValueError(f'K-destination RVM layout does not support SAE/ER for {name}')
        if layout == 'kvmi':
            if item['embedded_rounding']:
                raise ValueError(f'K-destination immediate layout does not support embedded rounding for {name}')
            if item['sae'] and (item['map'], opcode, item['pp'], item['w'], item['broadcast_bits']) not in [('0F', 'C2', 'none', 0, 32), ('0F', 'C2', '66', 1, 64)]:
                raise ValueError(f'Unsupported K-destination SAE opcode/control combination for {name}')
        if layout == 'vmi' and (type(item['fixed_reg']) is not int or item['fixed_reg'] not in range(8)):
            raise ValueError(f'Invalid fixed ModRM reg field for {name}')
        if layout == 'rm' and (item['broadcast_bits'] != 32 or item['embedded_rounding'] or item['w'] != 0 or item['map'] != '0F'):
            raise ValueError(f'Unsupported EVEX half-vector conversion for {name}')
        if layout == 'rm':
            allowed = {('5A', 'none', True), ('E6', 'F3', False)}
            if (opcode, item['pp'], item['sae']) not in allowed:
                raise ValueError(f'Unsupported EVEX half-vector opcode/control combination for {name}')
        if layout == 'rvm' and item['sae']:
            if item['map'] != '0F' or opcode not in ('5D', '5F') or (item['pp'], item['w'], item['broadcast_bits']) not in [('none', 0, 32), ('66', 1, 64)]:
                raise ValueError(f'Unsupported EVEX packed SAE opcode/control combination for {name}')
        return
    if layout in ('mask_extract', 'mask_expand'):
        if item.get('extension') != 'AVX512BW' or (layout, opcode, item['w']) != BW_MASK_CONVERSIONS.get(name) or item['map'] != '0F38' or item['pp'] != 'F3':
            raise ValueError(f'Unsupported EVEX mask conversion for {name}')
        return
    if layout in ('insert', 'extract'):
        if item['tuple'] not in ('tuple2', 'tuple4', 'tuple8') or item['map'] != '0F3A' or item['pp'] != '66':
            raise ValueError(f'Unsupported EVEX insert/extract tuple encoding for {name}')
        if type(item['rm_bits']) is not int or item['rm_bits'] not in (128, 256):
            raise ValueError(f'Invalid EVEX insert/extract tuple width for {name}')
        expected_tuple = {128: 'tuple2' if item['w'] else 'tuple4', 256: 'tuple4' if item['w'] else 'tuple8'}[item['rm_bits']]
        if item['tuple'] != expected_tuple:
            raise ValueError(f'EVEX insert/extract tuple kind does not match element/tuple width for {name}')
        opcode_value = int(opcode, 16)
        expected = ({128: {0x18, 0x38}, 256: {0x1A, 0x3A}} if layout == 'insert' else {128: {0x19, 0x39}, 256: {0x1B, 0x3B}})[item['rm_bits']]
        if opcode_value not in expected:
            raise ValueError(f'Unsupported EVEX insert/extract opcode for {name}')
        return
    if layout == 'move':
        if item['tuple'] != 'fullmem' or item['map'] != '0F':
            raise ValueError(f'Unsupported EVEX move tuple/map for {name}')
        if type(item['element_bits']) is not int or item['element_bits'] not in (8 << item['w'], 32 << item['w']):
            raise ValueError(f'EVEX move element width does not match W for {name}')
        store = item['store_opcode']
        if not isinstance(store, str) or len(store) != 2 or any(c not in '0123456789ABCDEF' for c in store):
            raise ValueError(f'Invalid EVEX store opcode for {name}')
        pair = (opcode, store)
        floating = pair in [('10', '11'), ('28', '29')] and (item['pp'], item['w']) in [('none', 0), ('66', 1)]
        integer = name not in BW_BYTE_MOVES and pair == ('6F', '7F') and item['pp'] in ('66', 'F3') and item['element_bits'] == 32 << item['w']
        byte_move = name in BW_BYTE_MOVES and item.get('extension') == 'AVX512BW' and item['pp'] == 'F2' and pair == ('6F', '7F') and BW_BYTE_MOVES[name] == item['w'] and item['element_bits'] == 8 << item['w']
        if not (floating or integer or byte_move) or (floating and item['element_bits'] != 32 << item['w']):
            raise ValueError(f'Unsupported EVEX move opcode/prefix combination for {name}')
        return
    for key in ['element_bits', 'index_bits']:
        if type(item[key]) is not int or item[key] not in (32, 64):
            raise ValueError(f'Invalid EVEX VSIB {key} for {name}')
    if item['map'] != '0F38' or item['pp'] != '66':
        raise ValueError(f'Invalid EVEX gather/scatter prefix for {name}')
    if item['w'] != int(item['element_bits'] == 64):
        raise ValueError(f'EVEX gather/scatter W does not match element width for {name}')
    op = int(opcode, 16)
    base = 0x90 if layout == 'gather' else 0xA0
    if op not in range(base, base + 4) or (op & 1) != int(item['index_bits'] == 64):
        raise ValueError(f'EVEX gather/scatter opcode does not match layout/index width for {name}')


def parse_source(data: bytes) -> tuple[list[dict], list[dict]]:
    source = json.loads(data.decode('utf-8'))
    if not isinstance(source, dict) or set(source) != {'version', 'instructions', 'form_groups'}:
        raise ValueError('Unsupported EVEX database schema')
    if type(source['version']) is not int or source['version'] not in (5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16):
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
        if name := instruction.get('mnemonic'):
            if name in VBMI2_SHIFT and source['version'] < 16:
                raise ValueError('VBMI2 funnel-shift families require schema version 16')
        if (layout in ('compress', 'expand') or instruction.get('extension') in ('AVX512VBMI', 'AVX512VBMI2')) and source['version'] < 15:
            raise ValueError('VBMI/VBMI2 families require schema version 15')
        if layout in ('scalar_broadcast', 'packed_abs') and source['version'] < 14:
            raise ValueError('Scalar broadcast/absolute families require schema version 14')
        if layout in ('kvm', 'kvmi') and source['version'] < 8:
            raise ValueError('K-destination EVEX layouts require schema version 8')
        if (layout in ('mask_extract', 'mask_expand') or (isinstance(instruction.get('mnemonic'), str) and instruction['mnemonic'] in BW_BYTE_MOVES) or instruction.get('mnemonic') in ('vptestmb', 'vptestmw', 'vptestnmb', 'vptestnmw')) and source['version'] < 13:
            raise ValueError('EVEX mask conversion requires schema version 13')
        if layout in ('insert', 'extract') and source['version'] < 9:
            raise ValueError('Insert/extract EVEX layouts require schema version 9')
        if instruction.get('extension') == 'AVX512DQ' and source['version'] < 10:
            raise ValueError('AVX512DQ EVEX forms require schema version 10')
        if instruction.get('extension') == 'AVX512BW' and source['version'] < 12:
            raise ValueError('AVX512BW EVEX forms require schema version 12')
        if layout == 'convert' and source['version'] < 11:
            raise ValueError('Packed DQ conversion forms require schema version 11')
        fields = {'mnemonic', 'extension'} | encoding_fields(layout)
        if 'variants' in instruction:
            fields.add('variants')
        if set(instruction) != fields:
            raise ValueError('Unexpected EVEX instruction fields')
        name = instruction['mnemonic']
        if not isinstance(name, str) or not name.isascii() or not name.islower() or not name.isalnum() or not name[0].isalpha() or name in seen:
            raise ValueError(f'Invalid or duplicate EVEX mnemonic: {name!r}')
        seen.add(name)
        if not isinstance(instruction['extension'], str) or instruction['extension'] not in EXTENSIONS:
            raise ValueError(f'Unsupported EVEX extension for {name}')
        validate_encoding(instruction, name, layout)
        variants = instruction.get('variants', [])
        if not isinstance(variants, list) or not variants:
            if 'variants' in instruction:
                raise ValueError(f'Invalid EVEX variants for {name}')
            continue
        seen_variants = set()
        for variant in variants:
            if not isinstance(variant, dict):
                raise ValueError(f'Invalid EVEX variant for {name}')
            variant_layout = variant.get('layout')
            if variant_layout not in ('rmi', 'rvmi') or set(variant) != encoding_fields(variant_layout) | {'vector_bits'}:
                raise ValueError(f'Unsupported EVEX variant fields for {name}')
            bits = variant['vector_bits']
            if not isinstance(bits, list) or not bits or any(type(v) is not int or v not in VECTOR_NAMES for v in bits) or len(set(bits)) != len(bits):
                raise ValueError(f'Invalid EVEX variant widths for {name}')
            key = (variant_layout, tuple(bits))
            if key in seen_variants:
                raise ValueError(f'Duplicate EVEX variant for {name}')
            seen_variants.add(key)
            validate_encoding(variant, name, variant_layout)
    if len(instructions) > 65535:
        raise ValueError('EVEX mnemonic index range exceeded')
    groups = source['form_groups']
    if not isinstance(groups, list) or not groups:
        raise ValueError('Invalid EVEX form group count')
    seen_groups = set()
    variant_groups = set()
    for group in groups:
        if not isinstance(group, dict) or set(group) not in ({'mnemonic', 'vector_bits'}, {'mnemonic', 'vector_bits', 'variant'}):
            raise ValueError('Unexpected EVEX form group fields')
        name, bits = group['mnemonic'], group['vector_bits']
        if not isinstance(name, str) or name not in seen:
            raise ValueError('EVEX form group references an unknown mnemonic')
        if type(bits) is not int or bits not in VECTOR_NAMES:
            raise ValueError(f'Unsupported EVEX vector width for {name}')
        variant = group.get('variant', -1)
        if type(variant) is not int or variant < -1:
            raise ValueError(f'Invalid EVEX form variant for {name}')
        instruction = instructions[next(i for i, item in enumerate(instructions) if item['mnemonic'] == name)]
        if variant >= 0:
            variants = instruction.get('variants', [])
            if variant >= len(variants) or bits not in variants[variant]['vector_bits']:
                raise ValueError(f'Unknown EVEX form variant for {name}/{bits}')
            variant_groups.add((name, variant, bits))
        key = (name, variant, bits)
        if key in seen_groups:
            raise ValueError(f'Duplicate EVEX form group for {name}/{bits}')
        seen_groups.add(key)
    if {name for name, variant, _ in seen_groups if variant < 0} != seen:
        raise ValueError('EVEX instruction has no base form group')
    expected_variant_groups = {(item['mnemonic'], index, bits) for item in instructions for index, variant in enumerate(item.get('variants', [])) for bits in variant['vector_bits']}
    if variant_groups != expected_variant_groups:
        raise ValueError('EVEX variant form groups are incomplete')
    if len(groups) * 3 > 65535:
        raise ValueError('Invalid EVEX form group count')
    return instructions, groups


def format_numeric_array(values: list[int]) -> str:
    return ',\r\n'.join(
        '    ' + ', '.join(str(value) for value in values[start:start + 16])
        for start in range(0, len(values), 16)
    )


def generate(data: bytes) -> str:
    instructions, groups = parse_source(data)
    names = {item['mnemonic']: index for index, item in enumerate(instructions)}
    form_lines = []
    signature_lines = []
    indices = [[] for _ in instructions]

    def append_group(index: int, instruction: dict, vector_bits: int) -> None:
        vector = VECTOR_NAMES[vector_bits]
        prefix = f"MnemonicIndex: {index}; Extension: {EXTENSIONS[instructions[index]['extension']]}; OpcodeMap: {MAPS[instruction['map']]}; MandatoryPrefix: {PREFIXES[instruction['pp']]}; W: dbw{instruction['w']}; VectorLength: dbvl{vector_bits}; Opcode: ${instruction['opcode']}"
        name = instructions[index]['mnemonic']
        layout = instruction['layout']
        if layout == 'scalar_broadcast':
            memory_bits = instruction['element_bits']
            rm_register_bits = 128
            register_bits = vector_bits
            variants = [('ermRegister', 'xmsUnspecified', 0, 'xmm'), ('ermMemory', f'xms{memory_bits}', memory_bits // 8, f'm{memory_bits}')]
            tuple_kind = 'etkTuple1Scalar'
            index_length, index_size = 'dbvlNone', 'xmsUnspecified'
        elif layout in VECTOR_LAYOUTS:
            bits = instruction['broadcast_bits']
            memory_bits = vector_bits if instruction['tuple'] == 'full' else vector_bits // 2
            rm_register_bits = max(128, memory_bits)
            register_bits = vector_bits
            if layout == 'convert':
                shape = instruction['shape']
                if shape == 'widen':
                    memory_bits = vector_bits // 2
                    rm_register_bits = max(128, memory_bits)
                elif shape == 'narrow':
                    memory_bits = vector_bits
                    rm_register_bits = vector_bits
                    register_bits = max(128, vector_bits // 2)
            variants = [('ermRegister', 'xmsUnspecified', 0, VECTOR_NAMES[rm_register_bits]), ('ermMemory', f'xms{memory_bits}', memory_bits // 8, f'm{memory_bits}')]
            if bits: variants.append(('ermBroadcast', f'xms{bits}', bits // 8, f'm{bits}bcst'))
            tuple_kind = TUPLES[instruction['tuple']]
            index_length, index_size = 'dbvlNone', 'xmsUnspecified'
        elif layout in ('compress', 'expand'):
            register_bits = rm_register_bits = vector_bits
            variants = [('ermRegister', 'xmsUnspecified', 0, vector), ('ermMemory', f'xms{vector_bits}', (1 if instruction['w'] == 0 else 2), f'm{vector_bits}')]
            index_length, index_size, tuple_kind = 'dbvlNone', 'xmsUnspecified', 'etkTuple1Scalar'
        elif layout in ('mask_extract', 'mask_expand'):
            variants = [('ermRegister', 'xmsUnspecified', 0, vector)]
            register_bits, rm_register_bits = vector_bits, vector_bits
            index_length, index_size, tuple_kind = 'dbvlNone', 'xmsUnspecified', 'etkFullMem'
        elif layout == 'move':
            variants = [('ermRegister', 'xmsUnspecified', 0, vector), ('ermMemory', f'xms{vector_bits}', vector_bits // 8, f'm{vector_bits}'), ('ermMemory', f'xms{vector_bits}', vector_bits // 8, f'm{vector_bits}')]
            register_bits, rm_register_bits = vector_bits, vector_bits
            index_length, index_size, tuple_kind = 'dbvlNone', 'xmsUnspecified', 'etkFullMem'
        elif layout in ('insert', 'extract'):
            rm_bits = instruction['rm_bits']
            variants = [('ermRegister', 'xmsUnspecified', 0, VECTOR_NAMES[rm_bits]), ('ermMemory', f'xms{rm_bits}', rm_bits // 8, f'm{rm_bits}')]
            register_bits, rm_register_bits = vector_bits, rm_bits
            index_length, index_size, tuple_kind = 'dbvlNone', 'xmsUnspecified', TUPLES[instruction['tuple']]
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
            store = (layout == 'move' and variant_index == 2) or (layout == 'compress' and variant_index == 1)
            form_layout = 'eolMr' if store else 'eolRr' if layout == 'compress' else LAYOUTS[layout]
            form_prefix = prefix.rsplit('Opcode: $', 1)[0] + 'Opcode: $' + instruction['store_opcode'] if layout == 'move' and store else prefix
            requires_vl = str(vector_bits != 512)
            rounding = str(layout in ('rvm', 'convert') and instruction.get('embedded_rounding', False) and vector_bits == 512 and kind == 'ermRegister')
            sae = str(layout in ('rvm', 'rm', 'convert', 'kvmi') and instruction.get('sae', False) and vector_bits == 512 and kind == 'ermRegister')
            rm_length = f'dbvl{rm_register_bits}' if rm_register_bits and not store else 'dbvlNone'
            indices[index].append(len(form_lines))
            fixed_reg = instruction.get('fixed_reg', 0)
            form_lines.append(f"    ({form_prefix}; RmKind: {kind}; RmSize: {size}; TupleScale: {scale}; RequiresVL: {requires_vl}; SupportsEmbeddedRounding: {rounding}; Layout: {form_layout}; RegisterLength: dbvl{register_bits}; VsibIndexLength: {index_length}; VsibIndexSize: {index_size}; RmRegisterLength: {rm_length}; SupportsSae: {sae}; TupleKind: {tuple_kind}; FixedRegValue: {fixed_reg})")
            register = VECTOR_NAMES[register_bits]
            if layout == 'rvm':
                operands = f'{vector}, {vector}, {argument}'
            elif layout == 'rvmi':
                operands = f'{vector}, {vector}, {argument}, imm8'
            elif layout == 'rmi':
                operands = f'{register}, {argument}, imm8'
            elif layout == 'vmi':
                operands = f'{vector}, {argument}, imm8'
            elif layout == 'kvm':
                operands = f'k, {vector}, {argument}'
            elif layout == 'kvmi':
                operands = f'k, {vector}, {argument}, imm8'
            elif layout == 'insert':
                operands = f'{vector}, {vector}, {argument}, imm8'
            elif layout == 'extract':
                operands = f'{argument}, {vector}, imm8'
            elif layout == 'mask_extract':
                operands = f'k, {vector}'
            elif layout == 'mask_expand':
                operands = f'{vector}, k'
            elif layout in ('gather', 'rm', 'convert', 'move', 'scalar_broadcast', 'packed_abs', 'compress', 'expand') and not store:
                operands = f'{register}, {argument}'
            else:
                operands = f'{argument}, {register}'
            signature_lines.append(f"    '{name} {operands}'")

    for group in groups:
        index = names[group['mnemonic']]
        instruction = instructions[index]
        if 'variant' in group:
            instruction = {k: v for k, v in instruction['variants'][group['variant']].items() if k != 'vector_bits'}
        append_group(index, instruction, group['vector_bits'])
    if any(len(values) > 255 for values in indices):
        raise ValueError('EVEX mnemonic form count exceeded')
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
        format_numeric_array(sorted(range(len(instructions)), key=lambda i: instructions[i]['mnemonic'])),
        '  );',
        f'  CEvexMnemonicFormStart: array[0..{len(instructions) - 1}] of Word = (',
        format_numeric_array(starts),
        '  );',
        f'  CEvexMnemonicFormCount: array[0..{len(instructions) - 1}] of Byte = (',
        format_numeric_array([len(values) for values in indices]),
        '  );',
        f'  CEvexMnemonicFormIndices: array[0..{len(flat_indices) - 1}] of Word = (',
        format_numeric_array(flat_indices),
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
    output = '\r\n'.join(result)
    if any(len(line) > 1023 for line in output.splitlines()):
        raise ValueError('Generated EVEX source exceeds the Delphi line length limit')
    return output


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
