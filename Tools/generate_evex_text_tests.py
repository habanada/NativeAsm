from __future__ import annotations

import argparse
import json
import re
import subprocess
import tempfile
from pathlib import Path
from encoding_reference import assemble, pascal_operand, require, statement, tool

ROOT = Path(__file__).resolve().parents[1]
NAMES = ('vmovdqu8', 'vmovdqu16', 'vptestmb', 'vptestmw', 'vptestnmb', 'vptestnmw', 'vpmovb2m', 'vpmovw2m', 'vpmovm2b', 'vpmovm2w')
FIRST = (1947, 1956, 1965, 1971, 1977, 1983, 1989, 1992, 1995, 1998)
GROUPS = ('TextAllForms', 'TextRegisterBanks', 'TextMasks', 'TextTupleBoundaries', 'TextAddressing', 'TextMaskConversions')


def form(n, bits, kind=0):
    return FIRST[n] + {128: 0, 256: 1, 512: 2}[bits] * (3 if n < 2 else 2 if n < 6 else 1) + kind


def asm(n, bits, kind=0, d=17, s=31, k=3, mask=1, zero=False, addr='r13+r12*4+64'):
    v = {128: 'xmm', 256: 'ymm', 512: 'zmm'}[bits]
    m = {128: 'xmmword', 256: 'ymmword', 512: 'zmmword'}[bits]
    name = NAMES[n]
    mod = (f'{{k{mask}}}' if mask else '') + ('{z}' if zero else '')
    if n < 2:
        dst = f'{v}{d}{mod}' if kind != 2 else f'{m} ptr [{addr}]' + (f'{{k{mask}}}' if mask else '')
        src = f'{v}{s}' if kind != 1 else f'{m} ptr [{addr}]'
        if kind == 2: src = f'{v}{s}'
        return f'{{evex}} {name} {dst}, {src}'
    if n < 6:
        dst = f'k{k}' + (f'{{k{mask}}}' if mask else '')
        src = f'{v}{s}' if kind == 0 else f'{m} ptr [{addr}]'
        return f'{{evex}} {name} {dst}, {v}{d}, {src}'
    if n < 8: return f'{{evex}} {name} k{k}, {v}{s}'
    return f'{{evex}} {name} {v}{d}, k{k}'


def positives():
    groups = {g: [] for g in GROUPS}
    for n in range(len(NAMES)):
        for bits in (128, 256, 512):
            kinds = range(3) if n < 2 else range(2) if n < 6 else (0,)
            for kind in kinds:
                f = form(n, bits, kind)
                groups['TextAllForms'].append((asm(n, bits, kind, mask=0), f))
                if n < 6:
                    for mask in (1, 7):
                        groups['TextAllForms'].append((asm(n, bits, kind, mask=mask), f))
                    if kind != 2:
                        groups['TextMasks'].append((asm(n, bits, kind, mask=1, zero=n < 2), f))
                for d, s, k in ((0, 1, 0), (7, 8, 7), (16, 31, 2), (31, 17, 6)):
                    groups['TextRegisterBanks'].append((asm(n, bits, kind, d=d, s=s, k=k, mask=1 if n < 6 else 0), f))
                if n < 6 and kind in ((1, 2) if n < 2 else (1,)):
                    width = bits // 8
                    for delta in (-129, -128, -1, 0, 1, 127, 128):
                        groups['TextTupleBoundaries'].append((asm(n, bits, kind, addr=f'r13{delta*width:+}'), f))
                    for addr in ('rax', 'rip+64', 'r12*8+504', 'r13+r12*4+252'):
                        groups['TextAddressing'].append((asm(n, bits, kind, addr=addr), f))
                if n >= 6:
                    for k in (0, 1, 3, 7):
                        groups['TextMaskConversions'].append((asm(n, bits, kind, k=k, d=31, s=30, mask=0), f))
    return groups


