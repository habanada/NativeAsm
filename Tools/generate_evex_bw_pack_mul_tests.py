from __future__ import annotations

import argparse
import json
import subprocess
import tempfile
from pathlib import Path
from encoding_reference import assemble, pascal_operand, require, statement, tool

ROOT = Path(__file__).resolve().parents[1]
FIRST = 1755
GROUPS = ('PackAllForms','PackRegisterBanks','PackMasks','PackTupleBoundaries','PackAddresses','PackAliases')
OPS = ('vpmullw','vpmulhw','vpmulhuw','vpmulhrsw','vpmaddwd','vpmaddubsw','vpacksswb','vpackuswb','vpackssdw','vpackusdw','vpunpcklbw','vpunpcklwd','vpunpckhbw','vpunpckhwd','vpshufb')


def spec():
    db = json.loads((ROOT/'Tools/evex_db.json').read_bytes())
    names = [i['mnemonic'] for i in db['instructions']]
    require(tuple(names[223:238]) == OPS, 'BW pack/multiply mnemonic indices changed')
    return tuple((name,223+n,FIRST+n*6) for n,name in enumerate(OPS))


def asm(name, bits, kind, mask=1, zero=False, ids=(17,18,31), address='r13+r12*4+64', addr32=False):
    prefix={128:'xmm',256:'ymm',512:'zmm'}[bits]
    mem={128:'xmmword',256:'ymmword',512:'zmmword'}[bits]
    dst=f'{prefix}{ids[0]}' + (f'{{k{mask}}}' if mask else '') + ('{z}' if zero else '')
    src=f'{prefix}{ids[2]}' if kind == 0 else f'{mem} ptr [{address}]'
    return ('addr32 ' if addr32 else '')+f'{{evex}} {name} {dst}, {prefix}{ids[1]}, {src}'


def positives():
    groups = {key:[] for key in GROUPS}
    for name,n,first in spec():
        for w,bits in enumerate((128,256,512)):
            for kind in (0,1):
                idx=first+w*2+kind
                for mask,zero in ((0,False),(1,False),(7,True)):
                    groups['PackAllForms'].append((asm(name,bits,kind,mask,zero),idx))
                for mask,zero in ((1,False),(7,False),(1,True),(7,True)):
                    groups['PackMasks'].append((asm(name,bits,kind,mask,zero),idx))
            for i in (0,7,15,16,23,31):
                groups['PackRegisterBanks'].append((asm(name,bits,0,3,True,(i,(i+11)%32,(i*7+3)%32)),first+w*2))
            scale=bits//8
            for disp in (-129*scale,-128*scale,127*scale,128*scale,scale+1,-scale-1):
                address='r13'+(f'+{disp}' if disp>=0 else str(disp))
                groups['PackTupleBoundaries'].append((asm(name,bits,1,3,True,address=address),first+w*2+1))
            for address,addr32 in (('rip+64',False),('r12*4+64',False),('r13d+r12d*8+508',False),('rax',False)):
                groups['PackAddresses'].append((asm(name,bits,1,7,False,address=address,addr32=addr32),first+w*2+1))
            for ids in ((0,0,0),(31,31,31),(17,17,2),(17,2,17)):
                groups['PackAliases'].append((asm(name,bits,0,1,False,ids),first+w*2))
    return groups


def negatives():
    result=[]
    for name,_,_ in spec():
        b='{evex} '+name+' zmm1{k1}, zmm2, '
        cases={
            'wrong_vector':'xmm3',
            'gpr_source':'rax',
            'mask_source':'k2',
            'broadcast':'word ptr [rax]{1to32}',
            'sae':'zmm3, {sae}',
            'er':'zmm3, {rn-sae}',
            'extra_operand':'zmm3, zmm4',
            'invalid_mask':'zmm3{k8}'
        }
        for kind,tail in cases.items():
            text=b+tail
            if kind == 'invalid_mask':text='{evex} '+name+' zmm1{k8}, zmm2, zmm3'
            result.append({'name':name+'_'+kind,'asm':text})
    return result


