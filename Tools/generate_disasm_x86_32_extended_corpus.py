import argparse
import json
import re
import subprocess
import tempfile
from pathlib import Path

ROOT=Path(__file__).resolve().parent.parent
OUTPUT=ROOT/'Tools/disasm_x86_32_extended_golden.json'
CASES=[]
SEEN=set()

def add(name, operands=''):
    asm=f'{name} {operands}'.strip()
    if asm not in SEEN:
        SEEN.add(asm)
        CASES.append({'asm':asm,'name':name})

memories=['[eax]','[ebp+0x14]','[ebx+ecx*4+0x38]','[0x12345678]','[esi+edi*2-0x10]','fs:[edx+eax*8+0x24]','[bx+si+0x20]','[bp+di-0x10]']
reg=['eax','ecx','edx','ebx','esp','ebp','esi','edi']
reg16=['ax','cx','dx','bx','sp','bp','si','di']
for op in ('fadd','fmul','fcom','fcomp','fsub','fsubr','fdiv','fdivr'):
    for mem in memories:
        add(op,f'dword ptr {mem}')
        add(op,f'qword ptr {mem}')
for op in ('fiadd','fimul','ficom','ficomp','fisub','fisubr','fidiv','fidivr'):
    for mem in memories:
        add(op,f'word ptr {mem}')
        add(op,f'dword ptr {mem}')
for name,sizes in {
    'fld':('dword','qword','tbyte'),'fst':('dword','qword'),'fstp':('dword','qword','tbyte'),
    'fild':('word','dword','qword'),'fisttp':('word','dword','qword'),
    'fist':('word','dword'),'fistp':('word','dword','qword'),
    'fbld':('tbyte',),'fbstp':('tbyte',),'fldcw':('word',),'fnstcw':('word',),'fnstsw':('word',)
}.items():
    for size in sizes:
        for mem in memories: add(name,f'{size} ptr {mem}')
for name in ('fld','fxch','ffree','fst','fstp','fucom','fucomp','fcom','fcomp'):
    for i in range(8): add(name,f'st({i})')
for name in ('fadd','fmul','fsub','fsubr','fdiv','fdivr'):
    for i in range(8):
        add(name,f'st(0), st({i})')
        add(name,f'st({i}), st(0)')
for name in ('faddp','fmulp','fsubp','fsubrp','fdivp','fdivrp'):
    for i in range(8): add(name,f'st({i}), st(0)')
for name in ('fcmovb','fcmove','fcmovbe','fcmovu','fcmovnb','fcmovne','fcmovnbe','fcmovnu','fucomi','fcomi','fucomip','fcomip'):
    for i in range(8): add(name,f'st(0), st({i})')
for name in ('fchs','fabs','ftst','fxam','fld1','fldl2t','fldl2e','fldpi','fldlg2','fldln2','fldz','f2xm1','fyl2x','fptan','fpatan','fxtract','fprem1','fdecstp','fincstp','fprem','fyl2xp1','fsqrt','fsincos','frndint','fscale','fsin','fcos','fnop','fnclex','fninit','fucompp','fcompp','fnstsw'):
    add(name,'ax' if name=='fnstsw' else '')
for name in ('clts','invd','wbinvd','ud2','lfence','mfence','sfence'): add(name)
for name in ('sldt','str','lldt','ltr','verr','verw','smsw','lmsw'):
    for operand in reg16: add(name,operand)
    for mem in memories: add(name,f'word ptr {mem}')
for name in ('sgdt','sidt','lgdt','lidt'):
    for mem in memories: add(name,f'fword ptr {mem}')
for mem in memories: add('invlpg',mem)
for name in ('lar','lsl'):
    for i in range(8):
        add(name,f'{reg[i]}, {reg16[(i+3)%8]}')
        add(name,f'{reg16[i]}, {reg16[(i+4)%8]}')
        add(name,f'{reg[i]}, word ptr {memories[i]}')
for name in ('prefetchnta','prefetcht0','prefetcht1','prefetcht2'):
    for mem in memories: add(name,mem)
for group in ('cr0','cr2','cr3','cr4','dr0','dr1','dr2','dr3','dr4','dr5','dr6','dr7'):
    for i in range(8):
        add('mov',f'{reg[i]}, {group}')
        add('mov',f'{group}, {reg[i]}')
for name in ('shld','shrd'):
    for i in range(8):
        add(name,f'{reg[i]}, {reg[(i+2)%8]}, {i*17 & 255}')
        add(name,f'{reg16[i]}, {reg16[(i+3)%8]}, cl')
        add(name,f'{reg[i]}, {reg[(i+1)%8]}, cl')
        add(name,f'dword ptr {memories[i]}, {reg[i]}, {i*13 & 255}')
        add(name,f'word ptr {memories[i]}, {reg16[i]}, cl')
for name in ('lss','lfs','lgs'):
    for i in range(8):
        add(name,f'{reg[i]}, fword ptr {memories[i]}')
        add(name,f'{reg16[i]}, dword ptr {memories[i]}')
for name in ('bsf','bsr'):
    for i in range(8):
        add(name,f'{reg[i]}, {reg[(i+2)%8]}')
        add(name,f'{reg16[i]}, {reg16[(i+3)%8]}')
        add(name,f'{reg[i]}, dword ptr {memories[i]}')
        add(name,f'{reg16[i]}, word ptr {memories[i]}')
for name,size in [('cmpxchg8b','qword'),('fxsave',''),('fxrstor',''),('ldmxcsr','dword'),('stmxcsr','dword'),('clflush','')]:
    for mem in memories: add(name,f'{size} ptr {mem}' if size else mem)

def generate():
    with tempfile.TemporaryDirectory() as td:
        p=Path(td)
        source='.intel_syntax noprefix\n.code32\n.text\n'
        for i,c in enumerate(CASES): source+=f'case_{i}:\n  {c["asm"]}\n'
        source+=f'case_{len(CASES)}:\n'
        (p/'ref.s').write_text(source,encoding='ascii')
        r=subprocess.run(['as','--32','-o',str(p/'ref.o'),str(p/'ref.s')],capture_output=True,text=True)
        if r.returncode: raise RuntimeError(r.stderr)
        subprocess.run(['objcopy','-O','binary','-j','.text',str(p/'ref.o'),str(p/'ref.bin')],check=True)
        symbols=subprocess.run(['nm','-n',str(p/'ref.o')],check=True,text=True,capture_output=True).stdout
        positions={int(i):int(a,16) for a,i in re.findall(r'^([0-9a-f]+)\s+\w\s+case_(\d+)\s*$',symbols,re.M)}
        assert len(positions)==len(CASES)+1
        data=(p/'ref.bin').read_bytes()
        for i,c in enumerate(CASES):
            raw=data[positions[i]:positions[i+1]]
            assert 1<=len(raw)<=15,(i,c)
            c['id']=i
            c['hex']=raw.hex(' ')
        return (json.dumps({'version':1,'mode':'x86-32','family':'x87/system/bit','assembler':'GNU as --32','cases':CASES},indent=2)+'\n').encode('utf-8')

if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('--check',action='store_true');args=ap.parse_args()
    body=generate()
    if args.check: assert OUTPUT.read_bytes()==body
    else: OUTPUT.write_bytes(body)
    print('x86-32 x87/system/bit reference cases:',len(CASES))
