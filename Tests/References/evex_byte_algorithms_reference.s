.intel_syntax noprefix
.text
bytealg_00000:
  {evex} vpbroadcastb xmm17, xmm31
bytealg_00001:
  {evex} vpbroadcastb xmm17, byte ptr [r13+r12*4+64]
bytealg_00002:
  {evex} vpbroadcastb ymm17, xmm31
bytealg_00003:
  {evex} vpbroadcastb ymm17, byte ptr [r13+r12*4+64]
bytealg_00004:
  {evex} vpbroadcastb zmm17, xmm31
bytealg_00005:
  {evex} vpbroadcastb zmm17, byte ptr [r13+r12*4+64]
bytealg_00006:
  {evex} vpbroadcastw xmm17, xmm31
bytealg_00007:
  {evex} vpbroadcastw xmm17, word ptr [r13+r12*4+64]
bytealg_00008:
  {evex} vpbroadcastw ymm17, xmm31
bytealg_00009:
  {evex} vpbroadcastw ymm17, word ptr [r13+r12*4+64]
bytealg_00010:
  {evex} vpbroadcastw zmm17, xmm31
bytealg_00011:
  {evex} vpbroadcastw zmm17, word ptr [r13+r12*4+64]
bytealg_00012:
  {evex} vpbroadcastd xmm17, xmm31
bytealg_00013:
  {evex} vpbroadcastd xmm17, dword ptr [r13+r12*4+64]
bytealg_00014:
  {evex} vpbroadcastd ymm17, xmm31
bytealg_00015:
  {evex} vpbroadcastd ymm17, dword ptr [r13+r12*4+64]
bytealg_00016:
  {evex} vpbroadcastd zmm17, xmm31
bytealg_00017:
  {evex} vpbroadcastd zmm17, dword ptr [r13+r12*4+64]
bytealg_00018:
  {evex} vpbroadcastq xmm17, xmm31
bytealg_00019:
  {evex} vpbroadcastq xmm17, qword ptr [r13+r12*4+64]
bytealg_00020:
  {evex} vpbroadcastq ymm17, xmm31
bytealg_00021:
  {evex} vpbroadcastq ymm17, qword ptr [r13+r12*4+64]
bytealg_00022:
  {evex} vpbroadcastq zmm17, xmm31
bytealg_00023:
  {evex} vpbroadcastq zmm17, qword ptr [r13+r12*4+64]
bytealg_00024:
  {evex} vpabsb xmm17, xmm31
bytealg_00025:
  {evex} vpabsb xmm17, xmmword ptr [r13+r12*4+64]
bytealg_00026:
  {evex} vpabsb ymm17, ymm31
bytealg_00027:
  {evex} vpabsb ymm17, ymmword ptr [r13+r12*4+64]
bytealg_00028:
  {evex} vpabsb zmm17, zmm31
bytealg_00029:
  {evex} vpabsb zmm17, zmmword ptr [r13+r12*4+64]
bytealg_00030:
  {evex} vpabsw xmm17, xmm31
bytealg_00031:
  {evex} vpabsw xmm17, xmmword ptr [r13+r12*4+64]
bytealg_00032:
  {evex} vpabsw ymm17, ymm31
bytealg_00033:
  {evex} vpabsw ymm17, ymmword ptr [r13+r12*4+64]
bytealg_00034:
  {evex} vpabsw zmm17, zmm31
bytealg_00035:
  {evex} vpabsw zmm17, zmmword ptr [r13+r12*4+64]
bytealg_00036:
  {evex} vpabsd xmm17, xmm31
bytealg_00037:
  {evex} vpabsd xmm17, xmmword ptr [r13+r12*4+64]
bytealg_00038:
  {evex} vpabsd xmm17, dword ptr [r13+r12*4+64]{1to4}
bytealg_00039:
  {evex} vpabsd ymm17, ymm31
bytealg_00040:
  {evex} vpabsd ymm17, ymmword ptr [r13+r12*4+64]
bytealg_00041:
  {evex} vpabsd ymm17, dword ptr [r13+r12*4+64]{1to8}
bytealg_00042:
  {evex} vpabsd zmm17, zmm31
bytealg_00043:
  {evex} vpabsd zmm17, zmmword ptr [r13+r12*4+64]
bytealg_00044:
  {evex} vpabsd zmm17, dword ptr [r13+r12*4+64]{1to16}
bytealg_00045:
  {evex} vpabsq xmm17, xmm31
bytealg_00046:
  {evex} vpabsq xmm17, xmmword ptr [r13+r12*4+64]
bytealg_00047:
  {evex} vpabsq xmm17, qword ptr [r13+r12*4+64]{1to2}
bytealg_00048:
  {evex} vpabsq ymm17, ymm31
bytealg_00049:
  {evex} vpabsq ymm17, ymmword ptr [r13+r12*4+64]
bytealg_00050:
  {evex} vpabsq ymm17, qword ptr [r13+r12*4+64]{1to4}
bytealg_00051:
  {evex} vpabsq zmm17, zmm31
bytealg_00052:
  {evex} vpabsq zmm17, zmmword ptr [r13+r12*4+64]
bytealg_00053:
  {evex} vpabsq zmm17, qword ptr [r13+r12*4+64]{1to8}
bytealg_00054:
  {evex} vpbroadcastb xmm0{k1}, xmm1
bytealg_00055:
  {evex} vpbroadcastb xmm7{k1}, xmm8
bytealg_00056:
  {evex} vpbroadcastb xmm16{k1}, xmm31
bytealg_00057:
  {evex} vpbroadcastb xmm31{k1}, xmm17
bytealg_00058:
  {evex} vpbroadcastb xmm0{k1}, byte ptr [r13+r12*4+64]
bytealg_00059:
  {evex} vpbroadcastb xmm7{k1}, byte ptr [r13+r12*4+64]
bytealg_00060:
  {evex} vpbroadcastb xmm16{k1}, byte ptr [r13+r12*4+64]
bytealg_00061:
  {evex} vpbroadcastb xmm31{k1}, byte ptr [r13+r12*4+64]
bytealg_00062:
  {evex} vpbroadcastb ymm0{k1}, xmm1
bytealg_00063:
  {evex} vpbroadcastb ymm7{k1}, xmm8
bytealg_00064:
  {evex} vpbroadcastb ymm16{k1}, xmm31
bytealg_00065:
  {evex} vpbroadcastb ymm31{k1}, xmm17
bytealg_00066:
  {evex} vpbroadcastb ymm0{k1}, byte ptr [r13+r12*4+64]
bytealg_00067:
  {evex} vpbroadcastb ymm7{k1}, byte ptr [r13+r12*4+64]
bytealg_00068:
  {evex} vpbroadcastb ymm16{k1}, byte ptr [r13+r12*4+64]
bytealg_00069:
  {evex} vpbroadcastb ymm31{k1}, byte ptr [r13+r12*4+64]
bytealg_00070:
  {evex} vpbroadcastb zmm0{k1}, xmm1
bytealg_00071:
  {evex} vpbroadcastb zmm7{k1}, xmm8
bytealg_00072:
  {evex} vpbroadcastb zmm16{k1}, xmm31
bytealg_00073:
  {evex} vpbroadcastb zmm31{k1}, xmm17
bytealg_00074:
  {evex} vpbroadcastb zmm0{k1}, byte ptr [r13+r12*4+64]
bytealg_00075:
  {evex} vpbroadcastb zmm7{k1}, byte ptr [r13+r12*4+64]
bytealg_00076:
  {evex} vpbroadcastb zmm16{k1}, byte ptr [r13+r12*4+64]
bytealg_00077:
  {evex} vpbroadcastb zmm31{k1}, byte ptr [r13+r12*4+64]
bytealg_00078:
  {evex} vpbroadcastw xmm0{k1}, xmm1
bytealg_00079:
  {evex} vpbroadcastw xmm7{k1}, xmm8
bytealg_00080:
  {evex} vpbroadcastw xmm16{k1}, xmm31
bytealg_00081:
  {evex} vpbroadcastw xmm31{k1}, xmm17
bytealg_00082:
  {evex} vpbroadcastw xmm0{k1}, word ptr [r13+r12*4+64]
bytealg_00083:
  {evex} vpbroadcastw xmm7{k1}, word ptr [r13+r12*4+64]
bytealg_00084:
  {evex} vpbroadcastw xmm16{k1}, word ptr [r13+r12*4+64]
bytealg_00085:
  {evex} vpbroadcastw xmm31{k1}, word ptr [r13+r12*4+64]
bytealg_00086:
  {evex} vpbroadcastw ymm0{k1}, xmm1
bytealg_00087:
  {evex} vpbroadcastw ymm7{k1}, xmm8
bytealg_00088:
  {evex} vpbroadcastw ymm16{k1}, xmm31
bytealg_00089:
  {evex} vpbroadcastw ymm31{k1}, xmm17
bytealg_00090:
  {evex} vpbroadcastw ymm0{k1}, word ptr [r13+r12*4+64]
bytealg_00091:
  {evex} vpbroadcastw ymm7{k1}, word ptr [r13+r12*4+64]
bytealg_00092:
  {evex} vpbroadcastw ymm16{k1}, word ptr [r13+r12*4+64]
bytealg_00093:
  {evex} vpbroadcastw ymm31{k1}, word ptr [r13+r12*4+64]
