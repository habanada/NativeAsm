from __future__ import annotations

import argparse
import copy
import hashlib
import json
import re
import shutil
import subprocess
import sys
import tempfile
from pathlib import Path

sys.dont_write_bytecode = True
import generate_evex_db as gen

ROOT = Path(__file__).resolve().parents[1]
TESTS = ROOT / 'Tests' / 'DUnitX' / 'NativeAsm.Tests.X86Evex.pas'
REFERENCE = ROOT / 'Tests' / 'References' / 'evex_reference.s'
INVALID_REFERENCE = ROOT / 'Tests' / 'References' / 'evex_vsib_invalid.json'


def require(condition: bool, message: str) -> None:
    if not condition:
        raise ValueError(message)


def array_values(text: str, name: str) -> list[str]:
    match = re.search(r'\b' + re.escape(name) + r': array\[[^\]]+\] of \w+ = \((.*?)\n  \);', text, re.S)
    require(match is not None, f'Missing generated array: {name}')
    return [value.strip() for value in match.group(1).split(',')]


def form_records(text: str) -> list[str]:
    return re.findall(r'^    \(MnemonicIndex: .*?\)(?=,?\r?$)', text, re.M)


def signatures(text: str) -> list[str]:
    match = re.search(r'CEvexFormSignatures: array\[[^\]]+\] of string = \((.*?)\n  \);', text, re.S)
    require(match is not None, 'Missing EVEX form signatures')
    return re.findall(r"'([^']+)'", match.group(1))


