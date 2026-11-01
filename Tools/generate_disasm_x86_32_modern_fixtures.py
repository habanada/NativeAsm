import argparse
import json
import re
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
FAMILIES = [
    ('legacy', 'NativeAsm.Tests.Disassembler.X86_32_Modern_Legacy', 'TDisassemblerX8632ModernLegacyTests'),
    ('vex', 'NativeAsm.Tests.Disassembler.X86_32_Modern_Vex', 'TDisassemblerX8632ModernVexTests'),
]


def generate(suffix, unit, cls):
    ref = ROOT / f'Tools/disasm_x86_32_modern_{suffix}_golden.json' if suffix == 'vex' else ROOT / 'Tools/disasm_x86_32_modern_golden.json'
    cases = json.loads(ref.read_text(encoding='utf-8'))['cases']
    known = {c['hex'] for c in cases}
    negative = []
    seen = set()

    def add(raw, reason):
        val = ' '.join(raw.lower().split())
        if val not in known and val not in seen:
            seen.add(val)
            negative.append({'id': len(negative), 'hex': val, 'reason': reason})

    for c in cases[::5]: add('f0 ' + c['hex'], 'invalid_lock')
    for c in cases[::7]: add(' '.join(c['hex'].split()[:-1]), 'truncation')
    for c in cases[::11]: add(' '.join(['67'] * 15 + c['hex'].split()), 'overlong')
    for c in cases[::17]:
        raw = bytearray.fromhex(c['hex'])
        prefix = next((i for i,b in enumerate(raw) if b in (0xc4,0xc5)), -1)
        if suffix == 'vex' and prefix >= 0:
            raw[prefix+1] &= 0xdf
            add(raw.hex(' '), 'invalid_extended_register')
    for c in cases[::19]:
        raw = bytearray.fromhex(c['hex'])
        if suffix == 'vex':
            prefix = next((i for i,b in enumerate(raw) if b in (0xc4,0xc5)), -1)
            if prefix >= 0:
                raw[prefix+2] = (raw[prefix+2] & 0xfc) | 0
                if c['extension'] in ('FMA3', 'F16C'):
                    add(raw.hex(' '), 'incorrect_mandatory_prefix')
        else:
            if raw[:1] == b'\x66': add('f2 ' + c['hex'], 'conflicting_mandatory_prefix')
            elif raw[:1] in (b'\xf2', b'\xf3'): add('66 ' + c['hex'], 'conflicting_mandatory_prefix')
    if suffix == 'vex':
        for c in cases[::23]:
            raw = bytearray.fromhex(c['hex'])
            i = next((i for i,b in enumerate(raw) if b == 0xc4), -1)
            if i >= 0:
                raw[i+1] = (raw[i+1] & 0xe0) | 0
                add(raw.hex(' '), 'invalid_vex_map')
    if suffix == 'vex':
        for c in cases:
            if c['extension'] == 'FMA3' and c['name'].endswith(('ss','sd')) and c['id'] % 11 == 0:
                raw=bytearray.fromhex(c['hex']);i=next((i for i,b in enumerate(raw) if b == 0xc4),-1)
                if i >= 0:
                    raw[i+2] |= 4
                    add(raw.hex(' '),'scalar_l1')
            if c['extension'] == 'F16C' and c['id'] % 3 == 0:
                raw=bytearray.fromhex(c['hex']);i=next((i for i,b in enumerate(raw) if b == 0xc4),-1)
                if i >= 0:
                    raw[i+2] = (raw[i+2] & 0x87) | (14 << 3)
                    add(raw.hex(' '),'reserved_vvvv')
            if c['extension'] in ('BMI1','BMI2') and c['id'] % 5 == 0:
                raw=bytearray.fromhex(c['hex']);i=next((i for i,b in enumerate(raw) if b == 0xc4),-1)
                if i >= 0:
                    raw[i+2] |= 0x80
                    add(raw.hex(' '),'invalid_w')
    else:
        add('f2 0f f0 c1','lddqu_register_forbidden')
        add('66 0f c5 01 07','pextrw_register_only')
    negfile = ROOT / (f'Tools/disasm_x86_32_modern_{suffix}_negative.json' if suffix == 'vex' else 'Tools/disasm_x86_32_modern_negative.json')
    negbody = (json.dumps({'version':1, 'mode':'x86-32','family':suffix,'cases':negative},indent=2)+'\n').encode('utf-8')
    out = []
    def emit(line=''): out.append(line)
    emit('unit '+unit+';'); emit(); emit('interface'); emit(); emit('uses'); emit('  System.SysUtils,'); emit('  DUnitX.TestFramework,'); emit('  NativeAsm.Disassembler;'); emit(); emit('type'); emit('  [TestFixture]'); emit('  '+cls+' = class'); emit('  private'); emit('    procedure Check(const Hex, Mnemonic, Extension: string);'); emit('    procedure CheckInvalid(const Hex: string);'); emit('    procedure CheckOperands(const Hex, Operands: string);'); emit('  public')
    groups = [cases[i:i+24] for i in range(0,len(cases),24)]
    ngroups = [negative[i:i+24] for i in range(0,len(negative),24)]
    for i in range(len(groups)): emit(f'    [Test] procedure ValidGroup{i+1};')
    for i in range(len(ngroups)): emit(f'    [Test] procedure InvalidGroup{i+1};')
    for name in ('OperandFormatting','ModeIsolation','TruncationAndFallback'): emit(f'    [Test] procedure {name};')
    emit('  end;');emit();emit('implementation');emit();emit('function ReadHex(const Hex: string): TBytes;');emit('var S: string; I: Integer;');emit('begin');emit("  S := StringReplace(Hex, ' ', '', [rfReplaceAll]);");emit('  SetLength(Result, Length(S) div 2);');emit("  for I := 0 to High(Result) do Result[I] := Byte(StrToInt('$' + Copy(S, I * 2 + 1, 2))); ");emit('end;');emit()
    emit(f'procedure {cls}.Check(const Hex, Mnemonic, Extension: string);');emit('var Code: TBytes; Info: TNativeAsmDisasmInstruction; I: Integer;');emit('begin');emit('  Code := ReadHex(Hex);');emit('  Assert.IsTrue(TNativeAsmDisassembler.DecodeOne(Code, $10000000, 0, Info, dm32));');emit('  Assert.IsFalse(Info.IsData);');emit('  Assert.AreEqual(Mnemonic, Info.Mnemonic);');emit('  Assert.AreEqual(Integer(Length(Code)), Info.Size);');emit('  Assert.IsTrue(Info.Database = ddbDecodeOnly);');emit('  Assert.AreEqual(-1, Info.FormIndex);');emit("  Assert.AreEqual('decode-only', Info.SourceEncoding);");emit('  Assert.AreEqual(Extension, Info.Extension);');emit('  for I := 0 to High(Code) do Assert.AreEqual(Integer(Code[I]), Integer(Info.Bytes[I]));');emit('end;');emit()
    emit(f'procedure {cls}.CheckInvalid(const Hex: string);');emit('var Info: TNativeAsmDisasmInstruction;');emit('begin');emit('  Assert.IsTrue(TNativeAsmDisassembler.DecodeOne(ReadHex(Hex), 0, 0, Info, dm32));');emit('  Assert.IsTrue(Info.IsData);');emit('  Assert.AreEqual(1, Info.Size);');emit("  Assert.AreEqual('db', Info.Mnemonic);");emit('  Assert.IsTrue(Info.Database = ddbData);');emit('end;');emit()
    emit(f'procedure {cls}.CheckOperands(const Hex, Operands: string);');emit('var Info: TNativeAsmDisasmInstruction;');emit('begin');emit('  Assert.IsTrue(TNativeAsmDisassembler.DecodeOne(ReadHex(Hex), 0, 0, Info, dm32));');emit('  Assert.IsFalse(Info.IsData);');emit('  Assert.AreEqual(Operands, Info.OperandText);');emit('end;');emit()
    for i,g in enumerate(groups,1):
        emit(f'procedure {cls}.ValidGroup{i};');emit('begin')
        for c in g: emit(f"  Check('{c['hex']}', '{c['name']}', '{c['extension']}');")
        emit('end;');emit()
    for i,g in enumerate(ngroups,1):
        emit(f'procedure {cls}.InvalidGroup{i};');emit('begin')
        for c in g: emit(f"  CheckInvalid('{c['hex']}');")
        emit('end;');emit()
    emit(f'procedure {cls}.OperandFormatting;');emit('begin')
    if suffix=='legacy':
        examples=[('f2 0f 12 c1','xmm0, xmm1'), ('66 0f 38 10 c1','xmm0, xmm1, xmm0'), ('66 0f 3a 14 c8 00','eax, xmm1, $00'), ('f2 0f 38 f0 c1','eax, cl'), ('66 0f 3a 20 c1 00','xmm0, ecx, $00')]
    else:
        examples=[('c4 e2 71 98 c2','xmm0, xmm1, xmm2'), ('c4 e2 f1 98 c2','xmm0, xmm1, xmm2'), ('c4 e2 78 f3 d9','eax, ecx'), ('c4 e3 7b f0 c1 00','eax, ecx, $00'), ('c4 e2 79 13 c1','xmm0, xmm1'), ('c4 e3 79 1d c8 00','xmm0, xmm1, $00'), ('c4 e2 68 f5 c1','eax, ecx, edx')]
    for code,operand in examples:
        assert code in known,(code,suffix)
        emit(f"  CheckOperands('{code}', '{operand}');")
    for c in cases[::13]:
        operand=c['asm'].partition(' ')[2]
        if not operand or '[' in operand or 'ptr ' in operand: continue
        if c['name'] in ('pblendvb', 'blendvps', 'blendvpd'): operand += ', xmm0'
        parts=operand.rsplit(', ',1)
        if len(parts)==2 and parts[-1].isdigit(): operand=parts[0]+', $'+format(int(parts[-1]),'02X')
        emit(f"  CheckOperands('{c['hex']}', '{operand}');")
    emit('end;');emit()
    emit(f'procedure {cls}.ModeIsolation;');emit('var Info: TNativeAsmDisasmInstruction;');emit('begin')
    if suffix=='legacy':
        emit("  Assert.IsTrue(TNativeAsmDisassembler.DecodeOne(ReadHex('f3 0f bc 00'), 0, 0, Info, dm32));")
        emit("  Assert.AreEqual('tzcnt', Info.Mnemonic);")
        emit("  Assert.AreEqual('BMI1', Info.Extension);")
        emit("  Assert.IsTrue(TNativeAsmDisassembler.DecodeOne(ReadHex('f2 0f 12 c1'), 0, 0, Info, dm32));")
        emit("  Assert.AreEqual('movddup', Info.Mnemonic);")
        emit('  Assert.IsFalse(Info.IsData);')
    else:
        emit("  Assert.IsTrue(TNativeAsmDisassembler.DecodeOne(ReadHex('c4 e2 71 98 c2'), 0, 0, Info, dm32));")
        emit("  Assert.AreEqual('vfmadd132ps', Info.Mnemonic);")
        emit('  Assert.IsFalse(Info.IsData);')
        emit("  Assert.IsTrue(TNativeAsmDisassembler.DecodeOne(ReadHex('c4 62 71 98 c2'), 0, 0, Info, dm32));")
        emit("  Assert.AreEqual('les', Info.Mnemonic);")
        emit('  Assert.AreEqual(3, Info.Size);')
        emit("  Assert.IsTrue(TNativeAsmDisassembler.DecodeOne(ReadHex('67 c4 62 71 98 c2'), 0, 0, Info, dm32));")
        emit("  Assert.AreEqual('les', Info.Mnemonic);")
        emit('  Assert.AreEqual(4, Info.Size);')
        emit('  Assert.IsFalse(Info.IsData);')
    emit('end;');emit()
    emit(f'procedure {cls}.TruncationAndFallback;');emit('var Info: TNativeAsmDisasmInstruction;');emit('begin')
    for c in [negative[0],negative[1],negative[-1]]:
        emit(f"  Assert.IsTrue(TNativeAsmDisassembler.DecodeOne(ReadHex('{c['hex']}'), 0, 0, Info, dm32));")
        emit('  Assert.IsTrue(Info.IsData);')
    emit('end;');emit()
    emit('initialization');emit(f'  TDUnitX.RegisterTestFixture({cls});');emit();emit('end.')
    fixture = ROOT / 'Tests/DUnitX' / (unit+'.pas')
    fixturebytes = ('\r\n'.join(out)+'\r\n').encode('utf-8')
    return negfile, negbody, fixture, fixturebytes, len(cases), len(negative), len(groups)+len(ngroups)+3


if __name__=='__main__':
    ap = argparse.ArgumentParser(); ap.add_argument('--check',action='store_true');args=ap.parse_args()
    for fam in FAMILIES:
        negfile, negbody, fixture, fixturebytes, np, nn, nm = generate(*fam)
        if args.check:
            assert negfile.read_bytes() == negbody
            assert fixture.read_bytes() == fixturebytes
        else:
            negfile.write_bytes(negbody)
            fixture.write_bytes(fixturebytes)
        print(fam[0],np,nn,nm)
