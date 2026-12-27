.intel_syntax noprefix
.text
text_00000:
  {evex} vmovdqu8 xmm17, xmm31
text_00001:
  {evex} vmovdqu8 xmm17{k1}, xmm31
text_00002:
  {evex} vmovdqu8 xmm17{k7}, xmm31
text_00003:
  {evex} vmovdqu8 xmm17, xmmword ptr [r13+r12*4+64]
text_00004:
  {evex} vmovdqu8 xmm17{k1}, xmmword ptr [r13+r12*4+64]
text_00005:
  {evex} vmovdqu8 xmm17{k7}, xmmword ptr [r13+r12*4+64]
text_00006:
  {evex} vmovdqu8 xmmword ptr [r13+r12*4+64], xmm31
text_00007:
  {evex} vmovdqu8 xmmword ptr [r13+r12*4+64]{k1}, xmm31
text_00008:
  {evex} vmovdqu8 xmmword ptr [r13+r12*4+64]{k7}, xmm31
text_00009:
  {evex} vmovdqu8 ymm17, ymm31
text_00010:
  {evex} vmovdqu8 ymm17{k1}, ymm31
text_00011:
  {evex} vmovdqu8 ymm17{k7}, ymm31
text_00012:
  {evex} vmovdqu8 ymm17, ymmword ptr [r13+r12*4+64]
text_00013:
  {evex} vmovdqu8 ymm17{k1}, ymmword ptr [r13+r12*4+64]
text_00014:
  {evex} vmovdqu8 ymm17{k7}, ymmword ptr [r13+r12*4+64]
text_00015:
  {evex} vmovdqu8 ymmword ptr [r13+r12*4+64], ymm31
text_00016:
  {evex} vmovdqu8 ymmword ptr [r13+r12*4+64]{k1}, ymm31
text_00017:
  {evex} vmovdqu8 ymmword ptr [r13+r12*4+64]{k7}, ymm31
text_00018:
  {evex} vmovdqu8 zmm17, zmm31
text_00019:
  {evex} vmovdqu8 zmm17{k1}, zmm31
text_00020:
  {evex} vmovdqu8 zmm17{k7}, zmm31
text_00021:
  {evex} vmovdqu8 zmm17, zmmword ptr [r13+r12*4+64]
text_00022:
  {evex} vmovdqu8 zmm17{k1}, zmmword ptr [r13+r12*4+64]
text_00023:
  {evex} vmovdqu8 zmm17{k7}, zmmword ptr [r13+r12*4+64]
text_00024:
  {evex} vmovdqu8 zmmword ptr [r13+r12*4+64], zmm31
text_00025:
  {evex} vmovdqu8 zmmword ptr [r13+r12*4+64]{k1}, zmm31
text_00026:
  {evex} vmovdqu8 zmmword ptr [r13+r12*4+64]{k7}, zmm31
text_00027:
  {evex} vmovdqu16 xmm17, xmm31
text_00028:
  {evex} vmovdqu16 xmm17{k1}, xmm31
text_00029:
  {evex} vmovdqu16 xmm17{k7}, xmm31
text_00030:
  {evex} vmovdqu16 xmm17, xmmword ptr [r13+r12*4+64]
text_00031:
  {evex} vmovdqu16 xmm17{k1}, xmmword ptr [r13+r12*4+64]
text_00032:
  {evex} vmovdqu16 xmm17{k7}, xmmword ptr [r13+r12*4+64]
text_00033:
  {evex} vmovdqu16 xmmword ptr [r13+r12*4+64], xmm31
text_00034:
  {evex} vmovdqu16 xmmword ptr [r13+r12*4+64]{k1}, xmm31
text_00035:
  {evex} vmovdqu16 xmmword ptr [r13+r12*4+64]{k7}, xmm31
text_00036:
  {evex} vmovdqu16 ymm17, ymm31
text_00037:
  {evex} vmovdqu16 ymm17{k1}, ymm31
text_00038:
  {evex} vmovdqu16 ymm17{k7}, ymm31
text_00039:
  {evex} vmovdqu16 ymm17, ymmword ptr [r13+r12*4+64]
text_00040:
  {evex} vmovdqu16 ymm17{k1}, ymmword ptr [r13+r12*4+64]
text_00041:
  {evex} vmovdqu16 ymm17{k7}, ymmword ptr [r13+r12*4+64]
text_00042:
  {evex} vmovdqu16 ymmword ptr [r13+r12*4+64], ymm31
text_00043:
  {evex} vmovdqu16 ymmword ptr [r13+r12*4+64]{k1}, ymm31
text_00044:
  {evex} vmovdqu16 ymmword ptr [r13+r12*4+64]{k7}, ymm31
text_00045:
  {evex} vmovdqu16 zmm17, zmm31
text_00046:
  {evex} vmovdqu16 zmm17{k1}, zmm31
text_00047:
  {evex} vmovdqu16 zmm17{k7}, zmm31
text_00048:
  {evex} vmovdqu16 zmm17, zmmword ptr [r13+r12*4+64]
text_00049:
  {evex} vmovdqu16 zmm17{k1}, zmmword ptr [r13+r12*4+64]
text_00050:
  {evex} vmovdqu16 zmm17{k7}, zmmword ptr [r13+r12*4+64]
text_00051:
  {evex} vmovdqu16 zmmword ptr [r13+r12*4+64], zmm31
text_00052:
  {evex} vmovdqu16 zmmword ptr [r13+r12*4+64]{k1}, zmm31
text_00053:
  {evex} vmovdqu16 zmmword ptr [r13+r12*4+64]{k7}, zmm31
text_00054:
  {evex} vptestmb k3, xmm17, xmm31
text_00055:
  {evex} vptestmb k3{k1}, xmm17, xmm31
text_00056:
  {evex} vptestmb k3{k7}, xmm17, xmm31
text_00057:
  {evex} vptestmb k3, xmm17, xmmword ptr [r13+r12*4+64]
text_00058:
  {evex} vptestmb k3{k1}, xmm17, xmmword ptr [r13+r12*4+64]
text_00059:
  {evex} vptestmb k3{k7}, xmm17, xmmword ptr [r13+r12*4+64]
text_00060:
  {evex} vptestmb k3, ymm17, ymm31
text_00061:
  {evex} vptestmb k3{k1}, ymm17, ymm31
text_00062:
  {evex} vptestmb k3{k7}, ymm17, ymm31
text_00063:
  {evex} vptestmb k3, ymm17, ymmword ptr [r13+r12*4+64]
text_00064:
  {evex} vptestmb k3{k1}, ymm17, ymmword ptr [r13+r12*4+64]
text_00065:
  {evex} vptestmb k3{k7}, ymm17, ymmword ptr [r13+r12*4+64]
text_00066:
  {evex} vptestmb k3, zmm17, zmm31
text_00067:
  {evex} vptestmb k3{k1}, zmm17, zmm31
text_00068:
  {evex} vptestmb k3{k7}, zmm17, zmm31
text_00069:
  {evex} vptestmb k3, zmm17, zmmword ptr [r13+r12*4+64]
text_00070:
  {evex} vptestmb k3{k1}, zmm17, zmmword ptr [r13+r12*4+64]
text_00071:
  {evex} vptestmb k3{k7}, zmm17, zmmword ptr [r13+r12*4+64]
text_00072:
  {evex} vptestmw k3, xmm17, xmm31
text_00073:
  {evex} vptestmw k3{k1}, xmm17, xmm31
text_00074:
  {evex} vptestmw k3{k7}, xmm17, xmm31
text_00075:
  {evex} vptestmw k3, xmm17, xmmword ptr [r13+r12*4+64]
text_00076:
  {evex} vptestmw k3{k1}, xmm17, xmmword ptr [r13+r12*4+64]
text_00077:
  {evex} vptestmw k3{k7}, xmm17, xmmword ptr [r13+r12*4+64]
text_00078:
  {evex} vptestmw k3, ymm17, ymm31
text_00079:
  {evex} vptestmw k3{k1}, ymm17, ymm31
text_00080:
  {evex} vptestmw k3{k7}, ymm17, ymm31
text_00081:
  {evex} vptestmw k3, ymm17, ymmword ptr [r13+r12*4+64]
text_00082:
  {evex} vptestmw k3{k1}, ymm17, ymmword ptr [r13+r12*4+64]
text_00083:
  {evex} vptestmw k3{k7}, ymm17, ymmword ptr [r13+r12*4+64]
text_00084:
  {evex} vptestmw k3, zmm17, zmm31
text_00085:
  {evex} vptestmw k3{k1}, zmm17, zmm31
