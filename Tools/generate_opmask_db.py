from __future__ import annotations

import argparse
import hashlib
import json
import re
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
SOURCE = ROOT / 'Tools/opmask_db.json'
OUTPUT = ROOT / 'Source/NativeAsm.Opmask.Db.Generated.pas'
KINDS = {'k': 'ookMask', 'r32': 'ookGp32', 'm16': 'ookMemory16'}
PREFIXES = {'none': 'mpNone', '66': 'mp66'}
FIELDS = {'mnemonic', 'extension', 'map', 'pp', 'w', 'l', 'opcode', 'operands', 'reg', 'rm', 'vvvv', 'writes_flags'}


def parse_source(data: bytes) -> list[dict]:
    source = json.loads(data.decode('utf-8'))
    if not isinstance(source, dict) or set(source) != {'version', 'forms'} or type(source['version']) is not int or source['version'] != 1:
        raise ValueError('Unsupported opmask schema')
    forms = source['forms']
    if not isinstance(forms, list) or not forms or len(forms) > 65535:
        raise ValueError('Invalid opmask form list')
    seen = set()
    for f in forms:
        if not isinstance(f, dict) or set(f) != FIELDS:
            raise ValueError('Invalid opmask form fields')
        name, ops = f['mnemonic'], f['operands']
        if not isinstance(name, str) or re.fullmatch(r'[a-z][a-z0-9]*', name) is None:
            raise ValueError('Invalid opmask mnemonic')
        if not isinstance(ops, list) or len(ops) not in (2, 3) or any(not isinstance(op, str) or op not in KINDS for op in ops):
            raise ValueError('Invalid opmask operand list')
        if (name, tuple(ops)) in seen:
            raise ValueError('Duplicate opmask form')
        seen.add((name, tuple(ops)))
        if f['extension'] != 'AVX512F' or f['map'] != '0F' or not isinstance(f['pp'], str) or f['pp'] not in PREFIXES:
            raise ValueError('Unsupported opmask feature/map/prefix')
        if any(type(f[key]) is not int for key in ('w', 'l', 'reg', 'rm', 'vvvv')) or type(f['writes_flags']) is not bool:
            raise ValueError('Invalid opmask integer/Boolean metadata')
        if f['w'] != 0 or f['l'] not in (0, 1):
            raise ValueError('Unsupported opmask W/L')
        if not isinstance(f['opcode'], str) or re.fullmatch(r'[0-9A-F]{2}', f['opcode']) is None:
            raise ValueError('Invalid opmask opcode')
        if not 0 <= f['reg'] < len(ops) or not 0 <= f['rm'] < len(ops) or f['reg'] == f['rm']:
            raise ValueError('Invalid opmask ModRM routing')
        if ops[f['reg']] == 'm16' or ops.count('m16') > 1:
            raise ValueError('Memory cannot occupy ModRM.reg')
        if len(ops) == 3:
            if ops != ['k', 'k', 'k'] or (f['reg'], f['rm'], f['vvvv'], f['l']) != (0, 2, 1, 1) or f['writes_flags']:
                raise ValueError('Invalid three-register mask form')
            if (f['opcode'], f['pp']) not in [('41', 'none'), ('42', 'none'), ('45', 'none'), ('46', 'none'), ('47', 'none'), ('4B', '66')]:
                raise ValueError('Unsupported three-register mask encoding')
        else:
            if f['vvvv'] != -1 or f['l'] != 0 or f['pp'] != 'none':
                raise ValueError('Two-operand mask form has reserved vvvv/L/pp')
            shape = (tuple(ops), f['reg'], f['rm'], f['opcode'], f['writes_flags'])
            allowed = [(('k', 'k'), 0, 1, '90', False), (('k', 'm16'), 0, 1, '90', False),
                       (('m16', 'k'), 1, 0, '91', False), (('k', 'r32'), 0, 1, '92', False),
                       (('r32', 'k'), 0, 1, '93', False), (('k', 'k'), 0, 1, '44', False),
                       (('k', 'k'), 0, 1, '98', True)]
            if shape not in allowed:
                raise ValueError('Unsupported two-operand mask encoding')
    return forms


def generate(data: bytes) -> bytes:
    forms = parse_source(data)
    names = list(dict.fromkeys(f['mnemonic'] for f in forms))
    groups = [[i for i, f in enumerate(forms) if f['mnemonic'] == name] for name in names]
    starts, cursor = [], 0
    for group in groups:
        starts.append(cursor)
        cursor += len(group)
    lines = ['unit NativeAsm.Opmask.Db.Generated;', '', 'interface', '', 'uses',
             '  NativeAsm.InstructionDB,', '  NativeAsm.Evex.Db,', '  NativeAsm.Opmask.Db;', '', 'const',
             f"  COpmaskDbSourceSha256 = '{hashlib.sha256(data).hexdigest()}';",
             f'  COpmaskFormCount = {len(forms)};', f'  COpmaskMnemonicCount = {len(names)};', '']
    def array(name: str, kind: str, values: list[str]) -> None:
        lines.append(f'  {name}: array[0..{len(values)-1}] of {kind} = (')
        lines.extend('    ' + value + (',' if i < len(values)-1 else '') for i, value in enumerate(values))
        lines.extend(['  );', ''])
    array('COpmaskMnemonicNames', 'string', [repr(name) for name in names])
    array('COpmaskMnemonicLookupOrder', 'Word', [str(i) for i in sorted(range(len(names)), key=lambda n: names[n])])
    array('COpmaskMnemonicFormStart', 'Word', list(map(str, starts)))
    array('COpmaskMnemonicFormCount', 'Word', [str(len(group)) for group in groups])
    array('COpmaskMnemonicFormIndices', 'Word', [str(i) for group in groups for i in group])
    array('COpmaskFormSignatures', 'string', [repr(f["mnemonic"] + ' ' + ', '.join(f['operands'])) for f in forms])
    records = []
    for f in forms:
        kinds = [KINDS[op] for op in f['operands']] + ['ookNone'] * (3 - len(f['operands']))
        records.append(f"(MnemonicIndex: {names.index(f['mnemonic'])}; Extension: eeAVX512F; OpcodeMap: dbom1; MandatoryPrefix: {PREFIXES[f['pp']]}; W: dbw0; VexL: {bool(f['l'])}; Opcode: ${f['opcode']}; OperandCount: {len(f['operands'])}; Operands: ({', '.join(kinds)}); RegOperand: {f['reg']}; RmOperand: {f['rm']}; VvvvOperand: {f['vvvv']}; WritesFlags: {f['writes_flags']})")
    array('COpmaskForms', 'TOpmaskDbForm', records)
    lines.extend(['implementation', '', 'end.', ''])
    return '\r\n'.join(lines).encode('utf-8')


def main() -> None:
    parser = argparse.ArgumentParser(description='Generate the separate VEX-encoded AVX512F opmask database.')
    parser.add_argument('--check', action='store_true')
    args = parser.parse_args()
    result = generate(SOURCE.read_bytes())
    if args.check:
        if not OUTPUT.exists() or OUTPUT.read_bytes() != result:
            raise SystemExit('Generated opmask database differs')
        print('Opmask generator reproducible')
    else:
        OUTPUT.write_bytes(result)
        print(f'Generated {OUTPUT.name}')


if __name__ == '__main__':
    main()
