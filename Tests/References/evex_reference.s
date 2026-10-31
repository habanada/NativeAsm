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
evex_72:
  vgatherdps xmm31{k7}, [r13+xmm29*8+508]
evex_73:
  vgatherdps ymm31{k7}, [r13+ymm29*8+508]
evex_74:
  vgatherdps zmm31{k7}, [r13+zmm29*8+508]
evex_75:
  vgatherqpd xmm31{k7}, [r13+xmm29*8+1016]
evex_76:
  vgatherqpd ymm31{k7}, [r13+ymm29*8+1016]
evex_77:
  vgatherqpd zmm31{k7}, [r13+zmm29*8+1016]
evex_78:
  vpgatherdd xmm31{k7}, [r13+xmm29*8+508]
evex_79:
  vpgatherdd ymm31{k7}, [r13+ymm29*8+508]
evex_80:
  vpgatherdd zmm31{k7}, [r13+zmm29*8+508]
evex_81:
  vpgatherqq xmm31{k7}, [r13+xmm29*8+1016]
evex_82:
  vpgatherqq ymm31{k7}, [r13+ymm29*8+1016]
evex_83:
  vpgatherqq zmm31{k7}, [r13+zmm29*8+1016]
evex_84:
  vgatherdpd xmm31{k7}, [r13+xmm29*8+1016]
evex_85:
  vgatherdpd ymm31{k7}, [r13+xmm29*8+1016]
evex_86:
  vgatherdpd zmm31{k7}, [r13+ymm29*8+1016]
evex_87:
  vgatherqps xmm31{k7}, [r13+xmm29*8+508]
evex_88:
  vgatherqps xmm31{k7}, [r13+ymm29*8+508]
evex_89:
  vgatherqps ymm31{k7}, [r13+zmm29*8+508]
evex_90:
  vpgatherdq xmm31{k7}, [r13+xmm29*8+1016]
evex_91:
  vpgatherdq ymm31{k7}, [r13+xmm29*8+1016]
evex_92:
  vpgatherdq zmm31{k7}, [r13+ymm29*8+1016]
evex_93:
  vpgatherqd xmm31{k7}, [r13+xmm29*8+508]
evex_94:
  vpgatherqd xmm31{k7}, [r13+ymm29*8+508]
evex_95:
  vpgatherqd ymm31{k7}, [r13+zmm29*8+508]
evex_96:
  vscatterdps [r13+xmm29*8+508]{k7}, xmm31
evex_97:
  vscatterdps [r13+ymm29*8+508]{k7}, ymm31
evex_98:
  vscatterdps [r13+zmm29*8+508]{k7}, zmm31
evex_99:
  vscatterqpd [r13+xmm29*8+1016]{k7}, xmm31
evex_100:
  vscatterqpd [r13+ymm29*8+1016]{k7}, ymm31
evex_101:
  vscatterqpd [r13+zmm29*8+1016]{k7}, zmm31
evex_102:
  vpscatterdd [r13+xmm29*8+508]{k7}, xmm31
evex_103:
  vpscatterdd [r13+ymm29*8+508]{k7}, ymm31
evex_104:
  vpscatterdd [r13+zmm29*8+508]{k7}, zmm31
evex_105:
  vpscatterqq [r13+xmm29*8+1016]{k7}, xmm31
evex_106:
  vpscatterqq [r13+ymm29*8+1016]{k7}, ymm31
evex_107:
  vpscatterqq [r13+zmm29*8+1016]{k7}, zmm31
evex_108:
  vscatterdpd [r13+xmm29*8+1016]{k7}, xmm31
evex_109:
  vscatterdpd [r13+xmm29*8+1016]{k7}, ymm31
evex_110:
  vscatterdpd [r13+ymm29*8+1016]{k7}, zmm31
evex_111:
  vscatterqps [r13+xmm29*8+508]{k7}, xmm31
evex_112:
  vscatterqps [r13+ymm29*8+508]{k7}, xmm31
evex_113:
  vscatterqps [r13+zmm29*8+508]{k7}, ymm31
evex_114:
  vpscatterdq [r13+xmm29*8+1016]{k7}, xmm31
evex_115:
  vpscatterdq [r13+xmm29*8+1016]{k7}, ymm31
