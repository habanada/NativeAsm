import re
import subprocess
import tempfile
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
SOURCE = ROOT / 'Source/NativeAsm.Disassembler.pas'
UNIT32 = ROOT / 'Tests/DUnitX/NativeAsm.Tests.Disassembler.X86_32_Extended.pas'
UNIT64 = ROOT / 'Tests/DUnitX/NativeAsm.Tests.Disassembler.LegacyModern.pas'
NAMES = [('fldenv', 'd9 20', 'm28byte ptr ', 'm14byte ptr '), ('fnstenv', 'd9 30', 'm28byte ptr ', 'm14byte ptr '), ('frstor', 'dd 20', 'm108byte ptr ', 'm94byte ptr '), ('fnsave', 'dd 30', 'm108byte ptr ', 'm94byte ptr ')]

def expected_cases(mode):
    result = []
    for name, raw, normal, override in NAMES:
        op, reg = bytes.fromhex(raw)
        for p66, size in ((False, normal), (True, override)):
            prefix = '66 ' if p66 else ''
            if mode == 32:
                variants = [('', raw, '[eax]', ''), ('64 ', raw, 'fs:[eax]', 'fs:'), ('67 ', f'{op:02x} {reg + 0x40:02x} 20', '[bx+si+$20]', '[bx+si+0x20]')]
                assembly = ('data16 ' if p66 else '') + name
                for other, enc, text, address in variants:
                    if other == '64 ': instruction = assembly + ' fs:[eax]'
                    elif other == '67 ': instruction = assembly + ' [bx+si+0x20]'
                    else: instruction = assembly + ' [eax]'
                    result.append((other + prefix + enc, name, size + text, instruction))
            else:
                variants = [('', raw, '[rax]', '[rax]'), ('43 ', f'{op:02x} {reg + 0x44:02x} 8c 30', '[r12+r9*4+$30]', '[r12+r9*4+0x30]'), ('67 ', raw, '[eax]', '[eax]')]
                for other, enc, text, address in variants:
                    instruction = ('data16 ' if p66 else '') + ('addr32 ' if other == '67 ' else '') + name + ' ' + address
                    result.append(((other + prefix if other == '67 ' else prefix + other) + enc, name, size + text, instruction))
    return result

def static_check():
    s = SOURCE.read_text(encoding='utf-8-sig')
    text32 = UNIT32.read_text(encoding='utf-8-sig')
    text64 = UNIT64.read_text(encoding='utf-8-sig')
    assert s.count("if Prefix.Has66 then MemSize := 'm14byte ptr ' else MemSize := 'm28byte ptr '") == 2
    assert s.count("if Prefix.Has66 then MemSize := 'm94byte ptr ' else MemSize := 'm108byte ptr '") == 2
    assert "if Prefix66 then Width := 112 else Width := 224" in s
    assert "if Prefix66 then Width := 752 else Width := 864" in s
    for mode, text in ((32,text32),(64,text64)):
        cases = expected_cases(mode)
        assert len(cases) == 24
        for code, mnemonic, operands, assembly in cases:
            if mode == 32:
                assert f"  CheckOperands('{code}', '{operands}');" in text, (mode, code)
            else:
                assert f"  Check('{code}', '{mnemonic}', 'x87');" in text, (mode, code)
                assert f"  CheckOperands('{code}', '{operands}');" in text, (mode, code)
        assert len({code for code, _, _, _ in cases}) == 24
    for code in ('66 d8 c1','66 d9 e8','66 dd d9','66 db 28'):
        assert code in text32 and code in text64
    for path in (SOURCE, UNIT32, UNIT64):
        data = path.read_bytes()
        assert b'\r\n' in data and b'\n' not in data.replace(b'\r\n', b''), path
        assert max(map(len,data.splitlines())) <= 1023, path
    print('x87 environment: 48 architectural operand checks, 4 instructions, 2 modes, both operand-size policies, CRLF verified')

def oracle_check(mode):
    cases = expected_cases(mode)
    with tempfile.TemporaryDirectory() as td:
        directory = Path(td)
        assembly = '.intel_syntax noprefix\n.text\n' + ''.join(f'case_{i}:\n  {c[3]}\n' for i,c in enumerate(cases)) + f'case_{len(cases)}:\n'
        (directory/'all.s').write_text(assembly, encoding='ascii')
        compiler = ['as', '--32' if mode == 32 else '--64', '-o', str(directory/'all.o'), str(directory/'all.s')]
        subprocess.run(compiler, capture_output=True, text=True, check=True)
        subprocess.run(['objcopy','-O','binary','--only-section=.text',str(directory/'all.o'),str(directory/'all.bin')],check=True)
        symbols = subprocess.run(['nm','-n',str(directory/'all.o')],check=True,capture_output=True,text=True).stdout
        positions = {int(i):int(address,16) for address,i in re.findall(r'^([0-9a-f]+)\s+\w\s+case_(\d+)\s*$',symbols,re.M)}
        blob = (directory/'all.bin').read_bytes()
        assert len(positions) == len(cases) + 1
        for i, (code,name,_,assembly) in enumerate(cases):
            actual = blob[positions[i]:positions[i+1]]
            assert actual == bytes.fromhex(code), (mode, code, actual.hex(), assembly)
        print(f'GNU as {mode}: 24/24 encodings independently confirmed')

if __name__ == '__main__':
    import argparse
    parser = argparse.ArgumentParser()
    parser.add_argument('--external',action='store_true')
    args = parser.parse_args()
    static_check()
    if args.external:
        oracle_check(32)
        oracle_check(64)
