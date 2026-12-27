from __future__ import annotations

import argparse
import hashlib
import json
from pathlib import Path

ROOT = Path(__file__).resolve().parent
CORPUS = ROOT / 'decoder_oracle_corpus.tsv'
MANIFEST = ROOT / 'decoder_oracle_p1_migrations.json'


def migration():
    data = json.loads(MANIFEST.read_text(encoding='utf-8'))
    if data['version'] != 1 or data['case_count'] != 39753 or len(data['migrations']) != 6:
        raise ValueError('P1 migration manifest changed')
    if data['base_sha256'] != '83cc4051f2b642099a7dabf70511807326b6106c96ca746f2b627df21b7e9082':
        raise ValueError('P1 migration provenance changed')
    if {(m['mode'], m['bytes'], m['mnemonic']) for m in data['migrations']} != {
        (64, '0fc730', 'vmptrld'), (64, '0fc738', 'vmptrst'), (64, 'f30faee0', 'ptwrite'),
        (32, '0fc730', 'vmptrld'), (32, '0fc738', 'vmptrst'),
        (32, 'f30fae20', 'ptwrite')
    }:
        raise ValueError('Unexpected P1 migration instructions')
    return data


def transform(content: bytes, reverse: bool, strict: bool = True) -> bytes:
    data = migration()
    rows = content.decode('utf-8').splitlines()
    if len(rows) != data['case_count'] + 2 or rows[0] != '# NativeASM decoder oracle corpus v1':
        raise ValueError('Unexpected P1 corpus layout')
    for item in data['migrations']:
        original = item['current'] if reverse else item['previous']
        replacement = item['previous'] if reverse else item['current']
        if rows[item['index']] != original:
            raise ValueError(f'P1 migration row {item["index"]} differs')
        rows[item['index']] = replacement
    result = ('\n'.join(rows) + '\n').encode('utf-8')
    expected = data['base_sha256'] if reverse else data['migrated_sha256']
    if strict and hashlib.sha256(result).hexdigest() != expected:
        raise ValueError('P1 corpus SHA-256 mismatch')
    return result


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('--check', action='store_true')
    args = parser.parse_args()
    current = CORPUS.read_bytes()
    data = migration()
    sha = hashlib.sha256(current).hexdigest()
    if sha == data['base_sha256'] and not args.check:
        result = transform(current, False)
        CORPUS.write_bytes(result)
    elif sha == data['migrated_sha256']:
        old = transform(current, True)
        if transform(old, False) != current:
            raise ValueError('P1 migration round-trip mismatch')
    else:
        raise ValueError('Corpus is neither historical baseline nor migrated P1 version')
    print('P1 Oracle migration: 6 validated negative-to-positive cases, 39753 total, historical SHA restored')


if __name__ == '__main__':
    main()
