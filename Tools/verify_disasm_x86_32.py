import argparse
import json
import re
import subprocess
import tempfile
from collections import Counter
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
GOLDEN = ROOT / 'Tools/disasm_x86_32_golden.json'
NEGATIVE = ROOT / 'Tools/disasm_x86_32_negative.json'
FIXTURE = ROOT / 'Tests/DUnitX/NativeAsm.Tests.Disassembler.X86_32.pas'


def static_checks():
    positive = json.loads(GOLDEN.read_text(encoding='utf-8'))['cases']
    negative = json.loads(NEGATIVE.read_text(encoding='utf-8'))['cases']
    assert len(positive) == 1202 and len(negative) == 447
    assert len(set(c['name'] for c in positive)) == 129
    assert [c['id'] for c in positive] == list(range(len(positive)))
    assert [c['id'] for c in negative] == list(range(len(negative)))
    assert all(1 <= len(bytes.fromhex(c['hex'])) <= 15 for c in positive)
    assert all(1 <= len(bytes.fromhex(c['hex'])) <= 16 for c in negative)
    assert not {c['hex'] for c in positive}.intersection(c['hex'] for c in negative)
    assert Counter(c['reason'] for c in negative)['bound_register'] >= 64
    assert Counter(c['reason'] for c in negative)['lock_shift_forbidden'] == 12
    fixture = FIXTURE.read_text(encoding='utf-8-sig')
    assert re.findall(r"  Check\('([0-9a-f ]+)', '([a-z0-9]+)'\);", fixture) == [(c['hex'], c['name']) for c in positive]
    assert re.findall(r"  CheckInvalid\('([0-9a-f ]+)'\);", fixture) == [c['hex'] for c in negative]
    assert len(re.findall(r'\[Test\] procedure ', fixture)) == 76
    assert fixture.count('TDUnitX.RegisterTestFixture(TDisassemblerX8632Tests)') == 1
    assert 'TNativeAsmDisassembler.DecodeOne(Code, $10000000, 0, Info, dm32)' in fixture
    assert "Assert.AreEqual('inc', A.Mnemonic);" in fixture
    assert "Assert.IsTrue(Pos('[rip', B.OperandText) > 0);" in fixture
    source = (ROOT / 'Source/NativeAsm.Disassembler.pas').read_text(encoding='utf-8-sig')
    assert 'TNativeAsmDisasmMode = (dm32, dm64);' in source
    assert 'Mode: TNativeAsmDisasmMode = dm64' in source
    assert source.count('function TryDecodeOnly32(') == 1
    assert source.count('function Parse32RM(') == 2 and source.count('VsibIndex: Boolean = False): Boolean; forward;') == 1
    assert 'if Mode = dm32 then' in source
    shift_block = source.split('    $C0, $C1, $D0..$D3:', 1)[1].split('    $C2, $CA:', 1)[0]
    assert 'LockAllowed :=' not in shift_block
    assert 'not TryDecodeOnly32(Code, BaseAddress, Offset, Info) and not TryDecodeOnly32System(Code, BaseAddress, Offset, Info) and not TryDecodeDatabase32(Code, BaseAddress, Offset, Info) and not TryDecodeOnly32EvexMissing(Code, BaseAddress, Offset, Info) then SetDataFallback' in source
    assert source.index('TryDecodeOnly32Avx(Code, BaseAddress, Offset, Info)') < source.index('TryDecodeOnly32Extended(Code, BaseAddress, Offset, Info)') < source.index('TryDecodeOnly32Simd(Code, BaseAddress, Offset, Info)') < source.index('not TryDecodeOnly32(Code, BaseAddress, Offset, Info) and not TryDecodeOnly32System(Code, BaseAddress, Offset, Info) and not TryDecodeDatabase32(Code, BaseAddress, Offset, Info) and not TryDecodeOnly32EvexMissing(Code, BaseAddress, Offset, Info) then SetDataFallback')
    assert 'RM.RipRelative := True;' in source
    assert 'Result := TryDecodeOnlyAMXRow(' in source
    assert "Info.Extension := 'AVX512F'" in source
    project = (ROOT / 'Tests/NativeAsmDUnitXTests.dpr').read_text(encoding='utf-8-sig')
    dproj = (ROOT / 'Tests/NativeAsmDUnitXTests.dproj').read_text(encoding='utf-8-sig')
    assert project.count('NativeAsm.Tests.Disassembler.X86_32 in ') == 1
    assert project.count('NativeAsm.Tests.Disassembler.X86_32.pas') == 1
    assert dproj.count('NativeAsm.Tests.Disassembler.X86_32.pas') == 1
    cli = (ROOT / 'Tools/NativeAsmDisasm.dpr').read_text(encoding='utf-8-sig')
    assert "SameText(ParamStr(I), '/32')" in cli
    assert 'DecodeAll(Code, BaseAddress, Mode)' in cli
    for p in (ROOT / 'Source/NativeAsm.Disassembler.pas', ROOT / 'Tests/DUnitX/NativeAsm.Tests.Disassembler.X86_32.pas', ROOT / 'Tests/NativeAsmDUnitXTests.dpr', ROOT / 'Tests/NativeAsmDUnitXTests.dproj', ROOT / 'Tools/NativeAsmDisasm.dpr'):
        data = p.read_bytes()
        assert b'\r\n' in data and data.replace(b'\r\n', b'').find(b'\n') < 0, p
        assert all(len(line) <= 1023 for line in data.splitlines()), p
    print(f'static: {len(positive)} valid, {len(negative)} rejected, {len(set(c["name"] for c in positive))} mnemonics, 76 DUnitX methods')
    return positive


