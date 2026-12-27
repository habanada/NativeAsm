.intel_syntax noprefix
.text
bws_00000:
  {evex} vpshufhw xmm17, xmm31, 37
bws_00001:
  {evex} vpshufhw xmm17{k1}, xmm31, 37
bws_00002:
  {evex} vpshufhw xmm17{k7}, xmm31, 37
bws_00003:
  {evex} vpshufhw xmm17, xmmword ptr [r13+r12*4+64], 37
bws_00004:
  {evex} vpshufhw xmm17{k1}, xmmword ptr [r13+r12*4+64], 37
bws_00005:
  {evex} vpshufhw xmm17{k7}, xmmword ptr [r13+r12*4+64], 37
bws_00006:
  {evex} vpshufhw ymm17, ymm31, 37
bws_00007:
  {evex} vpshufhw ymm17{k1}, ymm31, 37
bws_00008:
  {evex} vpshufhw ymm17{k7}, ymm31, 37
bws_00009:
  {evex} vpshufhw ymm17, ymmword ptr [r13+r12*4+64], 37
bws_00010:
  {evex} vpshufhw ymm17{k1}, ymmword ptr [r13+r12*4+64], 37
bws_00011:
  {evex} vpshufhw ymm17{k7}, ymmword ptr [r13+r12*4+64], 37
bws_00012:
  {evex} vpshufhw zmm17, zmm31, 37
bws_00013:
  {evex} vpshufhw zmm17{k1}, zmm31, 37
bws_00014:
  {evex} vpshufhw zmm17{k7}, zmm31, 37
bws_00015:
  {evex} vpshufhw zmm17, zmmword ptr [r13+r12*4+64], 37
bws_00016:
  {evex} vpshufhw zmm17{k1}, zmmword ptr [r13+r12*4+64], 37
bws_00017:
  {evex} vpshufhw zmm17{k7}, zmmword ptr [r13+r12*4+64], 37
bws_00018:
  {evex} vpshuflw xmm17, xmm31, 37
bws_00019:
  {evex} vpshuflw xmm17{k1}, xmm31, 37
bws_00020:
  {evex} vpshuflw xmm17{k7}, xmm31, 37
bws_00021:
  {evex} vpshuflw xmm17, xmmword ptr [r13+r12*4+64], 37
bws_00022:
  {evex} vpshuflw xmm17{k1}, xmmword ptr [r13+r12*4+64], 37
bws_00023:
  {evex} vpshuflw xmm17{k7}, xmmword ptr [r13+r12*4+64], 37
bws_00024:
  {evex} vpshuflw ymm17, ymm31, 37
bws_00025:
  {evex} vpshuflw ymm17{k1}, ymm31, 37
bws_00026:
  {evex} vpshuflw ymm17{k7}, ymm31, 37
bws_00027:
  {evex} vpshuflw ymm17, ymmword ptr [r13+r12*4+64], 37
bws_00028:
  {evex} vpshuflw ymm17{k1}, ymmword ptr [r13+r12*4+64], 37
bws_00029:
  {evex} vpshuflw ymm17{k7}, ymmword ptr [r13+r12*4+64], 37
bws_00030:
  {evex} vpshuflw zmm17, zmm31, 37
bws_00031:
  {evex} vpshuflw zmm17{k1}, zmm31, 37
bws_00032:
  {evex} vpshuflw zmm17{k7}, zmm31, 37
bws_00033:
  {evex} vpshuflw zmm17, zmmword ptr [r13+r12*4+64], 37
bws_00034:
  {evex} vpshuflw zmm17{k1}, zmmword ptr [r13+r12*4+64], 37
bws_00035:
  {evex} vpshuflw zmm17{k7}, zmmword ptr [r13+r12*4+64], 37
bws_00036:
  {evex} vpalignr xmm17, xmm18, xmm31, 37
bws_00037:
  {evex} vpalignr xmm17{k1}, xmm18, xmm31, 37
bws_00038:
  {evex} vpalignr xmm17{k7}, xmm18, xmm31, 37
bws_00039:
  {evex} vpalignr xmm17, xmm18, xmmword ptr [r13+r12*4+64], 37
bws_00040:
  {evex} vpalignr xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64], 37
