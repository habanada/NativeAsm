# NativeASM decoder oracle (Win64)

A stand-alone tool that checks the NativeASM disassembler against a fixed corpus and, optionally, against Capstone. It never executes decoded instructions and does not use the assembler or the JIT.

## Build

Open `Tools/NativeAsmDecoderOracle.dproj` in the Delphi IDE and build it for Win64 (Debug or Release). The unit search path includes `Source`.

## Run

Against the supplied corpus (no Capstone DLL needed):

```cmd
NativeAsmDecoderOracle.exe --corpus="Tools\decoder_oracle_corpus.tsv" --mode=both --maxlog=100 --log="decoder_diff.tsv"
```

The corpus holds positive expectations (the whole encoding decodes with the expected mnemonic) and negative cases (a one-byte `db` fallback is expected), together with cached output of Capstone 6.0 Alpha11. A failed expectation gives exit code 2. The expectations describe this decoder; a negative case can be a valid instruction that NativeASM does not decode.

Live comparison with a separately built Win64 Capstone 6.0 library:

```cmd
NativeAsmDecoderOracle.exe --corpus="Tools\decoder_oracle_corpus.tsv" --capstone="<path>\capstone.dll" --mode=both --strict --maxlog=200
```

The DLL must provide the Capstone 6.0 `cs_insn` ABI. Capstone 5 does not work.

## Options

| Option | Effect |
|---|---|
| `--strict` | fail on length and mnemonic differences when both decoders return an instruction |
| `--strict-operands` | also fail on any difference of the operand text |
| `--strict-canonical-operands` | fail on operand differences that remain after normalising numbers, spacing, case and known aliases |
| `--log-filter=all\|diagnostic\|unresolved\|mnemonic\|format` | what is written to the console and to `--log`; counters and exit code do not change |
| `--fuzz=N --seed=S` | random byte sequences, needs `--capstone` |
| `--selftest-operands` | self-tests of the normalisation and the log filter, without corpus or DLL |

Capstone is a reference, not an authority: the Alpha11 build does not decode many AVX-512 FP16, AMX, APX and other recent encodings, and it uses different aliases for some instructions.

## Corpus

The corpus is generated from the `Tools/disasm_*_golden.json` and `disasm_*_negative.json` files:

```bash
python3 -B Tools/generate_decoder_oracle_corpus.py --out Tools/decoder_oracle_corpus.tsv --capstone-lib <path>/libcapstone.so.6.0.0 --check
python3 -B Tools/verify_decoder_oracle.py
```

`--check` needs the same Capstone library to reproduce the file byte for byte. The library used for the cached fields has the SHA-256 `16254d38b85af67dd741e3ac1ce82693f33912c497c05dfe339f579a378a4d2b` (package `libcapstone-dev_6.0.0-Alpha11_amd64.deb`). The `decoder_oracle_*_migration*.json` files record cases that changed from negative to positive; `verify_decoder_oracle.py` uses them to reconstruct earlier corpus versions.
