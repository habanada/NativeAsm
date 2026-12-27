from __future__ import annotations
import argparse
import json
import re
import subprocess
import tempfile
from collections import Counter
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
TOOLS = ROOT / 'Tools'
DATA = TOOLS / 'a2_descriptor_probe_cases.json'
CANONICAL = TOOLS / 'decoder_oracle_corpus.tsv'
DEFAULT_ORACLE = ROOT / 'Bin/Win64/Release/Tools/NativeAsmDecoderOracle.exe'


def validate() -> dict:
    data = json.loads(DATA.read_text(encoding='utf-8'))
    assert data['version'] == 1 and data['mode'] == 'x86-32'
    positives, negatives = data['positive'], data['negative']
    assert len(positives) == 206 and len(negatives) == 164
    assert [c['id'] for c in positives] == list(range(len(positives)))
    assert [c['id'] for c in negatives] == list(range(len(negatives)))
    assert len({c['mnemonic'] for c in positives}) == 76
    assert {c['database'] for c in positives} == {'Core', 'SIMD', 'AVX'}
    all_codes = [bytes.fromhex(c['hex']) for c in positives + negatives]
    assert len(set(all_codes)) == len(all_codes)
    assert all(2 <= len(code) <= 15 for code in all_codes)
    assert all(c['capstone_size'] == len(bytes.fromhex(c['hex'])) and c['capstone_mnemonic'] == c['mnemonic'] for c in positives)
    assert all(c['reason'] == 'truncated_instruction' for c in negatives)
    indexed = {c['asm']: bytes.fromhex(c['hex']) for c in positives}
    assert all(bytes.fromhex(c['hex']) == indexed[c['source_asm']][:-1] for c in negatives)
    canonical = {parts[3]: (parts[1], parts[4]) for line in CANONICAL.read_text(encoding='utf-8').splitlines() if line and not line.startswith('#') for parts in [line.split('|')]}
    reference = {bytes.fromhex(c['hex']).hex(): ('p', c['mnemonic']) for c in positives}
    reference.update({bytes.fromhex(c['hex']).hex(): ('n', '-') for c in negatives})
    present = {key for key in reference if key in canonical}
    assert not present or (len(present) == len(reference) and all(canonical[key] == value for key, value in reference.items())), 'A2 probe is only partly or inconsistently integrated into the canonical oracle'
    return data


def check_external(data: dict, capstone: Path | None) -> None:
    positives, negatives = data['positive'], data['negative']
    with tempfile.TemporaryDirectory() as td:
        p = Path(td)
        (p / 'a2.s').write_text('.intel_syntax noprefix\n.code32\n.text\n' + ''.join(f'case_{i}:\n  {c["asm"]}\n' for i, c in enumerate(positives)) + f'case_{len(positives)}:\n', encoding='ascii')
        subprocess.run(['as', '--32', '-o', str(p / 'a2.o'), str(p / 'a2.s')], check=True, capture_output=True, text=True)
        subprocess.run(['objcopy', '-O', 'binary', '-j', '.text', str(p / 'a2.o'), str(p / 'a2.bin')], check=True, capture_output=True, text=True)
        symbols = subprocess.check_output(['nm', '-n', str(p / 'a2.o')], text=True)
        offsets = {int(i): int(pos, 16) for pos, i in re.findall(r'^([0-9a-f]+)\s+\w\s+case_(\d+)\s*$', symbols, re.M)}
        assert len(offsets) == len(positives) + 1
        listing = subprocess.check_output(['objdump', '-d', '-w', '-Mintel', str(p / 'a2.o')], text=True)
        found = {int(pos, 16): (bytes.fromhex(raw), name) for pos, raw, name in re.findall(r'^\s*([0-9a-f]+):\s+((?:[0-9a-f]{2}\s+)+)\s+([a-z][a-z0-9]*)\b', listing, re.M)}
        blob = (p / 'a2.bin').read_bytes()
        for i, case in enumerate(positives):
            expected = bytes.fromhex(case['hex'])
            assert blob[offsets[i]:offsets[i+1]] == expected, (i, case['asm'])
            assert found.get(offsets[i]) == (expected, case['mnemonic']), (i, case['asm'])
    if capstone:
        from generate_decoder_oracle_corpus import Capstone6Reference
        reference = Capstone6Reference(capstone)
        try:
            for case in positives:
                assert reference.decode(32, bytes.fromhex(case['hex'])) == (case['capstone_size'], case['capstone_mnemonic'], case['capstone_operands']), case['asm']
            for case in negatives:
                assert reference.decode(32, bytes.fromhex(case['hex']))[0] == 0, case['source_asm']
        finally:
            reference.close()
    print(f'Independent references: GNU as/objdump {len(positives)}/{len(positives)}; Capstone checked: {bool(capstone)}')