bws_00041:
  {evex} vpalignr xmm17{k7}, xmm18, xmmword ptr [r13+r12*4+64], 37
bws_00042:
  {evex} vpalignr ymm17, ymm18, ymm31, 37
bws_00043:
  {evex} vpalignr ymm17{k1}, ymm18, ymm31, 37
bws_00044:
  {evex} vpalignr ymm17{k7}, ymm18, ymm31, 37
bws_00045:
  {evex} vpalignr ymm17, ymm18, ymmword ptr [r13+r12*4+64], 37
bws_00046:
  {evex} vpalignr ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64], 37
bws_00047:
  {evex} vpalignr ymm17{k7}, ymm18, ymmword ptr [r13+r12*4+64], 37
bws_00048:
  {evex} vpalignr zmm17, zmm18, zmm31, 37
bws_00049:
  {evex} vpalignr zmm17{k1}, zmm18, zmm31, 37
bws_00050:
  {evex} vpalignr zmm17{k7}, zmm18, zmm31, 37
bws_00051:
  {evex} vpalignr zmm17, zmm18, zmmword ptr [r13+r12*4+64], 37
bws_00052:
  {evex} vpalignr zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64], 37
bws_00053:
  {evex} vpalignr zmm17{k7}, zmm18, zmmword ptr [r13+r12*4+64], 37
bws_00054:
  {evex} vpshufhw xmm0{k1}, xmm2, 37
bws_00055:
  {evex} vpshufhw xmm7{k1}, xmm15, 37
bws_00056:
  {evex} vpshufhw xmm16{k1}, xmm31, 37
bws_00057:
  {evex} vpshufhw xmm31{k1}, xmm16, 37
bws_00058:
  {evex} vpshufhw xmm17{k1}, xmm17, 37
bws_00059:
  {evex} vpshufhw ymm0{k1}, ymm2, 37
bws_00060:
  {evex} vpshufhw ymm7{k1}, ymm15, 37
bws_00061:
  {evex} vpshufhw ymm16{k1}, ymm31, 37
bws_00062:
  {evex} vpshufhw ymm31{k1}, ymm16, 37
bws_00063:
  {evex} vpshufhw ymm17{k1}, ymm17, 37
bws_00064:
  {evex} vpshufhw zmm0{k1}, zmm2, 37
bws_00065:
  {evex} vpshufhw zmm7{k1}, zmm15, 37
bws_00066:
  {evex} vpshufhw zmm16{k1}, zmm31, 37
bws_00067:
  {evex} vpshufhw zmm31{k1}, zmm16, 37
bws_00068:
  {evex} vpshufhw zmm17{k1}, zmm17, 37
bws_00069:
  {evex} vpshuflw xmm0{k1}, xmm2, 37
bws_00070:
  {evex} vpshuflw xmm7{k1}, xmm15, 37
bws_00071:
  {evex} vpshuflw xmm16{k1}, xmm31, 37
bws_00072:
  {evex} vpshuflw xmm31{k1}, xmm16, 37
bws_00073:
  {evex} vpshuflw xmm17{k1}, xmm17, 37
bws_00074:
  {evex} vpshuflw ymm0{k1}, ymm2, 37
bws_00075:
  {evex} vpshuflw ymm7{k1}, ymm15, 37
bws_00076:
  {evex} vpshuflw ymm16{k1}, ymm31, 37
bws_00077:
  {evex} vpshuflw ymm31{k1}, ymm16, 37
bws_00078:
  {evex} vpshuflw ymm17{k1}, ymm17, 37
bws_00079:
  {evex} vpshuflw zmm0{k1}, zmm2, 37
bws_00080:
  {evex} vpshuflw zmm7{k1}, zmm15, 37
bws_00081:
  {evex} vpshuflw zmm16{k1}, zmm31, 37
bws_00082:
  {evex} vpshuflw zmm31{k1}, zmm16, 37
bws_00083:
  {evex} vpshuflw zmm17{k1}, zmm17, 37
bws_00084:
  {evex} vpalignr xmm0{k1}, xmm1, xmm2, 37
bws_00085:
  {evex} vpalignr xmm7{k1}, xmm8, xmm15, 37
