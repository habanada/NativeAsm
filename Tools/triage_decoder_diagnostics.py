import argparse
import csv
import re
from collections import Counter
from pathlib import Path

KINDS = {'LENGTH', 'MNEMONIC', 'OPERANDS_UNRESOLVED', 'OPERANDS_FORMAT', 'NATIVE_EXPECTATION'}


def parse_line(line):
    fields = line.rstrip('\r\n').split('\t')
    if len(fields) != 6:
        match = re.match(r'^\s*(32|64)\s+(\w+)\s+(\w+)\s+([0-9A-Fa-f]+)\s+(.*)$', line)
        if not match:
            return None
        tail = re.match(r'^(.*?size=\d+)\s+(.+size=\d+)\s*$', match.group(5))
        if not tail:
            return None
        fields = [*match.group(1, 2, 3, 4), *tail.groups()]
    if fields[0] not in ('32', '64') or fields[2] not in KINDS or not re.fullmatch('[0-9A-Fa-f]+', fields[3]):
        return None
    return fields


def classify(row):
    mode, family, kind, code, native, reference = row
    op = native.split(' ', 1)[0].lower()
    other = reference.split(' ', 1)[0].lower()
    if kind == 'LENGTH':
        return 'CHECK_LENGTH'
    if kind == 'NATIVE_EXPECTATION':
        return 'CHECK_NATIVE_EXPECTATION'
    if op in ('punpcklbw', 'punpcklwd', 'punpckldq') and 'mm' in native and 'qword ptr' in native and 'dword ptr' in reference and any(code.upper().startswith(prefix + op) for prefix in ('', '64', '67') for op in ('0F60', '0F61', '0F62')):
        return 'CONFIRMED_NATIVE_MMX_M32_WIDTH'
    if op in ('clrssbsy', 'rstorssp') and 'qword ptr' in native and 'dword ptr' in reference:
        return 'CONFIRMED_REFERENCE_CET_M64_WIDTH'
    if kind == 'MNEMONIC':
        if (op, other) in {('fucomip', 'fucompi'), ('fcomip', 'fcompi'), ('pushad', 'pushal'), ('popad', 'popal'), ('xlat', 'xlatb'), ('jmp', 'ljmp'), ('call', 'lcall')}:
            return 'MNEMONIC_ALIAS'
        if op in ('cmpps', 'cmppd', 'cmpss', 'cmpsd') and other == 'cmpeq' + op[3:] and ', $00' in native:
            return 'SIMD_COMPARE_PREDICATE_ALIAS'
        if other in ('lock', 'rep', 'repe', 'repne'):
            return 'PREFIX_RENDERING_DIFFERENCE'
        return 'REVIEW_MNEMONIC'
    if 'st(0),' in native and 'st(0),' not in reference and op.startswith('f'):
        return 'X87_IMPLICIT_ST0_NOTATION'
    if 'tbyte ptr' in native and 'xword ptr' in reference:
        return 'X87_80BIT_SIZE_ALIAS'
    if (op, other) in {('fucomip', 'fucompi'), ('fcomip', 'fcompi')}:
        return 'X87_MNEMONIC_ALIAS_AND_OPERANDS'
    if op in ('cmpps', 'cmppd', 'cmpss', 'cmpsd') and other == 'cmpeq' + op[3:] and ', $00' in native:
        return 'SIMD_COMPARE_PREDICATE_ALIAS'
    if op == 'sha256rnds2' and reference.endswith(', xmm0 size=' + reference.rsplit('size=', 1)[-1]):
        return 'IMPLICIT_SHA_XMM0_NOTATION'
    if op == 'xchg' and other == 'xchg':
        return 'XCHG_OPERAND_ORDER'
    if op in ('lar', 'lsl') and (', ' in native) and (', ' in reference):
        return 'REVIEW_LAR_LSL_REGISTER_WIDTH'
    if op in ('fldenv', 'fnstenv', 'frstor', 'fnsave'):
        return 'REVIEW_X87_ENVIRONMENT_SIZE'
    if 'ptr ' in native and ('ptr ' not in reference or 'ptr [' in reference and not re.search(r'(?:byte|word|dword|qword|xmmword|xword|fword|tbyte|m512byte) ptr', reference)):
        return 'REVIEW_OMITTED_MEMORY_SIZE'
    if op in ('clflush', 'clflushopt', 'clwb', 'prefetchw', 'prefetchnta', 'prefetcht0', 'prefetcht1', 'prefetcht2', 'invlpg', 'xsave', 'xrstor', 'xsaveopt', 'xsavec', 'xsaves', 'xrstors'):
        return 'REVIEW_ARCHITECTURAL_MEMORY_OPERAND'
    if op == 'push' and '-1' in reference:
        return 'REVIEW_SIGN_EXTENDED_IMMEDIATE'
    if op == 'mov' and (native.startswith('mov fs,') or native.startswith('mov es,')):
        return 'REVIEW_SEGMENT_REGISTER_OPERAND'
    if other in ('lock', 'rep', 'repe', 'repne'):
        return 'PREFIX_RENDERING_DIFFERENCE'
    return 'REVIEW_OTHER'


