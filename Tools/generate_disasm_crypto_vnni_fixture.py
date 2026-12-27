from __future__ import annotations
import json,re,subprocess,tempfile
from pathlib import Path
ROOT=Path(__file__).resolve().parent.parent
TOOLS=ROOT/'Tools'
GOLD={32:TOOLS/'disasm_x86_32_crypto_golden.json',64:TOOLS/'disasm_crypto64_golden.json'}
NEG={32:TOOLS/'disasm_x86_32_crypto_negative.json',64:TOOLS/'disasm_crypto64_negative.json'}
UNIT=ROOT/'Tests/DUnitX/NativeAsm.Tests.Disassembler.CryptoVnni.pas'
GPR={32:['eax','ecx','edx','ebx','esi','edi','ebp','esp'],64:['eax','ecx','r8d','r9d','r10d','r11d','ebx','edi']}
M={32:['[eax]','[ecx+edx*4+0x30]','[ebp-0x20]','[esi]','[0x12345678]','[bx+si]','[bp+di+0x20]','fs:[esi]'],64:['[rax]','[r12+r9*4+0x30]','[r13-0x20]','[rip+0x1234]','[r8+rdx*8-0x60]','[eax]','[ecx+edx*4+0x20]','fs:[rax]','[r8d+r9d*2+0x30]']}
VNNI8=['vpdpbuud','vpdpbuuds','vpdpbsud','vpdpbsuds','vpdpbssd','vpdpbssds']
VNNI16=['vpdpwuud','vpdpwuuds','vpdpwusd','vpdpwusds','vpdpwsud','vpdpwsuds']
KL=['aesenc128kl','aesdec128kl','aesenc256kl','aesdec256kl']
WIDE=['aesencwide128kl','aesdecwide128kl','aesencwide256kl','aesdecwide256kl']
REG={32:[('xmm0','xmm1'),('xmm3','xmm5'),('xmm6','xmm7'),('xmm2','xmm4')],64:[('xmm0','xmm1'),('xmm7','xmm5'),('xmm12','xmm14'),('xmm15','xmm8')]}
CASES={32:[],64:[]}
def add(mode,asm,ext):
 name=asm.split(' ',1)[0]
 CASES[mode].append({'asm':asm,'mnemonic':name,'extension':ext})
for mode in [32,64]:
 regs=GPR[mode]
 for a,b in REG[mode]:add(mode,f'loadiwkey {a}, {b}','KEYLOCKER')
 for name in ['encodekey128','encodekey256']:
  for i,a in enumerate(regs):add(mode,f'{name} {a}, {regs[(i*3+1)%len(regs)]}','KEYLOCKER')
 for name in KL:
  for i,mem in enumerate(M[mode]):add(mode,f'{name} xmm{(i*3+1)%(8 if mode==32 else 16)}, {mem}','KEYLOCKER')
 for name in WIDE:
  for mem in M[mode]:add(mode,f'{name} {mem}','KEYLOCKER-WIDE')
 for name in VNNI8+VNNI16:
  ext='AVX-VNNI-INT8' if name in VNNI8 else 'AVX-VNNI-INT16'
  for vec in ['xmm','ymm']:
   for a,b,c in ([(0,1,2),(1,3,7),(5,6,4)] if mode==32 else [(0,1,2),(7,11,15),(14,13,12)]):
    add(mode,f'{name} {vec}{a}, {vec}{b}, {vec}{c}',ext)
   for i,mem in enumerate(M[mode]):
    add(mode,f'{name} {vec}{(i*3+1)%(8 if mode==32 else 16)}, {vec}{(i*5+2)%(8 if mode==32 else 16)}, {mem}',ext)