bws_00086:
  {evex} vpalignr xmm16{k1}, xmm17, xmm31, 37
bws_00087:
  {evex} vpalignr xmm31{k1}, xmm30, xmm16, 37
bws_00088:
  {evex} vpalignr xmm17{k1}, xmm17, xmm17, 37
bws_00089:
  {evex} vpalignr ymm0{k1}, ymm1, ymm2, 37
bws_00090:
  {evex} vpalignr ymm7{k1}, ymm8, ymm15, 37
bws_00091:
  {evex} vpalignr ymm16{k1}, ymm17, ymm31, 37
bws_00092:
  {evex} vpalignr ymm31{k1}, ymm30, ymm16, 37
bws_00093:
  {evex} vpalignr ymm17{k1}, ymm17, ymm17, 37
bws_00094:
  {evex} vpalignr zmm0{k1}, zmm1, zmm2, 37
bws_00095:
  {evex} vpalignr zmm7{k1}, zmm8, zmm15, 37
bws_00096:
  {evex} vpalignr zmm16{k1}, zmm17, zmm31, 37
bws_00097:
  {evex} vpalignr zmm31{k1}, zmm30, zmm16, 37
bws_00098:
  {evex} vpalignr zmm17{k1}, zmm17, zmm17, 37
bws_00099:
  {evex} vpshufhw xmm17, xmm31, 37
bws_00100:
  {evex} vpshufhw xmm17{k1}, xmm31, 37
bws_00101:
  {evex} vpshufhw xmm17{k7}, xmm31, 37
bws_00102:
  {evex} vpshufhw xmm17{k1}{z}, xmm31, 37
bws_00103:
  {evex} vpshufhw xmm17{k7}{z}, xmm31, 37
bws_00104:
  {evex} vpshufhw ymm17, ymm31, 37
bws_00105:
  {evex} vpshufhw ymm17{k1}, ymm31, 37
bws_00106:
  {evex} vpshufhw ymm17{k7}, ymm31, 37
bws_00107:
  {evex} vpshufhw ymm17{k1}{z}, ymm31, 37
bws_00108:
  {evex} vpshufhw ymm17{k7}{z}, ymm31, 37
bws_00109:
  {evex} vpshufhw zmm17, zmm31, 37
bws_00110:
  {evex} vpshufhw zmm17{k1}, zmm31, 37
bws_00111:
  {evex} vpshufhw zmm17{k7}, zmm31, 37
bws_00112:
  {evex} vpshufhw zmm17{k1}{z}, zmm31, 37
bws_00113:
  {evex} vpshufhw zmm17{k7}{z}, zmm31, 37
bws_00114:
  {evex} vpshuflw xmm17, xmm31, 37
bws_00115:
  {evex} vpshuflw xmm17{k1}, xmm31, 37
bws_00116:
  {evex} vpshuflw xmm17{k7}, xmm31, 37
bws_00117:
  {evex} vpshuflw xmm17{k1}{z}, xmm31, 37
bws_00118:
  {evex} vpshuflw xmm17{k7}{z}, xmm31, 37
bws_00119:
  {evex} vpshuflw ymm17, ymm31, 37
bws_00120:
  {evex} vpshuflw ymm17{k1}, ymm31, 37
bws_00121:
  {evex} vpshuflw ymm17{k7}, ymm31, 37
bws_00122:
  {evex} vpshuflw ymm17{k1}{z}, ymm31, 37
bws_00123:
  {evex} vpshuflw ymm17{k7}{z}, ymm31, 37
bws_00124:
  {evex} vpshuflw zmm17, zmm31, 37
bws_00125:
  {evex} vpshuflw zmm17{k1}, zmm31, 37
bws_00126:
  {evex} vpshuflw zmm17{k7}, zmm31, 37
bws_00127:
  {evex} vpshuflw zmm17{k1}{z}, zmm31, 37
bws_00128:
  {evex} vpshuflw zmm17{k7}{z}, zmm31, 37
bws_00129:
  {evex} vpalignr xmm17, xmm18, xmm31, 37
bws_00130:
  {evex} vpalignr xmm17{k1}, xmm18, xmm31, 37
bws_00131:
  {evex} vpalignr xmm17{k7}, xmm18, xmm31, 37
