.intel_syntax noprefix
.text
bws_00000:
  {evex} vpsllw xmm17, xmm31, 17
bws_00001:
  {evex} vpsllw xmm17{k1}, xmm31, 17
bws_00002:
  {evex} vpsllw xmm17{k7}, xmm31, 17
bws_00003:
  {evex} vpsllw xmm17, xmmword ptr [r13+r12*4+64], 17
bws_00004:
  {evex} vpsllw xmm17{k1}, xmmword ptr [r13+r12*4+64], 17
bws_00005:
  {evex} vpsllw xmm17{k7}, xmmword ptr [r13+r12*4+64], 17
bws_00006:
  {evex} vpsllw ymm17, ymm31, 17
bws_00007:
  {evex} vpsllw ymm17{k1}, ymm31, 17
bws_00008:
  {evex} vpsllw ymm17{k7}, ymm31, 17
bws_00009:
  {evex} vpsllw ymm17, ymmword ptr [r13+r12*4+64], 17
bws_00010:
  {evex} vpsllw ymm17{k1}, ymmword ptr [r13+r12*4+64], 17
bws_00011:
  {evex} vpsllw ymm17{k7}, ymmword ptr [r13+r12*4+64], 17
bws_00012:
  {evex} vpsllw zmm17, zmm31, 17
bws_00013:
  {evex} vpsllw zmm17{k1}, zmm31, 17
bws_00014:
  {evex} vpsllw zmm17{k7}, zmm31, 17
bws_00015:
  {evex} vpsllw zmm17, zmmword ptr [r13+r12*4+64], 17
bws_00016:
  {evex} vpsllw zmm17{k1}, zmmword ptr [r13+r12*4+64], 17
bws_00017:
  {evex} vpsllw zmm17{k7}, zmmword ptr [r13+r12*4+64], 17
bws_00018:
  {evex} vpsrlw xmm17, xmm31, 17
bws_00019:
  {evex} vpsrlw xmm17{k1}, xmm31, 17
bws_00020:
  {evex} vpsrlw xmm17{k7}, xmm31, 17
bws_00021:
  {evex} vpsrlw xmm17, xmmword ptr [r13+r12*4+64], 17
bws_00022:
  {evex} vpsrlw xmm17{k1}, xmmword ptr [r13+r12*4+64], 17
bws_00023:
  {evex} vpsrlw xmm17{k7}, xmmword ptr [r13+r12*4+64], 17
bws_00024:
  {evex} vpsrlw ymm17, ymm31, 17
bws_00025:
  {evex} vpsrlw ymm17{k1}, ymm31, 17
bws_00026:
  {evex} vpsrlw ymm17{k7}, ymm31, 17
bws_00027:
  {evex} vpsrlw ymm17, ymmword ptr [r13+r12*4+64], 17
bws_00028:
  {evex} vpsrlw ymm17{k1}, ymmword ptr [r13+r12*4+64], 17
bws_00029:
  {evex} vpsrlw ymm17{k7}, ymmword ptr [r13+r12*4+64], 17
bws_00030:
  {evex} vpsrlw zmm17, zmm31, 17
bws_00031:
  {evex} vpsrlw zmm17{k1}, zmm31, 17
bws_00032:
  {evex} vpsrlw zmm17{k7}, zmm31, 17
bws_00033:
  {evex} vpsrlw zmm17, zmmword ptr [r13+r12*4+64], 17
bws_00034:
  {evex} vpsrlw zmm17{k1}, zmmword ptr [r13+r12*4+64], 17
bws_00035:
  {evex} vpsrlw zmm17{k7}, zmmword ptr [r13+r12*4+64], 17
bws_00036:
  {evex} vpsraw xmm17, xmm31, 17
bws_00037:
  {evex} vpsraw xmm17{k1}, xmm31, 17
bws_00038:
  {evex} vpsraw xmm17{k7}, xmm31, 17
bws_00039:
  {evex} vpsraw xmm17, xmmword ptr [r13+r12*4+64], 17
bws_00040:
  {evex} vpsraw xmm17{k1}, xmmword ptr [r13+r12*4+64], 17
bws_00041:
  {evex} vpsraw xmm17{k7}, xmmword ptr [r13+r12*4+64], 17
bws_00042:
  {evex} vpsraw ymm17, ymm31, 17
bws_00043:
  {evex} vpsraw ymm17{k1}, ymm31, 17
bws_00044:
  {evex} vpsraw ymm17{k7}, ymm31, 17
bws_00045:
  {evex} vpsraw ymm17, ymmword ptr [r13+r12*4+64], 17
bws_00046:
  {evex} vpsraw ymm17{k1}, ymmword ptr [r13+r12*4+64], 17
bws_00047:
  {evex} vpsraw ymm17{k7}, ymmword ptr [r13+r12*4+64], 17
bws_00048:
  {evex} vpsraw zmm17, zmm31, 17
bws_00049:
  {evex} vpsraw zmm17{k1}, zmm31, 17
bws_00050:
  {evex} vpsraw zmm17{k7}, zmm31, 17
bws_00051:
  {evex} vpsraw zmm17, zmmword ptr [r13+r12*4+64], 17
bws_00052:
  {evex} vpsraw zmm17{k1}, zmmword ptr [r13+r12*4+64], 17
bws_00053:
  {evex} vpsraw zmm17{k7}, zmmword ptr [r13+r12*4+64], 17
bws_00054:
  {evex} vpsllvw xmm17, xmm18, xmm31
bws_00055:
  {evex} vpsllvw xmm17{k1}, xmm18, xmm31
bws_00056:
  {evex} vpsllvw xmm17{k7}, xmm18, xmm31
bws_00057:
  {evex} vpsllvw xmm17, xmm18, xmmword ptr [r13+r12*4+64]
bws_00058:
  {evex} vpsllvw xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
bws_00059:
  {evex} vpsllvw xmm17{k7}, xmm18, xmmword ptr [r13+r12*4+64]
bws_00060:
  {evex} vpsllvw ymm17, ymm18, ymm31
bws_00061:
  {evex} vpsllvw ymm17{k1}, ymm18, ymm31
bws_00062:
  {evex} vpsllvw ymm17{k7}, ymm18, ymm31
bws_00063:
  {evex} vpsllvw ymm17, ymm18, ymmword ptr [r13+r12*4+64]
bws_00064:
  {evex} vpsllvw ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
bws_00065:
  {evex} vpsllvw ymm17{k7}, ymm18, ymmword ptr [r13+r12*4+64]
bws_00066:
  {evex} vpsllvw zmm17, zmm18, zmm31
bws_00067:
  {evex} vpsllvw zmm17{k1}, zmm18, zmm31
bws_00068:
  {evex} vpsllvw zmm17{k7}, zmm18, zmm31
bws_00069:
  {evex} vpsllvw zmm17, zmm18, zmmword ptr [r13+r12*4+64]
bws_00070:
  {evex} vpsllvw zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
bws_00071:
  {evex} vpsllvw zmm17{k7}, zmm18, zmmword ptr [r13+r12*4+64]
bws_00072:
  {evex} vpsrlvw xmm17, xmm18, xmm31
bws_00073:
  {evex} vpsrlvw xmm17{k1}, xmm18, xmm31
bws_00074:
  {evex} vpsrlvw xmm17{k7}, xmm18, xmm31