MIGRATED_VNNI = [
 ('vpdpbssd xmm1, xmm3, xmm4', 'c4 e2 63 50 cc'),
 ('vpdpbssd xmm9, xmm10, xmm11', 'c4 42 2b 50 cb'),
 ('vpdpbssd xmm1, xmm3, [rax+0x20]', 'c4 e2 63 50 48 20'),
 ('vpdpbssd xmm1, xmm3, [eax+ecx*2+0x40]', '67 c4 e2 63 50 4c 48 40'),
 ('vpdpbssd ymm1, ymm3, ymm4', 'c4 e2 67 50 cc'),
 ('vpdpbssd ymm9, ymm10, ymm11', 'c4 42 2f 50 cb'),
 ('vpdpbssd ymm1, ymm3, [rax+0x20]', 'c4 e2 67 50 48 20'),
 ('vpdpbssd ymm1, ymm3, [eax+ecx*2+0x40]', '67 c4 e2 67 50 4c 48 40'),
 ('vpdpbssds xmm1, xmm3, xmm4', 'c4 e2 63 51 cc'),
 ('vpdpbssds xmm9, xmm10, xmm11', 'c4 42 2b 51 cb'),
 ('vpdpbssds xmm1, xmm3, [rax+0x20]', 'c4 e2 63 51 48 20'),
 ('vpdpbssds xmm1, xmm3, [eax+ecx*2+0x40]', '67 c4 e2 63 51 4c 48 40'),
 ('vpdpbssds ymm1, ymm3, ymm4', 'c4 e2 67 51 cc'),
 ('vpdpbssds ymm9, ymm10, ymm11', 'c4 42 2f 51 cb'),
 ('vpdpbssds ymm1, ymm3, [rax+0x20]', 'c4 e2 67 51 48 20'),
 ('vpdpbssds ymm1, ymm3, [eax+ecx*2+0x40]', '67 c4 e2 67 51 4c 48 40'),
]
for migrated_asm, migrated_hex in MIGRATED_VNNI:
 add(64, migrated_asm, 'AVX-VNNI-INT8')
NEG_RAW=[
 'f3 0f 38 d8 c0','f3 0f 38 d8 ff','f3 0f 38 dd c1','f3 0f 38 de c1','f3 0f 38 df c1','f3 0f 38 fa 00','f3 0f 38 fb 00',
 'f3 0f 38 dc','f3 0f 38 d8','f3 0f 38 fa','f3 0f 38 fb','f3 0f 38 dd','f3 0f 38 de','f3 0f 38 df',
 'f0 f3 0f 38 dc 08','f0 f3 0f 38 fa c1','66 f3 0f 38 dc 08','f2 f3 0f 38 dc 08',
 'c4 e2 68 50','c4 e2 69 d2','c4 e2 6a d2','c4 e2 6b 50','c4 e2 68 51','c4 e2 69 d3',
 'f0 c4 e2 68 50 cb','f0 c4 e2 69 d2 cb','66 c4 e2 68 50 cb','f3 c4 e2 6b 50 cb',
 'c4 e2 6b 50','c4 e2 6b 51','c4 e2 6a 50','c4 e2 6a 51',
]

def assemble(mode):
 with tempfile.TemporaryDirectory() as tmp:
  p=Path(tmp)
  src='.intel_syntax noprefix\n.text\n'+''.join(f'case_{i}:\n {c["asm"]}\n' for i,c in enumerate(CASES[mode]))+f'case_{len(CASES[mode])}:\n'
  (p/'all.s').write_text(src,encoding='ascii')
  subprocess.run(['as',f'--{mode}','-o',str(p/'all.o'),str(p/'all.s')],check=True,capture_output=True,text=True)
  subprocess.run(['objcopy','-O','binary','--only-section=.text',str(p/'all.o'),str(p/'all.bin')],check=True,capture_output=True)
  symbol=subprocess.check_output(['nm','-n',str(p/'all.o')],text=True)
  offsets={int(i):int(a,16) for a,i in re.findall(r'^([0-9a-f]+)\s+\w\s+case_(\d+)\s*$',symbol,re.M)}
  assert len(offsets)==len(CASES[mode])+1
  blob=(p/'all.bin').read_bytes()
  listing=subprocess.check_output(['objdump','-d','-Mintel','-w',str(p/'all.o')],text=True)
  insn={int(a,16):(bytes.fromhex(h),name.lower()) for a,h,name in re.findall(r'^\s*([0-9a-f]+):\s+((?:[0-9a-f]{2}\s+)+)\s+([a-z][a-z0-9]*)\b',listing,re.M)}
  results=[]
  for i,item in enumerate(CASES[mode]):
   data=blob[offsets[i]:offsets[i+1]]; expected=insn.get(offsets[i])
   assert 1<=len(data)<=15 and expected==(data,item['mnemonic']),(mode,i,item,expected,data)
   results.append({'id':i,'asm':item['asm'],'hex':data.hex(' '),'mnemonic':item['mnemonic'],'extension':item['extension']})
  return results

