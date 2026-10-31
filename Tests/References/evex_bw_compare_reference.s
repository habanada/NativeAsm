.intel_syntax noprefix
.text
bwk_00000:
  {evex} vpcmpeqb k5, xmm17, xmm31
bwk_00001:
  {evex} vpcmpeqb k5{k1}, xmm17, xmm31
bwk_00002:
  {evex} vpcmpeqb k5{k7}, xmm17, xmm31
bwk_00003:
  {evex} vpcmpeqb k5, xmm17, xmmword ptr [r13+r12*4+64]
bwk_00004:
  {evex} vpcmpeqb k5{k1}, xmm17, xmmword ptr [r13+r12*4+64]
bwk_00005:
  {evex} vpcmpeqb k5{k7}, xmm17, xmmword ptr [r13+r12*4+64]
bwk_00006:
  {evex} vpcmpeqb k5, ymm17, ymm31
bwk_00007:
  {evex} vpcmpeqb k5{k1}, ymm17, ymm31
bwk_00008:
  {evex} vpcmpeqb k5{k7}, ymm17, ymm31
bwk_00009:
  {evex} vpcmpeqb k5, ymm17, ymmword ptr [r13+r12*4+64]
bwk_00010:
  {evex} vpcmpeqb k5{k1}, ymm17, ymmword ptr [r13+r12*4+64]
bwk_00011:
  {evex} vpcmpeqb k5{k7}, ymm17, ymmword ptr [r13+r12*4+64]
bwk_00012:
  {evex} vpcmpeqb k5, zmm17, zmm31
bwk_00013:
  {evex} vpcmpeqb k5{k1}, zmm17, zmm31
bwk_00014:
  {evex} vpcmpeqb k5{k7}, zmm17, zmm31
bwk_00015:
  {evex} vpcmpeqb k5, zmm17, zmmword ptr [r13+r12*4+64]
bwk_00016:
  {evex} vpcmpeqb k5{k1}, zmm17, zmmword ptr [r13+r12*4+64]
bwk_00017:
  {evex} vpcmpeqb k5{k7}, zmm17, zmmword ptr [r13+r12*4+64]
bwk_00018:
  {evex} vpcmpeqw k5, xmm17, xmm31
bwk_00019:
  {evex} vpcmpeqw k5{k1}, xmm17, xmm31
bwk_00020:
  {evex} vpcmpeqw k5{k7}, xmm17, xmm31
bwk_00021:
  {evex} vpcmpeqw k5, xmm17, xmmword ptr [r13+r12*4+64]
bwk_00022:
  {evex} vpcmpeqw k5{k1}, xmm17, xmmword ptr [r13+r12*4+64]
bwk_00023:
  {evex} vpcmpeqw k5{k7}, xmm17, xmmword ptr [r13+r12*4+64]
bwk_00024:
  {evex} vpcmpeqw k5, ymm17, ymm31
bwk_00025:
  {evex} vpcmpeqw k5{k1}, ymm17, ymm31
bwk_00026:
  {evex} vpcmpeqw k5{k7}, ymm17, ymm31
bwk_00027:
  {evex} vpcmpeqw k5, ymm17, ymmword ptr [r13+r12*4+64]
bwk_00028:
  {evex} vpcmpeqw k5{k1}, ymm17, ymmword ptr [r13+r12*4+64]
bwk_00029:
  {evex} vpcmpeqw k5{k7}, ymm17, ymmword ptr [r13+r12*4+64]
bwk_00030:
  {evex} vpcmpeqw k5, zmm17, zmm31
bwk_00031:
  {evex} vpcmpeqw k5{k1}, zmm17, zmm31
bwk_00032:
  {evex} vpcmpeqw k5{k7}, zmm17, zmm31
bwk_00033:
  {evex} vpcmpeqw k5, zmm17, zmmword ptr [r13+r12*4+64]
bwk_00034:
  {evex} vpcmpeqw k5{k1}, zmm17, zmmword ptr [r13+r12*4+64]
bwk_00035:
  {evex} vpcmpeqw k5{k7}, zmm17, zmmword ptr [r13+r12*4+64]
bwk_00036:
  {evex} vpcmpgtb k5, xmm17, xmm31
bwk_00037:
  {evex} vpcmpgtb k5{k1}, xmm17, xmm31
bwk_00038:
  {evex} vpcmpgtb k5{k7}, xmm17, xmm31
bwk_00039:
  {evex} vpcmpgtb k5, xmm17, xmmword ptr [r13+r12*4+64]
bwk_00040:
  {evex} vpcmpgtb k5{k1}, xmm17, xmmword ptr [r13+r12*4+64]
bwk_00041:
  {evex} vpcmpgtb k5{k7}, xmm17, xmmword ptr [r13+r12*4+64]
bwk_00042:
  {evex} vpcmpgtb k5, ymm17, ymm31
bwk_00043:
  {evex} vpcmpgtb k5{k1}, ymm17, ymm31
bwk_00044:
  {evex} vpcmpgtb k5{k7}, ymm17, ymm31
bwk_00045:
  {evex} vpcmpgtb k5, ymm17, ymmword ptr [r13+r12*4+64]
bwk_00046:
  {evex} vpcmpgtb k5{k1}, ymm17, ymmword ptr [r13+r12*4+64]
bwk_00047:
  {evex} vpcmpgtb k5{k7}, ymm17, ymmword ptr [r13+r12*4+64]
bwk_00048:
  {evex} vpcmpgtb k5, zmm17, zmm31
bwk_00049:
  {evex} vpcmpgtb k5{k1}, zmm17, zmm31
bwk_00050:
  {evex} vpcmpgtb k5{k7}, zmm17, zmm31
bwk_00051:
  {evex} vpcmpgtb k5, zmm17, zmmword ptr [r13+r12*4+64]
bwk_00052:
  {evex} vpcmpgtb k5{k1}, zmm17, zmmword ptr [r13+r12*4+64]
bwk_00053:
  {evex} vpcmpgtb k5{k7}, zmm17, zmmword ptr [r13+r12*4+64]
bwk_00054:
  {evex} vpcmpgtw k5, xmm17, xmm31
bwk_00055:
  {evex} vpcmpgtw k5{k1}, xmm17, xmm31
bwk_00056:
  {evex} vpcmpgtw k5{k7}, xmm17, xmm31
bwk_00057:
  {evex} vpcmpgtw k5, xmm17, xmmword ptr [r13+r12*4+64]
bwk_00058:
  {evex} vpcmpgtw k5{k1}, xmm17, xmmword ptr [r13+r12*4+64]
bwk_00059:
  {evex} vpcmpgtw k5{k7}, xmm17, xmmword ptr [r13+r12*4+64]
bwk_00060:
  {evex} vpcmpgtw k5, ymm17, ymm31
bwk_00061:
  {evex} vpcmpgtw k5{k1}, ymm17, ymm31
bwk_00062:
  {evex} vpcmpgtw k5{k7}, ymm17, ymm31
bwk_00063:
  {evex} vpcmpgtw k5, ymm17, ymmword ptr [r13+r12*4+64]
bwk_00064:
  {evex} vpcmpgtw k5{k1}, ymm17, ymmword ptr [r13+r12*4+64]
bwk_00065:
  {evex} vpcmpgtw k5{k7}, ymm17, ymmword ptr [r13+r12*4+64]
bwk_00066:
  {evex} vpcmpgtw k5, zmm17, zmm31
bwk_00067:
  {evex} vpcmpgtw k5{k1}, zmm17, zmm31
bwk_00068:
  {evex} vpcmpgtw k5{k7}, zmm17, zmm31
bwk_00069:
  {evex} vpcmpgtw k5, zmm17, zmmword ptr [r13+r12*4+64]
bwk_00070:
  {evex} vpcmpgtw k5{k1}, zmm17, zmmword ptr [r13+r12*4+64]
bwk_00071:
  {evex} vpcmpgtw k5{k7}, zmm17, zmmword ptr [r13+r12*4+64]
bwk_00072:
  {evex} vpcmpb k5, xmm17, xmm31, 5
bwk_00073:
  {evex} vpcmpb k5{k1}, xmm17, xmm31, 5
bwk_00074:
  {evex} vpcmpb k5{k7}, xmm17, xmm31, 5
bwk_00075:
  {evex} vpcmpb k5, xmm17, xmmword ptr [r13+r12*4+64], 5
bwk_00076:
  {evex} vpcmpb k5{k1}, xmm17, xmmword ptr [r13+r12*4+64], 5
bwk_00077:
  {evex} vpcmpb k5{k7}, xmm17, xmmword ptr [r13+r12*4+64], 5
bwk_00078:
  {evex} vpcmpb k5, ymm17, ymm31, 5
bwk_00079:
  {evex} vpcmpb k5{k1}, ymm17, ymm31, 5
bwk_00080:
  {evex} vpcmpb k5{k7}, ymm17, ymm31, 5
bwk_00081:
  {evex} vpcmpb k5, ymm17, ymmword ptr [r13+r12*4+64], 5
bwk_00082:
  {evex} vpcmpb k5{k1}, ymm17, ymmword ptr [r13+r12*4+64], 5
bwk_00083:
  {evex} vpcmpb k5{k7}, ymm17, ymmword ptr [r13+r12*4+64], 5
bwk_00084:
  {evex} vpcmpb k5, zmm17, zmm31, 5
bwk_00085:
  {evex} vpcmpb k5{k1}, zmm17, zmm31, 5
bwk_00086:
  {evex} vpcmpb k5{k7}, zmm17, zmm31, 5
bwk_00087:
  {evex} vpcmpb k5, zmm17, zmmword ptr [r13+r12*4+64], 5
bwk_00088:
  {evex} vpcmpb k5{k1}, zmm17, zmmword ptr [r13+r12*4+64], 5
bwk_00089:
  {evex} vpcmpb k5{k7}, zmm17, zmmword ptr [r13+r12*4+64], 5
bwk_00090:
  {evex} vpcmpub k5, xmm17, xmm31, 5
bwk_00091:
  {evex} vpcmpub k5{k1}, xmm17, xmm31, 5
bwk_00092:
  {evex} vpcmpub k5{k7}, xmm17, xmm31, 5
bwk_00093:
  {evex} vpcmpub k5, xmm17, xmmword ptr [r13+r12*4+64], 5
bwk_00094:
  {evex} vpcmpub k5{k1}, xmm17, xmmword ptr [r13+r12*4+64], 5
bwk_00095:
  {evex} vpcmpub k5{k7}, xmm17, xmmword ptr [r13+r12*4+64], 5
bwk_00096:
  {evex} vpcmpub k5, ymm17, ymm31, 5
bwk_00097:
  {evex} vpcmpub k5{k1}, ymm17, ymm31, 5
bwk_00098:
  {evex} vpcmpub k5{k7}, ymm17, ymm31, 5
bwk_00099:
  {evex} vpcmpub k5, ymm17, ymmword ptr [r13+r12*4+64], 5