bws_00132:
  {evex} vpalignr xmm17{k1}{z}, xmm18, xmm31, 37
bws_00133:
  {evex} vpalignr xmm17{k7}{z}, xmm18, xmm31, 37
bws_00134:
  {evex} vpalignr ymm17, ymm18, ymm31, 37
bws_00135:
  {evex} vpalignr ymm17{k1}, ymm18, ymm31, 37
bws_00136:
  {evex} vpalignr ymm17{k7}, ymm18, ymm31, 37
bws_00137:
  {evex} vpalignr ymm17{k1}{z}, ymm18, ymm31, 37
bws_00138:
  {evex} vpalignr ymm17{k7}{z}, ymm18, ymm31, 37
bws_00139:
  {evex} vpalignr zmm17, zmm18, zmm31, 37
bws_00140:
  {evex} vpalignr zmm17{k1}, zmm18, zmm31, 37
bws_00141:
  {evex} vpalignr zmm17{k7}, zmm18, zmm31, 37
bws_00142:
  {evex} vpalignr zmm17{k1}{z}, zmm18, zmm31, 37
bws_00143:
  {evex} vpalignr zmm17{k7}{z}, zmm18, zmm31, 37
bws_00144:
  {evex} vpshufhw xmm17{k1}, xmmword ptr [r13-2064], 37
bws_00145:
  {evex} vpshufhw xmm17{k1}, xmmword ptr [r13-2048], 37
bws_00146:
  {evex} vpshufhw xmm17{k1}, xmmword ptr [r13+2032], 37
bws_00147:
  {evex} vpshufhw xmm17{k1}, xmmword ptr [r13+2048], 37
bws_00148:
  {evex} vpshufhw xmm17{k1}, xmmword ptr [r13+17], 37
bws_00149:
  {evex} vpshufhw ymm17{k1}, ymmword ptr [r13-4128], 37
bws_00150:
  {evex} vpshufhw ymm17{k1}, ymmword ptr [r13-4096], 37
bws_00151:
  {evex} vpshufhw ymm17{k1}, ymmword ptr [r13+4064], 37
bws_00152:
  {evex} vpshufhw ymm17{k1}, ymmword ptr [r13+4096], 37
bws_00153:
  {evex} vpshufhw ymm17{k1}, ymmword ptr [r13+33], 37
bws_00154:
  {evex} vpshufhw zmm17{k1}, zmmword ptr [r13-8256], 37
bws_00155:
  {evex} vpshufhw zmm17{k1}, zmmword ptr [r13-8192], 37
bws_00156:
  {evex} vpshufhw zmm17{k1}, zmmword ptr [r13+8128], 37
bws_00157:
  {evex} vpshufhw zmm17{k1}, zmmword ptr [r13+8192], 37
bws_00158:
  {evex} vpshufhw zmm17{k1}, zmmword ptr [r13+65], 37
bws_00159:
  {evex} vpshuflw xmm17{k1}, xmmword ptr [r13-2064], 37
bws_00160:
  {evex} vpshuflw xmm17{k1}, xmmword ptr [r13-2048], 37
bws_00161:
  {evex} vpshuflw xmm17{k1}, xmmword ptr [r13+2032], 37
bws_00162:
  {evex} vpshuflw xmm17{k1}, xmmword ptr [r13+2048], 37
bws_00163:
  {evex} vpshuflw xmm17{k1}, xmmword ptr [r13+17], 37
bws_00164:
  {evex} vpshuflw ymm17{k1}, ymmword ptr [r13-4128], 37
bws_00165:
  {evex} vpshuflw ymm17{k1}, ymmword ptr [r13-4096], 37
bws_00166:
  {evex} vpshuflw ymm17{k1}, ymmword ptr [r13+4064], 37
bws_00167:
  {evex} vpshuflw ymm17{k1}, ymmword ptr [r13+4096], 37
bws_00168:
  {evex} vpshuflw ymm17{k1}, ymmword ptr [r13+33], 37
bws_00169:
  {evex} vpshuflw zmm17{k1}, zmmword ptr [r13-8256], 37
bws_00170:
  {evex} vpshuflw zmm17{k1}, zmmword ptr [r13-8192], 37
