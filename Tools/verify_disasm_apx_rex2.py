from __future__ import annotations
import hashlib
import json
import subprocess
from collections import Counter
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
SOURCE = ROOT / 'Source/NativeAsm.Disassembler.pas'
CORPUS = ROOT / 'Tools/decoder_oracle_corpus.tsv'
DATA = ROOT / 'Tools/apx_rex2_probe_cases.json'


def verify():
    source = SOURCE.read_text(encoding='utf-8-sig')
    fragment = source.split('function TryDecodeOnlyApxRex2(', 1)[1].split('function TryDecodeOnly32Extended(', 1)[0]
    required = (
        "if (Prefix.Next < Offset) or (Prefix.Next + 2 >= Length(Code)) or (Code[Prefix.Next] <> $D5) then Exit;",
        'if (Payload and $80) <> 0 then',
        'RegHigh := (Payload and $40) shr 2;',
        'Inc(RM.RegField, RegHigh);',
        'if RM.IsRegister then Inc(RM.RmField, Payload and $10)',
        'if RM.HasBase then Inc(RM.BaseReg, Payload and $10);',
        'if RM.HasIndex then Inc(RM.IndexReg, (Payload and $20) shr 1)',
        'RM.Address32 := Prefix.Has67;',
        'RM.Segment := Prefix.Segment;',
        'if Prefix.Has67 then RM.RipRelative := False;',
        'if (Prefix.Segment <> \'\') and RM.IsRegister then Exit;',
        'if (EndPos > Length(Code)) or (EndPos - Offset > 15) then Exit;',
        "Info.Encoding.Kind := dekRex2;",
        'Info.Encoding.Rex2 := Payload;',
        'Info.OperandsComplete := True;',
    )
    for key in required:
        if key not in fragment: raise ValueError(f'APX decode guard missing: {key}')
    if source.count('if TryDecodeOnlyApxRex2(Code, BaseAddress, Offset, Info) then Exit(True);') != 1:
        raise ValueError('APX REX2 must only run in dm64')
    if 'dekUnknown, dekLegacy, dekVex, dekEvex, dekRex2' not in source or 'Rex2: Byte;' not in source:
        raise ValueError('Public structured APX encoding metadata missing')
    if b'\n' in SOURCE.read_bytes().replace(b'\r\n', b''): raise ValueError('Pascal source must remain CRLF')
    subprocess.run(['python3', str(ROOT / 'Tools/generate_disasm_apx_rex2_probe.py'), '--check'], check=True)
    data = json.loads(DATA.read_text(encoding='utf-8'))
    positive, negative = data['positive'], data['negative']
    if data['version'] != 1 or len(positive) != 185 or len(negative) != 165:
        raise ValueError('APX probe reference counts changed')
    if len({c['mnemonic'] for c in positive}) != 62:
        raise ValueError('APX mnemonic inventory changed')
    if Counter(c['family'] for c in positive) != {'alu': 55, 'memory': 28, 'map0f': 29, 'condition': 32, 'immediate': 27, 'group': 14}:
        raise ValueError('APX instruction families changed')
    keys = set()
    for item in positive:
        raw = bytes.fromhex(item['hex'])
        if item['mode'] != 64 or len(raw) != item['size'] or len(raw) > 15:
            raise ValueError('APX encoding mode/size mismatch')
        prefix = 0
        while prefix < len(raw) and raw[prefix] in (0x66, 0x67, 0x64, 0x65, 0x26, 0x2e, 0x36, 0x3e): prefix += 1
        if raw[prefix] != 0xd5 or prefix + 2 >= len(raw):
            raise ValueError(f'APX encoding without REX2: {item}')
        bits = raw[prefix+1]
        if not (bits & 0x70): raise ValueError(f'APX case without extended register bits: {item}')
        if ((bits & 0x80) != 0) != (item['family'] in ('map0f', 'condition')):
            raise ValueError(f'APX opcode map mismatch: {item}')
        key = (64, raw)
        if key in keys: raise ValueError('Duplicate APX encoding')
        keys.add(key)
    for item in negative:
        if item['mode'] != 64 or bytes.fromhex(item['hex']) != bytes.fromhex(positive[item['parent']]['hex'])[:-1]:
            raise ValueError('APX negative is not a strict truncation')
        if (64, bytes.fromhex(item['hex'])) in keys: raise ValueError('APX truncation collides with positive')
    from verify_decoder_oracle import check as verify_oracle
    if verify_oracle()['cases'] != 39753:
        raise ValueError('Canonical Oracle modified')
    canonical = set()
    for row in CORPUS.read_text(encoding='ascii').splitlines():
        if row and not row.startswith('#'):
            fields = row.split('|')
            canonical.add((int(fields[0]), bytes.fromhex(fields[3])))
    if canonical & keys: raise ValueError('APX reference collides with canonical Oracle')
    cmd = (ROOT / 'Tools/run_a5_apx_rex2_probe.cmd').read_text(encoding='ascii')
    if 'set "SCRIPT=%~dp0run_a5_apx_rex2_probe.ps1"' not in cmd or 'run_a4_apx_rex2_probe.ps1' in cmd:
        raise ValueError('APX CMD references wrong PowerShell launcher')
    ps = (ROOT / 'Tools/run_a5_apx_rex2_probe.ps1').read_text(encoding='utf-8-sig')
    if '350' not in ps or 'A5_RESULT.md' not in ps or '185' not in ps or '165' not in ps:
        raise ValueError('APX Windows runtime gate missing')
    print(f'APX REX2: {len(positive)} GNU-valid encodings across {len({c["mnemonic"] for c in positive})} mnemonics, {len(negative)} truncations, no canonical overlap')


if __name__ == '__main__': verify()