evex_116:
  vpscatterdq [r13+ymm29*8+1016]{k7}, zmm31
evex_117:
  vpscatterqd [r13+xmm29*8+508]{k7}, xmm31
evex_118:
  vpscatterqd [r13+ymm29*8+508]{k7}, xmm31
evex_119:
  vpscatterqd [r13+zmm29*8+508]{k7}, ymm31
evex_120:
  vgatherdps zmm13{k1}, [rax+zmm0*1+0]
evex_121:
  vscatterdps [rax+zmm0*1+0]{k1}, zmm0
evex_122:
  vgatherdps zmm14{k1}, [rax+zmm1*1+0]
evex_123:
  vscatterdps [rax+zmm1*1+0]{k1}, zmm1
evex_124:
  vgatherdps zmm15{k1}, [rax+zmm2*1+0]
evex_125:
  vscatterdps [rax+zmm2*1+0]{k1}, zmm2
evex_126:
  vgatherdps zmm16{k1}, [rax+zmm3*1+0]
evex_127:
  vscatterdps [rax+zmm3*1+0]{k1}, zmm3
evex_128:
  vgatherdps zmm17{k1}, [rax+zmm4*1+0]
evex_129:
  vscatterdps [rax+zmm4*1+0]{k1}, zmm4
evex_130:
  vgatherdps zmm18{k1}, [rax+zmm5*1+0]
evex_131:
  vscatterdps [rax+zmm5*1+0]{k1}, zmm5
evex_132:
  vgatherdps zmm19{k1}, [rax+zmm6*1+0]
evex_133:
  vscatterdps [rax+zmm6*1+0]{k1}, zmm6
evex_134:
  vgatherdps zmm20{k1}, [rax+zmm7*1+0]
evex_135:
  vscatterdps [rax+zmm7*1+0]{k1}, zmm7
evex_136:
  vgatherdps zmm21{k1}, [rax+zmm8*1+0]
evex_137:
  vscatterdps [rax+zmm8*1+0]{k1}, zmm8
evex_138:
  vgatherdps zmm22{k1}, [rax+zmm9*1+0]
evex_139:
  vscatterdps [rax+zmm9*1+0]{k1}, zmm9
evex_140:
  vgatherdps zmm23{k1}, [rax+zmm10*1+0]
evex_141:
  vscatterdps [rax+zmm10*1+0]{k1}, zmm10
evex_142:
  vgatherdps zmm24{k1}, [rax+zmm11*1+0]
evex_143:
  vscatterdps [rax+zmm11*1+0]{k1}, zmm11
evex_144:
  vgatherdps zmm25{k1}, [rax+zmm12*1+0]
evex_145:
  vscatterdps [rax+zmm12*1+0]{k1}, zmm12
evex_146:
  vgatherdps zmm26{k1}, [rax+zmm13*1+0]
evex_147:
  vscatterdps [rax+zmm13*1+0]{k1}, zmm13
evex_148:
  vgatherdps zmm27{k1}, [rax+zmm14*1+0]
evex_149:
  vscatterdps [rax+zmm14*1+0]{k1}, zmm14
evex_150:
  vgatherdps zmm28{k1}, [rax+zmm15*1+0]
evex_151:
  vscatterdps [rax+zmm15*1+0]{k1}, zmm15
evex_152:
  vgatherdps zmm29{k1}, [rax+zmm16*1+0]
evex_153:
  vscatterdps [rax+zmm16*1+0]{k1}, zmm16
evex_154:
  vgatherdps zmm30{k1}, [rax+zmm17*1+0]
evex_155:
  vscatterdps [rax+zmm17*1+0]{k1}, zmm17
evex_156:
  vgatherdps zmm31{k1}, [rax+zmm18*1+0]
evex_157:
  vscatterdps [rax+zmm18*1+0]{k1}, zmm18
evex_158:
  vgatherdps zmm0{k1}, [rax+zmm19*1+0]
evex_159:
  vscatterdps [rax+zmm19*1+0]{k1}, zmm19
evex_160:
  vgatherdps zmm1{k1}, [rax+zmm20*1+0]
evex_161:
  vscatterdps [rax+zmm20*1+0]{k1}, zmm20
evex_162:
  vgatherdps zmm2{k1}, [rax+zmm21*1+0]
