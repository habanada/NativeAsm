import json,re,subprocess,tempfile
from pathlib import Path
ROOT=Path(__file__).resolve().parent.parent
records=[]
def add(asm,name=None):
    if name is None:
        name=asm.strip().split()[0].lower()
    records.append(dict(asm=asm,name=name))
regs=['eax','ecx','edx','ebx','esp','ebp','esi','edi']
regs16=['ax','cx','dx','bx','sp','bp','si','di']
regs8=['al','cl','dl','bl','ah','ch','dh','bh']
for width,rr in ((32,regs),(16,regs16),(8,regs8)):
    for i,reg in enumerate(rr):
        add(f'mov {reg}, {rr[(i+3)%8]}','mov')
        add(f'mov {reg}, {0x10+i}','mov')
        if width != 8:
            add(f'inc {reg}','inc')
            add(f'dec {reg}','dec')
        add(f'neg {reg}','neg')
        add(f'not {reg}','not')
        add(f'shl {reg}, 1','shl')
        add(f'sar {reg}, cl','sar')
for op in ['add','adc','sub','sbb','xor','or','and','cmp','test','xchg']:
    for i in range(8):
        add(f'{op} {regs[i]}, {regs[(i+1)%8]}',op)
        add(f'{op} {regs16[i]}, {regs16[(i+2)%8]}',op)
        add(f'{op} {regs8[i]}, {regs8[(i+3)%8]}',op)
for op in ['add','adc','sub','sbb','xor','or','and','cmp']:
    for i in range(8):
        add(f'{op} {regs[i]}, {0x30+i}',op)
        add(f'{op} {regs16[i]}, {0x31+i}',op)
for op in ['rol','ror','rcl','rcr','shl','shr','sar']:
    for reg in ['eax','ebx','ax','cl']:
        add(f'{op} {reg}, 3',op)
        add(f'{op} {reg}, cl',op)
for op in ['push','pop']:
    for reg in regs+regs16: add(f'{op} {reg}',op)
for op in ['mul','imul','div','idiv']:
    for reg in ['al','cl','ax','bx','eax','edx']: add(f'{op} {reg}',op)
for op in ['movzx','movsx']:
    for dst in ['eax','ecx','edx','ebx','ax','bx']:
        src='cl' if dst in ['ax','bx'] else 'dl'
        add(f'{op} {dst}, {src}',op)
    add(f'{op} eax, bx',op)
for op in ['cmpxchg','xadd','bt','bts','btr','btc','imul']:
    for dst,src in [('eax','ecx'),('ebx','edi'),('ax','cx')]: add(f'{op} {dst}, {src}',op)
for op in ['cmove','cmovne','cmovb','cmovae','cmovl','cmovge','cmovg']:
    for dest,src in [('eax','edx'),('ax','bx')]: add(f'{op} {dest}, {src}',op)
for op in ['sete','setne','setb','setae','setl','setge','setg']:
    for reg in ['al','dl','ah']: add(f'{op} {reg}',op)
for mem in ['[eax]','[ebp+4]','[ebx+ecx*2+0x24]','[esi+edi*4-0x10]','[0x12345678]','[eax+edx*8+0x1234]','[ebp+eax*2-0x40]']:
    for op in ['mov','add','sub','xor','cmp','and','or','test','xchg']:
        add(f'{op} dword ptr {mem}, eax',op)
        add(f'{op} eax, dword ptr {mem}',op)
    for op in ['inc','dec','neg','not']:
        add(f'{op} dword ptr {mem}',op)
    add(f'lea ecx, {mem}','lea')
    add(f'mov byte ptr {mem}, 0x7f','mov')
    add(f'mov word ptr {mem}, 0x2345','mov')
    add(f'add dword ptr {mem}, 0x7f','add')
    add(f'lock add dword ptr {mem}, ecx','add')
    add(f'lock inc dword ptr {mem}','inc')
    add(f'cmpxchg dword ptr {mem}, ecx','cmpxchg')
    add(f'xadd dword ptr {mem}, ecx','xadd')
    add(f'bt dword ptr {mem}, ecx','bt')
    add(f'bts dword ptr {mem}, ecx','bts')
    add(f'push dword ptr {mem}','push')
    add(f'pop dword ptr {mem}','pop')
    add(f'call dword ptr {mem}','call')
    add(f'jmp dword ptr {mem}','jmp')
    add(f'bound eax, qword ptr {mem}','bound')
for mem in ['[bx+si]','[bx+di+0x20]','[bp+si-0x10]','[bp+di+0x1234]','[si+4]','[di-16]','[0x3456]','[bp]']:
    for op in ['mov','add','sub','cmp','xor']:
        add(f'{op} eax, dword ptr {mem}',op)
    add(f'lea eax, {mem}','lea')
    add(f'mov dword ptr {mem}, ecx','mov')
    add(f'bound eax, qword ptr {mem}','bound')
for op in ['mov','add','xor','cmp','lea']:
    add(f'{op} eax, dword ptr fs:[ebx+edx*2+0x30]',op)
