from __future__ import annotations

import argparse
import functools
import json
import re
import struct
import tempfile
from pathlib import Path

from encoding_reference import assemble, require, run, statement, tool
from generate_evex_integer_family_tests import positive_cases as base_cases, negatives as base_negatives, pascal_op
import generate_evex_db

ROOT = Path(__file__).resolve().parents[1]
FAMILIES = (('vfmadd', 0x98), ('vfmsub', 0x9A), ('vfnmadd', 0x9C), ('vfnmsub', 0x9E), ('vfmaddsub', 0x96), ('vfmsubadd', 0x97))
ORDERS = ('132', '213', '231')
NAMES = tuple(family + order + suffix for family, _ in FAMILIES for order in ORDERS for suffix in ('ps', 'pd'))
PATTERNS = 10
FIRST_FORM = 543
FIRST_MNEMONIC = 71
GROUPS = ('FmaAllForms', 'FmaRegisterBanks', 'FmaMasks', 'FmaTupleBoundaries', 'FmaAddresses', 'FmaAliases', 'FmaRounding')


def element_size(name: str) -> int:
    require(name in NAMES, 'Unreviewed FMA mnemonic: ' + name)
    return 4 if name.endswith('ps') else 8


def reviewed() -> list[dict]:
    instructions, groups = generate_evex_db.parse_source(generate_evex_db.SOURCE.read_bytes())
    selected = instructions[FIRST_MNEMONIC:FIRST_MNEMONIC + len(NAMES)]
    require(tuple(i['mnemonic'] for i in selected) == NAMES, 'FMA mnemonic IDs changed')
    for n, item in enumerate(selected):
        require(item == dict(mnemonic=NAMES[n], extension='AVX512F', opcode=f'{FAMILIES[n // 6][1] + ((n // 2) % 3)*16:02X}', map='0F38', pp='66', w=n % 2, layout='rvm', broadcast_bits=32 << (n % 2), embedded_rounding=True, tuple='full', sae=False), 'Unreviewed FMA descriptor: ' + NAMES[n])
        require([g['vector_bits'] for g in groups if g['mnemonic'] == NAMES[n]] == [128, 256, 512], 'Incomplete packed FMA widths')
    return selected


def positive_cases() -> dict[str, list[tuple[str, int]]]:
    result = {key.replace('Family', 'Fma'): value for key, value in base_cases(NAMES, FIRST_FORM, element_size).items()}
    result['FmaRounding'] = []
    for n, name in enumerate(NAMES):
        for rounding in ('rn-sae', 'rd-sae', 'ru-sae', 'rz-sae'):
            for mask, zero in ((0, False), (1, False), (7, True)):
                decorators = (f'{{k{mask}}}' if mask else '') + ('{z}' if zero else '')
                result['FmaRounding'].append((f'{{evex}} {name} zmm17{decorators}, zmm18, zmm31, {{{rounding}}}', FIRST_FORM + n*9 + 6))
    return result


def negatives() -> dict:
    result = base_negatives(NAMES, element_size)
    for case in result['cases']:
        if case['name'].endswith('_rounding'):
            bits = int(case['name'].split('_')[-2])
            vector, memory = {128: ('xmm', 'xmmword'), 256: ('ymm', 'ymmword'), 512: ('zmm', 'zmmword')}[bits]
            name = case['name'].split('_')[0]
            case['asm'] = f'{{evex}} {name} {vector}1{{k1}}, {vector}2, {memory} ptr [rax], {{rn-sae}}'
    return result


def signs(n: int, lane: int) -> tuple[int, int]:
    family = n // 6
    return (-1 if family in (2, 3) else 1,
            -1 if family in (1, 3) or (family == 4 and lane % 2 == 0) or (family == 5 and lane % 2 == 1) else 1)


def float_bits(value: float, size: int) -> int:
    return int.from_bytes(struct.pack('<f' if size == 4 else '<d', value), 'little')


