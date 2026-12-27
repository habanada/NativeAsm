from __future__ import annotations

import argparse
import hashlib
import json
import re
import subprocess
import tempfile
from collections import Counter
from pathlib import Path

DEFAULT_CORPUS = Path(__file__).resolve().parent / 'decoder_oracle_corpus.tsv'
PATTERN = re.compile(r'^\s*([0-9a-f]+):\s*((?:[0-9a-f]{2}\s+)+)\s+(\S.*)$')
PREFIXES = {'lock', 'rep', 'repe', 'repz', 'repne', 'repnz'}
INVALID = {'(bad)', '.byte', '.short', '.long', 'rex', 'rex.w', 'rex.r', 'rex.x', 'rex.b', 'data16', 'addr16', 'addr32'}


def read_corpus(path: Path) -> list[dict]:
    result = []
    for line_number, line in enumerate(path.read_text(encoding='utf-8-sig').splitlines(), 1):
        if not line or line.startswith('#'):
            continue
        fields = line.split('|')
        if len(fields) != 8 or fields[0] not in ('32', '64') or fields[1] not in ('p', 'n'):
            raise ValueError(f'Invalid corpus at line {line_number}')
        mode, kind, family, hexdump, expected, cap_length, cap_mnemonic, cap_operand = fields
        blob = bytes.fromhex(hexdump)
        if not 1 <= len(blob) <= 64 or int(cap_length) < 0 or int(cap_length) > len(blob):
            raise ValueError(f'Invalid length at line {line_number}')
        if expected == '-' and kind == 'p':
            raise ValueError(f'Missing positive mnemonic at line {line_number}')
        result.append({'mode':mode,'kind':kind,'family':family,'hex':blob.hex(),'expected':expected,'blob':blob,'cap_length':int(cap_length),'cap_mnemonic':cap_mnemonic,'cap_operand':cap_operand})
    return result


def extract_mnemonic(assembly: str) -> str:
    tokens = assembly.lower().split()
    while tokens and tokens[0] in ('{vex}', '{evex}', '{rex2}'):
        tokens.pop(0)
    return tokens[0] if tokens else ''


def is_alias(expected: str, observed: str, hexdump: str, asm: str) -> bool:
    e, o = expected.lower(), observed.lower()
    words = asm.lower().split()
    if o in PREFIXES:
        prefixed = words[1] if len(words) > 1 else ''
        if prefixed == e:
            return True
        string_forms = {'f3a4':('movsb','rep','movs'), 'f3a5':('movsd','rep','movs'), 'f2ae':('scasb','repnz','scas'), 'f2a7':('cmpsd','repnz','cmps'), 'f36c':('insb','rep','ins'), 'f36e':('outsb','rep','outs')}
        if string_forms.get(hexdump) == (e, o, prefixed):
            return True
    simple = {'pushad':'pusha', 'popad':'popa', 'pushfd':'pushf', 'popfd':'popf', 'iretd':'iret', 'wait':'fwait'}
    if simple.get(e) == o:
        return True
    if e in ('sgdt', 'sidt', 'lgdt', 'lidt') and o in (e+'w', e+'d'):
        return True
    if e.startswith('cmp') and e in ('cmpps', 'cmppd', 'cmpss', 'cmpsd') and o == 'cmpeq'+e[3:] and hexdump.endswith('00'):
        return True
    if e in ('vcmpph', 'vcmpsh') and o.startswith('vcmp') and o.endswith(e[-2:]) and len(hexdump) >= 2:
        pred = int(hexdump[-2:],16) & 31
        mapping = {1:'lt', 5:'nlt', 8:'eq_uq'}
        return o == 'vcmp'+mapping.get(pred, '!')+e[-2:]
    if e in ('pclmulqdq', 'vpclmulqdq'):
        aliases = {'00':e.replace('pclmulqdq','pclmullqlqdq'), '11':e.replace('pclmulqdq','pclmulhqhqdq')}
        return o == aliases.get(hexdump[-2:], '!')
    return False


def scan_mode(items: list[dict], mode: str, objdump: str) -> list[dict]:
    pad = bytes([0xcc]) * 16
    raw = bytearray()
    starts = {}
    for item in items:
        if item['mode'] != mode:
            continue
        starts[len(raw)] = item
        raw.extend(item['blob'])
        raw.extend(pad)
    with tempfile.TemporaryDirectory(prefix='nativeasm_gnu_') as tmp:
        filename = Path(tmp) / 'instructions.bin'
        filename.write_bytes(raw)
        command = [objdump, '-D', '-b', 'binary', '-m', 'i386' if mode == '32' else 'i386:x86-64', '-M', 'intel', '--insn-width=16', str(filename)]
        process = subprocess.run(command, capture_output=True, text=True, timeout=90, check=True)
    decoded = {}
    for line in process.stdout.splitlines():
        match = PATTERN.match(line)
        if not match:
            continue
        at = int(match.group(1), 16)
        if at not in starts:
            continue
        encoded = bytes.fromhex(match.group(2))
        length = len(encoded)
        if encoded != (starts[at]['blob'] + pad)[:length]:
            raise ValueError(f'GNU byte mismatch at {at:x}')
        asm = match.group(3).strip().replace('\t', ' ')
        decoded[at] = (length, extract_mnemonic(asm), asm)
    rows = []
    for at, item in starts.items():
        length, mnemonic, asm = decoded.get(at,(0, '', ''))
        case_len = len(item['blob'])
        valid = bool(mnemonic) and mnemonic not in INVALID and not mnemonic.startswith('rex.')
        if not valid:
            category = 'GNU_UNRECOGNIZED'
        elif item['kind'] == 'n' and ('{bad}' in asm or '(bad)' in asm or '{rn-bad}' in asm):
            category = 'NEGATIVE_GNU_BAD_ANNOTATION'
        elif length != case_len:
            category = 'GNU_PARTIAL'
        elif item['kind'] == 'n':
            category = 'NEGATIVE_GNU_FULL_UNVERIFIED'
        elif mnemonic == item['expected']:
            category = 'POSITIVE_EXACT'
        elif is_alias(item['expected'],mnemonic,item['hex'],asm):
            category = 'POSITIVE_ALIAS'
        else:
            category = 'POSITIVE_DIFFERENT'
        rows.append({**item,'gnu_length':length,'gnu_mnemonic':mnemonic,'gnu_asm':asm,'category':category})
    return rows


