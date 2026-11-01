from __future__ import annotations

import hashlib
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
CPU = ROOT / 'Source' / 'NativeAsm.CpuFeatures.pas'
FACADE = ROOT / 'Source' / 'NativeAsm.Evex.Cpu.pas'
OLD_FEATURES = 'cfAES cfSHA cfLZCNT cfBMI1 cfSSE2 cfSSSE3 cfSSE42 cfPOPCNT cfPCLMULQDQ cfRDRAND cfRDSEED cfRDPID cfFSGSBASE cfCLFLUSH cfCLFLUSHOPT cfCLWB cfPREFETCHW cfPREFETCHWT1 cfSERIALIZE cfPKU cfOSPKE cfFXSR cfXSAVE cfOSXSAVE cfXSAVEOPT cfXSAVEC cfXSAVES cfAVX cfAVX2 cfFMA cfBMI2 cfSSE3 cfSSE41 cfSSE4A'.split()
PROTECTED_ROUTINES = {
    'function TCpuAvxStatus.AvxUsable:': '80cb29c5701ecc59c5410641e421428010a33b22ecf8dab52e55e68347d804a5',
    'function TCpuAvxStatus.Avx2Usable:': '32cdc322087e4e38a0b34862e47fe00970067066717dfc7c59c67213021015bf',
    'function TCpuAvxStatus.FmaUsable:': 'e07af7f9453546b229a52c0c4bd187ef496a997248d003287f218d5c96b40f7e',
    'class constructor TCpuFeatures.Create;': 'a0008548a8f98186f14f363cd939677bad510779757c5d50fb35b8f387f0a9a7',
    'class destructor TCpuFeatures.Destroy;': '0502339792479ddfb3dc67575c6ba7bf9a64ef6dcdf6c7083208e22fdbae4a32',
    'class function TCpuFeatures.ReadXcr0:': 'b9bc7fcc5ac109f50c0bdc5be045d63c326d134c1b698341c60baae07bf95ace',
    'class function TCpuFeatures.QueryAvx:': 'af75649cf8671655c87d46bb14322d9c0e395a301058c3f769630dce37b11325',
    'class function TCpuFeatures.QueryBmi:': '84dbebda0b67142f579982ee8e4ce2f7108430d0dea74dcdab178da4f353bef8',
    'class function TCpuFeatures.HardwareSupports(': '4f71f6f5b5b28a92eace6e66bd40e3f641ef7796985ee79ba466cf281307b09b',
}
PROTECTED_RECORDS = {
    'TCpuAvxStatus': '04c073f7892036d75473a83dfe2f9cdf67af46931064ca79f35ed728e174139d',
    'TCpuBmiStatus': '2284652048967640cbfd331bc9801ab4f7e78633b9d70df20e556cdeb2f4fb6a',
}


def require(condition: bool, message: str) -> None:
    if not condition:
        raise ValueError(message)


def block(text: str, header: str) -> str:
    start = text.index(header)
    match = re.search(r'^(?:class (?:function|procedure|constructor|destructor)|function|procedure|initialization)\b', text[start + len(header):], re.M)
    end = len(text) if match is None else start + len(header) + match.start()
    return text[start:end].strip()


def compact(text: str) -> str:
    return re.sub(r'\s+', '', text)


def check_tests(path: Path, fixture: str, required: list[str]) -> int:
    text = path.read_text(encoding='utf-8-sig')
    declarations = re.findall(r'\[Test\]\s*procedure (\w+)', text)
    implementations = re.findall(r'procedure ' + re.escape(fixture) + r'\.(\w+)\s*;', text)
    require(len(set(declarations)) == len(declarations), f'Duplicate test declarations: {path.name}')
    require(len(set(implementations)) == len(implementations), f'Duplicate test implementations: {path.name}')
    require(set(declarations) == set(implementations), f'Test declarations do not match implementations: {path.name}')
    require(set(required) <= set(declarations), f'Missing CPU gate tests: {path.name}')
    return len(declarations)


