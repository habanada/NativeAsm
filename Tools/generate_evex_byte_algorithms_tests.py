from __future__ import annotations
import argparse
import json
import tempfile
import subprocess
from pathlib import Path
from encoding_reference import assemble, pascal_operand, require, statement, tool

ROOT = Path(__file__).resolve().parents[1]
NAMES = ('vpbroadcastb', 'vpbroadcastw', 'vpbroadcastd', 'vpbroadcastq', 'vpabsb', 'vpabsw', 'vpabsd', 'vpabsq')
ELEMENTS = (8, 16, 32, 64, 8, 16, 32, 64)
COUNTS = (6, 6, 6, 6, 6, 6, 9, 9)
FIRST = (2001, 2007, 2013, 2019, 2025, 2031, 2037, 2046)
GROUPS = ('BytesAllForms', 'BytesRegisterBanks', 'BytesMasks', 'BytesTupleEdges', 'BytesAddressing')

def form(n, bits, kind):
    return FIRST[n] + {128: 0, 256: 1, 512: 2}[bits] * (COUNTS[n] // 3) + kind

def asm(n, bits, kind, d=17, s=31, mask=3, zero=False, addr='r13+r12*4+64'):
    name = NAMES[n]
    vec = {128: 'xmm', 256: 'ymm', 512: 'zmm'}[bits]
    mod = (f'{{k{mask}}}' if mask else '') + ('{z}' if zero else '')
    if n < 4:
        source = f'xmm{s}' if kind == 0 else f'{"byte" if ELEMENTS[n]==8 else "word" if ELEMENTS[n]==16 else "dword" if ELEMENTS[n]==32 else "qword"} ptr [{addr}]'
    else:
        source = f'{vec}{s}' if kind == 0 else f'{vec}word ptr [{addr}]' if False else f'{ {128: "xmmword",256:"ymmword",512:"zmmword"}[bits]} ptr [{addr}]' if kind == 1 else f'{"dword" if n == 6 else "qword"} ptr [{addr}]{{1to{bits//ELEMENTS[n]}}}'
    return f'{{evex}} {name} {vec}{d}{mod}, {source}'

def positives():
    groups = {group: [] for group in GROUPS}
    for n in range(8):
        for bits in (128, 256, 512):
            for kind in range(COUNTS[n] // 3):
                idx = form(n, bits, kind)
                groups['BytesAllForms'].append((asm(n, bits, kind, mask=0), idx))
                for mask, zero in ((1, False), (7, True)):
                    groups['BytesMasks'].append((asm(n, bits, kind, mask=mask, zero=zero), idx))
                for d, s in ((0,1), (7,8), (16,31), (31,17)):
                    groups['BytesRegisterBanks'].append((asm(n,bits,kind,d=d,s=s,mask=1),idx))
                if kind != 0:
                    scale = ELEMENTS[n]//8 if n < 4 or kind == 2 else bits//8
                    for delta in (-129,-128,-1,0,1,127,128):
                        groups['BytesTupleEdges'].append((asm(n,bits,kind,addr=f'r13{delta*scale:+}'),idx))
                    for addr in ('rax','rip+64','r12*8+504','r13+r12*4+252'):
                        groups['BytesAddressing'].append((asm(n,bits,kind,addr=addr),idx))
    return groups

def negatives():
    bad=[]
    for n,name in enumerate(NAMES):
        for key,src in (
            ('wrong_destination',f'{{evex}} {name} k1, xmm2'),
            ('wrong_register_width',f'{{evex}} {name} zmm1, ymm2'),
            ('missing_source',f'{{evex}} {name} zmm1'),
            ('extra_operand',f'{{evex}} {name} zmm1, zmm2, zmm3'),
            ('invalid_mask',f'{{evex}} {name} zmm1{{k8}}, zmm2'),
        ):
            bad.append(dict(name=name+'_'+key,asm=src))
    for n in range(4):
        name=NAMES[n]
        bad.append(dict(name=name+'_incorrect_memory',asm=f'{{evex}} {name} zmm1, zmmword ptr [rax]'))
        bad.append(dict(name=name+'_broadcast_decorator',asm=f'{{evex}} {name} zmm1, dword ptr [rax]{{1to16}}'))
    for n in (4,5):
        name=NAMES[n]
        bad.append(dict(name=name+'_broadcast_decorator',asm=f'{{evex}} {name} zmm1, dword ptr [rax]{{1to16}}'))
    return bad

def outputs(folder):
    groups=positives()
    rows=[row for values in groups.values() for row in values]
    reference=assemble([source for source,_ in rows],folder,'byte_algorithms')
    data=[f"  ByteNames: array[0..7] of string = ({', '.join(repr(v) for v in NAMES)});",
          f"  ByteMnemonicIds: array[0..7] of Integer = ({', '.join(str(v) for v in range(265,273))});",
          f"  ByteFirst: array[0..7] of Integer = ({', '.join(str(v) for v in FIRST)});",
          f"  ByteCounts: array[0..7] of Integer = ({', '.join(str(v) for v in COUNTS)});"]
    golden=[];idx=0
    for method,values in groups.items():
        golden.append(f'procedure TEvexByteAlgorithmsTests.{method};')
        for i,(source,formid) in enumerate(values):
            if i%100==0:golden.extend((f'  procedure Part{i//100};','  begin'))
            _,name,operands,opts=statement(source)
            code=reference[idx];idx+=1
            golden.append(f"    CheckBytes([{', '.join(f'${v:02X}' for v in code)}], Encode({formid}, '{name}', [{', '.join(pascal_operand(op) for op in operands)}], O({opts['mask']}, {str(opts['zero'])}, {str(opts['broadcast'])})));")
            if i%100==99 or i==len(values)-1:golden.extend(('  end;',''))
        golden.extend(('begin',*(f'  Part{k};' for k in range((len(values)+99)//100)),'end;',''))
    bad=negatives()
    for which in ('as','clang'):
        for entry in bad:
            src=folder/'invalid.s'; src.write_text('.intel_syntax noprefix\n.text\n'+entry['asm']+'\n')
            out=folder/'invalid.o'
            cmd=[tool('as'),'--64','--fatal-warnings',str(src),'-o',str(out)] if which=='as' else [tool('clang'),'-c','-x','assembler',str(src),'-o',str(out)]
            proc=subprocess.run(cmd,capture_output=True,text=True)
            require(proc.returncode!=0,f'{which} accepted negative {entry["name"]}: {entry["asm"]}')
    pas=lambda a: ('\r\n'.join(a).rstrip('\r\n')+'\r\n').encode('utf-8')
    src=('.intel_syntax noprefix\n.text\n'+''.join(f'bytealg_{i:05d}:\n  {source}\n' for i,(source,_) in enumerate(rows))).encode('ascii')
    return {ROOT/'Tests/DUnitX/NativeAsm.Tests.EvexByteAlgorithms.Data.inc':pas(data),ROOT/'Tests/DUnitX/NativeAsm.Tests.EvexByteAlgorithms.Golden.inc':pas(golden),ROOT/'Tests/References/evex_byte_algorithms_reference.s':src,ROOT/'Tests/References/evex_byte_algorithms_invalid.json':(json.dumps({'version':1,'cases':bad},indent=2)+'\n').encode('ascii')}

def main():
    a=argparse.ArgumentParser();a.add_argument('--check',action='store_true');args=a.parse_args()
    with tempfile.TemporaryDirectory(prefix='nativeasm-bytealg-') as td:
        artifacts=outputs(Path(td))
        for path,content in artifacts.items():
            if args.check:require(path.is_file() and path.read_bytes()==content,'Stale byte algorithm output: '+str(path))
            else:path.parent.mkdir(parents=True,exist_ok=True);path.write_bytes(content)
    print(f'Byte algorithms: 8 mnemonics / 54 forms / {sum(map(len,positives().values()))} positive / {len(negatives())} negatives; '+('reproducible' if args.check else 'generated'))
if __name__=='__main__':main()
