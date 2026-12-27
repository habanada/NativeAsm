from __future__ import annotations
import argparse
import json
import re
import subprocess
import tempfile
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
GOLD = ROOT / 'Tools/disasm_modern64_golden.json'
NEG = ROOT / 'Tools/disasm_modern64_negative.json'
UNIT = ROOT / 'Tests/DUnitX/NativeAsm.Tests.Disassembler.Modern64.pas'
GPRS = ('rax','rcx','rdx','rbx','rsp','rbp','rsi','rdi','r8','r9','r10','r11','r12','r13','r14','r15')
GPR32 = ('eax','ecx','edx','ebx','esp','ebp','esi','edi','r8d','r9d','r10d','r11d','r12d','r13d','r14d','r15d')
COND = ('cmpoxadd','cmpnoxadd','cmpbxadd','cmpaexadd','cmpexadd','cmpnexadd','cmpbexadd','cmpaxadd','cmpsxadd','cmpnsxadd','cmppxadd','cmpnpxadd','cmplxadd','cmpgexadd','cmplexadd','cmpgxadd')
MEM = ('[rax]','[rbx+0x20]','[r12+r9*4+0x30]','[r13-0x20]','[rip+0x1234]','[rax+rcx*2+0x40]','[r8+rdx*8-0x60]','[rax+0x12345678]')
MEM32 = ('[eax]','[ecx+edx*4+0x20]','[r8d+r9d*2+0x30]')
ASM = []

def add(asm, mnemonic, extension):
    ASM.append({'asm':asm, 'mnemonic':mnemonic, 'extension':extension})

for name in ('uiret','testui','clui','stui'):
    add(name, name, 'UINTR')
for reg in GPRS:
    add('senduipi '+reg, 'senduipi', 'UINTR')
for imm in (0,1,2,3,7,15,16,31,63,64,65,127,128,129,254,255):
    add(f'hreset {imm}', 'hreset', 'HRESET')
for name in ('rdmsrlist','wrmsrlist'):
    add(name,name,'MSRLIST')
for reg in GPR32:
    add('lkgs '+reg, 'lkgs', 'LKGS')
for m in MEM:
    add('lkgs WORD PTR '+m, 'lkgs', 'LKGS')
for m in ('[eax]','[ecx+edx*4+0x20]','[r8d+r9d*2+0x30]'):
    add('lkgs WORD PTR '+m,'lkgs','LKGS')
for name in ('aadd','aand','aor','axor'):
    for size,reg in (('DWORD','ecx'),('QWORD','r9')):
        for m in MEM + MEM32:
            add(f'{name} {size} PTR {m}, {reg}',name,'RAO-INT')
for name in COND:
    for size,r1,r2 in (('DWORD','ecx','edx'),('QWORD','r9','r10')):
        for m in MEM + MEM32:
            add(f'{name} {size} PTR {m}, {r1}, {r2}',name,'CMPCCXADD')

NEGATIVE_RAW = ['f3 0f 01','f2 0f 01','f3 0f c7','f3 41 0f c7','f3 0f 3a f0 c0', 'f3 0f 3a f0','f2 0f 00','f2 41 0f 00','0f 38 fc','66 0f 38 fc','f2 0f 38 fc','f3 0f 38 fc','c4 e2 69 e4','c4 e2 69 e6','c4 e2 69 ef','c4 e2 69 e0','67 c4 e2 69 e4','0f 38 fc c8','66 0f 38 fc c8','f2 0f 38 fc c8','f3 0f 38 fc c8','c4 e2 69 e4 c8','c4 e2 69 e6 c8','f0 0f 38 fc 08','f0 66 0f 38 fc 08','f0 f3 0f c7 f0','f0 f3 0f 01 ed','f0 f2 0f 01 c6','f0 f3 0f 3a f0 c0 00']
for opc in range(0xe0,0xf0):
    NEGATIVE_RAW.append(f'c4 e2 69 {opc:02x} c8')
for op in (0xec,0xed,0xee,0xef):
    NEGATIVE_RAW.append(f'f0 f3 0f 01 {op:02x}')

