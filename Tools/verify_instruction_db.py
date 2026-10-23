#!/usr/bin/env python3
"""Verify the checked-in generated Pascal instruction database.

This does not require Delphi. It regenerates in-memory from isa_x86.json and
checks important mapping invariants discovered during the V2/V3 audit.
"""
from __future__ import annotations

import hashlib
import json
import subprocess
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROOT = HERE.parent
sys.path.insert(0, str(HERE))
import generate_instruction_db as gen  # noqa: E402

SRC = HERE / "isa_x86.json"
OUT = ROOT / "Source" / "NativeAsm.InstructionDB.Generated.pas"
REPORT = HERE / "instruction_db_report.json"


def require(cond: bool, msg: str) -> None:
    if not cond:
        raise AssertionError(msg)


def first(forms, pred, desc):
    for f in forms:
        if pred(f):
            return f
    raise AssertionError(f"missing expected form: {desc}")


def main() -> int:
    raw = SRC.read_bytes()
    db = json.loads(raw.decode("utf-8"))
    forms = gen.source_forms(db)
    source_hash = hashlib.sha256(raw).hexdigest()

    # Generated Pascal must be byte-for-byte current.
    expected = gen.render(forms, source_hash)
    require(OUT.read_text(encoding="utf-8") == expected,
            "generated Pascal DB is stale; rerun generate_instruction_db.py")

    require(len(forms) == 619, f"unexpected form count: {len(forms)}")
    legacy = forms[:613]
    extended = forms[613:]
    require(all(not f.extended for f in legacy), "extended form leaked into legacy ordinal range")
    require(all(f.extended for f in extended), "extended form missing extended marker")
    require([f.mnemonic for f in extended] == ["pushp", "adcx", "adcx", "vpsadbw", "vpsadbw", "vpsadbw"],
            "unexpected extended form order")
    require([f.expanded_width for f in extended] == [0, 32, 64, 0, 0, 0],
            "unexpected extended width expansion")
    require([f.vector_width for f in extended] == [0, 0, 0, 128, 256, 512],
            "unexpected extended vector-width expansion")

    for f in legacy:
        exts = set(f.group_ext) | set(f.record_ext)
        require("APX_F" not in exts and "AVX512_BW" not in exts,
                f"extended ISA leaked into legacy form {f.source_signature}")
        upper_op = f.source_op.upper()
        for bad in ("EVEX", "VEX", "REX2", "NO67"):
            require(bad not in upper_op, f"{bad} leaked into legacy form {f.source_signature}")

    pushp, adcx32, adcx64, vps128, vps256, vps512 = extended
    require("APX_F" in (set(pushp.group_ext) | set(pushp.record_ext)) and "REX2" in pushp.source_op.upper(),
            "PUSHP REX2 source mapping is wrong")
    for f in (adcx32, adcx64):
        require("ADX" in (set(f.group_ext) | set(f.record_ext)) and "EVEX" in f.source_op.upper() and f.enc.nd,
                "ADCX APX-NDD source mapping is wrong")
    for f in (vps128, vps256, vps512):
        require("AVX512_BW" in (set(f.group_ext) | set(f.record_ext)) and "EVEX" in f.source_op.upper(),
                "VPSADBW EVEX source mapping is wrong")

    # r8 source constraints must remain high/low capable at descriptor level.
    r8_add = first(forms,
        lambda f: f.mnemonic == "add" and any(o.reg == "r8" for o in f.operands),
        "ADD r8 form")
    require(any(o.reg == "r8" for o in r8_add.operands), "r8 source constraint was rewritten")

    adc64 = first(forms, lambda f: f.mnemonic == "adc" and len(f.operands) == 2 and f.operands[0].reg == "r64", "adc r64 form")
    sbb64 = first(forms, lambda f: f.mnemonic == "sbb" and len(f.operands) == 2 and f.operands[0].reg == "r64", "sbb r64 form")
    mul64 = first(forms, lambda f: f.mnemonic == "mul" and any(o.reg == "r64" or o.mem == "m64" for o in f.operands), "mul r64/m64 form")
    require(adc64.native_support in ("partial", "yes"), "ADC r64 Native support metadata missing")
    require(sbb64.native_support in ("partial", "yes"), "SBB r64 Native support metadata missing")
    require(mul64.native_support in ("partial", "yes"), "MUL r64/m64 Native support metadata missing")
    for mnemonic, fixed_reg in (("bt", 4), ("bts", 5), ("btr", 6), ("btc", 7)):
        reg64 = first(forms, lambda f, m=mnemonic: f.mnemonic == m and f.expanded_width == 64 and any(o.reg == "r64" for o in f.operands[1:]), f"{mnemonic} r64,r64")
        imm64 = first(forms, lambda f, m=mnemonic: f.mnemonic == m and f.expanded_width == 64 and any(o.imm == "imm8" for o in f.operands), f"{mnemonic} r64/m64,imm8")
        mk, regidx, rmidx, _, _ = gen.modrm_fields(reg64)
        require(mk == "operands" and regidx == 1 and rmidx == 0, f"{mnemonic} register ModRM binding is wrong")
        mk, _, rmidx, fixed, _ = gen.modrm_fields(imm64)
        require(mk == "fixedreg" and rmidx == 0 and fixed == fixed_reg, f"{mnemonic} immediate /n binding is wrong")
        require(reg64.native_support in ("partial", "yes"), f"{mnemonic} register support metadata missing")
        require(imm64.restriction == "explicit_mem_size", f"{mnemonic} immediate memory-size restriction missing")

    for mnemonic in ("shld", "shrd"):
        cl64 = first(forms, lambda f, m=mnemonic: f.mnemonic == m and f.expanded_width == 64 and f.operands[2].fixed_reg == "cl", f"{mnemonic} r64,r64,cl")
        imm16 = first(forms, lambda f, m=mnemonic: f.mnemonic == m and f.expanded_width == 16 and f.operands[2].imm == "imm8", f"{mnemonic} r16,r16,imm8")
        imm32 = first(forms, lambda f, m=mnemonic: f.mnemonic == m and f.expanded_width == 32 and f.operands[2].imm == "imm8", f"{mnemonic} r32,r32,imm8")
        imm64 = first(forms, lambda f, m=mnemonic: f.mnemonic == m and f.expanded_width == 64 and f.operands[2].imm == "imm8", f"{mnemonic} r64,r64,imm8")
        mk, regidx, rmidx, _, _ = gen.modrm_fields(cl64)
        require(mk == "operands" and regidx == 1 and rmidx == 0, f"{mnemonic} CL ModRM binding is wrong")
        mk, regidx, rmidx, _, _ = gen.modrm_fields(imm64)
        require(mk == "operands" and regidx == 1 and rmidx == 0, f"{mnemonic} immediate ModRM binding is wrong")
        immidx, _, immbytes, _, _, _ = gen.imm_fields(imm64)
        require(immidx == 2 and immbytes == 1, f"{mnemonic} immediate binding is wrong")
        require(gen.derive_p66(imm16) == "bywidth", f"{mnemonic} r16 lost operand-size prefix policy")
        require(not gen.effective_raw66(imm32) and not gen.effective_raw66(imm64), f"{mnemonic} grouped raw 66 leaked into 32/64-bit forms")
        require(cl64.native_support in ("partial", "yes") and imm64.native_support in ("partial", "yes"), f"{mnemonic} Native support metadata missing")

    cmpxchg64 = first(forms, lambda f: f.mnemonic == "cmpxchg" and f.expanded_width == 64, "cmpxchg r64/m64,r64")
    xadd64 = first(forms, lambda f: f.mnemonic == "xadd" and f.expanded_width == 64, "xadd r64/m64,r64")
    cmpxchg8b = first(forms, lambda f: f.mnemonic == "cmpxchg8b", "cmpxchg8b m64")
    cmpxchg16b = first(forms, lambda f: f.mnemonic == "cmpxchg16b", "cmpxchg16b m128")
    for f, name in ((cmpxchg64, "cmpxchg"), (xadd64, "xadd")):
        mk, regidx, rmidx, _, _ = gen.modrm_fields(f)
        require(mk == "operands" and regidx == 1 and rmidx == 0, f"{name} ModRM binding is wrong")
        require("lock" in f.options_raw, f"{name} lost LOCK option metadata")
        require(f.native_support in ("partial", "yes"), f"{name} Native support metadata missing")
    mk, _, rmidx, fixed, _ = gen.modrm_fields(cmpxchg8b)
    require(mk == "fixedreg" and rmidx == 0 and fixed == 1, "CMPXCHG8B /1 binding is wrong")
    require(cmpxchg8b.operands[0].mem == "m64", "CMPXCHG8B memory class is wrong")
    require("lock" in cmpxchg8b.options_raw, "CMPXCHG8B lost LOCK option metadata")
    mk, _, rmidx, fixed, _ = gen.modrm_fields(cmpxchg16b)
    require(mk == "fixedreg" and rmidx == 0 and fixed == 1, "CMPXCHG16B /1 binding is wrong")
    require(cmpxchg16b.operands[0].mem == "m128", "CMPXCHG16B memory class is wrong")
    require(cmpxchg16b.enc.explicit_rexw, "CMPXCHG16B lost REX.W")
    require("lock" in cmpxchg16b.options_raw, "CMPXCHG16B lost LOCK option metadata")
    require([o.fixed_reg for o in cmpxchg16b.operands[1:]] == ["rdx", "rax", "rcx", "rbx"], "CMPXCHG16B implicit register contract is wrong")

    string_specs = {
        "movsb": (0xA4, False, False, {"rep"}),
        "movsw": (0xA5, True, False, {"rep"}),
        "movsd": (0xA5, False, False, {"rep"}),
        "movsq": (0xA5, False, True, {"rep"}),
        "stosb": (0xAA, False, False, {"rep"}),
        "stosw": (0xAB, True, False, {"rep"}),
        "stosd": (0xAB, False, False, {"rep"}),
        "stosq": (0xAB, False, True, {"rep"}),
        "lodsb": (0xAC, False, False, {"rep"}),
        "lodsw": (0xAD, True, False, {"rep"}),
        "lodsd": (0xAD, False, False, {"rep"}),
        "lodsq": (0xAD, False, True, {"rep"}),
        "scasb": (0xAE, False, False, {"rep", "repne"}),
        "scasw": (0xAF, True, False, {"rep", "repne"}),
        "scasd": (0xAF, False, False, {"rep", "repne"}),
        "scasq": (0xAF, False, True, {"rep", "repne"}),
        "cmpsb": (0xA6, False, False, {"rep", "repne"}),
        "cmpsw": (0xA7, True, False, {"rep", "repne"}),
        "cmpsd": (0xA7, False, False, {"rep", "repne"}),
        "cmpsq": (0xA7, False, True, {"rep", "repne"}),
    }
    for mnemonic, (opcode, need66, needrexw, opts) in string_specs.items():
        f = first(forms, lambda x, m=mnemonic: x.mnemonic == m, mnemonic)
        require(f.enc.tag == "OP" and not f.enc.modrm_token, f"{mnemonic} must remain fixed-opcode")
        require(f.enc.opcode == opcode, f"{mnemonic} opcode is wrong")
        require(bool(f.enc.raw66) == need66, f"{mnemonic} 66 policy is wrong")
        require(bool(f.enc.explicit_rexw) == needrexw, f"{mnemonic} REX.W policy is wrong")
        require(set(f.options_raw) == opts, f"{mnemonic} REP option metadata is wrong")
        require(all(o.fixed_implicit for o in f.operands), f"{mnemonic} operands must be implicit")
        require(f.native_support == "yes", f"{mnemonic} must be fully supported")

    for mnemonic, fixed in (("rdrand", 6), ("rdseed", 7)):
        widths = {f.expanded_width: f for f in forms if f.mnemonic == mnemonic}
        require(set(widths) == {16, 32, 64}, f"{mnemonic} width set is wrong")
        for width, f in widths.items():
            mk, _, rmidx, fixedreg, _ = gen.modrm_fields(f)
            require(mk == "fixedreg" and rmidx == 0 and fixedreg == fixed, f"{mnemonic} /{fixed} binding is wrong")
            require(f.native_support == "yes", f"{mnemonic} support metadata missing")
        require(gen.derive_p66(widths[16]) == "bywidth", f"{mnemonic} r16 lost 66 policy")
        require(gen.derive_rexw(widths[64]) == "bywidth", f"{mnemonic} r64 lost REX.W policy")

    rdpid = first(forms, lambda f: f.mnemonic == "rdpid", "rdpid r64")
    require(len([f for f in forms if f.mnemonic == "rdpid"]) == 1, "RDPID must remain x64 r64-only in NativeAsm")
    require(rdpid.operands[0].reg == "r64" and gen.derive_rexw(rdpid) == "never", "RDPID r64 encoding policy is wrong")
    require(rdpid.enc.mandatory_prefix == "f3", "RDPID lost F3")
    require(gen.modrm_fields(rdpid)[3] == 7, "RDPID /7 binding is wrong")

    fsgs = {m: [f for f in forms if f.mnemonic == m] for m in ("rdfsbase", "rdgsbase", "wrfsbase", "wrgsbase")}
    for mnemonic, fs in fsgs.items():
        require({f.expanded_width for f in fs} == {32, 64}, f"{mnemonic} width set is wrong")
        require(all(f.enc.mandatory_prefix == "f3" and f.native_support == "yes" for f in fs), f"{mnemonic} metadata is wrong")

    for mnemonic, fixedreg in (("clflush", 7), ("clflushopt", 7), ("clwb", 6), ("prefetchw", 1), ("prefetchwt1", 2)):
        f = first(forms, lambda x, m=mnemonic: x.mnemonic == m, mnemonic)
        mk, _, rmidx, fixed, _ = gen.modrm_fields(f)
        require(mk == "fixedreg" and rmidx == 0 and fixed == fixedreg, f"{mnemonic} ModRM binding is wrong")
        require(f.operands[0].mem == "mem" and f.native_support == "yes", f"{mnemonic} memory metadata is wrong")

    serialize = first(forms, lambda f: f.mnemonic == "serialize", "serialize")
    rdpkru = first(forms, lambda f: f.mnemonic == "rdpkru", "rdpkru")
    wrpkru = first(forms, lambda f: f.mnemonic == "wrpkru", "wrpkru")
    require(serialize.enc.fixed_modrm == 0xE8, "SERIALIZE fixed byte is wrong")
    require(rdpkru.enc.fixed_modrm == 0xEE, "RDPKRU fixed byte is wrong")
    require(wrpkru.enc.fixed_modrm == 0xEF, "WRPKRU fixed byte is wrong")
    require([o.fixed_reg for o in rdpkru.operands] == ["edx", "eax", "ecx"], "RDPKRU implicit registers are wrong")
    require([o.fixed_reg for o in wrpkru.operands] == ["eax", "ecx", "edx"], "WRPKRU implicit registers are wrong")

    intf = first(forms, lambda f: f.mnemonic == "int", "int imm8")
    immidx, immkind, immbytes, _, _, _ = gen.imm_fields(intf)
    require(immidx == 0 and immkind == "ikRaw8" and immbytes == 1, "INT immediate metadata is wrong")

    enter = first(forms, lambda f: f.mnemonic == "enter", "enter imm16,imm8")
    i1, k1, b1, i2, k2, b2 = gen.imm_fields(enter)
    require((i1, k1, b1, i2, k2, b2) == (0, "ikRaw16", 2, 1, "ikRaw8", 1), "ENTER immediate metadata is wrong")
    for mnemonic, opcode in (("jrcxz", 0xE3), ("loop", 0xE2), ("loope", 0xE1), ("loopne", 0xE0)):
        f = first(forms, lambda x, m=mnemonic: x.mnemonic == m and x.native_support == "yes", mnemonic)
        hasfix, kind, idx = gen.fixup_fields(f)
        require(hasfix and kind == "rel8" and idx == len(f.operands) - 1, f"{mnemonic} rel8 fixup metadata is wrong")
        require(f.enc.opcode == opcode and not f.enc.raw67, f"{mnemonic} x64 opcode/prefix metadata is wrong")
        if mnemonic != "jrcxz":
            require(any(o.fixed_reg == "rcx" for o in f.operands), f"{mnemonic} must use RCX in x64 mode")

    # MOVZX r16/m16 split: r32 has no forced REX.W, r64 does.
    mz32 = first(forms,
        lambda f: f.mnemonic == "movzx" and len(f.operands) == 2 and
                  f.operands[0].reg == "r32" and f.operands[1].mem == "m16",
        "movzx r32, r16/m16")
    mz64 = first(forms,
        lambda f: f.mnemonic == "movzx" and len(f.operands) == 2 and
                  f.operands[0].reg == "r64" and f.operands[1].mem == "m16",
        "movzx r64, r16/m16")
    require(not mz32.enc.explicit_rexw, "MOVZX r32,m16 unexpectedly forces REX.W")
    require(mz64.enc.explicit_rexw, "MOVZX r64,m16 lost explicit REX.W")

    # BSF/BSR raw destination access is partial write (lower-case w).
    for mnemonic in ("bsf", "bsr"):
        f = first(forms, lambda x, m=mnemonic: x.mnemonic == m and x.expanded_width == 16,
                  f"{mnemonic} rv")
        require(f.operands[0].access_raw == "w", f"{mnemonic} raw access must be w")

    # Shift CL is explicit fixed CL, never implicit <cl>.
    shl_cl = first(forms,
        lambda f: f.mnemonic == "shl" and len(f.operands) == 2 and f.operands[1].fixed_reg == "cl",
        "shl ..., cl")
    require(not shl_cl.operands[1].fixed_implicit, "CL was incorrectly made implicit")

    # SETcc uses /r source syntax but Native canonicalizes ignored reg field to zero.
    setz = first(forms, lambda f: f.mnemonic == "setz", "setz")
    mk, regidx, rmidx, fixedreg, fixedbyte = gen.modrm_fields(setz)
    require(mk == "ignored" and rmidx == 0, "SETcc ModRM policy is not canonical ignored-reg")
    require(setz.canonicalization == "setcc0", "SETcc canonicalization metadata missing")

    # Fixed ModRM byte coverage: fences and RDTSCP.
    lfence = first(forms, lambda f: f.mnemonic == "lfence", "lfence")
    rdtscp = first(forms, lambda f: f.mnemonic == "rdtscp", "rdtscp")
    require(lfence.enc.fixed_modrm == 0xE8, "LFENCE fixed ModRM must be E8")
    require(rdtscp.enc.fixed_modrm == 0xF9, "RDTSCP fixed ModRM must be F9")

    # LEA16 preserves raw DB 67 but carries Native canonicalization to 66.
    lea16 = first(forms,
        lambda f: f.mnemonic == "lea" and f.operands and f.operands[0].reg == "r16",
        "lea r16, mem")
    require(lea16.enc.raw67, "LEA16 raw AsmJit 67 fact was lost")
    require(lea16.canonicalization == "lea16", "LEA16 Native canonicalization missing")

    # PUSH immediate forms are all represented, including imm16 and x64 imms32.
    push_imms = {o.imm for f in forms if f.mnemonic == "push" for o in f.operands if o.imm}
    require({"imm8", "imm16", "imms32"} <= push_imms,
            f"PUSH immediate source forms incomplete: {sorted(push_imms)}")

    # rel8 remains source-only; rel32 is kept separately.
    jz8 = first(forms, lambda f: f.mnemonic == "jz" and f.enc.rel_code == "cb", "jz rel8")
    jz32 = first(forms, lambda f: f.mnemonic == "jz" and f.enc.rel_code == "cd", "jz rel32")
    require(jz8.native_support == "no", "rel8 Jcc must not claim current Builder support")
    require(jz32.native_support in ("partial", "yes"), "rel32 Jcc support metadata missing")

    # Generator report must agree with regenerated forms.
    report = json.loads(REPORT.read_text(encoding="utf-8"))
    require(report["source_sha256"] == source_hash, "report source hash mismatch")
    require(report["forms"] == len(forms), "report form count mismatch")

    print(f"OK: {len(forms)} forms / {len(set(f.mnemonic for f in forms))} mnemonics")
    print(f"Source SHA256: {source_hash}")
    print("Critical mapping invariants: OK")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
