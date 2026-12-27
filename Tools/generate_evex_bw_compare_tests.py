from __future__ import annotations

import argparse
import json
import subprocess
import tempfile
from pathlib import Path
from encoding_reference import assemble, pascal_operand, require, statement, tool

ROOT = Path(__file__).resolve().parents[1]
FIRST = 1845
OPS = ('vpcmpeqb','vpcmpeqw','vpcmpgtb','vpcmpgtw','vpcmpb','vpcmpub','vpcmpw','vpcmpuw')
GROUPS = ('BwKAllForms','BwKRegisterBanks','BwKMasks','BwKTupleBoundaries','BwKAddresses','BwKImmediateValues','BwKAliases')


def specs():
    instructions = json.loads((ROOT/'Tools/evex_db.json').read_bytes())['instructions']
    require(tuple(x['mnemonic'] for x in instructions[238:246]) == OPS, 'BW K-destination mnemonic IDs changed')
    return [(name, 238+n, FIRST+6*n, n>=4) for n,name in enumerate(OPS)]


def asm(name, bits, kind, imm=5, dest=5, src1=17, src2=31, mask=1, address='r13+r12*4+64', addr32=False):
    vector = {128:'xmm',256:'ymm',512:'zmm'}[bits]
    mem = {128:'xmmword',256:'ymmword',512:'zmmword'}[bits]
    dst = f'k{dest}' + (f'{{k{mask}}}' if mask else '')
    rm = f'{vector}{src2}' if kind==0 else f'{mem} ptr [{address}]'
    args = f'{dst}, {vector}{src1}, {rm}'
    if name in OPS[4:]: args += f', {imm}'
    return ('addr32 ' if addr32 else '')+f'{{evex}} {name} {args}'


def positives():
    groups = {g:[] for g in GROUPS}
    for name,_,first,has_imm in specs():
        for w,bits in enumerate((128,256,512)):
            for kind in (0,1):
                idx = first + 2*w + kind
                groups['BwKAllForms'].extend((asm(name,bits,kind,mask=m),idx) for m in (0,1,7))
                if kind == 1:
                    scale = bits//8
                    for d in (-129*scale,-128*scale,127*scale,128*scale,scale+1,-scale-1):
                        address='r13'+(f'+{d}' if d>=0 else str(d))
                        groups['BwKTupleBoundaries'].append((asm(name,bits,1,address=address),idx))
                    for address,addr32 in (('rax',False),('rip+64',False),('r12*8+508',False),('r13+r12*4+252',False)):
                        groups['BwKAddresses'].append((asm(name,bits,1,address=address,addr32=addr32),idx))
            for left,right in ((0,1),(7,15),(16,31),(31,16),(17,17)):
                groups['BwKRegisterBanks'].append((asm(name,bits,0,src1=left,src2=right),first+w*2))
            for dest,mask in ((0,0),(1,0),(7,0),(0,1),(5,2),(7,7)):
                groups['BwKMasks'].append((asm(name,bits,0,dest=dest,mask=mask),first+w*2))
            for left,right in ((0,0),(17,17),(31,31)):
                groups['BwKAliases'].append((asm(name,bits,0,src1=left,src2=right),first+w*2))
            if has_imm:
                groups['BwKImmediateValues'].extend((asm(name,bits,0,imm=v),first+w*2) for v in (0,1,2,5,7,8,31,127,128,255))
    return groups


def negatives():
    cases=[]
    for name,*_ in specs():
        b=f'{{evex}} {name} k1{{k2}}, zmm17, '
        imm=', 5' if name in OPS[4:] else ''
        choices={'wrong_vector':'xmm3','gpr':'rax','mask_as_source':'k3','broadcast':'byte ptr [rax]{1to64}', 'sae':'zmm3, {sae}', 'er':'zmm3, {rn-sae}', 'bad_dest':'zmm1, zmm17, zmm3', 'missing_source':'','wrong_mem':'xmmword ptr [rax]'}
        for title,tail in choices.items():
            if title=='bad_dest':text=f'{{evex}} {name} '+tail+imm
            elif title=='missing_source':text=f'{{evex}} {name} k1{{k2}}, zmm17'
            else:text=b+tail+imm
            cases.append({'name':name+'_'+title, 'asm':text})
    return cases


def check_negatives(cases,folder):
    for assembler in ('as','clang'):
        for case in cases:
            p=folder/'bad.s';p.write_text('.intel_syntax noprefix\n.text\n'+case['asm']+'\n')
            cmd=[tool('as'),'--64','--fatal-warnings',str(p),'-o',str(folder/'bad.o')] if assembler=='as' else [tool('clang'),'-c','-x','assembler',str(p),'-o',str(folder/'bad.o')]
            require(subprocess.run(cmd,capture_output=True).returncode != 0,f'{assembler} accepted invalid {case["name"]}')


def outputs(folder):
    groups=positives();flat=[case for rows in groups.values() for case in rows]
    codes=iter(assemble([text for text,_ in flat],folder,'evex_bw_compare'))
    meta=[f"  BwKNames: array[0..{len(OPS)-1}] of string = ({', '.join(repr(n) for n in OPS)});",f"  BwKIds: array[0..{len(OPS)-1}] of Integer = ({', '.join(str(238+i) for i in range(len(OPS)))});",f"  BwKFirst: array[0..{len(OPS)-1}] of Integer = ({', '.join(str(FIRST+6*i) for i in range(len(OPS)))});"]
    golden=[]
    for group,rows in groups.items():
        golden.append(f'procedure TEvexBwCompareTests.{group};')
        for i,(text,form) in enumerate(rows):
            if i%128==0:golden += [f'  procedure Part{i//128};','  begin']
            _,name,ops,opts=statement(text);code=next(codes)
            golden.append(f"    CheckBytes([{', '.join(f'${b:02X}' for b in code)}], Encode({form}, '{name}', [{', '.join(pascal_operand(op) for op in ops)}], O({opts['mask']})));" )
            if i%128==127 or i==len(rows)-1:golden+=['  end;','']
        golden+=['begin',*(f'  Part{i};' for i in range((len(rows)+127)//128)),'end;','']
    invalid={'version':1,'cases':negatives()};check_negatives(invalid['cases'],folder)
    def crlf(lines):return ('\r\n'.join(lines).rstrip('\r\n')+'\r\n').encode('utf-8')
    return {ROOT/'Tests/DUnitX/NativeAsm.Tests.EvexBwCompare.Data.inc':crlf(meta),ROOT/'Tests/DUnitX/NativeAsm.Tests.EvexBwCompare.Golden.inc':crlf(golden),ROOT/'Tests/References/evex_bw_compare_reference.s':('.intel_syntax noprefix\n.text\n'+''.join(f'bwk_{i:05d}:\n  {text}\n' for i,(text,_) in enumerate(flat))).encode('ascii'),ROOT/'Tests/References/evex_bw_compare_invalid.json':(json.dumps(invalid,indent=2)+'\n').encode('ascii')}


def main():
    parser=argparse.ArgumentParser();parser.add_argument('--check',action='store_true');args=parser.parse_args()
    with tempfile.TemporaryDirectory(prefix='nativeasm-bwk-') as tmp:
        for path,data in outputs(Path(tmp)).items():
            if args.check:require(path.exists() and path.read_bytes()==data,'Stale BW compare artifact: '+str(path))
            else:path.write_bytes(data)
    print(f'BW K compare: {len(OPS)} mnemonics / {len(OPS)*6} forms / {sum(map(len,positives().values()))} positive / {len(negatives())} negative; '+('reproducible' if args.check else 'generated'))


if __name__=='__main__':main()
