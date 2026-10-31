from __future__ import annotations

import argparse
import copy
import hashlib
import json
import re
import subprocess
import tempfile
from pathlib import Path

import generate_opmask_db as gen
from encoding_reference import assemble, pascal_operand, require, run, statement, tool

ROOT = Path(__file__).resolve().parents[1]
REFERENCE = ROOT / 'Tests/References/opmask_reference.json'
GOLDEN = ROOT / 'Tests/DUnitX/NativeAsm.Tests.Opmask.Golden.inc'
UNIT = ROOT / 'Tests/DUnitX/NativeAsm.Tests.Opmask.pas'


def references() -> list[dict]:
    doc = json.loads(REFERENCE.read_bytes())
    require(set(doc) == {'version', 'cases'} and doc['version'] == 1, 'Invalid opmask reference schema')
    cases = doc['cases']
    require(len(cases) == 176 and {c['form'] for c in cases} == set(range(13)), 'Opmask reference coverage changed')
    for c in cases:
        require(set(c) == {'form', 'asm', 'hex'} and type(c['form']) is int and 0 <= c['form'] < 13, 'Invalid reference form')
        require(isinstance(c['asm'], str) and '\n' not in c['asm'] and re.fullmatch(r'(?:[0-9a-f]{2})+', c['hex']) is not None, 'Invalid assembly/hex reference')
    lines = []
    for c in cases:
        _, name, ops, _ = statement(c['asm'])
        values = ', '.join('$'+format(b,'02X') for b in bytes.fromhex(c['hex']))
        lines.append(f"  Check({c['form']}, '{name}', [{', '.join(pascal_operand(op) for op in ops)}], [{values}]);")
    expected = ('\r\n'.join(lines) + '\r\n').encode('utf-8')
    require(GOLDEN.read_bytes() == expected, 'Pascal Golden include does not match independent reference JSON')
    text = UNIT.read_text(encoding='utf-8-sig')
    methods = re.findall(r'\[Test\]\s+procedure\s+(\w+);', text)
    require(len(methods) == 22 and len(set(methods)) == 22, 'Opmask test method count')
    require(all(text.count('procedure TOpmaskTests.' + name + ';') == 1 for name in methods), 'Missing test implementation')
    print(f'Opmask Golden: {len(cases)} sequences / {sum(len(bytes.fromhex(c["hex"])) for c in cases)} bytes, all 13 forms; 22 test methods')
    return cases


def verify_generator() -> None:
    raw = gen.SOURCE.read_bytes()
    generated = gen.generate(raw)
    require(generated == gen.OUTPUT.read_bytes(), 'Opmask generator not reproducible')
    source = json.loads(raw)
    require(len(gen.parse_source(raw)) == 13, 'Form inventory changed')
    original_records = re.findall(r'\(MnemonicIndex:[^\n]+\)', generated.decode())
    extended = copy.deepcopy(source)
    extended['forms'].append(dict(extended['forms'][0], mnemonic='aappendtest'))
    require(re.findall(r'\(MnemonicIndex:[^\n]+\)', gen.generate(json.dumps(extended).encode()).decode())[:-1] == original_records, 'Append-only records changed')
    bad = [b'null', b'[]', b'{']
    for field, value in [('version', 0), ('version', True), ('forms', []), ('forms', None), ('extra', 1)]:
        item = copy.deepcopy(source); item[field] = value; bad.append(json.dumps(item).encode())
    changes = [('mnemonic',''),('mnemonic','KANDW'),('mnemonic',None),('mnemonic',"x';"),('extension','AVX512DQ'),('map','0F38'),('pp',None),('pp',[]),('pp','F3'),('w',1),('w',True),('l',2),('l',True),('l',0),('opcode','GG'),('opcode',65),('opcode','40'),('operands',None),('operands',[]),('operands',['k']*4),('operands',['k','r32','k']),('operands',['k','k','m16']),('operands',[{},'k','k']),('reg',-1),('reg',3),('reg',True),('reg',1),('rm',0),('rm',3),('vvvv',-1),('vvvv',2),('vvvv',True),('writes_flags',True),('writes_flags',1),('unexpected',0)]
    for field, value in changes:
        item = copy.deepcopy(source); item['forms'][0][field] = value; bad.append(json.dumps(item).encode())
    for field, value in [('l',1),('vvvv',0),('pp','66'),('reg',1),('operands',['m16','m16']),('opcode','98'),('writes_flags',True)]:
        item = copy.deepcopy(source); item['forms'][2][field] = value; bad.append(json.dumps(item).encode())
    item = copy.deepcopy(source); item['forms'].append(dict(item['forms'][0])); bad.append(json.dumps(item).encode())
    item = copy.deepcopy(source); del item['forms'][0]['reg']; bad.append(json.dumps(item).encode())
    for i, data in enumerate(bad):
        try:
            gen.generate(data)
        except (ValueError, UnicodeError):
            continue
        raise ValueError(f'Invalid opmask schema accepted: {i}')
    print(f'Opmask generation: 13 forms / 9 mnemonics, append-only check; {len(bad)} invalid schemas rejected')