def main() -> None:
    cpu = CPU.read_text(encoding='utf-8-sig')
    facade = FACADE.read_text(encoding='utf-8-sig')
    enum = re.search(r'TCpuFeature = \((.*?)\);', cpu, re.S)
    require(enum is not None, 'Missing TCpuFeature')
    features = [name.strip() for name in enum.group(1).split(',')]
    require(features[:34] == OLD_FEATURES, 'Legacy CPU feature ordinals changed')
    require(features[34:40] == ['cfAVX512F', 'cfAVX512VL', 'cfAVX512DQ', 'cfAVX512BW', 'cfAVX512VBMI', 'cfAVX512VBMI2'], 'AVX512 ordinals changed')
    for header, expected in PROTECTED_ROUTINES.items():
        require(hashlib.sha256(block(cpu, header).encode()).hexdigest() == expected, f'Protected legacy CPU routine changed: {header}')
    for name, expected in PROTECTED_RECORDS.items():
        record = re.search(r'  ' + name + r' = record\n.*?^  end;', cpu, re.S | re.M)
        require(record is not None and hashlib.sha256(record.group().encode()).hexdigest() == expected, f'Legacy record layout changed: {name}')
    detect = block(cpu, 'class procedure TCpuFeatures.DetectHardware;')
    leaf7 = detect.split('if MaxLeaf >= 7 then', 1)[1].split('if MaxLeaf >= $0D then', 1)[0]
    require('R := System.GetCPUID(7, 0);' in leaf7, 'Leaf 7 subleaf 0 is not explicitly selected')
    for feature, mask in [('cfAVX512F', '$00010000'), ('cfAVX512VL', '$80000000'), ('cfAVX512DQ', '$00020000'), ('cfAVX512BW', '$40000000')]:
        require(f'Add({feature}, (R.EBX and {mask}) <> 0);' in leaf7, f'Incorrect CPUID mapping: {feature}')
    for feature, mask in [('cfAVX512VBMI', '$00000002'), ('cfAVX512VBMI2', '$00000040')]:
        require(f'Add({feature}, (R.ECX and {mask}) <> 0);' in leaf7, f'Incorrect CPUID mapping: {feature}')
    state = compact(block(cpu, 'function TCpuAvx512Status.StateUsable:'))
    require('RequiredState:UInt64=$E6;' in state, 'Required XSTATE mask must include bits 1/2/5/6/7')
    require('Result:=Avx.AvxUsableand((Avx.Xcr0andRequiredState)=RequiredState)andXStateApiAvailableand((EnabledXStateFeaturesandRequiredState)=RequiredState);' in state, 'State predicate contract changed; review before updating this checker')
    require('Result:=CpuAvx512FandStateUsable;' in compact(block(cpu, 'function TCpuAvx512Status.Avx512FUsable:')), 'AVX512F hardware/state prerequisite missing')
    require('Result:=CpuAvx512VLandAvx512FUsable;' in compact(block(cpu, 'function TCpuAvx512Status.Avx512VLUsable:')), 'AVX512VL must depend on usable AVX512F')
    require('Result:=CpuAvx512DQandAvx512FUsable;' in compact(block(cpu, 'function TCpuAvx512Status.Avx512DQUsable:')), 'AVX512DQ must depend on usable AVX512F')
    require('Result:=CpuAvx512BWandAvx512FUsable;' in compact(block(cpu, 'function TCpuAvx512Status.Avx512BWUsable:')), 'AVX512BW foundation/state prerequisite missing')
    for suffix in ('VBMI', 'VBMI2'):
        require(f'Result:=CpuAvx512{suffix}andAvx512FUsable;' in compact(block(cpu, f'function TCpuAvx512Status.Avx512{suffix}Usable:')), f'Missing {suffix} foundation or OS state')
    query = block(cpu, 'class function TCpuFeatures.QueryAvx512:')
    for statement in ['Result := Default(TCpuAvx512Status);', 'Result.Avx := QueryAvx;', "GetModuleHandle('kernel32.dll')", "GetProcAddress(Module, 'GetEnabledXStateFeatures')", 'if Module = 0 then Exit;', 'if not Assigned(Proc) then Exit;', 'Result.XStateApiAvailable := True;', 'Result.EnabledXStateFeatures := Proc();']:
        require(statement in query, f'Missing Windows probe contract: {statement}')
    require(query.index('if not Assigned(Proc) then Exit;') < query.index('Result.XStateApiAvailable := True;') < query.index('Result.EnabledXStateFeatures := Proc();'), 'API availability must be checked before calling it')
    require('Result.CpuAvx512DQ := HardwareSupports(cfAVX512DQ);' in query, 'QueryAvx512 must expose DQ hardware status')
    require('Result.CpuAvx512BW := HardwareSupports(cfAVX512BW);' in query, 'QueryAvx512 must expose BW hardware status')
    for suffix in ('VBMI', 'VBMI2'):
        require(f'Result.CpuAvx512{suffix} := HardwareSupports(cfAVX512{suffix});' in query, f'Missing {suffix} hardware status')
    require('external ' not in query.lower(), 'No hard import for optional Windows API')
    require('TGetEnabledXStateFeaturesProc = function: UInt64; stdcall;' in cpu, 'Windows API return width/calling convention changed')
    supports = block(cpu, 'class function TCpuFeatures.Supports(')
    require('cfAVX512F, cfAVX512VL, cfAVX512DQ, cfAVX512BW, cfAVX512VBMI, cfAVX512VBMI2:' in supports and 'Avx512 := QueryAvx512;' in supports, 'Central Supports does not gate AVX512')
    require('HardwareSupports(cfAVX512F)' in supports, 'Missing foundation hardware guard')
    require('TEvexInstructionDb.RequiredExtensions(FormIndex)' in facade, 'EVEX gate must use DB requirements')
    require('if Required = [] then Exit(False);' in facade, 'Empty EVEX requirement must fail closed')
    require('eeAVX512F: if not Status.Avx512FUsable then Exit(False);' in facade, 'Missing F requirement')
    require('eeAVX512VL: if not Status.Avx512VLUsable then Exit(False);' in facade, 'Missing VL requirement')
    require('eeAVX512DQ: if not Status.Avx512DQUsable then Exit(False);' in facade, 'Missing DQ requirement')
    require('eeAVX512BW: if not Status.Avx512BWUsable then Exit(False);' in facade, 'Missing BW requirement')
    require('HardwareSupports(cfAVX512DQ)' in facade, 'Missing DQ host hardware guard')
    require('HardwareSupports(cfAVX512BW)' in facade, 'Missing BW host hardware guard')
    for suffix in ('VBMI', 'VBMI2'):
        require(f'eeAVX512{suffix}: if not Status.Avx512{suffix}Usable then Exit(False);' in facade, f'Missing {suffix} requirement')
        require(f'HardwareSupports(cfAVX512{suffix})' in facade, f'Missing {suffix} host hardware guard')
    require('else\n        Exit(False);' in facade, 'Unknown extensions must fail closed')
    require('RegisterLength' not in facade and 'VectorLength' not in facade, 'Runtime gate must not infer requirements from operand width')
    host_form = block(facade, 'class function TEvexCpuFeatures.SupportsForm(FormIndex: Integer):')
    require(host_form.index('RequiredExtensions(FormIndex)') < host_form.index('Result := Supports(Required);'), 'Validate form index before probing host')
    encoder = (ROOT / 'Source' / 'NativeAsm.Evex.Encoder.pas').read_text()
    require('NativeAsm.CpuFeatures' not in encoder and 'NativeAsm.Evex.Cpu' not in encoder, 'Offline encoder became host-dependent')
    generated = (ROOT / 'Source' / 'NativeAsm.Evex.Db.Generated.pas').read_text()
    records = re.findall(r'^    \(MnemonicIndex: .*?\)(?=,?\r?$)', generated, re.M)
    require(bool(records), 'Missing EVEX form metadata')
    foundation, dq, bw, vbmi, vbmi2, vl, mixed = 0, 0, 0, 0, 0, 0, 0
    for index, record in enumerate(records):
        fields = dict(re.findall(r'(\w+): (\w+)', record))
        require(fields['Extension'] in ('eeAVX512F', 'eeAVX512DQ', 'eeAVX512BW', 'eeAVX512VBMI', 'eeAVX512VBMI2'), 'Unreviewed EVEX extension in runtime gate')
        require(fields['Extension'] == ('eeAVX512F' if index < 1410 or 2013 <= index < 2025 or 2037 <= index < 2055 else 'eeAVX512DQ' if index < 1623 else 'eeAVX512BW' if index < 2055 else 'eeAVX512VBMI' if index < 2073 else 'eeAVX512VBMI2'), 'AVX-512F/DQ/BW extension boundaries changed')
        expected_vl = fields['VectorLength'] in ('dbvl128', 'dbvl256')
        require(fields['RequiresVL'] == str(expected_vl), 'DB VL requirement differs from encoded width')
        if fields['Extension'] == 'eeAVX512VBMI': vbmi += 1
        elif fields['Extension'] == 'eeAVX512VBMI2': vbmi2 += 1
        elif fields['Extension'] == 'eeAVX512DQ': dq += 1
        elif fields['Extension'] == 'eeAVX512BW': bw += 1
        else: foundation += 1
        if expected_vl: vl += 1
        if fields['RmKind'] == 'ermVsib' and fields['VectorLength'] == 'dbvl512' and fields['RegisterLength'] == 'dbvl256': mixed += 1
    require(mixed == 4, 'Mixed-width VSIB test expectation needs review')
    tests = ROOT / 'Tests' / 'DUnitX'
    cpu_tests = check_tests(tests / 'NativeAsm.Tests.CpuFeatures.pas', 'TCpuFeaturesTests', ['Avx512ChecksStateMaskCrossProduct', 'Avx512HostStatusMatchesDirectQueries', 'Avx512RequiresWindowsApi', 'Avx512SyntheticHardwareMatrix', 'Avx512RequiresFoundationForDq', 'Avx512RequiresFoundationForBw'])
    evex_tests = check_tests(tests / 'NativeAsm.Tests.X86Evex.pas', 'TEvexEncodingTests', ['CpuGateAllFormRequirements', 'CpuGateUsesEncodedVsibWidth', 'CpuGateRejectsMissingStateForAllForms', 'CpuGateRejectsInvalidFormIndices', 'CpuGateLeavesOfflineEncodingAvailable'])
    for file in [CPU, FACADE, tests / 'NativeAsm.Tests.CpuFeatures.pas', tests / 'NativeAsm.Tests.X86Evex.pas']:
        data = file.read_bytes()
        require(b'\n' not in data.replace(b'\r\n', b''), f'Non-CRLF Pascal file: {file.name}')
    print(f'Static CPU gate contracts OK: stable legacy ordinals/records/routines; {len(records)} forms ({foundation} F forms, {dq} DQ forms, {bw} BW forms, {vbmi} VBMI forms, {vbmi2} VBMI2 forms, {vl} VL-required, {mixed} mixed-width VSIB examples)')
    print(f'Test declarations OK: {cpu_tests} CPU feature methods; {evex_tests} EVEX methods')
    print('Static checks only: no Delphi/FPC compilation, Windows API execution or DUnitX test run.')


if __name__ == '__main__':
    try:
        main()
    except (ValueError, OSError, IndexError) as error:
        print(f'ERROR: {error}', file=sys.stderr)
        raise SystemExit(1)