def external_checks(cases):
    with tempfile.TemporaryDirectory() as td:
        folder = Path(td)
        source = '.intel_syntax noprefix\n.code32\n.text\n'
        for i,c in enumerate(cases):
            source += f'case_{i}:\n  {c["asm"]}\n'
        source += f'case_{len(cases)}:\n'
        (folder/'reference.s').write_text(source,encoding='ascii')
        run = subprocess.run(['as','--32','-o',str(folder/'reference.o'),str(folder/'reference.s')],capture_output=True,text=True)
        assert run.returncode == 0, run.stderr
        subprocess.run(['objcopy','-O','binary','-j','.text',str(folder/'reference.o'),str(folder/'reference.bin')],check=True)
        symbols = subprocess.run(['nm','-n',str(folder/'reference.o')],check=True,capture_output=True,text=True).stdout
        positions = {int(i):int(a,16) for a,i in re.findall(r'^([0-9a-f]+)\s+\w\s+case_(\d+)\s*$',symbols,re.M)}
        assert len(positions) == len(cases) + 1
        payload = (folder/'reference.bin').read_bytes()
        listing = subprocess.run(['objdump','-w','-d','-Mintel',str(folder/'reference.o')],check=True,capture_output=True,text=True).stdout
        decoded = {int(a,16): t for a,t in re.findall(r'^\s*([0-9a-f]+):\s+(?:[0-9a-f]{2}\s+)+([a-z0-9]+)\b',listing,re.M)}
        aliases={'pushad':'pusha','popad':'popa','pushfd':'pushf','popfd':'popf','iretd':'iret','wait':'fwait','rep':'rep','repne':'repnz'}
        for i,c in enumerate(cases):
            assert payload[positions[i]:positions[i+1]] == bytes.fromhex(c['hex']), (i,c)
            name = c['name']
            expected = aliases.get(name,name)
            if c['asm'].startswith('lock '): expected = 'lock'
            if c['asm'].startswith('rep '): expected = 'rep'
            if c['asm'].startswith('repne '): expected = 'repnz'
            assert decoded.get(positions[i]) == expected,(i,c['asm'],decoded.get(positions[i]),expected)
        print(f'GNU as --32: {len(cases)}/{len(cases)} bytes; GNU objdump: {len(cases)}/{len(cases)} decoded mnemonics')


def capstone_checks(cases, executable):
    encoded = ''.join(c['hex'] + '\n' for c in cases)
    run = subprocess.run([str(executable)], input=encoded, capture_output=True, text=True, check=True)
    lines = run.stdout.splitlines()
    assert len(lines) == len(cases), (len(lines), len(cases))
    aliases = {'pushad': 'pushal', 'popad': 'popal', 'xlat': 'xlatb'}
    for i, (case, line) in enumerate(zip(cases, lines)):
        fields = line.split('|', 2)
        assert len(fields) == 3, (i, line)
        size, mnemonic, operands = fields
        expected = aliases.get(case['name'], case['name'])
        assembly = case['asm'].lower()
        if assembly.startswith('lock '): expected = 'lock ' + expected
        elif assembly.startswith('repne '): expected = 'repne ' + expected
        elif assembly.startswith('rep '): expected = 'rep ' + expected
        elif assembly.startswith('jmp ') and ':' in assembly: expected = 'ljmp'
        elif assembly.startswith('call ') and ':' in assembly: expected = 'lcall'
        assert (int(size), mnemonic) == (len(bytes.fromhex(case['hex'])), expected), (i, case, line)
    print(f'Capstone: {len(cases)}/{len(cases)} instruction lengths and mnemonics')


def main():
    parser=argparse.ArgumentParser()
    parser.add_argument('--external',action='store_true')
    parser.add_argument('--capstone-exe',type=Path)
    args=parser.parse_args()
    positive=static_checks()
    if args.external: external_checks(positive)
    if args.capstone_exe: capstone_checks(positive, args.capstone_exe)


if __name__=='__main__': main()