bws_00075:
  {evex} vpsrlvw xmm17, xmm18, xmmword ptr [r13+r12*4+64]
bws_00076:
  {evex} vpsrlvw xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
bws_00077:
  {evex} vpsrlvw xmm17{k7}, xmm18, xmmword ptr [r13+r12*4+64]
bws_00078:
  {evex} vpsrlvw ymm17, ymm18, ymm31
bws_00079:
  {evex} vpsrlvw ymm17{k1}, ymm18, ymm31
bws_00080:
  {evex} vpsrlvw ymm17{k7}, ymm18, ymm31
bws_00081:
  {evex} vpsrlvw ymm17, ymm18, ymmword ptr [r13+r12*4+64]
bws_00082:
  {evex} vpsrlvw ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
bws_00083:
  {evex} vpsrlvw ymm17{k7}, ymm18, ymmword ptr [r13+r12*4+64]
bws_00084:
  {evex} vpsrlvw zmm17, zmm18, zmm31
bws_00085:
  {evex} vpsrlvw zmm17{k1}, zmm18, zmm31
bws_00086:
  {evex} vpsrlvw zmm17{k7}, zmm18, zmm31
bws_00087:
  {evex} vpsrlvw zmm17, zmm18, zmmword ptr [r13+r12*4+64]
bws_00088:
  {evex} vpsrlvw zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
bws_00089:
  {evex} vpsrlvw zmm17{k7}, zmm18, zmmword ptr [r13+r12*4+64]
bws_00090:
  {evex} vpsravw xmm17, xmm18, xmm31
bws_00091:
  {evex} vpsravw xmm17{k1}, xmm18, xmm31
bws_00092:
  {evex} vpsravw xmm17{k7}, xmm18, xmm31
bws_00093:
  {evex} vpsravw xmm17, xmm18, xmmword ptr [r13+r12*4+64]
bws_00094:
  {evex} vpsravw xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
bws_00095:
  {evex} vpsravw xmm17{k7}, xmm18, xmmword ptr [r13+r12*4+64]
bws_00096:
  {evex} vpsravw ymm17, ymm18, ymm31
bws_00097:
  {evex} vpsravw ymm17{k1}, ymm18, ymm31
bws_00098:
  {evex} vpsravw ymm17{k7}, ymm18, ymm31
bws_00099:
  {evex} vpsravw ymm17, ymm18, ymmword ptr [r13+r12*4+64]
bws_00100:
  {evex} vpsravw ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
bws_00101:
  {evex} vpsravw ymm17{k7}, ymm18, ymmword ptr [r13+r12*4+64]
bws_00102:
  {evex} vpsravw zmm17, zmm18, zmm31
bws_00103:
  {evex} vpsravw zmm17{k1}, zmm18, zmm31
bws_00104:
  {evex} vpsravw zmm17{k7}, zmm18, zmm31
bws_00105:
  {evex} vpsravw zmm17, zmm18, zmmword ptr [r13+r12*4+64]
bws_00106:
  {evex} vpsravw zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
bws_00107:
  {evex} vpsravw zmm17{k7}, zmm18, zmmword ptr [r13+r12*4+64]
bws_00108:
  {evex} vpsllw xmm0{k1}, xmm1, 17
bws_00109:
  {evex} vpsllw xmm7{k1}, xmm15, 17
bws_00110:
  {evex} vpsllw xmm16{k1}, xmm31, 17
bws_00111:
  {evex} vpsllw xmm31{k1}, xmm16, 17
bws_00112:
  {evex} vpsllw xmm17{k1}, xmm17, 17
bws_00113:
  {evex} vpsllw ymm0{k1}, ymm1, 17
bws_00114:
  {evex} vpsllw ymm7{k1}, ymm15, 17
bws_00115:
  {evex} vpsllw ymm16{k1}, ymm31, 17
bws_00116:
  {evex} vpsllw ymm31{k1}, ymm16, 17
bws_00117:
  {evex} vpsllw ymm17{k1}, ymm17, 17
bws_00118:
  {evex} vpsllw zmm0{k1}, zmm1, 17
bws_00119:
  {evex} vpsllw zmm7{k1}, zmm15, 17
bws_00120:
  {evex} vpsllw zmm16{k1}, zmm31, 17
bws_00121:
  {evex} vpsllw zmm31{k1}, zmm16, 17
bws_00122:
  {evex} vpsllw zmm17{k1}, zmm17, 17
bws_00123:
  {evex} vpsrlw xmm0{k1}, xmm1, 17
bws_00124:
  {evex} vpsrlw xmm7{k1}, xmm15, 17
bws_00125:
  {evex} vpsrlw xmm16{k1}, xmm31, 17
bws_00126:
  {evex} vpsrlw xmm31{k1}, xmm16, 17
bws_00127:
  {evex} vpsrlw xmm17{k1}, xmm17, 17
bws_00128:
  {evex} vpsrlw ymm0{k1}, ymm1, 17
bws_00129:
  {evex} vpsrlw ymm7{k1}, ymm15, 17
bws_00130:
  {evex} vpsrlw ymm16{k1}, ymm31, 17
bws_00131:
  {evex} vpsrlw ymm31{k1}, ymm16, 17
bws_00132:
  {evex} vpsrlw ymm17{k1}, ymm17, 17
bws_00133:
  {evex} vpsrlw zmm0{k1}, zmm1, 17
bws_00134:
  {evex} vpsrlw zmm7{k1}, zmm15, 17
bws_00135:
  {evex} vpsrlw zmm16{k1}, zmm31, 17
bws_00136:
  {evex} vpsrlw zmm31{k1}, zmm16, 17
bws_00137:
  {evex} vpsrlw zmm17{k1}, zmm17, 17
bws_00138:
  {evex} vpsraw xmm0{k1}, xmm1, 17
bws_00139:
  {evex} vpsraw xmm7{k1}, xmm15, 17
bws_00140:
  {evex} vpsraw xmm16{k1}, xmm31, 17
bws_00141:
  {evex} vpsraw xmm31{k1}, xmm16, 17
bws_00142:
  {evex} vpsraw xmm17{k1}, xmm17, 17
bws_00143:
  {evex} vpsraw ymm0{k1}, ymm1, 17
bws_00144:
  {evex} vpsraw ymm7{k1}, ymm15, 17
bws_00145:
  {evex} vpsraw ymm16{k1}, ymm31, 17
bws_00146:
  {evex} vpsraw ymm31{k1}, ymm16, 17
bws_00147:
  {evex} vpsraw ymm17{k1}, ymm17, 17
bws_00148:
  {evex} vpsraw zmm0{k1}, zmm1, 17
bws_00149:
  {evex} vpsraw zmm7{k1}, zmm15, 17
bws_00150:
  {evex} vpsraw zmm16{k1}, zmm31, 17
bws_00151:
  {evex} vpsraw zmm31{k1}, zmm16, 17
bws_00152:
  {evex} vpsraw zmm17{k1}, zmm17, 17
bws_00153:
  {evex} vpsllvw xmm0{k1}, xmm18, xmm1
bws_00154:
  {evex} vpsllvw xmm7{k1}, xmm18, xmm15
bws_00155:
  {evex} vpsllvw xmm16{k1}, xmm18, xmm31
bws_00156:
  {evex} vpsllvw xmm31{k1}, xmm18, xmm16