bwk_00100:
  {evex} vpcmpub k5{k1}, ymm17, ymmword ptr [r13+r12*4+64], 5
bwk_00101:
  {evex} vpcmpub k5{k7}, ymm17, ymmword ptr [r13+r12*4+64], 5
bwk_00102:
  {evex} vpcmpub k5, zmm17, zmm31, 5
bwk_00103:
  {evex} vpcmpub k5{k1}, zmm17, zmm31, 5
bwk_00104:
  {evex} vpcmpub k5{k7}, zmm17, zmm31, 5
bwk_00105:
  {evex} vpcmpub k5, zmm17, zmmword ptr [r13+r12*4+64], 5
bwk_00106:
  {evex} vpcmpub k5{k1}, zmm17, zmmword ptr [r13+r12*4+64], 5
bwk_00107:
  {evex} vpcmpub k5{k7}, zmm17, zmmword ptr [r13+r12*4+64], 5
bwk_00108:
  {evex} vpcmpw k5, xmm17, xmm31, 5
bwk_00109:
  {evex} vpcmpw k5{k1}, xmm17, xmm31, 5
bwk_00110:
  {evex} vpcmpw k5{k7}, xmm17, xmm31, 5
bwk_00111:
  {evex} vpcmpw k5, xmm17, xmmword ptr [r13+r12*4+64], 5
bwk_00112:
  {evex} vpcmpw k5{k1}, xmm17, xmmword ptr [r13+r12*4+64], 5
bwk_00113:
  {evex} vpcmpw k5{k7}, xmm17, xmmword ptr [r13+r12*4+64], 5
bwk_00114:
  {evex} vpcmpw k5, ymm17, ymm31, 5
bwk_00115:
  {evex} vpcmpw k5{k1}, ymm17, ymm31, 5
bwk_00116:
  {evex} vpcmpw k5{k7}, ymm17, ymm31, 5
bwk_00117:
  {evex} vpcmpw k5, ymm17, ymmword ptr [r13+r12*4+64], 5
bwk_00118:
  {evex} vpcmpw k5{k1}, ymm17, ymmword ptr [r13+r12*4+64], 5
bwk_00119:
  {evex} vpcmpw k5{k7}, ymm17, ymmword ptr [r13+r12*4+64], 5
bwk_00120:
  {evex} vpcmpw k5, zmm17, zmm31, 5
bwk_00121:
  {evex} vpcmpw k5{k1}, zmm17, zmm31, 5
bwk_00122:
  {evex} vpcmpw k5{k7}, zmm17, zmm31, 5
bwk_00123:
  {evex} vpcmpw k5, zmm17, zmmword ptr [r13+r12*4+64], 5
bwk_00124:
  {evex} vpcmpw k5{k1}, zmm17, zmmword ptr [r13+r12*4+64], 5
bwk_00125:
  {evex} vpcmpw k5{k7}, zmm17, zmmword ptr [r13+r12*4+64], 5
bwk_00126:
  {evex} vpcmpuw k5, xmm17, xmm31, 5
bwk_00127:
  {evex} vpcmpuw k5{k1}, xmm17, xmm31, 5
bwk_00128:
  {evex} vpcmpuw k5{k7}, xmm17, xmm31, 5
bwk_00129:
  {evex} vpcmpuw k5, xmm17, xmmword ptr [r13+r12*4+64], 5
bwk_00130:
  {evex} vpcmpuw k5{k1}, xmm17, xmmword ptr [r13+r12*4+64], 5
bwk_00131:
  {evex} vpcmpuw k5{k7}, xmm17, xmmword ptr [r13+r12*4+64], 5
bwk_00132:
  {evex} vpcmpuw k5, ymm17, ymm31, 5
bwk_00133:
  {evex} vpcmpuw k5{k1}, ymm17, ymm31, 5
bwk_00134:
  {evex} vpcmpuw k5{k7}, ymm17, ymm31, 5
bwk_00135:
  {evex} vpcmpuw k5, ymm17, ymmword ptr [r13+r12*4+64], 5
bwk_00136:
  {evex} vpcmpuw k5{k1}, ymm17, ymmword ptr [r13+r12*4+64], 5
bwk_00137:
  {evex} vpcmpuw k5{k7}, ymm17, ymmword ptr [r13+r12*4+64], 5
bwk_00138:
  {evex} vpcmpuw k5, zmm17, zmm31, 5
bwk_00139:
  {evex} vpcmpuw k5{k1}, zmm17, zmm31, 5
bwk_00140:
  {evex} vpcmpuw k5{k7}, zmm17, zmm31, 5
bwk_00141:
  {evex} vpcmpuw k5, zmm17, zmmword ptr [r13+r12*4+64], 5
bwk_00142:
  {evex} vpcmpuw k5{k1}, zmm17, zmmword ptr [r13+r12*4+64], 5
bwk_00143:
  {evex} vpcmpuw k5{k7}, zmm17, zmmword ptr [r13+r12*4+64], 5
bwk_00144:
  {evex} vpcmpeqb k5{k1}, xmm0, xmm1
bwk_00145:
  {evex} vpcmpeqb k5{k1}, xmm7, xmm15
bwk_00146:
  {evex} vpcmpeqb k5{k1}, xmm16, xmm31
bwk_00147:
  {evex} vpcmpeqb k5{k1}, xmm31, xmm16
bwk_00148:
  {evex} vpcmpeqb k5{k1}, xmm17, xmm17
bwk_00149:
  {evex} vpcmpeqb k5{k1}, ymm0, ymm1
bwk_00150:
  {evex} vpcmpeqb k5{k1}, ymm7, ymm15
bwk_00151:
  {evex} vpcmpeqb k5{k1}, ymm16, ymm31
bwk_00152:
  {evex} vpcmpeqb k5{k1}, ymm31, ymm16
bwk_00153:
  {evex} vpcmpeqb k5{k1}, ymm17, ymm17
bwk_00154:
  {evex} vpcmpeqb k5{k1}, zmm0, zmm1
bwk_00155:
  {evex} vpcmpeqb k5{k1}, zmm7, zmm15
bwk_00156:
  {evex} vpcmpeqb k5{k1}, zmm16, zmm31
bwk_00157:
  {evex} vpcmpeqb k5{k1}, zmm31, zmm16
bwk_00158:
  {evex} vpcmpeqb k5{k1}, zmm17, zmm17
bwk_00159:
  {evex} vpcmpeqw k5{k1}, xmm0, xmm1
bwk_00160:
  {evex} vpcmpeqw k5{k1}, xmm7, xmm15
bwk_00161:
  {evex} vpcmpeqw k5{k1}, xmm16, xmm31
bwk_00162:
  {evex} vpcmpeqw k5{k1}, xmm31, xmm16
bwk_00163:
  {evex} vpcmpeqw k5{k1}, xmm17, xmm17
bwk_00164:
  {evex} vpcmpeqw k5{k1}, ymm0, ymm1
bwk_00165:
  {evex} vpcmpeqw k5{k1}, ymm7, ymm15
bwk_00166:
  {evex} vpcmpeqw k5{k1}, ymm16, ymm31
bwk_00167:
  {evex} vpcmpeqw k5{k1}, ymm31, ymm16
bwk_00168:
  {evex} vpcmpeqw k5{k1}, ymm17, ymm17
bwk_00169:
  {evex} vpcmpeqw k5{k1}, zmm0, zmm1
bwk_00170:
  {evex} vpcmpeqw k5{k1}, zmm7, zmm15
bwk_00171:
  {evex} vpcmpeqw k5{k1}, zmm16, zmm31
bwk_00172:
  {evex} vpcmpeqw k5{k1}, zmm31, zmm16
bwk_00173:
  {evex} vpcmpeqw k5{k1}, zmm17, zmm17
bwk_00174:
  {evex} vpcmpgtb k5{k1}, xmm0, xmm1
bwk_00175:
  {evex} vpcmpgtb k5{k1}, xmm7, xmm15
bwk_00176:
  {evex} vpcmpgtb k5{k1}, xmm16, xmm31
bwk_00177:
  {evex} vpcmpgtb k5{k1}, xmm31, xmm16
bwk_00178:
  {evex} vpcmpgtb k5{k1}, xmm17, xmm17
bwk_00179:
  {evex} vpcmpgtb k5{k1}, ymm0, ymm1
bwk_00180:
  {evex} vpcmpgtb k5{k1}, ymm7, ymm15
bwk_00181:
  {evex} vpcmpgtb k5{k1}, ymm16, ymm31
bwk_00182:
  {evex} vpcmpgtb k5{k1}, ymm31, ymm16
bwk_00183:
  {evex} vpcmpgtb k5{k1}, ymm17, ymm17
bwk_00184:
  {evex} vpcmpgtb k5{k1}, zmm0, zmm1
bwk_00185:
  {evex} vpcmpgtb k5{k1}, zmm7, zmm15
bwk_00186:
  {evex} vpcmpgtb k5{k1}, zmm16, zmm31
bwk_00187:
  {evex} vpcmpgtb k5{k1}, zmm31, zmm16
bwk_00188:
  {evex} vpcmpgtb k5{k1}, zmm17, zmm17
bwk_00189:
  {evex} vpcmpgtw k5{k1}, xmm0, xmm1
bwk_00190:
  {evex} vpcmpgtw k5{k1}, xmm7, xmm15
bwk_00191:
  {evex} vpcmpgtw k5{k1}, xmm16, xmm31
bwk_00192:
  {evex} vpcmpgtw k5{k1}, xmm31, xmm16
bwk_00193:
  {evex} vpcmpgtw k5{k1}, xmm17, xmm17
bwk_00194:
  {evex} vpcmpgtw k5{k1}, ymm0, ymm1
bwk_00195:
  {evex} vpcmpgtw k5{k1}, ymm7, ymm15
bwk_00196:
  {evex} vpcmpgtw k5{k1}, ymm16, ymm31
bwk_00197:
  {evex} vpcmpgtw k5{k1}, ymm31, ymm16
bwk_00198:
  {evex} vpcmpgtw k5{k1}, ymm17, ymm17
bwk_00199:
  {evex} vpcmpgtw k5{k1}, zmm0, zmm1
bwk_00200:
  {evex} vpcmpgtw k5{k1}, zmm7, zmm15
bwk_00201:
  {evex} vpcmpgtw k5{k1}, zmm16, zmm31
bwk_00202:
  {evex} vpcmpgtw k5{k1}, zmm31, zmm16
bwk_00203:
  {evex} vpcmpgtw k5{k1}, zmm17, zmm17
bwk_00204:
  {evex} vpcmpb k5{k1}, xmm0, xmm1, 5
bwk_00205:
  {evex} vpcmpb k5{k1}, xmm7, xmm15, 5
bwk_00206:
  {evex} vpcmpb k5{k1}, xmm16, xmm31, 5
bwk_00207:
  {evex} vpcmpb k5{k1}, xmm31, xmm16, 5
