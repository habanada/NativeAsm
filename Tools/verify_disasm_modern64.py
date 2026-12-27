from __future__ import annotations
import argparse
import hashlib
import importlib.util
import json
import re
import subprocess
import tempfile
from collections import Counter
from pathlib import Path

ROOT=Path(__file__).resolve().parent.parent
TOOLS=ROOT/'Tools'
GOLD=TOOLS/'disasm_modern64_golden.json'
NEG=TOOLS/'disasm_modern64_negative.json'
UNIT=ROOT/'Tests/DUnitX/NativeAsm.Tests.Disassembler.Modern64.pas'
GEN=TOOLS/'generate_disasm_modern64_fixture.py'


def verify(external):
    pos=json.loads(GOLD.read_text(encoding='utf-8'))['cases']
    neg=json.loads(NEG.read_text(encoding='utf-8'))['cases']
    assert len(pos)==505 and len(neg)==44
    assert Counter(x['extension'] for x in pos)=={'CMPCCXADD':352,'RAO-INT':88,'LKGS':27,'UINTR':20,'HRESET':16,'MSRLIST':2}
    assert len({bytes.fromhex(c['hex']) for c in pos})==len(pos)
    assert len({bytes.fromhex(c['hex']) for c in neg})==len(neg)
    assert not ({bytes.fromhex(c['hex']) for c in pos}&{bytes.fromhex(c['hex']) for c in neg})
    u=UNIT.read_text(encoding='utf-8-sig')
    found=re.findall(r"Check\('([a-f0-9 ]+)', '([a-z0-9]+)', '([A-Z0-9-]+)'\);",u)
    assert found==[(c['hex'],c['mnemonic'],c['extension']) for c in pos]
    assert re.findall(r"CheckInvalid\('([a-f0-9 ]+)'\);",u)==[c['hex'] for c in neg]
    assert len(re.findall(r'\[Test\] procedure ',u))==26
    assert 'TDisassemblerModern64Tests' in (ROOT/'Tests/NativeAsmDUnitXTests.dpr').read_text(encoding='utf-8-sig') or 'NativeAsm.Tests.Disassembler.Modern64 in' in (ROOT/'Tests/NativeAsmDUnitXTests.dpr').read_text(encoding='utf-8-sig')
    assert 'NativeAsm.Tests.Disassembler.Modern64.pas' in (ROOT/'Tests/NativeAsmDUnitXTests.dproj').read_text(encoding='utf-8-sig')
    decoder=(ROOT/'Source/NativeAsm.Disassembler.pas').read_text(encoding='utf-8-sig')
    assert decoder.count('function TryDecodeOnlyModern64(')==1
    assert 'if TryDecodeOnlyModern64(Code, BaseAddress, Offset, Info) then Exit(True);' in decoder
    assert decoder.index('if TryDecodeOnlyModern64(Code, BaseAddress, Offset, Info) then Exit(True);') < decoder.index('  Best := Default(TDecodeCandidate);', decoder.index('class function TNativeAsmDisassembler.DecodeOne('))
    for name in ('uiret','testui','clui','stui','senduipi','hreset','rdmsrlist','wrmsrlist','lkgs','aadd','aand','aor','axor','cmpgxadd','cmpnpxadd'):
        assert f"'{name}'" in decoder
    prior=(TOOLS/'decoder_oracle_modern64_migration.json').read_text(encoding='utf-8')
    assert 'f30fc7f0' in prior and 'f0f30fc7f0' in prior
    for file in [UNIT,ROOT/'Source/NativeAsm.Disassembler.pas',ROOT/'Tests/NativeAsmDUnitXTests.dpr',ROOT/'Tests/NativeAsmDUnitXTests.dproj']:
        raw=file.read_bytes()
        assert b'\r\n' in raw and raw.replace(b'\r\n',b'').find(b'\n')<0
        if file.suffix=='.pas':assert max(map(len,raw.splitlines()))<1023
    subprocess.run(['python',str(GEN),'--check']+(['--external'] if external else []),check=True,capture_output=True,text=True)
    if external:
        with tempfile.TemporaryDirectory() as d:
            p=Path(d)
            txt='.intel_syntax noprefix\n.text\n'+''.join(f'case_{i}:\n  {c["asm"]}\n' for i,c in enumerate(pos))+f'case_{len(pos)}:\n'
            (p/'verify.s').write_text(txt)
            subprocess.run(['as','--64','-o',str(p/'verify.o'),str(p/'verify.s')],check=True,capture_output=True)
            nm=subprocess.check_output(['nm','-n',str(p/'verify.o')],text=True)
            offsets={int(i):int(addr,16) for addr,i in re.findall(r'^([0-9a-f]+)\s+\w\s+case_(\d+)\s*$',nm,re.M)}
            obj=subprocess.check_output(['objdump','-d','-Mintel','-w',str(p/'verify.o')],text=True)
            instructions={int(posn,16):(bytes.fromhex(blob),mn.lower()) for posn,blob,mn in re.findall(r'^\s*([0-9a-f]+):\s+((?:[0-9a-f]{2}\s+)+)\s+([a-z][a-z0-9]*)\b',obj,re.M)}
            for i,c in enumerate(pos):
                address=offsets[i]
                observed=instructions.get(address)
                assert observed is not None,(i,c)
                assert observed[0]==bytes.fromhex(c['hex']),(i,c,observed)
                assert observed[1]==c['mnemonic'],(i,c,observed)
    print('modern64 verifier:',len(pos),'golden',len(neg),'negative',26,'methods; independent assembler/objdump:',external)

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--external',action='store_true');args=p.parse_args();verify(args.external)