def check_negatives(cases, folder):
    for assembler in ('as','clang'):
        rejects=0
        for group in range(0,len(cases),32):
            for case in cases[group:group+32]:
                text='.intel_syntax noprefix\n.text\n'+case['asm']+'\n'
                path=folder/'invalid.s';path.write_text(text)
                cmd=[tool('as'),'--64','--fatal-warnings',str(path),'-o',str(folder/'invalid.o')] if assembler=='as' else [tool('clang'),'-c','-x','assembler',str(path),'-o',str(folder/'invalid.o')]
                if subprocess.run(cmd,capture_output=True).returncode != 0:rejects+=1
                else:raise ValueError(f'{assembler} accepted invalid {case["name"]}')
        require(rejects==len(cases),'Negative coverage incomplete')


def outputs(folder):
    groups=positives()
    flat=[item for group in groups.values() for item in group]
    statements=[s for s,_ in flat]
    codes=iter(assemble(statements,folder,'evex_bw_pack_mul'))
    meta=[f"  PackNames: array[0..{len(OPS)-1}] of string = ({', '.join(repr(x) for x in OPS)});",
          f"  PackMnemonicIds: array[0..{len(OPS)-1}] of Integer = ({', '.join(str(223+i) for i in range(len(OPS)))});",
          f"  PackFirstForms: array[0..{len(OPS)-1}] of Integer = ({', '.join(str(FIRST+i*6) for i in range(len(OPS)))});"]
    golden=[]
    for group,rows in groups.items():
        golden.append(f'procedure TEvexBwPackMulTests.{group};')
        for i,(text,form) in enumerate(rows):
            if i%128 == 0:golden += [f'  procedure Part{i//128};','  begin']
            _, name, ops, opts=statement(text)
            value=next(codes)
            golden.append(f"    CheckBytes([{', '.join(f'${b:02X}' for b in value)}], Encode({form}, '{name}', [{', '.join(pascal_operand(op) for op in ops)}], O({opts['mask']}, {str(opts['zero'])})));" )
            if i%128==127 or i==len(rows)-1:golden+=['  end;','']
        golden+=['begin',*(f'  Part{i};' for i in range((len(rows)+127)//128)),'end;','']
    invalid={'version':1,'cases':negatives()}
    check_negatives(invalid['cases'],folder)
    def crlf(lines):return ('\r\n'.join(lines).rstrip('\r\n')+'\r\n').encode('utf-8')
    return {
        ROOT/'Tests/DUnitX/NativeAsm.Tests.EvexBwPackMul.Data.inc':crlf(meta),
        ROOT/'Tests/DUnitX/NativeAsm.Tests.EvexBwPackMul.Golden.inc':crlf(golden),
        ROOT/'Tests/References/evex_bw_pack_mul_reference.s':('.intel_syntax noprefix\n.text\n'+''.join(f'bw_{i:05d}:\n  {s}\n' for i,s in enumerate(statements))).encode('ascii'),
        ROOT/'Tests/References/evex_bw_pack_mul_invalid.json':(json.dumps(invalid,indent=2)+'\n').encode('ascii')
    }


def main():
    parser=argparse.ArgumentParser();parser.add_argument('--check',action='store_true');args=parser.parse_args()
    with tempfile.TemporaryDirectory(prefix='nativeasm-bw-') as temp:
        for path,data in outputs(Path(temp)).items():
            if args.check:require(path.exists() and path.read_bytes()==data,'BW reference artifact is stale: '+str(path))
            else:path.write_bytes(data)
    print(f'BW pack/multiply: {len(OPS)} mnemonics / {len(OPS)*6} forms / {sum(map(len,positives().values()))} positive / {len(negatives())} negative references; '+('reproducible' if args.check else 'generated'))


if __name__=='__main__':main()