def selftest():
    samples = [
        (('32', 'x86_32_simd', 'OPERANDS_UNRESOLVED', '0F6000', 'punpcklbw mm0, qword ptr [eax] size=3', 'punpcklbw mm0, dword ptr [eax] size=3'), 'CONFIRMED_NATIVE_MMX_M32_WIDTH'),
        (('64', 'x87_cet', 'OPERANDS_UNRESOLVED', 'F30FAE30', 'clrssbsy qword ptr [rax] size=4', 'clrssbsy dword ptr [rax] size=4'), 'CONFIRMED_REFERENCE_CET_M64_WIDTH'),
        (('32', 'x86_32_extended', 'OPERANDS_UNRESOLVED', 'D8C1', 'fadd st(0), st(1) size=2', 'fadd st(1) size=2'), 'X87_IMPLICIT_ST0_NOTATION'),
        (('32', 'x86_32_simd', 'MNEMONIC', '0FC2C100', 'cmpps xmm0, xmm1, $00 size=4', 'cmpeqps xmm0, xmm1 size=4'), 'SIMD_COMPARE_PREDICATE_ALIAS'),
        (('64', 'isa', 'OPERANDS_UNRESOLVED', '0F38CBCA', 'sha256rnds2 xmm1, xmm2 size=4', 'sha256rnds2 xmm1, xmm2, xmm0 size=4'), 'IMPLICIT_SHA_XMM0_NOTATION'),
        (('32', 'x86_32', 'MNEMONIC', 'F00108', 'add dword ptr [eax], ecx size=3', 'lock add dword ptr [eax], ecx size=3'), 'PREFIX_RENDERING_DIFFERENCE'),
        (('32', 'x86_32', 'OPERANDS_UNRESOLVED', 'AB', 'fake eax size=1', 'fake ecx size=1'), 'REVIEW_OTHER'),
    ]
    for row, expected in samples:
        assert classify(row) == expected, (row, classify(row), expected)
    assert parse_line('32\tx86_32_simd\tOPERANDS_UNRESOLVED\t0F6000\tpunpcklbw mm0 size=3\tpunpcklbw mm0 size=3') is not None
    assert parse_line('unrelated log message') is None
    print('Diagnostic triage self-test: 9 passed')


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('--input', type=Path)
    parser.add_argument('--output', type=Path)
    parser.add_argument('--selftest', action='store_true')
    args = parser.parse_args()
    if args.selftest:
        selftest()
    if not args.input:
        return
    rows = [row for line in args.input.read_text(encoding='utf-8-sig').splitlines() if (row := parse_line(line))]
    if not rows:
        raise ValueError('No diagnostic records found')
    counts = Counter(classify(row) for row in rows)
    if args.output:
        with args.output.open('w', newline='', encoding='utf-8') as f:
            writer = csv.writer(f, delimiter='\t')
            writer.writerow(('mode', 'family', 'kind', 'bytes', 'classification', 'native', 'capstone'))
            writer.writerows((*row[:4], classify(row), *row[4:]) for row in rows)
    print('Diagnostic records:', len(rows))
    for category, count in counts.most_common():
        print(f'  {category}: {count}')


if __name__ == '__main__':
    main()
