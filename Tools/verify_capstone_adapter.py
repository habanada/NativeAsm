from __future__ import annotations

import argparse
import ctypes
import hashlib
import json
import sys
import tempfile
from pathlib import Path

from encoding_reference import assemble, require, run, tool
import verify_pascal_encoding as pascal


def header_layout(include: Path, folder: Path) -> dict:
    fields = ['id', 'alias_id', 'address', 'size', 'bytes', 'mnemonic', 'op_str', 'is_alias', 'usesAliasDetails', 'illegal', 'detail']
    values = {'api_major': 'CS_API_MAJOR', 'api_minor': 'CS_API_MINOR', 'prerelease': 'CS_VERSION_PRE_RELEASE',
              'architecture': 'CS_ARCH_X86', 'mode': 'CS_MODE_64', 'pointer_size': 'sizeof(void*)',
              'size': 'sizeof(cs_insn)', 'alignment': '_Alignof(cs_insn)', 'byte_capacity': 'sizeof(((cs_insn*)0)->bytes)'}
    values.update({f'offset_{name}': f'offsetof(cs_insn, {name})' for name in fields})
    text = '#include <capstone/capstone.h>\n#include <stddef.h>\n#include <stdio.h>\nint main(void) {\n'
    text += 'puts("{");\n'
    for i, (key, value) in enumerate(values.items()):
        suffix = ',' if i < len(values)-1 else ''
        text += f'printf("\\"{key}\\": %zu{suffix}\\n", (size_t)({value}));\n'
    text += 'puts("}");\nreturn 0;\n}\n'
    source = folder / 'capstone_abi.c'
    source.write_text(text, encoding='ascii')
    layouts = []
    for compiler in ('gcc', 'clang'):
        exe = folder / ('layout_' + compiler)
        run([tool(compiler), '-std=c11', '-Wall', '-Wextra', '-Werror', '-I' + str(include), str(source), '-o', str(exe)])
        layouts.append(json.loads(run([str(exe)]).stdout))
    require(layouts[0] == layouts[1], 'GCC/Clang Capstone header layout disagreement')
    insn, architecture = pascal.capstone_abi(6, 0, pascal.CAPSTONE6_ALPHA11_SHA256)
    expected = {'api_major': 6, 'api_minor': 0, 'prerelease': 0xA00B, 'architecture': architecture, 'mode': 8,
                'pointer_size': ctypes.sizeof(ctypes.c_void_p), 'size': ctypes.sizeof(insn),
                'alignment': ctypes.alignment(insn), 'byte_capacity': ctypes.sizeof(dict(insn._fields_)['bytes'])}
    expected.update({f'offset_{name}': getattr(insn, name).offset for name in fields})
    require(layouts[0] == expected, 'Capstone Alpha11 headers disagree with the explicit ctypes adapter')
    return layouts[0]


def guard_checks() -> int:
    rejected = 0
    for major, minor, fingerprint in [(4, 0, ''), (6, 1, pascal.CAPSTONE6_ALPHA11_SHA256), (6, 0, '0'*64), (7, 0, '')]:
        try:
            pascal.capstone_abi(major, minor, fingerprint)
        except ValueError:
            rejected += 1
        else:
            raise ValueError(f'Unverified Capstone ABI accepted: {major}.{minor}')
    old, architecture = pascal.capstone_abi(3, 0, '')
    require(architecture == 3 and ctypes.sizeof(old) == 240 and old.address.offset == 8 and old.detail.offset == 232,
            'Existing 64-bit Capstone 3 layout changed')
    return rejected