def fixture(positive,negative):
 lines=[]
 def e(x=''):lines.append(x)
 e('unit NativeAsm.Tests.Disassembler.CryptoVnni;');e();e('interface');e();e('uses');e('  System.SysUtils,');e('  DUnitX.TestFramework,');e('  NativeAsm.Disassembler;');e();e('type');e('  [TestFixture]');e('  TDisassemblerCryptoVnniTests = class');e('  private');e('    procedure Check(const Hex, Mnemonic, Extension: string; Mode: TNativeAsmDisasmMode);');e('    procedure CheckInvalid(const Hex: string; Mode: TNativeAsmDisasmMode);');e('    procedure CheckOperands(const Hex, Expected: string; Mode: TNativeAsmDisasmMode);');e('  public')
 for mode in (32,64):
  for i in range((len(positive[mode])+23)//24):e(f'    [Test] procedure Valid{mode}Group{i+1};')
  for i in range((len(negative[mode])+23)//24):e(f'    [Test] procedure Invalid{mode}Group{i+1};')
 e('    [Test] procedure OperandSemantics;');e('  end;');e();e('implementation');e()
 e('function DecodeHex(const Hex: string): TBytes;');e('var I: Integer; S: string;');e('begin');e("  S := StringReplace(Hex, ' ', '', [rfReplaceAll]);");e('  SetLength(Result, Length(S) div 2);');e("  for I := 0 to High(Result) do Result[I] := Byte(StrToInt('$' + Copy(S, I * 2 + 1, 2)));" );e('end;');e()
 e('procedure TDisassemblerCryptoVnniTests.Check(const Hex, Mnemonic, Extension: string; Mode: TNativeAsmDisasmMode);');e('var Code: TBytes; Info: TNativeAsmDisasmInstruction;');e('begin');e('  Code := DecodeHex(Hex);');e('  Assert.IsTrue(TNativeAsmDisassembler.DecodeOne(Code, $400000, 0, Info, Mode));');e('  Assert.IsFalse(Info.IsData);');e('  Assert.AreEqual(Mnemonic, Info.Mnemonic);');e('  Assert.AreEqual(Integer(Length(Code)), Info.Size);');e('  Assert.AreEqual(Extension, Info.Extension);');e('  Assert.IsTrue(Info.Database = ddbDecodeOnly);');e('  Assert.AreEqual(-1, Info.FormIndex);');e("  Assert.AreEqual('decode-only', Info.SourceEncoding);");e('end;');e()
 e('procedure TDisassemblerCryptoVnniTests.CheckInvalid(const Hex: string; Mode: TNativeAsmDisasmMode);');e('var Info: TNativeAsmDisasmInstruction;');e('begin');e('  Assert.IsTrue(TNativeAsmDisassembler.DecodeOne(DecodeHex(Hex), $400000, 0, Info, Mode));');e('  Assert.IsTrue(Info.IsData);');e('  Assert.AreEqual(1, Info.Size);');e('end;');e()
 e('procedure TDisassemblerCryptoVnniTests.CheckOperands(const Hex, Expected: string; Mode: TNativeAsmDisasmMode);');e('var Info: TNativeAsmDisasmInstruction;');e('begin');e('  Assert.IsTrue(TNativeAsmDisassembler.DecodeOne(DecodeHex(Hex), $400000, 0, Info, Mode));');e('  Assert.IsFalse(Info.IsData);');e('  Assert.AreEqual(Expected, Info.OperandText);');e('end;');e()
 for mode in (32,64):
  m=f'dm{mode}'
  for i in range(0,len(positive[mode]),24):
   e(f'procedure TDisassemblerCryptoVnniTests.Valid{mode}Group{i//24+1};');e('begin')
   for c in positive[mode][i:i+24]:e(f"  Check('{c['hex']}', '{c['mnemonic']}', '{c['extension']}', {m});")
   e('end;');e()
  for i in range(0,len(negative[mode]),24):
   e(f'procedure TDisassemblerCryptoVnniTests.Invalid{mode}Group{i//24+1};');e('begin')
   for c in negative[mode][i:i+24]:e(f"  CheckInvalid('{c['hex']}', {m});")
   e('end;');e()
 e('procedure TDisassemblerCryptoVnniTests.OperandSemantics;');e('var Info: TNativeAsmDisasmInstruction;');e('begin')
 selected=[]
 for mode in (32,64):
  for probe in (('loadiwkey','xmm'),('encodekey256',''),('aesenc128kl',''),('aesdecwide256kl',''),('vpdpbssd',''),('vpdpwsud','')):
   chosen=next(x for x in positive[mode] if x['asm'].startswith(probe[0]+' '))
   selected.append((mode,chosen))
 for mode,c in selected:
  e(f"  Assert.IsTrue(TNativeAsmDisassembler.DecodeOne(DecodeHex('{c['hex']}'), $400000, 0, Info, dm{mode}));")
  e(f"  Assert.AreEqual('{c['mnemonic']}', Info.Mnemonic);")
 semantic=[
  (32,'loadiwkey xmm0, xmm1','xmm0, xmm1'),
  (32,'encodekey128 eax, ecx','eax, ecx'),
  (32,'aesenc128kl xmm1, [eax]','xmm1, m384byte ptr [eax]'),
  (32,'aesencwide128kl [bx+si]','m384byte ptr [bx+si]'),
  (32,'aesdecwide256kl fs:[esi]','m384byte ptr fs:[esi]'),
  (32,'vpdpbssd xmm0, xmm1, xmm2','xmm0, xmm1, xmm2'),
  (32,'vpdpwsud ymm0, ymm1, ymm2','ymm0, ymm1, ymm2'),
  (32,'vpdpwsud xmm6, xmm5, fs:[esi]','xmm6, xmm5, xmmword ptr fs:[esi]'),
  (64,'loadiwkey xmm0, xmm1','xmm0, xmm1'),
  (64,'encodekey256 eax, ecx','eax, ecx'),
  (64,'aesenc128kl xmm1, [rax]','xmm1, m384byte ptr [rax]'),
  (64,'aesencwide128kl [rip+0x1234]','m384byte ptr [rip+$1234]'),
  (64,'aesdecwide256kl fs:[rax]','m384byte ptr fs:[rax]'),
  (64,'vpdpbssd xmm0, xmm1, xmm2','xmm0, xmm1, xmm2'),
  (64,'vpdpwuud ymm6, ymm5, fs:[rax]','ymm6, ymm5, ymmword ptr fs:[rax]'),
  (64,'vpdpwsud xmm10, xmm1, [rip+0x1234]','xmm10, xmm1, xmmword ptr [rip+$1234]'),
 ]
 for mode,asm,expected in semantic:
  case=next(c for c in positive[mode] if c['asm']==asm)
  e(f"  CheckOperands('{case['hex']}', '{expected}', dm{mode});")
 e('end;');e();e('initialization');e('  TDUnitX.RegisterTestFixture(TDisassemblerCryptoVnniTests);');e('end.')
 return ('\r\n'.join(lines)+'\r\n').encode('utf-8')

def main():
 import argparse
 a=argparse.ArgumentParser();a.add_argument('--check',action='store_true');a.add_argument('--external',action='store_true');args=a.parse_args()
 pos={}; neg={}
 for mode in (32,64):
  if args.check:
   pos[mode]=json.loads(GOLD[mode].read_text(encoding='utf-8'))['cases']
   if args.external:assert pos[mode]==assemble(mode)
   neg[mode]=json.loads(NEG[mode].read_text(encoding='utf-8'))['cases']
   if mode==64:assert [(c['asm'],c['hex']) for c in pos[mode][-16:]]==MIGRATED_VNNI
  else:
   pos[mode]=assemble(mode)
   old={(int(fields[0]),fields[3]) for row in (TOOLS/'decoder_oracle_corpus.tsv').read_text().splitlines()[2:] if (fields:=row.split('|'))[2] not in ('crypto64','x86_32_crypto')}
   seen=set()
   for c in pos[mode]:
    key=(mode,bytes.fromhex(c['hex']).hex())
    assert key not in seen and (key not in old or (mode==64 and key[1] in {bytes.fromhex(h).hex() for _,h in MIGRATED_VNNI})),key
    seen.add(key)
   if mode==64:assert [(c['asm'],c['hex']) for c in pos[mode][-16:]]==MIGRATED_VNNI
   neg[mode]=[]
   for raw in NEG_RAW:
    key=(mode,bytes.fromhex(raw).hex())
    if key in seen or key in old:continue
    neg[mode].append({'hex':bytes.fromhex(raw).hex(' ')})
    seen.add(key)
 files={UNIT:fixture(pos,neg)}
 for mode in (32,64):
  files[GOLD[mode]]=(json.dumps({'version':1,'cases':pos[mode]},indent=2)+'\n').encode('utf-8')
  files[NEG[mode]]=(json.dumps({'version':1,'cases':neg[mode]},indent=2)+'\n').encode('utf-8')
 for path,raw in files.items():
  if args.check:assert path.read_bytes()==raw,path
  else:path.write_bytes(raw)
 print('CryptoVnni', {mode:(len(pos[mode]),len(neg[mode])) for mode in [32,64]}, 'methods',sum((len(pos[m])+23)//24+(len(neg[m])+23)//24 for m in [32,64])+1)
if __name__=='__main__':main()