bws_00157:
  {evex} vpsllvw xmm17{k1}, xmm18, xmm17
bws_00158:
  {evex} vpsllvw ymm0{k1}, ymm18, ymm1
bws_00159:
  {evex} vpsllvw ymm7{k1}, ymm18, ymm15
bws_00160:
  {evex} vpsllvw ymm16{k1}, ymm18, ymm31
bws_00161:
  {evex} vpsllvw ymm31{k1}, ymm18, ymm16
bws_00162:
  {evex} vpsllvw ymm17{k1}, ymm18, ymm17
bws_00163:
  {evex} vpsllvw zmm0{k1}, zmm18, zmm1
bws_00164:
  {evex} vpsllvw zmm7{k1}, zmm18, zmm15
bws_00165:
  {evex} vpsllvw zmm16{k1}, zmm18, zmm31
bws_00166:
  {evex} vpsllvw zmm31{k1}, zmm18, zmm16
bws_00167:
  {evex} vpsllvw zmm17{k1}, zmm18, zmm17
bws_00168:
  {evex} vpsrlvw xmm0{k1}, xmm18, xmm1
bws_00169:
  {evex} vpsrlvw xmm7{k1}, xmm18, xmm15
bws_00170:
  {evex} vpsrlvw xmm16{k1}, xmm18, xmm31
bws_00171:
  {evex} vpsrlvw xmm31{k1}, xmm18, xmm16
bws_00172:
  {evex} vpsrlvw xmm17{k1}, xmm18, xmm17
bws_00173:
  {evex} vpsrlvw ymm0{k1}, ymm18, ymm1
bws_00174:
  {evex} vpsrlvw ymm7{k1}, ymm18, ymm15
bws_00175:
  {evex} vpsrlvw ymm16{k1}, ymm18, ymm31
bws_00176:
  {evex} vpsrlvw ymm31{k1}, ymm18, ymm16
bws_00177:
  {evex} vpsrlvw ymm17{k1}, ymm18, ymm17
bws_00178:
  {evex} vpsrlvw zmm0{k1}, zmm18, zmm1
bws_00179:
  {evex} vpsrlvw zmm7{k1}, zmm18, zmm15
bws_00180:
  {evex} vpsrlvw zmm16{k1}, zmm18, zmm31
bws_00181:
  {evex} vpsrlvw zmm31{k1}, zmm18, zmm16
bws_00182:
  {evex} vpsrlvw zmm17{k1}, zmm18, zmm17
bws_00183:
  {evex} vpsravw xmm0{k1}, xmm18, xmm1
bws_00184:
  {evex} vpsravw xmm7{k1}, xmm18, xmm15
bws_00185:
  {evex} vpsravw xmm16{k1}, xmm18, xmm31
bws_00186:
  {evex} vpsravw xmm31{k1}, xmm18, xmm16
bws_00187:
  {evex} vpsravw xmm17{k1}, xmm18, xmm17
bws_00188:
  {evex} vpsravw ymm0{k1}, ymm18, ymm1
bws_00189:
  {evex} vpsravw ymm7{k1}, ymm18, ymm15
bws_00190:
  {evex} vpsravw ymm16{k1}, ymm18, ymm31
bws_00191:
  {evex} vpsravw ymm31{k1}, ymm18, ymm16
bws_00192:
  {evex} vpsravw ymm17{k1}, ymm18, ymm17
bws_00193:
  {evex} vpsravw zmm0{k1}, zmm18, zmm1
bws_00194:
  {evex} vpsravw zmm7{k1}, zmm18, zmm15
bws_00195:
  {evex} vpsravw zmm16{k1}, zmm18, zmm31
bws_00196:
  {evex} vpsravw zmm31{k1}, zmm18, zmm16
bws_00197:
  {evex} vpsravw zmm17{k1}, zmm18, zmm17
bws_00198:
  {evex} vpsllw xmm17, xmm31, 17
bws_00199:
  {evex} vpsllw xmm17{k1}, xmm31, 17
bws_00200:
  {evex} vpsllw xmm17{k7}, xmm31, 17
bws_00201:
  {evex} vpsllw xmm17{k1}{z}, xmm31, 17
bws_00202:
  {evex} vpsllw xmm17{k7}{z}, xmm31, 17
bws_00203:
  {evex} vpsllw ymm17, ymm31, 17
bws_00204:
  {evex} vpsllw ymm17{k1}, ymm31, 17
bws_00205:
  {evex} vpsllw ymm17{k7}, ymm31, 17
bws_00206:
  {evex} vpsllw ymm17{k1}{z}, ymm31, 17
bws_00207:
  {evex} vpsllw ymm17{k7}{z}, ymm31, 17
bws_00208:
  {evex} vpsllw zmm17, zmm31, 17
bws_00209:
  {evex} vpsllw zmm17{k1}, zmm31, 17
bws_00210:
  {evex} vpsllw zmm17{k7}, zmm31, 17
bws_00211:
  {evex} vpsllw zmm17{k1}{z}, zmm31, 17
bws_00212:
  {evex} vpsllw zmm17{k7}{z}, zmm31, 17
bws_00213:
  {evex} vpsrlw xmm17, xmm31, 17
bws_00214:
  {evex} vpsrlw xmm17{k1}, xmm31, 17
bws_00215:
  {evex} vpsrlw xmm17{k7}, xmm31, 17
bws_00216:
  {evex} vpsrlw xmm17{k1}{z}, xmm31, 17
bws_00217:
  {evex} vpsrlw xmm17{k7}{z}, xmm31, 17
bws_00218:
  {evex} vpsrlw ymm17, ymm31, 17
bws_00219:
  {evex} vpsrlw ymm17{k1}, ymm31, 17
bws_00220:
  {evex} vpsrlw ymm17{k7}, ymm31, 17
bws_00221:
  {evex} vpsrlw ymm17{k1}{z}, ymm31, 17
bws_00222:
  {evex} vpsrlw ymm17{k7}{z}, ymm31, 17
bws_00223:
  {evex} vpsrlw zmm17, zmm31, 17
bws_00224:
  {evex} vpsrlw zmm17{k1}, zmm31, 17
bws_00225:
  {evex} vpsrlw zmm17{k7}, zmm31, 17
bws_00226:
  {evex} vpsrlw zmm17{k1}{z}, zmm31, 17
bws_00227:
  {evex} vpsrlw zmm17{k7}{z}, zmm31, 17
bws_00228:
  {evex} vpsraw xmm17, xmm31, 17
bws_00229:
  {evex} vpsraw xmm17{k1}, xmm31, 17
bws_00230:
  {evex} vpsraw xmm17{k7}, xmm31, 17
bws_00231:
  {evex} vpsraw xmm17{k1}{z}, xmm31, 17
bws_00232:
  {evex} vpsraw xmm17{k7}{z}, xmm31, 17
bws_00233:
  {evex} vpsraw ymm17, ymm31, 17
bws_00234:
  {evex} vpsraw ymm17{k1}, ymm31, 17
bws_00235:
  {evex} vpsraw ymm17{k7}, ymm31, 17
bws_00236:
  {evex} vpsraw ymm17{k1}{z}, ymm31, 17
bws_00237:
  {evex} vpsraw ymm17{k7}{z}, ymm31, 17
bws_00238:
  {evex} vpsraw zmm17, zmm31, 17
