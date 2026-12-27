from __future__ import annotations
import argparse
import json
import subprocess
import tempfile
from pathlib import Path
from encoding_reference import assemble, statement, pascal_operand, require, tool

ROOT = Path(__file__).resolve().parents[1]
NAMES = ('vpshldw','vpshldd','vpshldq','vpshrdw','vpshrdd','vpshrdq','vpshldvw','vpshldvd','vpshldvq','vpshrdvw','vpshrdvd','vpshrdvq')
FIRST = (2097,2103,2112,2121,2127,2136,2145,2151,2160,2169,2175,2184)
GROUPS = ('BytesAllForms','BytesRegisterBanks','BytesMasks','BytesTupleEdges','BytesAddressing','BytesImmediate')

def kind_count(n): return 2 if n % 3 == 0 else 3

def formid(n, width, kind): return FIRST[n] + width * kind_count(n) + kind

def entry(n, width, kind, dest=17, src=23, rm=31, mask=2, zero=False, addr='r13+r12*4+64', imm=27):
    bits=(128,256,512)[width]; v=('xmm','ymm','zmm')[width]; size=('xmmword','ymmword','zmmword')[width]
    suffix=(f'{{k{mask}}}' if mask else '')+('{z}' if zero else '')
    if kind == 0: operand=f'{v}{rm}'
    elif kind == 1: operand=f'{size} ptr [{addr}]'
    else: operand=f'{"dword" if n%3==1 else "qword"} ptr [{addr}]{{1to{bits // (32 if n%3==1 else 64)}}}'
    tail=f', {imm}' if n < 6 else ''
    return f'{{evex}} {NAMES[n]} {v}{dest}{suffix}, {v}{src}, {operand}{tail}'

def positives():
    groups={key:[] for key in GROUPS}
    for n in range(12):
        for width in range(3):
            for kind in range(kind_count(n)):
                f=formid(n,width,kind)
                groups['BytesAllForms'].append((entry(n,width,kind,mask=0),f))
                for dest,src,rm in ((0,1,2),(7,8,15),(16,31,17),(31,17,16)):
                    groups['BytesRegisterBanks'].append((entry(n,width,kind,dest=dest,src=src,rm=rm,mask=3),f))
                for mask,zero in ((1,False),(7,True)):
                    groups['BytesMasks'].append((entry(n,width,kind,mask=mask,zero=zero),f))
                if kind:
                    scale=(width+1)*16 if kind==1 else (4 if n%3==1 else 8)
                    if kind == 1: scale=(128,256,512)[width]//8
                    for delta in (-129,-128,-127,-1,0,1,126,127,128):
                        groups['BytesTupleEdges'].append((entry(n,width,kind,addr=f'r13{scale*delta:+}'),f))
                    for addr in ('rax','rip+64','r12*8+504','r13+r12*4+252'):
                        groups['BytesAddressing'].append((entry(n,width,kind,addr=addr),f))
                if n < 6:
                    for imm in (0,1,15,16,31,32,63,64,127,128,255):
                        groups['BytesImmediate'].append((entry(n,width,kind,mask=1,imm=imm),f))
    return groups

def negatives():
    cases=[]
    for n,name in enumerate(NAMES):
        imm=', 3' if n<6 else ''
        cases.extend([
            dict(name=name+'_wrong_target',asm=f'{{evex}} {name} k1, zmm2, zmm3{imm}'),
            dict(name=name+'_wrong_vector_width',asm=f'{{evex}} {name} zmm1, ymm2, zmm3{imm}'),
            dict(name=name+'_invalid_mask',asm=f'{{evex}} {name} zmm1{{k8}}, zmm2, zmm3{imm}'),
            dict(name=name+'_missing_operand',asm=f'{{evex}} {name} zmm1, zmm2'),
            dict(name=name+'_word_broadcast' if n%3==0 else name+'_wrong_broadcast',asm=f'{{evex}} {name} zmm1{{k1}}, zmm2, {"word" if n%3==0 else "byte"} ptr [rax]{{1to32}}{imm}'),
        ])
    return cases

def outputs(folder):
    groups=positives(); rows=[value for cases in groups.values() for value in cases]
    refs=assemble([asm for asm,_ in rows],folder,'vbmi2_shift')
    data=['  ShiftNames: array[0..11] of string = ('+', '.join(repr(x) for x in NAMES)+');',
          '  ShiftFirst: array[0..11] of Integer = ('+', '.join(str(x) for x in FIRST)+');']
    gold=[];idx=0
    for method,cases in groups.items():
        gold.append(f'procedure TEvexVbmi2ShiftTests.{method};')
        for i,(source,form) in enumerate(cases):
            if i%80==0: gold.extend((f'  procedure Part{i//80};','  begin'))
            _,name,ops,opts=statement(source); code=refs[idx];idx+=1
            gold.append(f"    CheckBytes([{', '.join(f'${c:02X}' for c in code)}], Encode({form}, '{name}', [{', '.join(pascal_operand(v) for v in ops)}], O({opts['mask']}, {str(opts['zero'])}, {str(opts['broadcast'])})));" )
            if i%80==79 or i==len(cases)-1: gold.extend(('  end;',''))
        gold.extend(('begin',*(f'  Part{n};' for n in range((len(cases)+79)//80)),'end;',''))
    bad=negatives()
    for assembler in ('as','clang'):
        for item in bad:
            a=folder/'negative.s'; a.write_text('.intel_syntax noprefix\n.text\n'+item['asm']+'\n',encoding='ascii')
            cmd=[tool('as'),'--64','--fatal-warnings',str(a),'-o',str(folder/'negative.o')] if assembler=='as' else [tool('clang'),'-c','-x','assembler',str(a),'-o',str(folder/'negative.o')]
            p=subprocess.run(cmd,capture_output=True,text=True,timeout=15)
            require(p.returncode!=0,f'{assembler} accepted {item["name"]}: {item["asm"]}')
    pas=lambda v: ('\r\n'.join(v).rstrip('\r\n')+'\r\n').encode('utf-8')
    assembly=('.intel_syntax noprefix\n.text\n'+''.join(f'vbmi2_shift_{i:05d}:\n  {src}\n' for i,(src,_) in enumerate(rows))).encode('ascii')
    return {ROOT/'Tests/DUnitX/NativeAsm.Tests.EvexVbmi2Shift.Data.inc':pas(data),
            ROOT/'Tests/DUnitX/NativeAsm.Tests.EvexVbmi2Shift.Golden.inc':pas(gold),
            ROOT/'Tests/References/evex_vbmi2_shift_reference.s':assembly,
            ROOT/'Tests/References/evex_vbmi2_shift_invalid.json':(json.dumps({'version':1,'cases':bad},indent=2)+'\n').encode('ascii')}

def main():
    parser=argparse.ArgumentParser(); parser.add_argument('--check',action='store_true'); args=parser.parse_args()
    with tempfile.TemporaryDirectory(prefix='nativeasm-vbmi2-shift-') as td:
        for path,data in outputs(Path(td)).items():
            if args.check: require(path.is_file() and path.read_bytes()==data,f'VBMI2 shift output differs: {path}')
            else: path.parent.mkdir(parents=True,exist_ok=True);path.write_bytes(data)
    print(f'VBMI2 shift: {len(NAMES)} mnemonics / {sum(3*kind_count(n) for n in range(12))} forms / {sum(map(len,positives().values()))} positives / {len(negatives())} negatives: '+('reproducible' if args.check else 'generated'))

if __name__=='__main__':main()
