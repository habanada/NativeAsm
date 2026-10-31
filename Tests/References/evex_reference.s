.intel_syntax noprefix
.text
evex_000:
  vaddps zmm16, zmm17, zmm18
evex_001:
  vaddpd zmm31{k7}{z}, zmm30, zmm29
evex_002:
  vaddps zmm20{k3}, zmm21, zmmword ptr [r12+r13*4+64]
evex_003:
  vaddps zmm1, zmm2, zmmword ptr [rbp-8192]
evex_004:
  vaddps zmm1, zmm2, zmmword ptr [eax+64]
evex_005:
  vaddps zmm20, zmm21, zmmword ptr [rax+65]
evex_006:
  vaddps zmm1, zmm2, zmmword ptr [rbp+8192]
evex_007:
  vaddps zmm1, zmm2, zmmword ptr [rip+64]
evex_008:
  vaddps zmm16{k1}{z}, zmm17, dword ptr [rax+508]{1to16}
evex_009:
  vaddpd zmm20{k5}, zmm21, qword ptr [r9+1016]{1to8}
evex_010:
  vpxord zmm31{k7}{z}, zmm30, zmm29
evex_011:
  vpxorq zmm20{k2}, zmm21, qword ptr [r9+1016]{1to8}
evex_012:
  vaddpd zmm20{k3}, zmm21, zmmword ptr [rax+64]
evex_013:
  vpxord zmm20{k3}, zmm21, zmmword ptr [rax+64]
evex_014:
  vpxord zmm20{k3}, zmm21, dword ptr [rax+508]{1to16}
evex_015:
  vpxorq zmm31{k7}{z}, zmm30, zmm29
evex_016:
  vpxorq zmm20{k3}, zmm21, zmmword ptr [rax+64]
evex_017:
  vaddpd xmm31{k7}{z}, xmm30, xmm29
evex_018:
  vaddps xmm31{k7}{z}, xmm30, xmm29
evex_019:
  vpxord xmm31{k7}{z}, xmm30, xmm29
evex_020:
  vpxorq xmm31{k7}{z}, xmm30, xmm29
evex_021:
  vaddpd ymm31{k7}{z}, ymm30, ymm29
evex_022:
  vaddps ymm31{k7}{z}, ymm30, ymm29
evex_023:
  vpxord ymm31{k7}{z}, ymm30, ymm29
evex_024:
  vpxorq ymm31{k7}{z}, ymm30, ymm29
evex_025:
  vaddpd xmm20{k3}, xmm21, xmmword ptr [r12+r13*4+16]
evex_026:
  vaddps xmm20{k3}, xmm21, xmmword ptr [r12+r13*4+16]
evex_027:
  vpxord xmm20{k3}, xmm21, xmmword ptr [r12+r13*4+16]
evex_028:
  vpxorq xmm20{k3}, xmm21, xmmword ptr [r12+r13*4+16]
evex_029:
  vaddpd ymm20{k3}, ymm21, ymmword ptr [r12+r13*4+32]
evex_030:
  vaddps ymm20{k3}, ymm21, ymmword ptr [r12+r13*4+32]
evex_031:
  vpxord ymm20{k3}, ymm21, ymmword ptr [r12+r13*4+32]
evex_032:
  vpxorq ymm20{k3}, ymm21, ymmword ptr [r12+r13*4+32]
evex_033:
  vaddpd xmm20{k2}{z}, xmm21, qword ptr [r9+1016]{1to2}
evex_034:
  vaddps xmm20{k2}{z}, xmm21, dword ptr [r9+508]{1to4}
evex_035:
  vpxord xmm20{k2}{z}, xmm21, dword ptr [r9+508]{1to4}
evex_036:
  vpxorq xmm20{k2}{z}, xmm21, qword ptr [r9+1016]{1to2}
evex_037:
  vaddpd ymm20{k2}{z}, ymm21, qword ptr [r9+1016]{1to4}
evex_038:
  vaddps ymm20{k2}{z}, ymm21, dword ptr [r9+508]{1to8}
evex_039:
  vpxord ymm20{k2}{z}, ymm21, dword ptr [r9+508]{1to8}
evex_040:
  vpxorq ymm20{k2}{z}, ymm21, qword ptr [r9+1016]{1to4}
evex_041:
  {evex} vaddps xmm1, xmm2, xmm3
evex_042:
  {evex} vpxorq xmm1, xmm2, xmm3
evex_043:
  {evex} vaddps ymm1, ymm2, ymm3
evex_044:
  {evex} vpxorq ymm1, ymm2, ymm3
evex_045:
  {evex} vaddps xmm1, xmm2, xmmword ptr [r13-2048]
evex_046:
  {evex} vaddps xmm1, xmm2, xmmword ptr [r13+2032]
evex_047:
  {evex} vaddps xmm1, xmm2, xmmword ptr [r13-2064]
evex_048:
  {evex} vaddps xmm1, xmm2, xmmword ptr [r13+2048]
evex_049:
  {evex} vaddps xmm1, xmm2, xmmword ptr [r13+17]
evex_050:
  {evex} vaddps xmm1, xmm2, xmmword ptr [r13+0]
evex_051:
  {evex} vaddps ymm1, ymm2, ymmword ptr [r13-4096]
evex_052:
  {evex} vaddps ymm1, ymm2, ymmword ptr [r13+4064]
evex_053:
  {evex} vaddps ymm1, ymm2, ymmword ptr [r13-4128]
evex_054:
  {evex} vaddps ymm1, ymm2, ymmword ptr [r13+4096]
evex_055:
  {evex} vaddps ymm1, ymm2, ymmword ptr [r13+33]
evex_056:
  {evex} vaddps ymm1, ymm2, ymmword ptr [r13+0]
evex_057:
  {evex} vaddps xmm1, xmm2, xmmword ptr [eax+16]
evex_058:
  {evex} vaddps ymm1, ymm2, ymmword ptr [rip+32]
evex_059:
  vpxorq ymm31{k7}{z}, ymm16, ymmword ptr [r12+r13*8-32]
evex_060:
  vaddps xmm20{k1}, xmm21, dword ptr [rax-512]{1to4}
evex_061:
  vaddps ymm20{k1}, ymm21, dword ptr [rax+512]{1to8}
evex_062:
  vpxorq xmm20{k1}, xmm21, qword ptr [rax-1024]{1to2}
evex_063:
  vpxorq ymm20{k1}, ymm21, qword ptr [rax+9]{1to4}
evex_064:
  vaddps zmm31, zmm30, zmm29, {rn-sae}
evex_065:
  vaddps zmm31, zmm30, zmm29, {rd-sae}
evex_066:
  vaddps zmm31, zmm30, zmm29, {ru-sae}
evex_067:
  vaddps zmm31, zmm30, zmm29, {rz-sae}
evex_068:
  vaddpd zmm31{k7}{z}, zmm30, zmm29, {rn-sae}
evex_069:
  vaddpd zmm31{k7}{z}, zmm30, zmm29, {rd-sae}
evex_070:
  vaddpd zmm31{k7}{z}, zmm30, zmm29, {ru-sae}
evex_071:
  vaddpd zmm31{k7}{z}, zmm30, zmm29, {rz-sae}