def verify_generator(data: bytes) -> int:
    source = json.loads(data)
    generated = gen.generate(data)
    require(gen.OUTPUT.read_bytes() == generated.encode('utf-8'), 'EVEX generated database is stale')
    require('\n' not in generated.replace('\r\n', ''), 'Generated EVEX database is not CRLF')
    require(hashlib.sha256(data).hexdigest() in generated, 'EVEX source hash is missing')
    records = form_records(generated)
    sigs = signatures(generated)
    instructions, groups = gen.parse_source(data)
    by_name = {item['mnemonic']: item for item in instructions}
    expected_count = sum(3 if by_name[group['mnemonic']]['layout'] == 'rvm' else 1 for group in groups)
    require(len(records) == expected_count == len(sigs), 'Generated form count mismatch')
    legacy_records = [record.split('; Layout:', 1)[0] + ')' for record in records[:36]]
    require(hashlib.sha256('\n'.join(legacy_records).encode()).hexdigest() == 'ca4b02bf0be8baf32154d3a6551badcb7150ed52b80cd44b24394b443d7c7b5c', 'Existing RVM form metadata changed')
    require(hashlib.sha256('\n'.join(sigs[:36]).encode()).hexdigest() == '50740dfe10a250a54ca9a68373d53d755197f6a7bf0e67dd16201ebc1c69164b', 'Existing RVM signatures or form IDs changed')
    names = [item['mnemonic'] for item in instructions]
    require(names[:4] == ['vaddpd', 'vaddps', 'vpxord', 'vpxorq'], 'Existing RVM mnemonic IDs changed')
    old_signatures = []
    for name, bits in [('vaddpd', 64), ('vaddps', 32), ('vpxord', 32), ('vpxorq', 64)]:
        old_signatures.extend(f'{name} zmm, zmm, {argument}' for argument in ['zmm', 'm512', f'm{bits}bcst'])
    require(sigs[:12] == old_signatures, 'Existing ZMM form IDs or signatures changed')
    starts = [int(value) for value in array_values(generated, 'CEvexMnemonicFormStart')]
    counts = [int(value) for value in array_values(generated, 'CEvexMnemonicFormCount')]
    indices = [int(value) for value in array_values(generated, 'CEvexMnemonicFormIndices')]
    lookup = [int(value) for value in array_values(generated, 'CEvexMnemonicLookupOrder')]
    require(sorted(indices) == list(range(len(records))), 'Form indices are not a permutation')
    require(lookup == sorted(range(len(names)), key=lambda i: names[i]), 'Mnemonic lookup order is invalid')
    for i, name in enumerate(names):
        expected = [j for j, sig in enumerate(sigs) if sig.startswith(name + ' ')]
        require(indices[starts[i]:starts[i] + counts[i]] == expected, f'Invalid form lookup for {name}')
    cursor = 0
    for group in groups:
        instruction = by_name[group['mnemonic']]
        bits, layout = group['vector_bits'], instruction['layout']
        kinds = range(3) if layout == 'rvm' else range(1)
        for kind in kinds:
            record = records[cursor]
            fields = dict(re.findall(r'(\w+): (\w+)', record))
            if layout == 'rvm':
                scale = 0 if kind == 0 else bits // 8 if kind == 1 else instruction['broadcast_bits'] // 8
                rounding = instruction['embedded_rounding'] and kind == 0 and bits == 512
                require(fields['RegisterLength'] == f'dbvl{bits}' and fields['VsibIndexLength'] == 'dbvlNone', 'RVM vector metadata mismatch')
                require(fields['VsibIndexSize'] == 'xmsUnspecified', 'RVM form has a VSIB index size')
            else:
                scale, rounding = instruction['element_bits'] // 8, False
                size_pair = (instruction['element_bits'], instruction['index_bits'])
                half = {128: 128, 256: 128, 512: 256}[bits]
                data_bits = half if size_pair == (32, 64) else bits
                index_bits = half if size_pair == (64, 32) else bits
                require(fields['RegisterLength'] == f'dbvl{data_bits}', 'VSIB data register width mismatch')
                require(fields['VsibIndexLength'] == f'dbvl{index_bits}', 'VSIB index register width mismatch')
                require(fields['VsibIndexSize'] == f"xms{instruction['index_bits']}", 'VSIB index element size mismatch')
                require(fields['RmSize'] == f"xms{instruction['element_bits']}" and fields['RmKind'] == 'ermVsib', 'VSIB memory metadata mismatch')
            require(fields['VectorLength'] == f'dbvl{bits}', 'Vector length mismatch')
            require(fields['TupleScale'] == str(scale), 'Tuple scale mismatch')
            require(fields['RequiresVL'] == str(bits != 512), 'AVX512VL metadata mismatch')
            require(fields['SupportsEmbeddedRounding'] == str(rounding), 'Embedded rounding metadata mismatch')
            require(fields['Layout'] == gen.LAYOUTS[layout], 'Operand layout mismatch')
            cursor += 1
    for group_count, form_count in [(4, 12), (12, 36)]:
        base = copy.deepcopy(source)
        base['instructions'] = base['instructions'][:4]
        base['form_groups'] = base['form_groups'][:group_count]
        require(form_records(gen.generate(json.dumps(base).encode())) == records[:form_count], 'Appending forms changed existing records')
    appended = copy.deepcopy(source)
    extra = dict(appended['instructions'][0], mnemonic='aevexappendtest')
    appended['instructions'].append(extra)
    appended['form_groups'].append({'mnemonic': extra['mnemonic'], 'vector_bits': 512})
    added = gen.generate(json.dumps(appended).encode())
    require(form_records(added)[:len(records)] == records, 'Appending a mnemonic changed existing forms')
    require(signatures(added)[:len(sigs)] == sigs, 'Appending a mnemonic changed existing signatures')
    require(int(array_values(added, 'CEvexMnemonicLookupOrder')[0]) == len(instructions), 'Alphabetic insertion changed the appended mnemonic ID')
    bad_inputs = [b'{', b'[]', b'null']
    for key, value in [('version', 1), ('version', True), ('instructions', []), ('instructions', None), ('form_groups', []), ('form_groups', None)]:
        item = copy.deepcopy(source)
        item[key] = value
        bad_inputs.append(json.dumps(item).encode())
    for key, value in [('mnemonic', ''), ('mnemonic', 'VADDPS'), ('mnemonic', '1bad'), ('mnemonic', []), ('mnemonic', 'vaddps'), ('extension', 'UNKNOWN'), ('map', '00'), ('map', []), ('pp', 'NP'), ('w', 2), ('w', True), ('broadcast_bits', 16), ('broadcast_bits', True), ('embedded_rounding', 1), ('opcode', 'GG'), ('opcode', 88)]:
        item = copy.deepcopy(source)
        item['instructions'][0][key] = value
        bad_inputs.append(json.dumps(item).encode())
    for key, value in [('mnemonic', 'unknown'), ('mnemonic', []), ('vector_bits', 64), ('vector_bits', True)]:
        item = copy.deepcopy(source)
        item['form_groups'][0][key] = value
        bad_inputs.append(json.dumps(item).encode())
    for target in [(), ('instructions', 0), ('form_groups', 0)]:
        item = copy.deepcopy(source)
        dest = item
        for key in target:
            dest = dest[key]
        dest['unexpected'] = 0
        bad_inputs.append(json.dumps(item).encode())
    item = copy.deepcopy(source)
    item['form_groups'].append(dict(item['form_groups'][0]))
    bad_inputs.append(json.dumps(item).encode())
    item = copy.deepcopy(source)
    item['form_groups'] = [group for group in item['form_groups'] if group['mnemonic'] != 'vaddpd']
    bad_inputs.append(json.dumps(item).encode())
    for key, value in [('layout', None), ('layout', []), ('layout', 'unknown'), ('layout', 'gather')]:
        item = copy.deepcopy(source)
        item['instructions'][0][key] = value
        bad_inputs.append(json.dumps(item).encode())
    for key, value in [('element_bits', 16), ('element_bits', True), ('index_bits', 128), ('index_bits', False), ('map', '0F'), ('pp', 'none'), ('w', 1), ('opcode', '93'), ('opcode', 'A2'), ('embedded_rounding', True), ('broadcast_bits', 32), ('layout', 'rvm'), ('layout', 'scatter')]:
        item = copy.deepcopy(source)
        item['instructions'][4][key] = value
        bad_inputs.append(json.dumps(item).encode())
    for key in source['instructions'][4]:
        item = copy.deepcopy(source)
        del item['instructions'][4][key]
        bad_inputs.append(json.dumps(item).encode())
    for key, value in [('opcode', '92'), ('index_bits', 64)]:
        item = copy.deepcopy(source)
        item['instructions'][12][key] = value
        bad_inputs.append(json.dumps(item).encode())
    item = copy.deepcopy(source)
    item['version'] = 2
    bad_inputs.append(json.dumps(item).encode())
    for i, invalid in enumerate(bad_inputs):
        try:
            gen.generate(invalid)
        except (ValueError, UnicodeDecodeError):
            continue
        raise ValueError(f'Invalid EVEX schema case {i} was accepted')
    print(f'Generator OK: {len(instructions)} mnemonics / {len(records)} forms; append-only checks; {len(bad_inputs)} rejected schema cases')
    return len(records)