def external_assemble():
    with tempfile.TemporaryDirectory() as tmp:
        p=Path(tmp)
        src='.intel_syntax noprefix\n.text\n'
        for i,c in enumerate(ASM):
            src+=f'case_{i}:\n  {c["asm"]}\n'
        src+=f'case_{len(ASM)}:\n'
        (p/'data.s').write_text(src,encoding='ascii')
        subprocess.run(['as','--64','-o',str(p/'data.o'),str(p/'data.s')],check=True,capture_output=True,text=True)
        subprocess.run(['objcopy','-O','binary','--only-section=.text',str(p/'data.o'),str(p/'data.bin')],check=True,capture_output=True)
        sym=subprocess.check_output(['nm','-n',str(p/'data.o')],text=True)
        offsets={int(i):int(addr,16) for addr,i in re.findall(r'^([0-9a-f]+)\s+\w\s+case_(\d+)\s*$',sym,re.M)}
        assert len(offsets)==len(ASM)+1
        b=(p/'data.bin').read_bytes()
        result=[]
        for i,c in enumerate(ASM):
            raw=b[offsets[i]:offsets[i+1]]
            assert 1<=len(raw)<=15,(i,c)
            result.append(dict(id=i,asm=c['asm'],hex=raw.hex(' '),mnemonic=c['mnemonic'],extension=c['extension']))
        return result

