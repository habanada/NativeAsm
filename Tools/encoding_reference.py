from __future__ import annotations

import re
import shutil
import subprocess
from pathlib import Path

GP64 = ['rax', 'rcx', 'rdx', 'rbx', 'rsp', 'rbp', 'rsi', 'rdi'] + [f'r{i}' for i in range(8, 32)]
GP32 = ['eax', 'ecx', 'edx', 'ebx', 'esp', 'ebp', 'esi', 'edi'] + [f'r{i}d' for i in range(8, 32)]
SIZES = {'byte': 8, 'word': 16, 'dword': 32, 'qword': 64, 'xmmword': 128, 'ymmword': 256, 'zmmword': 512}


def require(ok: bool, message: str) -> None:
    if not ok:
        raise ValueError(message)


def run(args: list[str], **kwargs) -> subprocess.CompletedProcess:
    result = subprocess.run(args, capture_output=True, text=True, timeout=120, **kwargs)
    require(result.returncode == 0, f'{args[0]} exited {result.returncode}\n{result.stdout}\n{result.stderr}')
    return result


def tool(name: str) -> str:
    result = shutil.which(name)
    require(result is not None, f'Missing tool: {name}')
    return str(result)


def reg(value: str) -> tuple[str, int, int]:
    if value in GP64:
        return 'G', GP64.index(value), 64
    if value in GP32:
        return 'G', GP32.index(value), 32
    match = re.fullmatch(r'(xmm|ymm|zmm)(\d+)', value)
    if match:
        return 'V', int(match[2]), {'xmm': 128, 'ymm': 256, 'zmm': 512}[match[1]]
    match = re.fullmatch(r'k(\d+)', value)
    if match:
        return 'K', int(match[1]), 64
    raise ValueError(f'Unsupported reference register: {value}')


def operand(value: str, address_bits: int = 0, default_memory_bits: int = 0) -> str:
    value = value.strip()
    if '[' not in value:
        if re.fullmatch(r'-?(?:0x[0-9a-fA-F]+|\d+)', value):
            return f'I:{int(value, 0) if value.lower().startswith(("0x", "-0x")) else int(value)}'
        kind, idx, width = reg(value)
        return f'{kind}:{idx}:{width}'
    match = re.fullmatch(r'(?:(\w+) ptr )?\[([^]]+)\]', value)
    require(match is not None, f'Unsupported reference operand: {value}')
    size = SIZES[match[1]] if match[1] else default_memory_bits
    require(size in SIZES.values(), f'Unknown memory width: {value}')
    base, index_kind, index, index_width, scale, disp, rip = -1, 'N', -1, 0, 1, 0, 0
    bits = address_bits
    terms = re.findall(r'[+-]?[^+-]+', match[2].replace(' ', ''))
    for term in terms:
        term = term.removeprefix('+')
        if re.fullmatch(r'-?(?:0x[0-9a-fA-F]+|\d+)', term):
            disp += int(term, 0) if 'x' in term else int(term)
        elif term == 'rip':
            rip = 1
            bits = 64
        else:
            parts = term.split('*')
            kind, idx, width = reg(parts[0])
            if kind == 'G':
                require(bits in (0, width), f'Address width conflict: {value}')
                bits = width
            if len(parts) == 1 and kind == 'G' and base < 0:
                base = idx
            else:
                require(index_kind == 'N', f'Multiple index operands: {value}')
                index_kind, index, index_width = kind, idx, width
                scale = int(parts[1]) if len(parts) == 2 else 1
    return f'M:{size}:{bits or 64}:{base}:{index_kind}:{index}:{index_width}:{scale}:{disp}:{rip}'


