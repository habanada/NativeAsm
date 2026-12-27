from __future__ import annotations
import argparse
import hashlib
import json
import re
import subprocess
import tempfile
from collections import Counter
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
DATA = ROOT / 'Tools/a3_evex_probe_cases.json'
CORPUS = ROOT / 'Tools/decoder_oracle_corpus.tsv'
EXPECTED_POSITIVE = 443
EXPECTED_NEGATIVE = 443


def load() -> dict:
    data = json.loads(DATA.read_text(encoding='utf-8'))
    if (data['version'], data['mode'], data['family']) != (1, 'x86-32', 'a3_evex_probe'):
        raise ValueError('Unexpected A3 reference version')
    positives, negatives = data['positive'], data['negative']
    if len(positives) != EXPECTED_POSITIVE or len(negatives) != EXPECTED_NEGATIVE:
        raise ValueError('A3 source counts changed')
    if [c['id'] for c in positives] != list(range(len(positives))) or [c['id'] for c in negatives] != list(range(len(negatives))):
        raise ValueError('A3 source IDs are not contiguous')
    if len({c['mnemonic'] for c in positives}) != 153:
        raise ValueError('A3 mnemonic inventory changed')
    groups = {'fp', 'int', 'bw', 'perm', 'fma', 'mask', 'modern', 'mem', 'imm', 'complex'}
    if {c['group'] for c in positives} != groups or {c['group'] for c in negatives} != groups:
        raise ValueError('A3 group inventory changed')
    encoded = [bytes.fromhex(c['hex']) for c in positives + negatives]
    if len(set(encoded)) != len(encoded) or not all(4 <= len(raw) <= 15 and raw[0] == 0x62 for raw in encoded):
        raise ValueError('Duplicated or invalid A3 EVEX encoding')
    original = {bytes.fromhex(c['hex']): c for c in positives}
    for c, raw in zip(positives, encoded[:len(positives)]):
        if c['capstone_size'] != len(raw) or c['capstone_mnemonic'] != c['mnemonic'] or not c['capstone_operands']:
            raise ValueError(f'Invalid A3 cached Capstone reference: {c["asm"]}')
    for c, raw in zip(negatives, encoded[len(positives):]):
        parent = bytes.fromhex(c['source_hex'])
        if parent not in original or parent[:-1] != raw or c['reason'] != 'truncated_instruction' or c['group'] != original[parent]['group'] or c['source_asm'] != original[parent]['asm']:
            raise ValueError(f'Invalid A3 truncation source: {c["id"]}')
    oracle_bytes = {bytes.fromhex(parts[3]) for line in CORPUS.read_text(encoding='utf-8').splitlines() if line and not line.startswith('#') for parts in [line.split('|')]}
    overlap = set(encoded) & oracle_bytes
    if overlap:
        raise ValueError(f'A3 probe overlaps canonical Oracle: {len(overlap)} records')
    return data


def independent_references(data: dict, capstone_lib: Path | None) -> None:
    positives = data['positive']
    with tempfile.TemporaryDirectory() as directory:
        root = Path(directory)
        asm = '.intel_syntax noprefix\n.code32\n.text\n' + ''.join(f'case_{i}:\n  {c["asm"]}\n' for i, c in enumerate(positives)) + f'case_{len(positives)}:\n'
        (root / 'probe.s').write_text(asm, encoding='ascii')
        subprocess.run(['as', '--32', '-o', str(root / 'probe.o'), str(root / 'probe.s')], check=True, capture_output=True, text=True)
        subprocess.run(['objcopy', '-O', 'binary', '-j', '.text', str(root / 'probe.o'), str(root / 'probe.bin')], check=True, capture_output=True, text=True)
        symbols = subprocess.check_output(['nm', '-n', str(root / 'probe.o')], text=True)
        offsets = {int(i): int(offset, 16) for offset, i in re.findall(r'^([0-9a-f]+)\s+\w\s+case_(\d+)\s*$', symbols, re.M)}
        if len(offsets) != len(positives) + 1:
            raise ValueError('GNU label extraction incomplete')
        listing = subprocess.check_output(['objdump', '-d', '-w', '-Mintel', str(root / 'probe.o')], text=True)
        decoded = {int(offset, 16): (bytes.fromhex(raw), mnemonic) for offset, raw, mnemonic in re.findall(r'^\s*([0-9a-f]+):\s+((?:[0-9a-f]{2}\s+)+)\s+([a-z][a-z0-9]*)\b', listing, re.M)}
        blob = (root / 'probe.bin').read_bytes()
        for i, case in enumerate(positives):
            expected = bytes.fromhex(case['hex'])
            if blob[offsets[i]:offsets[i + 1]] != expected or decoded.get(offsets[i]) != (expected, case['mnemonic']):
                raise ValueError(f'GNU byte/mnemonic mismatch at {i}: {case["asm"]}')
    if capstone_lib:
        from generate_decoder_oracle_corpus import Capstone6Reference
        reference = Capstone6Reference(capstone_lib)
        try:
            for case in positives:
                expected = (case['capstone_size'], case['capstone_mnemonic'], case['capstone_operands'])
                if reference.decode(32, bytes.fromhex(case['hex'])) != expected:
                    raise ValueError(f'Capstone positive mismatch: {case["asm"]}')
            for case in data['negative']:
                if reference.decode(32, bytes.fromhex(case['hex']))[0] != 0:
                    raise ValueError(f'Capstone decoded truncated encoding: {case["source_asm"]}')
        finally:
            reference.close()
    print(f'A3 references: GNU as/objdump {len(positives)}/{len(positives)}; Capstone {"checked" if capstone_lib else "not requested"}')