bws_00239:
  {evex} vpsraw zmm17{k1}, zmm31, 17
bws_00240:
  {evex} vpsraw zmm17{k7}, zmm31, 17
bws_00241:
  {evex} vpsraw zmm17{k1}{z}, zmm31, 17
bws_00242:
  {evex} vpsraw zmm17{k7}{z}, zmm31, 17
bws_00243:
  {evex} vpsllvw xmm17, xmm18, xmm31
bws_00244:
  {evex} vpsllvw xmm17{k1}, xmm18, xmm31
bws_00245:
  {evex} vpsllvw xmm17{k7}, xmm18, xmm31
bws_00246:
  {evex} vpsllvw xmm17{k1}{z}, xmm18, xmm31
bws_00247:
  {evex} vpsllvw xmm17{k7}{z}, xmm18, xmm31
bws_00248:
  {evex} vpsllvw ymm17, ymm18, ymm31
bws_00249:
  {evex} vpsllvw ymm17{k1}, ymm18, ymm31
bws_00250:
  {evex} vpsllvw ymm17{k7}, ymm18, ymm31
bws_00251:
  {evex} vpsllvw ymm17{k1}{z}, ymm18, ymm31
bws_00252:
  {evex} vpsllvw ymm17{k7}{z}, ymm18, ymm31
bws_00253:
  {evex} vpsllvw zmm17, zmm18, zmm31
bws_00254:
  {evex} vpsllvw zmm17{k1}, zmm18, zmm31
bws_00255:
  {evex} vpsllvw zmm17{k7}, zmm18, zmm31
bws_00256:
  {evex} vpsllvw zmm17{k1}{z}, zmm18, zmm31
bws_00257:
  {evex} vpsllvw zmm17{k7}{z}, zmm18, zmm31
bws_00258:
  {evex} vpsrlvw xmm17, xmm18, xmm31
bws_00259:
  {evex} vpsrlvw xmm17{k1}, xmm18, xmm31
bws_00260:
  {evex} vpsrlvw xmm17{k7}, xmm18, xmm31
bws_00261:
  {evex} vpsrlvw xmm17{k1}{z}, xmm18, xmm31
bws_00262:
  {evex} vpsrlvw xmm17{k7}{z}, xmm18, xmm31
bws_00263:
  {evex} vpsrlvw ymm17, ymm18, ymm31
bws_00264:
  {evex} vpsrlvw ymm17{k1}, ymm18, ymm31
bws_00265:
  {evex} vpsrlvw ymm17{k7}, ymm18, ymm31
bws_00266:
  {evex} vpsrlvw ymm17{k1}{z}, ymm18, ymm31
bws_00267:
  {evex} vpsrlvw ymm17{k7}{z}, ymm18, ymm31
bws_00268:
  {evex} vpsrlvw zmm17, zmm18, zmm31
bws_00269:
  {evex} vpsrlvw zmm17{k1}, zmm18, zmm31
bws_00270:
  {evex} vpsrlvw zmm17{k7}, zmm18, zmm31
bws_00271:
  {evex} vpsrlvw zmm17{k1}{z}, zmm18, zmm31
bws_00272:
  {evex} vpsrlvw zmm17{k7}{z}, zmm18, zmm31
bws_00273:
  {evex} vpsravw xmm17, xmm18, xmm31
bws_00274:
  {evex} vpsravw xmm17{k1}, xmm18, xmm31
bws_00275:
  {evex} vpsravw xmm17{k7}, xmm18, xmm31
bws_00276:
  {evex} vpsravw xmm17{k1}{z}, xmm18, xmm31
bws_00277:
  {evex} vpsravw xmm17{k7}{z}, xmm18, xmm31
bws_00278:
  {evex} vpsravw ymm17, ymm18, ymm31
bws_00279:
  {evex} vpsravw ymm17{k1}, ymm18, ymm31
bws_00280:
  {evex} vpsravw ymm17{k7}, ymm18, ymm31
bws_00281:
  {evex} vpsravw ymm17{k1}{z}, ymm18, ymm31
bws_00282:
  {evex} vpsravw ymm17{k7}{z}, ymm18, ymm31
bws_00283:
  {evex} vpsravw zmm17, zmm18, zmm31
bws_00284:
  {evex} vpsravw zmm17{k1}, zmm18, zmm31
bws_00285:
  {evex} vpsravw zmm17{k7}, zmm18, zmm31
bws_00286:
  {evex} vpsravw zmm17{k1}{z}, zmm18, zmm31
bws_00287:
  {evex} vpsravw zmm17{k7}{z}, zmm18, zmm31
bws_00288:
  {evex} vpsllw xmm17{k1}, xmmword ptr [r13-2064], 17
bws_00289:
  {evex} vpsllw xmm17{k1}, xmmword ptr [r13-2048], 17
bws_00290:
  {evex} vpsllw xmm17{k1}, xmmword ptr [r13+2032], 17
bws_00291:
  {evex} vpsllw xmm17{k1}, xmmword ptr [r13+2048], 17
bws_00292:
  {evex} vpsllw xmm17{k1}, xmmword ptr [r13+17], 17
bws_00293:
  {evex} vpsllw xmm17{k1}, xmmword ptr [r13-17], 17
bws_00294:
  {evex} vpsllw ymm17{k1}, ymmword ptr [r13-4128], 17
bws_00295:
  {evex} vpsllw ymm17{k1}, ymmword ptr [r13-4096], 17
bws_00296:
  {evex} vpsllw ymm17{k1}, ymmword ptr [r13+4064], 17
bws_00297:
  {evex} vpsllw ymm17{k1}, ymmword ptr [r13+4096], 17
bws_00298:
  {evex} vpsllw ymm17{k1}, ymmword ptr [r13+33], 17
bws_00299:
  {evex} vpsllw ymm17{k1}, ymmword ptr [r13-33], 17
bws_00300:
  {evex} vpsllw zmm17{k1}, zmmword ptr [r13-8256], 17
bws_00301:
  {evex} vpsllw zmm17{k1}, zmmword ptr [r13-8192], 17
bws_00302:
  {evex} vpsllw zmm17{k1}, zmmword ptr [r13+8128], 17
bws_00303:
  {evex} vpsllw zmm17{k1}, zmmword ptr [r13+8192], 17
bws_00304:
  {evex} vpsllw zmm17{k1}, zmmword ptr [r13+65], 17
bws_00305:
  {evex} vpsllw zmm17{k1}, zmmword ptr [r13-65], 17
bws_00306:
  {evex} vpsrlw xmm17{k1}, xmmword ptr [r13-2064], 17
bws_00307:
  {evex} vpsrlw xmm17{k1}, xmmword ptr [r13-2048], 17
bws_00308:
  {evex} vpsrlw xmm17{k1}, xmmword ptr [r13+2032], 17
bws_00309:
  {evex} vpsrlw xmm17{k1}, xmmword ptr [r13+2048], 17
bws_00310:
  {evex} vpsrlw xmm17{k1}, xmmword ptr [r13+17], 17
bws_00311:
  {evex} vpsrlw xmm17{k1}, xmmword ptr [r13-17], 17
bws_00312:
  {evex} vpsrlw ymm17{k1}, ymmword ptr [r13-4128], 17
bws_00313:
  {evex} vpsrlw ymm17{k1}, ymmword ptr [r13-4096], 17
