from __future__ import annotations

import argparse
import hashlib
import json
import re
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
SOURCE = ROOT / 'Tools/opmask_db.json'
OUTPUT = ROOT / 'Source/NativeAsm.Opmask.Db.Generated.pas'
KINDS = {'k': 'ookMask', 'r32': 'ookGp32', 'r64': 'ookGp64', 'm8': 'ookMemory8', 'm16': 'ookMemory16', 'm32': 'ookMemory32', 'm64': 'ookMemory64', 'imm8': 'ookImm8'}
PREFIXES = {'none': 'mpNone', '66': 'mp66', 'F2': 'mpF2'}
FIELDS = {'mnemonic', 'extension', 'map', 'pp', 'w', 'l', 'opcode', 'operands', 'reg', 'rm', 'vvvv', 'writes_flags'}


WIDTHS = {'b': ('AVX512DQ','66',0,8), 'w': ('AVX512F','none',0,16), 'd': ('AVX512BW','66',1,32), 'q': ('AVX512BW','none',1,64)}
THREE = {'kandn':'42','kand':'41','kor':'45','kxnor':'46','kxor':'47'}
TWO = {'knot':('44',False),'kortest':('98',True),'ktest':('99',True)}


def allowed_forms() -> dict:
    result = {}
    def add(name, ops, extension, prefix, w, opcode, l=0, writes=False, opcode_map='0F'):
        reg, rm, vvvv = (0,1,-1) if ops==['k','k','imm8'] else (0,2,1) if len(ops)==3 else ((1,0,-1) if ops[0].startswith('m') else (0,1,-1))
        result[name,tuple(ops)] = dict(mnemonic=name,extension=extension,map=opcode_map,pp=prefix,w=w,l=l,opcode=opcode,operands=ops,reg=reg,rm=rm,vvvv=vvvv,writes_flags=writes)
    for suffix,(feature,pp,w,bits) in WIDTHS.items():
        for name,opcode in THREE.items():add(name+suffix,['k']*3,feature,pp,w,opcode,l=1)
        for name,(opcode,writes) in TWO.items():add(name+suffix,['k','k'],'AVX512DQ' if name=='ktest' and suffix=='w' else feature,pp,w,opcode,writes=writes)
        add('kadd'+suffix,['k']*3,'AVX512DQ' if suffix in 'bw' else 'AVX512BW',pp,w,'4A',l=1)
        for ops,opcode in ((['k','k'],'90'),(['k','m'+str(bits)],'90'),(['m'+str(bits),'k'],'91'),(['k','r64' if suffix=='q' else 'r32'],'92'),(['r64' if suffix=='q' else 'r32','k'],'93')):
            gp=any(o.startswith('r') for o in ops)
            add('kmov'+suffix,ops,feature,'F2' if gp and suffix in 'dq' else pp,0 if gp and suffix=='d' else w,opcode)
    add('kunpckbw',['k']*3,'AVX512F','66',0,'4B',l=1)
    add('kunpckwd',['k']*3,'AVX512BW','none',0,'4B',l=1)
    add('kunpckdq',['k']*3,'AVX512BW','none',1,'4B',l=1)
    for direction, opcodes in [('l',{'b':'32','w':'32','d':'33','q':'33'}),('r',{'b':'30','w':'30','d':'31','q':'31'})]:
        for suffix,opcode in opcodes.items():
            add('kshift'+direction+suffix,['k','k','imm8'],{'b':'AVX512DQ','w':'AVX512F','d':'AVX512BW','q':'AVX512BW'}[suffix],'66',int(suffix in 'wq'),opcode,opcode_map='0F3A')
    return result


ALLOWED = allowed_forms()