def verify_mode32_decoder() -> None:
    decoder = (ROOT / 'Source/NativeAsm.Disassembler.pas').read_text(encoding='utf-8-sig')
    matches = decoder.split('function EvexMatches(', 1)[1].split('function GpRegName(', 1)[0]
    fallback = decoder.split('function TryDecodeDatabase32(', 1)[1].split('class function TNativeAsmDisassembler.DecodeOne(', 1)[0]
    required_match = [
        'Mode32: Boolean = False; Address16: Boolean = False; const Segment: string',
        'if Prefix.R or Prefix.R4 or Prefix.X or Prefix.B or Prefix.V4 then Exit;',
        'if Address16 and (D^.RmKind = ermVsib) then Exit;',
        'Parse32RM(Code, RmPos, Address16, Rm, D^.RmKind = ermVsib)',
        'Rm.Segment := Segment;',
        'Rm.Address16 := Mode32 and Address16;',
        'if Address32 or Mode32 then Rm.RipRelative := False;',
        'if (Pos > Length(Code)) or (Pos - (Prefix.OpcodePos - 4) > 15) then Exit;',
    ]
    required_fallback = [
        'DecodeEvex(Code, Prefix.Next, Evex)',
        'not (Prefix.Has66 or Prefix.HasF0 or Prefix.HasF2 or Prefix.HasF3)',
        'not (Evex.R or Evex.R4 or Evex.X or Evex.B or Evex.V4)',
        'GEvexDecodeIndex[Evex.Map, Evex.PP, Code[Evex.OpcodePos]]',
        'EvexMatches(Code, Bucket[I], Evex, not Prefix.Has67, C, True, Prefix.Has67, Prefix.Segment)',
    ]
    if not all(value in matches for value in required_match) or not all(value in fallback for value in required_fallback):
        raise ValueError('The guarded dm32 EVEX descriptor route is missing')
    if fallback.index('DecodeEvex(') >= fallback.index('DecodeVex('):
        raise ValueError('EVEX must be classified before VEX/legacy fallback')
    if 'EvexMatches(Code, Bucket[I], Evex, Prefix.Has67, C)' not in decoder:
        raise ValueError('The existing dm64 EVEX invocation was modified')