def input_lane(n: int, pattern: int, lane: int) -> tuple[int, int, int]:
    size = element_size(NAMES[n])
    frac, bias = (23, 127) if size == 4 else (52, 1023)
    sign = 1 << (size*8-1)
    one, inf = bias << frac, ((1 << (size*8-1-frac))-1) << frac
    ps, cs = signs(n, lane)
    if pattern == 0:
        a, b, c = [float_bits(v, size) for v in (lane + 2, 3 - 2*lane, 5 - 3*lane)]
    elif pattern == 1:
        a, b, c = one + 1, one - 2, one ^ (sign if ps == cs else 0)
    elif pattern == 2:
        a, b, c = one | (sign if lane & 2 else 0), one, (bias-frac-1) << frac
    elif pattern == 3:
        a, b, c = inf-1, one+(1 << frac), one
    elif pattern == 4:
        a, b, c = 1 << frac, 1 << frac, 0
    elif pattern == 5:
        a, b, c = sign if lane & 1 else 0, one, sign if lane & 2 else 0
    elif pattern == 6:
        a, b, c = 0, inf, one
    elif pattern == 7:
        a, b, c = inf, one, inf ^ (sign if ps == cs else 0)
    elif pattern == 8:
        a, b, c = 1, one, 0
    else:
        require(pattern == 9, 'Invalid FMA pattern')
        a, b, c = inf-1, one+(1 << frac), (inf-1) ^ (sign if ps == cs else 0)
    order = (n // 2) % 3
    return (a, c, b) if order == 0 else (b, a, c) if order == 1 else (c, a, b)


def arguments(n: int, d: int, l: int, r: int, lane: int) -> tuple[int, int, int]:
    order = (n // 2) % 3
    a, b, c = (d, r, l) if order == 0 else (l, d, r) if order == 1 else (l, r, d)
    ps, cs = signs(n, lane)
    sign = 1 << (element_size(NAMES[n])*8-1)
    return a ^ (sign if ps < 0 else 0), b, c ^ (sign if cs < 0 else 0)


def exact_fma(a: int, b: int, c: int, size: int, rc: int) -> tuple[int, int]:
    frac, bias, max_exp = (23, 127, 255) if size == 4 else (52, 1023, 2047)
    sign_bit = 1 << (size*8-1)
    inf = max_exp << frac
    def decode(value):
        exponent, fraction = (value >> frac) & max_exp, value & ((1 << frac)-1)
        require(exponent != max_exp or fraction == 0, 'NaN input is outside this reviewed FMA oracle corpus')
        mantissa = fraction if exponent == 0 else (1 << frac) | fraction
        return (-mantissa if value & sign_bit else mantissa), (exponent or 1)-bias-frac, exponent, fraction
    av, ae, ax, af = decode(a)
    bv, be, bx, bf = decode(b)
    cv, ce, cx, cf = decode(c)
    product_sign = bool((a ^ b) & sign_bit)
    add_sign = bool(c & sign_bit)
    if (ax == max_exp and bx == 0 and bf == 0) or (bx == max_exp and ax == 0 and af == 0) or ((ax == max_exp or bx == max_exp) and cx == max_exp and product_sign != add_sign):
        return sign_bit | inf | (1 << (frac-1)), 1
    flags = 2 if any(ex == 0 and part != 0 for ex, part in ((ax,af),(bx,bf),(cx,cf))) else 0
    if ax == max_exp or bx == max_exp:
        return inf | (sign_bit if product_sign else 0), flags
    if cx == max_exp:
        return c, flags
    exponent = min(ae+be, ce)
    value = (av*bv << (ae+be-exponent)) + (cv << (ce-exponent))
    if value == 0:
        negative = product_sign if av*bv == 0 and cv == 0 and product_sign == add_sign else rc == 1
        return sign_bit if negative else 0, flags
    negative, absolute = value < 0, abs(value)
    top = absolute.bit_length()-1+exponent
    unit = max(top-frac, 1-bias-frac)
    shift = unit-exponent
    q, rem = divmod(absolute, 1 << shift) if shift > 0 else (absolute << -shift, 0)
    if rem:
        increment = (rc == 0 and (rem*2 > (1 << shift) or (rem*2 == (1 << shift) and q & 1))) or (rc == 1 and negative) or (rc == 2 and not negative)
        q += int(increment)
    if q >= 1 << (frac+1):
        q >>= 1
        unit += 1
    if q >= 1 << frac and unit+frac+bias >= max_exp:
        infinity = rc == 0 or (rc == 1 and negative) or (rc == 2 and not negative)
        return (inf if infinity else inf-1) | (sign_bit if negative else 0), flags | 0x28
    if rem:
        flags |= 0x20
        if q < 1 << frac:
            flags |= 0x10
    output = q if q < 1 << frac else ((unit+frac+bias) << frac) | (q - (1 << frac))
    return output | (sign_bit if negative else 0), flags


@functools.lru_cache(maxsize=None)
def oracle(n: int, pattern: int, broadcast: bool, rc: int) -> tuple[tuple[int, ...], tuple[int, ...]]:
    size = element_size(NAMES[n])
    values, flags = [], []
    for lane in range(64 // size):
        d, l, r = input_lane(n, pattern, lane)
        if broadcast:
            r = input_lane(n, pattern, 0)[2]
        value, raised = exact_fma(*arguments(n,d,l,r,lane), size, rc)
        values.append(value)
        flags.append(raised)
    return tuple(values), tuple(flags)


def verify_oracle(folder: Path) -> None:
    rows, expected = [], []
    for n, name in enumerate(NAMES):
        size = element_size(name)
        for pattern in range(PATTERNS):
            for broadcast in (False, True):
                for rc in range(4):
                    values, flags = oracle(n,pattern,broadcast,rc)
                    for lane, (value, raised) in enumerate(zip(values,flags)):
                        d,l,r = input_lane(n,pattern,lane)
                        if broadcast: r = input_lane(n,pattern,0)[2]
                        a,b,c = arguments(n,d,l,r,lane)
                        rows.append(f'{size} {rc} {a:x} {b:x} {c:x}')
                        expected.append(f'{value:016x} {raised:02x}')
    payload = '\n'.join(rows)+'\n'
    for compiler in ('gcc', 'clang'):
        exe = folder / ('fma_oracle_'+compiler)
        run([tool(compiler), '-std=c11', '-O2', '-Wall', '-Wextra', '-Werror', '-fno-builtin', '-frounding-math', '-ffp-contract=off', '-mno-avx', '-mno-fma', str(ROOT/'Tests/References/evex_fma_oracle.c'), '-lm', '-o', str(exe)])
        actual = run([str(exe)], input=payload).stdout.splitlines()
        require(len(actual) == len(expected), 'Scalar FMA reference count')
        for i,(a,b) in enumerate(zip(actual,expected)):
            require(a == b, f'{compiler} scalar FMA oracle mismatch at {i}: {rows[i]} expected {b}, got {a}')
    require(exact_fma(0x3F800001,0x3F7FFFFE,0xBF800000,4,0) == (0xA8800000,0), 'Single fused cancellation anchor')
    require(exact_fma(0x3FF0000000000001,0x3FEFFFFFFFFFFFFE,0xBFF0000000000000,8,0) == (0xB970000000000000,0), 'Double fused cancellation anchor')
    print(f'Exact integer/dyadic oracle: {len(rows)} scalar bit/flag results match GCC and Clang libm fma/fmaf with all four rounding controls')


def runtime_data() -> str:
    lines = ['type', '  TFmaLaneValues = array[0..15] of UInt64;', '  TFmaInputs = record', '    Destination, Left, Right: TFmaLaneValues;', '  end;', '  TFmaResult = record', '    Values: TFmaLaneValues;', '    Raised: array[0..15] of Byte;', '  end;', 'const', f'  CFmaPatternCount = {PATTERNS};', f'  CFmaInputs: array[0..35, 0..{PATTERNS-1}] of TFmaInputs = (']
    def vector(values): return '('+', '.join(f'UInt64(${v:016X})' for v in list(values)+[0]*(16-len(values)))+')'
    for n in range(len(NAMES)):
        lines.append('    (')
        for pattern in range(PATTERNS):
            lanes = [input_lane(n,pattern,lane) for lane in range(64//element_size(NAMES[n]))]
            fields = ';\r\n       '.join(key+': '+vector([row[k] for row in lanes]) for k,key in enumerate(('Destination','Left','Right')))
            lines.append('      ('+fields+')'+(',' if pattern < PATTERNS-1 else ''))
        lines.append('    )'+(',' if n < len(NAMES)-1 else ''))
    lines.extend(['  );', f'  CFmaResults: array[0..{len(NAMES)*PATTERNS*8-1}] of TFmaResult = ('])
    for n in range(len(NAMES)):
        for pattern in range(PATTERNS):
            for broadcast in (False,True):
                for rc in range(4):
                    values, flags = oracle(n,pattern,broadcast,rc)
                    lines.append('    (Values: '+vector(values)+'; Raised: ('+', '.join(str(v) for v in list(flags)+[0]*(16-len(flags)))+')),')
    lines[-1]=lines[-1].rstrip(',')
    lines.extend(['  );',''])
    return '\r\n'.join(lines)


def outputs(folder: Path) -> dict[Path,bytes]:
    data = reviewed()
    verify_oracle(folder)
    cases = positive_cases()
    statements = [asm for group in cases.values() for asm,_ in group]
    encoded = iter(assemble(statements,folder,'fma_families'))
    old = json.loads(generate_evex_db.SOURCE.read_bytes())['instructions'][34:40]
    both = old + data
    metadata = [f"  Names: array[0..41] of string = ({', '.join(repr(i['mnemonic']) for i in both)});", f"  Opcodes: array[0..41] of Byte = ({', '.join('$'+i['opcode'] for i in both)});", '  MnemonicIds: array[0..41] of Integer = ('+', '.join(map(str,list(range(34,40))+list(range(71,107))))+');', '  FormStarts: array[0..41] of Integer = ('+', '.join(map(str,list(range(210,264,9))+list(range(543,867,9))))+');']
    golden=[]
    for group,rows in cases.items():
        golden.append(f'procedure TEvexArithmeticTests.{group};')
        for i,(asm,index) in enumerate(rows):
            if i%128==0:golden.extend([f'  procedure Part{i//128};','  begin'])
            _,name,ops,opts=statement(asm)
            byte_values=', '.join(f'${b:02X}' for b in next(encoded))
            op_values=', '.join(pascal_op(o) for o in ops)
            options=f"O({opts['mask']}, {str(opts['zero'])}, {str(opts['broadcast'])})"
            rounding=('', ', erNearest', ', erDown', ', erUp', ', erTruncate')[opts['rounding']]
            golden.append(f"    CheckBytes([{byte_values}], Encode({index}, '{name}', [{op_values}], {options}{rounding}));")
            if i%128==127 or i==len(rows)-1:golden.extend(['  end;',''])
        golden.append('begin')
        golden.extend(f'  Part{i};' for i in range((len(rows)+127)//128))
        golden.extend(['end;',''])
    reference='.intel_syntax noprefix\n.text\n'+''.join(f'evex_{8760+i}:\n  {asm}\n' for i,asm in enumerate(statements))
    paths={ROOT/'Tests/DUnitX/NativeAsm.Tests.EvexFma.Data.inc':'\r\n'.join(metadata)+'\r\n',ROOT/'Tests/DUnitX/NativeAsm.Tests.EvexFma.Golden.inc':'\r\n'.join(golden),ROOT/'Tests/DUnitX/NativeAsm.Tests.EvexFma.RuntimeData.inc':runtime_data(),ROOT/'Tests/References/evex_fma_reference.s':reference,ROOT/'Tests/References/evex_fma_invalid.json':json.dumps(negatives(),indent=2)+'\n'}
    print(f'Packed FMA matrix: {len(NAMES)} mnemonics / {len(statements)} Golden sequences / {len(negatives()["cases"])} assembler negatives')
    return {path:text.encode('utf-8') for path,text in paths.items()}


def main() -> None:
    parser=argparse.ArgumentParser()
    parser.add_argument('--check',action='store_true')
    args=parser.parse_args()
    with tempfile.TemporaryDirectory(prefix='nativeasm-fma-families-') as tmp:
        for path,content in outputs(Path(tmp)).items():
            if args.check:require(path.is_file() and path.read_bytes()==content,'Generated FMA test differs: '+path.name)
            else:path.write_bytes(content)
    print('FMA tests are reproducible' if args.check else 'Wrote FMA family test data')


if __name__=='__main__':
    main()