def parse_source(data: bytes) -> list[dict]:
    source = json.loads(data.decode('utf-8'))
    if not isinstance(source,dict) or set(source) != {'version','forms'} or type(source['version']) is not int or source['version'] != 3:
        raise ValueError('Unsupported opmask schema')
    forms = source['forms']
    if not isinstance(forms,list) or not forms or len(forms) > 65535:
        raise ValueError('Invalid opmask form list')
    seen = set()
    for form in forms:
        if not isinstance(form,dict) or set(form) != FIELDS:
            raise ValueError('Invalid opmask form fields')
        name,ops=form['mnemonic'],form['operands']
        if not isinstance(name,str) or not isinstance(ops,list) or any(not isinstance(o,str) for o in ops):
            raise ValueError('Invalid mnemonic/operand types')
        if any(type(form[field]) is not int for field in ('w','l','reg','rm','vvvv')) or type(form['writes_flags']) is not bool:
            raise ValueError('Invalid opmask metadata scalar type')
        key=(name,tuple(ops))
        if key in seen or key not in ALLOWED or form != ALLOWED[key]:
            raise ValueError(f'Unsupported or duplicate opmask form {key}')
        seen.add(key)
    return forms

def generate(data: bytes) -> bytes:
    forms = parse_source(data)
    names = list(dict.fromkeys(f['mnemonic'] for f in forms))
    groups = [[i for i, f in enumerate(forms) if f['mnemonic'] == name] for name in names]
    starts, cursor = [], 0
    for group in groups:
        starts.append(cursor)
        cursor += len(group)
    lines = ['unit NativeAsm.Opmask.Db.Generated;', '', 'interface', '', 'uses',
             '  NativeAsm.InstructionDB,', '  NativeAsm.Evex.Db,', '  NativeAsm.Opmask.Db;', '', 'const',
             f"  COpmaskDbSourceSha256 = '{hashlib.sha256(data).hexdigest()}';",
             f'  COpmaskFormCount = {len(forms)};', f'  COpmaskMnemonicCount = {len(names)};', '']
    def array(name: str, kind: str, values: list[str]) -> None:
        lines.append(f'  {name}: array[0..{len(values)-1}] of {kind} = (')
        lines.extend('    ' + value + (',' if i < len(values)-1 else '') for i, value in enumerate(values))
        lines.extend(['  );', ''])
    array('COpmaskMnemonicNames', 'string', [repr(name) for name in names])
    array('COpmaskMnemonicLookupOrder', 'Word', [str(i) for i in sorted(range(len(names)), key=lambda n: names[n])])
    array('COpmaskMnemonicFormStart', 'Word', list(map(str, starts)))
    array('COpmaskMnemonicFormCount', 'Word', [str(len(group)) for group in groups])
    array('COpmaskMnemonicFormIndices', 'Word', [str(i) for group in groups for i in group])
    array('COpmaskFormSignatures', 'string', [repr(f["mnemonic"] + ' ' + ', '.join(f['operands'])) for f in forms])
    records = []
    for f in forms:
        kinds = [KINDS[op] for op in f['operands']] + ['ookNone'] * (3 - len(f['operands']))
        records.append(f"(MnemonicIndex: {names.index(f['mnemonic'])}; Extension: ee{f['extension']}; OpcodeMap: dbom{3 if f['map']=='0F3A' else 1}; MandatoryPrefix: {PREFIXES[f['pp']]}; W: dbw{f['w']}; VexL: {bool(f['l'])}; Opcode: ${f['opcode']}; OperandCount: {len(f['operands'])}; Operands: ({', '.join(kinds)}); RegOperand: {f['reg']}; RmOperand: {f['rm']}; VvvvOperand: {f['vvvv']}; WritesFlags: {f['writes_flags']})")
    array('COpmaskForms', 'TOpmaskDbForm', records)
    lines.extend(['implementation', '', 'end.', ''])
    return '\r\n'.join(lines).encode('utf-8')


def main() -> None:
    parser = argparse.ArgumentParser(description='Generate the separate VEX-encoded opmask database.')
    parser.add_argument('--check', action='store_true')
    args = parser.parse_args()
    result = generate(SOURCE.read_bytes())
    if args.check:
        if not OUTPUT.exists() or OUTPUT.read_bytes() != result:
            raise SystemExit('Generated opmask database differs')
        print('Opmask generator reproducible')
    else:
        OUTPUT.write_bytes(result)
        print(f'Generated {OUTPUT.name}')


if __name__ == '__main__':
    main()