bytealg_00094:
  {evex} vpbroadcastw zmm0{k1}, xmm1
bytealg_00095:
  {evex} vpbroadcastw zmm7{k1}, xmm8
bytealg_00096:
  {evex} vpbroadcastw zmm16{k1}, xmm31
bytealg_00097:
  {evex} vpbroadcastw zmm31{k1}, xmm17
bytealg_00098:
  {evex} vpbroadcastw zmm0{k1}, word ptr [r13+r12*4+64]
bytealg_00099:
  {evex} vpbroadcastw zmm7{k1}, word ptr [r13+r12*4+64]
bytealg_00100:
  {evex} vpbroadcastw zmm16{k1}, word ptr [r13+r12*4+64]
bytealg_00101:
  {evex} vpbroadcastw zmm31{k1}, word ptr [r13+r12*4+64]
bytealg_00102:
  {evex} vpbroadcastd xmm0{k1}, xmm1
bytealg_00103:
  {evex} vpbroadcastd xmm7{k1}, xmm8
bytealg_00104:
  {evex} vpbroadcastd xmm16{k1}, xmm31
bytealg_00105:
  {evex} vpbroadcastd xmm31{k1}, xmm17
bytealg_00106:
  {evex} vpbroadcastd xmm0{k1}, dword ptr [r13+r12*4+64]
bytealg_00107:
  {evex} vpbroadcastd xmm7{k1}, dword ptr [r13+r12*4+64]
bytealg_00108:
  {evex} vpbroadcastd xmm16{k1}, dword ptr [r13+r12*4+64]
bytealg_00109:
  {evex} vpbroadcastd xmm31{k1}, dword ptr [r13+r12*4+64]
bytealg_00110:
  {evex} vpbroadcastd ymm0{k1}, xmm1
bytealg_00111:
  {evex} vpbroadcastd ymm7{k1}, xmm8
bytealg_00112:
  {evex} vpbroadcastd ymm16{k1}, xmm31
bytealg_00113:
  {evex} vpbroadcastd ymm31{k1}, xmm17
bytealg_00114:
  {evex} vpbroadcastd ymm0{k1}, dword ptr [r13+r12*4+64]
bytealg_00115:
  {evex} vpbroadcastd ymm7{k1}, dword ptr [r13+r12*4+64]
bytealg_00116:
  {evex} vpbroadcastd ymm16{k1}, dword ptr [r13+r12*4+64]
bytealg_00117:
  {evex} vpbroadcastd ymm31{k1}, dword ptr [r13+r12*4+64]
bytealg_00118:
  {evex} vpbroadcastd zmm0{k1}, xmm1
bytealg_00119:
  {evex} vpbroadcastd zmm7{k1}, xmm8
bytealg_00120:
  {evex} vpbroadcastd zmm16{k1}, xmm31
bytealg_00121:
  {evex} vpbroadcastd zmm31{k1}, xmm17
bytealg_00122:
  {evex} vpbroadcastd zmm0{k1}, dword ptr [r13+r12*4+64]
bytealg_00123:
  {evex} vpbroadcastd zmm7{k1}, dword ptr [r13+r12*4+64]
bytealg_00124:
  {evex} vpbroadcastd zmm16{k1}, dword ptr [r13+r12*4+64]
bytealg_00125:
  {evex} vpbroadcastd zmm31{k1}, dword ptr [r13+r12*4+64]
bytealg_00126:
  {evex} vpbroadcastq xmm0{k1}, xmm1
bytealg_00127:
  {evex} vpbroadcastq xmm7{k1}, xmm8
bytealg_00128:
  {evex} vpbroadcastq xmm16{k1}, xmm31
bytealg_00129:
  {evex} vpbroadcastq xmm31{k1}, xmm17
bytealg_00130:
  {evex} vpbroadcastq xmm0{k1}, qword ptr [r13+r12*4+64]
bytealg_00131:
  {evex} vpbroadcastq xmm7{k1}, qword ptr [r13+r12*4+64]
bytealg_00132:
  {evex} vpbroadcastq xmm16{k1}, qword ptr [r13+r12*4+64]
bytealg_00133:
  {evex} vpbroadcastq xmm31{k1}, qword ptr [r13+r12*4+64]
bytealg_00134:
  {evex} vpbroadcastq ymm0{k1}, xmm1
bytealg_00135:
  {evex} vpbroadcastq ymm7{k1}, xmm8
bytealg_00136:
  {evex} vpbroadcastq ymm16{k1}, xmm31
bytealg_00137:
  {evex} vpbroadcastq ymm31{k1}, xmm17
bytealg_00138:
  {evex} vpbroadcastq ymm0{k1}, qword ptr [r13+r12*4+64]
bytealg_00139:
  {evex} vpbroadcastq ymm7{k1}, qword ptr [r13+r12*4+64]
bytealg_00140:
  {evex} vpbroadcastq ymm16{k1}, qword ptr [r13+r12*4+64]
bytealg_00141:
  {evex} vpbroadcastq ymm31{k1}, qword ptr [r13+r12*4+64]
bytealg_00142:
  {evex} vpbroadcastq zmm0{k1}, xmm1
bytealg_00143:
  {evex} vpbroadcastq zmm7{k1}, xmm8
bytealg_00144:
  {evex} vpbroadcastq zmm16{k1}, xmm31
bytealg_00145:
  {evex} vpbroadcastq zmm31{k1}, xmm17
bytealg_00146:
  {evex} vpbroadcastq zmm0{k1}, qword ptr [r13+r12*4+64]
bytealg_00147:
  {evex} vpbroadcastq zmm7{k1}, qword ptr [r13+r12*4+64]
bytealg_00148:
  {evex} vpbroadcastq zmm16{k1}, qword ptr [r13+r12*4+64]
bytealg_00149:
  {evex} vpbroadcastq zmm31{k1}, qword ptr [r13+r12*4+64]
bytealg_00150:
  {evex} vpabsb xmm0{k1}, xmm1
bytealg_00151:
  {evex} vpabsb xmm7{k1}, xmm8
bytealg_00152:
  {evex} vpabsb xmm16{k1}, xmm31
bytealg_00153:
  {evex} vpabsb xmm31{k1}, xmm17
bytealg_00154:
  {evex} vpabsb xmm0{k1}, xmmword ptr [r13+r12*4+64]
bytealg_00155:
  {evex} vpabsb xmm7{k1}, xmmword ptr [r13+r12*4+64]
bytealg_00156:
  {evex} vpabsb xmm16{k1}, xmmword ptr [r13+r12*4+64]
bytealg_00157:
  {evex} vpabsb xmm31{k1}, xmmword ptr [r13+r12*4+64]
bytealg_00158:
  {evex} vpabsb ymm0{k1}, ymm1
bytealg_00159:
  {evex} vpabsb ymm7{k1}, ymm8
bytealg_00160:
  {evex} vpabsb ymm16{k1}, ymm31
bytealg_00161:
  {evex} vpabsb ymm31{k1}, ymm17
bytealg_00162:
  {evex} vpabsb ymm0{k1}, ymmword ptr [r13+r12*4+64]
bytealg_00163:
  {evex} vpabsb ymm7{k1}, ymmword ptr [r13+r12*4+64]
bytealg_00164:
  {evex} vpabsb ymm16{k1}, ymmword ptr [r13+r12*4+64]
bytealg_00165:
  {evex} vpabsb ymm31{k1}, ymmword ptr [r13+r12*4+64]
bytealg_00166:
  {evex} vpabsb zmm0{k1}, zmm1
bytealg_00167:
  {evex} vpabsb zmm7{k1}, zmm8
bytealg_00168:
  {evex} vpabsb zmm16{k1}, zmm31
bytealg_00169:
  {evex} vpabsb zmm31{k1}, zmm17
bytealg_00170:
  {evex} vpabsb zmm0{k1}, zmmword ptr [r13+r12*4+64]
bytealg_00171:
  {evex} vpabsb zmm7{k1}, zmmword ptr [r13+r12*4+64]
bytealg_00172:
  {evex} vpabsb zmm16{k1}, zmmword ptr [r13+r12*4+64]
bytealg_00173:
  {evex} vpabsb zmm31{k1}, zmmword ptr [r13+r12*4+64]
bytealg_00174:
  {evex} vpabsw xmm0{k1}, xmm1
bytealg_00175:
  {evex} vpabsw xmm7{k1}, xmm8
bytealg_00176:
  {evex} vpabsw xmm16{k1}, xmm31
bytealg_00177:
  {evex} vpabsw xmm31{k1}, xmm17
bytealg_00178:
  {evex} vpabsw xmm0{k1}, xmmword ptr [r13+r12*4+64]
bytealg_00179:
  {evex} vpabsw xmm7{k1}, xmmword ptr [r13+r12*4+64]
bytealg_00180:
  {evex} vpabsw xmm16{k1}, xmmword ptr [r13+r12*4+64]
bytealg_00181:
  {evex} vpabsw xmm31{k1}, xmmword ptr [r13+r12*4+64]
bytealg_00182:
  {evex} vpabsw ymm0{k1}, ymm1
bytealg_00183:
  {evex} vpabsw ymm7{k1}, ymm8
bytealg_00184:
  {evex} vpabsw ymm16{k1}, ymm31
bytealg_00185:
  {evex} vpabsw ymm31{k1}, ymm17
bytealg_00186:
  {evex} vpabsw ymm0{k1}, ymmword ptr [r13+r12*4+64]