bws_00171:
  {evex} vpshuflw zmm17{k1}, zmmword ptr [r13+8128], 37
bws_00172:
  {evex} vpshuflw zmm17{k1}, zmmword ptr [r13+8192], 37
bws_00173:
  {evex} vpshuflw zmm17{k1}, zmmword ptr [r13+65], 37
bws_00174:
  {evex} vpalignr xmm17{k1}, xmm18, xmmword ptr [r13-2064], 37
bws_00175:
  {evex} vpalignr xmm17{k1}, xmm18, xmmword ptr [r13-2048], 37
bws_00176:
  {evex} vpalignr xmm17{k1}, xmm18, xmmword ptr [r13+2032], 37
bws_00177:
  {evex} vpalignr xmm17{k1}, xmm18, xmmword ptr [r13+2048], 37
bws_00178:
  {evex} vpalignr xmm17{k1}, xmm18, xmmword ptr [r13+17], 37
bws_00179:
  {evex} vpalignr ymm17{k1}, ymm18, ymmword ptr [r13-4128], 37
bws_00180:
  {evex} vpalignr ymm17{k1}, ymm18, ymmword ptr [r13-4096], 37
bws_00181:
  {evex} vpalignr ymm17{k1}, ymm18, ymmword ptr [r13+4064], 37
bws_00182:
  {evex} vpalignr ymm17{k1}, ymm18, ymmword ptr [r13+4096], 37
bws_00183:
  {evex} vpalignr ymm17{k1}, ymm18, ymmword ptr [r13+33], 37
bws_00184:
  {evex} vpalignr zmm17{k1}, zmm18, zmmword ptr [r13-8256], 37
bws_00185:
  {evex} vpalignr zmm17{k1}, zmm18, zmmword ptr [r13-8192], 37
bws_00186:
  {evex} vpalignr zmm17{k1}, zmm18, zmmword ptr [r13+8128], 37
bws_00187:
  {evex} vpalignr zmm17{k1}, zmm18, zmmword ptr [r13+8192], 37
bws_00188:
  {evex} vpalignr zmm17{k1}, zmm18, zmmword ptr [r13+65], 37
bws_00189:
  {evex} vpshufhw xmm17{k1}, xmmword ptr [rax], 37
bws_00190:
  {evex} vpshufhw xmm17{k1}, xmmword ptr [rip+64], 37
bws_00191:
  {evex} vpshufhw xmm17{k1}, xmmword ptr [r12*8+504], 37
bws_00192:
  {evex} vpshufhw xmm17{k1}, xmmword ptr [r13+r12*4+252], 37
bws_00193:
  {evex} vpshufhw ymm17{k1}, ymmword ptr [rax], 37
bws_00194:
  {evex} vpshufhw ymm17{k1}, ymmword ptr [rip+64], 37
bws_00195:
  {evex} vpshufhw ymm17{k1}, ymmword ptr [r12*8+504], 37
bws_00196:
  {evex} vpshufhw ymm17{k1}, ymmword ptr [r13+r12*4+252], 37
bws_00197:
  {evex} vpshufhw zmm17{k1}, zmmword ptr [rax], 37
bws_00198:
  {evex} vpshufhw zmm17{k1}, zmmword ptr [rip+64], 37
bws_00199:
  {evex} vpshufhw zmm17{k1}, zmmword ptr [r12*8+504], 37
bws_00200:
  {evex} vpshufhw zmm17{k1}, zmmword ptr [r13+r12*4+252], 37
bws_00201:
  {evex} vpshuflw xmm17{k1}, xmmword ptr [rax], 37
bws_00202:
  {evex} vpshuflw xmm17{k1}, xmmword ptr [rip+64], 37
bws_00203:
  {evex} vpshuflw xmm17{k1}, xmmword ptr [r12*8+504], 37
bws_00204:
  {evex} vpshuflw xmm17{k1}, xmmword ptr [r13+r12*4+252], 37
bws_00205:
  {evex} vpshuflw ymm17{k1}, ymmword ptr [rax], 37
bws_00206:
  {evex} vpshuflw ymm17{k1}, ymmword ptr [rip+64], 37