bws_00314:
  {evex} vpsrlw ymm17{k1}, ymmword ptr [r13+4064], 17
bws_00315:
  {evex} vpsrlw ymm17{k1}, ymmword ptr [r13+4096], 17
bws_00316:
  {evex} vpsrlw ymm17{k1}, ymmword ptr [r13+33], 17
bws_00317:
  {evex} vpsrlw ymm17{k1}, ymmword ptr [r13-33], 17
bws_00318:
  {evex} vpsrlw zmm17{k1}, zmmword ptr [r13-8256], 17
bws_00319:
  {evex} vpsrlw zmm17{k1}, zmmword ptr [r13-8192], 17
bws_00320:
  {evex} vpsrlw zmm17{k1}, zmmword ptr [r13+8128], 17
bws_00321:
  {evex} vpsrlw zmm17{k1}, zmmword ptr [r13+8192], 17
bws_00322:
  {evex} vpsrlw zmm17{k1}, zmmword ptr [r13+65], 17
bws_00323:
  {evex} vpsrlw zmm17{k1}, zmmword ptr [r13-65], 17
bws_00324:
  {evex} vpsraw xmm17{k1}, xmmword ptr [r13-2064], 17
bws_00325:
  {evex} vpsraw xmm17{k1}, xmmword ptr [r13-2048], 17
bws_00326:
  {evex} vpsraw xmm17{k1}, xmmword ptr [r13+2032], 17
bws_00327:
  {evex} vpsraw xmm17{k1}, xmmword ptr [r13+2048], 17
bws_00328:
  {evex} vpsraw xmm17{k1}, xmmword ptr [r13+17], 17
bws_00329:
  {evex} vpsraw xmm17{k1}, xmmword ptr [r13-17], 17
bws_00330:
  {evex} vpsraw ymm17{k1}, ymmword ptr [r13-4128], 17
bws_00331:
  {evex} vpsraw ymm17{k1}, ymmword ptr [r13-4096], 17
bws_00332:
  {evex} vpsraw ymm17{k1}, ymmword ptr [r13+4064], 17
bws_00333:
  {evex} vpsraw ymm17{k1}, ymmword ptr [r13+4096], 17
bws_00334:
  {evex} vpsraw ymm17{k1}, ymmword ptr [r13+33], 17
bws_00335:
  {evex} vpsraw ymm17{k1}, ymmword ptr [r13-33], 17
bws_00336:
  {evex} vpsraw zmm17{k1}, zmmword ptr [r13-8256], 17
bws_00337:
  {evex} vpsraw zmm17{k1}, zmmword ptr [r13-8192], 17
bws_00338:
  {evex} vpsraw zmm17{k1}, zmmword ptr [r13+8128], 17
bws_00339:
  {evex} vpsraw zmm17{k1}, zmmword ptr [r13+8192], 17
bws_00340:
  {evex} vpsraw zmm17{k1}, zmmword ptr [r13+65], 17
bws_00341:
  {evex} vpsraw zmm17{k1}, zmmword ptr [r13-65], 17
bws_00342:
  {evex} vpsllvw xmm17{k1}, xmm18, xmmword ptr [r13-2064]
bws_00343:
  {evex} vpsllvw xmm17{k1}, xmm18, xmmword ptr [r13-2048]
bws_00344:
  {evex} vpsllvw xmm17{k1}, xmm18, xmmword ptr [r13+2032]
bws_00345:
  {evex} vpsllvw xmm17{k1}, xmm18, xmmword ptr [r13+2048]
bws_00346:
  {evex} vpsllvw xmm17{k1}, xmm18, xmmword ptr [r13+17]
bws_00347:
  {evex} vpsllvw xmm17{k1}, xmm18, xmmword ptr [r13-17]
bws_00348:
  {evex} vpsllvw ymm17{k1}, ymm18, ymmword ptr [r13-4128]
bws_00349:
  {evex} vpsllvw ymm17{k1}, ymm18, ymmword ptr [r13-4096]
bws_00350:
  {evex} vpsllvw ymm17{k1}, ymm18, ymmword ptr [r13+4064]
bws_00351:
  {evex} vpsllvw ymm17{k1}, ymm18, ymmword ptr [r13+4096]
bws_00352:
  {evex} vpsllvw ymm17{k1}, ymm18, ymmword ptr [r13+33]
bws_00353:
  {evex} vpsllvw ymm17{k1}, ymm18, ymmword ptr [r13-33]
bws_00354:
  {evex} vpsllvw zmm17{k1}, zmm18, zmmword ptr [r13-8256]
bws_00355:
  {evex} vpsllvw zmm17{k1}, zmm18, zmmword ptr [r13-8192]
bws_00356:
  {evex} vpsllvw zmm17{k1}, zmm18, zmmword ptr [r13+8128]
bws_00357:
  {evex} vpsllvw zmm17{k1}, zmm18, zmmword ptr [r13+8192]
bws_00358:
  {evex} vpsllvw zmm17{k1}, zmm18, zmmword ptr [r13+65]
bws_00359:
  {evex} vpsllvw zmm17{k1}, zmm18, zmmword ptr [r13-65]
bws_00360:
  {evex} vpsrlvw xmm17{k1}, xmm18, xmmword ptr [r13-2064]
bws_00361:
  {evex} vpsrlvw xmm17{k1}, xmm18, xmmword ptr [r13-2048]
bws_00362:
  {evex} vpsrlvw xmm17{k1}, xmm18, xmmword ptr [r13+2032]
bws_00363:
  {evex} vpsrlvw xmm17{k1}, xmm18, xmmword ptr [r13+2048]
bws_00364:
  {evex} vpsrlvw xmm17{k1}, xmm18, xmmword ptr [r13+17]
bws_00365:
  {evex} vpsrlvw xmm17{k1}, xmm18, xmmword ptr [r13-17]
bws_00366:
  {evex} vpsrlvw ymm17{k1}, ymm18, ymmword ptr [r13-4128]
bws_00367:
  {evex} vpsrlvw ymm17{k1}, ymm18, ymmword ptr [r13-4096]
bws_00368:
  {evex} vpsrlvw ymm17{k1}, ymm18, ymmword ptr [r13+4064]
bws_00369:
  {evex} vpsrlvw ymm17{k1}, ymm18, ymmword ptr [r13+4096]
bws_00370:
  {evex} vpsrlvw ymm17{k1}, ymm18, ymmword ptr [r13+33]
bws_00371:
  {evex} vpsrlvw ymm17{k1}, ymm18, ymmword ptr [r13-33]
bws_00372:
  {evex} vpsrlvw zmm17{k1}, zmm18, zmmword ptr [r13-8256]
bws_00373:
  {evex} vpsrlvw zmm17{k1}, zmm18, zmmword ptr [r13-8192]
bws_00374:
  {evex} vpsrlvw zmm17{k1}, zmm18, zmmword ptr [r13+8128]
bws_00375:
  {evex} vpsrlvw zmm17{k1}, zmm18, zmmword ptr [r13+8192]
bws_00376:
  {evex} vpsrlvw zmm17{k1}, zmm18, zmmword ptr [r13+65]
bws_00377:
  {evex} vpsrlvw zmm17{k1}, zmm18, zmmword ptr [r13-65]
bws_00378:
  {evex} vpsravw xmm17{k1}, xmm18, xmmword ptr [r13-2064]