text_00086:
  {evex} vptestmw k3{k7}, zmm17, zmm31
text_00087:
  {evex} vptestmw k3, zmm17, zmmword ptr [r13+r12*4+64]
text_00088:
  {evex} vptestmw k3{k1}, zmm17, zmmword ptr [r13+r12*4+64]
text_00089:
  {evex} vptestmw k3{k7}, zmm17, zmmword ptr [r13+r12*4+64]
text_00090:
  {evex} vptestnmb k3, xmm17, xmm31
text_00091:
  {evex} vptestnmb k3{k1}, xmm17, xmm31
text_00092:
  {evex} vptestnmb k3{k7}, xmm17, xmm31
text_00093:
  {evex} vptestnmb k3, xmm17, xmmword ptr [r13+r12*4+64]
text_00094:
  {evex} vptestnmb k3{k1}, xmm17, xmmword ptr [r13+r12*4+64]
text_00095:
  {evex} vptestnmb k3{k7}, xmm17, xmmword ptr [r13+r12*4+64]
text_00096:
  {evex} vptestnmb k3, ymm17, ymm31
text_00097:
  {evex} vptestnmb k3{k1}, ymm17, ymm31
text_00098:
  {evex} vptestnmb k3{k7}, ymm17, ymm31
text_00099:
  {evex} vptestnmb k3, ymm17, ymmword ptr [r13+r12*4+64]
text_00100:
  {evex} vptestnmb k3{k1}, ymm17, ymmword ptr [r13+r12*4+64]
text_00101:
  {evex} vptestnmb k3{k7}, ymm17, ymmword ptr [r13+r12*4+64]
text_00102:
  {evex} vptestnmb k3, zmm17, zmm31
text_00103:
  {evex} vptestnmb k3{k1}, zmm17, zmm31
text_00104:
  {evex} vptestnmb k3{k7}, zmm17, zmm31
text_00105:
  {evex} vptestnmb k3, zmm17, zmmword ptr [r13+r12*4+64]
text_00106:
  {evex} vptestnmb k3{k1}, zmm17, zmmword ptr [r13+r12*4+64]
text_00107:
  {evex} vptestnmb k3{k7}, zmm17, zmmword ptr [r13+r12*4+64]
text_00108:
  {evex} vptestnmw k3, xmm17, xmm31
text_00109:
  {evex} vptestnmw k3{k1}, xmm17, xmm31
text_00110:
  {evex} vptestnmw k3{k7}, xmm17, xmm31
text_00111:
  {evex} vptestnmw k3, xmm17, xmmword ptr [r13+r12*4+64]
text_00112:
  {evex} vptestnmw k3{k1}, xmm17, xmmword ptr [r13+r12*4+64]
text_00113:
  {evex} vptestnmw k3{k7}, xmm17, xmmword ptr [r13+r12*4+64]
text_00114:
  {evex} vptestnmw k3, ymm17, ymm31
text_00115:
  {evex} vptestnmw k3{k1}, ymm17, ymm31
text_00116:
  {evex} vptestnmw k3{k7}, ymm17, ymm31
text_00117:
  {evex} vptestnmw k3, ymm17, ymmword ptr [r13+r12*4+64]
text_00118:
  {evex} vptestnmw k3{k1}, ymm17, ymmword ptr [r13+r12*4+64]
text_00119:
  {evex} vptestnmw k3{k7}, ymm17, ymmword ptr [r13+r12*4+64]
text_00120:
  {evex} vptestnmw k3, zmm17, zmm31
text_00121:
  {evex} vptestnmw k3{k1}, zmm17, zmm31
text_00122:
  {evex} vptestnmw k3{k7}, zmm17, zmm31
text_00123:
  {evex} vptestnmw k3, zmm17, zmmword ptr [r13+r12*4+64]
text_00124:
  {evex} vptestnmw k3{k1}, zmm17, zmmword ptr [r13+r12*4+64]
text_00125:
  {evex} vptestnmw k3{k7}, zmm17, zmmword ptr [r13+r12*4+64]
text_00126:
  {evex} vpmovb2m k3, xmm31
text_00127:
  {evex} vpmovb2m k3, ymm31
text_00128:
  {evex} vpmovb2m k3, zmm31
text_00129:
  {evex} vpmovw2m k3, xmm31
text_00130:
  {evex} vpmovw2m k3, ymm31
text_00131:
  {evex} vpmovw2m k3, zmm31
text_00132:
  {evex} vpmovm2b xmm17, k3
text_00133:
  {evex} vpmovm2b ymm17, k3
text_00134:
  {evex} vpmovm2b zmm17, k3
text_00135:
  {evex} vpmovm2w xmm17, k3
text_00136:
  {evex} vpmovm2w ymm17, k3
text_00137:
  {evex} vpmovm2w zmm17, k3
text_00138:
  {evex} vmovdqu8 xmm0{k1}, xmm1
text_00139:
  {evex} vmovdqu8 xmm7{k1}, xmm8
text_00140:
  {evex} vmovdqu8 xmm16{k1}, xmm31
text_00141:
  {evex} vmovdqu8 xmm31{k1}, xmm17
text_00142:
  {evex} vmovdqu8 xmm0{k1}, xmmword ptr [r13+r12*4+64]
text_00143:
  {evex} vmovdqu8 xmm7{k1}, xmmword ptr [r13+r12*4+64]
text_00144:
  {evex} vmovdqu8 xmm16{k1}, xmmword ptr [r13+r12*4+64]
text_00145:
  {evex} vmovdqu8 xmm31{k1}, xmmword ptr [r13+r12*4+64]
text_00146:
  {evex} vmovdqu8 xmmword ptr [r13+r12*4+64]{k1}, xmm1
text_00147:
  {evex} vmovdqu8 xmmword ptr [r13+r12*4+64]{k1}, xmm8
text_00148:
  {evex} vmovdqu8 xmmword ptr [r13+r12*4+64]{k1}, xmm31
text_00149:
  {evex} vmovdqu8 xmmword ptr [r13+r12*4+64]{k1}, xmm17
text_00150:
  {evex} vmovdqu8 ymm0{k1}, ymm1
text_00151:
  {evex} vmovdqu8 ymm7{k1}, ymm8
text_00152:
  {evex} vmovdqu8 ymm16{k1}, ymm31
text_00153:
  {evex} vmovdqu8 ymm31{k1}, ymm17
text_00154:
  {evex} vmovdqu8 ymm0{k1}, ymmword ptr [r13+r12*4+64]
text_00155:
  {evex} vmovdqu8 ymm7{k1}, ymmword ptr [r13+r12*4+64]
text_00156:
  {evex} vmovdqu8 ymm16{k1}, ymmword ptr [r13+r12*4+64]
text_00157:
  {evex} vmovdqu8 ymm31{k1}, ymmword ptr [r13+r12*4+64]
text_00158:
  {evex} vmovdqu8 ymmword ptr [r13+r12*4+64]{k1}, ymm1
text_00159:
  {evex} vmovdqu8 ymmword ptr [r13+r12*4+64]{k1}, ymm8
text_00160:
  {evex} vmovdqu8 ymmword ptr [r13+r12*4+64]{k1}, ymm31
text_00161:
  {evex} vmovdqu8 ymmword ptr [r13+r12*4+64]{k1}, ymm17
text_00162:
  {evex} vmovdqu8 zmm0{k1}, zmm1
text_00163:
  {evex} vmovdqu8 zmm7{k1}, zmm8
text_00164:
  {evex} vmovdqu8 zmm16{k1}, zmm31
text_00165:
  {evex} vmovdqu8 zmm31{k1}, zmm17
text_00166:
  {evex} vmovdqu8 zmm0{k1}, zmmword ptr [r13+r12*4+64]
text_00167:
  {evex} vmovdqu8 zmm7{k1}, zmmword ptr [r13+r12*4+64]
text_00168:
  {evex} vmovdqu8 zmm16{k1}, zmmword ptr [r13+r12*4+64]
text_00169:
  {evex} vmovdqu8 zmm31{k1}, zmmword ptr [r13+r12*4+64]
text_00170:
  {evex} vmovdqu8 zmmword ptr [r13+r12*4+64]{k1}, zmm1
text_00171:
  {evex} vmovdqu8 zmmword ptr [r13+r12*4+64]{k1}, zmm8
text_00172:
  {evex} vmovdqu8 zmmword ptr [r13+r12*4+64]{k1}, zmm31
text_00173:
  {evex} vmovdqu8 zmmword ptr [r13+r12*4+64]{k1}, zmm17
text_00174:
  {evex} vmovdqu16 xmm0{k1}, xmm1