bytealg_00187:
  {evex} vpabsw ymm7{k1}, ymmword ptr [r13+r12*4+64]
bytealg_00188:
  {evex} vpabsw ymm16{k1}, ymmword ptr [r13+r12*4+64]
bytealg_00189:
  {evex} vpabsw ymm31{k1}, ymmword ptr [r13+r12*4+64]
bytealg_00190:
  {evex} vpabsw zmm0{k1}, zmm1
bytealg_00191:
  {evex} vpabsw zmm7{k1}, zmm8
bytealg_00192:
  {evex} vpabsw zmm16{k1}, zmm31
bytealg_00193:
  {evex} vpabsw zmm31{k1}, zmm17
bytealg_00194:
  {evex} vpabsw zmm0{k1}, zmmword ptr [r13+r12*4+64]
bytealg_00195:
  {evex} vpabsw zmm7{k1}, zmmword ptr [r13+r12*4+64]
bytealg_00196:
  {evex} vpabsw zmm16{k1}, zmmword ptr [r13+r12*4+64]
bytealg_00197:
  {evex} vpabsw zmm31{k1}, zmmword ptr [r13+r12*4+64]
bytealg_00198:
  {evex} vpabsd xmm0{k1}, xmm1
bytealg_00199:
  {evex} vpabsd xmm7{k1}, xmm8
bytealg_00200:
  {evex} vpabsd xmm16{k1}, xmm31
bytealg_00201:
  {evex} vpabsd xmm31{k1}, xmm17
bytealg_00202:
  {evex} vpabsd xmm0{k1}, xmmword ptr [r13+r12*4+64]
bytealg_00203:
  {evex} vpabsd xmm7{k1}, xmmword ptr [r13+r12*4+64]
bytealg_00204:
  {evex} vpabsd xmm16{k1}, xmmword ptr [r13+r12*4+64]
bytealg_00205:
  {evex} vpabsd xmm31{k1}, xmmword ptr [r13+r12*4+64]
bytealg_00206:
  {evex} vpabsd xmm0{k1}, dword ptr [r13+r12*4+64]{1to4}
bytealg_00207:
  {evex} vpabsd xmm7{k1}, dword ptr [r13+r12*4+64]{1to4}
bytealg_00208:
  {evex} vpabsd xmm16{k1}, dword ptr [r13+r12*4+64]{1to4}
bytealg_00209:
  {evex} vpabsd xmm31{k1}, dword ptr [r13+r12*4+64]{1to4}
bytealg_00210:
  {evex} vpabsd ymm0{k1}, ymm1
bytealg_00211:
  {evex} vpabsd ymm7{k1}, ymm8
bytealg_00212:
  {evex} vpabsd ymm16{k1}, ymm31
bytealg_00213:
  {evex} vpabsd ymm31{k1}, ymm17
bytealg_00214:
  {evex} vpabsd ymm0{k1}, ymmword ptr [r13+r12*4+64]
bytealg_00215:
  {evex} vpabsd ymm7{k1}, ymmword ptr [r13+r12*4+64]
bytealg_00216:
  {evex} vpabsd ymm16{k1}, ymmword ptr [r13+r12*4+64]
bytealg_00217:
  {evex} vpabsd ymm31{k1}, ymmword ptr [r13+r12*4+64]
bytealg_00218:
  {evex} vpabsd ymm0{k1}, dword ptr [r13+r12*4+64]{1to8}
bytealg_00219:
  {evex} vpabsd ymm7{k1}, dword ptr [r13+r12*4+64]{1to8}
bytealg_00220:
  {evex} vpabsd ymm16{k1}, dword ptr [r13+r12*4+64]{1to8}
bytealg_00221:
  {evex} vpabsd ymm31{k1}, dword ptr [r13+r12*4+64]{1to8}
bytealg_00222:
  {evex} vpabsd zmm0{k1}, zmm1
bytealg_00223:
  {evex} vpabsd zmm7{k1}, zmm8
bytealg_00224:
  {evex} vpabsd zmm16{k1}, zmm31
bytealg_00225:
  {evex} vpabsd zmm31{k1}, zmm17
bytealg_00226:
  {evex} vpabsd zmm0{k1}, zmmword ptr [r13+r12*4+64]
bytealg_00227:
  {evex} vpabsd zmm7{k1}, zmmword ptr [r13+r12*4+64]
bytealg_00228:
  {evex} vpabsd zmm16{k1}, zmmword ptr [r13+r12*4+64]
bytealg_00229:
  {evex} vpabsd zmm31{k1}, zmmword ptr [r13+r12*4+64]
bytealg_00230:
  {evex} vpabsd zmm0{k1}, dword ptr [r13+r12*4+64]{1to16}
bytealg_00231:
  {evex} vpabsd zmm7{k1}, dword ptr [r13+r12*4+64]{1to16}
bytealg_00232:
  {evex} vpabsd zmm16{k1}, dword ptr [r13+r12*4+64]{1to16}
bytealg_00233:
  {evex} vpabsd zmm31{k1}, dword ptr [r13+r12*4+64]{1to16}
bytealg_00234:
  {evex} vpabsq xmm0{k1}, xmm1
bytealg_00235:
  {evex} vpabsq xmm7{k1}, xmm8
bytealg_00236:
  {evex} vpabsq xmm16{k1}, xmm31
bytealg_00237:
  {evex} vpabsq xmm31{k1}, xmm17
bytealg_00238:
  {evex} vpabsq xmm0{k1}, xmmword ptr [r13+r12*4+64]
bytealg_00239:
  {evex} vpabsq xmm7{k1}, xmmword ptr [r13+r12*4+64]
bytealg_00240:
  {evex} vpabsq xmm16{k1}, xmmword ptr [r13+r12*4+64]
bytealg_00241:
  {evex} vpabsq xmm31{k1}, xmmword ptr [r13+r12*4+64]
bytealg_00242:
  {evex} vpabsq xmm0{k1}, qword ptr [r13+r12*4+64]{1to2}
bytealg_00243:
  {evex} vpabsq xmm7{k1}, qword ptr [r13+r12*4+64]{1to2}
bytealg_00244:
  {evex} vpabsq xmm16{k1}, qword ptr [r13+r12*4+64]{1to2}
bytealg_00245:
  {evex} vpabsq xmm31{k1}, qword ptr [r13+r12*4+64]{1to2}
bytealg_00246:
  {evex} vpabsq ymm0{k1}, ymm1
bytealg_00247:
  {evex} vpabsq ymm7{k1}, ymm8
bytealg_00248:
  {evex} vpabsq ymm16{k1}, ymm31
bytealg_00249:
  {evex} vpabsq ymm31{k1}, ymm17
bytealg_00250:
  {evex} vpabsq ymm0{k1}, ymmword ptr [r13+r12*4+64]
bytealg_00251:
  {evex} vpabsq ymm7{k1}, ymmword ptr [r13+r12*4+64]
bytealg_00252:
  {evex} vpabsq ymm16{k1}, ymmword ptr [r13+r12*4+64]
bytealg_00253:
  {evex} vpabsq ymm31{k1}, ymmword ptr [r13+r12*4+64]
bytealg_00254:
  {evex} vpabsq ymm0{k1}, qword ptr [r13+r12*4+64]{1to4}
bytealg_00255:
  {evex} vpabsq ymm7{k1}, qword ptr [r13+r12*4+64]{1to4}
bytealg_00256:
  {evex} vpabsq ymm16{k1}, qword ptr [r13+r12*4+64]{1to4}
bytealg_00257:
  {evex} vpabsq ymm31{k1}, qword ptr [r13+r12*4+64]{1to4}
bytealg_00258:
  {evex} vpabsq zmm0{k1}, zmm1
bytealg_00259:
  {evex} vpabsq zmm7{k1}, zmm8
bytealg_00260:
  {evex} vpabsq zmm16{k1}, zmm31
bytealg_00261:
  {evex} vpabsq zmm31{k1}, zmm17
bytealg_00262:
  {evex} vpabsq zmm0{k1}, zmmword ptr [r13+r12*4+64]
bytealg_00263:
  {evex} vpabsq zmm7{k1}, zmmword ptr [r13+r12*4+64]
bytealg_00264:
  {evex} vpabsq zmm16{k1}, zmmword ptr [r13+r12*4+64]
bytealg_00265:
  {evex} vpabsq zmm31{k1}, zmmword ptr [r13+r12*4+64]
bytealg_00266:
  {evex} vpabsq zmm0{k1}, qword ptr [r13+r12*4+64]{1to8}
bytealg_00267:
  {evex} vpabsq zmm7{k1}, qword ptr [r13+r12*4+64]{1to8}
bytealg_00268:
  {evex} vpabsq zmm16{k1}, qword ptr [r13+r12*4+64]{1to8}
bytealg_00269:
  {evex} vpabsq zmm31{k1}, qword ptr [r13+r12*4+64]{1to8}
bytealg_00270:
  {evex} vpbroadcastb xmm17{k1}, xmm31
bytealg_00271:
  {evex} vpbroadcastb xmm17{k7}{z}, xmm31
bytealg_00272:
  {evex} vpbroadcastb xmm17{k1}, byte ptr [r13+r12*4+64]
bytealg_00273:
  {evex} vpbroadcastb xmm17{k7}{z}, byte ptr [r13+r12*4+64]
