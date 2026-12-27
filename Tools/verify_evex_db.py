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
import generate_evex_integer_family_tests as families
import generate_evex_fma_family_tests as fma
import generate_evex_permutation_tests as permutation
import generate_evex_immediate_tests as immediate
import generate_evex_fixed_immediate_tests as fixed_immediate
import generate_evex_compare_tests as compare
import generate_evex_insert_extract_tests as insert_extract
import generate_evex_dq_tests as dq
import generate_evex_dq_convert_tests as dq_convert
import generate_evex_bw_pack_mul_tests as bw_pack
import generate_evex_bw_compare_tests as bw_compare
import generate_evex_text_tests as text_scan
import generate_evex_byte_algorithms_tests as byte_algorithms
import generate_evex_vbmi_tests as vbmi
import generate_evex_vbmi2_shift_tests as shifts

ROOT = Path(__file__).resolve().parents[1]
TESTS = ROOT / 'Tests' / 'DUnitX' / 'NativeAsm.Tests.X86Evex.pas'
REFERENCE = ROOT / 'Tests' / 'References' / 'evex_reference.s'
INVALID_REFERENCE = ROOT / 'Tests' / 'References' / 'evex_vsib_invalid.json'
SAE_INVALID_REFERENCE = ROOT / 'Tests' / 'References' / 'evex_sae_invalid.json'
MOVE_INVALID_REFERENCE = ROOT / 'Tests' / 'References' / 'evex_move_invalid.json'
ARITHMETIC_TESTS = ROOT / 'Tests' / 'DUnitX' / 'NativeAsm.Tests.EvexArithmetic.pas'
ARITHMETIC_INVALID_REFERENCE = ROOT / 'Tests' / 'References' / 'evex_arithmetic_invalid.json'
INTEGER_TESTS = ROOT / 'Tests' / 'DUnitX' / 'NativeAsm.Tests.EvexInteger.pas'
INTEGER_INVALID_REFERENCE = ROOT / 'Tests' / 'References' / 'evex_integer_invalid.json'
FAMILY_TESTS = ROOT / 'Tests/DUnitX/NativeAsm.Tests.EvexInteger.Families.inc'
FAMILY_REFERENCE = ROOT / 'Tests/References/evex_integer_families_reference.s'
FAMILY_INVALID_REFERENCE = ROOT / 'Tests/References/evex_integer_families_invalid.json'
FMA_TESTS = ROOT / 'Tests/DUnitX/NativeAsm.Tests.EvexFma.Golden.inc'
FMA_REFERENCE = ROOT / 'Tests/References/evex_fma_reference.s'
FMA_INVALID_REFERENCE = ROOT / 'Tests/References/evex_fma_invalid.json'
PERM_TESTS = ROOT / 'Tests/DUnitX/NativeAsm.Tests.EvexPermutation.Golden.inc'
PERM_REFERENCE = ROOT / 'Tests/References/evex_permutation_reference.s'
PERM_INVALID_REFERENCE = ROOT / 'Tests/References/evex_permutation_invalid.json'
IMMEDIATE_TESTS = ROOT / 'Tests/DUnitX/NativeAsm.Tests.EvexImmediate.Golden.inc'
IMMEDIATE_REFERENCE = ROOT / 'Tests/References/evex_immediate_reference.s'
IMMEDIATE_INVALID_REFERENCE = ROOT / 'Tests/References/evex_immediate_invalid.json'
FIXED_IMMEDIATE_TESTS = ROOT / 'Tests/DUnitX/NativeAsm.Tests.EvexFixedImmediate.Golden.inc'
FIXED_IMMEDIATE_REFERENCE = ROOT / 'Tests/References/evex_fixed_immediate_reference.s'
FIXED_IMMEDIATE_INVALID_REFERENCE = ROOT / 'Tests/References/evex_fixed_immediate_invalid.json'
COMPARE_TESTS = ROOT / 'Tests/DUnitX/NativeAsm.Tests.EvexCompare.Golden.inc'
COMPARE_REFERENCE = ROOT / 'Tests/References/evex_compare_reference.s'
COMPARE_INVALID_REFERENCE = ROOT / 'Tests/References/evex_compare_invalid.json'
INSERT_EXTRACT_TESTS = ROOT / 'Tests/DUnitX/NativeAsm.Tests.EvexInsertExtract.Golden.inc'
INSERT_EXTRACT_REFERENCE = ROOT / 'Tests/References/evex_insert_extract_reference.s'
INSERT_EXTRACT_INVALID_REFERENCE = ROOT / 'Tests/References/evex_insert_extract_invalid.json'
DQ_TESTS = ROOT / 'Tests/DUnitX/NativeAsm.Tests.EvexDq.Golden.inc'
DQ_REFERENCE = ROOT / 'Tests/References/evex_dq_reference.s'
DQ_INVALID_REFERENCE = ROOT / 'Tests/References/evex_dq_invalid.json'
DQ_CONVERT_TESTS = ROOT / 'Tests/DUnitX/NativeAsm.Tests.EvexDqConvert.Golden.inc'
DQ_CONVERT_REFERENCE = ROOT / 'Tests/References/evex_dq_convert_reference.s'
DQ_CONVERT_INVALID_REFERENCE = ROOT / 'Tests/References/evex_dq_convert_invalid.json'
BW_TESTS = ROOT / 'Tests/DUnitX/NativeAsm.Tests.EvexBw.Golden.inc'
BW_REFERENCE = ROOT / 'Tests/References/evex_bw_reference.s'
BW_INVALID_REFERENCE = ROOT / 'Tests/References/evex_bw_invalid.json'
BW_PACK_TESTS = ROOT / 'Tests/DUnitX/NativeAsm.Tests.EvexBwPackMul.Golden.inc'
BW_PACK_REFERENCE = ROOT / 'Tests/References/evex_bw_pack_mul_reference.s'
BW_PACK_INVALID_REFERENCE = ROOT / 'Tests/References/evex_bw_pack_mul_invalid.json'
BW_COMPARE_TESTS = ROOT / 'Tests/DUnitX/NativeAsm.Tests.EvexBwCompare.Golden.inc'
BW_COMPARE_REFERENCE = ROOT / 'Tests/References/evex_bw_compare_reference.s'
BW_COMPARE_INVALID_REFERENCE = ROOT / 'Tests/References/evex_bw_compare_invalid.json'
BW_SHIFT_TESTS = ROOT / 'Tests/DUnitX/NativeAsm.Tests.EvexBwShift.Golden.inc'
BW_SHIFT_REFERENCE = ROOT / 'Tests/References/evex_bw_shift_reference.s'
BW_SHIFT_INVALID_REFERENCE = ROOT / 'Tests/References/evex_bw_shift_invalid.json'
TEXT_TESTS = ROOT / 'Tests/DUnitX/NativeAsm.Tests.EvexText.Golden.inc'
TEXT_REFERENCE = ROOT / 'Tests/References/evex_text_reference.s'
TEXT_INVALID_REFERENCE = ROOT / 'Tests/References/evex_text_invalid.json'
BYTE_ALG_TESTS = ROOT / 'Tests/DUnitX/NativeAsm.Tests.EvexByteAlgorithms.Golden.inc'
BYTE_ALG_REFERENCE = ROOT / 'Tests/References/evex_byte_algorithms_reference.s'
BYTE_ALG_INVALID_REFERENCE = ROOT / 'Tests/References/evex_byte_algorithms_invalid.json'
VBMI_TESTS = ROOT / 'Tests/DUnitX/NativeAsm.Tests.EvexVbmi.Golden.inc'
VBMI_REFERENCE = ROOT / 'Tests/References/evex_vbmi_reference.s'
VBMI_INVALID_REFERENCE = ROOT / 'Tests/References/evex_vbmi_invalid.json'
SHIFT_TESTS = ROOT / 'Tests/DUnitX/NativeAsm.Tests.EvexVbmi2Shift.Golden.inc'
SHIFT_REFERENCE = ROOT / 'Tests/References/evex_vbmi2_shift_reference.s'
SHIFT_INVALID_REFERENCE = ROOT / 'Tests/References/evex_vbmi2_shift_invalid.json'
BW_SHUFFLE_TESTS = ROOT / 'Tests/DUnitX/NativeAsm.Tests.EvexBwShuffle.Golden.inc'
BW_SHUFFLE_REFERENCE = ROOT / 'Tests/References/evex_bw_shuffle_reference.s'
BW_SHUFFLE_INVALID_REFERENCE = ROOT / 'Tests/References/evex_bw_shuffle_invalid.json'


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



