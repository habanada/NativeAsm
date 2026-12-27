from __future__ import annotations
import hashlib
import json
import re
import subprocess
from collections import Counter
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
SOURCE = ROOT / 'Source/NativeAsm.Disassembler.pas'
CORPUS = ROOT / 'Tools/decoder_oracle_corpus.tsv'
DATA = ROOT / 'Tools/apx_evex_probe_cases.json'
A5 = ROOT / 'Tools/apx_rex2_probe_cases.json'


def gp_name(index, bits):
    root = ('rax', 'rcx', 'rdx', 'rbx', 'rsp', 'rbp', 'rsi', 'rdi')
    short = ('al', 'cl', 'dl', 'bl', 'spl', 'bpl', 'sil', 'dil')
    word = ('ax', 'cx', 'dx', 'bx', 'sp', 'bp', 'si', 'di')
    dword = ('eax', 'ecx', 'edx', 'ebx', 'esp', 'ebp', 'esi', 'edi')
    if index < 8: return {8: short[index], 16: word[index], 32: dword[index], 64: root[index]}[bits]
    return f'r{index}{ {8: "b", 16: "w", 32: "d", 64: ""}[bits]}'


def independent_decode(data):
    p = 0
    while p < len(data) and data[p] in (0x64, 0x65, 0x67): p += 1
    if p + 5 >= len(data) or data[p] != 0x62: raise ValueError('Short or non-APX encoding')
    p0, p1, p2, op, modrm = data[p + 1:p + 6]
    if (p0 & 7) != 4 or (p1 & 3) > 1 or (p2 & 0xe3) or not p2 & 0x10: raise ValueError('Invalid NDD header')
    if p1 & 0x81 == 0x81: raise ValueError('Invalid 16-bit W combination')
    bits = 16 if p1 & 1 else (64 if p1 & 0x80 else 32)
    if op in (0x00, 0x08, 0x10, 0x18, 0x20, 0x28, 0x30, 0x80, 0xf6, 0xfe, 0xc0, 0xd0, 0xd2): bits = 8
    dest = ((~(p1 >> 3)) & 15) | (16 if not p2 & 8 else 0)
    reg = ((modrm >> 3) & 7) | (8 if not p0 & 0x80 else 0) | (16 if not p0 & 0x10 else 0)
    rm = (modrm & 7) | (8 if not p0 & 0x20 else 0) | (16 if p0 & 8 else 0)
    mod = modrm >> 6
    name = ''
    grouped = False
    regfirst = False
    imm = 0
    if (op & 0xf8) <= 0x30 and (op & 7) <= 3:
        name = ('add', 'or', 'adc', 'sbb', 'and', 'sub', 'xor') [op >> 3]
        regfirst = bool(op & 2)
    elif op in (0x80, 0x81, 0x83):
        grouped = True
        name = ('add', 'or', 'adc', 'sbb', 'and', 'sub', 'xor', '')[(modrm >> 3) & 7]
        imm = 2 if op == 0x81 and bits == 16 else 4 if op == 0x81 else 1
    elif op in (0xf6, 0xf7, 0xfe, 0xff):
        grouped = True
        group = (modrm >> 3) & 7
        if op in (0xf6, 0xf7): name = {2: 'not', 3: 'neg'}.get(group, '')
        else: name = {0: 'inc', 1: 'dec'}.get(group, '')
    elif op in (0xc0, 0xc1, 0xd0, 0xd1, 0xd2, 0xd3):
        grouped = True
        name = ('rol', 'ror', '', '', 'shl', 'shr', '', 'sar')[(modrm >> 3) & 7]
        imm = 1 if op in (0xc0, 0xc1) else 0
    elif op == 0xaf:
        name = 'imul'
        regfirst = True
    if not name: raise ValueError('Unsupported APX opcode')
    if (p2 & 4) and name in ('adc', 'sbb', 'not'): raise ValueError('Reserved NF instruction')
    if grouped and reg != (modrm >> 3) & 7: raise ValueError('Extended group code')
    pos = p + 6
    memory = mod != 3
    if memory:
        if (modrm & 7) == 4:
            if pos >= len(data): raise ValueError('SIB missing')
            sib = data[pos]
            pos += 1
            if mod == 0 and (sib & 7) == 5: pos += 4
        elif mod == 0 and (modrm & 7) == 5: pos += 4
        if mod == 1: pos += 1
        elif mod == 2: pos += 4
    pos += imm
    if pos != len(data): raise ValueError(f'Operand length mismatch {pos}/{len(data)}')
    return name, bits, dest, reg, rm, memory, regfirst, bool(p2 & 4), op