bwk_00208:
  {evex} vpcmpb k5{k1}, xmm17, xmm17, 5
bwk_00209:
  {evex} vpcmpb k5{k1}, ymm0, ymm1, 5
bwk_00210:
  {evex} vpcmpb k5{k1}, ymm7, ymm15, 5
bwk_00211:
  {evex} vpcmpb k5{k1}, ymm16, ymm31, 5
bwk_00212:
  {evex} vpcmpb k5{k1}, ymm31, ymm16, 5
bwk_00213:
  {evex} vpcmpb k5{k1}, ymm17, ymm17, 5
bwk_00214:
  {evex} vpcmpb k5{k1}, zmm0, zmm1, 5
bwk_00215:
  {evex} vpcmpb k5{k1}, zmm7, zmm15, 5
bwk_00216:
  {evex} vpcmpb k5{k1}, zmm16, zmm31, 5
bwk_00217:
  {evex} vpcmpb k5{k1}, zmm31, zmm16, 5
bwk_00218:
  {evex} vpcmpb k5{k1}, zmm17, zmm17, 5
bwk_00219:
  {evex} vpcmpub k5{k1}, xmm0, xmm1, 5
bwk_00220:
  {evex} vpcmpub k5{k1}, xmm7, xmm15, 5
bwk_00221:
  {evex} vpcmpub k5{k1}, xmm16, xmm31, 5
bwk_00222:
  {evex} vpcmpub k5{k1}, xmm31, xmm16, 5
bwk_00223:
  {evex} vpcmpub k5{k1}, xmm17, xmm17, 5
bwk_00224:
  {evex} vpcmpub k5{k1}, ymm0, ymm1, 5
bwk_00225:
  {evex} vpcmpub k5{k1}, ymm7, ymm15, 5
bwk_00226:
  {evex} vpcmpub k5{k1}, ymm16, ymm31, 5
bwk_00227:
  {evex} vpcmpub k5{k1}, ymm31, ymm16, 5
bwk_00228:
  {evex} vpcmpub k5{k1}, ymm17, ymm17, 5
bwk_00229:
  {evex} vpcmpub k5{k1}, zmm0, zmm1, 5
bwk_00230:
  {evex} vpcmpub k5{k1}, zmm7, zmm15, 5
bwk_00231:
  {evex} vpcmpub k5{k1}, zmm16, zmm31, 5
bwk_00232:
  {evex} vpcmpub k5{k1}, zmm31, zmm16, 5
bwk_00233:
  {evex} vpcmpub k5{k1}, zmm17, zmm17, 5
bwk_00234:
  {evex} vpcmpw k5{k1}, xmm0, xmm1, 5
bwk_00235:
  {evex} vpcmpw k5{k1}, xmm7, xmm15, 5
bwk_00236:
  {evex} vpcmpw k5{k1}, xmm16, xmm31, 5
bwk_00237:
  {evex} vpcmpw k5{k1}, xmm31, xmm16, 5
bwk_00238:
  {evex} vpcmpw k5{k1}, xmm17, xmm17, 5
bwk_00239:
  {evex} vpcmpw k5{k1}, ymm0, ymm1, 5
bwk_00240:
  {evex} vpcmpw k5{k1}, ymm7, ymm15, 5
bwk_00241:
  {evex} vpcmpw k5{k1}, ymm16, ymm31, 5
bwk_00242:
  {evex} vpcmpw k5{k1}, ymm31, ymm16, 5
bwk_00243:
  {evex} vpcmpw k5{k1}, ymm17, ymm17, 5
bwk_00244:
  {evex} vpcmpw k5{k1}, zmm0, zmm1, 5
bwk_00245:
  {evex} vpcmpw k5{k1}, zmm7, zmm15, 5
bwk_00246:
  {evex} vpcmpw k5{k1}, zmm16, zmm31, 5
bwk_00247:
  {evex} vpcmpw k5{k1}, zmm31, zmm16, 5
bwk_00248:
  {evex} vpcmpw k5{k1}, zmm17, zmm17, 5
bwk_00249:
  {evex} vpcmpuw k5{k1}, xmm0, xmm1, 5
bwk_00250:
  {evex} vpcmpuw k5{k1}, xmm7, xmm15, 5
bwk_00251:
  {evex} vpcmpuw k5{k1}, xmm16, xmm31, 5
bwk_00252:
  {evex} vpcmpuw k5{k1}, xmm31, xmm16, 5
bwk_00253:
  {evex} vpcmpuw k5{k1}, xmm17, xmm17, 5
bwk_00254:
  {evex} vpcmpuw k5{k1}, ymm0, ymm1, 5
bwk_00255:
  {evex} vpcmpuw k5{k1}, ymm7, ymm15, 5
bwk_00256:
  {evex} vpcmpuw k5{k1}, ymm16, ymm31, 5
bwk_00257:
  {evex} vpcmpuw k5{k1}, ymm31, ymm16, 5
bwk_00258:
  {evex} vpcmpuw k5{k1}, ymm17, ymm17, 5
bwk_00259:
  {evex} vpcmpuw k5{k1}, zmm0, zmm1, 5
bwk_00260:
  {evex} vpcmpuw k5{k1}, zmm7, zmm15, 5
bwk_00261:
  {evex} vpcmpuw k5{k1}, zmm16, zmm31, 5
bwk_00262:
  {evex} vpcmpuw k5{k1}, zmm31, zmm16, 5
bwk_00263:
  {evex} vpcmpuw k5{k1}, zmm17, zmm17, 5
bwk_00264:
  {evex} vpcmpeqb k0, xmm17, xmm31
bwk_00265:
  {evex} vpcmpeqb k1, xmm17, xmm31
bwk_00266:
  {evex} vpcmpeqb k7, xmm17, xmm31
bwk_00267:
  {evex} vpcmpeqb k0{k1}, xmm17, xmm31
bwk_00268:
  {evex} vpcmpeqb k5{k2}, xmm17, xmm31
bwk_00269:
  {evex} vpcmpeqb k7{k7}, xmm17, xmm31
bwk_00270:
  {evex} vpcmpeqb k0, ymm17, ymm31
bwk_00271:
  {evex} vpcmpeqb k1, ymm17, ymm31
bwk_00272:
  {evex} vpcmpeqb k7, ymm17, ymm31
bwk_00273:
  {evex} vpcmpeqb k0{k1}, ymm17, ymm31
bwk_00274:
  {evex} vpcmpeqb k5{k2}, ymm17, ymm31
bwk_00275:
  {evex} vpcmpeqb k7{k7}, ymm17, ymm31
bwk_00276:
  {evex} vpcmpeqb k0, zmm17, zmm31
bwk_00277:
  {evex} vpcmpeqb k1, zmm17, zmm31
bwk_00278:
  {evex} vpcmpeqb k7, zmm17, zmm31
bwk_00279:
  {evex} vpcmpeqb k0{k1}, zmm17, zmm31
bwk_00280:
  {evex} vpcmpeqb k5{k2}, zmm17, zmm31
bwk_00281:
  {evex} vpcmpeqb k7{k7}, zmm17, zmm31
bwk_00282:
  {evex} vpcmpeqw k0, xmm17, xmm31
bwk_00283:
  {evex} vpcmpeqw k1, xmm17, xmm31
bwk_00284:
  {evex} vpcmpeqw k7, xmm17, xmm31
bwk_00285:
  {evex} vpcmpeqw k0{k1}, xmm17, xmm31
bwk_00286:
  {evex} vpcmpeqw k5{k2}, xmm17, xmm31
bwk_00287:
  {evex} vpcmpeqw k7{k7}, xmm17, xmm31
bwk_00288:
  {evex} vpcmpeqw k0, ymm17, ymm31
bwk_00289:
  {evex} vpcmpeqw k1, ymm17, ymm31
bwk_00290:
  {evex} vpcmpeqw k7, ymm17, ymm31
bwk_00291:
  {evex} vpcmpeqw k0{k1}, ymm17, ymm31
bwk_00292:
  {evex} vpcmpeqw k5{k2}, ymm17, ymm31
bwk_00293:
  {evex} vpcmpeqw k7{k7}, ymm17, ymm31
bwk_00294:
  {evex} vpcmpeqw k0, zmm17, zmm31
bwk_00295:
  {evex} vpcmpeqw k1, zmm17, zmm31
bwk_00296:
  {evex} vpcmpeqw k7, zmm17, zmm31
bwk_00297:
  {evex} vpcmpeqw k0{k1}, zmm17, zmm31
bwk_00298:
  {evex} vpcmpeqw k5{k2}, zmm17, zmm31
bwk_00299:
  {evex} vpcmpeqw k7{k7}, zmm17, zmm31
bwk_00300:
  {evex} vpcmpgtb k0, xmm17, xmm31
bwk_00301:
  {evex} vpcmpgtb k1, xmm17, xmm31
bwk_00302:
  {evex} vpcmpgtb k7, xmm17, xmm31
bwk_00303:
  {evex} vpcmpgtb k0{k1}, xmm17, xmm31
bwk_00304:
  {evex} vpcmpgtb k5{k2}, xmm17, xmm31
bwk_00305:
  {evex} vpcmpgtb k7{k7}, xmm17, xmm31
bwk_00306:
  {evex} vpcmpgtb k0, ymm17, ymm31
bwk_00307:
  {evex} vpcmpgtb k1, ymm17, ymm31
bwk_00308:
  {evex} vpcmpgtb k7, ymm17, ymm31
bwk_00309:
  {evex} vpcmpgtb k0{k1}, ymm17, ymm31
bwk_00310:
  {evex} vpcmpgtb k5{k2}, ymm17, ymm31
bwk_00311:
  {evex} vpcmpgtb k7{k7}, ymm17, ymm31
bwk_00312:
  {evex} vpcmpgtb k0, zmm17, zmm31
bwk_00313:
  {evex} vpcmpgtb k1, zmm17, zmm31
bwk_00314:
  {evex} vpcmpgtb k7, zmm17, zmm31
bwk_00315:
  {evex} vpcmpgtb k0{k1}, zmm17, zmm31
bwk_00316:
  {evex} vpcmpgtb k5{k2}, zmm17, zmm31
bwk_00317:
  {evex} vpcmpgtb k7{k7}, zmm17, zmm31
bwk_00318:
  {evex} vpcmpgtw k0, xmm17, xmm31
bwk_00319:
  {evex} vpcmpgtw k1, xmm17, xmm31
bwk_00320:
  {evex} vpcmpgtw k7, xmm17, xmm31
bwk_00321:
  {evex} vpcmpgtw k0{k1}, xmm17, xmm31
bwk_00322:
  {evex} vpcmpgtw k5{k2}, xmm17, xmm31
bwk_00323:
  {evex} vpcmpgtw k7{k7}, xmm17, xmm31
bwk_00324:
  {evex} vpcmpgtw k0, ymm17, ymm31