def corpus_lines(data: dict) -> list[str]:
    lines = ['# NativeASM A2 temporary descriptor probe; not the canonical oracle corpus', '# mode|p/n|family|hex|mnemonic|capstone_size|capstone_mnemonic|capstone_operands']
    for c in data['positive']:
        lines.append(f'32|p|a2_{c["database"].lower()}|{bytes.fromhex(c["hex"]).hex()}|{c["mnemonic"]}|{c["capstone_size"]}|{c["capstone_mnemonic"]}|{c["capstone_operands"]}')
    for c in data['negative']:
        lines.append(f'32|n|a2_{c["database"].lower()}|{bytes.fromhex(c["hex"]).hex()}|-|0|-|-')
    return lines


def classify(case: dict, failed: dict, kind: str) -> str:
    if not failed:
        return 'pass'
    if kind == 'n':
        return 'accepted_negative'
    native = failed['native'].lower()
    if native == 'db':
        return 'data_fallback'
    size_match = re.search(r'\bsize=(\d+)\b', native)
    if not size_match or int(size_match.group(1)) != len(bytes.fromhex(case['hex'])):
        return 'wrong_length'
    return 'wrong_mnemonic'


def run(data: dict, oracle: Path, output: Path) -> int:
    if not oracle.is_file():
        raise FileNotFoundError(f'Win64 Release Oracle not found: {oracle}')
    output.mkdir(parents=True, exist_ok=True)
    corpus = output / 'a2_probe_runtime.tsv'
    log = output / 'a2_oracle_diagnostics.tsv'
    output_log = output / 'a2_oracle_console.log'
    corpus.write_text('\n'.join(corpus_lines(data)) + '\n', encoding='utf-8')
    cmd = [str(oracle), f'--corpus={corpus.resolve()}', '--mode=32', '--log-filter=diagnostic', '--maxlog=10000', f'--log={log.resolve()}']
    proc = subprocess.run(cmd, cwd=str(ROOT), stdout=subprocess.PIPE, stderr=subprocess.STDOUT, text=True, encoding='utf-8', errors='replace')
    output_log.write_text(proc.stdout, encoding='utf-8')
    if proc.returncode not in (0, 2):
        raise RuntimeError(f'Oracle exit {proc.returncode}, inspect {output_log}')
    failures, unresolved = {}, {}
    for line in (log.read_text(encoding='utf-8-sig').splitlines() if log.exists() else []):
        parts = line.split('\t')
        if len(parts) < 6 or parts[0] != '32':
            continue
        if parts[2] == 'NATIVE_EXPECTATION':
            failures[parts[3].lower()] = {'native': parts[4], 'expected': parts[5]}
        elif parts[2] == 'OPERANDS_UNRESOLVED':
            unresolved[parts[3].lower()] = {'native': parts[4], 'reference': parts[5]}
    match = re.search(r'native_expectations:\s+pass=(\d+)\s+fail=(\d+)', proc.stdout)
    total = len(data['positive']) + len(data['negative'])
    if not match or int(match.group(1)) + int(match.group(2)) != total or int(match.group(2)) != len(failures):
        raise RuntimeError(f'Oracle output incomplete; inspect {output_log}')
    records = []
    for kind, cases in (('p', data['positive']), ('n', data['negative'])):
        for case in cases:
            raw = bytes.fromhex(case['hex']).hex()
            failed = failures.get(raw)
            records.append({'kind': kind, 'id': case['id'], 'database': case['database'], 'asm': case.get('asm', case.get('source_asm')), 'hex': case['hex'], 'expected': case.get('mnemonic', 'db'), 'status': classify(case, failed, kind), 'native': failed['native'] if failed else '', 'operand_unresolved': unresolved.get(raw)})
    counts = Counter(r['status'] for r in records)
    groups = {name: dict(Counter(r['status'] for r in records if r['database'] == name)) for name in ('Core', 'SIMD', 'AVX')}
    summary = {'mode': 'x86-32', 'total': total, 'positive': len(data['positive']), 'negative': len(data['negative']), 'oracle_exit': proc.returncode, 'status': dict(counts), 'by_database': groups, 'unresolved_operands': len(unresolved), 'cases': records}
    (output / 'a2_probe_results.json').write_text(json.dumps(summary, indent=2, ensure_ascii=False) + '\n', encoding='utf-8')
    detail = [f'# NativeASM A2: active x86-32 descriptor probe', '', f'Positive cases: {len(data["positive"])}; negative cases: {len(data["negative"])}; total {total}.', f'Passed: {counts["pass"]}; unrecognised encodings: {counts["data_fallback"]}; wrong length: {counts["wrong_length"]}; wrong mnemonic: {counts["wrong_mnemonic"]}; unerwartet akzeptierte negative cases: {counts["accepted_negative"]}.', f'Unresolved operand comparisons: {len(unresolved)}.', '', '## Results per database', '', '| DB | Passed | Failed |', '|---|---:|---:|']
    for db in ('Core', 'SIMD', 'AVX'):
        n = sum(1 for r in records if r['database'] == db)
        passed = groups[db].get('pass', 0)
        detail.append(f'| {db} | {passed} | {n-passed} |')
    detail.extend(['', '## Failed forms', '', '| DB | Type | Assembly | Bytes | Result | NativeASM |', '|---|---|---|---|---|---|'])
    for r in records:
        if r['status'] != 'pass':
            detail.append(f'| {r["database"]} | {r["kind"]} | `{r["asm"]}` | `{r["hex"]}` | {r["status"]} | `{r["native"]}` |')
    if all(r['status'] == 'pass' for r in records):
        detail.append('| - | - | - | - | All probes passed | - |')
    detail.extend(['', 'The temporary probe corpus exists only under `build/A2Probe`; the probe run does not change the canonical Oracle corpus.', ''])
    (output / 'A2_RESULT.md').write_text('\n'.join(detail), encoding='utf-8')
    print(f'A2 active coverage: {counts["pass"]}/{total} passed; {total-counts["pass"]} findings; operand differences {len(unresolved)}')
    print('Result:', output / 'A2_RESULT.md')
    print('Raw details:', output / 'a2_probe_results.json')
    return 0


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument('--oracle', type=Path, default=DEFAULT_ORACLE)
    parser.add_argument('--out', type=Path, default=ROOT / 'build/A2Probe')
    parser.add_argument('--check', action='store_true')
    parser.add_argument('--external', action='store_true')
    parser.add_argument('--capstone-lib', type=Path)
    args = parser.parse_args()
    data = validate()
    print(f'A2 fixture valid: {len(data["positive"])} GNU/Capstone-positive, {len(data["negative"])} truncated-negative candidates')
    if args.external:
        check_external(data, args.capstone_lib)
    if args.check:
        return 0
    return run(data, args.oracle, args.out)


if __name__ == '__main__':
    raise SystemExit(main())