def verify_test_fixture_layouts() -> None:
    db = (ROOT / 'Source/NativeAsm.Evex.Db.pas').read_text(encoding='utf-8-sig')
    match = re.search(r'TEvexOperandLayout\s*=\s*\(([^)]+)\)', db)
    require(match is not None, 'Missing EVEX layout enum')
    layouts = set(re.findall(r'\beol\w+\b', match.group(1)))
    fixtures = [
        ('NativeAsm.Tests.EvexBuilder.pas', 'procedure TEvexBuilderTests.AllEvexFormsThroughBuilder;', 'procedure TEvexBuilderTests.KshiftBuilderPrefixAndFailure;'),
        ('NativeAsm.Tests.EvexRuntime.pas', 'function FormOperands(FormIndex, Disp: Integer; Scale: TX86Scale): TArray<TX86Operand>;', 'function FormOptions(FormIndex: Integer;'),
        ('NativeAsm.Tests.X86Evex.pas', 'function TEvexEncodingTests.FormOperands(FormIndex: Integer): TArray<TX86Operand>;', 'function TEvexEncodingTests.FormLengthHint(FormIndex: Integer): TEvexVectorLengthHint;'),
    ]
    source_dir = ROOT / 'Tests/DUnitX'
    for name, start, end in fixtures:
        source = (source_dir / name).read_text(encoding='utf-8-sig')
        require(start in source and end in source, f'Missing form fixture: {name}')
        body = source.split(start, 1)[1].split(end, 1)[0]
        missing = layouts - set(re.findall(r'\beol\w+\b', body))
        require(not missing, f'{name} does not handle EVEX layouts: {sorted(missing)}')
    builder = (source_dir / fixtures[0][0]).read_text(encoding='utf-8-sig')
    runtime = (source_dir / fixtures[1][0]).read_text(encoding='utf-8-sig')
    main = (source_dir / fixtures[2][0]).read_text(encoding='utf-8-sig')
    require('if F^.Layout in [eolKrm, eolM2v] then O.MaskID := 0;' in builder, 'Builder test mask-conversion options missing')
    require('not (TEvexInstructionDb.Form(FormIndex)^.Layout in [eolKrm, eolM2v])' in runtime, 'Runtime test mask-conversion options missing')
    for method in ('SelectsAllFormGroups', 'StandaloneSaeSelection', 'RejectsSaeRoundingCombinations', 'SaeApiDefaultsUnchanged', 'CpuGateLeavesOfflineEncodingAvailable'):
        start = f'procedure TEvexEncodingTests.{method};'
        require(start in main, f'Missing EVEX test method {method}')
        body = main.split(start, 1)[1].split('\nend;', 1)[0]
        require('eolKrm, eolM2v' in body and 'Opt.MaskID := 0;' in body, f'{method} does not handle unmasked conversions')
    require('else if I < 2073 then Expected := [eeAVX512VBMI]' in main and 'else if I < 2193 then Expected := [eeAVX512VBMI2]' in main, 'VBMI/VBMI2 independent FeatureMetadata expectations missing')
    require('S.CpuAvx512VBMI := False;' in main and 'S.CpuAvx512VBMI2 := False;' in main, 'New feature CPU gate negative tests missing')
    require('for Mode := 6 to 459 do CheckPendingPrefix(P, Mode)' in builder, 'VBMI Builder pending-prefix regression incomplete')
    fixture = (source_dir / 'NativeAsm.Tests.EvexVbmi.pas').read_text(encoding='utf-8-sig')
    method_names = re.findall(r'\[Test\]\s+procedure\s+(\w+);', fixture)
    require(len(method_names) == len(set(method_names)) == 10, 'VBMI/VBMI2 fixture test inventory differs')
    golden = (source_dir / 'NativeAsm.Tests.EvexVbmi.Golden.inc').read_text(encoding='utf-8-sig')
    require(all(f'procedure TEvexVbmiTests.{name};' in (fixture + golden) for name in method_names), 'VBMI test method implementation missing')
    for ext in ('dpr', 'dproj'):
        project = (ROOT / f'Tests/NativeAsmDUnitXTests.{ext}').read_text(encoding='utf-8-sig')
        require(project.count('DUnitX\\NativeAsm.Tests.EvexVbmi.pas') == 1, 'VBMI fixture missing/duplicated in project')
    fixture2 = (source_dir / 'NativeAsm.Tests.EvexVbmi2Shift.pas').read_text(encoding='utf-8-sig')
    methods2 = re.findall(r'\[Test\]\s+procedure\s+(\w+);', fixture2)
    require(len(methods2) == len(set(methods2)) == 11, 'VBMI2 funnel shift test inventory differs')
    golden2 = SHIFT_TESTS.read_text(encoding='utf-8-sig')
    require(all(f'procedure TEvexVbmi2ShiftTests.{name};' in (fixture2 + golden2) for name in methods2), 'Funnel shift method implementation missing')
    for ext in ('dpr', 'dproj'):
        project = (ROOT / f'Tests/NativeAsmDUnitXTests.{ext}').read_text(encoding='utf-8-sig')
        require(project.count('DUnitX\\NativeAsm.Tests.EvexVbmi2Shift.pas') == 1, 'Funnel shift fixture missing/duplicated in project')
    print(f'EVEX test fixtures: {len(layouts)}/{len(layouts)} layouts in Builder, Runtime and X86Evex; conversion mask rules preserved')