for asm,name in [('pusha','pushad'),('popa','popad'),('pushf','pushfd'),('popf','popfd'),('cbw','cbw'),('cwde','cwde'),('cwd','cwd'),('cdq','cdq'),('sahf','sahf'),('lahf','lahf'),('nop','nop'),('pause','pause'),('ret','ret'),('ret 16','ret'),('retf','retf'),('retf 8','retf'),('leave','leave'),('int3','int3'),('int 0x80','int'),('into','into'),('iret','iretd'),('clc','clc'),('stc','stc'),('cli','cli'),('sti','sti'),('cld','cld'),('std','std'),('push 0x12345678','push'),('push -1','push'),('enter 0x20, 1','enter'),('aam 10','aam'),('aad 10','aad'),('les eax, fword ptr [ebx]','les'),('lds ecx, fword ptr [eax]','lds'),('rep movsb','movsb'),('rep movsd','movsd'),('repne scasb','scasb'),('repne cmpsd','cmpsd')]: add(asm,name)
for op in ['add','adc','sub','sbb','xor','or','and','cmp','test']:
    add(f'{op} al, 0x17',op)
    add(f'{op} ax, 0x1234',op)
    add(f'{op} eax, 0x12345678',op)
for op in ['bt','bts','btr','btc']:
    for reg in ['eax','ebx','ax']:
        add(f'{op} {reg}, 3',op)
for asm,name in [('mov fs, ax','mov'),('mov es, ax','mov'),('mov ds, word ptr [eax]','mov'),('mov word ptr [ebx], fs','mov'),('push fs','push'),('pop fs','pop'),('push gs','push'),('pop gs','pop'),('rdtsc','rdtsc'),('rdmsr','rdmsr'),('rdpmc','rdpmc'),('wrmsr','wrmsr'),('cpuid','cpuid'),('sysenter','sysenter'),('sysexit','sysexit'),('hlt','hlt'),('cmc','cmc'),('wait','wait'),('xlat','xlat'),('rep insb','insb'),('rep outsb','outsb'),('in al, 0x80','in'),('in eax, dx','in'),('out dx, al','out'),('out 0x80, eax','out'),('nop dword ptr [eax]','nop')]:
    add(asm,name)
for reg in regs:
    add(f'bswap {reg}','bswap')
for asm,name in [('arpl word ptr [eax], bx','arpl'),('arpl ax, bx','arpl'),('push es','push'),('pop es','pop'),('push cs','push'),('push ss','push'),('pop ss','pop'),('push ds','push'),('pop ds','pop'),('daa','daa'),('das','das'),('aaa','aaa'),('aas','aas'),('jmp 0x23:0x12345678','jmp'),('call 0x23:0x12345678','call')]:
    add(asm,name)
for op in ['je','jne','jb','jae','ja','jbe','jl','jge','jg','jle','js','jns','jo','jno','jp','jnp','jmp','call','loop','loope','loopne','jecxz']:
    add(f'{op} case_{len(records)}' if op in ['loop','loope','loopne','jecxz'] else f'{op} case_0',op)
# local asm instruction strings use GNU assembler, use source not hardcoded hex
src='.intel_syntax noprefix\n.code32\n.text\n'
for i,c in enumerate(records): src+=f'case_{i}:\n  {c["asm"]}\n'
src+=f'case_{len(records)}:\n'
with tempfile.TemporaryDirectory() as td:
    p=Path(td); (p/'x32.s').write_text(src,encoding='ascii'); cmd=['as','--32','-o',str(p/'x32.o'),str(p/'x32.s')]
    v=subprocess.run(cmd,capture_output=True,text=True)
    if v.returncode:
        print(v.stderr[:14000]);raise SystemExit(v.returncode)
    subprocess.run(['objcopy','-O','binary','-j','.text',str(p/'x32.o'),str(p/'x32.bin')],check=True)
    sym=subprocess.run(['nm','-n',str(p/'x32.o')],check=True,capture_output=True,text=True).stdout
    positions={int(i):int(a,16) for a,i in re.findall(r'^([0-9a-f]+)\s+\w\s+case_(\d+)\s*$',sym,re.M)}
    assert len(positions)==len(records)+1,(len(positions),len(records))
    binary=(p/'x32.bin').read_bytes()
    for i,c in enumerate(records):
        b=binary[positions[i]:positions[i+1]]
        if len(b)>15: print('oversize',c);raise SystemExit(2)
        c['hex']=b.hex(' ')
        c['id']=i
    lines=subprocess.run(['objdump','-w','-d','-Mintel',str(p/'x32.o')],check=True,capture_output=True,text=True).stdout
    decoded={int(a,16):t for a,t in re.findall(r'^\s*([0-9a-f]+):\s+(?:[0-9a-f]{2}\s+)+([a-z0-9]+)\b',lines,re.M)}
    mismatches=[]
    for i,c in enumerate(records):
        actual=decoded.get(positions[i]); expected=c['name'];
        if actual!=expected: mismatches.append((i,c['asm'],expected,actual,c['hex']))
    print('gas cases',len(records),'mismatches objdump',len(mismatches))
    for m in mismatches[:35]:print(m)
    (ROOT/'Tools/disasm_x86_32_golden.json').write_text(json.dumps({'version':1,'mode':'x86-32','assembler':'GNU as --32','cases':records},indent=2)+'\n')