bws_00207:
  {evex} vpshuflw ymm17{k1}, ymmword ptr [r12*8+504], 37
bws_00208:
  {evex} vpshuflw ymm17{k1}, ymmword ptr [r13+r12*4+252], 37
bws_00209:
  {evex} vpshuflw zmm17{k1}, zmmword ptr [rax], 37
bws_00210:
  {evex} vpshuflw zmm17{k1}, zmmword ptr [rip+64], 37
bws_00211:
  {evex} vpshuflw zmm17{k1}, zmmword ptr [r12*8+504], 37
bws_00212:
  {evex} vpshuflw zmm17{k1}, zmmword ptr [r13+r12*4+252], 37
bws_00213:
  {evex} vpalignr xmm17{k1}, xmm18, xmmword ptr [rax], 37
bws_00214:
  {evex} vpalignr xmm17{k1}, xmm18, xmmword ptr [rip+64], 37
bws_00215:
  {evex} vpalignr xmm17{k1}, xmm18, xmmword ptr [r12*8+504], 37
bws_00216:
  {evex} vpalignr xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+252], 37
bws_00217:
  {evex} vpalignr ymm17{k1}, ymm18, ymmword ptr [rax], 37
bws_00218:
  {evex} vpalignr ymm17{k1}, ymm18, ymmword ptr [rip+64], 37
bws_00219:
  {evex} vpalignr ymm17{k1}, ymm18, ymmword ptr [r12*8+504], 37
bws_00220:
  {evex} vpalignr ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+252], 37
bws_00221:
  {evex} vpalignr zmm17{k1}, zmm18, zmmword ptr [rax], 37
bws_00222:
  {evex} vpalignr zmm17{k1}, zmm18, zmmword ptr [rip+64], 37
bws_00223:
  {evex} vpalignr zmm17{k1}, zmm18, zmmword ptr [r12*8+504], 37
bws_00224:
  {evex} vpalignr zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+252], 37
bws_00225:
  {evex} vpshufhw xmm17{k1}, xmm31, 0
bws_00226:
  {evex} vpshufhw xmm17{k1}, xmm31, 1
bws_00227:
  {evex} vpshufhw xmm17{k1}, xmm31, 15
bws_00228:
  {evex} vpshufhw xmm17{k1}, xmm31, 16
bws_00229:
  {evex} vpshufhw xmm17{k1}, xmm31, 31
bws_00230:
  {evex} vpshufhw xmm17{k1}, xmm31, 32
bws_00231:
  {evex} vpshufhw xmm17{k1}, xmm31, 63
bws_00232:
  {evex} vpshufhw xmm17{k1}, xmm31, 127
bws_00233:
  {evex} vpshufhw xmm17{k1}, xmm31, 128
bws_00234:
  {evex} vpshufhw xmm17{k1}, xmm31, 255
bws_00235:
  {evex} vpshufhw ymm17{k1}, ymm31, 0
bws_00236:
  {evex} vpshufhw ymm17{k1}, ymm31, 1
bws_00237:
  {evex} vpshufhw ymm17{k1}, ymm31, 15
bws_00238:
  {evex} vpshufhw ymm17{k1}, ymm31, 16
bws_00239:
  {evex} vpshufhw ymm17{k1}, ymm31, 31
bws_00240:
  {evex} vpshufhw ymm17{k1}, ymm31, 32
bws_00241:
  {evex} vpshufhw ymm17{k1}, ymm31, 63
bws_00242:
  {evex} vpshufhw ymm17{k1}, ymm31, 127
bws_00243:
  {evex} vpshufhw ymm17{k1}, ymm31, 128
bws_00244:
  {evex} vpshufhw ymm17{k1}, ymm31, 255
bws_00245:
  {evex} vpshufhw zmm17{k1}, zmm31, 0
bws_00246:
  {evex} vpshufhw zmm17{k1}, zmm31, 1
bws_00247:
  {evex} vpshufhw zmm17{k1}, zmm31, 15
bws_00248:
  {evex} vpshufhw zmm17{k1}, zmm31, 16
bws_00249:
  {evex} vpshufhw zmm17{k1}, zmm31, 31
bws_00250:
  {evex} vpshufhw zmm17{k1}, zmm31, 32
