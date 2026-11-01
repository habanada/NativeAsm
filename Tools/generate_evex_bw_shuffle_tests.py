from __future__ import annotations

import argparse
import json
import subprocess
import tempfile
from pathlib import Path
from encoding_reference import assemble, pascal_operand, require, statement, tool

ROOT = Path(__file__).resolve().parents[1]
OPS = ('vpshufhw', 'vpshuflw', 'vpalignr')
GROUPS = ('ShuffleAllForms', 'ShuffleRegisterBanks', 'ShuffleMasks', 'ShuffleTupleBoundaries', 'ShuffleAddresses', 'ShuffleImmediates', 'ShuffleAliases')
FIRST = 1929


def asm(n, bits, kind, imm=37, dest=17, source=18, right=31, mask=1, zero=False, address='r13+r12*4+64'):
    vec = {128: 'xmm', 256: 'ymm', 512: 'zmm'}[bits]
    mem = {128: 'xmmword', 256: 'ymmword', 512: 'zmmword'}[bits]
    dst = f'{vec}{dest}' + (f'{{k{mask}}}' if mask else '') + ('{z}' if zero else '')
    rm = f'{vec}{right}' if kind == 0 else f'{mem} ptr [{address}]'
    src = f'{vec}{source}, ' if n == 2 else ''
    return f'{{evex}} {OPS[n]} {dst}, {src}{rm}, {imm}'