bwk_00325:
  {evex} vpcmpgtw k1, ymm17, ymm31
bwk_00326:
  {evex} vpcmpgtw k7, ymm17, ymm31
bwk_00327:
  {evex} vpcmpgtw k0{k1}, ymm17, ymm31
bwk_00328:
  {evex} vpcmpgtw k5{k2}, ymm17, ymm31
bwk_00329:
  {evex} vpcmpgtw k7{k7}, ymm17, ymm31
bwk_00330:
  {evex} vpcmpgtw k0, zmm17, zmm31
bwk_00331:
  {evex} vpcmpgtw k1, zmm17, zmm31
bwk_00332:
  {evex} vpcmpgtw k7, zmm17, zmm31
bwk_00333:
  {evex} vpcmpgtw k0{k1}, zmm17, zmm31
bwk_00334:
  {evex} vpcmpgtw k5{k2}, zmm17, zmm31
bwk_00335:
  {evex} vpcmpgtw k7{k7}, zmm17, zmm31
bwk_00336:
  {evex} vpcmpb k0, xmm17, xmm31, 5
bwk_00337:
  {evex} vpcmpb k1, xmm17, xmm31, 5
bwk_00338:
  {evex} vpcmpb k7, xmm17, xmm31, 5
bwk_00339:
  {evex} vpcmpb k0{k1}, xmm17, xmm31, 5
bwk_00340:
  {evex} vpcmpb k5{k2}, xmm17, xmm31, 5
bwk_00341:
  {evex} vpcmpb k7{k7}, xmm17, xmm31, 5
bwk_00342:
  {evex} vpcmpb k0, ymm17, ymm31, 5
bwk_00343:
  {evex} vpcmpb k1, ymm17, ymm31, 5
bwk_00344:
  {evex} vpcmpb k7, ymm17, ymm31, 5
bwk_00345:
  {evex} vpcmpb k0{k1}, ymm17, ymm31, 5
bwk_00346:
  {evex} vpcmpb k5{k2}, ymm17, ymm31, 5
bwk_00347:
  {evex} vpcmpb k7{k7}, ymm17, ymm31, 5
bwk_00348:
  {evex} vpcmpb k0, zmm17, zmm31, 5
bwk_00349:
  {evex} vpcmpb k1, zmm17, zmm31, 5
bwk_00350:
  {evex} vpcmpb k7, zmm17, zmm31, 5
bwk_00351:
  {evex} vpcmpb k0{k1}, zmm17, zmm31, 5
bwk_00352:
  {evex} vpcmpb k5{k2}, zmm17, zmm31, 5
bwk_00353:
  {evex} vpcmpb k7{k7}, zmm17, zmm31, 5
bwk_00354:
  {evex} vpcmpub k0, xmm17, xmm31, 5
bwk_00355:
  {evex} vpcmpub k1, xmm17, xmm31, 5
bwk_00356:
  {evex} vpcmpub k7, xmm17, xmm31, 5
bwk_00357:
  {evex} vpcmpub k0{k1}, xmm17, xmm31, 5
bwk_00358:
  {evex} vpcmpub k5{k2}, xmm17, xmm31, 5
bwk_00359:
  {evex} vpcmpub k7{k7}, xmm17, xmm31, 5
bwk_00360:
  {evex} vpcmpub k0, ymm17, ymm31, 5
bwk_00361:
  {evex} vpcmpub k1, ymm17, ymm31, 5
bwk_00362:
  {evex} vpcmpub k7, ymm17, ymm31, 5
bwk_00363:
  {evex} vpcmpub k0{k1}, ymm17, ymm31, 5
bwk_00364:
  {evex} vpcmpub k5{k2}, ymm17, ymm31, 5
bwk_00365:
  {evex} vpcmpub k7{k7}, ymm17, ymm31, 5
bwk_00366:
  {evex} vpcmpub k0, zmm17, zmm31, 5
bwk_00367:
  {evex} vpcmpub k1, zmm17, zmm31, 5
bwk_00368:
  {evex} vpcmpub k7, zmm17, zmm31, 5
bwk_00369:
  {evex} vpcmpub k0{k1}, zmm17, zmm31, 5
bwk_00370:
  {evex} vpcmpub k5{k2}, zmm17, zmm31, 5
bwk_00371:
  {evex} vpcmpub k7{k7}, zmm17, zmm31, 5
bwk_00372:
  {evex} vpcmpw k0, xmm17, xmm31, 5
bwk_00373:
  {evex} vpcmpw k1, xmm17, xmm31, 5
bwk_00374:
  {evex} vpcmpw k7, xmm17, xmm31, 5
bwk_00375:
  {evex} vpcmpw k0{k1}, xmm17, xmm31, 5
bwk_00376:
  {evex} vpcmpw k5{k2}, xmm17, xmm31, 5
bwk_00377:
  {evex} vpcmpw k7{k7}, xmm17, xmm31, 5
bwk_00378:
  {evex} vpcmpw k0, ymm17, ymm31, 5
bwk_00379:
  {evex} vpcmpw k1, ymm17, ymm31, 5
bwk_00380:
  {evex} vpcmpw k7, ymm17, ymm31, 5
bwk_00381:
  {evex} vpcmpw k0{k1}, ymm17, ymm31, 5
bwk_00382:
  {evex} vpcmpw k5{k2}, ymm17, ymm31, 5
bwk_00383:
  {evex} vpcmpw k7{k7}, ymm17, ymm31, 5
bwk_00384:
  {evex} vpcmpw k0, zmm17, zmm31, 5
bwk_00385:
  {evex} vpcmpw k1, zmm17, zmm31, 5
bwk_00386:
  {evex} vpcmpw k7, zmm17, zmm31, 5
bwk_00387:
  {evex} vpcmpw k0{k1}, zmm17, zmm31, 5
bwk_00388:
  {evex} vpcmpw k5{k2}, zmm17, zmm31, 5
bwk_00389:
  {evex} vpcmpw k7{k7}, zmm17, zmm31, 5
bwk_00390:
  {evex} vpcmpuw k0, xmm17, xmm31, 5
bwk_00391:
  {evex} vpcmpuw k1, xmm17, xmm31, 5
bwk_00392:
  {evex} vpcmpuw k7, xmm17, xmm31, 5
bwk_00393:
  {evex} vpcmpuw k0{k1}, xmm17, xmm31, 5
bwk_00394:
  {evex} vpcmpuw k5{k2}, xmm17, xmm31, 5
bwk_00395:
  {evex} vpcmpuw k7{k7}, xmm17, xmm31, 5
bwk_00396:
  {evex} vpcmpuw k0, ymm17, ymm31, 5
bwk_00397:
  {evex} vpcmpuw k1, ymm17, ymm31, 5
bwk_00398:
  {evex} vpcmpuw k7, ymm17, ymm31, 5
bwk_00399:
  {evex} vpcmpuw k0{k1}, ymm17, ymm31, 5
bwk_00400:
  {evex} vpcmpuw k5{k2}, ymm17, ymm31, 5
bwk_00401:
  {evex} vpcmpuw k7{k7}, ymm17, ymm31, 5
bwk_00402:
  {evex} vpcmpuw k0, zmm17, zmm31, 5
bwk_00403:
  {evex} vpcmpuw k1, zmm17, zmm31, 5
bwk_00404:
  {evex} vpcmpuw k7, zmm17, zmm31, 5
bwk_00405:
  {evex} vpcmpuw k0{k1}, zmm17, zmm31, 5
bwk_00406:
  {evex} vpcmpuw k5{k2}, zmm17, zmm31, 5
bwk_00407:
  {evex} vpcmpuw k7{k7}, zmm17, zmm31, 5
bwk_00408:
  {evex} vpcmpeqb k5{k1}, xmm17, xmmword ptr [r13-2064]
bwk_00409:
  {evex} vpcmpeqb k5{k1}, xmm17, xmmword ptr [r13-2048]
bwk_00410:
  {evex} vpcmpeqb k5{k1}, xmm17, xmmword ptr [r13+2032]
bwk_00411:
  {evex} vpcmpeqb k5{k1}, xmm17, xmmword ptr [r13+2048]
bwk_00412:
  {evex} vpcmpeqb k5{k1}, xmm17, xmmword ptr [r13+17]
bwk_00413:
  {evex} vpcmpeqb k5{k1}, xmm17, xmmword ptr [r13-17]
bwk_00414:
  {evex} vpcmpeqb k5{k1}, ymm17, ymmword ptr [r13-4128]
bwk_00415:
  {evex} vpcmpeqb k5{k1}, ymm17, ymmword ptr [r13-4096]
bwk_00416:
  {evex} vpcmpeqb k5{k1}, ymm17, ymmword ptr [r13+4064]
bwk_00417:
  {evex} vpcmpeqb k5{k1}, ymm17, ymmword ptr [r13+4096]
bwk_00418:
  {evex} vpcmpeqb k5{k1}, ymm17, ymmword ptr [r13+33]
bwk_00419:
  {evex} vpcmpeqb k5{k1}, ymm17, ymmword ptr [r13-33]
bwk_00420:
  {evex} vpcmpeqb k5{k1}, zmm17, zmmword ptr [r13-8256]
bwk_00421:
  {evex} vpcmpeqb k5{k1}, zmm17, zmmword ptr [r13-8192]
bwk_00422:
  {evex} vpcmpeqb k5{k1}, zmm17, zmmword ptr [r13+8128]
bwk_00423:
  {evex} vpcmpeqb k5{k1}, zmm17, zmmword ptr [r13+8192]
bwk_00424:
  {evex} vpcmpeqb k5{k1}, zmm17, zmmword ptr [r13+65]
bwk_00425:
  {evex} vpcmpeqb k5{k1}, zmm17, zmmword ptr [r13-65]
bwk_00426:
  {evex} vpcmpeqw k5{k1}, xmm17, xmmword ptr [r13-2064]
bwk_00427:
  {evex} vpcmpeqw k5{k1}, xmm17, xmmword ptr [r13-2048]
bwk_00428:
  {evex} vpcmpeqw k5{k1}, xmm17, xmmword ptr [r13+2032]
bwk_00429:
  {evex} vpcmpeqw k5{k1}, xmm17, xmmword ptr [r13+2048]
bwk_00430:
  {evex} vpcmpeqw k5{k1}, xmm17, xmmword ptr [r13+17]
bwk_00431:
  {evex} vpcmpeqw k5{k1}, xmm17, xmmword ptr [r13-17]
bwk_00432:
  {evex} vpcmpeqw k5{k1}, ymm17, ymmword ptr [r13-4128]
bwk_00433:
  {evex} vpcmpeqw k5{k1}, ymm17, ymmword ptr [r13-4096]
bwk_00434:
  {evex} vpcmpeqw k5{k1}, ymm17, ymmword ptr [r13+4064]
bwk_00435:
  {evex} vpcmpeqw k5{k1}, ymm17, ymmword ptr [r13+4096]