def verify_remaining_evex_coverage(data: dict) -> None:
    source = (ROOT / 'Source/NativeAsm.Disassembler.pas').read_text(encoding='utf-8-sig')
    extra = source.split('function TryDecodeOnly32EvexMissing(', 1)[1].split('function TryDecodeDatabase32(', 1)[0]
    normal = source.split('function TryDecodeDatabase32(', 1)[1].split('class function TNativeAsmDisassembler.DecodeOne(', 1)[0]
    matcher = source.split('function EvexMatches(', 1)[1].split('function GpRegName(', 1)[0]
    formatter = source.split('function FormatEvexText(', 1)[1].split('function EvexExtensionName(', 1)[0]
    expected = {
        'vmaxsd': (1, 3, 1, 0x5F), 'vminsd': (1, 3, 1, 0x5D), 'vaddss': (1, 2, 0, 0x58), 'vmulss': (1, 2, 0, 0x59),
        'vpermi2w': (2, 1, 1, 0x75), 'vpermt2w': (2, 1, 1, 0x7D), 'vpmultishiftqb': (2, 1, 1, 0x83), 'vpermw': (2, 1, 1, 0x8D),
        'vpmovm2d': (2, 2, 0, 0x38), 'vpmovm2q': (2, 2, 1, 0x38),
        'vpdpbusd': (2, 1, 0, 0x50), 'vpdpbusds': (2, 1, 0, 0x51), 'vpdpwssd': (2, 1, 0, 0x52),
        'vpdpwssds': (2, 1, 0, 0x53), 'vgf2p8mulb': (2, 1, 0, 0xCF),
        'vcompressps': (2, 1, 0, 0x8A), 'vexpandps': (2, 1, 0, 0x88),
        'vpmovdb': (2, 2, 0, 0x31), 'vpmovdw': (2, 2, 0, 0x33), 'vpmovqd': (2, 2, 0, 0x35),
        'vpmovusdb': (2, 2, 0, 0x11), 'vpmovuswb': (2, 2, 0, 0x10), 'vpmovswb': (2, 2, 0, 0x20),
    }
    missing = [case for case in data['positive'] if case['mnemonic'] in expected]
    if len(missing) != 45 or len({case['mnemonic'] for case in missing}) != len(expected):
        raise ValueError('A3 remaining EVEX reference count has changed')
    for case in missing:
        raw = bytes.fromhex(case['hex'])
        if (raw[1] & 7, raw[2] & 3, raw[2] >> 7, raw[4]) != expected[case['mnemonic']]:
            raise ValueError(f'Unexpected A3 EVEX encoding for {case["asm"]}')
    for name, (_, _, _, opcode) in expected.items():
        if f"Name := '{name}'" not in extra or f'${opcode:02X}' not in extra:
            raise ValueError(f'A3 EVEX form handler missing: {name}')
    required = [
        'if not DecodeEvex(Code, Prefix.Next, Evex)', 'Evex.LL > 2', 'Evex.R or Evex.R4 or Evex.X or Evex.B or Evex.V4',
        'D.Layout := eolM2v', 'D.Layout := eolMr', 'D.Layout := eolRm', 'D.RmKind := ermMemory',
        'D.TupleScale := 4', 'D.TupleScale := 4 shl Evex.LL', 'D.TupleScale := 8 shl Evex.LL',
        'EvexMatches(Code, -1, Evex, not Prefix.Has67, C, True, Prefix.Has67, Prefix.Segment, @D)',
        'FormatEvexText(Code, C, Operands, @D, Name)', 'FinishDecodeOnly(Code, BaseAddress, Offset, C.EndPos',
    ]
    if any(check not in extra for check in required):
        raise ValueError('A3 remaining forms are missing guarded matching, memory tuple scaling or rendering')
    if 'Op := Code[Evex.OpcodePos];' not in extra or 'D.Opcode := Op;' not in extra or extra.index('D.Opcode := Op;') > extra.index('EvexMatches('):
        raise ValueError('Temporary EVEX form opcode is not initialized before matching')
    if 'if Extra <> nil then D := Extra else D := TEvexInstructionDb.Form(FormIndex)' not in matcher:
        raise ValueError('Shared EVEX matcher does not support non-generated forms')
    if 'if Extra <> nil then D := Extra else D := TEvexInstructionDb.Form(C.FormIndex)' not in formatter:
        raise ValueError('Shared EVEX formatter does not support non-generated forms')
    if 'TryDecodeOnly32EvexMissing(Code, BaseAddress, Offset, Info)' not in source.split('if Mode = dm32 then', 1)[1]:
        raise ValueError('A3 supplemental forms are not routed from dm32')
    if 'TryDecodeOnly32EvexMissing(' in source.split('if TryDecodeOnlyModern64(Code,', 1)[1]:
        raise ValueError('A3 supplementary forms must not affect dm64')
    aliases = [case for case in data['positive'] if case['mnemonic'].startswith('vpcmpneq')]
    if len(aliases) != 24 or any(bytes.fromhex(case['hex'])[-1] != 4 for case in aliases):
        raise ValueError('A3 EVEX predicate alias inventory has changed')
    if not all(check in normal for check in ["(Code[Best.ImmPos] = 4)", "(Best.Evex.Map = 3)", "(Best.Evex.PP = 1)", "Info.Mnemonic := 'vpcmpneq' + Copy(Info.Mnemonic, 6, MaxInt)", "SetLength(Info.OperandText, Length(Info.OperandText) - 4)"]):
        raise ValueError('Exact EVEX predicate aliases are not canonicalized in dm32')
    print('A3 remaining forms: 45/45 reference encodings mapped; 24 exact predicate aliases preserved; shared dm64 routing unchanged')

def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument('--external', action='store_true')
    parser.add_argument('--capstone-lib', type=Path)
    args = parser.parse_args()
    data = load()
    verify_mode32_decoder()
    verify_remaining_evex_coverage(data)
    groups = Counter(c['group'] for c in data['positive'])
    print(f'A3 EVEX probe: {len(data["positive"])} positive, {len(data["negative"])} truncated negatives, 153 mnemonics; groups={dict(groups)}')
    print('Canonical corpus SHA256:', hashlib.sha256(CORPUS.read_bytes()).hexdigest())
    if args.capstone_lib and not args.external:
        parser.error('--capstone-lib requires --external')
    if args.external:
        independent_references(data, args.capstone_lib)
    return 0


if __name__ == '__main__':
    raise SystemExit(main())