def positives():
    groups = {key: [] for key in GROUPS}
    for n in range(3):
        for wi, bits in enumerate((128, 256, 512)):
            for kind in (0, 1):
                f = FIRST + n * 6 + wi * 2 + kind
                groups['ShuffleAllForms'].extend((asm(n, bits, kind, mask=mask), f) for mask in (0, 1, 7))
                if kind == 1:
                    for delta in (-129, -128, 127, 128):
                        disp = delta * (bits // 8)
                        groups['ShuffleTupleBoundaries'].append((asm(n, bits, kind, address=f'r13{disp:+}'), f))
                    groups['ShuffleTupleBoundaries'].append((asm(n, bits, kind, address=f'r13+{bits//8+1}'), f))
                    for address in ('rax', 'rip+64', 'r12*8+504', 'r13+r12*4+252'):
                        groups['ShuffleAddresses'].append((asm(n, bits, kind, address=address), f))
            f = FIRST + n * 6 + wi * 2
            for d, s, r in ((0, 1, 2), (7, 8, 15), (16, 17, 31), (31, 30, 16), (17, 17, 17)):
                groups['ShuffleRegisterBanks'].append((asm(n, bits, 0, dest=d, source=s, right=r), f))
            for mask, zero in ((0, False), (1, False), (7, False), (1, True), (7, True)):
                groups['ShuffleMasks'].append((asm(n, bits, 0, mask=mask, zero=zero), f))
            for imm in (0, 1, 15, 16, 31, 32, 63, 127, 128, 255):
                groups['ShuffleImmediates'].append((asm(n, bits, 0, imm=imm), f))
            for d, s, r in ((0, 0, 0), (17, 17, 17), (31, 31, 31)):
                groups['ShuffleAliases'].append((asm(n, bits, 0, dest=d, source=s, right=r), f))
    return groups


def negatives():
    cases = []
    for n, name in enumerate(OPS):
        sample = asm(n, 512, 0)
        invalid = [('imm_high', sample.rsplit(', ', 1)[0] + ', 256'), ('imm_low', sample.rsplit(', ', 1)[0] + ', -129'),
                   ('no_imm', sample.rsplit(', ', 1)[0]), ('gpr', sample.replace('zmm31', 'rax')),
                   ('mem_width', asm(n, 512, 1).replace('zmmword ptr', 'ymmword ptr')),
                   ('broadcast', asm(n, 512, 1).replace('zmmword ptr [', 'word ptr [').replace('], 37', ']{1to32}, 37')),
                   ('sae', sample + ', {sae}'), ('er', sample + ', {rn-sae}'),
                   ('wrong_rm_width', sample.replace('zmm31', 'ymm31')),
                   ('mask_k0', sample.replace('{k1}', '{k0}'))]
        if n == 2:
            invalid.extend([('missing_src1', f'{{evex}} {name} zmm1{{k2}}, zmm3, 17'), ('bad_src1', f'{{evex}} {name} zmm1{{k2}}, ymm2, zmm3, 17')])
        else:
            invalid.extend([('extra_src', f'{{evex}} {name} zmm1{{k2}}, zmm2, zmm3, 17'), ('wrong_dst', f'{{evex}} {name} ymm1{{k2}}, zmm3, 17')])
        cases.extend({'name': name + '_' + label, 'asm': value} for label, value in invalid)
    return cases


def outputs(folder):
    groups = positives()
    rows = [item for values in groups.values() for item in values]
    encoded = iter(assemble([s for s, _ in rows], folder, 'bw_shuffle'))
    data = ["  ShuffleNames: array[0..2] of string = ('vpshufhw', 'vpshuflw', 'vpalignr');",
            '  ShuffleMnemonicIds: array[0..2] of Integer = (252, 253, 254);',
            '  ShuffleFirst: array[0..2] of Integer = (1929, 1935, 1941);']
    golden = []
    for method, values in groups.items():
        golden.append(f'procedure TEvexBwShuffleTests.{method};')
        for i, (src, f) in enumerate(values):
            if i % 128 == 0:
                golden.extend((f'  procedure Part{i//128};', '  begin'))
            _, name, operands, options = statement(src)
            b = next(encoded)
            golden.append(f"    CheckBytes([{', '.join(f'${v:02X}' for v in b)}], Encode({f}, '{name}', [{', '.join(pascal_operand(v) for v in operands)}], O({options['mask']}, {str(options['zero'])})));")
            if i % 128 == 127 or i == len(values) - 1:
                golden.extend(('  end;', ''))
        golden.extend(('begin', *(f'  Part{i};' for i in range((len(values)+127)//128)), 'end;', ''))
    invalid = negatives()
    for assembler in ('as', 'clang'):
        for case in invalid:
            path = folder/'invalid.s'
            path.write_text('.intel_syntax noprefix\n.text\n'+case['asm']+'\n')
            cmd = [tool('as'), '--64', '--fatal-warnings', str(path), '-o', str(folder/'invalid.o')] if assembler == 'as' else [tool('clang'), '-c', '-x', 'assembler', str(path), '-o', str(folder/'invalid.o')]
            p = subprocess.run(cmd, capture_output=True, text=True)
            require(p.returncode != 0, f'{assembler} accepted {case["name"]}: {case["asm"]}')
    pas = lambda lines: ('\r\n'.join(lines).rstrip('\r\n')+'\r\n').encode()
    src = ('.intel_syntax noprefix\n.text\n'+''.join(f'bws_{i:05d}:\n  {name}\n' for i, (name, _) in enumerate(rows))).encode('ascii')
    return {ROOT/'Tests/DUnitX/NativeAsm.Tests.EvexBwShuffle.Data.inc': pas(data), ROOT/'Tests/DUnitX/NativeAsm.Tests.EvexBwShuffle.Golden.inc': pas(golden), ROOT/'Tests/References/evex_bw_shuffle_reference.s': src, ROOT/'Tests/References/evex_bw_shuffle_invalid.json': (json.dumps({'version':1,'cases':invalid}, indent=2)+'\n').encode('ascii')}


def main():
    parser=argparse.ArgumentParser()
    parser.add_argument('--check', action='store_true')
    args=parser.parse_args()
    with tempfile.TemporaryDirectory(prefix='nativeasm-bw-shuffle-') as tmp:
        for path, content in outputs(Path(tmp)).items():
            if args.check:
                require(path.is_file() and path.read_bytes() == content, 'Stale BW shuffle artifact: '+str(path))
            else:
                path.write_bytes(content)
    print(f'BW shuffle: 3 mnemonics / 18 forms / {sum(len(v) for v in positives().values())} positive / {len(negatives())} negative; '+('reproducible' if args.check else 'generated'))


if __name__ == '__main__':
    main()
