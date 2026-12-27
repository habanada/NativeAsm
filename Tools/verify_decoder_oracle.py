from __future__ import annotations

import argparse
import hashlib
import json
import tempfile
from collections import Counter
from pathlib import Path

ROOT = Path(__file__).resolve().parent
CASE_FILE = ROOT / 'decoder_oracle_corpus.tsv'
EXPECTED_SHA = '83cc4051f2b642099a7dabf70511807326b6106c96ca746f2b627df21b7e9082'
PREVIOUS_SHA = 'bfab8ed3b403d0127b83ad5bf37daa14ce14d87bd34c00f020bb8461579d415f'
WINDOWS_SHA = '8519b1b1fdec86a4f3ad0df3588ee65e4f0bfcc6ccc61e6acbf12d560b599cf9'
ACCEPTED_SHA = '7df6180a0a47db48862bb332630e0a32b3adde3cd12b8a85b76ed7d03a572b99'
BASELINE_SHA = 'abce99a44c99c39e71b702b4213cb6bc16c1298f516c5e79708cc527a8c195ac'
NEW_FAMILIES = {'x86_32_amd', 'rtm64', 'x86_32_system', 'modern64', 'crypto64', 'x86_32_crypto', 'x86_32_db', 'x86_32_a2'}


def check_legacy(corpus: Path = CASE_FILE, expected_sha: bool = True) -> dict:
    if not corpus.is_file():
        raise ValueError('Oracle corpus file missing')
    lines = corpus.read_text(encoding='utf-8').splitlines()
    if lines[:2] != ['# NativeASM decoder oracle corpus v1', '# mode|p/n|family|hex|mnemonic|capstone_size|capstone_mnemonic|capstone_operands']:
        raise ValueError('Corpus header/schema changed')
    counts: Counter = Counter()
    unavailable: Counter = Counter()
    source_bytes: dict[tuple[str, str], list[tuple[str, str]]] = {}
    for path in sorted(ROOT.glob('disasm_*_golden.json')) + sorted(ROOT.glob('disasm_*_negative.json')):
        name = path.stem.removeprefix('disasm_')
        kind = 'p' if name.endswith('_golden') else 'n'
        family = name.removesuffix('_golden').removesuffix('_negative')
        expected = []
        for item in json.loads(path.read_text(encoding='utf-8-sig'))['cases']:
            text = bytes.fromhex(item['hex']).hex()
            mnemonic = '-' if kind == 'n' else item.get('mnemonic', item.get('name')).lower()
            expected.append((text, mnemonic))
        source_bytes[(family, kind)] = expected
    fixture_moves = {
        'isa': (('0fc730', 'vmptrld', 0), ('0fc738', 'vmptrst', 1)),
        'x87_cet': (('f30faee0', 'ptwrite', 138),),
        'x86_32_system': (('0fc730', 'vmptrld', 27), ('0fc738', 'vmptrst', 28), ('f30fae20', 'ptwrite', 30)),
    }
    for family, entries in fixture_moves.items():
        positive = source_bytes[(family, 'p')]
        negative = source_bytes[(family, 'n')]
        if positive[-len(entries):] != [(raw, mnemonic) for raw, mnemonic, _ in entries]:
            raise ValueError('Migrated P1 source fixture order changed')
        del positive[-len(entries):]
        for raw, mnemonic, index in entries:
            negative.insert(index, (raw, '-'))
    isa = json.loads((ROOT / 'disasm_isa_golden.json').read_text(encoding='utf-8-sig'))['cases']
    if sum(1 for case in isa if case.get('name') != case.get('mnemonic')) != 170:
        raise ValueError('ISA test labels and actual mnemonics changed')
    actual: dict[tuple[str, str], list[tuple[str, str]]] = {}
    for index, line in enumerate(lines[2:], 3):
        fields = line.split('|')
        if len(fields) != 8:
            raise ValueError(f'Line {index}: expected eight fields')
        mode, kind, family, raw, mnemonic, size, oracle_name, operands = fields
        if mode not in ('32', '64') or kind not in ('p', 'n'):
            raise ValueError(f'Line {index}: invalid mode/kind')
        if (family.startswith('x86_32') != (mode == '32')) or (family, kind) not in source_bytes:
            raise ValueError(f'Line {index}: wrong family/mode')
        blob = bytes.fromhex(raw)
        if not 1 <= len(blob) <= 64:
            raise ValueError(f'Line {index}: invalid byte length')
        count = int(size)
        if not 0 <= count <= min(15, len(blob)):
            raise ValueError(f'Line {index}: invalid reference length')
        if (count == 0) != (oracle_name == '-'):
            raise ValueError(f'Line {index}: inconsistent reference')
        counts[(mode, kind)] += 1
        if not count:
            unavailable[(mode, kind)] += 1
        actual.setdefault((family, kind), []).append((raw, mnemonic))
    if actual != source_bytes:
        raise ValueError('Exported cases do not match the source JSON corpora')
    migrations = json.loads((ROOT / 'decoder_oracle_system_migrations.json').read_text(encoding='utf-8'))
    if migrations.get('version') != 1 or len(migrations['migrations']) != 37:
        raise ValueError('The 37 explicit legacy negative-to-positive migrations are missing')
    moved = {entry['line'].split('|')[3] for entry in migrations['migrations']}
    system_positive = {raw for raw, _ in source_bytes[('x86_32_system', 'p')]}
    if moved != system_positive.intersection(moved) or len(moved) != 37:
        raise ValueError('The migrated negatives are not backed by the new positive fixtures')
    migrated = json.loads((ROOT / 'decoder_oracle_crypto_migrations.json').read_text(encoding='utf-8'))
    if migrated.get('version') != 1 or migrated.get('previous_corpus_sha256') != '958743418e7aeff9b272fa81d0406b69a2b06282d1ba1e7de7948186447aa436' or migrated.get('previous_cases') != 39213 or len(migrated.get('migrations', [])) != 16:
        raise ValueError('AVX-VNNI-INT8 negative-to-positive migration manifest changed')
    neural_remaining = json.loads((ROOT/'disasm_neural_negative.json').read_text(encoding='utf-8'))['cases']
    neural_original = list(neural_remaining)
    original_negative_ids = set()
    for item in sorted(migrated['migrations'], key=lambda x: x['original_negative_case']['id']):
        entry = item['original_negative_case']
        if (entry['id'] in original_negative_ids or entry['reason'] != 'vex-wrong-pp' or
                bytes.fromhex(entry['hex']) != bytes.fromhex(item['hex'])):
            raise ValueError('Invalid original AVX-VNNI-INT8 neural negative provenance')
        original_negative_ids.add(entry['id'])
        neural_original.insert(entry['id'], entry)
    neural_original = [dict(entry, id=i) for i, entry in enumerate(neural_original)]
    original_negative_bytes = (json.dumps({'version':1,'cases':neural_original}, indent=2) + '\n').replace('\n','\r\n').encode('utf-8')
    if len(neural_original) != 1384 or hashlib.sha256(original_negative_bytes).hexdigest() != migrated['original_neural_negative_sha256']:
        raise ValueError('The original 1,384 neural negative cases cannot be restored byte-for-byte')
    original = lines[2:39385]
    a2_rows = lines[39385:]
    if len(original) != 39383 or len(a2_rows) != 370 or any(row.split('|')[2] != 'x86_32_a2' for row in a2_rows) or any(row.split('|')[2] == 'x86_32_a2' for row in original):
        raise ValueError('A2 must be appended after all 39,383 original canonical cases')
    if hashlib.sha256(('\n'.join(lines[:39385]) + '\n').encode('utf-8')).hexdigest() != PREVIOUS_SHA:
        raise ValueError('Windows-accepted 39,383 Oracle cases changed')
    if len(actual.get(('x86_32_a2', 'p'), [])) != 206 or len(actual.get(('x86_32_a2', 'n'), [])) != 164:
        raise ValueError('A2 family missing from canonical Oracle')
    new_db_rows = [line for line in original if line.split('|')[2] == 'x86_32_db']
    previous_all = [line for line in original if line.split('|')[2] != 'x86_32_db']
    previous_db_bytes = ('\n'.join(lines[:2] + previous_all) + '\n').encode('utf-8')
    if len(new_db_rows) != 170 or len(previous_all) != 39213 or hashlib.sha256(previous_db_bytes).hexdigest() != '7a02c78b5c3fec7def7602bb0da893fb69c6fd9f6a23a0b0e15bc8e8fd96100e':
        raise ValueError('Last Windows-accepted 39,213 Oracle rows cannot be reconstructed byte-for-byte')
    moved = set()
    positions = set()
    for item in migrated['migrations']:
        raw = bytes.fromhex(item['hex']).hex()
        pos_line = f"64|p|crypto64|{raw}|{item['mnemonic']}|0|-|-"
        if (raw in moved or item['original_index'] in positions or item['mnemonic'] not in ('vpdpbssd', 'vpdpbssds') or
                not item['original_case_line'].startswith(f'64|n|neural|{raw}|-') or previous_all.count(pos_line) != 1):
            raise ValueError('Invalid migrated VNNI-INT8 instruction or duplicate byte sequence')
        moved.add(raw)
        positions.add(item['original_index'])
        previous_all.remove(pos_line)
    if moved != {bytes.fromhex(case['hex']).hex() for case in json.loads((ROOT/'disasm_crypto64_golden.json').read_text(encoding='utf-8'))['cases'][-16:]}:
        raise ValueError('The 16 migrated bytes must be appended to the x64 crypto positive fixtures')
    for item in sorted(migrated['migrations'], key=lambda x: x['original_index']):
        previous_all.insert(item['original_index'], item['original_case_line'])
    previous_sha = hashlib.sha256(('\n'.join(lines[:2] + previous_all) + '\n').encode('utf-8')).hexdigest()
    if len(previous_all) != 39213 or previous_sha != migrated['previous_corpus_sha256']:
        raise ValueError('Previous Windows-tested 39,213 Oracle cases cannot be reconstructed byte-for-byte')
    previous_crypto = [line for line in previous_all if line.split('|')[2] not in ('crypto64', 'x86_32_crypto')]
    previous_crypto_bytes = ('\n'.join(lines[:2] + previous_crypto) + '\n').encode('utf-8')
    if len(previous_crypto) != 38423 or hashlib.sha256(previous_crypto_bytes).hexdigest() != WINDOWS_SHA:
        raise ValueError('Windows-accepted 38,423 reference rows cannot be restored byte-for-byte')
    modern = json.loads((ROOT / 'decoder_oracle_modern64_migration.json').read_text(encoding='utf-8'))
    if modern.get('version') != 1 or modern.get('baseline_sha256') != ACCEPTED_SHA:
        raise ValueError('Modern x64 migration manifest was changed')
    accepted = [line for line in previous_crypto if line.split('|')[2] != 'modern64']
    replaced = [i for i, line in enumerate(accepted, 2) if line.startswith(modern['replacement_prefix'])]
    if replaced != [modern['original_index']]:
        raise ValueError('Original invalid REP RDRAND case was not migrated exactly once')
    accepted[replaced[0] - 2] = modern['original_case_line']
    previous_bytes = ('\n'.join(lines[:2] + accepted) + '\n').encode('utf-8')
    if len(accepted) != 37874 or hashlib.sha256(previous_bytes).hexdigest() != ACCEPTED_SHA:
        raise ValueError('The Windows-accepted 37,874 reference rows cannot be restored byte-for-byte')
    previous = [line for line in accepted if line.split('|')[2] != 'x86_32_system']
    for entry in migrations['migrations']:
        if entry['line'].split('|')[1] != 'n' or entry['line'] in previous:
            raise ValueError('Migrated reference must have been a removed negative case')
        previous.insert(entry['original_index'], entry['line'])
    older = ('\n'.join(lines[:2] + previous) + '\n').encode('utf-8')
    if len(previous) != 37553 or hashlib.sha256(older).hexdigest() != migrations['previous_corpus_sha256'] or migrations['previous_corpus_sha256'] != '5733edb34b78faf8ed8c258a8474761f6b37de35073e2ed91e167c394d4911b8':
        raise ValueError('The original 37,553 reference rows cannot be restored byte-for-byte')
    baseline = [line for line in previous if line.split('|')[2] not in ('x86_32_amd', 'rtm64')]
    original = ('\n'.join(lines[:2] + baseline) + '\n').encode('utf-8')
    if len(baseline) != 36949 or hashlib.sha256(original).hexdigest() != BASELINE_SHA:
        raise ValueError('Original 36,949 reference records were changed')
    if len(actual.get(('x86_32_amd', 'p'), [])) != 327 or len(actual.get(('x86_32_amd', 'n'), [])) != 246:
        raise ValueError('x86-32 AMD family is missing from canonical Oracle')
    if len(actual.get(('rtm64', 'p'), [])) != 17 or len(actual.get(('rtm64', 'n'), [])) != 14:
        raise ValueError('x86-64 RTM family is missing from canonical Oracle')
    if len(actual.get(('x86_32_system', 'p'), [])) != 283 or len(actual.get(('x86_32_system', 'n'), [])) != 75:
        raise ValueError('x86-32 system family size changed')
    if len(actual.get(('modern64', 'p'), [])) != 505 or len(actual.get(('modern64', 'n'), [])) != 44:
        raise ValueError('Modern x64 family size changed')
    if len(actual.get(('crypto64', 'p'), [])) != 396 or len(actual.get(('crypto64', 'n'), [])) != 31 or len(actual.get(('x86_32_crypto', 'p'), [])) != 348 or len(actual.get(('x86_32_crypto', 'n'), [])) != 31:
        raise ValueError('Key Locker / VNNI-INT8-INT16 extension family size changed')
    if len(actual.get(('x86_32_db', 'p'), [])) != 157 or len(actual.get(('x86_32_db', 'n'), [])) != 13:
        raise ValueError('Database32 family is missing from canonical Oracle')
    if counts != Counter({('32', 'p'): 13599, ('32', 'n'): 6429, ('64', 'p'): 6356, ('64', 'n'): 13369}):
        raise ValueError(f'Unexpected counts: {counts}')
    dpr = (ROOT / 'NativeAsmDecoderOracle.dpr').read_text(encoding='utf-8-sig')
    cap = (ROOT / 'NativeAsm.Oracle.Capstone.pas').read_text(encoding='utf-8-sig')
    dproj = (ROOT / 'NativeAsmDecoderOracle.dproj').read_text(encoding='utf-8-sig')
    for key in ('TNativeAsmDisassembler.DecodeOne(', 'Item.IsData', 'Item.OperandText', 'Item.Size',
                'Cached.Mnemonic', 'NativeExpected', 'CapstoneOnly', 'NativeOnly', 'StrictOperands',
                'OperandFormatOnly', 'OperandUnresolved', 'OperandsCanonicallyEqual', 'MatchesLogFilter',
                "LogResult('OPERANDS_FORMAT'", "LogResult('OPERANDS_UNRESOLVED'", "--selftest-operands",
                "--strict-canonical-operands", "Operand canonicalization self-test: 15 passed",
                '--log-filter=', 'Oracle log filter self-test: 14 passed',
                'PrintFamilies;', "if Is32 then Mode := dm32 else Mode := dm64"):
        if key not in dpr:
            raise ValueError(f'Required decoder test contract missing: {key}')
    if "if not MatchesLogFilter(LogFilter, Category) then Exit;" not in dpr or dpr.index("if not MatchesLogFilter(LogFilter, Category) then Exit;") > dpr.index('if LogCount >= MaxLog then Exit;'):
        raise ValueError('Diagnostic filter must precede the log quota')
    for name in ('all', 'diagnostic', 'unresolved', 'mnemonic', 'format'):
        if f"CheckLogFilter('{name}'" not in dpr:
            raise ValueError('Log filter self-test missing: ' + name)
    for name in ('NATIVE_EXPECTATION', 'MNEMONIC', 'LENGTH', 'OPERANDS_UNRESOLVED'):
        if f"CheckLogFilter('diagnostic', '{name}', True)" not in dpr:
            raise ValueError('Diagnostic filter must allow: ' + name)
    if "CheckLogFilter('diagnostic', 'OPERANDS_FORMAT', False)" not in dpr:
        raise ValueError('Diagnostic filter must skip format-only differences')
    for key in ('MnemonicPrefixEquivalent(', 'PrefixEquivalent: Int64;', 'Prefix mnemonic self-test: 7 passed',
                "MnemonicPrefixEquivalent(Item, Ref.Mnemonic)", 'prefix_equivalent=', "Item.Text) + ' size='"):
        if key not in dpr:
            raise ValueError('Prefix semantic comparison contract missing: ' + key)
    if 'PrefixSelfTest;' not in dpr or 'Inc(Stats[Is32].PrefixEquivalent)' not in dpr:
        raise ValueError('Prefix equivalence not tested or counted')
    for key in ('MnemonicPresentationAlias(', 'OperandPresentationAlias(', 'MnemonicAlias: Int64;',
                'OperandAlias: Int64;', "LogResult('MNEMONIC_ALIAS'", "LogResult('OPERANDS_ALIAS'",
                'SemanticAliasSelfTest;', 'Semantic alias self-test: 18 passed',
                "CheckLogFilter('diagnostic', 'MNEMONIC_ALIAS', False)",
                "CheckLogFilter('diagnostic', 'OPERANDS_ALIAS', False)",
                "Item.Mnemonic := 'clrssbsy';",
                "Item.Mnemonic := 'lar';", "Item.Mnemonic := 'frstor';"):
        if key not in dpr:
            raise ValueError('Semantic alias evidence or false-positive guard missing: ' + key)
    for key in ('Inc(Stats[Is32].MnemonicAlias)', 'Inc(Stats[Is32].OperandAlias)',
                'Inc(MnemonicAlias, S.MnemonicAlias - Before.MnemonicAlias)',
                'Inc(OperandAlias, S.OperandAlias - Before.OperandAlias)',
                'mnemonic_alias=', 'operand_alias='):
        if key not in dpr:
            raise ValueError('Alias classification counter missing: ' + key)
    if 'Inc(Stats[Is32].OperandDiff);' not in dpr or 'Inc(Stats[Is32].OperandFormatOnly);' not in dpr or 'Inc(Stats[Is32].OperandUnresolved);' not in dpr:
        raise ValueError('Operand comparison counters or original raw comparison missing')
    if 'StrictOperands and (Stats[True].OperandDiff + Stats[False].OperandDiff > 0)' not in dpr:
        raise ValueError('Original strict raw operand comparison removed')
    for example in ("'mm2, qword ptr [rax+$10]'", "'XMM5, XMMWORD PTR FS:[EDX + EAX*8 + 0x24], 115'",
                    "'eax, [rax+rcx*4]'", "'eax, [rax+rcx*8]'", "'eax, fs:[rax]'", "'eax, gs:[rax]'",
                    "'eax, $FFFFFFFFFFFFFFFF'", "'eax, -1'"):
        if example not in dpr:
            raise ValueError('Operand canonicalization regression pair missing: ' + example)
    for key in ('FGetVersion', "Major <> 6", "Minor <> 0", 'PWord(NativeUInt(Raw) + 24)^',
                'NativeUInt(Raw) + 50', 'NativeUInt(Raw) + 82', 'FDisasm(', 'FFree(', 'cs_open failed'):
        if key not in cap:
            raise ValueError(f'Capstone ABI guard missing: {key}')
    for field, export in (('FOpen', 'cs_open'), ('FClose', 'cs_close'), ('FDisasm', 'cs_disasm'),
                          ('FFree', 'cs_free'), ('FGetVersion', 'cs_version')):
        if f"@{field} := GetProcAddress(FLibrary, '{export}');" not in cap:
            raise ValueError(f'Capstone export binding missing or incompatible: {field}')
    if '<TargetedPlatforms>2</TargetedPlatforms>' not in dproj or 'NativeAsm.Oracle.Capstone.pas' not in dproj:
        raise ValueError('Delphi Win64 project wiring changed')
    for path in [ROOT / 'NativeAsmDecoderOracle.dpr', ROOT / 'NativeAsm.Oracle.Capstone.pas', ROOT / 'NativeAsmDecoderOracle.dproj']:
        raw = path.read_bytes()
        if raw.replace(b'\r\n', b'').find(b'\n') >= 0:
            raise ValueError(f'Non-CRLF Delphi file: {path}')
        if max(map(len, raw.splitlines()), default=0) > 1023:
            raise ValueError(f'DCC64 Pascal line limit exceeded: {path}')
    if expected_sha and hashlib.sha256(corpus.read_bytes()).hexdigest() != EXPECTED_SHA:
        raise ValueError('Capstone reference corpus SHA-256 mismatch')
    return {'cases': len(lines) - 2, 'positive': counts[('32', 'p')] + counts[('64', 'p')],
            'negative': counts[('32', 'n')] + counts[('64', 'n')],
            'capstone_not_decoded': {f'{k[0]}_{k[1]}': v for k, v in sorted(unavailable.items())},
            'family_count': len({k[0] for k in actual}), 'sha256': hashlib.sha256(corpus.read_bytes()).hexdigest()}