def write_fixture(pos,neg):
    lines=[]
    def emit(s=''):lines.append(s)
    emit('unit NativeAsm.Tests.Disassembler.Modern64;');emit();emit('interface');emit();emit('uses');emit('  System.SysUtils,');emit('  DUnitX.TestFramework,');emit('  NativeAsm.Disassembler;');emit();emit('type');emit('  [TestFixture]');emit('  TDisassemblerModern64Tests = class');emit('  private');emit('    procedure Check(const Hex, Mnemonic, Extension: string);');emit('    procedure CheckInvalid(const Hex: string);');emit('  public')
    for i in range((len(pos)+23)//24):emit(f'    [Test] procedure ValidGroup{i+1};')
    for i in range((len(neg)+23)//24):emit(f'    [Test] procedure InvalidGroup{i+1};')
    emit('    [Test] procedure ModeIsolation;');emit('    [Test] procedure OperandSemantics;');emit('  end;');emit();emit('implementation');emit()
    emit('function DecodeHex(const Hex: string): TBytes;');emit('var I: Integer; S: string;');emit('begin');emit("  S := StringReplace(Hex, ' ', '', [rfReplaceAll]);");emit('  SetLength(Result, Length(S) div 2);');emit("  for I := 0 to High(Result) do Result[I] := Byte(StrToInt('$' + Copy(S, I * 2 + 1, 2)));" );emit('end;');emit()
    emit('procedure TDisassemblerModern64Tests.Check(const Hex, Mnemonic, Extension: string);');emit('var Info: TNativeAsmDisasmInstruction; Code: TBytes;');emit('begin');emit('  Code := DecodeHex(Hex);');emit('  Assert.IsTrue(TNativeAsmDisassembler.DecodeOne(Code, $400000, 0, Info, dm64));');emit('  Assert.IsFalse(Info.IsData);');emit('  Assert.AreEqual(Mnemonic, Info.Mnemonic);');emit('  Assert.AreEqual(Integer(Length(Code)), Info.Size);');emit('  Assert.AreEqual(Extension, Info.Extension);');emit('  Assert.IsTrue(Info.Database = ddbDecodeOnly);');emit('  Assert.AreEqual(-1, Info.FormIndex);');emit("  Assert.AreEqual('decode-only', Info.SourceEncoding);");emit('end;');emit()
    emit('procedure TDisassemblerModern64Tests.CheckInvalid(const Hex: string);');emit('var Info: TNativeAsmDisasmInstruction;');emit('begin');emit('  Assert.IsTrue(TNativeAsmDisassembler.DecodeOne(DecodeHex(Hex), $400000, 0, Info, dm64));');emit('  Assert.IsTrue(Info.IsData);');emit('  Assert.AreEqual(1, Info.Size);');emit('end;');emit()
    for i in range(0,len(pos),24):
        emit(f'procedure TDisassemblerModern64Tests.ValidGroup{i//24+1};');emit('begin')
        for c in pos[i:i+24]:emit(f"  Check('{c['hex']}', '{c['mnemonic']}', '{c['extension']}');")
        emit('end;');emit()
    for i in range(0,len(neg),24):
        emit(f'procedure TDisassemblerModern64Tests.InvalidGroup{i//24+1};');emit('begin')
        for c in neg[i:i+24]:emit(f"  CheckInvalid('{c['hex']}');")
        emit('end;');emit()
    emit('procedure TDisassemblerModern64Tests.ModeIsolation;');emit('var Info: TNativeAsmDisasmInstruction;');emit('begin')
    for c in pos[:2]+[next(x for x in pos if x['mnemonic']=='senduipi'),next(x for x in pos if x['mnemonic']=='rdmsrlist')]:
        emit(f"  Assert.IsTrue(TNativeAsmDisassembler.DecodeOne(DecodeHex('{c['hex']}'), $400000, 0, Info, dm32));")
        emit('  Assert.IsTrue(Info.IsData);')
    emit('end;');emit()
    emit('procedure TDisassemblerModern64Tests.OperandSemantics;');emit('var Info: TNativeAsmDisasmInstruction;');emit('begin')
    specials = [('senduipi r15','r15'),('lkgs r8d','r8d'),('lkgs WORD PTR [r12+r9*4+0x30]','word ptr [r12+r9*4+$30]'),('hreset 128','$80'),('cmpexadd DWORD PTR [rax], ecx, edx','dword ptr [rax], ecx, edx'),('cmpgxadd QWORD PTR [r8d+r9d*2+0x30], r9, r10','qword ptr [r8d+r9d*2+$30], r9, r10'),('aand QWORD PTR [r12+r9*4+0x30], r9','qword ptr [r12+r9*4+$30], r9'),('aor DWORD PTR [ecx+edx*4+0x20], ecx','dword ptr [ecx+edx*4+$20], ecx')]
    for assembly,expected in specials:
        case = next(c for c in pos if c['asm']==assembly)
        emit(f"  Assert.IsTrue(TNativeAsmDisassembler.DecodeOne(DecodeHex('{case['hex']}'), $400000, 0, Info, dm64));")
        emit(f"  Assert.AreEqual('{expected}', Info.OperandText);")
    emit('end;');emit();emit('initialization');emit('  TDUnitX.RegisterTestFixture(TDisassemblerModern64Tests);');emit('end.')
    return ('\r\n'.join(lines)+'\r\n').encode('utf-8')

def main():
    a=argparse.ArgumentParser();a.add_argument('--check',action='store_true');a.add_argument('--external',action='store_true');args=a.parse_args()
    if args.check:
        pos=json.loads(GOLD.read_text(encoding='utf-8'))['cases']
        neg=json.loads(NEG.read_text(encoding='utf-8'))['cases']
        if args.external:
            assert external_assemble()==pos
    else:
        pos=external_assemble()
        existing={(parts[0],parts[3]) for line in (ROOT/'Tools/decoder_oracle_corpus.tsv').read_text().splitlines()[2:] if (parts := line.split('|'))[2] != 'modern64'}
        assert all(('64',bytes.fromhex(c['hex']).hex()) not in existing or bytes.fromhex(c['hex']).hex() == 'f30fc7f0' for c in pos)
        seen={(64,bytes.fromhex(c['hex']).hex()) for c in pos}
        neg=[]
        for h in NEGATIVE_RAW:
            raw=bytes.fromhex(h).hex()
            if ('64',raw) in existing or (64,raw) in seen:continue
            seen.add((64,raw));neg.append({'hex':bytes.fromhex(h).hex(' ')})
    fixture=write_fixture(pos,neg)
    outputs={UNIT:fixture,GOLD:(json.dumps({'version':1,'cases':pos},indent=2)+'\n').encode('utf-8'),NEG:(json.dumps({'version':1,'cases':neg},indent=2)+'\n').encode('utf-8')}
    for path,blob in outputs.items():
        if args.check:assert path.read_bytes()==blob,path
        else:path.write_bytes(blob)
    print('modern64',len(pos),'positive',len(neg),'negative','methods',(len(pos)+23)//24+(len(neg)+23)//24+2)

if __name__=='__main__':main()