bwk_00436:
  {evex} vpcmpeqw k5{k1}, ymm17, ymmword ptr [r13+33]
bwk_00437:
  {evex} vpcmpeqw k5{k1}, ymm17, ymmword ptr [r13-33]
bwk_00438:
  {evex} vpcmpeqw k5{k1}, zmm17, zmmword ptr [r13-8256]
bwk_00439:
  {evex} vpcmpeqw k5{k1}, zmm17, zmmword ptr [r13-8192]
bwk_00440:
  {evex} vpcmpeqw k5{k1}, zmm17, zmmword ptr [r13+8128]
bwk_00441:
  {evex} vpcmpeqw k5{k1}, zmm17, zmmword ptr [r13+8192]
bwk_00442:
  {evex} vpcmpeqw k5{k1}, zmm17, zmmword ptr [r13+65]
bwk_00443:
  {evex} vpcmpeqw k5{k1}, zmm17, zmmword ptr [r13-65]
bwk_00444:
  {evex} vpcmpgtb k5{k1}, xmm17, xmmword ptr [r13-2064]
bwk_00445:
  {evex} vpcmpgtb k5{k1}, xmm17, xmmword ptr [r13-2048]
bwk_00446:
  {evex} vpcmpgtb k5{k1}, xmm17, xmmword ptr [r13+2032]
bwk_00447:
  {evex} vpcmpgtb k5{k1}, xmm17, xmmword ptr [r13+2048]
bwk_00448:
  {evex} vpcmpgtb k5{k1}, xmm17, xmmword ptr [r13+17]
bwk_00449:
  {evex} vpcmpgtb k5{k1}, xmm17, xmmword ptr [r13-17]
bwk_00450:
  {evex} vpcmpgtb k5{k1}, ymm17, ymmword ptr [r13-4128]
bwk_00451:
  {evex} vpcmpgtb k5{k1}, ymm17, ymmword ptr [r13-4096]
bwk_00452:
  {evex} vpcmpgtb k5{k1}, ymm17, ymmword ptr [r13+4064]
bwk_00453:
  {evex} vpcmpgtb k5{k1}, ymm17, ymmword ptr [r13+4096]
bwk_00454:
  {evex} vpcmpgtb k5{k1}, ymm17, ymmword ptr [r13+33]
bwk_00455:
  {evex} vpcmpgtb k5{k1}, ymm17, ymmword ptr [r13-33]
bwk_00456:
  {evex} vpcmpgtb k5{k1}, zmm17, zmmword ptr [r13-8256]
bwk_00457:
  {evex} vpcmpgtb k5{k1}, zmm17, zmmword ptr [r13-8192]
bwk_00458:
  {evex} vpcmpgtb k5{k1}, zmm17, zmmword ptr [r13+8128]
bwk_00459:
  {evex} vpcmpgtb k5{k1}, zmm17, zmmword ptr [r13+8192]
bwk_00460:
  {evex} vpcmpgtb k5{k1}, zmm17, zmmword ptr [r13+65]
bwk_00461:
  {evex} vpcmpgtb k5{k1}, zmm17, zmmword ptr [r13-65]
bwk_00462:
  {evex} vpcmpgtw k5{k1}, xmm17, xmmword ptr [r13-2064]
bwk_00463:
  {evex} vpcmpgtw k5{k1}, xmm17, xmmword ptr [r13-2048]
bwk_00464:
  {evex} vpcmpgtw k5{k1}, xmm17, xmmword ptr [r13+2032]
bwk_00465:
  {evex} vpcmpgtw k5{k1}, xmm17, xmmword ptr [r13+2048]
bwk_00466:
  {evex} vpcmpgtw k5{k1}, xmm17, xmmword ptr [r13+17]
bwk_00467:
  {evex} vpcmpgtw k5{k1}, xmm17, xmmword ptr [r13-17]
bwk_00468:
  {evex} vpcmpgtw k5{k1}, ymm17, ymmword ptr [r13-4128]
bwk_00469:
  {evex} vpcmpgtw k5{k1}, ymm17, ymmword ptr [r13-4096]
bwk_00470:
  {evex} vpcmpgtw k5{k1}, ymm17, ymmword ptr [r13+4064]
bwk_00471:
  {evex} vpcmpgtw k5{k1}, ymm17, ymmword ptr [r13+4096]
bwk_00472:
  {evex} vpcmpgtw k5{k1}, ymm17, ymmword ptr [r13+33]
bwk_00473:
  {evex} vpcmpgtw k5{k1}, ymm17, ymmword ptr [r13-33]
bwk_00474:
  {evex} vpcmpgtw k5{k1}, zmm17, zmmword ptr [r13-8256]
bwk_00475:
  {evex} vpcmpgtw k5{k1}, zmm17, zmmword ptr [r13-8192]
bwk_00476:
  {evex} vpcmpgtw k5{k1}, zmm17, zmmword ptr [r13+8128]
bwk_00477:
  {evex} vpcmpgtw k5{k1}, zmm17, zmmword ptr [r13+8192]
bwk_00478:
  {evex} vpcmpgtw k5{k1}, zmm17, zmmword ptr [r13+65]
bwk_00479:
  {evex} vpcmpgtw k5{k1}, zmm17, zmmword ptr [r13-65]
bwk_00480:
  {evex} vpcmpb k5{k1}, xmm17, xmmword ptr [r13-2064], 5
bwk_00481:
  {evex} vpcmpb k5{k1}, xmm17, xmmword ptr [r13-2048], 5
bwk_00482:
  {evex} vpcmpb k5{k1}, xmm17, xmmword ptr [r13+2032], 5
bwk_00483:
  {evex} vpcmpb k5{k1}, xmm17, xmmword ptr [r13+2048], 5
bwk_00484:
  {evex} vpcmpb k5{k1}, xmm17, xmmword ptr [r13+17], 5
bwk_00485:
  {evex} vpcmpb k5{k1}, xmm17, xmmword ptr [r13-17], 5
bwk_00486:
  {evex} vpcmpb k5{k1}, ymm17, ymmword ptr [r13-4128], 5
bwk_00487:
  {evex} vpcmpb k5{k1}, ymm17, ymmword ptr [r13-4096], 5
bwk_00488:
  {evex} vpcmpb k5{k1}, ymm17, ymmword ptr [r13+4064], 5
bwk_00489:
  {evex} vpcmpb k5{k1}, ymm17, ymmword ptr [r13+4096], 5
bwk_00490:
  {evex} vpcmpb k5{k1}, ymm17, ymmword ptr [r13+33], 5
bwk_00491:
  {evex} vpcmpb k5{k1}, ymm17, ymmword ptr [r13-33], 5
bwk_00492:
  {evex} vpcmpb k5{k1}, zmm17, zmmword ptr [r13-8256], 5
bwk_00493:
  {evex} vpcmpb k5{k1}, zmm17, zmmword ptr [r13-8192], 5
bwk_00494:
  {evex} vpcmpb k5{k1}, zmm17, zmmword ptr [r13+8128], 5
bwk_00495:
  {evex} vpcmpb k5{k1}, zmm17, zmmword ptr [r13+8192], 5
bwk_00496:
  {evex} vpcmpb k5{k1}, zmm17, zmmword ptr [r13+65], 5
bwk_00497:
  {evex} vpcmpb k5{k1}, zmm17, zmmword ptr [r13-65], 5
bwk_00498:
  {evex} vpcmpub k5{k1}, xmm17, xmmword ptr [r13-2064], 5
bwk_00499:
  {evex} vpcmpub k5{k1}, xmm17, xmmword ptr [r13-2048], 5
bwk_00500:
  {evex} vpcmpub k5{k1}, xmm17, xmmword ptr [r13+2032], 5
bwk_00501:
  {evex} vpcmpub k5{k1}, xmm17, xmmword ptr [r13+2048], 5
bwk_00502:
  {evex} vpcmpub k5{k1}, xmm17, xmmword ptr [r13+17], 5
bwk_00503:
  {evex} vpcmpub k5{k1}, xmm17, xmmword ptr [r13-17], 5
bwk_00504:
  {evex} vpcmpub k5{k1}, ymm17, ymmword ptr [r13-4128], 5
bwk_00505:
  {evex} vpcmpub k5{k1}, ymm17, ymmword ptr [r13-4096], 5
bwk_00506:
  {evex} vpcmpub k5{k1}, ymm17, ymmword ptr [r13+4064], 5
bwk_00507:
  {evex} vpcmpub k5{k1}, ymm17, ymmword ptr [r13+4096], 5
bwk_00508:
  {evex} vpcmpub k5{k1}, ymm17, ymmword ptr [r13+33], 5
bwk_00509:
  {evex} vpcmpub k5{k1}, ymm17, ymmword ptr [r13-33], 5
bwk_00510:
  {evex} vpcmpub k5{k1}, zmm17, zmmword ptr [r13-8256], 5
bwk_00511:
  {evex} vpcmpub k5{k1}, zmm17, zmmword ptr [r13-8192], 5
bwk_00512:
  {evex} vpcmpub k5{k1}, zmm17, zmmword ptr [r13+8128], 5
bwk_00513:
  {evex} vpcmpub k5{k1}, zmm17, zmmword ptr [r13+8192], 5
bwk_00514:
  {evex} vpcmpub k5{k1}, zmm17, zmmword ptr [r13+65], 5
bwk_00515:
  {evex} vpcmpub k5{k1}, zmm17, zmmword ptr [r13-65], 5
bwk_00516:
  {evex} vpcmpw k5{k1}, xmm17, xmmword ptr [r13-2064], 5
bwk_00517:
  {evex} vpcmpw k5{k1}, xmm17, xmmword ptr [r13-2048], 5
bwk_00518:
  {evex} vpcmpw k5{k1}, xmm17, xmmword ptr [r13+2032], 5
bwk_00519:
  {evex} vpcmpw k5{k1}, xmm17, xmmword ptr [r13+2048], 5
bwk_00520:
  {evex} vpcmpw k5{k1}, xmm17, xmmword ptr [r13+17], 5
bwk_00521:
  {evex} vpcmpw k5{k1}, xmm17, xmmword ptr [r13-17], 5
bwk_00522:
  {evex} vpcmpw k5{k1}, ymm17, ymmword ptr [r13-4128], 5
bwk_00523:
  {evex} vpcmpw k5{k1}, ymm17, ymmword ptr [r13-4096], 5
bwk_00524:
  {evex} vpcmpw k5{k1}, ymm17, ymmword ptr [r13+4064], 5
bwk_00525:
  {evex} vpcmpw k5{k1}, ymm17, ymmword ptr [r13+4096], 5
bwk_00526:
  {evex} vpcmpw k5{k1}, ymm17, ymmword ptr [r13+33], 5
bwk_00527:
  {evex} vpcmpw k5{k1}, ymm17, ymmword ptr [r13-33], 5
bwk_00528:
  {evex} vpcmpw k5{k1}, zmm17, zmmword ptr [r13-8256], 5