bws_00251:
  {evex} vpshufhw zmm17{k1}, zmm31, 63
bws_00252:
  {evex} vpshufhw zmm17{k1}, zmm31, 127
bws_00253:
  {evex} vpshufhw zmm17{k1}, zmm31, 128
bws_00254:
  {evex} vpshufhw zmm17{k1}, zmm31, 255
bws_00255:
  {evex} vpshuflw xmm17{k1}, xmm31, 0
bws_00256:
  {evex} vpshuflw xmm17{k1}, xmm31, 1
bws_00257:
  {evex} vpshuflw xmm17{k1}, xmm31, 15
bws_00258:
  {evex} vpshuflw xmm17{k1}, xmm31, 16
bws_00259:
  {evex} vpshuflw xmm17{k1}, xmm31, 31
bws_00260:
  {evex} vpshuflw xmm17{k1}, xmm31, 32
bws_00261:
  {evex} vpshuflw xmm17{k1}, xmm31, 63
bws_00262:
  {evex} vpshuflw xmm17{k1}, xmm31, 127
bws_00263:
  {evex} vpshuflw xmm17{k1}, xmm31, 128
bws_00264:
  {evex} vpshuflw xmm17{k1}, xmm31, 255
bws_00265:
  {evex} vpshuflw ymm17{k1}, ymm31, 0
bws_00266:
  {evex} vpshuflw ymm17{k1}, ymm31, 1
bws_00267:
  {evex} vpshuflw ymm17{k1}, ymm31, 15
bws_00268:
  {evex} vpshuflw ymm17{k1}, ymm31, 16
bws_00269:
  {evex} vpshuflw ymm17{k1}, ymm31, 31
bws_00270:
  {evex} vpshuflw ymm17{k1}, ymm31, 32
bws_00271:
  {evex} vpshuflw ymm17{k1}, ymm31, 63
bws_00272:
  {evex} vpshuflw ymm17{k1}, ymm31, 127
bws_00273:
  {evex} vpshuflw ymm17{k1}, ymm31, 128
bws_00274:
  {evex} vpshuflw ymm17{k1}, ymm31, 255
bws_00275:
  {evex} vpshuflw zmm17{k1}, zmm31, 0
bws_00276:
  {evex} vpshuflw zmm17{k1}, zmm31, 1
bws_00277:
  {evex} vpshuflw zmm17{k1}, zmm31, 15
bws_00278:
  {evex} vpshuflw zmm17{k1}, zmm31, 16
bws_00279:
  {evex} vpshuflw zmm17{k1}, zmm31, 31
bws_00280:
  {evex} vpshuflw zmm17{k1}, zmm31, 32
bws_00281:
  {evex} vpshuflw zmm17{k1}, zmm31, 63
bws_00282:
  {evex} vpshuflw zmm17{k1}, zmm31, 127
bws_00283:
  {evex} vpshuflw zmm17{k1}, zmm31, 128
bws_00284:
  {evex} vpshuflw zmm17{k1}, zmm31, 255
bws_00285:
  {evex} vpalignr xmm17{k1}, xmm18, xmm31, 0
bws_00286:
  {evex} vpalignr xmm17{k1}, xmm18, xmm31, 1
bws_00287:
  {evex} vpalignr xmm17{k1}, xmm18, xmm31, 15
bws_00288:
  {evex} vpalignr xmm17{k1}, xmm18, xmm31, 16
bws_00289:
  {evex} vpalignr xmm17{k1}, xmm18, xmm31, 31
bws_00290:
  {evex} vpalignr xmm17{k1}, xmm18, xmm31, 32
bws_00291:
  {evex} vpalignr xmm17{k1}, xmm18, xmm31, 63
bws_00292:
  {evex} vpalignr xmm17{k1}, xmm18, xmm31, 127
bws_00293:
  {evex} vpalignr xmm17{k1}, xmm18, xmm31, 128
bws_00294:
  {evex} vpalignr xmm17{k1}, xmm18, xmm31, 255
bws_00295:
  {evex} vpalignr ymm17{k1}, ymm18, ymm31, 0
bws_00296:
  {evex} vpalignr ymm17{k1}, ymm18, ymm31, 1
