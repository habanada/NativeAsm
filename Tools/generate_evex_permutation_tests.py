from __future__ import annotations

import argparse
import json
import tempfile
from pathlib import Path

from encoding_reference import assemble, require, statement
from generate_evex_integer_family_tests import positive_cases as base_cases, negatives as base_negatives, pascal_op
import generate_evex_db

ROOT = Path(__file__).resolve().parents[1]
FIRST_FORM, FIRST_MNEMONIC, FIRST_GOLDEN = 867, 107, 18912
SPECS = (
    ('vpermi2d', '76', 0, '0F38', '66', 128), ('vpermi2q', '76', 1, '0F38', '66', 128),
    ('vpermi2ps', '77', 0, '0F38', '66', 128), ('vpermi2pd', '77', 1, '0F38', '66', 128),
    ('vpermt2d', '7E', 0, '0F38', '66', 128), ('vpermt2q', '7E', 1, '0F38', '66', 128),
    ('vpermt2ps', '7F', 0, '0F38', '66', 128), ('vpermt2pd', '7F', 1, '0F38', '66', 128),
    ('vpermd', '36', 0, '0F38', '66', 256), ('vpermq', '36', 1, '0F38', '66', 256),
    ('vpermps', '16', 0, '0F38', '66', 256), ('vpermpd', '16', 1, '0F38', '66', 256),
    ('vpermilps', '0C', 0, '0F38', '66', 128), ('vpermilpd', '0D', 1, '0F38', '66', 128),
    ('vunpcklps', '14', 0, '0F', 'none', 128), ('vunpcklpd', '14', 1, '0F', '66', 128),
    ('vunpckhps', '15', 0, '0F', 'none', 128), ('vunpckhpd', '15', 1, '0F', '66', 128),
    ('vpunpckldq', '62', 0, '0F', '66', 128), ('vpunpcklqdq', '6C', 1, '0F', '66', 128),
    ('vpunpckhdq', '6A', 0, '0F', '66', 128), ('vpunpckhqdq', '6D', 1, '0F', '66', 128))
NAMES = tuple(s[0] for s in SPECS)
GROUPS = ('PermutationAllForms', 'PermutationRegisterBanks', 'PermutationMasks', 'PermutationTupleBoundaries', 'PermutationAddresses', 'PermutationAliases')
PATTERNS = 8


def size(name: str) -> int:
    return 4 << SPECS[NAMES.index(name)][2]


def first_forms() -> list[int]:
    result, index = [], FIRST_FORM
    for spec in SPECS:
        result.append(index)
        index += 9 if spec[5] == 128 else 6
    return result


def descriptors() -> list[dict]:
    return [dict(mnemonic=n, extension='AVX512F', opcode=o, map=m, pp=p, w=w, layout='rvm', broadcast_bits=32 << w, embedded_rounding=False, tuple='full', sae=False) for n,o,w,m,p,_ in SPECS]


def reviewed() -> list[dict]:
    instructions, groups = generate_evex_db.parse_source(generate_evex_db.SOURCE.read_bytes())
    selected = instructions[FIRST_MNEMONIC:FIRST_MNEMONIC+len(NAMES)]
    compared = [{key: value for key, value in item.items() if key != 'variants'} for item in selected]
    require(compared == descriptors(), 'Unreviewed permutation descriptor or mnemonic ID')
    for spec in SPECS:
        require([g['vector_bits'] for g in groups if g['mnemonic'] == spec[0] and 'variant' not in g] == [b for b in (128,256,512) if b >= spec[5]], 'Permutation width inventory differs')
    return selected


def positive_cases() -> dict:
    starts = first_forms()
    output = {}
    for group, rows in base_cases(NAMES, 0, size).items():
        values = []
        for asm, old in rows:
            n, local = divmod(old, 9)
            skip = 3 if SPECS[n][5] == 256 else 0
            if local >= skip:
                values.append((asm, starts[n]+local-skip))
        output[group.replace('Family','Permutation')] = values
    return output