text_00175:
  {evex} vmovdqu16 xmm7{k1}, xmm8
text_00176:
  {evex} vmovdqu16 xmm16{k1}, xmm31
text_00177:
  {evex} vmovdqu16 xmm31{k1}, xmm17
text_00178:
  {evex} vmovdqu16 xmm0{k1}, xmmword ptr [r13+r12*4+64]
text_00179:
  {evex} vmovdqu16 xmm7{k1}, xmmword ptr [r13+r12*4+64]
text_00180:
  {evex} vmovdqu16 xmm16{k1}, xmmword ptr [r13+r12*4+64]
text_00181:
  {evex} vmovdqu16 xmm31{k1}, xmmword ptr [r13+r12*4+64]
text_00182:
  {evex} vmovdqu16 xmmword ptr [r13+r12*4+64]{k1}, xmm1
text_00183:
  {evex} vmovdqu16 xmmword ptr [r13+r12*4+64]{k1}, xmm8
text_00184:
  {evex} vmovdqu16 xmmword ptr [r13+r12*4+64]{k1}, xmm31
text_00185:
  {evex} vmovdqu16 xmmword ptr [r13+r12*4+64]{k1}, xmm17
text_00186:
  {evex} vmovdqu16 ymm0{k1}, ymm1
text_00187:
  {evex} vmovdqu16 ymm7{k1}, ymm8
text_00188:
  {evex} vmovdqu16 ymm16{k1}, ymm31
text_00189:
  {evex} vmovdqu16 ymm31{k1}, ymm17
text_00190:
  {evex} vmovdqu16 ymm0{k1}, ymmword ptr [r13+r12*4+64]
text_00191:
  {evex} vmovdqu16 ymm7{k1}, ymmword ptr [r13+r12*4+64]
text_00192:
  {evex} vmovdqu16 ymm16{k1}, ymmword ptr [r13+r12*4+64]
text_00193:
  {evex} vmovdqu16 ymm31{k1}, ymmword ptr [r13+r12*4+64]
text_00194:
  {evex} vmovdqu16 ymmword ptr [r13+r12*4+64]{k1}, ymm1
text_00195:
  {evex} vmovdqu16 ymmword ptr [r13+r12*4+64]{k1}, ymm8
text_00196:
  {evex} vmovdqu16 ymmword ptr [r13+r12*4+64]{k1}, ymm31
text_00197:
  {evex} vmovdqu16 ymmword ptr [r13+r12*4+64]{k1}, ymm17
text_00198:
  {evex} vmovdqu16 zmm0{k1}, zmm1
text_00199:
  {evex} vmovdqu16 zmm7{k1}, zmm8
text_00200:
  {evex} vmovdqu16 zmm16{k1}, zmm31
text_00201:
  {evex} vmovdqu16 zmm31{k1}, zmm17
text_00202:
  {evex} vmovdqu16 zmm0{k1}, zmmword ptr [r13+r12*4+64]
text_00203:
  {evex} vmovdqu16 zmm7{k1}, zmmword ptr [r13+r12*4+64]
text_00204:
  {evex} vmovdqu16 zmm16{k1}, zmmword ptr [r13+r12*4+64]
text_00205:
  {evex} vmovdqu16 zmm31{k1}, zmmword ptr [r13+r12*4+64]
text_00206:
  {evex} vmovdqu16 zmmword ptr [r13+r12*4+64]{k1}, zmm1
text_00207:
  {evex} vmovdqu16 zmmword ptr [r13+r12*4+64]{k1}, zmm8
text_00208:
  {evex} vmovdqu16 zmmword ptr [r13+r12*4+64]{k1}, zmm31
text_00209:
  {evex} vmovdqu16 zmmword ptr [r13+r12*4+64]{k1}, zmm17
text_00210:
  {evex} vptestmb k0{k1}, xmm0, xmm1
text_00211:
  {evex} vptestmb k7{k1}, xmm7, xmm8
text_00212:
  {evex} vptestmb k2{k1}, xmm16, xmm31
text_00213:
  {evex} vptestmb k6{k1}, xmm31, xmm17
text_00214:
  {evex} vptestmb k0{k1}, xmm0, xmmword ptr [r13+r12*4+64]
text_00215:
  {evex} vptestmb k7{k1}, xmm7, xmmword ptr [r13+r12*4+64]
text_00216:
  {evex} vptestmb k2{k1}, xmm16, xmmword ptr [r13+r12*4+64]
text_00217:
  {evex} vptestmb k6{k1}, xmm31, xmmword ptr [r13+r12*4+64]
text_00218:
  {evex} vptestmb k0{k1}, ymm0, ymm1
text_00219:
  {evex} vptestmb k7{k1}, ymm7, ymm8
text_00220:
  {evex} vptestmb k2{k1}, ymm16, ymm31
text_00221:
  {evex} vptestmb k6{k1}, ymm31, ymm17
text_00222:
  {evex} vptestmb k0{k1}, ymm0, ymmword ptr [r13+r12*4+64]
text_00223:
  {evex} vptestmb k7{k1}, ymm7, ymmword ptr [r13+r12*4+64]
text_00224:
  {evex} vptestmb k2{k1}, ymm16, ymmword ptr [r13+r12*4+64]
text_00225:
  {evex} vptestmb k6{k1}, ymm31, ymmword ptr [r13+r12*4+64]
text_00226:
  {evex} vptestmb k0{k1}, zmm0, zmm1
text_00227:
  {evex} vptestmb k7{k1}, zmm7, zmm8
text_00228:
  {evex} vptestmb k2{k1}, zmm16, zmm31
text_00229:
  {evex} vptestmb k6{k1}, zmm31, zmm17
text_00230:
  {evex} vptestmb k0{k1}, zmm0, zmmword ptr [r13+r12*4+64]
text_00231:
  {evex} vptestmb k7{k1}, zmm7, zmmword ptr [r13+r12*4+64]
text_00232:
  {evex} vptestmb k2{k1}, zmm16, zmmword ptr [r13+r12*4+64]
text_00233:
  {evex} vptestmb k6{k1}, zmm31, zmmword ptr [r13+r12*4+64]
text_00234:
  {evex} vptestmw k0{k1}, xmm0, xmm1
text_00235:
  {evex} vptestmw k7{k1}, xmm7, xmm8
text_00236:
  {evex} vptestmw k2{k1}, xmm16, xmm31
text_00237:
  {evex} vptestmw k6{k1}, xmm31, xmm17
text_00238:
  {evex} vptestmw k0{k1}, xmm0, xmmword ptr [r13+r12*4+64]
text_00239:
  {evex} vptestmw k7{k1}, xmm7, xmmword ptr [r13+r12*4+64]
text_00240:
  {evex} vptestmw k2{k1}, xmm16, xmmword ptr [r13+r12*4+64]
text_00241:
  {evex} vptestmw k6{k1}, xmm31, xmmword ptr [r13+r12*4+64]
text_00242:
  {evex} vptestmw k0{k1}, ymm0, ymm1
text_00243:
  {evex} vptestmw k7{k1}, ymm7, ymm8
text_00244:
  {evex} vptestmw k2{k1}, ymm16, ymm31
text_00245:
  {evex} vptestmw k6{k1}, ymm31, ymm17
text_00246:
  {evex} vptestmw k0{k1}, ymm0, ymmword ptr [r13+r12*4+64]
text_00247:
  {evex} vptestmw k7{k1}, ymm7, ymmword ptr [r13+r12*4+64]
text_00248:
  {evex} vptestmw k2{k1}, ymm16, ymmword ptr [r13+r12*4+64]
text_00249:
  {evex} vptestmw k6{k1}, ymm31, ymmword ptr [r13+r12*4+64]
text_00250:
  {evex} vptestmw k0{k1}, zmm0, zmm1
text_00251:
  {evex} vptestmw k7{k1}, zmm7, zmm8
text_00252:
  {evex} vptestmw k2{k1}, zmm16, zmm31
text_00253:
  {evex} vptestmw k6{k1}, zmm31, zmm17
text_00254:
  {evex} vptestmw k0{k1}, zmm0, zmmword ptr [r13+r12*4+64]
text_00255:
  {evex} vptestmw k7{k1}, zmm7, zmmword ptr [r13+r12*4+64]
text_00256:
  {evex} vptestmw k2{k1}, zmm16, zmmword ptr [r13+r12*4+64]
text_00257:
  {evex} vptestmw k6{k1}, zmm31, zmmword ptr [r13+r12*4+64]
text_00258:
  {evex} vptestnmb k0{k1}, xmm0, xmm1
