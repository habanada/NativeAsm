from __future__ import annotations

import argparse
import copy
import generate_opmask_expanded_tests as expanded
import generate_opmask_shift_tests as shift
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
    require(len(methods) == 29 and len(set(methods)) == 29, 'Opmask test method count')
    require(all(text.count('procedure TOpmaskTests.' + name + ';') == 1 for name in methods), 'Missing test implementation')
    print(f'Opmask Golden: {len(cases)} sequences / {sum(len(bytes.fromhex(c["hex"])) for c in cases)} bytes, original 13 forms; 29 total test methods')
    return cases


def expanded_references() -> list[dict]:
    doc = json.loads(expanded.OUTPUT.read_bytes())
    require(set(doc) == {'version', 'cases'} and type(doc['version']) is int and doc['version'] == 1, 'Invalid expanded opmask reference schema')
    cases = doc['cases']
    require(len(cases) == 516 and {c['form'] for c in cases} == set(range(13, 59)), 'Expanded opmask form coverage changed')
    for case in cases:
        require(set(case) == {'form', 'asm', 'hex'} and type(case['form']) is int and 13 <= case['form'] < 59, 'Invalid expanded reference form')
        require(isinstance(case['asm'], str) and '\n' not in case['asm'] and isinstance(case['hex'], str) and re.fullmatch(r'(?:[0-9a-f]{2})+', case['hex']) is not None, 'Invalid expanded assembly/hex reference')
    require([(c['form'], c['asm']) for c in cases] == expanded.cases(), 'Expanded reference inputs differ from generator')
    _, include, _ = expanded.outputs(expanded.cases(), [bytes.fromhex(c['hex']) for c in cases])
    require(expanded.INCLUDE.read_bytes() == include, 'Expanded Pascal Golden include differs from reference JSON')
    print(f'Expanded opmask Golden: {len(cases)} sequences / {sum(len(bytes.fromhex(c["hex"])) for c in cases)} bytes, all 46 new forms')
    return cases


def shift_references() -> list[dict]:
    doc = json.loads(shift.OUTPUT.read_bytes())
    require(set(doc) == {'version', 'cases'} and type(doc['version']) is int and doc['version'] == 1, 'Invalid KSHIFT reference schema')
    cases = doc['cases']
    require(len(cases) == 1248 and {c['form'] for c in cases} == set(range(59, 67)), 'KSHIFT form coverage changed')
    for case in cases:
        require(set(case) == {'form', 'asm', 'hex'} and type(case['form']) is int and 59 <= case['form'] < 67, 'Invalid KSHIFT reference form')
        require(isinstance(case['asm'], str) and '\n' not in case['asm'] and isinstance(case['hex'], str) and re.fullmatch(r'(?:[0-9a-f]{2})+', case['hex']) is not None, 'Invalid expanded assembly/hex reference')
    require([(c['form'], c['asm']) for c in cases] == shift.cases(), 'KSHIFT reference inputs differ from generator')
    _, include, _ = shift.outputs(shift.cases(), [bytes.fromhex(c['hex']) for c in cases])
    require(shift.INCLUDE.read_bytes() == include, 'KSHIFT Pascal Golden include differs from reference JSON')
    print(f'KSHIFT Golden: {len(cases)} sequences / {sum(len(bytes.fromhex(c["hex"])) for c in cases)} bytes, all 8 new forms')
    return cases


