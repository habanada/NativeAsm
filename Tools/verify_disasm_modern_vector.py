from __future__ import annotations
import argparse
import hashlib
import json
import subprocess
from collections import Counter
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
DATA = ROOT / 'Tools/modern_vector_probe_cases.json'
ISA = ROOT / 'Tools/isa_x86.json'
CORPUS = ROOT / 'Tools/decoder_oracle_corpus.tsv'
SOURCE = ROOT / 'Source/NativeAsm.Disassembler.pas'
FAMILIES = {'ifma': 'AVX_IFMA', 'ne_convert': 'AVX_NE_CONVERT', 'sha512': 'AVX SHA512', 'sm3': 'AVX SM3', 'sm4': 'AVX SM4', 'sm4_evex': 'AVX10_2 SM4'}
EXPECTED = {'ifma': 40, 'ne_convert': 92, 'sha512': 12, 'sm3': 30, 'sm4': 40, 'sm4_evex': 60}


def verify():
    source = SOURCE.read_text(encoding='utf-8-sig')
    snippet = source.split('function TryDecodeOnlyModernVector(', 1)[1].split('function TryDecodeOnly32Extended(', 1)[0]
    for text in ('Parse32RM(Code, Vex.OpcodePos + 1, Prefix.Has67, RM)', 'ParseRMEx(Code, Vex.OpcodePos + 1, Vex.R, Vex.X, Vex.B, False, RM)', 'DecodeEvex(Code, Prefix.Next, Evex)', 'EvexMatches(Code, -1, Evex', 'FormatEvexText(Code, C, Operands, @D, Name)', 'Info.OperandsComplete := True;', 'StructuredImmediate(Code, RM.EndPos, ImmBytes, False)', 'if (RegOnly and not RM.IsRegister) or (MemoryOnly and RM.IsRegister) then Exit;', 'if (Evex.MaskID <> 0) or Evex.Zeroing or Evex.BBit then Exit;', 'if Evex.OpcodePos + 1 >= Length(Code) then Exit;'):
        if text not in snippet: raise ValueError(f'Modern vector decoder guard missing: {text}')
    if 'Prefix := DecodePrefixes32(Code, Offset);' not in snippet or 'Prefix := DecodePrefixes(Code, Offset)' in snippet: raise ValueError('Modern vector prefix parser must handle 64-bit FS/GS and 67')
    if 'C.RM.Segment := Prefix.Segment;' not in snippet: raise ValueError('Modern EVEX segment must reach text and structured operands')
    if 'if (EndPos > Length(Code)) or (EndPos - Offset > 15) then Exit;' not in snippet: raise ValueError('Delphi boolean precedence guard missing')
    if source.count('if TryDecodeOnlyModernVector(Code, BaseAddress, Offset, Mode, Info) then Exit(True);') != 2: raise ValueError('Both decode modes must use modern vector decoder')
    if not SOURCE.read_bytes().count(b'\r\n') or b'\n' in SOURCE.read_bytes().replace(b'\r\n', b''): raise ValueError('Delphi source line endings changed')
    isa = json.loads(ISA.read_text(encoding='utf-8-sig'))
    documented = {}
    for item in isa['instructions']:
        ext = item.get('ext')
        if ext in FAMILIES.values():
            documented[ext] = {rec['any'].split()[0].lower() for rec in item['instructions'] if 'any' in rec}
    if set(documented) != set(FAMILIES.values()): raise ValueError('Modern ISA reference categories missing')
    data = json.loads(DATA.read_text(encoding='utf-8'))
    if data['version'] != 1 or len(data['positive']) != 274 or len(data['negative']) != 270: raise ValueError('Probe counts changed')
    if Counter(c['family'] for c in data['positive']) != Counter(EXPECTED): raise ValueError('Family distribution changed')
    allnames = set()
    poskeys = set()
    negkeys = set()
    for c in data['positive']:
        if c['mnemonic'] not in documented[FAMILIES[c['family']]]: raise ValueError(f'Unspecified mnemonic: {c}')
        allnames.add(c['mnemonic'])
        raw = bytes.fromhex(c['hex'])
        if not 4 <= len(raw) <= 15 or c['size'] != len(raw) or c['mode'] not in (32, 64): raise ValueError(f'Invalid instruction: {c}')
        if c['family'] == 'sm4_evex':
            if 0x62 not in raw[:3]: raise ValueError(f'EVEX source is not EVEX: {c}')
        elif 0xC4 not in raw[:3]: raise ValueError(f'Vex source is not 3-byte VEX: {c}')
        key = (c['mode'], raw)
        if key in poskeys: raise ValueError('Duplicate positive reference')
        poskeys.add(key)
    fs_rip = [c for c in data['positive'] if c['mode'] == 64 and 'fs:[rip+64]' in c['asm']]
    if len(fs_rip) != 31 or any(not c['hex'].lower().startswith('64') or not bytes.fromhex(c['hex'])[1] in (0xc4, 0x62) for c in fs_rip): raise ValueError('x64 FS:RIP regression coverage changed')
    if len(allnames) != 17: raise ValueError('Modern ISA mnemonic inventory changed')
    for c in data['negative']:
        raw = bytes.fromhex(c['hex'])
        parent = data['positive'][c['parent']]
        if parent['mode'] != c['mode'] or parent['family'] != c['family'] or bytes.fromhex(parent['hex'])[:-1] != raw: raise ValueError('Truncation mismatch')
        key = (c['mode'], raw)
        if key in poskeys or key in negkeys: raise ValueError('Truncation collision')
        negkeys.add(key)
    from verify_decoder_oracle import check as verify_oracle
    if verify_oracle()['cases'] != 39753: raise ValueError('Canonical Oracle changed')
    oracle = set()
    for line in CORPUS.read_text(encoding='ascii').splitlines():
        if line and not line.startswith('#'):
            parts = line.split('|')
            oracle.add((int(parts[0]), bytes.fromhex(parts[3])))
    if (oracle & poskeys) or (oracle & negkeys): raise ValueError('Probe overlaps canonical cases')
    subprocess.run(['python3', str(ROOT / 'Tools/generate_disasm_modern_vector_probe.py'), '--check'], check=True)
    print(f'Modern vector: {len(allnames)} mnemonics, {len(poskeys)} independent positive encodings, {len(negkeys)} truncations, no canonical overlap')
    return data


def capstone_reference(data, library):
    from generate_decoder_oracle_corpus import Capstone6Reference
    oracle = Capstone6Reference(library)
    try:
        for cases in (data['positive'], data['negative']):
            for item in cases:
                if oracle.decode(item['mode'], bytes.fromhex(item['hex']))[0] != 0:
                    raise ValueError(f'Outdated Capstone reference assumption: {item}')
    finally:
        oracle.close()
    print('Pinned Capstone Alpha11: does not support these 544 forms; no unsupported positive claims')


if __name__ == '__main__':
    parser = argparse.ArgumentParser()
    parser.add_argument('--capstone-lib', type=Path)
    args = parser.parse_args()
    reference = verify()
    if args.capstone_lib: capstone_reference(reference, args.capstone_lib)