def check(corpus: Path = CASE_FILE, expected_sha: bool = True) -> dict:
    from generate_decoder_oracle_p1_migration import migration, transform
    content = corpus.read_bytes()
    meta = migration()
    if expected_sha and hashlib.sha256(content).hexdigest() != meta['migrated_sha256']:
        raise ValueError('Migrated P1 corpus SHA-256 mismatch')
    previous = transform(content, reverse=True, strict=expected_sha)
    with tempfile.TemporaryDirectory() as folder:
        legacy = Path(folder) / 'legacy.tsv'
        legacy.write_bytes(previous)
        result = check_legacy(legacy, expected_sha)
    result['positive'] += len(meta['migrations'])
    result['negative'] -= len(meta['migrations'])
    result['sha256'] = hashlib.sha256(content).hexdigest()
    result['migrated_positive'] = len(meta['migrations'])
    result['historical_sha256'] = meta['base_sha256']
    return result


def mutation_checks() -> int:
    rows = CASE_FILE.read_text(encoding='utf-8').splitlines()
    first = rows[2].split('|')
    cases = {
        'wrong_mode': '|'.join(['32' if first[0] == '64' else '64'] + first[1:]),
        'wrong_expected_mnemonic': '|'.join(first[:4] + ['bogus_mnemonic'] + first[5:]),
        'invalid_hex': '|'.join(first[:3] + ['0g'] + first[4:]),
        'invalid_oracle_length': '|'.join(first[:5] + ['16'] + first[6:]),
        'inconsistent_oracle_label': '|'.join(first[:6] + ['-'] + first[7:]),
    }
    rejected = 0
    with tempfile.TemporaryDirectory() as temp:
        path = Path(temp) / 'mutation.tsv'
        for name, replacement in cases.items():
            changed = list(rows)
            changed[2] = replacement
            path.write_text('\n'.join(changed) + '\n', encoding='utf-8')
            try:
                check(path, False)
            except ValueError:
                rejected += 1
            else:
                raise AssertionError('Mutation not rejected: ' + name)
        index = next(i for i, line in enumerate(rows) if line.startswith('64|p|isa|660fc7f0|rdrand|'))
        changed = list(rows)
        fields = changed[index].split('|')
        fields[4] = 'rdrand_ax'
        changed[index] = '|'.join(fields)
        path.write_text('\n'.join(changed) + '\n', encoding='utf-8')
        try:
            check(path, False)
        except ValueError:
            rejected += 1
        else:
            raise AssertionError('ISA label instead of mnemonic not rejected')
        path.write_text('\n'.join(rows[:2] + rows[3:]) + '\n', encoding='utf-8')
        try:
            check(path, False)
        except ValueError:
            rejected += 1
        else:
            raise AssertionError('Missing corpus case not rejected')
    return rejected


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument('--selftest', action='store_true')
    args = parser.parse_args()
    result = check()
    if args.selftest:
        result['rejected_mutations'] = mutation_checks()
    print(json.dumps(result, indent=2))
    return 0


if __name__ == '__main__':
    raise SystemExit(main())