def statement(value: str, default_memory_bits: int = 0) -> tuple[str, str, list[str], dict]:
    text = value.strip()
    bits = 32 if text.startswith('addr32 ') else 0
    text = text.removeprefix('addr32 ').removeprefix('{evex} ')
    mnemonic, args = text.split(' ', 1)
    mask = re.findall(r'\{k(\d+)\}', args)
    rounding = re.findall(r'\{(r[nudz]-sae)\}', args)
    options = dict(mask=int(mask[0]) if mask else 0, zero='{z}' in args, broadcast='{1to' in args,
                   rounding={'rn-sae': 1, 'rd-sae': 2, 'ru-sae': 3, 'rz-sae': 4}.get(rounding[0] if rounding else '', 0), sae='{sae}' in args)
    clean = re.sub(r'\{[^}]+\}', '', args)
    ops = [operand(v, bits, default_memory_bits) for v in clean.split(',') if v.strip()]
    family = 'K' if mnemonic.startswith('k') else 'E'
    if family == 'K':
        require(not mask and not any(options.values()), 'Opmask operation cannot have EVEX decorators')
        request = '|'.join([family, mnemonic, ';'.join(ops)])
    else:
        request = '|'.join([family, mnemonic, str(options['mask']), str(int(options['zero'])), str(int(options['broadcast'])), str(options['rounding']), str(int(options['sae'])), ';'.join(ops)])
    return request, mnemonic, ops, options


def pascal_operand(token: str) -> str:
    parts = token.split(':')
    if parts[0] == 'I':
        return f'TX86Operand.ImmOp({parts[1]})'
    if parts[0] != 'M':
        kind, idx, width = parts
        if kind == 'K':
            register = f'TX86RegisterRef.Mask({idx})'
        else:
            register = f'TX86RegisterRef.{"Vec" if kind == "V" else "Gp"}({idx}, xrw{width})'
        return f'TX86Operand.RegOp({register})'
    _, size, bits, base, ik, index, iw, scale, disp, rip = parts
    if rip == '1':
        address = f'TX86Address.Rip({disp})'
    elif base == '-1' and ik == 'N':
        address = f'TX86Address.Absolute({disp}, xas{bits})'
    else:
        regs = []
        if base != '-1':
            regs.append(f'TX86RegisterRef.Gp({base}, xrw{bits})')
        if ik != 'N':
            regs.append(f'TX86RegisterRef.{"Vec" if ik == "V" else "Gp"}({index}, xrw{iw})')
        if base != '-1' and ik == 'N':
            address = f'TX86Address.BaseDisp({regs[0]}, {disp}, xas{bits})'
        else:
            method = 'IndexOnly' if base == '-1' else 'BaseIndex'
            address = f'TX86Address.{method}({", ".join(regs)}, xs{scale}, {disp}, xas{bits})'
    return f'TX86Operand.MemOp(TX86MemoryOperand.Create({address}, xms{size}))'


def assemble(statements: list[str], folder: Path, stem: str = 'references') -> list[bytes]:
    source = '.intel_syntax noprefix\n.text\n' + ''.join(f'case_{i:05d}:\n  {s}\n' for i, s in enumerate(statements)) + f'case_{len(statements):05d}:\n'
    path = folder / f'{stem}.s'
    path.write_text(source, encoding='ascii')
    outputs = []
    offsets = []
    for name in ('as', 'clang', 'gcc'):
        obj, binary = folder / f'{stem}_{name}.o', folder / f'{stem}_{name}.bin'
        command = [tool('as'), '--64', '--fatal-warnings', str(path), '-o', str(obj)] if name == 'as' else [tool(name), '-c', '-x', 'assembler', str(path), '-o', str(obj)]
        run(command)
        run([tool('objcopy'), '-O', 'binary', '--only-section=.text', str(obj), str(binary)])
        require('R_X86_64_' not in run([tool('objdump'), '-r', str(obj)]).stdout, 'Unexpected relocation')
        require('(bad)' not in run([tool('objdump'), '-d', '-Mintel', str(obj)]).stdout, 'Undecodable reference')
        outputs.append(binary.read_bytes())
        if name == 'as':
            symbols = dict((int(i), int(offset, 16)) for offset, i in re.findall(r'^([0-9a-fA-F]+)\s+\w\s+case_(\d+)$', run([tool('nm'), '-n', str(obj)]).stdout, re.M))
            require(len(symbols) == len(statements) + 1, 'Missing assembly reference labels')
            offsets = [symbols[i] for i in range(len(statements)+1)]
    require(outputs[0] == outputs[1] == outputs[2], 'GNU as / Clang / GCC reference mismatch')
    return [outputs[0][a:b] for a, b in zip(offsets, offsets[1:])]
