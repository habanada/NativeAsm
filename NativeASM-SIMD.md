# NativeASM-SIMD

- SIMD instruction support for x86-64
- SSE2, SSSE3, SSE4.2, and PCLMULQDQ feature detection
- AVX, AVX2, and FMA support with XMM/YMM operands and VEX encoding
- BMI and BMI2 support (`ANDN`, `BEXTR`, `BZHI`, `MULX`, `PDEP`, `PEXT`, `SHLX`/`SHRX`/`SARX`, `RORX`, `BLS*`)
- Register and memory operand support
- Aligned and unaligned memory access handling
- Used by the showcase implementations and benchmarks