bws_00379:
  {evex} vpsravw xmm17{k1}, xmm18, xmmword ptr [r13-2048]
bws_00380:
  {evex} vpsravw xmm17{k1}, xmm18, xmmword ptr [r13+2032]
bws_00381:
  {evex} vpsravw xmm17{k1}, xmm18, xmmword ptr [r13+2048]
bws_00382:
  {evex} vpsravw xmm17{k1}, xmm18, xmmword ptr [r13+17]
bws_00383:
  {evex} vpsravw xmm17{k1}, xmm18, xmmword ptr [r13-17]
bws_00384:
  {evex} vpsravw ymm17{k1}, ymm18, ymmword ptr [r13-4128]
bws_00385:
  {evex} vpsravw ymm17{k1}, ymm18, ymmword ptr [r13-4096]
bws_00386:
  {evex} vpsravw ymm17{k1}, ymm18, ymmword ptr [r13+4064]
bws_00387:
  {evex} vpsravw ymm17{k1}, ymm18, ymmword ptr [r13+4096]
bws_00388:
  {evex} vpsravw ymm17{k1}, ymm18, ymmword ptr [r13+33]
bws_00389:
  {evex} vpsravw ymm17{k1}, ymm18, ymmword ptr [r13-33]
bws_00390:
  {evex} vpsravw zmm17{k1}, zmm18, zmmword ptr [r13-8256]
bws_00391:
  {evex} vpsravw zmm17{k1}, zmm18, zmmword ptr [r13-8192]
bws_00392:
  {evex} vpsravw zmm17{k1}, zmm18, zmmword ptr [r13+8128]
bws_00393:
  {evex} vpsravw zmm17{k1}, zmm18, zmmword ptr [r13+8192]
bws_00394:
  {evex} vpsravw zmm17{k1}, zmm18, zmmword ptr [r13+65]
bws_00395:
  {evex} vpsravw zmm17{k1}, zmm18, zmmword ptr [r13-65]
bws_00396:
  {evex} vpsllw xmm17{k1}, xmmword ptr [rax], 17
bws_00397:
  {evex} vpsllw xmm17{k1}, xmmword ptr [rip+64], 17
bws_00398:
  {evex} vpsllw xmm17{k1}, xmmword ptr [r12*8+508], 17
bws_00399:
  {evex} vpsllw xmm17{k1}, xmmword ptr [r13+r12*4+252], 17
bws_00400:
  {evex} vpsllw ymm17{k1}, ymmword ptr [rax], 17
bws_00401:
  {evex} vpsllw ymm17{k1}, ymmword ptr [rip+64], 17
bws_00402:
  {evex} vpsllw ymm17{k1}, ymmword ptr [r12*8+508], 17
bws_00403:
  {evex} vpsllw ymm17{k1}, ymmword ptr [r13+r12*4+252], 17
bws_00404:
  {evex} vpsllw zmm17{k1}, zmmword ptr [rax], 17
bws_00405:
  {evex} vpsllw zmm17{k1}, zmmword ptr [rip+64], 17
bws_00406:
  {evex} vpsllw zmm17{k1}, zmmword ptr [r12*8+508], 17
bws_00407:
  {evex} vpsllw zmm17{k1}, zmmword ptr [r13+r12*4+252], 17
bws_00408:
  {evex} vpsrlw xmm17{k1}, xmmword ptr [rax], 17
bws_00409:
  {evex} vpsrlw xmm17{k1}, xmmword ptr [rip+64], 17
bws_00410:
  {evex} vpsrlw xmm17{k1}, xmmword ptr [r12*8+508], 17
bws_00411:
  {evex} vpsrlw xmm17{k1}, xmmword ptr [r13+r12*4+252], 17
bws_00412:
  {evex} vpsrlw ymm17{k1}, ymmword ptr [rax], 17
bws_00413:
  {evex} vpsrlw ymm17{k1}, ymmword ptr [rip+64], 17
bws_00414:
  {evex} vpsrlw ymm17{k1}, ymmword ptr [r12*8+508], 17
bws_00415:
  {evex} vpsrlw ymm17{k1}, ymmword ptr [r13+r12*4+252], 17
bws_00416:
  {evex} vpsrlw zmm17{k1}, zmmword ptr [rax], 17
bws_00417:
  {evex} vpsrlw zmm17{k1}, zmmword ptr [rip+64], 17
bws_00418:
  {evex} vpsrlw zmm17{k1}, zmmword ptr [r12*8+508], 17
bws_00419:
  {evex} vpsrlw zmm17{k1}, zmmword ptr [r13+r12*4+252], 17
bws_00420:
  {evex} vpsraw xmm17{k1}, xmmword ptr [rax], 17
bws_00421:
  {evex} vpsraw xmm17{k1}, xmmword ptr [rip+64], 17
bws_00422:
  {evex} vpsraw xmm17{k1}, xmmword ptr [r12*8+508], 17
bws_00423:
  {evex} vpsraw xmm17{k1}, xmmword ptr [r13+r12*4+252], 17
bws_00424:
  {evex} vpsraw ymm17{k1}, ymmword ptr [rax], 17
bws_00425:
  {evex} vpsraw ymm17{k1}, ymmword ptr [rip+64], 17
bws_00426:
  {evex} vpsraw ymm17{k1}, ymmword ptr [r12*8+508], 17
bws_00427:
  {evex} vpsraw ymm17{k1}, ymmword ptr [r13+r12*4+252], 17
bws_00428:
  {evex} vpsraw zmm17{k1}, zmmword ptr [rax], 17
bws_00429:
  {evex} vpsraw zmm17{k1}, zmmword ptr [rip+64], 17
bws_00430:
  {evex} vpsraw zmm17{k1}, zmmword ptr [r12*8+508], 17
bws_00431:
  {evex} vpsraw zmm17{k1}, zmmword ptr [r13+r12*4+252], 17
bws_00432:
  {evex} vpsllvw xmm17{k1}, xmm18, xmmword ptr [rax]
bws_00433:
  {evex} vpsllvw xmm17{k1}, xmm18, xmmword ptr [rip+64]
bws_00434:
  {evex} vpsllvw xmm17{k1}, xmm18, xmmword ptr [r12*8+508]
bws_00435:
  {evex} vpsllvw xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+252]
bws_00436:
  {evex} vpsllvw ymm17{k1}, ymm18, ymmword ptr [rax]
bws_00437:
  {evex} vpsllvw ymm17{k1}, ymm18, ymmword ptr [rip+64]
bws_00438:
  {evex} vpsllvw ymm17{k1}, ymm18, ymmword ptr [r12*8+508]
bws_00439:
  {evex} vpsllvw ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+252]
bws_00440:
  {evex} vpsllvw zmm17{k1}, zmm18, zmmword ptr [rax]
bws_00441:
  {evex} vpsllvw zmm17{k1}, zmm18, zmmword ptr [rip+64]
bws_00442:
  {evex} vpsllvw zmm17{k1}, zmm18, zmmword ptr [r12*8+508]
bws_00443:
  {evex} vpsllvw zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+252]
bws_00444:
  {evex} vpsrlvw xmm17{k1}, xmm18, xmmword ptr [rax]
bws_00445:
  {evex} vpsrlvw xmm17{k1}, xmm18, xmmword ptr [rip+64]