def verify():
    source = SOURCE.read_text(encoding='utf-8-sig')
    part = source.split('function TryDecodeOnlyApxEvex(', 1)[1].split('function TryDecodeOnly32Extended(', 1)[0]
    required = (
        'Prefix := DecodePrefixes32(Code, Offset);',
        '((P0 and 7) <> 4)',
        '((P2 and $10) = 0)',
        'NoFlags := (P2 and 4) <> 0;',
        'Ord((P0 and $10) = 0) shl 4',
        'Ord((P0 and 8) <> 0) shl 4',
        'Ord((P1 and 4) = 0) shl 4',
        'if NoFlags and ((Name = \'adc\') or (Name = \'sbb\') or (Name = \'not\')) then Exit;',
        'if (EndPos > Length(Code)) or (EndPos - Offset > 15) then Exit;',
        "RM.Segment := Prefix.Segment;",
        'Info.Encoding.Kind := dekApxEvex;',
        'Info.Encoding.NonDestructive := True;',
        'Info.Encoding.NoFlags := NoFlags;',
        'Info.OperandsComplete := True;',
    )
    for token in required:
        if token not in part: raise ValueError(f'Missing APX EVEX guard: {token}')
    if source.count('if TryDecodeOnlyApxEvex(Code, BaseAddress, Offset, Info) then Exit(True);') != 1:
        raise ValueError('APX EVEX dispatch must be x64 only')
    if source.index('if TryDecodeOnlyApxEvex(Code, BaseAddress, Offset, Info) then Exit(True);') > source.index('if TryDecodeOnlyApxRex2(Code, BaseAddress, Offset, Info) then Exit(True);'):
        raise ValueError('APX EVEX dispatch after REX2')
    if 'dekRex2, dekApxEvex' not in source or 'NonDestructive: Boolean;' not in source or 'NoFlags: Boolean;' not in source:
        raise ValueError('Structured APX metadata absent')
    raw = SOURCE.read_bytes()
    if raw.count(b'\n') != raw.count(b'\r\n'): raise ValueError('Pascal source not CRLF')
    subprocess.run(['python3', str(ROOT / 'Tools/generate_disasm_apx_evex_probe.py'), '--check'], check=True)
    corpus = CORPUS.read_bytes()
    from verify_decoder_oracle import check as verify_oracle
    if verify_oracle()['cases'] != 39753:
        raise ValueError('Canonical Oracle modified')
    tests = json.loads(DATA.read_text(encoding='utf-8'))
    pos, neg = tests['positive'], tests['negative']
    if tests['version'] != 1 or len(pos) != 336 or len(neg) != 297 or len({x['mnemonic'] for x in pos}) != 17:
        raise ValueError('Unexpected APX NDD/NF reference inventory')
    if Counter(x['family'] for x in pos) != {'immediate': 84, 'memory': 61, 'arithmetic': 56, 'shift': 50, 'nf': 40, 'unary': 35, 'multiply': 10}:
        raise ValueError('APX NDD/NF families changed')
    seen = set()
    for entry in pos:
        data = bytes.fromhex(entry['hex'])
        name, bits, dest, reg, rm, memory, regfirst, nf, op = independent_decode(data)
        if entry['mode'] != 64 or entry['size'] != len(data) or entry['mnemonic'] != name or bool(entry['nf']) != nf:
            raise ValueError(f'Incorrect APX NDD/NF form: {entry}')
        args = entry['asm'].replace('{nf} ', '').split(' ', 1)[1].split(', ')
        if args[0] != gp_name(dest, bits): raise ValueError(f'Wrong NDD destination {entry}')
        if op == 0xaf or (op <= 0x33 and (op & 7) <= 3):
            if regfirst:
                if args[1] != gp_name(reg, bits): raise ValueError(f'Wrong ModRM.reg source {entry}')
                if not memory and args[2] != gp_name(rm, bits): raise ValueError(f'Wrong ModRM.rm source {entry}')
            else:
                if not memory and args[1] != gp_name(rm, bits): raise ValueError(f'Wrong ModRM.rm source {entry}')
                if args[2] != gp_name(reg, bits): raise ValueError(f'Wrong ModRM.reg source {entry}')
        elif not memory and args[1] != gp_name(rm, bits): raise ValueError(f'Wrong NDD first source {entry}')
        if memory:
            operand = next((part for part in args[1:] if 'ptr' in part), '')
            if not operand: raise ValueError(f'Missing memory operand {entry}')
            prefix_pos = data.index(0x62)
            p0, p1, modrm = data[prefix_pos + 1], data[prefix_pos + 2], data[prefix_pos + 5]
            if 'rip+64' in operand:
                if data[0] != 0x64 or (modrm & 7) != 5 or (modrm >> 6) != 0:
                    raise ValueError(f'Wrong FS RIP memory {entry}')
            else:
                match = re.search(r'\[(r\d+)\+(r\d+)\*(\d+)\+(\d+)\]', operand)
                if not match or (modrm & 7) != 4: raise ValueError(f'Unknown APX memory shape {entry}')
                sib = data[prefix_pos + 6]
                base = (sib & 7) | (8 if not p0 & 0x20 else 0) | (16 if p0 & 8 else 0)
                index = ((sib >> 3) & 7) | (8 if not p0 & 0x40 else 0) | (16 if not p1 & 4 else 0)
                scale = 1 << (sib >> 6)
                if (f'r{base}', f'r{index}', str(scale)) != match.groups()[:3]:
                    raise ValueError(f'Incorrect APX base/index/scale {entry}')
        if (64, data) in seen: raise ValueError('Duplicate APX NDD encoding')
        seen.add((64, data))
    previous = {(64, bytes.fromhex(c['hex'])) for c in json.loads(A5.read_text())['positive']}
    if previous & seen: raise ValueError('A5/A6 encoding overlap')
    seen_negative = set()
    for entry in neg:
        raw = bytes.fromhex(entry['hex'])
        if entry['mode'] != 64 or raw != bytes.fromhex(pos[entry['parent']]['hex'])[:-1]: raise ValueError('Negative not a strict truncation')
        if (64, raw) in seen or raw in seen_negative: raise ValueError('Truncation collision')
        seen_negative.add(raw)
    cmd = (ROOT / 'Tools/run_a6_apx_evex_probe.cmd').read_text(encoding='ascii')
    if 'set "SCRIPT=%~dp0run_a6_apx_evex_probe.ps1"' not in cmd: raise ValueError('A6 CMD launcher wrong')
    ps = (ROOT / 'Tools/run_a6_apx_evex_probe.ps1').read_text(encoding='utf-8-sig')
    if not all(t in ps for t in ('A6_RESULT.md', '336', '297', '633', "'arithmetic', 'nf', 'memory'")):
        raise ValueError('A6 PowerShell runtime probe incomplete')
    print(f'APX-EVEX NDD/NF: {len(pos)} independently inspected encodings, {len(neg)} truncations, no canonical overlap')


if __name__ == '__main__': verify()