bwk_00529:
  {evex} vpcmpw k5{k1}, zmm17, zmmword ptr [r13-8192], 5
bwk_00530:
  {evex} vpcmpw k5{k1}, zmm17, zmmword ptr [r13+8128], 5
bwk_00531:
  {evex} vpcmpw k5{k1}, zmm17, zmmword ptr [r13+8192], 5
bwk_00532:
  {evex} vpcmpw k5{k1}, zmm17, zmmword ptr [r13+65], 5
bwk_00533:
  {evex} vpcmpw k5{k1}, zmm17, zmmword ptr [r13-65], 5
bwk_00534:
  {evex} vpcmpuw k5{k1}, xmm17, xmmword ptr [r13-2064], 5
bwk_00535:
  {evex} vpcmpuw k5{k1}, xmm17, xmmword ptr [r13-2048], 5
bwk_00536:
  {evex} vpcmpuw k5{k1}, xmm17, xmmword ptr [r13+2032], 5
bwk_00537:
  {evex} vpcmpuw k5{k1}, xmm17, xmmword ptr [r13+2048], 5
bwk_00538:
  {evex} vpcmpuw k5{k1}, xmm17, xmmword ptr [r13+17], 5
bwk_00539:
  {evex} vpcmpuw k5{k1}, xmm17, xmmword ptr [r13-17], 5
bwk_00540:
  {evex} vpcmpuw k5{k1}, ymm17, ymmword ptr [r13-4128], 5
bwk_00541:
  {evex} vpcmpuw k5{k1}, ymm17, ymmword ptr [r13-4096], 5
bwk_00542:
  {evex} vpcmpuw k5{k1}, ymm17, ymmword ptr [r13+4064], 5
bwk_00543:
  {evex} vpcmpuw k5{k1}, ymm17, ymmword ptr [r13+4096], 5
bwk_00544:
  {evex} vpcmpuw k5{k1}, ymm17, ymmword ptr [r13+33], 5
bwk_00545:
  {evex} vpcmpuw k5{k1}, ymm17, ymmword ptr [r13-33], 5
bwk_00546:
  {evex} vpcmpuw k5{k1}, zmm17, zmmword ptr [r13-8256], 5
bwk_00547:
  {evex} vpcmpuw k5{k1}, zmm17, zmmword ptr [r13-8192], 5
bwk_00548:
  {evex} vpcmpuw k5{k1}, zmm17, zmmword ptr [r13+8128], 5
bwk_00549:
  {evex} vpcmpuw k5{k1}, zmm17, zmmword ptr [r13+8192], 5
bwk_00550:
  {evex} vpcmpuw k5{k1}, zmm17, zmmword ptr [r13+65], 5
bwk_00551:
  {evex} vpcmpuw k5{k1}, zmm17, zmmword ptr [r13-65], 5
bwk_00552:
  {evex} vpcmpeqb k5{k1}, xmm17, xmmword ptr [rax]
bwk_00553:
  {evex} vpcmpeqb k5{k1}, xmm17, xmmword ptr [rip+64]
bwk_00554:
  {evex} vpcmpeqb k5{k1}, xmm17, xmmword ptr [r12*8+508]
bwk_00555:
  {evex} vpcmpeqb k5{k1}, xmm17, xmmword ptr [r13+r12*4+252]
bwk_00556:
  {evex} vpcmpeqb k5{k1}, ymm17, ymmword ptr [rax]
bwk_00557:
  {evex} vpcmpeqb k5{k1}, ymm17, ymmword ptr [rip+64]
bwk_00558:
  {evex} vpcmpeqb k5{k1}, ymm17, ymmword ptr [r12*8+508]
bwk_00559:
  {evex} vpcmpeqb k5{k1}, ymm17, ymmword ptr [r13+r12*4+252]
bwk_00560:
  {evex} vpcmpeqb k5{k1}, zmm17, zmmword ptr [rax]
bwk_00561:
  {evex} vpcmpeqb k5{k1}, zmm17, zmmword ptr [rip+64]
bwk_00562:
  {evex} vpcmpeqb k5{k1}, zmm17, zmmword ptr [r12*8+508]
bwk_00563:
  {evex} vpcmpeqb k5{k1}, zmm17, zmmword ptr [r13+r12*4+252]
bwk_00564:
  {evex} vpcmpeqw k5{k1}, xmm17, xmmword ptr [rax]
bwk_00565:
  {evex} vpcmpeqw k5{k1}, xmm17, xmmword ptr [rip+64]
bwk_00566:
  {evex} vpcmpeqw k5{k1}, xmm17, xmmword ptr [r12*8+508]
bwk_00567:
  {evex} vpcmpeqw k5{k1}, xmm17, xmmword ptr [r13+r12*4+252]
bwk_00568:
  {evex} vpcmpeqw k5{k1}, ymm17, ymmword ptr [rax]
bwk_00569:
  {evex} vpcmpeqw k5{k1}, ymm17, ymmword ptr [rip+64]
bwk_00570:
  {evex} vpcmpeqw k5{k1}, ymm17, ymmword ptr [r12*8+508]
bwk_00571:
  {evex} vpcmpeqw k5{k1}, ymm17, ymmword ptr [r13+r12*4+252]
bwk_00572:
  {evex} vpcmpeqw k5{k1}, zmm17, zmmword ptr [rax]
bwk_00573:
  {evex} vpcmpeqw k5{k1}, zmm17, zmmword ptr [rip+64]
bwk_00574:
  {evex} vpcmpeqw k5{k1}, zmm17, zmmword ptr [r12*8+508]
bwk_00575:
  {evex} vpcmpeqw k5{k1}, zmm17, zmmword ptr [r13+r12*4+252]
bwk_00576:
  {evex} vpcmpgtb k5{k1}, xmm17, xmmword ptr [rax]
bwk_00577:
  {evex} vpcmpgtb k5{k1}, xmm17, xmmword ptr [rip+64]
bwk_00578:
  {evex} vpcmpgtb k5{k1}, xmm17, xmmword ptr [r12*8+508]
bwk_00579:
  {evex} vpcmpgtb k5{k1}, xmm17, xmmword ptr [r13+r12*4+252]
bwk_00580:
  {evex} vpcmpgtb k5{k1}, ymm17, ymmword ptr [rax]
bwk_00581:
  {evex} vpcmpgtb k5{k1}, ymm17, ymmword ptr [rip+64]
bwk_00582:
  {evex} vpcmpgtb k5{k1}, ymm17, ymmword ptr [r12*8+508]
bwk_00583:
  {evex} vpcmpgtb k5{k1}, ymm17, ymmword ptr [r13+r12*4+252]
bwk_00584:
  {evex} vpcmpgtb k5{k1}, zmm17, zmmword ptr [rax]
bwk_00585:
  {evex} vpcmpgtb k5{k1}, zmm17, zmmword ptr [rip+64]
bwk_00586:
  {evex} vpcmpgtb k5{k1}, zmm17, zmmword ptr [r12*8+508]
bwk_00587:
  {evex} vpcmpgtb k5{k1}, zmm17, zmmword ptr [r13+r12*4+252]
bwk_00588:
  {evex} vpcmpgtw k5{k1}, xmm17, xmmword ptr [rax]
bwk_00589:
  {evex} vpcmpgtw k5{k1}, xmm17, xmmword ptr [rip+64]
bwk_00590:
  {evex} vpcmpgtw k5{k1}, xmm17, xmmword ptr [r12*8+508]
bwk_00591:
  {evex} vpcmpgtw k5{k1}, xmm17, xmmword ptr [r13+r12*4+252]
bwk_00592:
  {evex} vpcmpgtw k5{k1}, ymm17, ymmword ptr [rax]
bwk_00593:
  {evex} vpcmpgtw k5{k1}, ymm17, ymmword ptr [rip+64]
bwk_00594:
  {evex} vpcmpgtw k5{k1}, ymm17, ymmword ptr [r12*8+508]
bwk_00595:
  {evex} vpcmpgtw k5{k1}, ymm17, ymmword ptr [r13+r12*4+252]
bwk_00596:
  {evex} vpcmpgtw k5{k1}, zmm17, zmmword ptr [rax]
bwk_00597:
  {evex} vpcmpgtw k5{k1}, zmm17, zmmword ptr [rip+64]
bwk_00598:
  {evex} vpcmpgtw k5{k1}, zmm17, zmmword ptr [r12*8+508]
bwk_00599:
  {evex} vpcmpgtw k5{k1}, zmm17, zmmword ptr [r13+r12*4+252]
bwk_00600:
  {evex} vpcmpb k5{k1}, xmm17, xmmword ptr [rax], 5
bwk_00601:
  {evex} vpcmpb k5{k1}, xmm17, xmmword ptr [rip+64], 5
bwk_00602:
  {evex} vpcmpb k5{k1}, xmm17, xmmword ptr [r12*8+508], 5
bwk_00603:
  {evex} vpcmpb k5{k1}, xmm17, xmmword ptr [r13+r12*4+252], 5
bwk_00604:
  {evex} vpcmpb k5{k1}, ymm17, ymmword ptr [rax], 5
bwk_00605:
  {evex} vpcmpb k5{k1}, ymm17, ymmword ptr [rip+64], 5
bwk_00606:
  {evex} vpcmpb k5{k1}, ymm17, ymmword ptr [r12*8+508], 5
bwk_00607:
  {evex} vpcmpb k5{k1}, ymm17, ymmword ptr [r13+r12*4+252], 5
bwk_00608:
  {evex} vpcmpb k5{k1}, zmm17, zmmword ptr [rax], 5
bwk_00609:
  {evex} vpcmpb k5{k1}, zmm17, zmmword ptr [rip+64], 5
bwk_00610:
  {evex} vpcmpb k5{k1}, zmm17, zmmword ptr [r12*8+508], 5
bwk_00611:
  {evex} vpcmpb k5{k1}, zmm17, zmmword ptr [r13+r12*4+252], 5
bwk_00612:
  {evex} vpcmpub k5{k1}, xmm17, xmmword ptr [rax], 5
bwk_00613:
  {evex} vpcmpub k5{k1}, xmm17, xmmword ptr [rip+64], 5
bwk_00614:
  {evex} vpcmpub k5{k1}, xmm17, xmmword ptr [r12*8+508], 5
bwk_00615:
  {evex} vpcmpub k5{k1}, xmm17, xmmword ptr [r13+r12*4+252], 5
bwk_00616:
  {evex} vpcmpub k5{k1}, ymm17, ymmword ptr [rax], 5
bwk_00617:
  {evex} vpcmpub k5{k1}, ymm17, ymmword ptr [rip+64], 5
bwk_00618:
  {evex} vpcmpub k5{k1}, ymm17, ymmword ptr [r12*8+508], 5
bwk_00619:
  {evex} vpcmpub k5{k1}, ymm17, ymmword ptr [r13+r12*4+252], 5