bws_00446:
  {evex} vpsrlvw xmm17{k1}, xmm18, xmmword ptr [r12*8+508]
bws_00447:
  {evex} vpsrlvw xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+252]
bws_00448:
  {evex} vpsrlvw ymm17{k1}, ymm18, ymmword ptr [rax]
bws_00449:
  {evex} vpsrlvw ymm17{k1}, ymm18, ymmword ptr [rip+64]
bws_00450:
  {evex} vpsrlvw ymm17{k1}, ymm18, ymmword ptr [r12*8+508]
bws_00451:
  {evex} vpsrlvw ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+252]
bws_00452:
  {evex} vpsrlvw zmm17{k1}, zmm18, zmmword ptr [rax]
bws_00453:
  {evex} vpsrlvw zmm17{k1}, zmm18, zmmword ptr [rip+64]
bws_00454:
  {evex} vpsrlvw zmm17{k1}, zmm18, zmmword ptr [r12*8+508]
bws_00455:
  {evex} vpsrlvw zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+252]
bws_00456:
  {evex} vpsravw xmm17{k1}, xmm18, xmmword ptr [rax]
bws_00457:
  {evex} vpsravw xmm17{k1}, xmm18, xmmword ptr [rip+64]
bws_00458:
  {evex} vpsravw xmm17{k1}, xmm18, xmmword ptr [r12*8+508]
bws_00459:
  {evex} vpsravw xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+252]
bws_00460:
  {evex} vpsravw ymm17{k1}, ymm18, ymmword ptr [rax]
bws_00461:
  {evex} vpsravw ymm17{k1}, ymm18, ymmword ptr [rip+64]
bws_00462:
  {evex} vpsravw ymm17{k1}, ymm18, ymmword ptr [r12*8+508]
bws_00463:
  {evex} vpsravw ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+252]
bws_00464:
  {evex} vpsravw zmm17{k1}, zmm18, zmmword ptr [rax]
bws_00465:
  {evex} vpsravw zmm17{k1}, zmm18, zmmword ptr [rip+64]
bws_00466:
  {evex} vpsravw zmm17{k1}, zmm18, zmmword ptr [r12*8+508]
bws_00467:
  {evex} vpsravw zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+252]
bws_00468:
  {evex} vpsllw xmm17{k1}, xmm31, 0
bws_00469:
  {evex} vpsllw xmm17{k1}, xmm31, 1
bws_00470:
  {evex} vpsllw xmm17{k1}, xmm31, 15
bws_00471:
  {evex} vpsllw xmm17{k1}, xmm31, 16
bws_00472:
  {evex} vpsllw xmm17{k1}, xmm31, 31
bws_00473:
  {evex} vpsllw xmm17{k1}, xmm31, 32
bws_00474:
  {evex} vpsllw xmm17{k1}, xmm31, 63
bws_00475:
  {evex} vpsllw xmm17{k1}, xmm31, 127
bws_00476:
  {evex} vpsllw xmm17{k1}, xmm31, 128
bws_00477:
  {evex} vpsllw xmm17{k1}, xmm31, 255
bws_00478:
  {evex} vpsllw ymm17{k1}, ymm31, 0
bws_00479:
  {evex} vpsllw ymm17{k1}, ymm31, 1
bws_00480:
  {evex} vpsllw ymm17{k1}, ymm31, 15
bws_00481:
  {evex} vpsllw ymm17{k1}, ymm31, 16
bws_00482:
  {evex} vpsllw ymm17{k1}, ymm31, 31
bws_00483:
  {evex} vpsllw ymm17{k1}, ymm31, 32
bws_00484:
  {evex} vpsllw ymm17{k1}, ymm31, 63
bws_00485:
  {evex} vpsllw ymm17{k1}, ymm31, 127
bws_00486:
  {evex} vpsllw ymm17{k1}, ymm31, 128
bws_00487:
  {evex} vpsllw ymm17{k1}, ymm31, 255
bws_00488:
  {evex} vpsllw zmm17{k1}, zmm31, 0
bws_00489:
  {evex} vpsllw zmm17{k1}, zmm31, 1
bws_00490:
  {evex} vpsllw zmm17{k1}, zmm31, 15
bws_00491:
  {evex} vpsllw zmm17{k1}, zmm31, 16
bws_00492:
  {evex} vpsllw zmm17{k1}, zmm31, 31
bws_00493:
  {evex} vpsllw zmm17{k1}, zmm31, 32
bws_00494:
  {evex} vpsllw zmm17{k1}, zmm31, 63
bws_00495:
  {evex} vpsllw zmm17{k1}, zmm31, 127
bws_00496:
  {evex} vpsllw zmm17{k1}, zmm31, 128
bws_00497:
  {evex} vpsllw zmm17{k1}, zmm31, 255
bws_00498:
  {evex} vpsrlw xmm17{k1}, xmm31, 0
bws_00499:
  {evex} vpsrlw xmm17{k1}, xmm31, 1
bws_00500:
  {evex} vpsrlw xmm17{k1}, xmm31, 15
bws_00501:
  {evex} vpsrlw xmm17{k1}, xmm31, 16
bws_00502:
  {evex} vpsrlw xmm17{k1}, xmm31, 31
bws_00503:
  {evex} vpsrlw xmm17{k1}, xmm31, 32
bws_00504:
  {evex} vpsrlw xmm17{k1}, xmm31, 63
bws_00505:
  {evex} vpsrlw xmm17{k1}, xmm31, 127
bws_00506:
  {evex} vpsrlw xmm17{k1}, xmm31, 128
bws_00507:
  {evex} vpsrlw xmm17{k1}, xmm31, 255
bws_00508:
  {evex} vpsrlw ymm17{k1}, ymm31, 0
bws_00509:
  {evex} vpsrlw ymm17{k1}, ymm31, 1
bws_00510:
  {evex} vpsrlw ymm17{k1}, ymm31, 15
bws_00511:
  {evex} vpsrlw ymm17{k1}, ymm31, 16
bws_00512:
  {evex} vpsrlw ymm17{k1}, ymm31, 31
bws_00513:
  {evex} vpsrlw ymm17{k1}, ymm31, 32
bws_00514:
  {evex} vpsrlw ymm17{k1}, ymm31, 63
bws_00515:
  {evex} vpsrlw ymm17{k1}, ymm31, 127
bws_00516:
  {evex} vpsrlw ymm17{k1}, ymm31, 128
bws_00517:
  {evex} vpsrlw ymm17{k1}, ymm31, 255
bws_00518:
  {evex} vpsrlw zmm17{k1}, zmm31, 0
bws_00519:
  {evex} vpsrlw zmm17{k1}, zmm31, 1
bws_00520:
  {evex} vpsrlw zmm17{k1}, zmm31, 15
bws_00521:
  {evex} vpsrlw zmm17{k1}, zmm31, 16
bws_00522:
  {evex} vpsrlw zmm17{k1}, zmm31, 31
bws_00523:
  {evex} vpsrlw zmm17{k1}, zmm31, 32
bws_00524:
  {evex} vpsrlw zmm17{k1}, zmm31, 63
bws_00525:
  {evex} vpsrlw zmm17{k1}, zmm31, 127
bws_00526:
  {evex} vpsrlw zmm17{k1}, zmm31, 128
bws_00527:
  {evex} vpsrlw zmm17{k1}, zmm31, 255