def exhaustive() -> list[str]:
    result = []
    for name in ('kandnw', 'kandw', 'korw', 'kunpckbw', 'kxnorw', 'kxorw'):
        result.extend(f'{name} k{d}, k{a}, k{b}' for d in range(8) for a in range(8) for b in range(8))
    for name in ('kmovw', 'knotw', 'kortestw'):
        result.extend(f'{name} k{d}, k{s}' for d in range(8) for s in range(8))
    registers = ['eax','ecx','edx','ebx','esp','ebp','esi','edi'] + [f'r{i}d' for i in range(8,16)]
    for k in range(8):
        for reg in registers:
            result.extend([f'kmovw k{k}, {reg}', f'kmovw {reg}, k{k}'])
    return result


def invalid_assembly(folder: Path) -> None:
    invalid = ['kmovw k1, rax', 'kmovw rax, k1', 'kmovw k1, ax', 'kmovw ax, k1',
               'kmovw k8, k1', 'kmovw k1, k8', 'kandw k1, k8, k2', 'kmovw k1, xmm0',
               'kmovw k1, qword ptr [rax]', 'kmovw dword ptr [rax], k1', 'kmovw word ptr [rax], word ptr [rcx]',
               'kandw k1, k2, word ptr [rax]', 'knotw k1, word ptr [rax]', 'kortestw k1, word ptr [rax]',
               'kmovw k1, 1', 'kandw k1, k2', 'knotw k1, k2, k3', 'kunpckbw k1, eax, k3',
               'kmovw k1, word ptr [rax+rsp*2]', 'kmovw k1, word ptr [rax+rcx*3]']
    for i, value in enumerate(invalid):
        src = folder / 'invalid.s'; src.write_text('.intel_syntax noprefix\n.text\n'+value+'\n')
        for name in ('as', 'clang'):
            obj = folder / f'invalid_{name}.o'
            command = [tool(name), '--64', '--fatal-warnings', str(src), '-o', str(obj)] if name == 'as' else [tool(name), '-c', '-Wa,--fatal-warnings', str(src), '-o', str(obj)]
            result = subprocess.run(command, capture_output=True, text=True, timeout=30)
            if i in (4, 5):
                require(result.returncode == 0, f'{name} changed symbolic k8 parsing')
                dump = run([tool('objdump'), '-dr', '-Mintel', str(obj)]).stdout
                require(re.search(r'R_X86_64_32S\s+k8', dump) is not None, 'k8 must be a memory symbol, not a mask register')
                binary = folder / 'symbol.bin'
                run([tool('objcopy'), '-O', 'binary', '--only-section=.text', str(obj), str(binary)])
                expected = 'c5f8910c2500000000' if i == 4 else 'c5f8900c2500000000'
                require(binary.read_bytes().hex() == expected, 'Unexpected symbolic k8 encoding')
            else:
                require(result.returncode != 0 and result.stderr.strip(), f'{name} accepted invalid #{i}: {value}')
    print(f'Opmask external checks: {len(invalid)-2} rejected by both assemblers; 2 bare k8 tokens verified as relocated memory symbols, NOT mask registers')


def main() -> None:
    parser = argparse.ArgumentParser()
    parser.add_argument('--assemblers', action='store_true')
    args = parser.parse_args()
    verify_generator()
    cases = references()
    if args.assemblers:
        with tempfile.TemporaryDirectory(prefix='nativeasm-opmask-') as temp:
            folder = Path(temp)
            values = assemble([c['asm'] for c in cases], folder)
            require(values == [bytes.fromhex(c['hex']) for c in cases], 'Independent opmask reference differs')
            invalid_assembly(folder)
        print('GNU as, GCC assembler driver and Clang match all Golden bytes; GCC uses GNU as, not a third encoding engine')
        print('SHA-256:', hashlib.sha256(b''.join(values)).hexdigest())


if __name__ == '__main__':
    main()