def verify_generator() -> None:
    raw = gen.SOURCE.read_bytes()
    generated = gen.generate(raw)
    require(generated == gen.OUTPUT.read_bytes(), 'Opmask generator not reproducible')
    source = json.loads(raw)
    require(len(gen.parse_source(raw)) == 67, 'Form inventory changed')
    original_records = re.findall(r'\(MnemonicIndex:[^\n]+\)', generated.decode())
    require(hashlib.sha256('\n'.join(original_records[:13]).encode()).hexdigest() == '302674a297645feb42368eb9a52342951627732af4cf29fdd362137006ffcfbb', 'Original 13 opmask form records changed')
    require(hashlib.sha256('\n'.join(original_records[:59]).encode()).hexdigest() == '1259ff8eeb79dcf0eda84a919e2c76c0ee2e86f84c37bab42e6e769be2f54b26', 'Original 59 opmask form records changed')
    bad = [b'null', b'[]', b'{']
    for field, value in [('version', 0), ('version', True), ('forms', []), ('forms', None), ('extra', 1)]:
        item = copy.deepcopy(source); item[field] = value; bad.append(json.dumps(item).encode())
    changes = [('mnemonic',''),('mnemonic','KANDW'),('mnemonic',None),('mnemonic',"x';"),('extension','AVX512DQ'),('map','0F38'),('pp',None),('pp',[]),('pp','F3'),('w',1),('w',True),('l',2),('l',True),('l',0),('opcode','GG'),('opcode',65),('opcode','40'),('operands',None),('operands',[]),('operands',['k']*4),('operands',['k','r32','k']),('operands',['k','k','m16']),('operands',[{},'k','k']),('reg',-1),('reg',3),('reg',True),('reg',1),('rm',0),('rm',3),('vvvv',-1),('vvvv',2),('vvvv',True),('writes_flags',True),('writes_flags',1),('unexpected',0)]
    for field, value in changes:
        item = copy.deepcopy(source); item['forms'][0][field] = value; bad.append(json.dumps(item).encode())
    for field, value in [('l',1),('vvvv',0),('pp','66'),('reg',1),('operands',['m16','m16']),('opcode','98'),('writes_flags',True)]:
        item = copy.deepcopy(source); item['forms'][2][field] = value; bad.append(json.dumps(item).encode())
    for index in range(13, len(source['forms'])):
        for field, value in (('extension','AVX512F' if source['forms'][index]['extension'] != 'AVX512F' else 'AVX512BW'), ('w',1-source['forms'][index]['w']), ('opcode','00'), ('pp','F3'), ('vvvv',5), ('writes_flags',not source['forms'][index]['writes_flags'])):
            item=copy.deepcopy(source);item['forms'][index][field]=value;bad.append(json.dumps(item).encode())
    for index in range(59, len(source['forms'])):
        for field,value in (('map','0F'),('pp','none'),('w',1-source['forms'][index]['w']),('l',1),('vvvv',0),('operands',['k','k','k']),('rm',0),('opcode','90'),('extension','AVX512F' if source['forms'][index]['extension'] != 'AVX512F' else 'AVX512BW')):
            item=copy.deepcopy(source);item['forms'][index][field]=value;bad.append(json.dumps(item).encode())
    item = copy.deepcopy(source); item['forms'].append(dict(item['forms'][0])); bad.append(json.dumps(item).encode())
    item = copy.deepcopy(source); del item['forms'][0]['reg']; bad.append(json.dumps(item).encode())
    for i, data in enumerate(bad):
        try:
            gen.generate(data)
        except (ValueError, UnicodeError):
            continue
        raise ValueError(f'Invalid opmask schema accepted: {i}')
    print(f'Opmask generation: 67 forms / 51 mnemonics, old records hash-stable; {len(bad)} invalid schemas rejected')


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
    expanded_cases = expanded_references()
    new_cases = shift_references()
    if args.assemblers:
        shift.check_negative()
        with tempfile.TemporaryDirectory(prefix='nativeasm-opmask-') as temp:
            folder = Path(temp)
            values = assemble([c['asm'] for c in cases], folder)
            require(values == [bytes.fromhex(c['hex']) for c in cases], 'Independent opmask reference differs')
            invalid_assembly(folder)
            expanded.check_negative()
            newbytes = assemble([c["asm"] for c in expanded_cases],folder,"expanded")
            require(newbytes == [bytes.fromhex(c["hex"]) for c in expanded_cases], "Expanded Opmask Goldens mismatch")
            shifted=assemble([c['asm'] for c in new_cases],folder,'opmask_shift_verify')
            require(shifted == [bytes.fromhex(c['hex']) for c in new_cases], 'KSHIFT independent assembler mismatch')
        print('GNU as, GCC assembler driver and Clang match all Golden bytes; GCC uses GNU as, not a third encoding engine')
        print('SHA-256:', hashlib.sha256(b''.join(values)).hexdigest())


if __name__ == '__main__':
    main()