bws_00528:
  {evex} vpsraw xmm17{k1}, xmm31, 0
bws_00529:
  {evex} vpsraw xmm17{k1}, xmm31, 1
bws_00530:
  {evex} vpsraw xmm17{k1}, xmm31, 15
bws_00531:
  {evex} vpsraw xmm17{k1}, xmm31, 16
bws_00532:
  {evex} vpsraw xmm17{k1}, xmm31, 31
bws_00533:
  {evex} vpsraw xmm17{k1}, xmm31, 32
bws_00534:
  {evex} vpsraw xmm17{k1}, xmm31, 63
bws_00535:
  {evex} vpsraw xmm17{k1}, xmm31, 127
bws_00536:
  {evex} vpsraw xmm17{k1}, xmm31, 128
bws_00537:
  {evex} vpsraw xmm17{k1}, xmm31, 255
bws_00538:
  {evex} vpsraw ymm17{k1}, ymm31, 0
bws_00539:
  {evex} vpsraw ymm17{k1}, ymm31, 1
bws_00540:
  {evex} vpsraw ymm17{k1}, ymm31, 15
bws_00541:
  {evex} vpsraw ymm17{k1}, ymm31, 16
bws_00542:
  {evex} vpsraw ymm17{k1}, ymm31, 31
bws_00543:
  {evex} vpsraw ymm17{k1}, ymm31, 32
bws_00544:
  {evex} vpsraw ymm17{k1}, ymm31, 63
bws_00545:
  {evex} vpsraw ymm17{k1}, ymm31, 127
bws_00546:
  {evex} vpsraw ymm17{k1}, ymm31, 128
bws_00547:
  {evex} vpsraw ymm17{k1}, ymm31, 255
bws_00548:
  {evex} vpsraw zmm17{k1}, zmm31, 0
bws_00549:
  {evex} vpsraw zmm17{k1}, zmm31, 1
bws_00550:
  {evex} vpsraw zmm17{k1}, zmm31, 15
bws_00551:
  {evex} vpsraw zmm17{k1}, zmm31, 16
bws_00552:
  {evex} vpsraw zmm17{k1}, zmm31, 31
bws_00553:
  {evex} vpsraw zmm17{k1}, zmm31, 32
bws_00554:
  {evex} vpsraw zmm17{k1}, zmm31, 63
bws_00555:
  {evex} vpsraw zmm17{k1}, zmm31, 127
bws_00556:
  {evex} vpsraw zmm17{k1}, zmm31, 128
bws_00557:
  {evex} vpsraw zmm17{k1}, zmm31, 255
bws_00558:
  {evex} vpsllw xmm0{k1}, xmm0, 17
bws_00559:
  {evex} vpsllw xmm17{k1}, xmm17, 17
bws_00560:
  {evex} vpsllw xmm31{k1}, xmm31, 17
bws_00561:
  {evex} vpsllw ymm0{k1}, ymm0, 17
bws_00562:
  {evex} vpsllw ymm17{k1}, ymm17, 17
bws_00563:
  {evex} vpsllw ymm31{k1}, ymm31, 17
bws_00564:
  {evex} vpsllw zmm0{k1}, zmm0, 17
bws_00565:
  {evex} vpsllw zmm17{k1}, zmm17, 17
bws_00566:
  {evex} vpsllw zmm31{k1}, zmm31, 17
bws_00567:
  {evex} vpsrlw xmm0{k1}, xmm0, 17
bws_00568:
  {evex} vpsrlw xmm17{k1}, xmm17, 17
bws_00569:
  {evex} vpsrlw xmm31{k1}, xmm31, 17
bws_00570:
  {evex} vpsrlw ymm0{k1}, ymm0, 17
bws_00571:
  {evex} vpsrlw ymm17{k1}, ymm17, 17
bws_00572:
  {evex} vpsrlw ymm31{k1}, ymm31, 17
bws_00573:
  {evex} vpsrlw zmm0{k1}, zmm0, 17
bws_00574:
  {evex} vpsrlw zmm17{k1}, zmm17, 17
bws_00575:
  {evex} vpsrlw zmm31{k1}, zmm31, 17
bws_00576:
  {evex} vpsraw xmm0{k1}, xmm0, 17
bws_00577:
  {evex} vpsraw xmm17{k1}, xmm17, 17
bws_00578:
  {evex} vpsraw xmm31{k1}, xmm31, 17
bws_00579:
  {evex} vpsraw ymm0{k1}, ymm0, 17
bws_00580:
  {evex} vpsraw ymm17{k1}, ymm17, 17
bws_00581:
  {evex} vpsraw ymm31{k1}, ymm31, 17
bws_00582:
  {evex} vpsraw zmm0{k1}, zmm0, 17
bws_00583:
  {evex} vpsraw zmm17{k1}, zmm17, 17
bws_00584:
  {evex} vpsraw zmm31{k1}, zmm31, 17
bws_00585:
  {evex} vpsllvw xmm0{k1}, xmm0, xmm0
bws_00586:
  {evex} vpsllvw xmm17{k1}, xmm17, xmm17
bws_00587:
  {evex} vpsllvw xmm31{k1}, xmm31, xmm31
bws_00588:
  {evex} vpsllvw ymm0{k1}, ymm0, ymm0
bws_00589:
  {evex} vpsllvw ymm17{k1}, ymm17, ymm17
bws_00590:
  {evex} vpsllvw ymm31{k1}, ymm31, ymm31
bws_00591:
  {evex} vpsllvw zmm0{k1}, zmm0, zmm0
bws_00592:
  {evex} vpsllvw zmm17{k1}, zmm17, zmm17
bws_00593:
  {evex} vpsllvw zmm31{k1}, zmm31, zmm31
bws_00594:
  {evex} vpsrlvw xmm0{k1}, xmm0, xmm0
bws_00595:
  {evex} vpsrlvw xmm17{k1}, xmm17, xmm17
bws_00596:
  {evex} vpsrlvw xmm31{k1}, xmm31, xmm31
bws_00597:
  {evex} vpsrlvw ymm0{k1}, ymm0, ymm0
bws_00598:
  {evex} vpsrlvw ymm17{k1}, ymm17, ymm17
bws_00599:
  {evex} vpsrlvw ymm31{k1}, ymm31, ymm31
bws_00600:
  {evex} vpsrlvw zmm0{k1}, zmm0, zmm0
bws_00601:
  {evex} vpsrlvw zmm17{k1}, zmm17, zmm17
bws_00602:
  {evex} vpsrlvw zmm31{k1}, zmm31, zmm31
bws_00603:
  {evex} vpsravw xmm0{k1}, xmm0, xmm0
bws_00604:
  {evex} vpsravw xmm17{k1}, xmm17, xmm17
bws_00605:
  {evex} vpsravw xmm31{k1}, xmm31, xmm31
bws_00606:
  {evex} vpsravw ymm0{k1}, ymm0, ymm0
bws_00607:
  {evex} vpsravw ymm17{k1}, ymm17, ymm17
bws_00608:
  {evex} vpsravw ymm31{k1}, ymm31, ymm31
bws_00609:
  {evex} vpsravw zmm0{k1}, zmm0, zmm0
bws_00610:
  {evex} vpsravw zmm17{k1}, zmm17, zmm17
bws_00611:
  {evex} vpsravw zmm31{k1}, zmm31, zmm31