bytealg_00274:
  {evex} vpbroadcastb ymm17{k1}, xmm31
bytealg_00275:
  {evex} vpbroadcastb ymm17{k7}{z}, xmm31
bytealg_00276:
  {evex} vpbroadcastb ymm17{k1}, byte ptr [r13+r12*4+64]
bytealg_00277:
  {evex} vpbroadcastb ymm17{k7}{z}, byte ptr [r13+r12*4+64]
bytealg_00278:
  {evex} vpbroadcastb zmm17{k1}, xmm31
bytealg_00279:
  {evex} vpbroadcastb zmm17{k7}{z}, xmm31
bytealg_00280:
  {evex} vpbroadcastb zmm17{k1}, byte ptr [r13+r12*4+64]
bytealg_00281:
  {evex} vpbroadcastb zmm17{k7}{z}, byte ptr [r13+r12*4+64]
bytealg_00282:
  {evex} vpbroadcastw xmm17{k1}, xmm31
bytealg_00283:
  {evex} vpbroadcastw xmm17{k7}{z}, xmm31
bytealg_00284:
  {evex} vpbroadcastw xmm17{k1}, word ptr [r13+r12*4+64]
bytealg_00285:
  {evex} vpbroadcastw xmm17{k7}{z}, word ptr [r13+r12*4+64]
bytealg_00286:
  {evex} vpbroadcastw ymm17{k1}, xmm31
bytealg_00287:
  {evex} vpbroadcastw ymm17{k7}{z}, xmm31
bytealg_00288:
  {evex} vpbroadcastw ymm17{k1}, word ptr [r13+r12*4+64]
bytealg_00289:
  {evex} vpbroadcastw ymm17{k7}{z}, word ptr [r13+r12*4+64]
bytealg_00290:
  {evex} vpbroadcastw zmm17{k1}, xmm31
bytealg_00291:
  {evex} vpbroadcastw zmm17{k7}{z}, xmm31
bytealg_00292:
  {evex} vpbroadcastw zmm17{k1}, word ptr [r13+r12*4+64]
bytealg_00293:
  {evex} vpbroadcastw zmm17{k7}{z}, word ptr [r13+r12*4+64]
bytealg_00294:
  {evex} vpbroadcastd xmm17{k1}, xmm31
bytealg_00295:
  {evex} vpbroadcastd xmm17{k7}{z}, xmm31
bytealg_00296:
  {evex} vpbroadcastd xmm17{k1}, dword ptr [r13+r12*4+64]
bytealg_00297:
  {evex} vpbroadcastd xmm17{k7}{z}, dword ptr [r13+r12*4+64]
bytealg_00298:
  {evex} vpbroadcastd ymm17{k1}, xmm31
bytealg_00299:
  {evex} vpbroadcastd ymm17{k7}{z}, xmm31
bytealg_00300:
  {evex} vpbroadcastd ymm17{k1}, dword ptr [r13+r12*4+64]
bytealg_00301:
  {evex} vpbroadcastd ymm17{k7}{z}, dword ptr [r13+r12*4+64]
bytealg_00302:
  {evex} vpbroadcastd zmm17{k1}, xmm31
bytealg_00303:
  {evex} vpbroadcastd zmm17{k7}{z}, xmm31
bytealg_00304:
  {evex} vpbroadcastd zmm17{k1}, dword ptr [r13+r12*4+64]
bytealg_00305:
  {evex} vpbroadcastd zmm17{k7}{z}, dword ptr [r13+r12*4+64]
bytealg_00306:
  {evex} vpbroadcastq xmm17{k1}, xmm31
bytealg_00307:
  {evex} vpbroadcastq xmm17{k7}{z}, xmm31
bytealg_00308:
  {evex} vpbroadcastq xmm17{k1}, qword ptr [r13+r12*4+64]
bytealg_00309:
  {evex} vpbroadcastq xmm17{k7}{z}, qword ptr [r13+r12*4+64]
bytealg_00310:
  {evex} vpbroadcastq ymm17{k1}, xmm31
bytealg_00311:
  {evex} vpbroadcastq ymm17{k7}{z}, xmm31
bytealg_00312:
  {evex} vpbroadcastq ymm17{k1}, qword ptr [r13+r12*4+64]
bytealg_00313:
  {evex} vpbroadcastq ymm17{k7}{z}, qword ptr [r13+r12*4+64]
bytealg_00314:
  {evex} vpbroadcastq zmm17{k1}, xmm31
bytealg_00315:
  {evex} vpbroadcastq zmm17{k7}{z}, xmm31
bytealg_00316:
  {evex} vpbroadcastq zmm17{k1}, qword ptr [r13+r12*4+64]
bytealg_00317:
  {evex} vpbroadcastq zmm17{k7}{z}, qword ptr [r13+r12*4+64]
bytealg_00318:
  {evex} vpabsb xmm17{k1}, xmm31
bytealg_00319:
  {evex} vpabsb xmm17{k7}{z}, xmm31
bytealg_00320:
  {evex} vpabsb xmm17{k1}, xmmword ptr [r13+r12*4+64]
bytealg_00321:
  {evex} vpabsb xmm17{k7}{z}, xmmword ptr [r13+r12*4+64]
bytealg_00322:
  {evex} vpabsb ymm17{k1}, ymm31
bytealg_00323:
  {evex} vpabsb ymm17{k7}{z}, ymm31
bytealg_00324:
  {evex} vpabsb ymm17{k1}, ymmword ptr [r13+r12*4+64]
bytealg_00325:
  {evex} vpabsb ymm17{k7}{z}, ymmword ptr [r13+r12*4+64]
bytealg_00326:
  {evex} vpabsb zmm17{k1}, zmm31
bytealg_00327:
  {evex} vpabsb zmm17{k7}{z}, zmm31
bytealg_00328:
  {evex} vpabsb zmm17{k1}, zmmword ptr [r13+r12*4+64]
bytealg_00329:
  {evex} vpabsb zmm17{k7}{z}, zmmword ptr [r13+r12*4+64]
bytealg_00330:
  {evex} vpabsw xmm17{k1}, xmm31
bytealg_00331:
  {evex} vpabsw xmm17{k7}{z}, xmm31
bytealg_00332:
  {evex} vpabsw xmm17{k1}, xmmword ptr [r13+r12*4+64]
bytealg_00333:
  {evex} vpabsw xmm17{k7}{z}, xmmword ptr [r13+r12*4+64]
bytealg_00334:
  {evex} vpabsw ymm17{k1}, ymm31
bytealg_00335:
  {evex} vpabsw ymm17{k7}{z}, ymm31
bytealg_00336:
  {evex} vpabsw ymm17{k1}, ymmword ptr [r13+r12*4+64]
bytealg_00337:
  {evex} vpabsw ymm17{k7}{z}, ymmword ptr [r13+r12*4+64]
bytealg_00338:
  {evex} vpabsw zmm17{k1}, zmm31
bytealg_00339:
  {evex} vpabsw zmm17{k7}{z}, zmm31
bytealg_00340:
  {evex} vpabsw zmm17{k1}, zmmword ptr [r13+r12*4+64]
bytealg_00341:
  {evex} vpabsw zmm17{k7}{z}, zmmword ptr [r13+r12*4+64]
bytealg_00342:
  {evex} vpabsd xmm17{k1}, xmm31
bytealg_00343:
  {evex} vpabsd xmm17{k7}{z}, xmm31
bytealg_00344:
  {evex} vpabsd xmm17{k1}, xmmword ptr [r13+r12*4+64]
bytealg_00345:
  {evex} vpabsd xmm17{k7}{z}, xmmword ptr [r13+r12*4+64]
bytealg_00346:
  {evex} vpabsd xmm17{k1}, dword ptr [r13+r12*4+64]{1to4}
bytealg_00347:
  {evex} vpabsd xmm17{k7}{z}, dword ptr [r13+r12*4+64]{1to4}
bytealg_00348:
  {evex} vpabsd ymm17{k1}, ymm31
bytealg_00349:
  {evex} vpabsd ymm17{k7}{z}, ymm31
bytealg_00350:
  {evex} vpabsd ymm17{k1}, ymmword ptr [r13+r12*4+64]
bytealg_00351:
  {evex} vpabsd ymm17{k7}{z}, ymmword ptr [r13+r12*4+64]
bytealg_00352:
  {evex} vpabsd ymm17{k1}, dword ptr [r13+r12*4+64]{1to8}
bytealg_00353:
  {evex} vpabsd ymm17{k7}{z}, dword ptr [r13+r12*4+64]{1to8}
bytealg_00354:
  {evex} vpabsd zmm17{k1}, zmm31
bytealg_00355:
  {evex} vpabsd zmm17{k7}{z}, zmm31
bytealg_00356:
  {evex} vpabsd zmm17{k1}, zmmword ptr [r13+r12*4+64]
bytealg_00357:
  {evex} vpabsd zmm17{k7}{z}, zmmword ptr [r13+r12*4+64]
bytealg_00358:
  {evex} vpabsd zmm17{k1}, dword ptr [r13+r12*4+64]{1to16}
bytealg_00359:
  {evex} vpabsd zmm17{k7}{z}, dword ptr [r13+r12*4+64]{1to16}
bytealg_00360:
  {evex} vpabsq xmm17{k1}, xmm31
bytealg_00361:
  {evex} vpabsq xmm17{k7}{z}, xmm31
