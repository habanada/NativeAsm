from pathlib import Path
import re
import subprocess
import tempfile

ROOT = Path(__file__).resolve().parent.parent
FIXTURE = ROOT / 'Tests/DUnitX/NativeAsm.Tests.Disassembler.X86_32.pas'
DECODER = ROOT / 'Source/NativeAsm.Disassembler.pas'
GROUPS = ['add', 'or', 'adc', 'sbb', 'and', 'sub', 'xor', 'cmp']


def cases():
    out = []
    for width in (32, 16):
        prefix = '66 ' if width == 16 else ''
        reg = 'ax' if width == 16 else 'eax'
        for imm in (0, 1, 127, 128, 254, 255):
            signed = imm - 256 if imm >= 128 else imm
            shown = str(signed) if signed < 0 else '$' + format(imm, 'X')
            out.append((f'{prefix}6a {imm:02x}', f'push WORD PTR {signed}' if width == 16 else f'push {signed}', shown))
            out.append((f'{prefix}6b c0 {imm:02x}', f'imul {reg}, {reg}, {signed}', f'{reg}, {reg}, {shown}'))
            for group, op in enumerate(GROUPS):
                out.append((f'{prefix}83 {0xc0 + group * 8:02x} {imm:02x}', f'{op} {reg}, {signed}', f'{reg}, {shown}'))
    assert len(out) == 120
    return out


def check():
    source = DECODER.read_text(encoding='utf-8-sig')
    fixture = FIXTURE.read_text(encoding='utf-8-sig')
    assert 'if (ImmBytes = 1) and (Op in [$6A, $6B, $83]) and (U >= $80) then Right := IntToStr(Integer(U) - $100);' in source
    assertions = re.findall(r"CheckOperands\('([0-9a-f ]+)', '([^']*)'\);", fixture)
    for encoded, asm, operands in cases():
        assert (encoded, operands) in assertions, (encoded, operands)
    with tempfile.TemporaryDirectory() as folder:
        root = Path(folder)
        content = '.intel_syntax noprefix\n.code32\n.text\n'
        for index, (_, asm, _) in enumerate(cases()):
            content += f'case_{index}:\n    {asm}\n'
        content += 'case_120:\n'
        (root / 'cases.s').write_text(content, encoding='ascii')
        cmd = subprocess.run(['as', '--32', '-o', str(root / 'cases.o'), str(root / 'cases.s')], capture_output=True, text=True)
        assert cmd.returncode == 0, cmd.stderr
        subprocess.run(['objcopy', '-O', 'binary', '-j', '.text', str(root / 'cases.o'), str(root / 'cases.bin')], check=True)
        symbols = subprocess.run(['nm', '-n', str(root / 'cases.o')], check=True, capture_output=True, text=True).stdout
        positions = {int(i): int(address, 16) for address, i in re.findall(r'^([0-9a-f]+)\s+\w\s+case_(\d+)\s*$', symbols, re.M)}
        assert len(positions) == 121, len(positions)
        blob = (root / 'cases.bin').read_bytes()
        for index, (encoded, asm, operands) in enumerate(cases()):
            got = blob[positions[index]:positions[index + 1]]
            expected = bytes.fromhex(encoded)
            assert got == expected, (index, asm, got.hex(), expected.hex())
        listing = subprocess.run(['objdump', '-w', '-d', '-Mintel', str(root / 'cases.o')], check=True, capture_output=True, text=True).stdout
        assert listing.count('push') >= 12 and listing.count('imul') >= 12
    print('x86-32 signed imm8: 120/120 DUnitX operands and GNU as bytes; objdump examined')


if __name__ == '__main__':
    check()