def golden_bytes() -> tuple[list[bytes], list[str]]:
    text = TESTS.read_text(encoding='utf-8-sig')
    arrays = re.findall(r'CheckBytes\(\[([^\]]+)\]', text)
    values = []
    for array in arrays:
        tokens = [value.strip() for value in array.split(',')]
        require(all(re.fullmatch(r'\$[0-9A-F]{2}', token) for token in tokens), 'Malformed Golden byte literal')
        values.append(bytes(int(token[1:], 16) for token in tokens))
    reference = REFERENCE.read_text(encoding='ascii')
    rows = re.findall(r'^evex_(\d+):\n  ([^\n]+)$', reference, re.M)
    require(len(values) == len(rows) and bool(rows), 'Assembler and DUnitX Golden counts differ')
    require([int(index) for index, _ in rows] == list(range(len(rows))), 'Assembler case labels are not consecutive')
    statements = [statement for _, statement in rows]
    require(hashlib.sha256(b''.join(values[:72])).hexdigest() == '4456b15a289ac881b42a0396e7469b7e09b4e62fccbd18b9e5053390c4ad84cd', 'Existing RVM reference bytes changed')
    require(hashlib.sha256('\n'.join(statements[:72]).encode()).hexdigest() == '53fad338ca43968977999477f92b8e84d7f32c6dbbca5cf6016f12e44b66f4c1', 'Existing RVM assembler references changed')
    coverage, vsib_coverage = set(), set()
    source = json.loads(gen.SOURCE.read_bytes())
    by_name = {item['mnemonic']: item for item in source['instructions']}
    for statement in statements:
        match = re.search(r'\b(v\w+)\s+', statement)
        require(match is not None, f'Unexpected assembly reference: {statement}')
        name = match.group(1)
        instruction = by_name[name]
        vectors = re.findall(r'\b(xmm|ymm|zmm)\d+', statement)
        if instruction['layout'] == 'rvm':
            kind = 'bcst' if '{1to' in statement else 'mem' if ' ptr ' in statement else 'reg'
            coverage.add((name, vectors[0], kind))
        else:
            require(len(vectors) == 2 and '[' in statement, 'VSIB reference needs data and vector index')
            data, index = vectors if instruction['layout'] == 'gather' else list(reversed(vectors))
            vsib_coverage.add((name, data, index))
    expected = {(name, vector, kind) for name in ['vaddpd', 'vaddps', 'vpxord', 'vpxorq'] for vector in ['xmm', 'ymm', 'zmm'] for kind in ['reg', 'mem', 'bcst']}
    require(expected <= coverage, 'Golden references do not cover all 36 initial form classes')
    expected_vsib = set()
    for instruction in source['instructions'][4:]:
        pair = (instruction['element_bits'], instruction['index_bits'])
        for full, half in [('xmm', 'xmm'), ('ymm', 'xmm'), ('zmm', 'ymm')]:
            data = half if pair == (32, 64) else full
            index = half if pair == (64, 32) else full
            expected_vsib.add((instruction['mnemonic'], data, index))
    require(len(expected_vsib) == 48 and expected_vsib <= vsib_coverage, 'Golden references do not cover all 48 VSIB form classes')
    require(values[-2].hex() == '62c27d499394e67b000000' and values[-1].hex() == '62d2fd49a0acf67b000000', 'LLVM published VSIB vectors changed')
    print(f'Golden manifest OK: {len(values)} sequences / {sum(map(len, values))} bytes / all 84 form classes')
    return values, statements


