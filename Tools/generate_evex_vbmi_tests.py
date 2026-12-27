from __future__ import annotations
import argparse
import json
import subprocess
import tempfile
from pathlib import Path
from encoding_reference import assemble, statement, pascal_operand, require, tool

ROOT=Path(__file__).resolve().parents[1]
NAMES=('vpermb','vpermi2b','vpermt2b','vpcompressb','vpcompressw','vpexpandb','vpexpandw')
FIRST=(2055,2061,2067,2073,2079,2085,2091)
GROUPS=('BytesAllForms','BytesRegisterBanks','BytesMasks','BytesTupleEdges','BytesAddressing')
def entry(n,bits,kind,d=17,s=23,t=31,mask=2,zero=False,addr='r13+r12*4+64'):
    v={128:'xmm',256:'ymm',512:'zmm'}[bits]; size={128:'xmmword',256:'ymmword',512:'zmmword'}[bits]; name=NAMES[n]
    suffix=(f'{{k{mask}}}' if mask else '')+('{z}' if zero else '')
    if n < 3:
        rm=f'{v}{t}' if kind==0 else f'{size} ptr [{addr}]'
        return f'{{evex}} {name} {v}{d}{suffix}, {v}{s}, {rm}'
    if n in (3,4):
        dest=f'{v}{d}{suffix}' if kind==0 else f'{size} ptr [{addr}]'+(f'{{k{mask}}}' if mask else '')
        src=f'{v}{s}'
        return f'{{evex}} {name} {dest}, {src}'
    src=f'{v}{s}' if kind==0 else f'{size} ptr [{addr}]'
    return f'{{evex}} {name} {v}{d}{suffix}, {src}'
def positives():
    g={k:[] for k in GROUPS}
    for n in range(7):
        for bits in (128,256,512):
            for kind in range(2):
                f=FIRST[n]+(0 if bits==128 else 2 if bits==256 else 4)+kind
                g['BytesAllForms'].append((entry(n,bits,kind,mask=0),f))
                for d,s,t in ((0,1,2),(7,8,15),(16,31,17),(31,17,16)):
                    g['BytesRegisterBanks'].append((entry(n,bits,kind,d=d,s=s,t=t,mask=3),f))
                for mask,zero in ((1,False),(7,True)):
                    if kind==1 and n in (3,4) and zero: continue
                    g['BytesMasks'].append((entry(n,bits,kind,mask=mask,zero=zero),f))
                if kind==1:
                    scale=(2 if n in (4,6) else 1) if n>=3 else bits//8
                    for delta in (-129,-128,-127,-1,0,1,126,127,128):
                        g['BytesTupleEdges'].append((entry(n,bits,kind,addr=f'r13{scale*delta:+}'),f))
                    for addr in ('rax','rip+64','r12*8+504','r13+r12*4+252'):
                        g['BytesAddressing'].append((entry(n,bits,kind,addr=addr),f))
    return g
def negatives():
    cases=[]
    for n,name in enumerate(NAMES):
        cases.extend([
            dict(name=name+'_wrong_destination',asm=f'{{evex}} {name} k1, zmm2, zmm3' if n<3 else f'{{evex}} {name} k1, zmm2'),
            dict(name=name+'_invalid_mask',asm=f'{{evex}} {name} zmm1{{k8}}, zmm2, zmm3' if n<3 else f'{{evex}} {name} zmm1{{k8}}, zmm2'),
            dict(name=name+'_wrong_width',asm=f'{{evex}} {name} zmm1, ymm2, ymm3' if n<3 else f'{{evex}} {name} zmm1, ymm2'),
            dict(name=name+'_missing_source',asm=f'{{evex}} {name} zmm1' if n>=3 else f'{{evex}} {name} zmm1, zmm2'),
        ])
    for name in ('vpcompressb','vpcompressw'):
        cases.append(dict(name=name+'_store_zeroing',asm=f'{{evex}} {name} zmmword ptr [rax]{{k1}}{{z}}, zmm2'))
    return cases
def outputs(folder):
    groups=positives();rows=[v for g in groups.values() for v in g]
    refs=assemble([a for a,_ in rows],folder,'vbmi')
    data=["  VbmiNames: array[0..6] of string = ("+', '.join(repr(x) for x in NAMES)+');',
          '  VbmiFirst: array[0..6] of Integer = ('+', '.join(str(x) for x in FIRST)+');']
    gold=[];idx=0
    for method,cases in groups.items():
        gold.append(f'procedure TEvexVbmiTests.{method};')
        for i,(source,formid) in enumerate(cases):
            if i%90==0:gold.extend((f'  procedure Part{i//90};','  begin'))
            _,name,ops,opts=statement(source)
            code=refs[idx];idx+=1
            gold.append(f"    CheckBytes([{', '.join(f'${c:02X}' for c in code)}], Encode({formid}, '{name}', [{', '.join(pascal_operand(v) for v in ops)}], O({opts['mask']}, {str(opts['zero'])})));" )
            if i%90==89 or i==len(cases)-1:gold.extend(('  end;',''))
        gold.extend(('begin',*(f'  Part{n};' for n in range((len(cases)+89)//90)),'end;',''))
    bad=negatives()
    for name in ('as','clang'):
        for item in bad:
            a=folder/'negative.s'; a.write_text('.intel_syntax noprefix\n.text\n'+item['asm']+'\n',encoding='ascii')
            cmd=[tool('as'),'--64','--fatal-warnings',str(a),'-o',str(folder/'negative.o')] if name=='as' else [tool('clang'),'-c','-x','assembler',str(a),'-o',str(folder/'negative.o')]
            result=subprocess.run(cmd,capture_output=True,text=True,timeout=15)
            require(result.returncode!=0, f'{name} accepted {item["name"]}: {item["asm"]}')
    pas=lambda v: ('\r\n'.join(v).rstrip('\r\n')+'\r\n').encode('utf-8')
    assembly=('.intel_syntax noprefix\n.text\n'+''.join(f'vbmi_{i:05d}:\n  {src}\n' for i,(src,_) in enumerate(rows))).encode('ascii')
    return {ROOT/'Tests/DUnitX/NativeAsm.Tests.EvexVbmi.Data.inc':pas(data),
            ROOT/'Tests/DUnitX/NativeAsm.Tests.EvexVbmi.Golden.inc':pas(gold),
            ROOT/'Tests/References/evex_vbmi_reference.s':assembly,
            ROOT/'Tests/References/evex_vbmi_invalid.json':(json.dumps({'version':1,'cases':bad},indent=2)+'\n').encode('ascii')}
def main():
    p=argparse.ArgumentParser();p.add_argument('--check',action='store_true');args=p.parse_args()
    with tempfile.TemporaryDirectory(prefix='nativeasm-vbmi-') as td:
        for path,data in outputs(Path(td)).items():
            if args.check: require(path.is_file() and path.read_bytes()==data, f'VBMI generated file differs: {path}')
            else: path.parent.mkdir(parents=True,exist_ok=True);path.write_bytes(data)
    print(f'VBMI/VBMI2: 7 mnemonics / 42 forms / {sum(map(len,positives().values()))} positive / {len(negatives())} negatives: '+('reproducible' if args.check else 'generated'))
if __name__=='__main__':main()