evex_163:
  vscatterdps [rax+zmm21*1+0]{k1}, zmm21
evex_164:
  vgatherdps zmm3{k1}, [rax+zmm22*1+0]
evex_165:
  vscatterdps [rax+zmm22*1+0]{k1}, zmm22
evex_166:
  vgatherdps zmm4{k1}, [rax+zmm23*1+0]
evex_167:
  vscatterdps [rax+zmm23*1+0]{k1}, zmm23
evex_168:
  vgatherdps zmm5{k1}, [rax+zmm24*1+0]
evex_169:
  vscatterdps [rax+zmm24*1+0]{k1}, zmm24
evex_170:
  vgatherdps zmm6{k1}, [rax+zmm25*1+0]
evex_171:
  vscatterdps [rax+zmm25*1+0]{k1}, zmm25
evex_172:
  vgatherdps zmm7{k1}, [rax+zmm26*1+0]
evex_173:
  vscatterdps [rax+zmm26*1+0]{k1}, zmm26
evex_174:
  vgatherdps zmm8{k1}, [rax+zmm27*1+0]
evex_175:
  vscatterdps [rax+zmm27*1+0]{k1}, zmm27
evex_176:
  vgatherdps zmm9{k1}, [rax+zmm28*1+0]
evex_177:
  vscatterdps [rax+zmm28*1+0]{k1}, zmm28
evex_178:
  vgatherdps zmm10{k1}, [rax+zmm29*1+0]
evex_179:
  vscatterdps [rax+zmm29*1+0]{k1}, zmm29
evex_180:
  vgatherdps zmm11{k1}, [rax+zmm30*1+0]
evex_181:
  vscatterdps [rax+zmm30*1+0]{k1}, zmm30
evex_182:
  vgatherdps zmm12{k1}, [rax+zmm31*1+0]
evex_183:
  vscatterdps [rax+zmm31*1+0]{k1}, zmm31
evex_184:
  vgatherqps ymm17{k2}, [rbx+zmm20*2-512]
evex_185:
  vgatherqps ymm17{k2}, [rbx+zmm20*2+508]
evex_186:
  vgatherqps ymm17{k2}, [rbx+zmm20*2-516]
evex_187:
  vgatherqps ymm17{k2}, [rbx+zmm20*2+512]
evex_188:
  vgatherqps ymm17{k2}, [rbx+zmm20*2+3]
evex_189:
  vgatherqps ymm17{k2}, [rbx+zmm20*2-1]
evex_190:
  vgatherqps ymm17{k2}, [rbx+zmm20*2-4]
evex_191:
  vgatherqps ymm17{k2}, [rbx+zmm20*2+4]
evex_192:
  vscatterqps [rbx+zmm20*2-512]{k2}, ymm17
evex_193:
  vscatterqps [rbx+zmm20*2+508]{k2}, ymm17
evex_194:
  vscatterqps [rbx+zmm20*2-516]{k2}, ymm17
evex_195:
  vscatterqps [rbx+zmm20*2+512]{k2}, ymm17
evex_196:
  vscatterqps [rbx+zmm20*2+3]{k2}, ymm17
evex_197:
  vscatterqps [rbx+zmm20*2-1]{k2}, ymm17
evex_198:
  vscatterqps [rbx+zmm20*2-4]{k2}, ymm17
evex_199:
  vscatterqps [rbx+zmm20*2+4]{k2}, ymm17
evex_200:
  vgatherdpd zmm17{k2}, [rbx+ymm20*2-1024]
evex_201:
  vgatherdpd zmm17{k2}, [rbx+ymm20*2+1016]
evex_202:
  vgatherdpd zmm17{k2}, [rbx+ymm20*2-1032]
evex_203:
  vgatherdpd zmm17{k2}, [rbx+ymm20*2+1024]
evex_204:
  vgatherdpd zmm17{k2}, [rbx+ymm20*2+7]
evex_205:
  vgatherdpd zmm17{k2}, [rbx+ymm20*2-1]
evex_206:
  vgatherdpd zmm17{k2}, [rbx+ymm20*2-8]
evex_207:
  vgatherdpd zmm17{k2}, [rbx+ymm20*2+8]
evex_208:
  vscatterdpd [rbx+ymm20*2-1024]{k2}, zmm17