def decoder_checks(library: Path, folder: Path) -> dict:
    statements = ['vaddps zmm1{k3}{z}, zmm2, zmmword ptr [r12+64]',
                  'vaddps zmm31{k7}{z}, zmm30, zmm29, {rd-sae}',
                  'vminps zmm1{k2}, zmm2, zmm3, {sae}',
                  'vmovups zmm30{k1}{z}, zmmword ptr [r13+128]', 'kmovw k7, r11d',
                  'vgatherdps xmm31{k7}, [r13+xmm29*8+508]']
    blobs = assemble(statements, folder, 'adapter_cases')
    sizes = {'vgatherdps': 32}
    cases = [dict(asm=s, request=pascal.request_for(s, sizes), hex=b.hex()) for s, b in zip(statements, blobs)]
    wrong = [(0, statements[0].replace('vaddps', 'vsubps')),
             (0, statements[0].replace('zmm1', 'zmm4')),
             (0, statements[0].replace('zmm2', 'zmm5')),
             (0, statements[0].replace('{k3}', '{k2}')),
             (0, statements[0].replace('{z}', '')),
             (0, statements[0].replace('r12', 'r11')),
             (0, statements[0].replace('+64', '+128')),
             (0, statements[0].replace('zmmword', 'ymmword')),
             (1, statements[1].replace('rd-sae', 'ru-sae')),
             (2, statements[2].replace(', {sae}', ''))]
    for index, expectation in wrong:
        request = pascal.request_for(expectation, sizes)
        require(request != cases[index]['request'], 'Decoder negative control did not change the expectation')
        cases.append(dict(asm=expectation, request=request, hex=blobs[index].hex()))
    for blob in [blobs[0]+b'\x90', blobs[0][:1], b'']:
        cases.append(dict(asm=statements[0], request=cases[0]['request'], hex=blob.hex()))
    manifest = folder / 'adapter_cases.json'
    manifest.write_text(json.dumps({'library': str(library), 'cases': cases, 'memory_widths': sizes}))
    result = run([sys.executable, str(Path(pascal.__file__).resolve()), '--capstone-child', str(manifest)])
    report = json.loads(result.stdout)
    require(report['api'] == '6.0' and report['architecture'] == 4 and report['instruction_struct_bytes'] == 256, 'Wrong decoder ABI')
    require(report['stats']['EVEX'] == {'full_match': 4, 'no_decode': 2, 'mismatch': 12, 'address_format_normalized': 0},
            'Decoder lost a semantic/length/VSIB-annotation rejection')
    require(report['stats']['Opmask'] == {'full_match': 1, 'no_decode': 0, 'mismatch': 0, 'address_format_normalized': 0},
            'Opmask smoke test failed')
    return {'positive_matches': 5, 'detected_semantic_mutations': len(wrong), 'detected_trailing_bytes': 1,
            'rejected_truncated_or_empty': 2, 'vsib_annotation_mismatch_preserved': 1}


def address_checks(library: Path, folder: Path) -> dict:
    statements = ['vpandd zmm17{k7}, zmm18, zmmword ptr [-2147483648]',
                  'vpandd zmm17{k7}, zmm18, zmmword ptr [2147483647]',
                  'addr32 vpandd zmm17{k7}, zmm18, zmmword ptr [4294967295]']
    blobs = assemble(statements, folder, 'address_cases')
    cases = [dict(asm=s, request=pascal.request_for(s, {}), hex=b.hex()) for s,b in zip(statements,blobs)]
    wrong = [statements[0].replace('-2147483648', '-2147483647'),
             statements[0].replace('-2147483648', '2147483648'),
             statements[0].replace('[-2147483648]', '[rax-2147483648]'),
             statements[0].replace('zmmword', 'ymmword'), 'addr32 ' + statements[0]]
    for expectation in wrong:
        request = pascal.request_for(expectation, {})
        require(pascal.comparable_request(request) != pascal.comparable_request(cases[0]['request']), 'Address normalization lost a semantic distinction')
        cases.append(dict(asm=expectation, request=request, hex=blobs[0].hex()))
    for expression in ('rax-2147483648', 'rip-2147483648', 'r12*4-2147483648'):
        first = pascal.request_for(statements[0].replace('-2147483648', expression), {})
        second = pascal.request_for(statements[0].replace('-2147483648', expression.replace('-2147483648', '+18446744071562067968')), {})
        require(pascal.comparable_request(first) != pascal.comparable_request(second), 'Only absolute addresses may normalize')
    manifest = folder / 'address_cases.json'
    manifest.write_text(json.dumps({'library': str(library), 'cases': cases, 'memory_widths': {}}))
    result = run([sys.executable, str(Path(pascal.__file__).resolve()), '--capstone-child', str(manifest)])
    stats = json.loads(result.stdout)['stats']['EVEX']
    require(stats == {'full_match': 3, 'no_decode': 0, 'mismatch': 5, 'address_format_normalized': 2}, 'Address normalization decoder controls')
    return {'positive_addresses': 3, 'format_normalized': 2, 'detected_address_mutations': 5, 'relative_addresses_preserved': 3}


def main() -> int:
    parser = argparse.ArgumentParser(description='Validate the supplied Capstone Alpha11 ABI and decoder adapter without changing production sources.')
    parser.add_argument('--capstone', required=True, type=Path)
    parser.add_argument('--include', required=True, type=Path)
    parser.add_argument('--report', type=Path)
    args = parser.parse_args()
    library, include = args.capstone.resolve(), args.include.resolve()
    require(library.is_file() and (include/'capstone/capstone.h').is_file(), 'Missing library or matching Capstone headers')
    require(hashlib.sha256(library.read_bytes()).hexdigest() == pascal.CAPSTONE6_ALPHA11_SHA256, 'Not the verified Alpha11 library')
    with tempfile.TemporaryDirectory(prefix='nativeasm-capstone-abi-') as temp:
        folder = Path(temp)
        report = {'layout': header_layout(include, folder), 'rejected_unverified_abis': guard_checks(),
                  'decoder': decoder_checks(library, folder), 'addresses': address_checks(library, folder), 'library_sha256': pascal.CAPSTONE6_ALPHA11_SHA256}
    if args.report:
        args.report.write_text(json.dumps(report, indent=2)+'\n')
    print(json.dumps(report, indent=2))
    return 0


if __name__ == '__main__':
    raise SystemExit(main())