bytealg_00362:
  {evex} vpabsq xmm17{k1}, xmmword ptr [r13+r12*4+64]
bytealg_00363:
  {evex} vpabsq xmm17{k7}{z}, xmmword ptr [r13+r12*4+64]
bytealg_00364:
  {evex} vpabsq xmm17{k1}, qword ptr [r13+r12*4+64]{1to2}
bytealg_00365:
  {evex} vpabsq xmm17{k7}{z}, qword ptr [r13+r12*4+64]{1to2}
bytealg_00366:
  {evex} vpabsq ymm17{k1}, ymm31
bytealg_00367:
  {evex} vpabsq ymm17{k7}{z}, ymm31
bytealg_00368:
  {evex} vpabsq ymm17{k1}, ymmword ptr [r13+r12*4+64]
bytealg_00369:
  {evex} vpabsq ymm17{k7}{z}, ymmword ptr [r13+r12*4+64]
bytealg_00370:
  {evex} vpabsq ymm17{k1}, qword ptr [r13+r12*4+64]{1to4}
bytealg_00371:
  {evex} vpabsq ymm17{k7}{z}, qword ptr [r13+r12*4+64]{1to4}
bytealg_00372:
  {evex} vpabsq zmm17{k1}, zmm31
bytealg_00373:
  {evex} vpabsq zmm17{k7}{z}, zmm31
bytealg_00374:
  {evex} vpabsq zmm17{k1}, zmmword ptr [r13+r12*4+64]
bytealg_00375:
  {evex} vpabsq zmm17{k7}{z}, zmmword ptr [r13+r12*4+64]
bytealg_00376:
  {evex} vpabsq zmm17{k1}, qword ptr [r13+r12*4+64]{1to8}
bytealg_00377:
  {evex} vpabsq zmm17{k7}{z}, qword ptr [r13+r12*4+64]{1to8}
bytealg_00378:
  {evex} vpbroadcastb xmm17{k3}, byte ptr [r13-129]
bytealg_00379:
  {evex} vpbroadcastb xmm17{k3}, byte ptr [r13-128]
bytealg_00380:
  {evex} vpbroadcastb xmm17{k3}, byte ptr [r13-1]
bytealg_00381:
  {evex} vpbroadcastb xmm17{k3}, byte ptr [r13+0]
bytealg_00382:
  {evex} vpbroadcastb xmm17{k3}, byte ptr [r13+1]
bytealg_00383:
  {evex} vpbroadcastb xmm17{k3}, byte ptr [r13+127]
bytealg_00384:
  {evex} vpbroadcastb xmm17{k3}, byte ptr [r13+128]
bytealg_00385:
  {evex} vpbroadcastb ymm17{k3}, byte ptr [r13-129]
bytealg_00386:
  {evex} vpbroadcastb ymm17{k3}, byte ptr [r13-128]
bytealg_00387:
  {evex} vpbroadcastb ymm17{k3}, byte ptr [r13-1]
bytealg_00388:
  {evex} vpbroadcastb ymm17{k3}, byte ptr [r13+0]
bytealg_00389:
  {evex} vpbroadcastb ymm17{k3}, byte ptr [r13+1]
bytealg_00390:
  {evex} vpbroadcastb ymm17{k3}, byte ptr [r13+127]
bytealg_00391:
  {evex} vpbroadcastb ymm17{k3}, byte ptr [r13+128]
bytealg_00392:
  {evex} vpbroadcastb zmm17{k3}, byte ptr [r13-129]
bytealg_00393:
  {evex} vpbroadcastb zmm17{k3}, byte ptr [r13-128]
bytealg_00394:
  {evex} vpbroadcastb zmm17{k3}, byte ptr [r13-1]
bytealg_00395:
  {evex} vpbroadcastb zmm17{k3}, byte ptr [r13+0]
bytealg_00396:
  {evex} vpbroadcastb zmm17{k3}, byte ptr [r13+1]
bytealg_00397:
  {evex} vpbroadcastb zmm17{k3}, byte ptr [r13+127]
bytealg_00398:
  {evex} vpbroadcastb zmm17{k3}, byte ptr [r13+128]
bytealg_00399:
  {evex} vpbroadcastw xmm17{k3}, word ptr [r13-258]
bytealg_00400:
  {evex} vpbroadcastw xmm17{k3}, word ptr [r13-256]
bytealg_00401:
  {evex} vpbroadcastw xmm17{k3}, word ptr [r13-2]
bytealg_00402:
  {evex} vpbroadcastw xmm17{k3}, word ptr [r13+0]
bytealg_00403:
  {evex} vpbroadcastw xmm17{k3}, word ptr [r13+2]
bytealg_00404:
  {evex} vpbroadcastw xmm17{k3}, word ptr [r13+254]
bytealg_00405:
  {evex} vpbroadcastw xmm17{k3}, word ptr [r13+256]
bytealg_00406:
  {evex} vpbroadcastw ymm17{k3}, word ptr [r13-258]
bytealg_00407:
  {evex} vpbroadcastw ymm17{k3}, word ptr [r13-256]
bytealg_00408:
  {evex} vpbroadcastw ymm17{k3}, word ptr [r13-2]
bytealg_00409:
  {evex} vpbroadcastw ymm17{k3}, word ptr [r13+0]
bytealg_00410:
  {evex} vpbroadcastw ymm17{k3}, word ptr [r13+2]
bytealg_00411:
  {evex} vpbroadcastw ymm17{k3}, word ptr [r13+254]
bytealg_00412:
  {evex} vpbroadcastw ymm17{k3}, word ptr [r13+256]
bytealg_00413:
  {evex} vpbroadcastw zmm17{k3}, word ptr [r13-258]
bytealg_00414:
  {evex} vpbroadcastw zmm17{k3}, word ptr [r13-256]
bytealg_00415:
  {evex} vpbroadcastw zmm17{k3}, word ptr [r13-2]
bytealg_00416:
  {evex} vpbroadcastw zmm17{k3}, word ptr [r13+0]
bytealg_00417:
  {evex} vpbroadcastw zmm17{k3}, word ptr [r13+2]
bytealg_00418:
  {evex} vpbroadcastw zmm17{k3}, word ptr [r13+254]
bytealg_00419:
  {evex} vpbroadcastw zmm17{k3}, word ptr [r13+256]
bytealg_00420:
  {evex} vpbroadcastd xmm17{k3}, dword ptr [r13-516]
bytealg_00421:
  {evex} vpbroadcastd xmm17{k3}, dword ptr [r13-512]
bytealg_00422:
  {evex} vpbroadcastd xmm17{k3}, dword ptr [r13-4]
bytealg_00423:
  {evex} vpbroadcastd xmm17{k3}, dword ptr [r13+0]
bytealg_00424:
  {evex} vpbroadcastd xmm17{k3}, dword ptr [r13+4]
bytealg_00425:
  {evex} vpbroadcastd xmm17{k3}, dword ptr [r13+508]
bytealg_00426:
  {evex} vpbroadcastd xmm17{k3}, dword ptr [r13+512]
bytealg_00427:
  {evex} vpbroadcastd ymm17{k3}, dword ptr [r13-516]
bytealg_00428:
  {evex} vpbroadcastd ymm17{k3}, dword ptr [r13-512]
bytealg_00429:
  {evex} vpbroadcastd ymm17{k3}, dword ptr [r13-4]
bytealg_00430:
  {evex} vpbroadcastd ymm17{k3}, dword ptr [r13+0]
bytealg_00431:
  {evex} vpbroadcastd ymm17{k3}, dword ptr [r13+4]
bytealg_00432:
  {evex} vpbroadcastd ymm17{k3}, dword ptr [r13+508]
bytealg_00433:
  {evex} vpbroadcastd ymm17{k3}, dword ptr [r13+512]
bytealg_00434:
  {evex} vpbroadcastd zmm17{k3}, dword ptr [r13-516]
bytealg_00435:
  {evex} vpbroadcastd zmm17{k3}, dword ptr [r13-512]
bytealg_00436:
  {evex} vpbroadcastd zmm17{k3}, dword ptr [r13-4]
bytealg_00437:
  {evex} vpbroadcastd zmm17{k3}, dword ptr [r13+0]
bytealg_00438:
  {evex} vpbroadcastd zmm17{k3}, dword ptr [r13+4]
bytealg_00439:
  {evex} vpbroadcastd zmm17{k3}, dword ptr [r13+508]
bytealg_00440:
  {evex} vpbroadcastd zmm17{k3}, dword ptr [r13+512]
bytealg_00441:
  {evex} vpbroadcastq xmm17{k3}, qword ptr [r13-1032]
bytealg_00442:
  {evex} vpbroadcastq xmm17{k3}, qword ptr [r13-1024]
bytealg_00443:
  {evex} vpbroadcastq xmm17{k3}, qword ptr [r13-8]
bytealg_00444:
  {evex} vpbroadcastq xmm17{k3}, qword ptr [r13+0]
bytealg_00445:
  {evex} vpbroadcastq xmm17{k3}, qword ptr [r13+8]
bytealg_00446:
  {evex} vpbroadcastq xmm17{k3}, qword ptr [r13+1016]
bytealg_00447:
  {evex} vpbroadcastq xmm17{k3}, qword ptr [r13+1024]
bytealg_00448:
  {evex} vpbroadcastq ymm17{k3}, qword ptr [r13-1032]