bwk_00620:
  {evex} vpcmpub k5{k1}, zmm17, zmmword ptr [rax], 5
bwk_00621:
  {evex} vpcmpub k5{k1}, zmm17, zmmword ptr [rip+64], 5
bwk_00622:
  {evex} vpcmpub k5{k1}, zmm17, zmmword ptr [r12*8+508], 5
bwk_00623:
  {evex} vpcmpub k5{k1}, zmm17, zmmword ptr [r13+r12*4+252], 5
bwk_00624:
  {evex} vpcmpw k5{k1}, xmm17, xmmword ptr [rax], 5
bwk_00625:
  {evex} vpcmpw k5{k1}, xmm17, xmmword ptr [rip+64], 5
bwk_00626:
  {evex} vpcmpw k5{k1}, xmm17, xmmword ptr [r12*8+508], 5
bwk_00627:
  {evex} vpcmpw k5{k1}, xmm17, xmmword ptr [r13+r12*4+252], 5
bwk_00628:
  {evex} vpcmpw k5{k1}, ymm17, ymmword ptr [rax], 5
bwk_00629:
  {evex} vpcmpw k5{k1}, ymm17, ymmword ptr [rip+64], 5
bwk_00630:
  {evex} vpcmpw k5{k1}, ymm17, ymmword ptr [r12*8+508], 5
bwk_00631:
  {evex} vpcmpw k5{k1}, ymm17, ymmword ptr [r13+r12*4+252], 5
bwk_00632:
  {evex} vpcmpw k5{k1}, zmm17, zmmword ptr [rax], 5
bwk_00633:
  {evex} vpcmpw k5{k1}, zmm17, zmmword ptr [rip+64], 5
bwk_00634:
  {evex} vpcmpw k5{k1}, zmm17, zmmword ptr [r12*8+508], 5
bwk_00635:
  {evex} vpcmpw k5{k1}, zmm17, zmmword ptr [r13+r12*4+252], 5
bwk_00636:
  {evex} vpcmpuw k5{k1}, xmm17, xmmword ptr [rax], 5
bwk_00637:
  {evex} vpcmpuw k5{k1}, xmm17, xmmword ptr [rip+64], 5
bwk_00638:
  {evex} vpcmpuw k5{k1}, xmm17, xmmword ptr [r12*8+508], 5
bwk_00639:
  {evex} vpcmpuw k5{k1}, xmm17, xmmword ptr [r13+r12*4+252], 5
bwk_00640:
  {evex} vpcmpuw k5{k1}, ymm17, ymmword ptr [rax], 5
bwk_00641:
  {evex} vpcmpuw k5{k1}, ymm17, ymmword ptr [rip+64], 5
bwk_00642:
  {evex} vpcmpuw k5{k1}, ymm17, ymmword ptr [r12*8+508], 5
bwk_00643:
  {evex} vpcmpuw k5{k1}, ymm17, ymmword ptr [r13+r12*4+252], 5
bwk_00644:
  {evex} vpcmpuw k5{k1}, zmm17, zmmword ptr [rax], 5
bwk_00645:
  {evex} vpcmpuw k5{k1}, zmm17, zmmword ptr [rip+64], 5
bwk_00646:
  {evex} vpcmpuw k5{k1}, zmm17, zmmword ptr [r12*8+508], 5
bwk_00647:
  {evex} vpcmpuw k5{k1}, zmm17, zmmword ptr [r13+r12*4+252], 5
bwk_00648:
  {evex} vpcmpb k5{k1}, xmm17, xmm31, 0
bwk_00649:
  {evex} vpcmpb k5{k1}, xmm17, xmm31, 1
bwk_00650:
  {evex} vpcmpb k5{k1}, xmm17, xmm31, 2
bwk_00651:
  {evex} vpcmpb k5{k1}, xmm17, xmm31, 5
bwk_00652:
  {evex} vpcmpb k5{k1}, xmm17, xmm31, 7
bwk_00653:
  {evex} vpcmpb k5{k1}, xmm17, xmm31, 8
bwk_00654:
  {evex} vpcmpb k5{k1}, xmm17, xmm31, 31
bwk_00655:
  {evex} vpcmpb k5{k1}, xmm17, xmm31, 127
bwk_00656:
  {evex} vpcmpb k5{k1}, xmm17, xmm31, 128
bwk_00657:
  {evex} vpcmpb k5{k1}, xmm17, xmm31, 255
bwk_00658:
  {evex} vpcmpb k5{k1}, ymm17, ymm31, 0
bwk_00659:
  {evex} vpcmpb k5{k1}, ymm17, ymm31, 1
bwk_00660:
  {evex} vpcmpb k5{k1}, ymm17, ymm31, 2
bwk_00661:
  {evex} vpcmpb k5{k1}, ymm17, ymm31, 5
bwk_00662:
  {evex} vpcmpb k5{k1}, ymm17, ymm31, 7
bwk_00663:
  {evex} vpcmpb k5{k1}, ymm17, ymm31, 8
bwk_00664:
  {evex} vpcmpb k5{k1}, ymm17, ymm31, 31
bwk_00665:
  {evex} vpcmpb k5{k1}, ymm17, ymm31, 127
bwk_00666:
  {evex} vpcmpb k5{k1}, ymm17, ymm31, 128
bwk_00667:
  {evex} vpcmpb k5{k1}, ymm17, ymm31, 255
bwk_00668:
  {evex} vpcmpb k5{k1}, zmm17, zmm31, 0
bwk_00669:
  {evex} vpcmpb k5{k1}, zmm17, zmm31, 1
bwk_00670:
  {evex} vpcmpb k5{k1}, zmm17, zmm31, 2
bwk_00671:
  {evex} vpcmpb k5{k1}, zmm17, zmm31, 5
bwk_00672:
  {evex} vpcmpb k5{k1}, zmm17, zmm31, 7
bwk_00673:
  {evex} vpcmpb k5{k1}, zmm17, zmm31, 8
bwk_00674:
  {evex} vpcmpb k5{k1}, zmm17, zmm31, 31
bwk_00675:
  {evex} vpcmpb k5{k1}, zmm17, zmm31, 127
bwk_00676:
  {evex} vpcmpb k5{k1}, zmm17, zmm31, 128
bwk_00677:
  {evex} vpcmpb k5{k1}, zmm17, zmm31, 255
bwk_00678:
  {evex} vpcmpub k5{k1}, xmm17, xmm31, 0
bwk_00679:
  {evex} vpcmpub k5{k1}, xmm17, xmm31, 1
bwk_00680:
  {evex} vpcmpub k5{k1}, xmm17, xmm31, 2
bwk_00681:
  {evex} vpcmpub k5{k1}, xmm17, xmm31, 5
bwk_00682:
  {evex} vpcmpub k5{k1}, xmm17, xmm31, 7
bwk_00683:
  {evex} vpcmpub k5{k1}, xmm17, xmm31, 8
bwk_00684:
  {evex} vpcmpub k5{k1}, xmm17, xmm31, 31
bwk_00685:
  {evex} vpcmpub k5{k1}, xmm17, xmm31, 127
bwk_00686:
  {evex} vpcmpub k5{k1}, xmm17, xmm31, 128
bwk_00687:
  {evex} vpcmpub k5{k1}, xmm17, xmm31, 255
bwk_00688:
  {evex} vpcmpub k5{k1}, ymm17, ymm31, 0
bwk_00689:
  {evex} vpcmpub k5{k1}, ymm17, ymm31, 1
bwk_00690:
  {evex} vpcmpub k5{k1}, ymm17, ymm31, 2
bwk_00691:
  {evex} vpcmpub k5{k1}, ymm17, ymm31, 5
bwk_00692:
  {evex} vpcmpub k5{k1}, ymm17, ymm31, 7
bwk_00693:
  {evex} vpcmpub k5{k1}, ymm17, ymm31, 8
bwk_00694:
  {evex} vpcmpub k5{k1}, ymm17, ymm31, 31
bwk_00695:
  {evex} vpcmpub k5{k1}, ymm17, ymm31, 127
bwk_00696:
  {evex} vpcmpub k5{k1}, ymm17, ymm31, 128
bwk_00697:
  {evex} vpcmpub k5{k1}, ymm17, ymm31, 255
bwk_00698:
  {evex} vpcmpub k5{k1}, zmm17, zmm31, 0
bwk_00699:
  {evex} vpcmpub k5{k1}, zmm17, zmm31, 1
bwk_00700:
  {evex} vpcmpub k5{k1}, zmm17, zmm31, 2
bwk_00701:
  {evex} vpcmpub k5{k1}, zmm17, zmm31, 5
bwk_00702:
  {evex} vpcmpub k5{k1}, zmm17, zmm31, 7
bwk_00703:
  {evex} vpcmpub k5{k1}, zmm17, zmm31, 8
bwk_00704:
  {evex} vpcmpub k5{k1}, zmm17, zmm31, 31
bwk_00705:
  {evex} vpcmpub k5{k1}, zmm17, zmm31, 127
bwk_00706:
  {evex} vpcmpub k5{k1}, zmm17, zmm31, 128
bwk_00707:
  {evex} vpcmpub k5{k1}, zmm17, zmm31, 255
bwk_00708:
  {evex} vpcmpw k5{k1}, xmm17, xmm31, 0
bwk_00709:
  {evex} vpcmpw k5{k1}, xmm17, xmm31, 1
bwk_00710:
  {evex} vpcmpw k5{k1}, xmm17, xmm31, 2
bwk_00711:
  {evex} vpcmpw k5{k1}, xmm17, xmm31, 5
bwk_00712:
  {evex} vpcmpw k5{k1}, xmm17, xmm31, 7
bwk_00713:
  {evex} vpcmpw k5{k1}, xmm17, xmm31, 8
bwk_00714:
  {evex} vpcmpw k5{k1}, xmm17, xmm31, 31
bwk_00715:
  {evex} vpcmpw k5{k1}, xmm17, xmm31, 127
bwk_00716:
  {evex} vpcmpw k5{k1}, xmm17, xmm31, 128
bwk_00717:
  {evex} vpcmpw k5{k1}, xmm17, xmm31, 255
bwk_00718:
  {evex} vpcmpw k5{k1}, ymm17, ymm31, 0
bwk_00719:
  {evex} vpcmpw k5{k1}, ymm17, ymm31, 1
bwk_00720:
  {evex} vpcmpw k5{k1}, ymm17, ymm31, 2
bwk_00721:
  {evex} vpcmpw k5{k1}, ymm17, ymm31, 5
bwk_00722:
  {evex} vpcmpw k5{k1}, ymm17, ymm31, 7
bwk_00723:
  {evex} vpcmpw k5{k1}, ymm17, ymm31, 8
bwk_00724:
  {evex} vpcmpw k5{k1}, ymm17, ymm31, 31
bwk_00725:
  {evex} vpcmpw k5{k1}, ymm17, ymm31, 127
bwk_00726:
  {evex} vpcmpw k5{k1}, ymm17, ymm31, 128