def negatives():
    cases = []
    for n, name in enumerate(NAMES):
        if n < 2:
            bad = [
                ('broadcast', f'{{evex}} {name} zmm1{{k1}}, word ptr [rax]{{1to32}}'),
                ('mixed_width', f'{{evex}} {name} zmm1, ymm2'),
                ('wrong_reg', f'{{evex}} {name} zmm1, rax'),
                ('wrong_memory', f'{{evex}} {name} zmm1, ymmword ptr [rax]'),
                ('zero_store', f'{{evex}} {name} zmmword ptr [rax]{{k2}}{{z}}, zmm1'),
                ('missing_source', f'{{evex}} {name} zmm1'),
            ]
        elif n < 6:
            bad = [
                ('wrong_destination', f'{{evex}} {name} zmm1, zmm2, zmm3'),
                ('wrong_width', f'{{evex}} {name} k1, zmm2, ymm3'),
                ('broadcast', f'{{evex}} {name} k1, zmm2, byte ptr [rax]{{1to64}}'),
                ('memory_width', f'{{evex}} {name} k1, zmm2, ymmword ptr [rax]'),
                ('zeroing', f'{{evex}} {name} k1{{k2}}{{z}}, zmm2, zmm3'),
                ('missing_operand', f'{{evex}} {name} k1, zmm2'),
            ]
        elif n < 8:
            bad = [
                ('wrong_destination', f'{{evex}} {name} zmm1, zmm2'),
                ('memory', f'{{evex}} {name} k1, zmmword ptr [rax]'),
                ('wrong_source', f'{{evex}} {name} k1, rax'),
                ('masked', f'{{evex}} {name} k1{{k2}}, zmm3'),
                ('extra_operand', f'{{evex}} {name} k1, zmm2, zmm3'),
            ]
        else:
            bad = [
                ('wrong_destination', f'{{evex}} {name} k1, k2'),
                ('memory', f'{{evex}} {name} zmm1, qword ptr [rax]'),
                ('wrong_source', f'{{evex}} {name} zmm1, zmm2'),
                ('masked', f'{{evex}} {name} zmm1{{k2}}, k3'),
                ('extra_operand', f'{{evex}} {name} zmm1, k2, zmm3'),
            ]
        cases.extend(dict(name=name + '_' + key, asm=value) for key, value in bad)
    return cases


def outputs(folder):
    groups = positives()
    rows = [item for group in groups.values() for item in group]
    expected = assemble([s for s, _ in rows], folder, 'text_scan')
    data = [f"  TextNames: array[0..9] of string = ({', '.join(repr(n) for n in NAMES)});",
            f"  TextMnemonicIds: array[0..9] of Integer = ({', '.join(str(i) for i in range(255,265))});",
            f"  TextFirst: array[0..9] of Integer = ({', '.join(str(i) for i in FIRST)});"]
    golden = []
    idx = 0
    for method, values in groups.items():
        golden.append(f'procedure TEvexTextTests.{method};')
        for i, (source, formid) in enumerate(values):
            if i % 128 == 0: golden.extend((f'  procedure Part{i//128};', '  begin'))
            _, mnemonic, operands, opts = statement(source)
            b = expected[idx]; idx += 1
            golden.append(f"    CheckBytes([{', '.join(f'${x:02X}' for x in b)}], Encode({formid}, '{mnemonic}', [{', '.join(pascal_operand(x) for x in operands)}], O({opts['mask']}, {str(opts['zero'])})));" )
            if i % 128 == 127 or i == len(values)-1: golden.extend(('  end;', ''))
        golden.extend(('begin', *(f'  Part{n};' for n in range((len(values)+127)//128)), 'end;', ''))
    bad = negatives()
    for asm_tool in ('as','clang'):
        for entry in bad:
            path = folder / 'bad.s'; path.write_text('.intel_syntax noprefix\n.text\n'+entry['asm']+'\n')
            out = folder / 'bad.o'
            cmd = [tool('as'),'--64','--fatal-warnings',str(path),'-o',str(out)] if asm_tool=='as' else [tool('clang'),'-c','-x','assembler',str(path),'-o',str(out)]
            proc = subprocess.run(cmd,capture_output=True,text=True)
            require(proc.returncode != 0, f'{asm_tool} accepted invalid {entry["name"]}: {entry["asm"]}')
    pas = lambda l: ('\r\n'.join(l).rstrip('\r\n')+'\r\n').encode('utf-8')
    source = ('.intel_syntax noprefix\n.text\n'+''.join(f'text_{i:05d}:\n  {value}\n' for i,(value,_) in enumerate(rows))).encode('ascii')
    return {
        ROOT/'Tests/DUnitX/NativeAsm.Tests.EvexText.Data.inc': pas(data),
        ROOT/'Tests/DUnitX/NativeAsm.Tests.EvexText.Golden.inc': pas(golden),
        ROOT/'Tests/References/evex_text_reference.s': source,
        ROOT/'Tests/References/evex_text_invalid.json': (json.dumps({'version':1,'cases':bad},indent=2)+'\n').encode('ascii')
    }


def main():
    parser=argparse.ArgumentParser()
    parser.add_argument('--check',action='store_true')
    args=parser.parse_args()
    with tempfile.TemporaryDirectory(prefix='nativeasm-text-') as tmp:
        artifacts=outputs(Path(tmp))
        for path,data in artifacts.items():
            if args.check:
                require(path.is_file() and path.read_bytes()==data, 'Stale text artifact: '+str(path))
            else:
                path.parent.mkdir(parents=True,exist_ok=True)
                path.write_bytes(data)
    print(f'Text scanning: {len(NAMES)} mnemonics / 54 forms / {sum(map(len,positives().values()))} positive / {len(negatives())} negative; '+('reproducible' if args.check else 'generated'))

if __name__=='__main__':
    main()