bytealg_00449:
  {evex} vpbroadcastq ymm17{k3}, qword ptr [r13-1024]
bytealg_00450:
  {evex} vpbroadcastq ymm17{k3}, qword ptr [r13-8]
bytealg_00451:
  {evex} vpbroadcastq ymm17{k3}, qword ptr [r13+0]
bytealg_00452:
  {evex} vpbroadcastq ymm17{k3}, qword ptr [r13+8]
bytealg_00453:
  {evex} vpbroadcastq ymm17{k3}, qword ptr [r13+1016]
bytealg_00454:
  {evex} vpbroadcastq ymm17{k3}, qword ptr [r13+1024]
bytealg_00455:
  {evex} vpbroadcastq zmm17{k3}, qword ptr [r13-1032]
bytealg_00456:
  {evex} vpbroadcastq zmm17{k3}, qword ptr [r13-1024]
bytealg_00457:
  {evex} vpbroadcastq zmm17{k3}, qword ptr [r13-8]
bytealg_00458:
  {evex} vpbroadcastq zmm17{k3}, qword ptr [r13+0]
bytealg_00459:
  {evex} vpbroadcastq zmm17{k3}, qword ptr [r13+8]
bytealg_00460:
  {evex} vpbroadcastq zmm17{k3}, qword ptr [r13+1016]
bytealg_00461:
  {evex} vpbroadcastq zmm17{k3}, qword ptr [r13+1024]
bytealg_00462:
  {evex} vpabsb xmm17{k3}, xmmword ptr [r13-2064]
bytealg_00463:
  {evex} vpabsb xmm17{k3}, xmmword ptr [r13-2048]
bytealg_00464:
  {evex} vpabsb xmm17{k3}, xmmword ptr [r13-16]
bytealg_00465:
  {evex} vpabsb xmm17{k3}, xmmword ptr [r13+0]
bytealg_00466:
  {evex} vpabsb xmm17{k3}, xmmword ptr [r13+16]
bytealg_00467:
  {evex} vpabsb xmm17{k3}, xmmword ptr [r13+2032]
bytealg_00468:
  {evex} vpabsb xmm17{k3}, xmmword ptr [r13+2048]
bytealg_00469:
  {evex} vpabsb ymm17{k3}, ymmword ptr [r13-4128]
bytealg_00470:
  {evex} vpabsb ymm17{k3}, ymmword ptr [r13-4096]
bytealg_00471:
  {evex} vpabsb ymm17{k3}, ymmword ptr [r13-32]
bytealg_00472:
  {evex} vpabsb ymm17{k3}, ymmword ptr [r13+0]
bytealg_00473:
  {evex} vpabsb ymm17{k3}, ymmword ptr [r13+32]
bytealg_00474:
  {evex} vpabsb ymm17{k3}, ymmword ptr [r13+4064]
bytealg_00475:
  {evex} vpabsb ymm17{k3}, ymmword ptr [r13+4096]
bytealg_00476:
  {evex} vpabsb zmm17{k3}, zmmword ptr [r13-8256]
bytealg_00477:
  {evex} vpabsb zmm17{k3}, zmmword ptr [r13-8192]
bytealg_00478:
  {evex} vpabsb zmm17{k3}, zmmword ptr [r13-64]
bytealg_00479:
  {evex} vpabsb zmm17{k3}, zmmword ptr [r13+0]
bytealg_00480:
  {evex} vpabsb zmm17{k3}, zmmword ptr [r13+64]
bytealg_00481:
  {evex} vpabsb zmm17{k3}, zmmword ptr [r13+8128]
bytealg_00482:
  {evex} vpabsb zmm17{k3}, zmmword ptr [r13+8192]
bytealg_00483:
  {evex} vpabsw xmm17{k3}, xmmword ptr [r13-2064]
bytealg_00484:
  {evex} vpabsw xmm17{k3}, xmmword ptr [r13-2048]
bytealg_00485:
  {evex} vpabsw xmm17{k3}, xmmword ptr [r13-16]
bytealg_00486:
  {evex} vpabsw xmm17{k3}, xmmword ptr [r13+0]
bytealg_00487:
  {evex} vpabsw xmm17{k3}, xmmword ptr [r13+16]
bytealg_00488:
  {evex} vpabsw xmm17{k3}, xmmword ptr [r13+2032]
bytealg_00489:
  {evex} vpabsw xmm17{k3}, xmmword ptr [r13+2048]
bytealg_00490:
  {evex} vpabsw ymm17{k3}, ymmword ptr [r13-4128]
bytealg_00491:
  {evex} vpabsw ymm17{k3}, ymmword ptr [r13-4096]
bytealg_00492:
  {evex} vpabsw ymm17{k3}, ymmword ptr [r13-32]
bytealg_00493:
  {evex} vpabsw ymm17{k3}, ymmword ptr [r13+0]
bytealg_00494:
  {evex} vpabsw ymm17{k3}, ymmword ptr [r13+32]
bytealg_00495:
  {evex} vpabsw ymm17{k3}, ymmword ptr [r13+4064]
bytealg_00496:
  {evex} vpabsw ymm17{k3}, ymmword ptr [r13+4096]
bytealg_00497:
  {evex} vpabsw zmm17{k3}, zmmword ptr [r13-8256]
bytealg_00498:
  {evex} vpabsw zmm17{k3}, zmmword ptr [r13-8192]
bytealg_00499:
  {evex} vpabsw zmm17{k3}, zmmword ptr [r13-64]
bytealg_00500:
  {evex} vpabsw zmm17{k3}, zmmword ptr [r13+0]
bytealg_00501:
  {evex} vpabsw zmm17{k3}, zmmword ptr [r13+64]
bytealg_00502:
  {evex} vpabsw zmm17{k3}, zmmword ptr [r13+8128]
bytealg_00503:
  {evex} vpabsw zmm17{k3}, zmmword ptr [r13+8192]
bytealg_00504:
  {evex} vpabsd xmm17{k3}, xmmword ptr [r13-2064]
bytealg_00505:
  {evex} vpabsd xmm17{k3}, xmmword ptr [r13-2048]
bytealg_00506:
  {evex} vpabsd xmm17{k3}, xmmword ptr [r13-16]
bytealg_00507:
  {evex} vpabsd xmm17{k3}, xmmword ptr [r13+0]
bytealg_00508:
  {evex} vpabsd xmm17{k3}, xmmword ptr [r13+16]
bytealg_00509:
  {evex} vpabsd xmm17{k3}, xmmword ptr [r13+2032]
bytealg_00510:
  {evex} vpabsd xmm17{k3}, xmmword ptr [r13+2048]
bytealg_00511:
  {evex} vpabsd xmm17{k3}, dword ptr [r13-516]{1to4}
bytealg_00512:
  {evex} vpabsd xmm17{k3}, dword ptr [r13-512]{1to4}
bytealg_00513:
  {evex} vpabsd xmm17{k3}, dword ptr [r13-4]{1to4}
bytealg_00514:
  {evex} vpabsd xmm17{k3}, dword ptr [r13+0]{1to4}
bytealg_00515:
  {evex} vpabsd xmm17{k3}, dword ptr [r13+4]{1to4}
bytealg_00516:
  {evex} vpabsd xmm17{k3}, dword ptr [r13+508]{1to4}
bytealg_00517:
  {evex} vpabsd xmm17{k3}, dword ptr [r13+512]{1to4}
bytealg_00518:
  {evex} vpabsd ymm17{k3}, ymmword ptr [r13-4128]
bytealg_00519:
  {evex} vpabsd ymm17{k3}, ymmword ptr [r13-4096]
bytealg_00520:
  {evex} vpabsd ymm17{k3}, ymmword ptr [r13-32]
bytealg_00521:
  {evex} vpabsd ymm17{k3}, ymmword ptr [r13+0]
bytealg_00522:
  {evex} vpabsd ymm17{k3}, ymmword ptr [r13+32]
bytealg_00523:
  {evex} vpabsd ymm17{k3}, ymmword ptr [r13+4064]
bytealg_00524:
  {evex} vpabsd ymm17{k3}, ymmword ptr [r13+4096]
bytealg_00525:
  {evex} vpabsd ymm17{k3}, dword ptr [r13-516]{1to8}
bytealg_00526:
  {evex} vpabsd ymm17{k3}, dword ptr [r13-512]{1to8}
bytealg_00527:
  {evex} vpabsd ymm17{k3}, dword ptr [r13-4]{1to8}
bytealg_00528:
  {evex} vpabsd ymm17{k3}, dword ptr [r13+0]{1to8}
bytealg_00529:
  {evex} vpabsd ymm17{k3}, dword ptr [r13+4]{1to8}
bytealg_00530:
  {evex} vpabsd ymm17{k3}, dword ptr [r13+508]{1to8}
bytealg_00531:
  {evex} vpabsd ymm17{k3}, dword ptr [r13+512]{1to8}
bytealg_00532:
  {evex} vpabsd zmm17{k3}, zmmword ptr [r13-8256]
bytealg_00533:
  {evex} vpabsd zmm17{k3}, zmmword ptr [r13-8192]
bytealg_00534:
  {evex} vpabsd zmm17{k3}, zmmword ptr [r13-64]
bytealg_00535:
  {evex} vpabsd zmm17{k3}, zmmword ptr [r13+0]
bytealg_00536:
  {evex} vpabsd zmm17{k3}, zmmword ptr [r13+64]
