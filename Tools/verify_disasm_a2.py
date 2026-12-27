from __future__ import annotations
import argparse
import hashlib
import json
import re
import subprocess
import sys
from pathlib import Path
from verify_decoder_oracle import check as verify_oracle
from probe_a2_coverage import validate, check_external

ROOT = Path(__file__).resolve().parent.parent
TOOLS = ROOT / 'Tools'
BASE_SHA = 'bfab8ed3b403d0127b83ad5bf37daa14ce14d87bd34c00f020bb8461579d415f'


def verify(external: bool, capstone: Path | None) -> None:
    probe = validate()
    positive = json.loads((TOOLS/'disasm_x86_32_a2_golden.json').read_text(encoding='utf-8'))['cases']
    negative = json.loads((TOOLS/'disasm_x86_32_a2_negative.json').read_text(encoding='utf-8'))['cases']
    assert positive == probe['positive'] and negative == probe['negative']
    assert len(positive) == 206 and len(negative) == 164
    from generate_decoder_oracle_p1_migration import transform
    corpus = transform((TOOLS/'decoder_oracle_corpus.tsv').read_bytes(), reverse=True)
    prefix = b''.join(corpus.splitlines(keepends=True)[:39385])
    assert hashlib.sha256(prefix).hexdigest() == BASE_SHA
    assert verify_oracle()['cases'] == 39753
    unitpath = ROOT/'Tests/DUnitX/NativeAsm.Tests.Disassembler.X86_32_A2.pas'
    unit = unitpath.read_text(encoding='utf-8')
    assert len(re.findall(r'\[Test\] procedure ', unit)) == 24
    assert re.findall(r"  Check\('([a-f0-9 ]+)', '([a-z0-9]+)'\);", unit) == [(c['hex'], c['mnemonic']) for c in positive]
    assert re.findall(r"  CheckInvalid\('([a-f0-9 ]+)'\);", unit) == [c['hex'] for c in negative]
    dpr = (ROOT/'Tests/NativeAsmDUnitXTests.dpr').read_text(encoding='utf-8-sig')
    dproj = (ROOT/'Tests/NativeAsmDUnitXTests.dproj').read_text(encoding='utf-8-sig')
    assert dpr.count('NativeAsm.Tests.Disassembler.X86_32_A2') == 2
    assert dproj.count('NativeAsm.Tests.Disassembler.X86_32_A2') == 1
    for path in (unitpath, ROOT/'Tests/NativeAsmDUnitXTests.dpr', ROOT/'Tests/NativeAsmDUnitXTests.dproj'):
        raw = path.read_bytes()
        assert b'\r\n' in raw and b'\n' not in raw.replace(b'\r\n', b''), path
        assert max(map(len, raw.splitlines())) <= 1023, path
    assert (ROOT/'Tests/NativeAsmDUnitXTests.dproj').read_bytes().startswith(b'\xef\xbb\xbf')
    subprocess.run([sys.executable, str(TOOLS/'generate_disasm_a2_fixture.py'), '--check'], check=True)
    if external:
        check_external(probe, capstone)
    print('A2 canonical: 206 positives, 164 negatives, 24 DUnitX methods, 39383 old Oracle rows preserved')


def main() -> None:
    parser = argparse.ArgumentParser()
    parser.add_argument('--external', action='store_true')
    parser.add_argument('--capstone-lib', type=Path)
    args = parser.parse_args()
    verify(args.external, args.capstone_lib)


if __name__ == '__main__':
    main()