def run(command: list[str]) -> str:
    result = subprocess.run(command, check=False, capture_output=True, text=True, timeout=60)
    if result.returncode:
        raise ValueError(f'Command failed: {command[0]}\n{result.stdout}\n{result.stderr}')
    return result.stdout


def verify_assemblers(values: list[bytes], statements: list[str]) -> None:
    tools = {name: shutil.which(name) for name in ['as', 'clang', 'objcopy', 'objdump']}
    require(all(tools.values()), '--assemblers requires GNU as, Clang, objcopy and objdump on PATH')
    expected = b''.join(values)
    with tempfile.TemporaryDirectory(prefix='nativeasm_evex_') as directory:
        work = Path(directory)
        outputs = []
        for name in ['as', 'clang']:
            obj, binary = work / (name + '.o'), work / (name + '.bin')
            command = [tools[name], '--64', '--fatal-warnings', str(REFERENCE), '-o', str(obj)] if name == 'as' else [tools[name], '-c', '-target', 'x86_64-unknown-linux-gnu', '-Wa,--fatal-warnings', str(REFERENCE), '-o', str(obj)]
            run(command)
            run([tools['objcopy'], '-O', 'binary', '--only-section=.text', str(obj), str(binary)])
            actual = binary.read_bytes()
            offset = 0
            for i, value in enumerate(values):
                require(actual[offset:offset + len(value)] == value, f'{name} Golden mismatch at case {i}: {statements[i]}')
                offset += len(value)
            require(actual == expected, f'{name} emitted unexpected trailing bytes')
            decoded = run([tools['objdump'], '-d', '-Mintel', '--insn-width=16', str(obj)])
            instructions = re.findall(r'^\s*[0-9a-f]+:\s+(?:[0-9a-f]{2}\s+)+([^\n]+)$', decoded, re.M)
            require(len(instructions) == len(statements), f'{name} disassembly instruction count mismatch')
            for i, (statement, instruction) in enumerate(zip(statements, instructions)):
                wanted = re.search(r'\b(v\w+)\s+', statement).group(1)
                found = re.search(r'\b(v\w+)\s+', instruction)
                require(found is not None and found.group(1) == wanted, f'{name} disassembly mnemonic mismatch at case {i}')
                vectors = re.findall(r'\b(?:xmm|ymm|zmm)\d+', statement)
                require(vectors == re.findall(r'\b(?:xmm|ymm|zmm)\d+', instruction), f'{name} disassembly vector registers mismatch at case {i}')
                require(re.findall(r'\{(?:r[nudz]-sae|k[1-7]|z)\}', statement) == re.findall(r'\{(?:r[nudz]-sae|k[1-7]|z)\}', instruction), f'{name} decorator mismatch at case {i}')
                broadcast = re.findall(r'\{1to(\d+)\}', statement)
                decoded_broadcast = re.findall(r'\{1to(\d+)\}', instruction)
                bcst = re.search(r'\b(DWORD|QWORD) BCST\b', instruction)
                if bcst:
                    bits = {'xmm': 128, 'ymm': 256, 'zmm': 512}[re.match(r'[a-z]+', vectors[0]).group(0)]
                    decoded_broadcast = [str(bits // (32 if bcst.group(1) == 'DWORD' else 64))]
                require(broadcast == decoded_broadcast, f'{name} broadcast mismatch at case {i}')
            outputs.append(actual)
            print(run([tools[name], '--version']).splitlines()[0])
        require(outputs[0] == outputs[1], 'GNU and Clang output differs')
        verify_invalid_assembly(tools, work)
    print(f'External assembler references and disassembly OK: {len(values)} sequences; SHA-256 {hashlib.sha256(expected).hexdigest()}')
    print('This checks reference bytes, not Delphi encoder execution or DUnitX results.')


def verify_invalid_assembly(tools: dict, work: Path) -> None:
    source = json.loads(INVALID_REFERENCE.read_bytes())
    require(set(source) == {'version', 'cases'} and source['version'] == 1, 'Invalid negative reference manifest')
    cases = source['cases']
    require(isinstance(cases, list) and len(cases) >= 20, 'Missing VSIB assembler negatives')
    require(len({case['name'] for case in cases}) == len(cases), 'Duplicate negative case name')
    for case in cases:
        require(set(case) == {'name', 'asm'} and '\n' not in case['asm'], 'Invalid negative assembler case')
        assembly = work / 'invalid.s'
        assembly.write_text('.intel_syntax noprefix\n.text\n' + case['asm'] + '\n', encoding='ascii')
        for name in ['as', 'clang']:
            obj = work / ('invalid_' + name + '.o')
            command = [tools[name], '--64', '--fatal-warnings', str(assembly), '-o', str(obj)] if name == 'as' else [tools[name], '-c', '-target', 'x86_64-unknown-linux-gnu', '-Wa,--fatal-warnings', str(assembly), '-o', str(obj)]
            result = subprocess.run(command, check=False, capture_output=True, text=True, timeout=60)
            require(result.returncode != 0 and bool(result.stderr.strip()), f'{name} accepted invalid VSIB case: {case["name"]}')
    print(f'External VSIB negative references OK: {len(cases)} cases rejected by both tools with fatal warnings')


def inventory() -> None:
    groups = json.loads((ROOT / 'Tools' / 'isa_x86.json').read_bytes())['instructions']
    totals = {'EVEX': [0, set()], 'AVX512-category EVEX': [0, set()]}
    for group in groups:
        for row in group['instructions']:
            if 'EVEX' not in row.get('op', ''):
                continue
            signature = next((row[key] for key in ['any', 'x64', 'x86', 'apx'] if key in row), '')
            signature = re.sub(r'^(?:\[[^\]]+\]\s*)+', '', signature)
            name = signature.split()[0].split('{')[0] if signature else ''
            require(bool(name) and name.isalnum(), 'Unrecognized ISA mnemonic signature')
            categories = ['EVEX']
            if 'AVX512' in group.get('category', '').split():
                categories.append('AVX512-category EVEX')
            for category in categories:
                totals[category][0] += 1
                totals[category][1].add(name)
    for category, (rows, names) in totals.items():
        print(f'Local ISA inventory, {category}: {rows} source rows / {len(names)} distinct base mnemonics')
    print('Source rows are not expanded operand forms; this is not a universal ISA instruction count.')


def main() -> None:
    parser = argparse.ArgumentParser(description='Verify EVEX generation and independent reference bytes without executing EVEX instructions.')
    parser.add_argument('--assemblers', action='store_true', help='Check every Golden sequence with GNU as and Clang; requires as, clang, objcopy and objdump')
    parser.add_argument('--inventory', action='store_true', help='Count EVEX source rows in the supplied isa_x86.json')
    args = parser.parse_args()
    verify_generator(gen.SOURCE.read_bytes())
    values, statements = golden_bytes()
    if args.assemblers:
        verify_assemblers(values, statements)
    if args.inventory:
        inventory()


if __name__ == '__main__':
    try:
        main()
    except (ValueError, OSError, subprocess.TimeoutExpired) as error:
        print(f'ERROR: {error}', file=sys.stderr)
        raise SystemExit(1)