bytealg_00537:
  {evex} vpabsd zmm17{k3}, zmmword ptr [r13+8128]
bytealg_00538:
  {evex} vpabsd zmm17{k3}, zmmword ptr [r13+8192]
bytealg_00539:
  {evex} vpabsd zmm17{k3}, dword ptr [r13-516]{1to16}
bytealg_00540:
  {evex} vpabsd zmm17{k3}, dword ptr [r13-512]{1to16}
bytealg_00541:
  {evex} vpabsd zmm17{k3}, dword ptr [r13-4]{1to16}
bytealg_00542:
  {evex} vpabsd zmm17{k3}, dword ptr [r13+0]{1to16}
bytealg_00543:
  {evex} vpabsd zmm17{k3}, dword ptr [r13+4]{1to16}
bytealg_00544:
  {evex} vpabsd zmm17{k3}, dword ptr [r13+508]{1to16}
bytealg_00545:
  {evex} vpabsd zmm17{k3}, dword ptr [r13+512]{1to16}
bytealg_00546:
  {evex} vpabsq xmm17{k3}, xmmword ptr [r13-2064]
bytealg_00547:
  {evex} vpabsq xmm17{k3}, xmmword ptr [r13-2048]
bytealg_00548:
  {evex} vpabsq xmm17{k3}, xmmword ptr [r13-16]
bytealg_00549:
  {evex} vpabsq xmm17{k3}, xmmword ptr [r13+0]
bytealg_00550:
  {evex} vpabsq xmm17{k3}, xmmword ptr [r13+16]
bytealg_00551:
  {evex} vpabsq xmm17{k3}, xmmword ptr [r13+2032]
bytealg_00552:
  {evex} vpabsq xmm17{k3}, xmmword ptr [r13+2048]
bytealg_00553:
  {evex} vpabsq xmm17{k3}, qword ptr [r13-1032]{1to2}
bytealg_00554:
  {evex} vpabsq xmm17{k3}, qword ptr [r13-1024]{1to2}
bytealg_00555:
  {evex} vpabsq xmm17{k3}, qword ptr [r13-8]{1to2}
bytealg_00556:
  {evex} vpabsq xmm17{k3}, qword ptr [r13+0]{1to2}
bytealg_00557:
  {evex} vpabsq xmm17{k3}, qword ptr [r13+8]{1to2}
bytealg_00558:
  {evex} vpabsq xmm17{k3}, qword ptr [r13+1016]{1to2}
bytealg_00559:
  {evex} vpabsq xmm17{k3}, qword ptr [r13+1024]{1to2}
bytealg_00560:
  {evex} vpabsq ymm17{k3}, ymmword ptr [r13-4128]
bytealg_00561:
  {evex} vpabsq ymm17{k3}, ymmword ptr [r13-4096]
bytealg_00562:
  {evex} vpabsq ymm17{k3}, ymmword ptr [r13-32]
bytealg_00563:
  {evex} vpabsq ymm17{k3}, ymmword ptr [r13+0]
bytealg_00564:
  {evex} vpabsq ymm17{k3}, ymmword ptr [r13+32]
bytealg_00565:
  {evex} vpabsq ymm17{k3}, ymmword ptr [r13+4064]
bytealg_00566:
  {evex} vpabsq ymm17{k3}, ymmword ptr [r13+4096]
bytealg_00567:
  {evex} vpabsq ymm17{k3}, qword ptr [r13-1032]{1to4}
bytealg_00568:
  {evex} vpabsq ymm17{k3}, qword ptr [r13-1024]{1to4}
bytealg_00569:
  {evex} vpabsq ymm17{k3}, qword ptr [r13-8]{1to4}
bytealg_00570:
  {evex} vpabsq ymm17{k3}, qword ptr [r13+0]{1to4}
bytealg_00571:
  {evex} vpabsq ymm17{k3}, qword ptr [r13+8]{1to4}
bytealg_00572:
  {evex} vpabsq ymm17{k3}, qword ptr [r13+1016]{1to4}
bytealg_00573:
  {evex} vpabsq ymm17{k3}, qword ptr [r13+1024]{1to4}
bytealg_00574:
  {evex} vpabsq zmm17{k3}, zmmword ptr [r13-8256]
bytealg_00575:
  {evex} vpabsq zmm17{k3}, zmmword ptr [r13-8192]
bytealg_00576:
  {evex} vpabsq zmm17{k3}, zmmword ptr [r13-64]
bytealg_00577:
  {evex} vpabsq zmm17{k3}, zmmword ptr [r13+0]
bytealg_00578:
  {evex} vpabsq zmm17{k3}, zmmword ptr [r13+64]
bytealg_00579:
  {evex} vpabsq zmm17{k3}, zmmword ptr [r13+8128]
bytealg_00580:
  {evex} vpabsq zmm17{k3}, zmmword ptr [r13+8192]
bytealg_00581:
  {evex} vpabsq zmm17{k3}, qword ptr [r13-1032]{1to8}
bytealg_00582:
  {evex} vpabsq zmm17{k3}, qword ptr [r13-1024]{1to8}
bytealg_00583:
  {evex} vpabsq zmm17{k3}, qword ptr [r13-8]{1to8}
bytealg_00584:
  {evex} vpabsq zmm17{k3}, qword ptr [r13+0]{1to8}
bytealg_00585:
  {evex} vpabsq zmm17{k3}, qword ptr [r13+8]{1to8}
bytealg_00586:
  {evex} vpabsq zmm17{k3}, qword ptr [r13+1016]{1to8}
bytealg_00587:
  {evex} vpabsq zmm17{k3}, qword ptr [r13+1024]{1to8}
bytealg_00588:
  {evex} vpbroadcastb xmm17{k3}, byte ptr [rax]
bytealg_00589:
  {evex} vpbroadcastb xmm17{k3}, byte ptr [rip+64]
bytealg_00590:
  {evex} vpbroadcastb xmm17{k3}, byte ptr [r12*8+504]
bytealg_00591:
  {evex} vpbroadcastb xmm17{k3}, byte ptr [r13+r12*4+252]
bytealg_00592:
  {evex} vpbroadcastb ymm17{k3}, byte ptr [rax]
bytealg_00593:
  {evex} vpbroadcastb ymm17{k3}, byte ptr [rip+64]
bytealg_00594:
  {evex} vpbroadcastb ymm17{k3}, byte ptr [r12*8+504]
bytealg_00595:
  {evex} vpbroadcastb ymm17{k3}, byte ptr [r13+r12*4+252]
bytealg_00596:
  {evex} vpbroadcastb zmm17{k3}, byte ptr [rax]
bytealg_00597:
  {evex} vpbroadcastb zmm17{k3}, byte ptr [rip+64]
bytealg_00598:
  {evex} vpbroadcastb zmm17{k3}, byte ptr [r12*8+504]
bytealg_00599:
  {evex} vpbroadcastb zmm17{k3}, byte ptr [r13+r12*4+252]
bytealg_00600:
  {evex} vpbroadcastw xmm17{k3}, word ptr [rax]
bytealg_00601:
  {evex} vpbroadcastw xmm17{k3}, word ptr [rip+64]
bytealg_00602:
  {evex} vpbroadcastw xmm17{k3}, word ptr [r12*8+504]
bytealg_00603:
  {evex} vpbroadcastw xmm17{k3}, word ptr [r13+r12*4+252]
bytealg_00604:
  {evex} vpbroadcastw ymm17{k3}, word ptr [rax]
bytealg_00605:
  {evex} vpbroadcastw ymm17{k3}, word ptr [rip+64]
bytealg_00606:
  {evex} vpbroadcastw ymm17{k3}, word ptr [r12*8+504]
bytealg_00607:
  {evex} vpbroadcastw ymm17{k3}, word ptr [r13+r12*4+252]
bytealg_00608:
  {evex} vpbroadcastw zmm17{k3}, word ptr [rax]
bytealg_00609:
  {evex} vpbroadcastw zmm17{k3}, word ptr [rip+64]
bytealg_00610:
  {evex} vpbroadcastw zmm17{k3}, word ptr [r12*8+504]
bytealg_00611:
  {evex} vpbroadcastw zmm17{k3}, word ptr [r13+r12*4+252]
bytealg_00612:
  {evex} vpbroadcastd xmm17{k3}, dword ptr [rax]
bytealg_00613:
  {evex} vpbroadcastd xmm17{k3}, dword ptr [rip+64]
bytealg_00614:
  {evex} vpbroadcastd xmm17{k3}, dword ptr [r12*8+504]
bytealg_00615:
  {evex} vpbroadcastd xmm17{k3}, dword ptr [r13+r12*4+252]
bytealg_00616:
  {evex} vpbroadcastd ymm17{k3}, dword ptr [rax]
bytealg_00617:
  {evex} vpbroadcastd ymm17{k3}, dword ptr [rip+64]
bytealg_00618:
  {evex} vpbroadcastd ymm17{k3}, dword ptr [r12*8+504]
bytealg_00619:
  {evex} vpbroadcastd ymm17{k3}, dword ptr [r13+r12*4+252]
bytealg_00620:
  {evex} vpbroadcastd zmm17{k3}, dword ptr [rax]
bytealg_00621:
  {evex} vpbroadcastd zmm17{k3}, dword ptr [rip+64]
bytealg_00622:
  {evex} vpbroadcastd zmm17{k3}, dword ptr [r12*8+504]