bws_00297:
  {evex} vpalignr ymm17{k1}, ymm18, ymm31, 15
bws_00298:
  {evex} vpalignr ymm17{k1}, ymm18, ymm31, 16
bws_00299:
  {evex} vpalignr ymm17{k1}, ymm18, ymm31, 31
bws_00300:
  {evex} vpalignr ymm17{k1}, ymm18, ymm31, 32
bws_00301:
  {evex} vpalignr ymm17{k1}, ymm18, ymm31, 63
bws_00302:
  {evex} vpalignr ymm17{k1}, ymm18, ymm31, 127
bws_00303:
  {evex} vpalignr ymm17{k1}, ymm18, ymm31, 128
bws_00304:
  {evex} vpalignr ymm17{k1}, ymm18, ymm31, 255
bws_00305:
  {evex} vpalignr zmm17{k1}, zmm18, zmm31, 0
bws_00306:
  {evex} vpalignr zmm17{k1}, zmm18, zmm31, 1
bws_00307:
  {evex} vpalignr zmm17{k1}, zmm18, zmm31, 15
bws_00308:
  {evex} vpalignr zmm17{k1}, zmm18, zmm31, 16
bws_00309:
  {evex} vpalignr zmm17{k1}, zmm18, zmm31, 31
bws_00310:
  {evex} vpalignr zmm17{k1}, zmm18, zmm31, 32
bws_00311:
  {evex} vpalignr zmm17{k1}, zmm18, zmm31, 63
bws_00312:
  {evex} vpalignr zmm17{k1}, zmm18, zmm31, 127
bws_00313:
  {evex} vpalignr zmm17{k1}, zmm18, zmm31, 128
bws_00314:
  {evex} vpalignr zmm17{k1}, zmm18, zmm31, 255
bws_00315:
  {evex} vpshufhw xmm0{k1}, xmm0, 37
bws_00316:
  {evex} vpshufhw xmm17{k1}, xmm17, 37
bws_00317:
  {evex} vpshufhw xmm31{k1}, xmm31, 37
bws_00318:
  {evex} vpshufhw ymm0{k1}, ymm0, 37
bws_00319:
  {evex} vpshufhw ymm17{k1}, ymm17, 37
bws_00320:
  {evex} vpshufhw ymm31{k1}, ymm31, 37
bws_00321:
  {evex} vpshufhw zmm0{k1}, zmm0, 37
bws_00322:
  {evex} vpshufhw zmm17{k1}, zmm17, 37
bws_00323:
  {evex} vpshufhw zmm31{k1}, zmm31, 37
bws_00324:
  {evex} vpshuflw xmm0{k1}, xmm0, 37
bws_00325:
  {evex} vpshuflw xmm17{k1}, xmm17, 37
bws_00326:
  {evex} vpshuflw xmm31{k1}, xmm31, 37
bws_00327:
  {evex} vpshuflw ymm0{k1}, ymm0, 37
bws_00328:
  {evex} vpshuflw ymm17{k1}, ymm17, 37
bws_00329:
  {evex} vpshuflw ymm31{k1}, ymm31, 37
bws_00330:
  {evex} vpshuflw zmm0{k1}, zmm0, 37
bws_00331:
  {evex} vpshuflw zmm17{k1}, zmm17, 37
bws_00332:
  {evex} vpshuflw zmm31{k1}, zmm31, 37
bws_00333:
  {evex} vpalignr xmm0{k1}, xmm0, xmm0, 37
bws_00334:
  {evex} vpalignr xmm17{k1}, xmm17, xmm17, 37
bws_00335:
  {evex} vpalignr xmm31{k1}, xmm31, xmm31, 37
bws_00336:
  {evex} vpalignr ymm0{k1}, ymm0, ymm0, 37
bws_00337:
  {evex} vpalignr ymm17{k1}, ymm17, ymm17, 37
bws_00338:
  {evex} vpalignr ymm31{k1}, ymm31, ymm31, 37
bws_00339:
  {evex} vpalignr zmm0{k1}, zmm0, zmm0, 37
bws_00340:
  {evex} vpalignr zmm17{k1}, zmm17, zmm17, 37
bws_00341:
  {evex} vpalignr zmm31{k1}, zmm31, zmm31, 37
