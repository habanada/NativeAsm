from __future__ import annotations

import hashlib
import json
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
TOOLS = ROOT / 'Tools'
SOURCE = ROOT / 'Source/NativeAsm.Disassembler.pas'
CORPUS = TOOLS / 'decoder_oracle_corpus.tsv'
PROBE = TOOLS / 'vmx_ptwrite_probe_cases.json'
TESTS = ROOT / 'Tests/DUnitX/NativeAsm.Tests.Disassembler.Structured.pas'
GATE = TOOLS / 'run_a1_windows_gate.cmd'


def verify():
    from generate_decoder_oracle_p1_migration import migration, transform
    data = migration()
    current = CORPUS.read_bytes()
    if hashlib.sha256(current).hexdigest() != data['migrated_sha256']:
        raise ValueError('P1 corpus checksum differs')
    original = transform(current, reverse=True)
    if transform(original, reverse=False) != current:
        raise ValueError('P1 historical corpus not restorable')
    rows = current.decode('utf-8').splitlines()
    for item in data['migrations']:
        if rows[item['index']] != item['current'] or item['previous'].split('|')[1] != 'n':
            raise ValueError('P1 migration has lost original negative')
    source = SOURCE.read_text(encoding='utf-8-sig')
    part = source.split('function TryDecodeOnlyVmxPtwrite(', 1)[1].split('function TryDecodeOnlyKeyLocker(', 1)[0]
    required = (
        'Prefix := DecodePrefixes32(Code, Offset);',
        'if Prefix.HasF0 or Prefix.Has66 or Prefix.HasF2 then Exit;',
        '((Rex and $04) <> 0)',
        "Name := 'vmptrld'", "Name := 'vmptrst'", "Name := 'ptwrite'",
        "(Code[Pos + 1] = $C7) and not Prefix.HasF3 and (Group in [6, 7])",
        "(Code[Pos + 1] = $AE) and Prefix.HasF3 and (Group = 4)",
        'if (Extension = \'VMX\') and RM.IsRegister then Exit;',
        'Parse32RM(Code, Pos + 2, Prefix.Has67, RM)',
        'ParseLegacyRM(Code, Pos + 2, Rex, RM)',
        'RM.Segment := Prefix.Segment;',
        'Info.Encoding.Kind := dekLegacy;',
        'Info.Encoding.HasModRM := True;',
        'StructuredRegister(drkGp, RM.RmField, Width)',
        'StructuredMemory(RM, Width)',
        'Info.OperandsComplete := True;',
    )
    if 'Parse32RM(Code, Pos + 3' in part or 'ParseLegacyRM(Code, Pos + 3' in part:
        raise ValueError('P1 ModRM must follow the two opcode bytes 0F C7 or 0F AE')
    for regression_hex in ('640fc73540000000', '640fc735400000', '64f30fae2510000000', '64f30fae25100000'):
        if f"ReadHex('{regression_hex}')" not in TESTS.read_text(encoding='utf-8'):
            raise ValueError(f'Missing P1 RIP-relative and truncation DUnitX regression: {regression_hex}')
    for part_required in required:
        if part_required not in part:
            raise ValueError(f'Missing P1 ISA guard: {part_required}')
    if source.count('if TryDecodeOnlyVmxPtwrite(Code, BaseAddress, Offset, Mode, Info) then Exit(True);') != 2:
        raise ValueError('P1 decoder not dispatched in both operating modes')
    raw = SOURCE.read_bytes()
    if raw.count(b'\r\n') < 7000 or raw.count(b'\n') != raw.count(b'\r\n') or max(map(len, raw.splitlines())) > 1023:
        raise ValueError('DCC64 Pascal source line ending or line length invalid')
    test_source = TESTS.read_text(encoding='utf-8')
    if test_source.count('Assert.AreEqual(1, Integer(Length(Info.Operands)));') != 2 or 'Assert.AreEqual(1, Length(Info.Operands));' in test_source:
        raise ValueError('P1 DUnitX operand counts must use explicit Integer for Delphi 12 AreEqual')
    for name in ('VmxPointerTypedOperands', 'PtwriteTypedOperands'):
        if test_source.count(f'procedure TDisassemblerStructuredTests.{name};') != 1 or test_source.count(f'[Test] procedure {name};') != 1:
            raise ValueError(f'DUnitX P1 test not registered: {name}')
    if b'\n' in TESTS.read_bytes().replace(b'\r\n', b'') or b'\n' in GATE.read_bytes().replace(b'\r\n', b''):
        raise ValueError('DUnitX unit or CMD line endings changed')
    if '2071 DUnitX' not in GATE.read_text(encoding='utf-8') or 'Tests Found *: 2071' not in GATE.read_text(encoding='utf-8'):
        raise ValueError('A1 Windows gate not updated for P1 tests')
    if 'run_p1_vmx_ptwrite_probe.ps1' not in (TOOLS / 'run_p1_vmx_ptwrite_probe.cmd').read_text():
        raise ValueError('P1 launcher refers to wrong PowerShell script')
    script = (TOOLS / 'run_p1_vmx_ptwrite_probe.ps1').read_text()
    for token in ("'--mode=both'", "$matches.Count -ne 2", '50', "'--log-filter=diagnostic'", 'Bin\\Win64\\Release\\Tools\\NativeAsmDecoderOracle.exe'):
        if token not in script:
            raise ValueError(f'P1 Windows probe is incomplete: {token}')
    subprocess.run([sys.executable, str(TOOLS / 'generate_decoder_oracle_p1_migration.py'), '--check'], check=True)
    subprocess.run([sys.executable, str(TOOLS / 'generate_disasm_vmx_ptwrite_probe.py'), '--check'], check=True)
    subprocess.run([sys.executable, str(TOOLS / 'migrate_disasm_p1_fixtures.py'), '--check'], check=True)
    for invalid_test in ('NativeAsm.Tests.Disassembler.Isa.pas', 'NativeAsm.Tests.Disassembler.LegacyModern.pas', 'NativeAsm.Tests.Disassembler.X86_32_System.pas'):
        unit = (ROOT / 'Tests/DUnitX' / invalid_test).read_text(encoding='utf-8')
        for raw in ('0f c7 30', '0f c7 38', 'f3 0f ae e0'):
            if f"CheckInvalid('{raw}')" in unit:
                raise ValueError('Old invalid DUnitX fixture still rejects valid P1 instruction')
    source_data = json.loads(PROBE.read_text(encoding='utf-8'))
    pos, neg = source_data['positive'], source_data['negative']
    if len(pos) != 28 or len(neg) != 22 or len({(x['mode'], x['hex']) for x in pos}) != 28:
        raise ValueError('P1 independent GNU reference counts incorrect')
    pos_keys = {(x['mode'], x['hex']) for x in pos}
    for entry in data['migrations']:
        if (entry['mode'], entry['bytes']) not in pos_keys and (entry['mode'], entry['bytes'], entry['mnemonic']) != (32, 'f30fae20', 'ptwrite'):
            raise ValueError(f'P1 migration lacks GNU reference: {entry}')
    for c in neg:
        parent = pos[c['parent']]
        if (c['mode'], c['hex']) in pos_keys or c['hex'] != parent['hex'][:-2] or c['mode'] != parent['mode']:
            raise ValueError(f'P1 truncation does not follow positive instruction: {c}')
    from verify_decoder_oracle import check
    result = check()
    if result['cases'] != 39753 or result['migrated_positive'] != 6:
        raise ValueError('P1 canonical oracle validation failed')
    fixture = (ROOT / 'Tests/DUnitX/NativeAsm.Tests.Disassembler.X86_32_System.pas').read_text(encoding='utf-8')
    if "Check('f3 0f ae 20', 'ptwrite');" not in fixture or "CheckInvalid('f3 0f ae 20');" in fixture:
        raise ValueError('PTWRITE memory form must be a positive DUnitX test')
    if (32, 'f30fae20') not in {(entry['mode'], entry['bytes']) for entry in data['migrations']}:
        raise ValueError('P1 canonical oracle validation failed')
    print('P1 VMX/PTWRITE: 6 migrated positive references, 28 GNU-positive encodings, 22 truncations, DUnitX +2, historical oracle preserved')


if __name__ == '__main__':
    verify()