bytealg_00623:
  {evex} vpbroadcastd zmm17{k3}, dword ptr [r13+r12*4+252]
bytealg_00624:
  {evex} vpbroadcastq xmm17{k3}, qword ptr [rax]
bytealg_00625:
  {evex} vpbroadcastq xmm17{k3}, qword ptr [rip+64]
bytealg_00626:
  {evex} vpbroadcastq xmm17{k3}, qword ptr [r12*8+504]
bytealg_00627:
  {evex} vpbroadcastq xmm17{k3}, qword ptr [r13+r12*4+252]
bytealg_00628:
  {evex} vpbroadcastq ymm17{k3}, qword ptr [rax]
bytealg_00629:
  {evex} vpbroadcastq ymm17{k3}, qword ptr [rip+64]
bytealg_00630:
  {evex} vpbroadcastq ymm17{k3}, qword ptr [r12*8+504]
bytealg_00631:
  {evex} vpbroadcastq ymm17{k3}, qword ptr [r13+r12*4+252]
bytealg_00632:
  {evex} vpbroadcastq zmm17{k3}, qword ptr [rax]
bytealg_00633:
  {evex} vpbroadcastq zmm17{k3}, qword ptr [rip+64]
bytealg_00634:
  {evex} vpbroadcastq zmm17{k3}, qword ptr [r12*8+504]
bytealg_00635:
  {evex} vpbroadcastq zmm17{k3}, qword ptr [r13+r12*4+252]
bytealg_00636:
  {evex} vpabsb xmm17{k3}, xmmword ptr [rax]
bytealg_00637:
  {evex} vpabsb xmm17{k3}, xmmword ptr [rip+64]
bytealg_00638:
  {evex} vpabsb xmm17{k3}, xmmword ptr [r12*8+504]
bytealg_00639:
  {evex} vpabsb xmm17{k3}, xmmword ptr [r13+r12*4+252]
bytealg_00640:
  {evex} vpabsb ymm17{k3}, ymmword ptr [rax]
bytealg_00641:
  {evex} vpabsb ymm17{k3}, ymmword ptr [rip+64]
bytealg_00642:
  {evex} vpabsb ymm17{k3}, ymmword ptr [r12*8+504]
bytealg_00643:
  {evex} vpabsb ymm17{k3}, ymmword ptr [r13+r12*4+252]
bytealg_00644:
  {evex} vpabsb zmm17{k3}, zmmword ptr [rax]
bytealg_00645:
  {evex} vpabsb zmm17{k3}, zmmword ptr [rip+64]
bytealg_00646:
  {evex} vpabsb zmm17{k3}, zmmword ptr [r12*8+504]
bytealg_00647:
  {evex} vpabsb zmm17{k3}, zmmword ptr [r13+r12*4+252]
bytealg_00648:
  {evex} vpabsw xmm17{k3}, xmmword ptr [rax]
bytealg_00649:
  {evex} vpabsw xmm17{k3}, xmmword ptr [rip+64]
bytealg_00650:
  {evex} vpabsw xmm17{k3}, xmmword ptr [r12*8+504]
bytealg_00651:
  {evex} vpabsw xmm17{k3}, xmmword ptr [r13+r12*4+252]
bytealg_00652:
  {evex} vpabsw ymm17{k3}, ymmword ptr [rax]
bytealg_00653:
  {evex} vpabsw ymm17{k3}, ymmword ptr [rip+64]
bytealg_00654:
  {evex} vpabsw ymm17{k3}, ymmword ptr [r12*8+504]
bytealg_00655:
  {evex} vpabsw ymm17{k3}, ymmword ptr [r13+r12*4+252]
bytealg_00656:
  {evex} vpabsw zmm17{k3}, zmmword ptr [rax]
bytealg_00657:
  {evex} vpabsw zmm17{k3}, zmmword ptr [rip+64]
bytealg_00658:
  {evex} vpabsw zmm17{k3}, zmmword ptr [r12*8+504]
bytealg_00659:
  {evex} vpabsw zmm17{k3}, zmmword ptr [r13+r12*4+252]
bytealg_00660:
  {evex} vpabsd xmm17{k3}, xmmword ptr [rax]
bytealg_00661:
  {evex} vpabsd xmm17{k3}, xmmword ptr [rip+64]
bytealg_00662:
  {evex} vpabsd xmm17{k3}, xmmword ptr [r12*8+504]
bytealg_00663:
  {evex} vpabsd xmm17{k3}, xmmword ptr [r13+r12*4+252]
bytealg_00664:
  {evex} vpabsd xmm17{k3}, dword ptr [rax]{1to4}
bytealg_00665:
  {evex} vpabsd xmm17{k3}, dword ptr [rip+64]{1to4}
bytealg_00666:
  {evex} vpabsd xmm17{k3}, dword ptr [r12*8+504]{1to4}
bytealg_00667:
  {evex} vpabsd xmm17{k3}, dword ptr [r13+r12*4+252]{1to4}
bytealg_00668:
  {evex} vpabsd ymm17{k3}, ymmword ptr [rax]
bytealg_00669:
  {evex} vpabsd ymm17{k3}, ymmword ptr [rip+64]
bytealg_00670:
  {evex} vpabsd ymm17{k3}, ymmword ptr [r12*8+504]
bytealg_00671:
  {evex} vpabsd ymm17{k3}, ymmword ptr [r13+r12*4+252]
bytealg_00672:
  {evex} vpabsd ymm17{k3}, dword ptr [rax]{1to8}
bytealg_00673:
  {evex} vpabsd ymm17{k3}, dword ptr [rip+64]{1to8}
bytealg_00674:
  {evex} vpabsd ymm17{k3}, dword ptr [r12*8+504]{1to8}
bytealg_00675:
  {evex} vpabsd ymm17{k3}, dword ptr [r13+r12*4+252]{1to8}
bytealg_00676:
  {evex} vpabsd zmm17{k3}, zmmword ptr [rax]
bytealg_00677:
  {evex} vpabsd zmm17{k3}, zmmword ptr [rip+64]
bytealg_00678:
  {evex} vpabsd zmm17{k3}, zmmword ptr [r12*8+504]
bytealg_00679:
  {evex} vpabsd zmm17{k3}, zmmword ptr [r13+r12*4+252]
bytealg_00680:
  {evex} vpabsd zmm17{k3}, dword ptr [rax]{1to16}
bytealg_00681:
  {evex} vpabsd zmm17{k3}, dword ptr [rip+64]{1to16}
bytealg_00682:
  {evex} vpabsd zmm17{k3}, dword ptr [r12*8+504]{1to16}
bytealg_00683:
  {evex} vpabsd zmm17{k3}, dword ptr [r13+r12*4+252]{1to16}
bytealg_00684:
  {evex} vpabsq xmm17{k3}, xmmword ptr [rax]
bytealg_00685:
  {evex} vpabsq xmm17{k3}, xmmword ptr [rip+64]
bytealg_00686:
  {evex} vpabsq xmm17{k3}, xmmword ptr [r12*8+504]
bytealg_00687:
  {evex} vpabsq xmm17{k3}, xmmword ptr [r13+r12*4+252]
bytealg_00688:
  {evex} vpabsq xmm17{k3}, qword ptr [rax]{1to2}
bytealg_00689:
  {evex} vpabsq xmm17{k3}, qword ptr [rip+64]{1to2}
bytealg_00690:
  {evex} vpabsq xmm17{k3}, qword ptr [r12*8+504]{1to2}
bytealg_00691:
  {evex} vpabsq xmm17{k3}, qword ptr [r13+r12*4+252]{1to2}
bytealg_00692:
  {evex} vpabsq ymm17{k3}, ymmword ptr [rax]
bytealg_00693:
  {evex} vpabsq ymm17{k3}, ymmword ptr [rip+64]
bytealg_00694:
  {evex} vpabsq ymm17{k3}, ymmword ptr [r12*8+504]
bytealg_00695:
  {evex} vpabsq ymm17{k3}, ymmword ptr [r13+r12*4+252]
bytealg_00696:
  {evex} vpabsq ymm17{k3}, qword ptr [rax]{1to4}
bytealg_00697:
  {evex} vpabsq ymm17{k3}, qword ptr [rip+64]{1to4}
bytealg_00698:
  {evex} vpabsq ymm17{k3}, qword ptr [r12*8+504]{1to4}
bytealg_00699:
  {evex} vpabsq ymm17{k3}, qword ptr [r13+r12*4+252]{1to4}
bytealg_00700:
  {evex} vpabsq zmm17{k3}, zmmword ptr [rax]
bytealg_00701:
  {evex} vpabsq zmm17{k3}, zmmword ptr [rip+64]
bytealg_00702:
  {evex} vpabsq zmm17{k3}, zmmword ptr [r12*8+504]
bytealg_00703:
  {evex} vpabsq zmm17{k3}, zmmword ptr [r13+r12*4+252]
bytealg_00704:
  {evex} vpabsq zmm17{k3}, qword ptr [rax]{1to8}
bytealg_00705:
  {evex} vpabsq zmm17{k3}, qword ptr [rip+64]{1to8}
bytealg_00706:
  {evex} vpabsq zmm17{k3}, qword ptr [r12*8+504]{1to8}
bytealg_00707:
  {evex} vpabsq zmm17{k3}, qword ptr [r13+r12*4+252]{1to8}