text_00259:
  {evex} vptestnmb k7{k1}, xmm7, xmm8
text_00260:
  {evex} vptestnmb k2{k1}, xmm16, xmm31
text_00261:
  {evex} vptestnmb k6{k1}, xmm31, xmm17
text_00262:
  {evex} vptestnmb k0{k1}, xmm0, xmmword ptr [r13+r12*4+64]
text_00263:
  {evex} vptestnmb k7{k1}, xmm7, xmmword ptr [r13+r12*4+64]
text_00264:
  {evex} vptestnmb k2{k1}, xmm16, xmmword ptr [r13+r12*4+64]
text_00265:
  {evex} vptestnmb k6{k1}, xmm31, xmmword ptr [r13+r12*4+64]
text_00266:
  {evex} vptestnmb k0{k1}, ymm0, ymm1
text_00267:
  {evex} vptestnmb k7{k1}, ymm7, ymm8
text_00268:
  {evex} vptestnmb k2{k1}, ymm16, ymm31
text_00269:
  {evex} vptestnmb k6{k1}, ymm31, ymm17
text_00270:
  {evex} vptestnmb k0{k1}, ymm0, ymmword ptr [r13+r12*4+64]
text_00271:
  {evex} vptestnmb k7{k1}, ymm7, ymmword ptr [r13+r12*4+64]
text_00272:
  {evex} vptestnmb k2{k1}, ymm16, ymmword ptr [r13+r12*4+64]
text_00273:
  {evex} vptestnmb k6{k1}, ymm31, ymmword ptr [r13+r12*4+64]
text_00274:
  {evex} vptestnmb k0{k1}, zmm0, zmm1
text_00275:
  {evex} vptestnmb k7{k1}, zmm7, zmm8
text_00276:
  {evex} vptestnmb k2{k1}, zmm16, zmm31
text_00277:
  {evex} vptestnmb k6{k1}, zmm31, zmm17
text_00278:
  {evex} vptestnmb k0{k1}, zmm0, zmmword ptr [r13+r12*4+64]
text_00279:
  {evex} vptestnmb k7{k1}, zmm7, zmmword ptr [r13+r12*4+64]
text_00280:
  {evex} vptestnmb k2{k1}, zmm16, zmmword ptr [r13+r12*4+64]
text_00281:
  {evex} vptestnmb k6{k1}, zmm31, zmmword ptr [r13+r12*4+64]
text_00282:
  {evex} vptestnmw k0{k1}, xmm0, xmm1
text_00283:
  {evex} vptestnmw k7{k1}, xmm7, xmm8
text_00284:
  {evex} vptestnmw k2{k1}, xmm16, xmm31
text_00285:
  {evex} vptestnmw k6{k1}, xmm31, xmm17
text_00286:
  {evex} vptestnmw k0{k1}, xmm0, xmmword ptr [r13+r12*4+64]
text_00287:
  {evex} vptestnmw k7{k1}, xmm7, xmmword ptr [r13+r12*4+64]
text_00288:
  {evex} vptestnmw k2{k1}, xmm16, xmmword ptr [r13+r12*4+64]
text_00289:
  {evex} vptestnmw k6{k1}, xmm31, xmmword ptr [r13+r12*4+64]
text_00290:
  {evex} vptestnmw k0{k1}, ymm0, ymm1
text_00291:
  {evex} vptestnmw k7{k1}, ymm7, ymm8
text_00292:
  {evex} vptestnmw k2{k1}, ymm16, ymm31
text_00293:
  {evex} vptestnmw k6{k1}, ymm31, ymm17
text_00294:
  {evex} vptestnmw k0{k1}, ymm0, ymmword ptr [r13+r12*4+64]
text_00295:
  {evex} vptestnmw k7{k1}, ymm7, ymmword ptr [r13+r12*4+64]
text_00296:
  {evex} vptestnmw k2{k1}, ymm16, ymmword ptr [r13+r12*4+64]
text_00297:
  {evex} vptestnmw k6{k1}, ymm31, ymmword ptr [r13+r12*4+64]
text_00298:
  {evex} vptestnmw k0{k1}, zmm0, zmm1
text_00299:
  {evex} vptestnmw k7{k1}, zmm7, zmm8
text_00300:
  {evex} vptestnmw k2{k1}, zmm16, zmm31
text_00301:
  {evex} vptestnmw k6{k1}, zmm31, zmm17
text_00302:
  {evex} vptestnmw k0{k1}, zmm0, zmmword ptr [r13+r12*4+64]
text_00303:
  {evex} vptestnmw k7{k1}, zmm7, zmmword ptr [r13+r12*4+64]
text_00304:
  {evex} vptestnmw k2{k1}, zmm16, zmmword ptr [r13+r12*4+64]
text_00305:
  {evex} vptestnmw k6{k1}, zmm31, zmmword ptr [r13+r12*4+64]
text_00306:
  {evex} vpmovb2m k0, xmm1
text_00307:
  {evex} vpmovb2m k7, xmm8
text_00308:
  {evex} vpmovb2m k2, xmm31
text_00309:
  {evex} vpmovb2m k6, xmm17
text_00310:
  {evex} vpmovb2m k0, ymm1
text_00311:
  {evex} vpmovb2m k7, ymm8
text_00312:
  {evex} vpmovb2m k2, ymm31
text_00313:
  {evex} vpmovb2m k6, ymm17
text_00314:
  {evex} vpmovb2m k0, zmm1
text_00315:
  {evex} vpmovb2m k7, zmm8
text_00316:
  {evex} vpmovb2m k2, zmm31
text_00317:
  {evex} vpmovb2m k6, zmm17
text_00318:
  {evex} vpmovw2m k0, xmm1
text_00319:
  {evex} vpmovw2m k7, xmm8
text_00320:
  {evex} vpmovw2m k2, xmm31
text_00321:
  {evex} vpmovw2m k6, xmm17
text_00322:
  {evex} vpmovw2m k0, ymm1
text_00323:
  {evex} vpmovw2m k7, ymm8
text_00324:
  {evex} vpmovw2m k2, ymm31
text_00325:
  {evex} vpmovw2m k6, ymm17
text_00326:
  {evex} vpmovw2m k0, zmm1
text_00327:
  {evex} vpmovw2m k7, zmm8
text_00328:
  {evex} vpmovw2m k2, zmm31
text_00329:
  {evex} vpmovw2m k6, zmm17
text_00330:
  {evex} vpmovm2b xmm0, k0
text_00331:
  {evex} vpmovm2b xmm7, k7
text_00332:
  {evex} vpmovm2b xmm16, k2
text_00333:
  {evex} vpmovm2b xmm31, k6
text_00334:
  {evex} vpmovm2b ymm0, k0
text_00335:
  {evex} vpmovm2b ymm7, k7
text_00336:
  {evex} vpmovm2b ymm16, k2
text_00337:
  {evex} vpmovm2b ymm31, k6
text_00338:
  {evex} vpmovm2b zmm0, k0
text_00339:
  {evex} vpmovm2b zmm7, k7
text_00340:
  {evex} vpmovm2b zmm16, k2
text_00341:
  {evex} vpmovm2b zmm31, k6
text_00342:
  {evex} vpmovm2w xmm0, k0
text_00343:
  {evex} vpmovm2w xmm7, k7
text_00344:
  {evex} vpmovm2w xmm16, k2
text_00345:
  {evex} vpmovm2w xmm31, k6
text_00346:
  {evex} vpmovm2w ymm0, k0
text_00347:
  {evex} vpmovm2w ymm7, k7
text_00348:
  {evex} vpmovm2w ymm16, k2
text_00349:
  {evex} vpmovm2w ymm31, k6
text_00350:
  {evex} vpmovm2w zmm0, k0
text_00351:
  {evex} vpmovm2w zmm7, k7
text_00352:
  {evex} vpmovm2w zmm16, k2
text_00353:
  {evex} vpmovm2w zmm31, k6
text_00354:
  {evex} vmovdqu8 xmm17{k1}{z}, xmm31
text_00355:
  {evex} vmovdqu8 xmm17{k1}{z}, xmmword ptr [r13+r12*4+64]
text_00356:
  {evex} vmovdqu8 ymm17{k1}{z}, ymm31
text_00357:
  {evex} vmovdqu8 ymm17{k1}{z}, ymmword ptr [r13+r12*4+64]
text_00358:
  {evex} vmovdqu8 zmm17{k1}{z}, zmm31
text_00359:
  {evex} vmovdqu8 zmm17{k1}{z}, zmmword ptr [r13+r12*4+64]
text_00360:
  {evex} vmovdqu16 xmm17{k1}{z}, xmm31