def verify_generator(data: bytes) -> int:
    verify_test_fixture_layouts()
    source = json.loads(data)
    generated = gen.generate(data)
    require(gen.OUTPUT.read_bytes() == generated.encode('utf-8'), 'EVEX generated database is stale')
    require('\n' not in generated.replace('\r\n', ''), 'Generated EVEX database is not CRLF')
    require(all(len(line) <= 1023 for line in generated.splitlines()), 'Generated EVEX source exceeds the Delphi line length limit')
    require(hashlib.sha256(data).hexdigest() in generated, 'EVEX source hash is missing')
    records = form_records(generated)
    sigs = signatures(generated)
    instructions, groups = gen.parse_source(data)
    by_name = {item['mnemonic']: item for item in instructions}
    def group_instruction(group):
        instruction = by_name[group['mnemonic']]
        if 'variant' in group:
            instruction = {key: value for key, value in instruction['variants'][group['variant']].items() if key != 'vector_bits'}
        return instruction
    def form_group_count(group):
        entry = group_instruction(group)
        layout = entry['layout']
        if layout in ('compress', 'expand'): return 2
        if layout == 'scalar_broadcast': return 2
        if layout == 'packed_abs': return 3 if entry['broadcast_bits'] else 2
        if layout in ('rvm', 'rm', 'convert', 'move', 'rmi', 'rvmi', 'vmi', 'kvm', 'kvmi'):
            return 3 if entry.get('broadcast_bits', 0) or layout in ('rm', 'move') else 2
        if layout in ('insert', 'extract'): return 2
        return 1
    expected_count = sum(form_group_count(group) for group in groups)
    require(len(records) == expected_count == len(sigs), 'Generated form count mismatch')
    require(hashlib.sha256('\n'.join(records[:2001]).encode()).hexdigest() == 'a76f71075adf740b3bfd4221b892417537be976a32bf987b98374c158b399092', 'Existing form prefix changed')
    require(hashlib.sha256('\n'.join(sigs[:2001]).encode()).hexdigest() == '673a029f6085ae94f7efde4278ed9bb36cd72ac8ed2b82a416e0fc007715ee23', 'Existing signature prefix changed')
    require(all('FixedRegValue: 0' in record for record in records[:1170]), 'Historical EVEX forms gained a fixed ModRM field value')
    stable_records = [re.sub(r'; FixedRegValue: 0\)$', ')', record) for record in records]
    legacy_records = [record.split('; Layout:', 1)[0] + ')' for record in stable_records[:36]]
    require(hashlib.sha256('\n'.join(legacy_records).encode()).hexdigest() == 'ca4b02bf0be8baf32154d3a6551badcb7150ed52b80cd44b24394b443d7c7b5c', 'Existing RVM form metadata changed')
    require(hashlib.sha256('\n'.join(sigs[:36]).encode()).hexdigest() == '50740dfe10a250a54ca9a68373d53d755197f6a7bf0e67dd16201ebc1c69164b', 'Existing RVM signatures or form IDs changed')
    existing_form_records = [record.split('; RmRegisterLength:', 1)[0] + ')' for record in records[:84]]
    require(hashlib.sha256('\n'.join(existing_form_records).encode()).hexdigest() == 'e0479c5205b6f83e9e1c2b46f085b63555cbeda917a8ab9ee07e99828fba1d43', 'Existing RVM and VSIB form metadata changed')
    require(hashlib.sha256('\n'.join(sigs[:84]).encode()).hexdigest() == '30cd5e5b46c0f43f60aa9ff8df04229521aad0e62009ef28ad9b5fca9698cf41', 'Existing RVM and VSIB signatures or form IDs changed')
    require(hashlib.sha256('\n'.join(stable_records[:138]).encode()).hexdigest() == 'f64d9d9f1d4598545ecb98ea5169479d0bb5af7a2aa4f3da4e852d8923d8df9b', 'Existing non-move form metadata changed')
    require(hashlib.sha256('\n'.join(sigs[:138]).encode()).hexdigest() == '9048614eeb4f95376edfa1c3fa8832d652facc525dd3f6c770e944e4ef1cc1a1', 'Existing non-move signatures/IDs changed')
    require(hashlib.sha256('\n'.join(stable_records[:210]).encode()).hexdigest() == '65b00ebebf11e50eaa40d5529e781ec3515a1e1445f590b927c7e69cd9393d16', 'Existing vector and move form metadata changed')
    require(hashlib.sha256('\n'.join(sigs[:210]).encode()).hexdigest() == 'ec225a3e6cc6c988a2d6270ef24092781d51225b4db88226ec997f2c24e62182', 'Existing vector and move signatures/IDs changed')
    names = [item['mnemonic'] for item in instructions]
    require(names[34:40] == ['vmulps', 'vmulpd', 'vsubps', 'vsubpd', 'vdivps', 'vdivpd'], 'Floating-point arithmetic mnemonic IDs changed')
    require(hashlib.sha256('\n'.join(stable_records[:264]).encode()).hexdigest() == '16d88d79aadfdf350d4af046e66cb0dded6904a351bb78d9c4d2726d005cdf86', 'Floating-point arithmetic form metadata changed')
    require(hashlib.sha256('\n'.join(sigs[:264]).encode()).hexdigest() == 'ec4efa610882d852ab23c9a17258050d0e3ada24740de893a004bcfa977f390e', 'Floating-point arithmetic signatures/IDs changed')
    require(names[40:44] == ['vpaddd', 'vpaddq', 'vpsubd', 'vpsubq'], 'Integer addition and subtraction mnemonic IDs changed')
    require(hashlib.sha256('\n'.join(stable_records[:300]).encode()).hexdigest() == '0623c4f70c6efe9bf42053dfed3a1a9d13570d388e78fc27997caa4eee415fa6', 'Integer addition and subtraction form metadata changed')
    require(hashlib.sha256('\n'.join(sigs[:300]).encode()).hexdigest() == '10076608a0e3fa72b6edfa3f8ca733e9d58747d1e6b0fe202772472483bdb5a2', 'Integer addition and subtraction signatures/IDs changed')
    require(tuple(names[44:71]) == families.NAMES, 'Integer family mnemonic IDs changed')
    families.reviewed()
    fma.reviewed()
    permutation.reviewed()
    require(tuple(names[129:140]) == tuple(s[0] for s in immediate.SPECS[:11]), 'Immediate-controlled full-tuple mnemonic IDs changed')
    require(tuple(names[140:150]) == tuple(s[0] for s in fixed_immediate.SPECS), 'Fixed-ModRM immediate shift and rotate mnemonic IDs changed')
    require(tuple(names[150:164]) == tuple(s[0] for s in compare.SPECS), 'K-destination compare and test mnemonic IDs changed')
    require(tuple(names[164:172]) == tuple(s[0] for s in insert_extract.SPECS), 'Tuple4 insert and extract mnemonic IDs changed')
    require(hashlib.sha256('\n'.join(stable_records[:1410]).encode()).hexdigest() == '27bb9f9e45756d01aa7f10e85830251241f3a5e39dbd39f7e686e2ad4284edc7', 'Tuple4 insert and extract form metadata changed')
    require(hashlib.sha256('\n'.join(sigs[:1410]).encode()).hexdigest() == '343271fe73197dfda68d5eec584cc9af43ff01d54fdbd4ae309556f9685a08ff', 'Tuple4 insert and extract signatures/IDs changed')
    require(tuple(names[172:189]) == tuple(s[0] for s in dq.RVM_SPECS + dq.TUPLE_SPECS), 'AVX-512DQ mnemonic IDs changed')
    require(hashlib.sha256('\n'.join(stable_records[:1515]).encode()).hexdigest() == '22619214d16703df12bf3894b2a85a29d8242632bfab8baa858ca48433daeee0', 'AVX-512DQ form metadata changed')
    require(hashlib.sha256('\n'.join(sigs[:1515]).encode()).hexdigest() == '1baca4db2ef1a3cc23a9ac908b03d95b9f7b093060aa4f42cde181fe31057434', 'AVX-512DQ signatures/IDs changed')
    require(tuple(names[189:201]) == tuple(s[0] for s in dq_convert.SPECS), 'DQ conversion mnemonic IDs changed')
    require(hashlib.sha256('\n'.join(stable_records[:543]).encode()).hexdigest() == '11f36f0dc16653a2bdaab6334beb17b94a8aa766ece2c05df38fa50fb8755819', 'Integer family form metadata changed')
    require(hashlib.sha256('\n'.join(sigs[:543]).encode()).hexdigest() == 'fca3744b27de35bba96cae75e3b39151e9e8d0f4099c0e60f2228805fdccd00b', 'Integer family signatures/IDs changed')
    require(hashlib.sha256('\n'.join(stable_records[:867]).encode()).hexdigest() == '31f2a5d247576885c8ce6cb6584cc6c2c5d88c76fb7cc0eb7e2c26ea708e275c', 'Packed FMA form metadata changed')
    require(hashlib.sha256('\n'.join(sigs[:867]).encode()).hexdigest() == 'f19725cbe9e00d95c5be43e3801ebdae206e6db58a69f9301441a38077363d07', 'Packed FMA signatures/IDs changed')
    require(hashlib.sha256('\n'.join(stable_records[:1053]).encode()).hexdigest() == '91767f7d0691219639f4b1d2cb41e5f9d683f8804ea0f7c4286e0da3d99badc9', 'Permutation and unpack form metadata changed')
    require(hashlib.sha256('\n'.join(sigs[:1053]).encode()).hexdigest() == '887922a3ca3d7e87c08b61e78e6aeebee2ae6da071ce12235619cdd9795eb11d', 'Permutation and unpack signatures/IDs changed')
    require(hashlib.sha256('\n'.join(stable_records[:1170]).encode()).hexdigest() == 'c45f19efaf7d83785673096514e34adbb64ca8fb5f853dd8333ea8bc4b9159e2', 'Immediate-controlled full-tuple form metadata changed')
    require(hashlib.sha256('\n'.join(sigs[:1170]).encode()).hexdigest() == '159c8f2d9ac5ec27ad605516397207a77e8be85d352ef46a823471e3052357a7', 'Immediate-controlled full-tuple signatures/IDs changed')
    require(hashlib.sha256('\n'.join(stable_records[:1260]).encode()).hexdigest() == '4ba53f80795db3fb253314470e53c8f140a10a9afaff56ccb62abc4969dcb1cd', 'Fixed-ModRM immediate shift and rotate form metadata changed')
    require(hashlib.sha256('\n'.join(sigs[:1260]).encode()).hexdigest() == '2491eb4b89659865e4fac7768ab3ffc1a18cb17dd7215b98f7ca0b2381f7b25e', 'Fixed-ModRM immediate shift and rotate signatures/IDs changed')
    require(hashlib.sha256('\n'.join(stable_records[:1386]).encode()).hexdigest() == '72d5c9bc28c26ebd3c5ba029802305bd1713e9ac4604f221a637a5697113610b', 'K-destination compare and test form metadata changed')
    require(hashlib.sha256('\n'.join(sigs[:1386]).encode()).hexdigest() == 'b51c5de30fcbe82d246dc7ba558e300f7ab91b67e65f4bf64f252b4e6d63d89d', 'K-destination compare and test signatures/IDs changed')
    require(hashlib.sha256('\n'.join(stable_records[:1623]).encode()).hexdigest() == 'b99fceb4c6cc7631c58b884a35dc8c1d1e23ba0cc2a8d443d38a43a6941f5747', 'Existing DQ conversion form metadata changed')
    require(hashlib.sha256('\n'.join(sigs[:1623]).encode()).hexdigest() == '49bae9a0554e9c87b1b6f63e77a3aee3cb9503edd98db75094cc86294649d88f', 'Existing DQ conversion signatures changed')
    require(tuple(names[223:238]) == bw_pack.OPS, 'BW pack/multiply IDs changed')
    require(hashlib.sha256('\n'.join(stable_records[:1755]).encode()).hexdigest() == '8b63b13ea140a04eb7690138b25d628c7ed014995ce1bdfdaa7ce51a91c79891', 'Existing BW arithmetic form metadata changed')
    require(hashlib.sha256('\n'.join(sigs[:1755]).encode()).hexdigest() == '5f38f4914379a3884f860dbcb7f704b18039d738e17d5d8fab0de12cf28db898', 'Existing BW arithmetic signatures changed')
    require(tuple(names[238:246]) == bw_compare.OPS, 'BW K-destination mnemonic IDs changed')
    require(tuple(names[246:252]) == ('vpsllw', 'vpsrlw', 'vpsraw', 'vpsllvw', 'vpsrlvw', 'vpsravw'), 'BW word shift mnemonic IDs changed')
    require(tuple(names[252:255]) == ('vpshufhw', 'vpshuflw', 'vpalignr'), 'BW immediate shuffle mnemonic IDs changed')
    require(tuple(names[265:273]) == byte_algorithms.NAMES, 'Byte algorithm mnemonic IDs changed')
    require(tuple(names[273:280]) == vbmi.NAMES, 'VBMI/VBMI2 mnemonic IDs changed')
    require(tuple(names[280:292]) == shifts.NAMES, 'VBMI2 funnel shift mnemonic IDs changed')
    require(hashlib.sha256('\n'.join(records[:2097]).encode()).hexdigest() == '022d629aec00bae518460879398c25a0e5e202b90d3d1e20b1dedf02deaef3c8', 'Existing form metadata changed')
    require(hashlib.sha256('\n'.join(sigs[:2097]).encode()).hexdigest() == '6919a508377c031ccc66abba0997d2849320b3559e7e91bfe796eaab7ce1d1b8', 'Existing signatures changed')
    require(hashlib.sha256('\n'.join(stable_records[:1845]).encode()).hexdigest() == '92c7651cd8a8f0f482812fef2e62ee24d80c99ab4ea211d00bf55f431ac982a5', 'Existing BW pack/multiply metadata changed')
    require(hashlib.sha256('\n'.join(sigs[:1845]).encode()).hexdigest() == '54817d3dd01e3de5d8f4df00d2d62105c9996f0aa3b87de407c204e507f71c4d', 'Existing BW pack/multiply form signatures changed')
    require(hashlib.sha256('\n'.join(records[:1893]).encode()).hexdigest() == 'cae62432fbd23fb34d224906ce3373f53e0ef67599aaf78621120175813b9c81', 'Existing BW compare form records changed')
    require(hashlib.sha256('\n'.join(sigs[:1893]).encode()).hexdigest() == '64a9109189555096bd60a0185173de899d9c75b91fc4b9c082f2f8753a3afecd', 'Existing BW compare form signatures changed')
    require(len(records) == 2193, 'Expected 2193 reviewed EVEX forms')
    require(hashlib.sha256('\n'.join(records[:1947]).encode()).hexdigest() == '854a085ce208d6457921c651b18e92ebf9d060902807fced0fb521fd8843c3c0', 'Existing EVEX forms changed')
    require(hashlib.sha256('\n'.join(sigs[:1947]).encode()).hexdigest() == '4f17487cc2fea2ac3508c9d1752893acbb762d53fcc7a114d3d41e1c0d476bb3', 'Existing EVEX signatures changed')
    require(hashlib.sha256('\n'.join(records[:1929]).encode()).hexdigest() == '4146a75c674cbac69766a65aad560a52a47e1e3ffd48398001285a42ac3233b0', 'Existing BW word shift form records changed')
    require(hashlib.sha256('\n'.join(sigs[:1929]).encode()).hexdigest() == '446a4bd06e97d5665aa635dc8c126566c8730c3a909e8934f1aa690fd10aceca', 'Existing BW word shift form signatures changed')
    require(names[:4] == ['vaddpd', 'vaddps', 'vpxord', 'vpxorq'], 'Existing ZMM mnemonic IDs changed')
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
        instruction = group_instruction(group)
        bits, layout = group['vector_bits'], instruction['layout']
        count = form_group_count(group)
        kinds = range(count)
        for kind in kinds:
            record = records[cursor]
            fields = dict(re.findall(r'(\w+): (\w+)', record))
            if layout in ('rvm', 'rm', 'convert', 'rmi', 'rvmi', 'vmi', 'kvm', 'kvmi', 'packed_abs'):
                divisor = 2 if instruction['tuple'] == 'half' else 1
                memory_bits = bits // divisor
                register_bits = bits
                if layout == 'convert':
                    if instruction['shape'] == 'widen':
                        memory_bits = bits // 2
                        rm_bits = max(128, memory_bits)
                    elif instruction['shape'] == 'narrow':
                        memory_bits = bits
                        rm_bits = bits
                        register_bits = max(128, bits // 2)
                    else:
                        rm_bits = bits
                else:
                    rm_bits = max(128, memory_bits)
                scale = 0 if kind == 0 else memory_bits // 8 if kind == 1 else instruction['broadcast_bits'] // 8
                require(fields['RmRegisterLength'] == f'dbvl{rm_bits}', 'Source vector width mismatch')
                require(fields['TupleKind'] == gen.TUPLES[instruction['tuple']], 'Vector tuple kind mismatch')
                expected_size = 'xmsUnspecified' if kind == 0 else f'xms{memory_bits}' if kind == 1 else f"xms{instruction['broadcast_bits']}"
                require(fields['RmSize'] == expected_size, 'Vector memory width mismatch')
                rounding = instruction['embedded_rounding'] and kind == 0 and bits == 512
                require(fields['RegisterLength'] == f'dbvl{register_bits}' and fields['VsibIndexLength'] == 'dbvlNone', 'RVM vector metadata mismatch')
                require(fields['VsibIndexSize'] == 'xmsUnspecified', 'RVM form has a VSIB index size')
            elif layout in ('compress', 'expand'):
                scale, rounding = (0 if kind == 0 else 1 if instruction['w'] == 0 else 2), False
                require(fields['RmKind'] == ('ermRegister' if kind == 0 else 'ermMemory'), 'VBMI2 compress/expand register/memory kind')
                require(fields['RmSize'] == ('xmsUnspecified' if kind == 0 else f'xms{bits}'), 'VBMI2 operand width')
                require(fields['TupleKind'] == 'etkTuple1Scalar', 'VBMI2 tuple kind')
                require(fields['RegisterLength'] == f'dbvl{bits}', 'VBMI2 source vector width')
                require(fields['RmRegisterLength'] == (f'dbvl{bits}' if kind == 0 or layout == 'expand' else 'dbvlNone'), 'VBMI2 r/m register width')
                require(fields['VsibIndexLength'] == 'dbvlNone' and fields['VsibIndexSize'] == 'xmsUnspecified', 'VBMI2 unexpected VSIB')
            elif layout == 'scalar_broadcast':
                scale, rounding = (0 if kind == 0 else instruction['element_bits'] // 8), False
                require(fields['TupleKind'] == 'etkTuple1Scalar' and fields['RmRegisterLength'] == 'dbvl128', 'Scalar broadcast tuple/register mismatch')
                require(fields['RmKind'] == ('ermRegister' if kind == 0 else 'ermMemory'), 'Scalar broadcast operand kind')
                require(fields['RmSize'] == ('xmsUnspecified' if kind == 0 else f"xms{instruction['element_bits']}"), 'Scalar broadcast memory width')
                require(fields['RegisterLength'] == f'dbvl{bits}' and fields['VsibIndexLength'] == 'dbvlNone' and fields['VsibIndexSize'] == 'xmsUnspecified', 'Scalar broadcast vector metadata')
            elif layout == 'move':
                scale, rounding = (0 if kind == 0 else bits // 8), False
                require(fields['TupleKind'] == 'etkFullMem', 'Move must use FullMem tuple')
                require(fields['RmKind'] == ('ermRegister' if kind == 0 else 'ermMemory'), 'Move operand kind')
                require(fields['RmSize'] == ('xmsUnspecified' if kind == 0 else f'xms{bits}'), 'Move memory size')
                require(fields['RegisterLength'] == f'dbvl{bits}', 'Move register width')
                require(fields['RmRegisterLength'] == ('dbvlNone' if kind == 2 else f'dbvl{bits}'), 'Move source register width')
                require(fields['VsibIndexLength'] == 'dbvlNone' and fields['VsibIndexSize'] == 'xmsUnspecified', 'Move must not use VSIB')
                opcode = re.search(r'Opcode: \$(\w+)', record).group(1)
                require(opcode == instruction['store_opcode' if kind == 2 else 'opcode'], 'Move opcode direction')
            elif layout in ('mask_extract', 'mask_expand'):
                scale, rounding = 0, False
                require(fields['RmKind'] == 'ermRegister' and fields['TupleKind'] == 'etkFullMem', 'Mask conversion must be register-only')
                require(fields['RmSize'] == 'xmsUnspecified' and fields['RmRegisterLength'] == f'dbvl{bits}', 'Mask conversion source metadata')
                require(fields['RegisterLength'] == f'dbvl{bits}', 'Mask conversion vector length')
                require(fields['VsibIndexLength'] == 'dbvlNone' and fields['VsibIndexSize'] == 'xmsUnspecified', 'Mask conversion must not use VSIB')
            elif layout in ('insert', 'extract'):
                rm_bits = instruction['rm_bits']
                scale, rounding = (0 if kind == 0 else rm_bits // 8), False
                require(fields['TupleKind'] == gen.TUPLES[instruction['tuple']], 'Insert/extract tuple kind mismatch')
                require(fields['RmKind'] == ('ermRegister' if kind == 0 else 'ermMemory'), 'Insert/extract operand kind')
                require(fields['RmSize'] == ('xmsUnspecified' if kind == 0 else f'xms{rm_bits}'), 'Insert/extract memory size')
                require(fields['RegisterLength'] == f'dbvl{bits}', 'Insert/extract vector width')
                require(fields['RmRegisterLength'] == f'dbvl{rm_bits}', 'Insert/extract tuple register width')
                require(fields['VsibIndexLength'] == 'dbvlNone' and fields['VsibIndexSize'] == 'xmsUnspecified', 'Insert/extract must not use VSIB')
            else:
                require(fields['RmRegisterLength'] == 'dbvlNone' and fields['TupleKind'] == 'etkTuple1Scalar', 'VSIB tuple metadata mismatch')
                scale, rounding = instruction['element_bits'] // 8, False
                size_pair = (instruction['element_bits'], instruction['index_bits'])
                half = {128: 128, 256: 128, 512: 256}[bits]
                data_bits = half if size_pair == (32, 64) else bits
                index_bits = half if size_pair == (64, 32) else bits
                require(fields['RegisterLength'] == f'dbvl{data_bits}', 'VSIB data register width mismatch')
                require(fields['VsibIndexLength'] == f'dbvl{index_bits}', 'VSIB index register width mismatch')
                require(fields['VsibIndexSize'] == f"xms{instruction['index_bits']}", 'VSIB index element size mismatch')
                require(fields['RmSize'] == f"xms{instruction['element_bits']}" and fields['RmKind'] == 'ermVsib', 'VSIB memory metadata mismatch')
            sae = layout in ('rvm', 'rm', 'convert', 'rmi', 'rvmi', 'vmi', 'kvmi') and instruction['sae'] and kind == 0 and bits == 512
            require(fields['Extension'] == gen.EXTENSIONS[instruction.get('extension', by_name[group['mnemonic']]['extension'])], 'Extension metadata mismatch')
            require(fields['SupportsSae'] == str(sae), 'Standalone SAE metadata mismatch')
            require(fields['VectorLength'] == f'dbvl{bits}', 'Vector length mismatch')
            require(fields['TupleScale'] == str(scale), 'Tuple scale mismatch')
            require(fields['RequiresVL'] == str(bits != 512), 'AVX512VL metadata mismatch')
            require(fields['SupportsEmbeddedRounding'] == str(rounding), 'Embedded rounding metadata mismatch')
            require(fields['Layout'] == ('eolMr' if (layout == 'move' and kind == 2) or (layout == 'compress' and kind == 1) else 'eolRr' if layout == 'compress' and kind == 0 else gen.LAYOUTS[layout]), 'Operand layout mismatch')
            require(int(fields['FixedRegValue']) == (instruction['fixed_reg'] if layout == 'vmi' else 0), 'Fixed ModRM reg metadata mismatch')
            cursor += 1
    require(cursor == len(records), 'Not all EVEX forms were validated')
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
    for index, mutations in [
        (0, [('tuple', 'half'), ('tuple', []), ('tuple', 'unknown'), ('sae', 1), ('sae', True)]),
        (20, [('sae', 1), ('embedded_rounding', True), ('map', '0F38'), ('opcode', '58'), ('pp', '66'), ('w', 1), ('broadcast_bits', 64), ('tuple', 'half')]),
        (24, [('layout', 'rvm'), ('tuple', 'full'), ('tuple', 'quarter'), ('tuple', []), ('broadcast_bits', 64), ('sae', 1), ('sae', False), ('embedded_rounding', True), ('w', 1), ('pp', '66'), ('map', '0F38'), ('opcode', 'E6')]),
        (25, [('sae', True), ('opcode', '5A'), ('pp', 'none')])]:
        for key, value in mutations:
            item = copy.deepcopy(source)
            item['instructions'][index][key] = value
            bad_inputs.append(json.dumps(item).encode())
    for index in [20, 24, 25]:
        for key in ['tuple', 'sae', 'embedded_rounding', 'broadcast_bits']:
            item = copy.deepcopy(source)
            del item['instructions'][index][key]
            bad_inputs.append(json.dumps(item).encode())
    item = copy.deepcopy(source)
    item['version'] = 3
    bad_inputs.append(json.dumps(item).encode())
    for index, changes in [
        (26, [('layout', 'rm'), ('layout', 'mr'), ('tuple', 'full'), ('tuple', []), ('map', '0F38'), ('pp', 'F3'), ('pp', '66'), ('w', 1), ('element_bits', True), ('element_bits', 64), ('element_bits', 16), ('store_opcode', '11'), ('store_opcode', 'GG'), ('store_opcode', []), ('store_opcode', 41), ('opcode', '6F'), ('broadcast_bits', 32), ('sae', False), ('embedded_rounding', False)]),
        (27, [('pp', 'none'), ('store_opcode', '7F')]),
        (30, [('pp', 'none'), ('pp', 'F2'), ('store_opcode', '6F'), ('tuple', 'half')]),
        (32, [('element_bits', 64), ('w', 1), ('store_opcode', '29')])]:
        for key, value in changes:
            item = copy.deepcopy(source)
            item['instructions'][index][key] = value
            bad_inputs.append(json.dumps(item).encode())
    for key in source['instructions'][26]:
        item = copy.deepcopy(source)
        del item['instructions'][26][key]
        bad_inputs.append(json.dumps(item).encode())
    item = copy.deepcopy(source)
    item['version'] = 4
    bad_inputs.append(json.dumps(item).encode())
    for index in range(44, 129):
        for key, value in [('tuple', 'quarter'), ('w', 2), ('broadcast_bits', 16), ('sae', 1), ('embedded_rounding', 1)]:
            item = copy.deepcopy(source)
            item['instructions'][index][key] = value
            bad_inputs.append(json.dumps(item).encode())
    for value in (-1, 8, True, '1', None):
        item = copy.deepcopy(source)
        item['instructions'][140]['fixed_reg'] = value
        bad_inputs.append(json.dumps(item).encode())
    item = copy.deepcopy(source)
    del item['instructions'][140]['fixed_reg']
    bad_inputs.append(json.dumps(item).encode())
    item = copy.deepcopy(source)
    item['instructions'][0]['fixed_reg'] = 0
    bad_inputs.append(json.dumps(item).encode())
    item = copy.deepcopy(source)
    item['version'] = 7
    bad_inputs.append(json.dumps(item).encode())
    for index in (164, 168):
        for key, value in [('layout', 'rvm'), ('rm_bits', 64), ('rm_bits', 512), ('rm_bits', True), ('tuple', 'full'), ('tuple', []), ('map', '0F38'), ('pp', 'none'), ('w', 2), ('w', True), ('extension', 'UNKNOWN_DQ')]:
            item = copy.deepcopy(source)
            item['instructions'][index][key] = value
            bad_inputs.append(json.dumps(item).encode())
        for key in ('rm_bits', 'tuple'):
            item = copy.deepcopy(source)
            del item['instructions'][index][key]
            bad_inputs.append(json.dumps(item).encode())
    for index, value in ((164, '1A'), (165, '18'), (168, '1B'), (169, '19')):
        item = copy.deepcopy(source)
        item['instructions'][index]['opcode'] = value
        bad_inputs.append(json.dumps(item).encode())
    item = copy.deepcopy(source)
    item['version'] = 8
    bad_inputs.append(json.dumps(item).encode())
    item = copy.deepcopy(source)
    item['version'] = 9
    bad_inputs.append(json.dumps(item).encode())
    for index, key, value in ((181, 'tuple', 'tuple4'), (182, 'tuple', 'tuple4'), (185, 'tuple', 'tuple4'), (186, 'tuple', 'tuple4')):
        item = copy.deepcopy(source)
        item['instructions'][index][key] = value
        bad_inputs.append(json.dumps(item).encode())
    item = copy.deepcopy(source)
    item['version'] = 10
    bad_inputs.append(json.dumps(item).encode())
    for index in range(189, 201):
        for key, value in [('shape', 'bad'), ('shape', []), ('layout', 'rm'), ('tuple', 'tuple4'), ('map', '0F38'), ('broadcast_bits', 16), ('w', 2), ('sae', 1), ('embedded_rounding', 1)]:
            item = copy.deepcopy(source)
            item['instructions'][index][key] = value
            bad_inputs.append(json.dumps(item).encode())
        item = copy.deepcopy(source)
        del item['instructions'][index]['shape']
        bad_inputs.append(json.dumps(item).encode())
    for index in (201, 215, 222):
        for key, value in [('extension', 'AVX512F'), ('extension', 'AVX512DQ'), ('broadcast_bits', 32), ('broadcast_bits', 64), ('tuple', 'half'), ('layout', 'rm'), ('pp', 'F3'), ('w', 1), ('map', '0F3A'), ('opcode', '90'), ('sae', True), ('embedded_rounding', True)]:
            item = copy.deepcopy(source)
            item['instructions'][index][key] = value
            bad_inputs.append(json.dumps(item).encode())
        item = copy.deepcopy(source)
        item['instructions'][index]['opcode'] = 'FD'
        if index == 201: bad_inputs.append(json.dumps(item).encode())
    for index in (223, 229, 237):
        for key, value in [('extension', 'AVX512F'), ('broadcast_bits', 32), ('tuple', 'half'), ('layout', 'rm'), ('pp', 'F3'), ('w', 1), ('map', '0F3A'), ('opcode', '90'), ('sae', True), ('embedded_rounding', True)]:
            item = copy.deepcopy(source)
            item['instructions'][index][key] = value
            bad_inputs.append(json.dumps(item).encode())
    for index in range(238, 246):
        entry = source['instructions'][index]
        for key, value in [('extension', 'AVX512F'), ('broadcast_bits', 8), ('broadcast_bits', 32), ('tuple', 'half'), ('layout', 'rvm'), ('pp', 'F3'), ('w', 1-entry['w']), ('map', '0F38'), ('opcode', '90'), ('sae', True), ('embedded_rounding', True)]:
            if entry[key] == value: continue
            item = copy.deepcopy(source)
            item['instructions'][index][key] = value
            bad_inputs.append(json.dumps(item).encode())
    for index in range(246, 252):
        entry = source['instructions'][index]
        for key, value in [('extension', 'AVX512F'), ('broadcast_bits', 32), ('broadcast_bits', 64), ('tuple', 'half'), ('pp', 'F3'), ('w', 1-entry['w']), ('map', '0F3A'), ('opcode', '90'), ('sae', True), ('embedded_rounding', True)]:
            if entry[key] == value: continue
            item = copy.deepcopy(source)
            item['instructions'][index][key] = value
            bad_inputs.append(json.dumps(item).encode())
        if entry['layout'] == 'vmi':
            for value in (0, 1, 7):
                if value == entry['fixed_reg']: continue
                item = copy.deepcopy(source)
                item['instructions'][index]['fixed_reg'] = value
                bad_inputs.append(json.dumps(item).encode())
    for index in range(252, 255):
        entry = source['instructions'][index]
        for key, value in [('extension', 'AVX512F'), ('broadcast_bits', 32), ('tuple', 'half'), ('pp', '66' if index < 254 else 'F3'), ('w', 1), ('map', '0F38'), ('opcode', 'FF'), ('layout', 'rvm'), ('sae', True), ('embedded_rounding', True)]:
            if entry[key] == value: continue
            item = copy.deepcopy(source)
            item['instructions'][index][key] = value
            bad_inputs.append(json.dumps(item).encode())
    item = copy.deepcopy(source)
    item['version'] = 11
    bad_inputs.append(json.dumps(item).encode())
    item = copy.deepcopy(source)
    item['version'] = 12
    bad_inputs.append(json.dumps(item).encode())
    for index in range(255, 265):
        for key, value in [('extension', 'AVX512F'), ('map', '0F3A'), ('opcode', 'FF'), ('w', 2), ('layout', 'scatter')]:
            item = copy.deepcopy(source)
            item['instructions'][index][key] = value
            bad_inputs.append(json.dumps(item).encode())
    for index in range(265, 273):
        entry = source['instructions'][index]
        for key, value in [('extension', 'AVX512DQ'), ('map', '0F3A'), ('pp', 'F3'), ('opcode', 'FF'), ('w', 2), ('layout', 'scatter')]:
            item = copy.deepcopy(source)
            item['instructions'][index][key] = value
            bad_inputs.append(json.dumps(item).encode())
        if index >= 269:
            for key, value in [('tuple', 'half'), ('broadcast_bits', 8), ('sae', True), ('embedded_rounding', True)]:
                item = copy.deepcopy(source)
                item['instructions'][index][key] = value
                bad_inputs.append(json.dumps(item).encode())
        else:
            item = copy.deepcopy(source)
            item['instructions'][index]['element_bits'] = 128
            bad_inputs.append(json.dumps(item).encode())
    item = copy.deepcopy(source)
    item['version'] = 13
    bad_inputs.append(json.dumps(item).encode())
    for index in range(273, 280):
        original = source['instructions'][index]
        for key, value in [('extension','AVX512BW'), ('opcode','FF'), ('map','0F3A'), ('pp','F3'), ('w',2), ('layout','scatter')]:
            if original[key] == value: continue
            item = copy.deepcopy(source)
            item['instructions'][index][key] = value
            bad_inputs.append(json.dumps(item).encode())
    for index in range(273, 276):
        for layout in ('rm', 'rmi', 'rvmi', 'kvm', 'kvmi'):
            item = copy.deepcopy(source)
            item['instructions'][index]['layout'] = layout
            bad_inputs.append(json.dumps(item).encode())
    item = copy.deepcopy(source)
    item['version'] = 14
    bad_inputs.append(json.dumps(item).encode())
    for i in range(280,292):
        entry=source['instructions'][i]
        for key,value in (('extension','AVX512BW'),('map','0F'),('pp','F3'),('opcode','FF'),('w',1-entry['w']),('tuple','half'),('broadcast_bits',16),('sae',True),('embedded_rounding',True)):
            item=copy.deepcopy(source);item['instructions'][i][key]=value;bad_inputs.append(json.dumps(item).encode())
    item=copy.deepcopy(source);item['version']=15;bad_inputs.append(json.dumps(item).encode())
    for i, invalid in enumerate(bad_inputs):
        try:
            gen.generate(invalid)
        except (ValueError, UnicodeDecodeError):
            continue
        raise ValueError(f'Invalid EVEX schema case {i} was accepted')
    print(f'Generator OK: {len(instructions)} mnemonics / {len(records)} forms; append-only checks; {len(bad_inputs)} rejected schema cases')
    return len(records)


def golden_bytes() -> tuple[list[bytes], list[str]]:
    text = TESTS.read_text(encoding='utf-8-sig') + ARITHMETIC_TESTS.read_text(encoding='utf-8-sig') + INTEGER_TESTS.read_text(encoding='utf-8-sig') + FAMILY_TESTS.read_text(encoding='utf-8-sig') + FMA_TESTS.read_text(encoding='utf-8-sig') + PERM_TESTS.read_text(encoding='utf-8-sig') + IMMEDIATE_TESTS.read_text(encoding='utf-8-sig') + FIXED_IMMEDIATE_TESTS.read_text(encoding='utf-8-sig') + COMPARE_TESTS.read_text(encoding='utf-8-sig') + INSERT_EXTRACT_TESTS.read_text(encoding='utf-8-sig') + DQ_TESTS.read_text(encoding='utf-8-sig') + DQ_CONVERT_TESTS.read_text(encoding='utf-8-sig')
    arrays = re.findall(r'CheckBytes\(\[([^\]]+)\]', text)
    for path in (BW_TESTS, BW_PACK_TESTS, BW_COMPARE_TESTS, BW_SHIFT_TESTS, BW_SHUFFLE_TESTS, TEXT_TESTS, BYTE_ALG_TESTS, VBMI_TESTS, SHIFT_TESTS):
        arrays.extend(re.findall(r'CheckBytes\(\[([^\]]+)\]', path.read_text(encoding='utf-8-sig')))
    values = []
    for array in arrays:
        tokens = [value.strip() for value in array.split(',')]
        require(all(re.fullmatch(r'\$[0-9A-F]{2}', token) for token in tokens), 'Malformed Golden byte literal')
        values.append(bytes(int(token[1:], 16) for token in tokens))
    reference = REFERENCE.read_text(encoding='ascii') + FAMILY_REFERENCE.read_text(encoding='ascii') + FMA_REFERENCE.read_text(encoding='ascii') + PERM_REFERENCE.read_text(encoding='ascii') + IMMEDIATE_REFERENCE.read_text(encoding='ascii') + FIXED_IMMEDIATE_REFERENCE.read_text(encoding='ascii') + COMPARE_REFERENCE.read_text(encoding='ascii') + INSERT_EXTRACT_REFERENCE.read_text(encoding='ascii') + DQ_REFERENCE.read_text(encoding='ascii') + DQ_CONVERT_REFERENCE.read_text(encoding='ascii')
    rows = re.findall(r'^evex_(\d+):\n  ([^\n]+)$', reference, re.M)
    for path, count, prefix in ((BW_REFERENCE, 2244, 'bw'), (BW_PACK_REFERENCE, 1530, 'bw'), (BW_COMPARE_REFERENCE, 840, 'bwk'), (BW_SHIFT_REFERENCE, 612, 'bws'), (BW_SHUFFLE_REFERENCE, 342, 'bws'), (TEXT_REFERENCE, 702, 'text'), (BYTE_ALG_REFERENCE, 708, 'bytealg'), (VBMI_REFERENCE, 561, 'vbmi'), (SHIFT_REFERENCE, 1980, 'vbmi2_shift')):
        bw_rows = re.findall(r'^' + prefix + r'_(\d+):\n  ([^\n]+)$', path.read_text(encoding='ascii'), re.M)
        require(len(bw_rows) == count and [int(index) for index, _ in bw_rows] == list(range(count)), 'BW assembler case inventory changed: ' + path.name)
        offset = len(rows)
        rows.extend((str(offset + int(index)), statement) for index, statement in bw_rows)
    require(len(values) == len(rows) and bool(rows), 'Assembler and DUnitX Golden counts differ')
    require([int(index) for index, _ in rows] == list(range(len(rows))), 'Assembler case labels are not consecutive')
    statements = [statement for _, statement in rows]
    require(hashlib.sha256(b''.join(values[:72])).hexdigest() == '4456b15a289ac881b42a0396e7469b7e09b4e62fccbd18b9e5053390c4ad84cd', 'Existing RVM Golden bytes changed')
    require(hashlib.sha256('\n'.join(statements[:72]).encode()).hexdigest() == '53fad338ca43968977999477f92b8e84d7f32c6dbbca5cf6016f12e44b66f4c1', 'Existing RVM assembler references changed')
    require(hashlib.sha256(b''.join(values[:254])).hexdigest() == 'e7f0444bb4f4c422b90e46bdd42b1778b4fdad6ec2ad75b289e09458e375c96a', 'Existing RVM and VSIB Golden bytes changed')
    require(hashlib.sha256('\n'.join(statements[:254]).encode()).hexdigest() == '41b3b16f8d42bfda9057833a9b33ae017990b50f09ab5b4c5209af5d536fb684', 'Existing RVM and VSIB assembler references changed')
    require(hashlib.sha256(b''.join(values[:478])).hexdigest() == '55b00f6f4c08e83cfdc0648875a1be1d79ba4585b13a1bc7d4af3753665ca3ff', 'Existing non-move Golden bytes changed')
    require(hashlib.sha256('\n'.join(statements[:478]).encode()).hexdigest() == '0354cac51b950c2d6185903c4371b40ade7bdb68fb4229291ddd889a7f9be6ae', 'Existing non-move reference instructions changed')
    require(hashlib.sha256(b''.join(values[:772])).hexdigest() == '10ee19e28714362de53164a6b937861bb1a1248595b8d22e80bdca48b74aba8b', 'Existing vector and move Golden bytes changed')
    require(hashlib.sha256('\n'.join(statements[:772]).encode()).hexdigest() == '97552eec77bf0df8b2d6e997f9df4a7a049ce05d962036d9e35be97b3e2a7ece', 'Existing vector and move reference instructions changed')
    require(hashlib.sha256(b''.join(values[:1210])).hexdigest() == '74a02e54015bcbae114aa3b3868cfae90515ffb94e246f4b582f5b151feac437', 'Floating-point arithmetic Golden bytes changed')
    require(hashlib.sha256('\n'.join(statements[:1210]).encode()).hexdigest() == 'b1b4dcc11636b567eba128ed9e4a8a6d7716ce90d243d162c5d85c43f91be641', 'Floating-point arithmetic reference instructions changed')
    require(hashlib.sha256(b''.join(values[:1470])).hexdigest() == 'e1d64ac21318ad889501310538bcd25ae508999ef469c990791f264ef2ddd419', 'Integer addition and subtraction Golden bytes changed')
    require(hashlib.sha256('\n'.join(statements[:1470]).encode()).hexdigest() == '2c62daaa437827dda0ada4c838ec4b12f67ffd43e68e5f7db403a1d8078c8b54', 'Integer addition and subtraction reference instructions changed')
    require(hashlib.sha256(b''.join(values[:8760])).hexdigest() == '1c240c3d9227cab613628f631d57eafe5123f15d79f29f1eec78c508e92d7489', 'Integer family Golden bytes changed')
    require(hashlib.sha256('\n'.join(statements[:8760]).encode()).hexdigest() == 'ab49efea4e148673e993e2b6382cfc79b307f8a80b0c305203b2843b7ef2372a', 'Integer family assembler references changed')
    require(hashlib.sha256(b''.join(values[:18912])).hexdigest() == '08bda4aea9fe846d3bcebeab47eefa8e05c931126cde9da244bb756f9bb990b7', 'Packed FMA Golden bytes changed')
    require(hashlib.sha256('\n'.join(statements[:18912]).encode()).hexdigest() == 'ab6117a247078da937dc1c07659ba8468f204f16837756e8d147e970659aef1c', 'Packed FMA references changed')
    coverage, immediate_coverage, convert_coverage, vsib_coverage, move_coverage, tuple_coverage, mask_coverage = set(), set(), set(), set(), set(), set(), set()
    source = json.loads(gen.SOURCE.read_bytes())
    by_name = {item['mnemonic']: item for item in source['instructions']}
    for statement in statements:
        match = re.search(r'\b(v\w+)\s+', statement)
        require(match is not None, f'Unexpected assembly reference: {statement}')
        name = match.group(1)
        instruction = by_name[name]
        vectors = re.findall(r'\b(xmm|ymm|zmm)\d+', statement)
        if instruction['layout'] in ('rvm', 'rm', 'rmi', 'rvmi', 'vmi', 'kvm', 'kvmi', 'scalar_broadcast', 'packed_abs', 'compress', 'expand'):
            kind = 'bcst' if '{1to' in statement else 'mem' if ' ptr ' in statement else 'reg'
            coverage.add((name, vectors[0], kind))
            if re.search(r',\s*-?(?:0x[0-9a-fA-F]+|\d+)\s*$', statement): immediate_coverage.add((name, vectors[0], kind))
        elif instruction['layout'] == 'convert':
            kind = 'bcst' if '{1to' in statement else 'mem' if ' ptr ' in statement else 'reg'
            if kind == 'bcst':
                bits = int(re.search(r'\{1to(\d+)\}', statement).group(1)) * 64
            elif kind == 'mem':
                memory = re.search(r'\b(qword|xmmword|ymmword|zmmword) ptr\b', statement).group(1)
                memory_bits = {'qword':64,'xmmword':128,'ymmword':256,'zmmword':512}[memory]
                bits = memory_bits * 2 if instruction['shape'] == 'widen' else memory_bits
            else:
                widths = [{'xmm':128,'ymm':256,'zmm':512}[v] for v in vectors]
                bits = widths[-1] if instruction['shape'] == 'narrow' else widths[0]
            convert_coverage.add((name, bits, kind))
        elif instruction['layout'] in ('insert', 'extract'):
            kind = 'mem' if ' ptr ' in statement else 'reg'
            vector = vectors[0] if instruction['layout'] == 'insert' else vectors[-1]
            tuple_coverage.add((name, vector, kind))
        elif instruction['layout'] in ('mask_extract', 'mask_expand'):
            mask_coverage.add((name, vectors[0]))
        elif instruction['layout'] == 'move':
            operands = statement[match.end():]
            kind = 'reg' if '[' not in operands else 'store' if operands.index('[') < re.search(r'\b(?:xmm|ymm|zmm)\d+', operands).start() else 'load'
            move_coverage.add((name, vectors[0], kind))
        else:
            require(len(vectors) == 2 and '[' in statement, 'VSIB reference needs data and vector index')
            data, index = vectors if instruction['layout'] == 'gather' else list(reversed(vectors))
            vsib_coverage.add((name, data, index))
    expected = {(g['mnemonic'], gen.VECTOR_NAMES[g['vector_bits']], kind) for g in source['form_groups'] if 'variant' not in g and by_name[g['mnemonic']]['layout'] in ('rvm', 'rm', 'rmi', 'rvmi', 'vmi', 'kvm', 'kvmi', 'scalar_broadcast', 'packed_abs', 'compress', 'expand') for kind in (['reg', 'mem'] if by_name[g['mnemonic']].get('broadcast_bits', 0) == 0 else ['reg', 'mem', 'bcst'])}
    expected_convert = {(g['mnemonic'], g['vector_bits'], kind) for g in source['form_groups'] if by_name[g['mnemonic']]['layout'] == 'convert' for kind in ['reg', 'mem', 'bcst']}
    expected_immediate = {(g['mnemonic'], gen.VECTOR_NAMES[g['vector_bits']], kind) for g in source['form_groups'] if 'variant' in g for kind in ['reg', 'mem', 'bcst']}
    require(expected <= coverage, 'Golden references do not cover all vector form classes')
    require(expected_convert <= convert_coverage, 'Golden references do not cover all conversion form classes')
    require(expected_immediate <= immediate_coverage, 'Golden references do not cover all immediate variant form classes')
    expected_vsib = set()
    for instruction in source['instructions']:
        if instruction['layout'] not in ('gather', 'scatter'):
            continue
        pair = (instruction['element_bits'], instruction['index_bits'])
        for full, half in [('xmm', 'xmm'), ('ymm', 'xmm'), ('zmm', 'ymm')]:
            data = half if pair == (32, 64) else full
            index = half if pair == (64, 32) else full
            expected_vsib.add((instruction['mnemonic'], data, index))
    require(len(expected_vsib) == 48 and expected_vsib <= vsib_coverage, 'Golden references do not cover all 48 VSIB form classes')
    expected_moves = {(name, vector, kind) for name, instruction in by_name.items() if instruction['layout'] == 'move' for vector in ['xmm', 'ymm', 'zmm'] for kind in ['reg', 'load', 'store']}
    require(len(expected_moves) == 90 and expected_moves <= move_coverage, 'Golden references do not cover all 90 move forms')
    expected_masks = {(name, gen.VECTOR_NAMES[bits]) for name in ('vpmovb2m', 'vpmovw2m', 'vpmovm2b', 'vpmovm2w') for bits in (128, 256, 512)}
    require(len(expected_masks) == 12 and expected_masks <= mask_coverage, 'Golden references do not cover all 12 mask conversion forms')
    expected_tuples = {(g['mnemonic'], gen.VECTOR_NAMES[g['vector_bits']], kind) for g in source['form_groups'] if by_name[g['mnemonic']]['layout'] in ('insert', 'extract') for kind in ('reg', 'mem')}
    require(len(expected_tuples) == 48 and expected_tuples <= tuple_coverage, 'Golden references do not cover all 48 insert/extract tuple forms')
    require(values[252].hex() == '62c27d499394e67b000000' and values[253].hex() == '62d2fd49a0acf67b000000', 'LLVM published VSIB vectors changed')
    print(f'Golden manifest OK: {len(values)} sequences / {sum(map(len, values))} bytes / all {len(expected) + len(expected_convert) + len(expected_immediate) + len(expected_vsib) + len(expected_moves) + len(expected_tuples) + len(expected_masks)} form classes')
    return values, statements


def run(command: list[str]) -> str:
    result = subprocess.run(command, check=False, capture_output=True, text=True, timeout=60)
    if result.returncode:
        raise ValueError(f'Command failed: {command[0]}\n{result.stdout}\n{result.stderr}')
    return result.stdout


def compare_alias(statement: str, mnemonic: str) -> bool:
    match = re.search(r'\b(vcmp(?:ps|pd))\s+.*?,\s*(-?(?:0x[0-9a-fA-F]+|\d+))\s*$', statement)
    if match is None:
        return False
    predicates = ('eq','lt','le','unord','neq','nlt','nle','ord','eq_uq','nge','ngt','false','neq_oq','ge','gt','true','eq_os','lt_oq','le_oq','unord_s','neq_us','nlt_uq','nle_uq','ord_s','eq_us','nge_uq','ngt_uq','false_os','neq_os','ge_oq','gt_oq','true_us')
    suffix = match.group(1)[4:]
    predicate = predicates[int(match.group(2), 0) & 31]
    return mnemonic == 'vcmp' + predicate + suffix


def integer_compare_alias(statement: str, mnemonic: str) -> bool:
    match = re.search(r'\b(vpcmp(?:d|q|ud|uq|b|w|ub|uw))\s+.*?,\s*(-?(?:0x[0-9a-fA-F]+|\d+))\s*$', statement)
    if match is None:
        return False
    imm = int(match.group(2), 0) & 7
    if imm in (3, 7):
        return False
    base = match.group(1)
    suffix = base[5:]
    predicates = ('eq','lt','le','','neq','nlt','nle','')
    return mnemonic == 'vpcmp' + predicates[imm] + suffix


def verify_assemblers(values: list[bytes], statements: list[str]) -> None:
    tools = {name: shutil.which(name) for name in ['as', 'clang', 'objcopy', 'objdump']}
    require(all(tools.values()), '--assemblers requires GNU as, Clang, objcopy and objdump on PATH')
    expected = b''.join(values)
    by_name = {item['mnemonic']: item for item in json.loads(gen.SOURCE.read_bytes())['instructions']}
    with tempfile.TemporaryDirectory(prefix='nativeasm_evex_') as directory:
        work = Path(directory)
        outputs = []
        combined = work / 'combined.s'
        combined.write_text(REFERENCE.read_text(encoding='ascii') + FAMILY_REFERENCE.read_text(encoding='ascii') + FMA_REFERENCE.read_text(encoding='ascii') + PERM_REFERENCE.read_text(encoding='ascii') + IMMEDIATE_REFERENCE.read_text(encoding='ascii') + FIXED_IMMEDIATE_REFERENCE.read_text(encoding='ascii') + COMPARE_REFERENCE.read_text(encoding='ascii') + INSERT_EXTRACT_REFERENCE.read_text(encoding='ascii') + DQ_REFERENCE.read_text(encoding='ascii') + DQ_CONVERT_REFERENCE.read_text(encoding='ascii') + BW_REFERENCE.read_text(encoding='ascii') + BW_PACK_REFERENCE.read_text(encoding='ascii').replace('bw_', 'bw_pack_') + BW_COMPARE_REFERENCE.read_text(encoding='ascii') + BW_SHIFT_REFERENCE.read_text(encoding='ascii') + BW_SHUFFLE_REFERENCE.read_text(encoding='ascii').replace('bws_', 'bw_shuffle_') + TEXT_REFERENCE.read_text(encoding='ascii') + BYTE_ALG_REFERENCE.read_text(encoding='ascii') + VBMI_REFERENCE.read_text(encoding='ascii') + SHIFT_REFERENCE.read_text(encoding='ascii'), encoding='ascii')
        for name in ['as', 'clang']:
            obj, binary = work / (name + '.o'), work / (name + '.bin')
            command = [tools[name], '--64', '--fatal-warnings', str(combined), '-o', str(obj)] if name == 'as' else [tools[name], '-c', '-target', 'x86_64-unknown-linux-gnu', '-Wa,--fatal-warnings', str(combined), '-o', str(obj)]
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
                require(found is not None and (found.group(1) == wanted or compare_alias(statement, found.group(1)) or integer_compare_alias(statement, found.group(1))), f'{name} disassembly mnemonic mismatch at case {i}')
                vectors = re.findall(r'\b(?:xmm|ymm|zmm)\d+', statement)
                require(vectors == re.findall(r'\b(?:xmm|ymm|zmm)\d+', instruction), f'{name} disassembly vector registers mismatch at case {i}')
                require(re.findall(r'\{(?:r[nudz]-sae|sae|k[1-7]|z)\}', statement) == re.findall(r'\{(?:r[nudz]-sae|sae|k[1-7]|z)\}', instruction), f'{name} decorator mismatch at case {i}')
                broadcast = re.findall(r'\{1to(\d+)\}', statement)
                decoded_broadcast = re.findall(r'\{1to(\d+)\}', instruction)
                bcst = re.search(r'\b(DWORD|QWORD) BCST\b', instruction)
                if bcst:
                    element_bits = 32 if bcst.group(1) == 'DWORD' else 64
                    if by_name[wanted]['layout'] == 'convert':
                        ll = (values[i][3] >> 5) & 3
                        bits = {0:128, 1:256, 2:512}[ll]
                        decoded_broadcast = [str(bits // 64)]
                    else:
                        bits = {'xmm': 128, 'ymm': 256, 'zmm': 512}[re.match(r'[a-z]+', vectors[0]).group(0)]
                        tuple_divisor = 2 if by_name[wanted].get('tuple') == 'half' else 1
                        decoded_broadcast = [str(bits // tuple_divisor // element_bits)]
                require(broadcast == decoded_broadcast, f'{name} broadcast mismatch at case {i}')
            outputs.append(actual)
            print(run([tools[name], '--version']).splitlines()[0])
        require(outputs[0] == outputs[1], 'GNU and Clang output differs')
        verify_invalid_assembly(tools, work, INVALID_REFERENCE)
        verify_invalid_assembly(tools, work, SAE_INVALID_REFERENCE)
        verify_invalid_assembly(tools, work, MOVE_INVALID_REFERENCE)
        verify_invalid_assembly(tools, work, ARITHMETIC_INVALID_REFERENCE)
        verify_invalid_assembly(tools, work, INTEGER_INVALID_REFERENCE)
        verify_invalid_assembly(tools, work, FAMILY_INVALID_REFERENCE)
        verify_invalid_assembly(tools, work, FMA_INVALID_REFERENCE)
        verify_invalid_assembly(tools, work, PERM_INVALID_REFERENCE)
        verify_invalid_assembly(tools, work, IMMEDIATE_INVALID_REFERENCE)
        verify_invalid_assembly(tools, work, FIXED_IMMEDIATE_INVALID_REFERENCE)
        verify_invalid_assembly(tools, work, COMPARE_INVALID_REFERENCE)
        verify_invalid_assembly(tools, work, INSERT_EXTRACT_INVALID_REFERENCE)
        verify_invalid_assembly(tools, work, DQ_INVALID_REFERENCE)
        verify_invalid_assembly(tools, work, DQ_CONVERT_INVALID_REFERENCE)
        verify_invalid_assembly(tools, work, BW_INVALID_REFERENCE)
        verify_invalid_assembly(tools, work, BW_PACK_INVALID_REFERENCE)
        verify_invalid_assembly(tools, work, BW_COMPARE_INVALID_REFERENCE)
        verify_invalid_assembly(tools, work, BW_SHIFT_INVALID_REFERENCE)
        verify_invalid_assembly(tools, work, BW_SHUFFLE_INVALID_REFERENCE)
        verify_invalid_assembly(tools, work, TEXT_INVALID_REFERENCE)
        verify_invalid_assembly(tools, work, BYTE_ALG_INVALID_REFERENCE)
        verify_invalid_assembly(tools, work, VBMI_INVALID_REFERENCE)
        verify_invalid_assembly(tools, work, SHIFT_INVALID_REFERENCE)
    print(f'External assembler references and disassembly OK: {len(values)} sequences; SHA-256 {hashlib.sha256(expected).hexdigest()}')
    print('This checks reference bytes, not Delphi encoder execution or DUnitX results.')


def verify_invalid_assembly(tools: dict, work: Path, manifest: Path) -> None:
    source = json.loads(manifest.read_bytes())
    require(set(source) == {'version', 'cases'} and source['version'] == 1, 'Invalid negative reference manifest')
    cases = source['cases']
    require(isinstance(cases, list) and len(cases) >= 20, 'Missing assembler negatives')
    require(len({case['name'] for case in cases}) == len(cases), 'Duplicate negative case name')
    accepted_cases = set()
    for case in cases:
        require({'name', 'asm'} <= set(case) <= {'name', 'asm', 'accepted_aliases'} and '\n' not in case['asm'], 'Invalid negative assembler case')
        aliases = case.get('accepted_aliases', {})
        require(isinstance(aliases, dict) and set(aliases) <= {'as', 'clang'}, 'Invalid tool alias metadata')
        require(all(isinstance(value, str) and re.fullmatch(r'(?:[0-9a-f]{2})+', value) for value in aliases.values()), 'Invalid tool alias bytes')
        assembly = work / 'invalid.s'
        assembly.write_text('.intel_syntax noprefix\n.text\n' + case['asm'] + '\n', encoding='ascii')
        for name in ['as', 'clang']:
            obj = work / ('invalid_' + name + '.o')
            command = [tools[name], '--64', '--fatal-warnings', str(assembly), '-o', str(obj)] if name == 'as' else [tools[name], '-c', '-target', 'x86_64-unknown-linux-gnu', '-Wa,--fatal-warnings', str(assembly), '-o', str(obj)]
            result = subprocess.run(command, check=False, capture_output=True, text=True, timeout=60)
            if result.returncode:
                require(bool(result.stderr.strip()), f'{name} rejected without a diagnostic: {case["name"]}')
                continue
            require(name in aliases, f'{name} accepted invalid case: {case["name"]}')
            binary = work / ('invalid_' + name + '.bin')
            run([tools['objcopy'], '-O', 'binary', '--only-section=.text', str(obj), str(binary)])
            require(binary.read_bytes().hex() == aliases[name], f'{name} undocumented encoding for invalid case: {case["name"]}')
            accepted_cases.add(case['name'])
            print(f'REFERENCE TOOL DIVERGENCE: {name} accepts {case["name"]} as {aliases[name]}; not a NativeASM-supported operand form')
    print(f'External negative references {manifest.name}: {len(cases) - len(accepted_cases)} cases rejected by both tools with fatal warnings; {len(accepted_cases)} explicitly tracked tool divergences')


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
