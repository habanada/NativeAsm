from pathlib import Path
ROOT=Path(__file__).resolve().parent.parent
source=(ROOT/'Source/NativeAsm.Disassembler.pas').read_text(encoding='utf-8-sig')
oracle=(ROOT/'Tools/NativeAsmDecoderOracle.dpr').read_text(encoding='utf-8-sig')
test=(ROOT/'Tests/DUnitX/NativeAsm.Tests.Disassembler.Amd32Rtm64.pas').read_text(encoding='utf-8-sig')
generator=(ROOT/'Tools/generate_disasm_amd32_rtm64_fixture.py').read_text(encoding='utf-8-sig')
for value in (
    'Vex.Map <> Byte(Ord(D^.OpcodeMap))',
    'Vex.L <> Byte(Ord(D^.VexL))',
    'Byte(Ord(D^.OpcodeMap)) <> Prefix.Map',
    'if Code[Pos - 1] >= $E0 then Name := X87Singles',
    'var D: POpmaskDbForm; I, Pos: Integer;',
    'var D: PEvexDbForm; RmPos, Pos: Integer;',
    'Amx, HasImm, Nds: Boolean;',
    'if (Mode = dm64) and (Mnemonic = \'prefetchwt1\') then',
):
    assert value in (test if 'Mode = dm64' in value else source),value
assert 'var Item: TNativeAsmDisasmInstruction; Ref: TCapstoneDecoded;' in oracle
assert 'var Item: TNativeAsmDisasmInstruction; Ref: TCapstoneDecoded; Code: TBytes;' not in oracle
assert 'Assert.AreEqual(\'prefetchwt1 R:mem\', Info.SourceSignature);' in test
assert 'if (Mode = dm64) and (Mnemonic = \'prefetchwt1\') then' in generator
assert 'if (Vex.Map <> Ord(D^.OpcodeMap))' not in source
assert 'if (Vex.L <> Ord(D^.VexL))' not in source
assert '(Code[Pos - 1] <= $FF)' not in source
assert 'NeedRM := True;\n  NeedMem := False;\n  NeedReg := False;' not in source
assert '  if Prefix66 then W := 16;\n  Bits := W;\n  R := Op and 7;' not in source
assert 'function TryDecodeOnlyFP16(' in source
fp16=source.split('function TryDecodeOnlyFP16(',1)[1].split('function ',1)[0]
assert 'Name, Kind, Vec, Dst' not in fp16
for name in ('Source/NativeAsm.Disassembler.pas','Tools/NativeAsmDecoderOracle.dpr','Tests/DUnitX/NativeAsm.Tests.Disassembler.Amd32Rtm64.pas'):
    data=(ROOT/name).read_bytes()
    assert data.count(b'\r\n')>100 and data.count(b'\n')==data.count(b'\r\n'),name
print('DCC64 warning cleanup and ValidGroup10 fixture: static assertions passed')