text_00361:
  {evex} vmovdqu16 xmm17{k1}{z}, xmmword ptr [r13+r12*4+64]
text_00362:
  {evex} vmovdqu16 ymm17{k1}{z}, ymm31
text_00363:
  {evex} vmovdqu16 ymm17{k1}{z}, ymmword ptr [r13+r12*4+64]
text_00364:
  {evex} vmovdqu16 zmm17{k1}{z}, zmm31
text_00365:
  {evex} vmovdqu16 zmm17{k1}{z}, zmmword ptr [r13+r12*4+64]
text_00366:
  {evex} vptestmb k3{k1}, xmm17, xmm31
text_00367:
  {evex} vptestmb k3{k1}, xmm17, xmmword ptr [r13+r12*4+64]
text_00368:
  {evex} vptestmb k3{k1}, ymm17, ymm31
text_00369:
  {evex} vptestmb k3{k1}, ymm17, ymmword ptr [r13+r12*4+64]
text_00370:
  {evex} vptestmb k3{k1}, zmm17, zmm31
text_00371:
  {evex} vptestmb k3{k1}, zmm17, zmmword ptr [r13+r12*4+64]
text_00372:
  {evex} vptestmw k3{k1}, xmm17, xmm31
text_00373:
  {evex} vptestmw k3{k1}, xmm17, xmmword ptr [r13+r12*4+64]
text_00374:
  {evex} vptestmw k3{k1}, ymm17, ymm31
text_00375:
  {evex} vptestmw k3{k1}, ymm17, ymmword ptr [r13+r12*4+64]
text_00376:
  {evex} vptestmw k3{k1}, zmm17, zmm31
text_00377:
  {evex} vptestmw k3{k1}, zmm17, zmmword ptr [r13+r12*4+64]
text_00378:
  {evex} vptestnmb k3{k1}, xmm17, xmm31
text_00379:
  {evex} vptestnmb k3{k1}, xmm17, xmmword ptr [r13+r12*4+64]
text_00380:
  {evex} vptestnmb k3{k1}, ymm17, ymm31
text_00381:
  {evex} vptestnmb k3{k1}, ymm17, ymmword ptr [r13+r12*4+64]
text_00382:
  {evex} vptestnmb k3{k1}, zmm17, zmm31
text_00383:
  {evex} vptestnmb k3{k1}, zmm17, zmmword ptr [r13+r12*4+64]
text_00384:
  {evex} vptestnmw k3{k1}, xmm17, xmm31
text_00385:
  {evex} vptestnmw k3{k1}, xmm17, xmmword ptr [r13+r12*4+64]
text_00386:
  {evex} vptestnmw k3{k1}, ymm17, ymm31
text_00387:
  {evex} vptestnmw k3{k1}, ymm17, ymmword ptr [r13+r12*4+64]
text_00388:
  {evex} vptestnmw k3{k1}, zmm17, zmm31
text_00389:
  {evex} vptestnmw k3{k1}, zmm17, zmmword ptr [r13+r12*4+64]
text_00390:
  {evex} vmovdqu8 xmm17{k1}, xmmword ptr [r13-2064]
text_00391:
  {evex} vmovdqu8 xmm17{k1}, xmmword ptr [r13-2048]
text_00392:
  {evex} vmovdqu8 xmm17{k1}, xmmword ptr [r13-16]
text_00393:
  {evex} vmovdqu8 xmm17{k1}, xmmword ptr [r13+0]
text_00394:
  {evex} vmovdqu8 xmm17{k1}, xmmword ptr [r13+16]
text_00395:
  {evex} vmovdqu8 xmm17{k1}, xmmword ptr [r13+2032]
text_00396:
  {evex} vmovdqu8 xmm17{k1}, xmmword ptr [r13+2048]
text_00397:
  {evex} vmovdqu8 xmmword ptr [r13-2064]{k1}, xmm31
text_00398:
  {evex} vmovdqu8 xmmword ptr [r13-2048]{k1}, xmm31
text_00399:
  {evex} vmovdqu8 xmmword ptr [r13-16]{k1}, xmm31
text_00400:
  {evex} vmovdqu8 xmmword ptr [r13+0]{k1}, xmm31
text_00401:
  {evex} vmovdqu8 xmmword ptr [r13+16]{k1}, xmm31
text_00402:
  {evex} vmovdqu8 xmmword ptr [r13+2032]{k1}, xmm31
text_00403:
  {evex} vmovdqu8 xmmword ptr [r13+2048]{k1}, xmm31
text_00404:
  {evex} vmovdqu8 ymm17{k1}, ymmword ptr [r13-4128]
text_00405:
  {evex} vmovdqu8 ymm17{k1}, ymmword ptr [r13-4096]
text_00406:
  {evex} vmovdqu8 ymm17{k1}, ymmword ptr [r13-32]
text_00407:
  {evex} vmovdqu8 ymm17{k1}, ymmword ptr [r13+0]
text_00408:
  {evex} vmovdqu8 ymm17{k1}, ymmword ptr [r13+32]
text_00409:
  {evex} vmovdqu8 ymm17{k1}, ymmword ptr [r13+4064]
text_00410:
  {evex} vmovdqu8 ymm17{k1}, ymmword ptr [r13+4096]
text_00411:
  {evex} vmovdqu8 ymmword ptr [r13-4128]{k1}, ymm31
text_00412:
  {evex} vmovdqu8 ymmword ptr [r13-4096]{k1}, ymm31
text_00413:
  {evex} vmovdqu8 ymmword ptr [r13-32]{k1}, ymm31
text_00414:
  {evex} vmovdqu8 ymmword ptr [r13+0]{k1}, ymm31
text_00415:
  {evex} vmovdqu8 ymmword ptr [r13+32]{k1}, ymm31
text_00416:
  {evex} vmovdqu8 ymmword ptr [r13+4064]{k1}, ymm31
text_00417:
  {evex} vmovdqu8 ymmword ptr [r13+4096]{k1}, ymm31
text_00418:
  {evex} vmovdqu8 zmm17{k1}, zmmword ptr [r13-8256]
text_00419:
  {evex} vmovdqu8 zmm17{k1}, zmmword ptr [r13-8192]
text_00420:
  {evex} vmovdqu8 zmm17{k1}, zmmword ptr [r13-64]
text_00421:
  {evex} vmovdqu8 zmm17{k1}, zmmword ptr [r13+0]
text_00422:
  {evex} vmovdqu8 zmm17{k1}, zmmword ptr [r13+64]
text_00423:
  {evex} vmovdqu8 zmm17{k1}, zmmword ptr [r13+8128]
text_00424:
  {evex} vmovdqu8 zmm17{k1}, zmmword ptr [r13+8192]
text_00425:
  {evex} vmovdqu8 zmmword ptr [r13-8256]{k1}, zmm31
text_00426:
  {evex} vmovdqu8 zmmword ptr [r13-8192]{k1}, zmm31
text_00427:
  {evex} vmovdqu8 zmmword ptr [r13-64]{k1}, zmm31
text_00428:
  {evex} vmovdqu8 zmmword ptr [r13+0]{k1}, zmm31
text_00429:
  {evex} vmovdqu8 zmmword ptr [r13+64]{k1}, zmm31
text_00430:
  {evex} vmovdqu8 zmmword ptr [r13+8128]{k1}, zmm31
text_00431:
  {evex} vmovdqu8 zmmword ptr [r13+8192]{k1}, zmm31
text_00432:
  {evex} vmovdqu16 xmm17{k1}, xmmword ptr [r13-2064]
text_00433:
  {evex} vmovdqu16 xmm17{k1}, xmmword ptr [r13-2048]
text_00434:
  {evex} vmovdqu16 xmm17{k1}, xmmword ptr [r13-16]
text_00435:
  {evex} vmovdqu16 xmm17{k1}, xmmword ptr [r13+0]
text_00436:
  {evex} vmovdqu16 xmm17{k1}, xmmword ptr [r13+16]
text_00437:
  {evex} vmovdqu16 xmm17{k1}, xmmword ptr [r13+2032]
text_00438:
  {evex} vmovdqu16 xmm17{k1}, xmmword ptr [r13+2048]
text_00439:
  {evex} vmovdqu16 xmmword ptr [r13-2064]{k1}, xmm31
text_00440:
  {evex} vmovdqu16 xmmword ptr [r13-2048]{k1}, xmm31
text_00441:
  {evex} vmovdqu16 xmmword ptr [r13-16]{k1}, xmm31
text_00442:
  {evex} vmovdqu16 xmmword ptr [r13+0]{k1}, xmm31
