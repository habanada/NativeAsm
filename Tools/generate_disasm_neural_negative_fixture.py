from __future__ import annotations
import argparse,json,re
from pathlib import Path
ROOT=Path(__file__).resolve().parent.parent
DATA=ROOT/'Tools/disasm_neural_negative.json'
UNIT=ROOT/'Tests/DUnitX/NativeAsm.Tests.Disassembler.Neural.pas'

def generate(source: str, cases: list[dict]) -> str:
    pattern=r'(procedure TDisassemblerNeuralTests\.NegativeGroup(\d+);\r?\nbegin\r?\n)(.*?)(\r?\nend;)'
    blocks=list(re.finditer(pattern,source,re.S))
    assert len(blocks)==28 and [int(x.group(2)) for x in blocks]==list(range(1,29))
    assert len(cases)==1368 and len({c['hex'] for c in cases})==len(cases)
    out=source
    for match in reversed(blocks):
        idx=int(match.group(2))-1
        body='\r\n'.join("  CheckInvalid('"+c['hex']+"');" for c in cases[idx*50:(idx+1)*50])
        out=out[:match.start()]+match.group(1)+body+match.group(4)+out[match.end():]
    return out

def main():
    parser=argparse.ArgumentParser();parser.add_argument('--check',action='store_true');args=parser.parse_args()
    cases=json.loads(DATA.read_text(encoding='utf-8'))['cases']
    raw=UNIT.read_bytes()
    assert b'\r\n' in raw and b'\n' not in raw.replace(b'\r\n',b'')
    original=raw.decode('utf-8-sig')
    actual=generate(original,cases).encode('utf-8')
    if args.check:assert raw==actual
    else:UNIT.write_bytes(actual)
    print('Neural negative fixture:',len(cases),'remaining invalid cases, 28 existing methods')
if __name__=='__main__':main()
