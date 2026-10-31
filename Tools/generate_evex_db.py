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


def parse_source(data: bytes) -> list[dict]:
    source = json.loads(data.decode('utf-8'))
    if set(source) != {'version', 'instructions'} or source['version'] != 1:
        raise ValueError('Unsupported EVEX database schema')
    instructions = source['instructions']
    if not isinstance(instructions, list) or not instructions:
        raise ValueError('EVEX database must contain instructions')
    seen = set()
    for instruction in instructions:
        if set(instruction) != {'mnemonic', 'extension', 'opcode', 'map', 'pp', 'w', 'broadcast_bits'}:
            raise ValueError('Unexpected EVEX instruction fields')
        name = instruction['mnemonic']
        if not isinstance(name, str) or not name.isascii() or not name.islower() or not name.isalnum() or name in seen:
            raise ValueError(f'Invalid or duplicate EVEX mnemonic: {name!r}')
        seen.add(name)
        if instruction['extension'] not in EXTENSIONS or instruction['map'] not in MAPS or instruction['pp'] not in PREFIXES:
            raise ValueError(f'Unsupported EVEX encoding field for {name}')
        if instruction['w'] not in (0, 1) or type(instruction['w']) is not int:
            raise ValueError(f'Invalid EVEX.W for {name}')
        if instruction['broadcast_bits'] not in (32, 64) or type(instruction['broadcast_bits']) is not int:
            raise ValueError(f'Invalid EVEX broadcast width for {name}')
        opcode = instruction['opcode']
        if not isinstance(opcode, str) or len(opcode) != 2 or any(c not in '0123456789ABCDEF' for c in opcode):
            raise ValueError(f'Invalid EVEX opcode for {name}')
    if len(instructions) > 255:
        raise ValueError('EVEX mnemonic index range exceeded')
    return instructions


def generate(data: bytes) -> str:
    instructions = parse_source(data)
    form_lines = []
    signature_lines = []
    for index, instruction in enumerate(instructions):
        prefix = f"MnemonicIndex: {index}; Extension: {EXTENSIONS[instruction['extension']]}; OpcodeMap: {MAPS[instruction['map']]}; MandatoryPrefix: {PREFIXES[instruction['pp']]}; W: dbw{instruction['w']}; VectorLength: dbvl512; Opcode: ${instruction['opcode']}"
        name = instruction['mnemonic']
        bits = instruction['broadcast_bits']
        for kind, size, scale, argument in [('ermRegister', 'xmsUnspecified', 0, 'zmm'), ('ermMemory', 'xms512', 64, 'm512'), ('ermBroadcast', f'xms{bits}', bits // 8, f'm{bits}bcst')]:
            form_lines.append(f"    ({prefix}; RmKind: {kind}; RmSize: {size}; TupleScale: {scale})")
            signature_lines.append(f"    '{name} zmm, zmm, {argument}'")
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
        '    ' + ', '.join(str(i * 3) for i in range(len(instructions))),
        '  );',
        f'  CEvexMnemonicFormCount: array[0..{len(instructions) - 1}] of Byte = (',
        '    ' + ', '.join('3' for _ in instructions),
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