text_00443:
  {evex} vmovdqu16 xmmword ptr [r13+16]{k1}, xmm31
text_00444:
  {evex} vmovdqu16 xmmword ptr [r13+2032]{k1}, xmm31
text_00445:
  {evex} vmovdqu16 xmmword ptr [r13+2048]{k1}, xmm31
text_00446:
  {evex} vmovdqu16 ymm17{k1}, ymmword ptr [r13-4128]
text_00447:
  {evex} vmovdqu16 ymm17{k1}, ymmword ptr [r13-4096]
text_00448:
  {evex} vmovdqu16 ymm17{k1}, ymmword ptr [r13-32]
text_00449:
  {evex} vmovdqu16 ymm17{k1}, ymmword ptr [r13+0]
text_00450:
  {evex} vmovdqu16 ymm17{k1}, ymmword ptr [r13+32]
text_00451:
  {evex} vmovdqu16 ymm17{k1}, ymmword ptr [r13+4064]
text_00452:
  {evex} vmovdqu16 ymm17{k1}, ymmword ptr [r13+4096]
text_00453:
  {evex} vmovdqu16 ymmword ptr [r13-4128]{k1}, ymm31
text_00454:
  {evex} vmovdqu16 ymmword ptr [r13-4096]{k1}, ymm31
text_00455:
  {evex} vmovdqu16 ymmword ptr [r13-32]{k1}, ymm31
text_00456:
  {evex} vmovdqu16 ymmword ptr [r13+0]{k1}, ymm31
text_00457:
  {evex} vmovdqu16 ymmword ptr [r13+32]{k1}, ymm31
text_00458:
  {evex} vmovdqu16 ymmword ptr [r13+4064]{k1}, ymm31
text_00459:
  {evex} vmovdqu16 ymmword ptr [r13+4096]{k1}, ymm31
text_00460:
  {evex} vmovdqu16 zmm17{k1}, zmmword ptr [r13-8256]
text_00461:
  {evex} vmovdqu16 zmm17{k1}, zmmword ptr [r13-8192]
text_00462:
  {evex} vmovdqu16 zmm17{k1}, zmmword ptr [r13-64]
text_00463:
  {evex} vmovdqu16 zmm17{k1}, zmmword ptr [r13+0]
text_00464:
  {evex} vmovdqu16 zmm17{k1}, zmmword ptr [r13+64]
text_00465:
  {evex} vmovdqu16 zmm17{k1}, zmmword ptr [r13+8128]
text_00466:
  {evex} vmovdqu16 zmm17{k1}, zmmword ptr [r13+8192]
text_00467:
  {evex} vmovdqu16 zmmword ptr [r13-8256]{k1}, zmm31
text_00468:
  {evex} vmovdqu16 zmmword ptr [r13-8192]{k1}, zmm31
text_00469:
  {evex} vmovdqu16 zmmword ptr [r13-64]{k1}, zmm31
text_00470:
  {evex} vmovdqu16 zmmword ptr [r13+0]{k1}, zmm31
text_00471:
  {evex} vmovdqu16 zmmword ptr [r13+64]{k1}, zmm31
text_00472:
  {evex} vmovdqu16 zmmword ptr [r13+8128]{k1}, zmm31
text_00473:
  {evex} vmovdqu16 zmmword ptr [r13+8192]{k1}, zmm31
text_00474:
  {evex} vptestmb k3{k1}, xmm17, xmmword ptr [r13-2064]
text_00475:
  {evex} vptestmb k3{k1}, xmm17, xmmword ptr [r13-2048]
text_00476:
  {evex} vptestmb k3{k1}, xmm17, xmmword ptr [r13-16]
text_00477:
  {evex} vptestmb k3{k1}, xmm17, xmmword ptr [r13+0]
text_00478:
  {evex} vptestmb k3{k1}, xmm17, xmmword ptr [r13+16]
text_00479:
  {evex} vptestmb k3{k1}, xmm17, xmmword ptr [r13+2032]
text_00480:
  {evex} vptestmb k3{k1}, xmm17, xmmword ptr [r13+2048]
text_00481:
  {evex} vptestmb k3{k1}, ymm17, ymmword ptr [r13-4128]
text_00482:
  {evex} vptestmb k3{k1}, ymm17, ymmword ptr [r13-4096]
text_00483:
  {evex} vptestmb k3{k1}, ymm17, ymmword ptr [r13-32]
text_00484:
  {evex} vptestmb k3{k1}, ymm17, ymmword ptr [r13+0]
text_00485:
  {evex} vptestmb k3{k1}, ymm17, ymmword ptr [r13+32]
text_00486:
  {evex} vptestmb k3{k1}, ymm17, ymmword ptr [r13+4064]
text_00487:
  {evex} vptestmb k3{k1}, ymm17, ymmword ptr [r13+4096]
text_00488:
  {evex} vptestmb k3{k1}, zmm17, zmmword ptr [r13-8256]
text_00489:
  {evex} vptestmb k3{k1}, zmm17, zmmword ptr [r13-8192]
text_00490:
  {evex} vptestmb k3{k1}, zmm17, zmmword ptr [r13-64]
text_00491:
  {evex} vptestmb k3{k1}, zmm17, zmmword ptr [r13+0]
text_00492:
  {evex} vptestmb k3{k1}, zmm17, zmmword ptr [r13+64]
text_00493:
  {evex} vptestmb k3{k1}, zmm17, zmmword ptr [r13+8128]
text_00494:
  {evex} vptestmb k3{k1}, zmm17, zmmword ptr [r13+8192]
text_00495:
  {evex} vptestmw k3{k1}, xmm17, xmmword ptr [r13-2064]
text_00496:
  {evex} vptestmw k3{k1}, xmm17, xmmword ptr [r13-2048]
text_00497:
  {evex} vptestmw k3{k1}, xmm17, xmmword ptr [r13-16]
text_00498:
  {evex} vptestmw k3{k1}, xmm17, xmmword ptr [r13+0]
text_00499:
  {evex} vptestmw k3{k1}, xmm17, xmmword ptr [r13+16]
text_00500:
  {evex} vptestmw k3{k1}, xmm17, xmmword ptr [r13+2032]
text_00501:
  {evex} vptestmw k3{k1}, xmm17, xmmword ptr [r13+2048]
text_00502:
  {evex} vptestmw k3{k1}, ymm17, ymmword ptr [r13-4128]
text_00503:
  {evex} vptestmw k3{k1}, ymm17, ymmword ptr [r13-4096]
text_00504:
  {evex} vptestmw k3{k1}, ymm17, ymmword ptr [r13-32]
text_00505:
  {evex} vptestmw k3{k1}, ymm17, ymmword ptr [r13+0]
text_00506:
  {evex} vptestmw k3{k1}, ymm17, ymmword ptr [r13+32]
text_00507:
  {evex} vptestmw k3{k1}, ymm17, ymmword ptr [r13+4064]
text_00508:
  {evex} vptestmw k3{k1}, ymm17, ymmword ptr [r13+4096]
text_00509:
  {evex} vptestmw k3{k1}, zmm17, zmmword ptr [r13-8256]
text_00510:
  {evex} vptestmw k3{k1}, zmm17, zmmword ptr [r13-8192]
text_00511:
  {evex} vptestmw k3{k1}, zmm17, zmmword ptr [r13-64]
text_00512:
  {evex} vptestmw k3{k1}, zmm17, zmmword ptr [r13+0]
text_00513:
  {evex} vptestmw k3{k1}, zmm17, zmmword ptr [r13+64]
text_00514:
  {evex} vptestmw k3{k1}, zmm17, zmmword ptr [r13+8128]
text_00515:
  {evex} vptestmw k3{k1}, zmm17, zmmword ptr [r13+8192]
text_00516:
  {evex} vptestnmb k3{k1}, xmm17, xmmword ptr [r13-2064]
text_00517:
  {evex} vptestnmb k3{k1}, xmm17, xmmword ptr [r13-2048]
text_00518:
  {evex} vptestnmb k3{k1}, xmm17, xmmword ptr [r13-16]
text_00519:
  {evex} vptestnmb k3{k1}, xmm17, xmmword ptr [r13+0]
text_00520:
  {evex} vptestnmb k3{k1}, xmm17, xmmword ptr [r13+16]
text_00521:
  {evex} vptestnmb k3{k1}, xmm17, xmmword ptr [r13+2032]
text_00522:
  {evex} vptestnmb k3{k1}, xmm17, xmmword ptr [r13+2048]
text_00523:
  {evex} vptestnmb k3{k1}, ymm17, ymmword ptr [r13-4128]
