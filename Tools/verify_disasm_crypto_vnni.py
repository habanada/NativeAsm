from __future__ import annotations
import argparse,json,re,subprocess,sys
from pathlib import Path
from collections import Counter
ROOT=Path(__file__).resolve().parent.parent
TOOLS=ROOT/'Tools'
sys.path.insert(0,str(TOOLS))
from verify_decoder_oracle import check as verify_oracle

def verify(external: bool):
    positive={}
    negative={}
    for mode, family in [(32,'x86_32_crypto'),(64,'crypto64')]:
        pos=json.loads((TOOLS/f'disasm_{family}_golden.json').read_text(encoding='utf-8'))['cases']
        neg=json.loads((TOOLS/f'disasm_{family}_negative.json').read_text(encoding='utf-8'))['cases']
        positive[mode]=pos
        negative[mode]=neg
        assert len(pos)==(348 if mode==32 else 396) and len(neg)==31
        assert len({bytes.fromhex(c['hex']) for c in pos})==len(pos)
        assert not ({bytes.fromhex(c['hex']) for c in pos}&{bytes.fromhex(c['hex']) for c in neg})
        assert all(len(bytes.fromhex(c['hex']))<=15 for c in pos)
        assert all(c['extension'] in {'KEYLOCKER','KEYLOCKER-WIDE','AVX-VNNI-INT8','AVX-VNNI-INT16'} for c in pos)
        assert len({c['mnemonic'] for c in pos})==23
    unit=(ROOT/'Tests/DUnitX/NativeAsm.Tests.Disassembler.CryptoVnni.pas').read_text(encoding='utf-8')
    for mode in (32,64):
        found=re.findall(rf"Check\('([0-9a-f ]+)', '([a-z0-9]+)', '([A-Z0-9-]+)', dm{mode}\);",unit)
        assert found==[(c['hex'],c['mnemonic'],c['extension']) for c in positive[mode]]
        invalid=re.findall(rf"CheckInvalid\('([0-9a-f ]+)', dm{mode}\);",unit)
        assert invalid==[c['hex'] for c in negative[mode]]
    assert unit.count('[Test] procedure ')==37
    assert len(re.findall(r"  CheckOperands\('([a-f0-9 ]+)', '([^']+)', dm(?:32|64)\);",unit))==16
    for path in [ROOT/'Tests/NativeAsmDUnitXTests.dpr',ROOT/'Tests/NativeAsmDUnitXTests.dproj']:
        assert 'NativeAsm.Tests.Disassembler.CryptoVnni' in path.read_text(encoding='utf-8-sig')
    source=(ROOT/'Source/NativeAsm.Disassembler.pas').read_text(encoding='utf-8-sig')
    assert source.count('function TryDecodeOnlyKeyLocker(')==1
    assert source.count('function TryDecodeOnlyVnniInteger(')==1
    assert source.count('if TryDecodeOnlyKeyLocker(Code, BaseAddress, Offset, Mode, Info) then Exit(True);')==2
    assert source.count('if TryDecodeOnlyVnniInteger(Code, BaseAddress, Offset, Mode, Info) then Exit(True);')==2
    for name in ('loadiwkey','encodekey128','encodekey256','aesencwide128kl','aesdecwide256kl','vpdpbssd','vpdpwuud','vpdpwsud'):
        assert f"'{name}'" in source
    assert verify_oracle()['cases']==39753
    for file in (ROOT/'Source/NativeAsm.Disassembler.pas',ROOT/'Tests/DUnitX/NativeAsm.Tests.Disassembler.CryptoVnni.pas',ROOT/'Tests/NativeAsmDUnitXTests.dpr',ROOT/'Tests/NativeAsmDUnitXTests.dproj'):
        raw=file.read_bytes()
        assert b'\r\n' in raw and b'\n' not in raw.replace(b'\r\n',b'')
        if file.suffix in ('.pas','.dpr'):assert max(map(len,raw.splitlines()))<1023
    cmd=[sys.executable,str(TOOLS/'generate_disasm_crypto_vnni_fixture.py'),'--check']
    if external:cmd.append('--external')
    subprocess.run(cmd,check=True,capture_output=True,text=True)
    print('Key Locker / VNNI-INT8-INT16:',sum(map(len,positive.values())),'positive',sum(map(len,negative.values())),'negative',37,'DUnitX methods',external)

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--external',action='store_true');a=p.parse_args();verify(a.external)