def selftest() -> None:
    aliases = [('add','lock','f00108','lock add DWORD PTR [eax],ecx'),('sgdt','sgdtd','0f0100','sgdtd [eax]'),('cmpps','cmpeqps','0fc2c100','cmpeqps xmm0,xmm1'),('vcmpph','vcmpltph','62f36c08c2cb01','vcmpltph k1,xmm2,xmm3'),('vpclmulqdq','vpclmulhqhqdq','c4e36944cb11','vpclmulhqhqdq xmm1,xmm2,xmm3')]
    for expected, observed, hexdump, asm in aliases:
        if not is_alias(expected, observed, hexdump, asm):
            raise AssertionError(f'Missed alias: {expected}/{observed}')
    for expected, observed, hexdump, asm in [('cmpps','cmpeqps','0fc2c101','cmpeqps xmm0,xmm1'),('vcmpph','vcmpltph','62f36c08c2cb02','vcmpltph k1,xmm2,xmm3'),('add','sub','01d8','sub eax,ebx'),('sgdt','lgdt','0f0100','lgdt [eax]')]:
        if is_alias(expected,observed,hexdump,asm):
            raise AssertionError(f'Unsafe alias: {expected}/{observed}')
    print('GNU mnemonic alias self-test: 9 passed')


def run(args: argparse.Namespace) -> dict:
    selftest()
    corpus = Path(args.corpus)
    cases = read_corpus(corpus)
    expected = Counter((case['mode'],case['kind']) for case in cases)
    if expected != Counter({('32','p'):12278,('32','n'):5937,('64','p'):5438,('64','n'):13296}):
        raise ValueError(f'Unexpected corpus counts: {expected}')
    raw = scan_mode(cases,'32',args.objdump)+scan_mode(cases,'64',args.objdump)
    totals = Counter(x['category'] for x in raw)
    families = {}
    for family in sorted(set((x['mode'],x['family']) for x in raw)):
        subset = [x for x in raw if (x['mode'],x['family']) == family]
        families[family[0]+' '+family[1]] = dict(sorted(Counter(x['category'] for x in subset).items()))
    failed = [x for x in raw if x['kind']=='p' and x['category'] not in ('POSITIVE_EXACT','POSITIVE_ALIAS')]
    cap_positive = sum(x['cap_length']>0 for x in raw if x['kind']=='p')
    cap_negative = sum(x['cap_length']>0 for x in raw if x['kind']=='n')
    gnu_negative_cap_positive = sum(x['cap_length']>0 for x in raw if x['category']=='NEGATIVE_GNU_FULL_UNVERIFIED')
    if args.output:
        path = Path(args.output)
        with path.open('w',encoding='utf-8',newline='\n') as dest:
            dest.write('mode\tkind\tfamily\thex\texpected\tgnu_length\tgnu_mnemonic\tgnu_asm\tcapstone_length\tcapstone_mnemonic\tcategory\n')
            for x in raw:
                fields=[x['mode'],x['kind'],x['family'],x['hex'],x['expected'],str(x['gnu_length']),x['gnu_mnemonic'],x['gnu_asm'],str(x['cap_length']),x['cap_mnemonic'],x['category']]
                dest.write('\t'.join(fields)+'\n')
    result={'corpus_sha256':hashlib.sha256(corpus.read_bytes()).hexdigest(),'case_count':len(raw),'reference':'GNU objdump, x86-32 and x86-64, Intel syntax, 16-byte padding','gnu_version':subprocess.run([args.objdump,'--version'],capture_output=True,text=True,check=True).stdout.splitlines()[0],'categories':dict(sorted(totals.items())),'capstone_positive_overlap':cap_positive,'capstone_negative_recognized':cap_negative,'gnu_full_negative_capstone_recognized':gnu_negative_cap_positive,'positive_unresolved_examples':[{'mode':x['mode'],'family':x['family'],'hex':x['hex'],'expected':x['expected'],'gnu':x['gnu_asm']} for x in failed[:50]],'families':families}
    if args.json:
        Path(args.json).write_text(json.dumps(result,indent=2,ensure_ascii=False)+'\n',encoding='utf-8')
    print(result['gnu_version'])
    print('Positive cases:',expected[('32','p')]+expected[('64','p')])
    print('Negative cases:',expected[('32','n')]+expected[('64','n')])
    print('GNU results:',', '.join(f'{k}={v}' for k,v in sorted(totals.items())))
    print('Capstone positive overlap:',cap_positive)
    print('Unverified full-length GNU negative forms also recognized by Capstone:',gnu_negative_cap_positive)
    print('Positive mismatches:',len(failed))
    return result


def main() -> None:
    p=argparse.ArgumentParser()
    p.add_argument('--corpus',default=str(DEFAULT_CORPUS))
    p.add_argument('--objdump',default='objdump')
    p.add_argument('--output',default='')
    p.add_argument('--json',default='')
    a=p.parse_args()
    result=run(a)
    if result['positive_unresolved_examples']:
        raise SystemExit(2)


if __name__=='__main__':
    main()