text_00524:
  {evex} vptestnmb k3{k1}, ymm17, ymmword ptr [r13-4096]
text_00525:
  {evex} vptestnmb k3{k1}, ymm17, ymmword ptr [r13-32]
text_00526:
  {evex} vptestnmb k3{k1}, ymm17, ymmword ptr [r13+0]
text_00527:
  {evex} vptestnmb k3{k1}, ymm17, ymmword ptr [r13+32]
text_00528:
  {evex} vptestnmb k3{k1}, ymm17, ymmword ptr [r13+4064]
text_00529:
  {evex} vptestnmb k3{k1}, ymm17, ymmword ptr [r13+4096]
text_00530:
  {evex} vptestnmb k3{k1}, zmm17, zmmword ptr [r13-8256]
text_00531:
  {evex} vptestnmb k3{k1}, zmm17, zmmword ptr [r13-8192]
text_00532:
  {evex} vptestnmb k3{k1}, zmm17, zmmword ptr [r13-64]
text_00533:
  {evex} vptestnmb k3{k1}, zmm17, zmmword ptr [r13+0]
text_00534:
  {evex} vptestnmb k3{k1}, zmm17, zmmword ptr [r13+64]
text_00535:
  {evex} vptestnmb k3{k1}, zmm17, zmmword ptr [r13+8128]
text_00536:
  {evex} vptestnmb k3{k1}, zmm17, zmmword ptr [r13+8192]
text_00537:
  {evex} vptestnmw k3{k1}, xmm17, xmmword ptr [r13-2064]
text_00538:
  {evex} vptestnmw k3{k1}, xmm17, xmmword ptr [r13-2048]
text_00539:
  {evex} vptestnmw k3{k1}, xmm17, xmmword ptr [r13-16]
text_00540:
  {evex} vptestnmw k3{k1}, xmm17, xmmword ptr [r13+0]
text_00541:
  {evex} vptestnmw k3{k1}, xmm17, xmmword ptr [r13+16]
text_00542:
  {evex} vptestnmw k3{k1}, xmm17, xmmword ptr [r13+2032]
text_00543:
  {evex} vptestnmw k3{k1}, xmm17, xmmword ptr [r13+2048]
text_00544:
  {evex} vptestnmw k3{k1}, ymm17, ymmword ptr [r13-4128]
text_00545:
  {evex} vptestnmw k3{k1}, ymm17, ymmword ptr [r13-4096]
text_00546:
  {evex} vptestnmw k3{k1}, ymm17, ymmword ptr [r13-32]
text_00547:
  {evex} vptestnmw k3{k1}, ymm17, ymmword ptr [r13+0]
text_00548:
  {evex} vptestnmw k3{k1}, ymm17, ymmword ptr [r13+32]
text_00549:
  {evex} vptestnmw k3{k1}, ymm17, ymmword ptr [r13+4064]
text_00550:
  {evex} vptestnmw k3{k1}, ymm17, ymmword ptr [r13+4096]
text_00551:
  {evex} vptestnmw k3{k1}, zmm17, zmmword ptr [r13-8256]
text_00552:
  {evex} vptestnmw k3{k1}, zmm17, zmmword ptr [r13-8192]
text_00553:
  {evex} vptestnmw k3{k1}, zmm17, zmmword ptr [r13-64]
text_00554:
  {evex} vptestnmw k3{k1}, zmm17, zmmword ptr [r13+0]
text_00555:
  {evex} vptestnmw k3{k1}, zmm17, zmmword ptr [r13+64]
text_00556:
  {evex} vptestnmw k3{k1}, zmm17, zmmword ptr [r13+8128]
text_00557:
  {evex} vptestnmw k3{k1}, zmm17, zmmword ptr [r13+8192]
text_00558:
  {evex} vmovdqu8 xmm17{k1}, xmmword ptr [rax]
text_00559:
  {evex} vmovdqu8 xmm17{k1}, xmmword ptr [rip+64]
text_00560:
  {evex} vmovdqu8 xmm17{k1}, xmmword ptr [r12*8+504]
text_00561:
  {evex} vmovdqu8 xmm17{k1}, xmmword ptr [r13+r12*4+252]
text_00562:
  {evex} vmovdqu8 xmmword ptr [rax]{k1}, xmm31
text_00563:
  {evex} vmovdqu8 xmmword ptr [rip+64]{k1}, xmm31
text_00564:
  {evex} vmovdqu8 xmmword ptr [r12*8+504]{k1}, xmm31
text_00565:
  {evex} vmovdqu8 xmmword ptr [r13+r12*4+252]{k1}, xmm31
text_00566:
  {evex} vmovdqu8 ymm17{k1}, ymmword ptr [rax]
text_00567:
  {evex} vmovdqu8 ymm17{k1}, ymmword ptr [rip+64]
text_00568:
  {evex} vmovdqu8 ymm17{k1}, ymmword ptr [r12*8+504]
text_00569:
  {evex} vmovdqu8 ymm17{k1}, ymmword ptr [r13+r12*4+252]
text_00570:
  {evex} vmovdqu8 ymmword ptr [rax]{k1}, ymm31
text_00571:
  {evex} vmovdqu8 ymmword ptr [rip+64]{k1}, ymm31
text_00572:
  {evex} vmovdqu8 ymmword ptr [r12*8+504]{k1}, ymm31
text_00573:
  {evex} vmovdqu8 ymmword ptr [r13+r12*4+252]{k1}, ymm31
text_00574:
  {evex} vmovdqu8 zmm17{k1}, zmmword ptr [rax]
text_00575:
  {evex} vmovdqu8 zmm17{k1}, zmmword ptr [rip+64]
text_00576:
  {evex} vmovdqu8 zmm17{k1}, zmmword ptr [r12*8+504]
text_00577:
  {evex} vmovdqu8 zmm17{k1}, zmmword ptr [r13+r12*4+252]
text_00578:
  {evex} vmovdqu8 zmmword ptr [rax]{k1}, zmm31
text_00579:
  {evex} vmovdqu8 zmmword ptr [rip+64]{k1}, zmm31
text_00580:
  {evex} vmovdqu8 zmmword ptr [r12*8+504]{k1}, zmm31
text_00581:
  {evex} vmovdqu8 zmmword ptr [r13+r12*4+252]{k1}, zmm31
text_00582:
  {evex} vmovdqu16 xmm17{k1}, xmmword ptr [rax]
text_00583:
  {evex} vmovdqu16 xmm17{k1}, xmmword ptr [rip+64]
text_00584:
  {evex} vmovdqu16 xmm17{k1}, xmmword ptr [r12*8+504]
text_00585:
  {evex} vmovdqu16 xmm17{k1}, xmmword ptr [r13+r12*4+252]
text_00586:
  {evex} vmovdqu16 xmmword ptr [rax]{k1}, xmm31
text_00587:
  {evex} vmovdqu16 xmmword ptr [rip+64]{k1}, xmm31
text_00588:
  {evex} vmovdqu16 xmmword ptr [r12*8+504]{k1}, xmm31
text_00589:
  {evex} vmovdqu16 xmmword ptr [r13+r12*4+252]{k1}, xmm31
text_00590:
  {evex} vmovdqu16 ymm17{k1}, ymmword ptr [rax]
text_00591:
  {evex} vmovdqu16 ymm17{k1}, ymmword ptr [rip+64]
text_00592:
  {evex} vmovdqu16 ymm17{k1}, ymmword ptr [r12*8+504]
text_00593:
  {evex} vmovdqu16 ymm17{k1}, ymmword ptr [r13+r12*4+252]
text_00594:
  {evex} vmovdqu16 ymmword ptr [rax]{k1}, ymm31
text_00595:
  {evex} vmovdqu16 ymmword ptr [rip+64]{k1}, ymm31
text_00596:
  {evex} vmovdqu16 ymmword ptr [r12*8+504]{k1}, ymm31
text_00597:
  {evex} vmovdqu16 ymmword ptr [r13+r12*4+252]{k1}, ymm31
text_00598:
  {evex} vmovdqu16 zmm17{k1}, zmmword ptr [rax]
text_00599:
  {evex} vmovdqu16 zmm17{k1}, zmmword ptr [rip+64]
text_00600:
  {evex} vmovdqu16 zmm17{k1}, zmmword ptr [r12*8+504]
text_00601:
  {evex} vmovdqu16 zmm17{k1}, zmmword ptr [r13+r12*4+252]
text_00602:
  {evex} vmovdqu16 zmmword ptr [rax]{k1}, zmm31
text_00603:
  {evex} vmovdqu16 zmmword ptr [rip+64]{k1}, zmm31