def negatives() -> dict:
    result = base_negatives(NAMES, size)
    immediate_names = ('vpermq', 'vpermpd', 'vpermilps', 'vpermilpd')
    result['cases'] = [c for c in result['cases'] if not (c['name'].endswith('_immediate_source') and c['name'].split('_')[0] in immediate_names)]
    for name in NAMES[8:12]:
        for suffix, operand in [('reg', 'xmm3'), ('mem', 'xmmword ptr [rax]'), ('bcst', ('dword ptr [rax]{1to4}' if size(name)==4 else 'qword ptr [rax]{1to2}'))]:
            result['cases'].append(dict(name=name+'_no_xmm_'+suffix, asm=f'{{evex}} {name} xmm1{{k1}}, xmm2, {operand}'))
    return result


def inputs(n: int, pattern: int) -> tuple[list[int], list[int], list[int]]:
    element = size(NAMES[n])
    mask = (1 << (element*8))-1
    special = (0, 1, 0x80000000, 0x7F800001, 0x7FC12345, 0xFFFFFFFF, 0x7F800000, 0xFF800000) if element == 4 else (0, 1, 0x8000000000000000, 0x7FF0000000000001, 0x7FF8123456789ABC, mask, 0x7FF0000000000000, 0xFFF0000000000000)
    def table(which):
        return [special[(i+which*3)%8] if pattern == 7 else (0x10203040*(which+1)+i*0x01010101+pattern*0x10001) & mask for i in range(64//element)]
    d,l,r = table(0),table(1),table(2)
    index = []
    for lane in range(64//element):
        if pattern == 0: value = lane
        elif pattern == 1: value = 31-lane
        elif pattern == 2: value = lane+16
        elif pattern == 3: value = 2*lane+1
        elif pattern == 4: value = lane | (mask & ~31)
        elif pattern == 5: value = (0,1,2,3,7,8,15,16)[lane%8]
        elif pattern == 6: value = (1 << (element*8-1)) | (31-lane)
        else: value = 3*lane+5
        index.append(value & mask)
    if n < 4: d = index
    elif n < 12: l = index
    elif n < 14: r = index
    return d,l,r


def expected(n: int, width: int, pattern: int, broadcast: bool) -> bytes:
    element = size(NAMES[n]); count = width//element; lane_count = 16//element
    d,l,r = inputs(n,pattern)
    if broadcast: r = [r[0]]*len(r)
    result = []
    for lane in range(count):
        if n < 8:
            table0, indices = (l,d) if n < 4 else (d,l)
            table = table0[:count]+r[:count]
            value = table[indices[lane] & (2*count-1)]
        elif n < 12: value = r[l[lane] & (count-1)]
        elif n < 14:
            slot = (r[lane] & 3) if element == 4 else ((r[lane] >> 1) & 1)
            value = l[(lane//lane_count)*lane_count+slot]
        else:
            high = n in (16,17,20,21)
            slot = (lane//lane_count)*lane_count+(lane%lane_count)//2+(lane_count//2 if high else 0)
            value = (l if lane%2 == 0 else r)[slot]
        result.append(value)
    return b''.join(v.to_bytes(element,'little') for v in result)+bytes(64-width)


def outputs(folder: Path) -> dict[Path, bytes]:
    data=reviewed(); groups=positive_cases()
    statements=[asm for rows in groups.values() for asm,_ in rows]
    codes=iter(assemble(statements,folder,'permutations'))
    metadata=[f'  Names: array[0..21] of string = ({", ".join(repr(n) for n in NAMES)});',
              f'  ElementBits: array[0..21] of Integer = ({", ".join(str(size(n)*8) for n in NAMES)});',
              f'  FirstForms: array[0..21] of Integer = ({", ".join(map(str,first_forms()))});',
              f'  MinWidths: array[0..21] of Integer = ({", ".join(str(int(s[5]==256)) for s in SPECS)});',
              f'  Opcodes: array[0..21] of Byte = ({", ".join("$"+s[1] for s in SPECS)});',
              f'  OpcodeMaps: array[0..21] of TDbOpcodeMapEx = ({", ".join(generate_evex_db.MAPS[s[3]] for s in SPECS)});',
              f'  Prefixes: array[0..21] of TMandatoryPrefix = ({", ".join(generate_evex_db.PREFIXES[s[4]] for s in SPECS)});']
    golden=[]
    for group, rows in groups.items():
        golden.append(f'procedure TEvexPermutationTests.{group};')
        for i,(asm,index) in enumerate(rows):
            if i%128==0: golden.extend([f'  procedure Part{i//128};','  begin'])
            _,name,ops,o=statement(asm)
            value=next(codes)
            golden.append(f"    CheckBytes([{', '.join(f'${b:02X}' for b in value)}], Encode({index}, '{name}', [{', '.join(pascal_op(op) for op in ops)}], O({o['mask']}, {o['zero']}, {o['broadcast']})));")
            if i%128==127 or i==len(rows)-1: golden.extend(['  end;',''])
        golden.extend(['begin',*(f'  Part{i};' for i in range((len(rows)+127)//128)),'end;',''])
    oracle=['procedure TEvexRuntimeTests.PermutationOracleContract;',
            '  procedure Check(N, Width, Pattern: Integer; Broadcast: Boolean; const Bytes: array of Byte);',
            '  var D, L, R, Actual: TEvexRuntimeVector;', '  begin',
            '    InitializePermutationInputs(N, Pattern, D, L, R);',
            '    Actual := PermutationExpected(N, Width, Broadcast, D, L, R);',
            "    CheckBytes(Bytes, Actual.Bytes, 'Permutation scalar oracle');", '  end;','begin']
    for n,spec in enumerate(SPECS):
        for width in (16,32,64):
            if width*8<spec[5]: continue
            for pattern in (0,4,7):
                for bcst in (False,True):
                    oracle.append(f"  Check({n}, {width}, {pattern}, {bcst}, [{', '.join(f'${b:02X}' for b in expected(n,width,pattern,bcst))}]);")
    oracle.extend(['end;',''])
    reference='.intel_syntax noprefix\n.text\n'+''.join(f'evex_{i+FIRST_GOLDEN}:\n  {s}\n' for i,s in enumerate(statements))
    def pascal(lines): return ('\r\n'.join(lines).rstrip('\r\n')+'\r\n').encode('utf-8')
    return {ROOT/'Tests/DUnitX/NativeAsm.Tests.EvexPermutation.Data.inc':pascal(metadata),
            ROOT/'Tests/DUnitX/NativeAsm.Tests.EvexPermutation.Golden.inc':pascal(golden),
            ROOT/'Tests/DUnitX/NativeAsm.Tests.EvexPermutation.Oracle.inc':pascal(oracle),
            ROOT/'Tests/References/evex_permutation_reference.s':reference.encode('ascii'),
            ROOT/'Tests/References/evex_permutation_invalid.json':(json.dumps(negatives(),indent=2)+'\n').encode()}


def main() -> int:
    parser=argparse.ArgumentParser(); parser.add_argument('--check',action='store_true'); args=parser.parse_args()
    with tempfile.TemporaryDirectory(prefix='nativeasm-permutation-') as temp:
        for path,data in outputs(Path(temp)).items():
            if args.check: require(path.read_bytes()==data,'Stale permutation test artifact: '+str(path))
            else: path.write_bytes(data)
    print(f'Permutation family tests: {len(NAMES)} mnemonics, {sum(map(len,positive_cases().values()))} positive references, {len(negatives()["cases"])} external negatives; '+('reproducible' if args.check else 'generated'))
    return 0


if __name__=='__main__':
    raise SystemExit(main())
