from __future__ import annotations

import argparse
import hashlib
import json
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
MANIFEST = ROOT / 'Tools/disasm_p1_fixture_migrations.json'
MOVES = (
    ('isa', 0, 'vmptrld', '0f c7 30', 'vmptrld qword ptr [rax]'),
    ('isa', 1, 'vmptrst', '0f c7 38', 'vmptrst qword ptr [rax]'),
    ('x87_cet', 138, 'ptwrite', 'f3 0f ae e0', 'ptwrite eax'),
)
FILES = (
    'Tools/disasm_isa_golden.json',
    'Tools/disasm_isa_negative.json',
    'Tools/disasm_x87_cet_golden.json',
    'Tools/disasm_x87_cet_negative.json',
    'Tests/DUnitX/NativeAsm.Tests.Disassembler.Isa.pas',
    'Tests/DUnitX/NativeAsm.Tests.Disassembler.LegacyModern.pas',
)


def sha(data: bytes) -> str:
    return hashlib.sha256(data).hexdigest()


def format_json(value, sample: bytes) -> bytes:
    result = (json.dumps(value, indent=2) + '\n').encode('utf-8')
    return result.replace(b'\n', b'\r\n') if b'\r\n' in sample else result


def transform_json(rel: str, content: bytes, backwards: bool, originals: dict) -> bytes:
    value = json.loads(content)
    family = 'isa' if '/disasm_isa_' in rel else 'x87_cet'
    moves = [row for row in MOVES if row[0] == family]
    cases = value['cases']
    if '_golden' in rel:
        additions = [{'name': name, 'asm': asm, 'hex': raw, 'mnemonic': name, 'database': 'DecodeOnly'} if family == 'isa' else {'id': 447, 'name': name, 'asm': asm, 'hex': raw, 'group': 'PTWRITE'} for _, _, name, raw, asm in moves]
        if backwards:
            if cases[-len(additions):] != additions: raise ValueError('P1 positive cases changed')
            del cases[-len(additions):]
        else:
            if any(c['hex'] in {a['hex'] for a in additions} for c in cases): raise ValueError('P1 positive already present')
            cases.extend(additions)
    else:
        if backwards:
            for _, idx, name, raw, _ in moves:
                previous = originals[rel][raw]
                if bytes.fromhex(previous['hex']) != bytes.fromhex(raw): raise ValueError('P1 negative manifest corrupted')
                cases.insert(idx, previous)
        else:
            for _, _, name, raw, _ in reversed(moves):
                idx = next((i for i, c in enumerate(cases) if bytes.fromhex(c['hex']) == bytes.fromhex(raw)), -1)
                if idx < 0: raise ValueError('Old P1 negative missing')
                cases.pop(idx)
        if family == 'x87_cet':
            for idx, case in enumerate(cases): case['id'] = idx
    return format_json(value, content)


def transform_pas(rel: str, content: bytes, backwards: bool) -> bytes:
    if b'\r\n' not in content or b'\n' in content.replace(b'\r\n', b''): raise ValueError('Pascal must use CRLF')
    if rel.endswith('Disassembler.Isa.pas'):
        marker = b"  Check('c4 03 79 df 7c 54 20 7f', 'vaeskeygenassist', ddbDecodeOnly, 8);\r\n"
        additions = b"  Check('0f c7 30', 'vmptrld', ddbDecodeOnly, 3);\r\n  Check('0f c7 38', 'vmptrst', ddbDecodeOnly, 3);\r\n"
        removed = b"  CheckInvalid('0f c7 30');\r\n  CheckInvalid('0f c7 38');\r\n"
        invalid_anchor = b"  CheckInvalid('f3 0f c7 38');\r\n"
    else:
        marker = b"  Check('f3 0f 01 ea', 'saveprevssp', 'CET-SS');\r\n"
        additions = b"  Check('f3 0f ae e0', 'ptwrite', 'PTWRITE');\r\n"
        removed = b"  CheckInvalid('f3 0f ae e0');\r\n"
        invalid_anchor = b"  CheckInvalid('f3 0f 01 e9');\r\n"
    if backwards:
        if content.count(marker + additions) != 1: raise ValueError('Migrated P1 positive DUnitX missing')
        content = content.replace(marker + additions, marker)
        if content.count(invalid_anchor) != 1: raise ValueError('Migrated P1 invalid DUnitX anchor missing')
        content = content.replace(invalid_anchor, removed + invalid_anchor)
    else:
        if content.count(marker) != 1: raise ValueError('Old positive DUnitX anchor missing')
        if content.count(removed + invalid_anchor) != 1: raise ValueError('Old invalid DUnitX entries missing')
        content = content.replace(marker, marker + additions)
        content = content.replace(removed + invalid_anchor, invalid_anchor)
    return content


def transform(rel: str, content: bytes, backwards: bool, originals: dict) -> bytes:
    return transform_json(rel, content, backwards, originals) if rel.endswith('.json') else transform_pas(rel, content, backwards)


def run(check: bool) -> None:
    if check:
        manifest = json.loads(MANIFEST.read_text(encoding='utf-8'))
        if manifest.get('version') != 1 or set(manifest['files']) != set(FILES): raise ValueError('P1 fixture manifest changed')
        for rel in FILES:
            entry = manifest['files'][rel]
            new = (ROOT / rel).read_bytes()
            if sha(new) != entry['new_sha256']: raise ValueError('P1 fixture modified: ' + rel)
            old = transform(rel, new, True, manifest['original_negatives'])
            if sha(old) != entry['old_sha256'] or transform(rel, old, False, manifest['original_negatives']) != new:
                raise ValueError('P1 fixture provenance differs: ' + rel)
        print('P1 DUnitX fixtures: 5 migrated valid cases, 6 files, original bytes restored')
        return
    originals = {}
    for rel in FILES:
        if rel.endswith('_negative.json'):
            data = json.loads((ROOT / rel).read_bytes())
            family = 'isa' if '/disasm_isa_' in rel else 'x87_cet'
            originals[rel] = {}
            for _, idx, _, raw, _ in MOVES:
                if family == ('isa' if raw in ('0f c7 30', '0f c7 38') else 'x87_cet'):
                    originals[rel][raw] = data['cases'][idx]
    manifest = {'version': 1, 'original_negatives': originals, 'files': {}}
    for rel in FILES:
        path = ROOT / rel
        old = path.read_bytes()
        new = transform(rel, old, False, originals)
        manifest['files'][rel] = {'old_sha256': sha(old), 'new_sha256': sha(new)}
        path.write_bytes(new)
    MANIFEST.write_text(json.dumps(manifest, indent=2) + '\n', encoding='utf-8')
    run(True)


if __name__ == '__main__':
    ap = argparse.ArgumentParser()
    ap.add_argument('--check', action='store_true')
    args = ap.parse_args()
    run(args.check)