text_00604:
  {evex} vmovdqu16 zmmword ptr [r12*8+504]{k1}, zmm31
text_00605:
  {evex} vmovdqu16 zmmword ptr [r13+r12*4+252]{k1}, zmm31
text_00606:
  {evex} vptestmb k3{k1}, xmm17, xmmword ptr [rax]
text_00607:
  {evex} vptestmb k3{k1}, xmm17, xmmword ptr [rip+64]
text_00608:
  {evex} vptestmb k3{k1}, xmm17, xmmword ptr [r12*8+504]
text_00609:
  {evex} vptestmb k3{k1}, xmm17, xmmword ptr [r13+r12*4+252]
text_00610:
  {evex} vptestmb k3{k1}, ymm17, ymmword ptr [rax]
text_00611:
  {evex} vptestmb k3{k1}, ymm17, ymmword ptr [rip+64]
text_00612:
  {evex} vptestmb k3{k1}, ymm17, ymmword ptr [r12*8+504]
text_00613:
  {evex} vptestmb k3{k1}, ymm17, ymmword ptr [r13+r12*4+252]
text_00614:
  {evex} vptestmb k3{k1}, zmm17, zmmword ptr [rax]
text_00615:
  {evex} vptestmb k3{k1}, zmm17, zmmword ptr [rip+64]
text_00616:
  {evex} vptestmb k3{k1}, zmm17, zmmword ptr [r12*8+504]
text_00617:
  {evex} vptestmb k3{k1}, zmm17, zmmword ptr [r13+r12*4+252]
text_00618:
  {evex} vptestmw k3{k1}, xmm17, xmmword ptr [rax]
text_00619:
  {evex} vptestmw k3{k1}, xmm17, xmmword ptr [rip+64]
text_00620:
  {evex} vptestmw k3{k1}, xmm17, xmmword ptr [r12*8+504]
text_00621:
  {evex} vptestmw k3{k1}, xmm17, xmmword ptr [r13+r12*4+252]
text_00622:
  {evex} vptestmw k3{k1}, ymm17, ymmword ptr [rax]
text_00623:
  {evex} vptestmw k3{k1}, ymm17, ymmword ptr [rip+64]
text_00624:
  {evex} vptestmw k3{k1}, ymm17, ymmword ptr [r12*8+504]
text_00625:
  {evex} vptestmw k3{k1}, ymm17, ymmword ptr [r13+r12*4+252]
text_00626:
  {evex} vptestmw k3{k1}, zmm17, zmmword ptr [rax]
text_00627:
  {evex} vptestmw k3{k1}, zmm17, zmmword ptr [rip+64]
text_00628:
  {evex} vptestmw k3{k1}, zmm17, zmmword ptr [r12*8+504]
text_00629:
  {evex} vptestmw k3{k1}, zmm17, zmmword ptr [r13+r12*4+252]
text_00630:
  {evex} vptestnmb k3{k1}, xmm17, xmmword ptr [rax]
text_00631:
  {evex} vptestnmb k3{k1}, xmm17, xmmword ptr [rip+64]
text_00632:
  {evex} vptestnmb k3{k1}, xmm17, xmmword ptr [r12*8+504]
text_00633:
  {evex} vptestnmb k3{k1}, xmm17, xmmword ptr [r13+r12*4+252]
text_00634:
  {evex} vptestnmb k3{k1}, ymm17, ymmword ptr [rax]
text_00635:
  {evex} vptestnmb k3{k1}, ymm17, ymmword ptr [rip+64]
text_00636:
  {evex} vptestnmb k3{k1}, ymm17, ymmword ptr [r12*8+504]
text_00637:
  {evex} vptestnmb k3{k1}, ymm17, ymmword ptr [r13+r12*4+252]
text_00638:
  {evex} vptestnmb k3{k1}, zmm17, zmmword ptr [rax]
text_00639:
  {evex} vptestnmb k3{k1}, zmm17, zmmword ptr [rip+64]
text_00640:
  {evex} vptestnmb k3{k1}, zmm17, zmmword ptr [r12*8+504]
text_00641:
  {evex} vptestnmb k3{k1}, zmm17, zmmword ptr [r13+r12*4+252]
text_00642:
  {evex} vptestnmw k3{k1}, xmm17, xmmword ptr [rax]
text_00643:
  {evex} vptestnmw k3{k1}, xmm17, xmmword ptr [rip+64]
text_00644:
  {evex} vptestnmw k3{k1}, xmm17, xmmword ptr [r12*8+504]
text_00645:
  {evex} vptestnmw k3{k1}, xmm17, xmmword ptr [r13+r12*4+252]
text_00646:
  {evex} vptestnmw k3{k1}, ymm17, ymmword ptr [rax]
text_00647:
  {evex} vptestnmw k3{k1}, ymm17, ymmword ptr [rip+64]
text_00648:
  {evex} vptestnmw k3{k1}, ymm17, ymmword ptr [r12*8+504]
text_00649:
  {evex} vptestnmw k3{k1}, ymm17, ymmword ptr [r13+r12*4+252]
text_00650:
  {evex} vptestnmw k3{k1}, zmm17, zmmword ptr [rax]
text_00651:
  {evex} vptestnmw k3{k1}, zmm17, zmmword ptr [rip+64]
text_00652:
  {evex} vptestnmw k3{k1}, zmm17, zmmword ptr [r12*8+504]
text_00653:
  {evex} vptestnmw k3{k1}, zmm17, zmmword ptr [r13+r12*4+252]
text_00654:
  {evex} vpmovb2m k0, xmm30
text_00655:
  {evex} vpmovb2m k1, xmm30
text_00656:
  {evex} vpmovb2m k3, xmm30
text_00657:
  {evex} vpmovb2m k7, xmm30
text_00658:
  {evex} vpmovb2m k0, ymm30
text_00659:
  {evex} vpmovb2m k1, ymm30
text_00660:
  {evex} vpmovb2m k3, ymm30
text_00661:
  {evex} vpmovb2m k7, ymm30
text_00662:
  {evex} vpmovb2m k0, zmm30
text_00663:
  {evex} vpmovb2m k1, zmm30
text_00664:
  {evex} vpmovb2m k3, zmm30
text_00665:
  {evex} vpmovb2m k7, zmm30
text_00666:
  {evex} vpmovw2m k0, xmm30
text_00667:
  {evex} vpmovw2m k1, xmm30
text_00668:
  {evex} vpmovw2m k3, xmm30
text_00669:
  {evex} vpmovw2m k7, xmm30
text_00670:
  {evex} vpmovw2m k0, ymm30
text_00671:
  {evex} vpmovw2m k1, ymm30
text_00672:
  {evex} vpmovw2m k3, ymm30
text_00673:
  {evex} vpmovw2m k7, ymm30
text_00674:
  {evex} vpmovw2m k0, zmm30
text_00675:
  {evex} vpmovw2m k1, zmm30
text_00676:
  {evex} vpmovw2m k3, zmm30
text_00677:
  {evex} vpmovw2m k7, zmm30
text_00678:
  {evex} vpmovm2b xmm31, k0
text_00679:
  {evex} vpmovm2b xmm31, k1
text_00680:
  {evex} vpmovm2b xmm31, k3
text_00681:
  {evex} vpmovm2b xmm31, k7
text_00682:
  {evex} vpmovm2b ymm31, k0
text_00683:
  {evex} vpmovm2b ymm31, k1
text_00684:
  {evex} vpmovm2b ymm31, k3
text_00685:
  {evex} vpmovm2b ymm31, k7
text_00686:
  {evex} vpmovm2b zmm31, k0
text_00687:
  {evex} vpmovm2b zmm31, k1
text_00688:
  {evex} vpmovm2b zmm31, k3
text_00689:
  {evex} vpmovm2b zmm31, k7
text_00690:
  {evex} vpmovm2w xmm31, k0
text_00691:
  {evex} vpmovm2w xmm31, k1
text_00692:
  {evex} vpmovm2w xmm31, k3
text_00693:
  {evex} vpmovm2w xmm31, k7
text_00694:
  {evex} vpmovm2w ymm31, k0
text_00695:
  {evex} vpmovm2w ymm31, k1
text_00696:
  {evex} vpmovm2w ymm31, k3
text_00697:
  {evex} vpmovm2w ymm31, k7
text_00698:
  {evex} vpmovm2w zmm31, k0
text_00699:
  {evex} vpmovm2w zmm31, k1
text_00700:
  {evex} vpmovm2w zmm31, k3
text_00701:
  {evex} vpmovm2w zmm31, k7