bwk_00727:
  {evex} vpcmpw k5{k1}, ymm17, ymm31, 255
bwk_00728:
  {evex} vpcmpw k5{k1}, zmm17, zmm31, 0
bwk_00729:
  {evex} vpcmpw k5{k1}, zmm17, zmm31, 1
bwk_00730:
  {evex} vpcmpw k5{k1}, zmm17, zmm31, 2
bwk_00731:
  {evex} vpcmpw k5{k1}, zmm17, zmm31, 5
bwk_00732:
  {evex} vpcmpw k5{k1}, zmm17, zmm31, 7
bwk_00733:
  {evex} vpcmpw k5{k1}, zmm17, zmm31, 8
bwk_00734:
  {evex} vpcmpw k5{k1}, zmm17, zmm31, 31
bwk_00735:
  {evex} vpcmpw k5{k1}, zmm17, zmm31, 127
bwk_00736:
  {evex} vpcmpw k5{k1}, zmm17, zmm31, 128
bwk_00737:
  {evex} vpcmpw k5{k1}, zmm17, zmm31, 255
bwk_00738:
  {evex} vpcmpuw k5{k1}, xmm17, xmm31, 0
bwk_00739:
  {evex} vpcmpuw k5{k1}, xmm17, xmm31, 1
bwk_00740:
  {evex} vpcmpuw k5{k1}, xmm17, xmm31, 2
bwk_00741:
  {evex} vpcmpuw k5{k1}, xmm17, xmm31, 5
bwk_00742:
  {evex} vpcmpuw k5{k1}, xmm17, xmm31, 7
bwk_00743:
  {evex} vpcmpuw k5{k1}, xmm17, xmm31, 8
bwk_00744:
  {evex} vpcmpuw k5{k1}, xmm17, xmm31, 31
bwk_00745:
  {evex} vpcmpuw k5{k1}, xmm17, xmm31, 127
bwk_00746:
  {evex} vpcmpuw k5{k1}, xmm17, xmm31, 128
bwk_00747:
  {evex} vpcmpuw k5{k1}, xmm17, xmm31, 255
bwk_00748:
  {evex} vpcmpuw k5{k1}, ymm17, ymm31, 0
bwk_00749:
  {evex} vpcmpuw k5{k1}, ymm17, ymm31, 1
bwk_00750:
  {evex} vpcmpuw k5{k1}, ymm17, ymm31, 2
bwk_00751:
  {evex} vpcmpuw k5{k1}, ymm17, ymm31, 5
bwk_00752:
  {evex} vpcmpuw k5{k1}, ymm17, ymm31, 7
bwk_00753:
  {evex} vpcmpuw k5{k1}, ymm17, ymm31, 8
bwk_00754:
  {evex} vpcmpuw k5{k1}, ymm17, ymm31, 31
bwk_00755:
  {evex} vpcmpuw k5{k1}, ymm17, ymm31, 127
bwk_00756:
  {evex} vpcmpuw k5{k1}, ymm17, ymm31, 128
bwk_00757:
  {evex} vpcmpuw k5{k1}, ymm17, ymm31, 255
bwk_00758:
  {evex} vpcmpuw k5{k1}, zmm17, zmm31, 0
bwk_00759:
  {evex} vpcmpuw k5{k1}, zmm17, zmm31, 1
bwk_00760:
  {evex} vpcmpuw k5{k1}, zmm17, zmm31, 2
bwk_00761:
  {evex} vpcmpuw k5{k1}, zmm17, zmm31, 5
bwk_00762:
  {evex} vpcmpuw k5{k1}, zmm17, zmm31, 7
bwk_00763:
  {evex} vpcmpuw k5{k1}, zmm17, zmm31, 8
bwk_00764:
  {evex} vpcmpuw k5{k1}, zmm17, zmm31, 31
bwk_00765:
  {evex} vpcmpuw k5{k1}, zmm17, zmm31, 127
bwk_00766:
  {evex} vpcmpuw k5{k1}, zmm17, zmm31, 128
bwk_00767:
  {evex} vpcmpuw k5{k1}, zmm17, zmm31, 255
bwk_00768:
  {evex} vpcmpeqb k5{k1}, xmm0, xmm0
bwk_00769:
  {evex} vpcmpeqb k5{k1}, xmm17, xmm17
bwk_00770:
  {evex} vpcmpeqb k5{k1}, xmm31, xmm31
bwk_00771:
  {evex} vpcmpeqb k5{k1}, ymm0, ymm0
bwk_00772:
  {evex} vpcmpeqb k5{k1}, ymm17, ymm17
bwk_00773:
  {evex} vpcmpeqb k5{k1}, ymm31, ymm31
bwk_00774:
  {evex} vpcmpeqb k5{k1}, zmm0, zmm0
bwk_00775:
  {evex} vpcmpeqb k5{k1}, zmm17, zmm17
bwk_00776:
  {evex} vpcmpeqb k5{k1}, zmm31, zmm31
bwk_00777:
  {evex} vpcmpeqw k5{k1}, xmm0, xmm0
bwk_00778:
  {evex} vpcmpeqw k5{k1}, xmm17, xmm17
bwk_00779:
  {evex} vpcmpeqw k5{k1}, xmm31, xmm31
bwk_00780:
  {evex} vpcmpeqw k5{k1}, ymm0, ymm0
bwk_00781:
  {evex} vpcmpeqw k5{k1}, ymm17, ymm17
bwk_00782:
  {evex} vpcmpeqw k5{k1}, ymm31, ymm31
bwk_00783:
  {evex} vpcmpeqw k5{k1}, zmm0, zmm0
bwk_00784:
  {evex} vpcmpeqw k5{k1}, zmm17, zmm17
bwk_00785:
  {evex} vpcmpeqw k5{k1}, zmm31, zmm31
bwk_00786:
  {evex} vpcmpgtb k5{k1}, xmm0, xmm0
bwk_00787:
  {evex} vpcmpgtb k5{k1}, xmm17, xmm17
bwk_00788:
  {evex} vpcmpgtb k5{k1}, xmm31, xmm31
bwk_00789:
  {evex} vpcmpgtb k5{k1}, ymm0, ymm0
bwk_00790:
  {evex} vpcmpgtb k5{k1}, ymm17, ymm17
bwk_00791:
  {evex} vpcmpgtb k5{k1}, ymm31, ymm31
bwk_00792:
  {evex} vpcmpgtb k5{k1}, zmm0, zmm0
bwk_00793:
  {evex} vpcmpgtb k5{k1}, zmm17, zmm17
bwk_00794:
  {evex} vpcmpgtb k5{k1}, zmm31, zmm31
bwk_00795:
  {evex} vpcmpgtw k5{k1}, xmm0, xmm0
bwk_00796:
  {evex} vpcmpgtw k5{k1}, xmm17, xmm17
bwk_00797:
  {evex} vpcmpgtw k5{k1}, xmm31, xmm31
bwk_00798:
  {evex} vpcmpgtw k5{k1}, ymm0, ymm0
bwk_00799:
  {evex} vpcmpgtw k5{k1}, ymm17, ymm17
bwk_00800:
  {evex} vpcmpgtw k5{k1}, ymm31, ymm31
bwk_00801:
  {evex} vpcmpgtw k5{k1}, zmm0, zmm0
bwk_00802:
  {evex} vpcmpgtw k5{k1}, zmm17, zmm17
bwk_00803:
  {evex} vpcmpgtw k5{k1}, zmm31, zmm31
bwk_00804:
  {evex} vpcmpb k5{k1}, xmm0, xmm0, 5
bwk_00805:
  {evex} vpcmpb k5{k1}, xmm17, xmm17, 5
bwk_00806:
  {evex} vpcmpb k5{k1}, xmm31, xmm31, 5
bwk_00807:
  {evex} vpcmpb k5{k1}, ymm0, ymm0, 5
bwk_00808:
  {evex} vpcmpb k5{k1}, ymm17, ymm17, 5
bwk_00809:
  {evex} vpcmpb k5{k1}, ymm31, ymm31, 5
bwk_00810:
  {evex} vpcmpb k5{k1}, zmm0, zmm0, 5
bwk_00811:
  {evex} vpcmpb k5{k1}, zmm17, zmm17, 5
bwk_00812:
  {evex} vpcmpb k5{k1}, zmm31, zmm31, 5
bwk_00813:
  {evex} vpcmpub k5{k1}, xmm0, xmm0, 5
bwk_00814:
  {evex} vpcmpub k5{k1}, xmm17, xmm17, 5
bwk_00815:
  {evex} vpcmpub k5{k1}, xmm31, xmm31, 5
bwk_00816:
  {evex} vpcmpub k5{k1}, ymm0, ymm0, 5
bwk_00817:
  {evex} vpcmpub k5{k1}, ymm17, ymm17, 5
bwk_00818:
  {evex} vpcmpub k5{k1}, ymm31, ymm31, 5
bwk_00819:
  {evex} vpcmpub k5{k1}, zmm0, zmm0, 5
bwk_00820:
  {evex} vpcmpub k5{k1}, zmm17, zmm17, 5
bwk_00821:
  {evex} vpcmpub k5{k1}, zmm31, zmm31, 5
bwk_00822:
  {evex} vpcmpw k5{k1}, xmm0, xmm0, 5
bwk_00823:
  {evex} vpcmpw k5{k1}, xmm17, xmm17, 5
bwk_00824:
  {evex} vpcmpw k5{k1}, xmm31, xmm31, 5
bwk_00825:
  {evex} vpcmpw k5{k1}, ymm0, ymm0, 5
bwk_00826:
  {evex} vpcmpw k5{k1}, ymm17, ymm17, 5
bwk_00827:
  {evex} vpcmpw k5{k1}, ymm31, ymm31, 5
bwk_00828:
  {evex} vpcmpw k5{k1}, zmm0, zmm0, 5
bwk_00829:
  {evex} vpcmpw k5{k1}, zmm17, zmm17, 5
bwk_00830:
  {evex} vpcmpw k5{k1}, zmm31, zmm31, 5
bwk_00831:
  {evex} vpcmpuw k5{k1}, xmm0, xmm0, 5
bwk_00832:
  {evex} vpcmpuw k5{k1}, xmm17, xmm17, 5
bwk_00833:
  {evex} vpcmpuw k5{k1}, xmm31, xmm31, 5
bwk_00834:
  {evex} vpcmpuw k5{k1}, ymm0, ymm0, 5
bwk_00835:
  {evex} vpcmpuw k5{k1}, ymm17, ymm17, 5
bwk_00836:
  {evex} vpcmpuw k5{k1}, ymm31, ymm31, 5
bwk_00837:
  {evex} vpcmpuw k5{k1}, zmm0, zmm0, 5
bwk_00838:
  {evex} vpcmpuw k5{k1}, zmm17, zmm17, 5
bwk_00839:
  {evex} vpcmpuw k5{k1}, zmm31, zmm31, 5