evex_209:
  vscatterdpd [rbx+ymm20*2+1016]{k2}, zmm17
evex_210:
  vscatterdpd [rbx+ymm20*2-1032]{k2}, zmm17
evex_211:
  vscatterdpd [rbx+ymm20*2+1024]{k2}, zmm17
evex_212:
  vscatterdpd [rbx+ymm20*2+7]{k2}, zmm17
evex_213:
  vscatterdpd [rbx+ymm20*2-1]{k2}, zmm17
evex_214:
  vscatterdpd [rbx+ymm20*2-8]{k2}, zmm17
evex_215:
  vscatterdpd [rbx+ymm20*2+8]{k2}, zmm17
evex_216:
  vgatherqpd zmm16{k3}, [rsp+zmm28*4+0]
evex_217:
  vgatherqpd zmm16{k3}, [rbp+zmm28*4+0]
evex_218:
  vgatherqpd zmm16{k3}, [r12+zmm28*4+0]
evex_219:
  vgatherqpd zmm16{k3}, [r13+zmm28*4+0]
evex_220:
  vpscatterqq [rsp+zmm28*4+0]{k3}, zmm16
evex_221:
  vpscatterqq [rbp+zmm28*4+0]{k3}, zmm16
evex_222:
  vpscatterqq [r12+zmm28*4+0]{k3}, zmm16
evex_223:
  vpscatterqq [r13+zmm28*4+0]{k3}, zmm16
evex_224:
  vpgatherdd zmm17{k4}, [zmm20*4+0]
evex_225:
  vpgatherdd zmm31{k4}, [zmm30*8+508]
evex_226:
  addr32 vpgatherdd ymm0{k4}, [ymm4*1-4]
evex_227:
  vscatterdps [zmm20*4+0]{k4}, zmm17
evex_228:
  vscatterdps [zmm31*8+508]{k4}, zmm31
evex_229:
  addr32 vscatterdps [ymm4*1-4]{k4}, ymm0
evex_230:
  vgatherdpd zmm30{k5}, [r15d+ymm17*2+1016]
evex_231:
  vgatherdpd xmm1{k5}, [ebp+xmm4*8+0]
evex_232:
  vpscatterdq [r15d+ymm17*2+1016]{k5}, zmm30
evex_233:
  vpscatterdq [ebp+xmm4*8+0]{k5}, xmm1
evex_234:
  vpgatherqd ymm18{k6}, [r9+zmm31*8-2147483648]
evex_235:
  vpgatherqd ymm18{k6}, [r9+zmm31*8+2147483647]
evex_236:
  vpscatterqd [r9+zmm31*8-2147483648]{k6}, ymm18
evex_237:
  vpscatterqd [r9+zmm31*8+2147483647]{k6}, ymm18
evex_238:
  vgatherqps xmm1{k1}, [rax+ymm30*4+4]
evex_239:
  vscatterqps [rax+ymm30*4+4]{k1}, xmm1
evex_240:
  vgatherqps xmm1{k2}, [rax+ymm30*4+4]
evex_241:
  vscatterqps [rax+ymm30*4+4]{k2}, xmm1
evex_242:
  vgatherqps xmm1{k3}, [rax+ymm30*4+4]
evex_243:
  vscatterqps [rax+ymm30*4+4]{k3}, xmm1
evex_244:
  vgatherqps xmm1{k4}, [rax+ymm30*4+4]
evex_245:
  vscatterqps [rax+ymm30*4+4]{k4}, xmm1
evex_246:
  vgatherqps xmm1{k5}, [rax+ymm30*4+4]
evex_247:
  vscatterqps [rax+ymm30*4+4]{k5}, xmm1
evex_248:
  vgatherqps xmm1{k6}, [rax+ymm30*4+4]
evex_249:
  vscatterqps [rax+ymm30*4+4]{k6}, xmm1
evex_250:
  vgatherqps xmm1{k7}, [rax+ymm30*4+4]
evex_251:
  vscatterqps [rax+ymm30*4+4]{k7}, xmm1
evex_252:
  vgatherqps ymm18{k1}, [r14+zmm4*8+123]
evex_253:
  vpscatterdq [r14+ymm6*8+123]{k1}, zmm5
