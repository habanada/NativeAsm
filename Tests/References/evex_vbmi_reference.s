.intel_syntax noprefix
.text
vbmi_00000:
  {evex} vpermb xmm17, xmm23, xmm31
vbmi_00001:
  {evex} vpermb xmm17, xmm23, xmmword ptr [r13+r12*4+64]
vbmi_00002:
  {evex} vpermb ymm17, ymm23, ymm31
vbmi_00003:
  {evex} vpermb ymm17, ymm23, ymmword ptr [r13+r12*4+64]
vbmi_00004:
  {evex} vpermb zmm17, zmm23, zmm31
vbmi_00005:
  {evex} vpermb zmm17, zmm23, zmmword ptr [r13+r12*4+64]
vbmi_00006:
  {evex} vpermi2b xmm17, xmm23, xmm31
vbmi_00007:
  {evex} vpermi2b xmm17, xmm23, xmmword ptr [r13+r12*4+64]
vbmi_00008:
  {evex} vpermi2b ymm17, ymm23, ymm31
vbmi_00009:
  {evex} vpermi2b ymm17, ymm23, ymmword ptr [r13+r12*4+64]
vbmi_00010:
  {evex} vpermi2b zmm17, zmm23, zmm31
vbmi_00011:
  {evex} vpermi2b zmm17, zmm23, zmmword ptr [r13+r12*4+64]
vbmi_00012:
  {evex} vpermt2b xmm17, xmm23, xmm31
vbmi_00013:
  {evex} vpermt2b xmm17, xmm23, xmmword ptr [r13+r12*4+64]
vbmi_00014:
  {evex} vpermt2b ymm17, ymm23, ymm31
vbmi_00015:
  {evex} vpermt2b ymm17, ymm23, ymmword ptr [r13+r12*4+64]
vbmi_00016:
  {evex} vpermt2b zmm17, zmm23, zmm31
vbmi_00017:
  {evex} vpermt2b zmm17, zmm23, zmmword ptr [r13+r12*4+64]
vbmi_00018:
  {evex} vpcompressb xmm17, xmm23
vbmi_00019:
  {evex} vpcompressb xmmword ptr [r13+r12*4+64], xmm23
vbmi_00020:
  {evex} vpcompressb ymm17, ymm23
vbmi_00021:
  {evex} vpcompressb ymmword ptr [r13+r12*4+64], ymm23
vbmi_00022:
  {evex} vpcompressb zmm17, zmm23
vbmi_00023:
  {evex} vpcompressb zmmword ptr [r13+r12*4+64], zmm23
vbmi_00024:
  {evex} vpcompressw xmm17, xmm23
vbmi_00025:
  {evex} vpcompressw xmmword ptr [r13+r12*4+64], xmm23
vbmi_00026:
  {evex} vpcompressw ymm17, ymm23
vbmi_00027:
  {evex} vpcompressw ymmword ptr [r13+r12*4+64], ymm23
vbmi_00028:
  {evex} vpcompressw zmm17, zmm23
vbmi_00029:
  {evex} vpcompressw zmmword ptr [r13+r12*4+64], zmm23
vbmi_00030:
  {evex} vpexpandb xmm17, xmm23
vbmi_00031:
  {evex} vpexpandb xmm17, xmmword ptr [r13+r12*4+64]
vbmi_00032:
  {evex} vpexpandb ymm17, ymm23
vbmi_00033:
  {evex} vpexpandb ymm17, ymmword ptr [r13+r12*4+64]
vbmi_00034:
  {evex} vpexpandb zmm17, zmm23
vbmi_00035:
  {evex} vpexpandb zmm17, zmmword ptr [r13+r12*4+64]
vbmi_00036:
  {evex} vpexpandw xmm17, xmm23
vbmi_00037:
  {evex} vpexpandw xmm17, xmmword ptr [r13+r12*4+64]
vbmi_00038:
  {evex} vpexpandw ymm17, ymm23
vbmi_00039:
  {evex} vpexpandw ymm17, ymmword ptr [r13+r12*4+64]
vbmi_00040:
  {evex} vpexpandw zmm17, zmm23
vbmi_00041:
  {evex} vpexpandw zmm17, zmmword ptr [r13+r12*4+64]
vbmi_00042:
  {evex} vpermb xmm0{k3}, xmm1, xmm2
vbmi_00043:
  {evex} vpermb xmm7{k3}, xmm8, xmm15
vbmi_00044:
  {evex} vpermb xmm16{k3}, xmm31, xmm17
vbmi_00045:
  {evex} vpermb xmm31{k3}, xmm17, xmm16
vbmi_00046:
  {evex} vpermb xmm0{k3}, xmm1, xmmword ptr [r13+r12*4+64]
vbmi_00047:
  {evex} vpermb xmm7{k3}, xmm8, xmmword ptr [r13+r12*4+64]
vbmi_00048:
  {evex} vpermb xmm16{k3}, xmm31, xmmword ptr [r13+r12*4+64]
vbmi_00049:
  {evex} vpermb xmm31{k3}, xmm17, xmmword ptr [r13+r12*4+64]
vbmi_00050:
  {evex} vpermb ymm0{k3}, ymm1, ymm2
vbmi_00051:
  {evex} vpermb ymm7{k3}, ymm8, ymm15
vbmi_00052:
  {evex} vpermb ymm16{k3}, ymm31, ymm17
vbmi_00053:
  {evex} vpermb ymm31{k3}, ymm17, ymm16
vbmi_00054:
  {evex} vpermb ymm0{k3}, ymm1, ymmword ptr [r13+r12*4+64]
vbmi_00055:
  {evex} vpermb ymm7{k3}, ymm8, ymmword ptr [r13+r12*4+64]
vbmi_00056:
  {evex} vpermb ymm16{k3}, ymm31, ymmword ptr [r13+r12*4+64]
vbmi_00057:
  {evex} vpermb ymm31{k3}, ymm17, ymmword ptr [r13+r12*4+64]
vbmi_00058:
  {evex} vpermb zmm0{k3}, zmm1, zmm2
vbmi_00059:
  {evex} vpermb zmm7{k3}, zmm8, zmm15
vbmi_00060:
  {evex} vpermb zmm16{k3}, zmm31, zmm17
vbmi_00061:
  {evex} vpermb zmm31{k3}, zmm17, zmm16
vbmi_00062:
  {evex} vpermb zmm0{k3}, zmm1, zmmword ptr [r13+r12*4+64]
vbmi_00063:
  {evex} vpermb zmm7{k3}, zmm8, zmmword ptr [r13+r12*4+64]
vbmi_00064:
  {evex} vpermb zmm16{k3}, zmm31, zmmword ptr [r13+r12*4+64]
vbmi_00065:
  {evex} vpermb zmm31{k3}, zmm17, zmmword ptr [r13+r12*4+64]
vbmi_00066:
  {evex} vpermi2b xmm0{k3}, xmm1, xmm2
vbmi_00067:
  {evex} vpermi2b xmm7{k3}, xmm8, xmm15
vbmi_00068:
  {evex} vpermi2b xmm16{k3}, xmm31, xmm17
vbmi_00069:
  {evex} vpermi2b xmm31{k3}, xmm17, xmm16
vbmi_00070:
  {evex} vpermi2b xmm0{k3}, xmm1, xmmword ptr [r13+r12*4+64]
vbmi_00071:
  {evex} vpermi2b xmm7{k3}, xmm8, xmmword ptr [r13+r12*4+64]
vbmi_00072:
  {evex} vpermi2b xmm16{k3}, xmm31, xmmword ptr [r13+r12*4+64]
vbmi_00073:
  {evex} vpermi2b xmm31{k3}, xmm17, xmmword ptr [r13+r12*4+64]
vbmi_00074:
  {evex} vpermi2b ymm0{k3}, ymm1, ymm2
vbmi_00075:
  {evex} vpermi2b ymm7{k3}, ymm8, ymm15
vbmi_00076:
  {evex} vpermi2b ymm16{k3}, ymm31, ymm17
vbmi_00077:
  {evex} vpermi2b ymm31{k3}, ymm17, ymm16
vbmi_00078:
  {evex} vpermi2b ymm0{k3}, ymm1, ymmword ptr [r13+r12*4+64]
vbmi_00079:
  {evex} vpermi2b ymm7{k3}, ymm8, ymmword ptr [r13+r12*4+64]
vbmi_00080:
  {evex} vpermi2b ymm16{k3}, ymm31, ymmword ptr [r13+r12*4+64]
vbmi_00081:
  {evex} vpermi2b ymm31{k3}, ymm17, ymmword ptr [r13+r12*4+64]
vbmi_00082:
  {evex} vpermi2b zmm0{k3}, zmm1, zmm2
vbmi_00083:
  {evex} vpermi2b zmm7{k3}, zmm8, zmm15
vbmi_00084:
  {evex} vpermi2b zmm16{k3}, zmm31, zmm17
vbmi_00085:
  {evex} vpermi2b zmm31{k3}, zmm17, zmm16
vbmi_00086:
  {evex} vpermi2b zmm0{k3}, zmm1, zmmword ptr [r13+r12*4+64]
vbmi_00087:
  {evex} vpermi2b zmm7{k3}, zmm8, zmmword ptr [r13+r12*4+64]
vbmi_00088:
  {evex} vpermi2b zmm16{k3}, zmm31, zmmword ptr [r13+r12*4+64]
vbmi_00089:
  {evex} vpermi2b zmm31{k3}, zmm17, zmmword ptr [r13+r12*4+64]
vbmi_00090:
  {evex} vpermt2b xmm0{k3}, xmm1, xmm2
vbmi_00091:
  {evex} vpermt2b xmm7{k3}, xmm8, xmm15
vbmi_00092:
  {evex} vpermt2b xmm16{k3}, xmm31, xmm17
vbmi_00093:
  {evex} vpermt2b xmm31{k3}, xmm17, xmm16
vbmi_00094:
  {evex} vpermt2b xmm0{k3}, xmm1, xmmword ptr [r13+r12*4+64]
vbmi_00095:
  {evex} vpermt2b xmm7{k3}, xmm8, xmmword ptr [r13+r12*4+64]
vbmi_00096:
  {evex} vpermt2b xmm16{k3}, xmm31, xmmword ptr [r13+r12*4+64]
vbmi_00097:
  {evex} vpermt2b xmm31{k3}, xmm17, xmmword ptr [r13+r12*4+64]
vbmi_00098:
  {evex} vpermt2b ymm0{k3}, ymm1, ymm2
vbmi_00099:
  {evex} vpermt2b ymm7{k3}, ymm8, ymm15
vbmi_00100:
  {evex} vpermt2b ymm16{k3}, ymm31, ymm17
vbmi_00101:
  {evex} vpermt2b ymm31{k3}, ymm17, ymm16
vbmi_00102:
  {evex} vpermt2b ymm0{k3}, ymm1, ymmword ptr [r13+r12*4+64]
vbmi_00103:
  {evex} vpermt2b ymm7{k3}, ymm8, ymmword ptr [r13+r12*4+64]
vbmi_00104:
  {evex} vpermt2b ymm16{k3}, ymm31, ymmword ptr [r13+r12*4+64]
vbmi_00105:
  {evex} vpermt2b ymm31{k3}, ymm17, ymmword ptr [r13+r12*4+64]
vbmi_00106:
  {evex} vpermt2b zmm0{k3}, zmm1, zmm2
vbmi_00107:
  {evex} vpermt2b zmm7{k3}, zmm8, zmm15
vbmi_00108:
  {evex} vpermt2b zmm16{k3}, zmm31, zmm17
vbmi_00109:
  {evex} vpermt2b zmm31{k3}, zmm17, zmm16
vbmi_00110:
  {evex} vpermt2b zmm0{k3}, zmm1, zmmword ptr [r13+r12*4+64]
vbmi_00111:
  {evex} vpermt2b zmm7{k3}, zmm8, zmmword ptr [r13+r12*4+64]
vbmi_00112:
  {evex} vpermt2b zmm16{k3}, zmm31, zmmword ptr [r13+r12*4+64]
vbmi_00113:
  {evex} vpermt2b zmm31{k3}, zmm17, zmmword ptr [r13+r12*4+64]
vbmi_00114:
  {evex} vpcompressb xmm0{k3}, xmm1
vbmi_00115:
  {evex} vpcompressb xmm7{k3}, xmm8
vbmi_00116:
  {evex} vpcompressb xmm16{k3}, xmm31
vbmi_00117:
  {evex} vpcompressb xmm31{k3}, xmm17
vbmi_00118:
  {evex} vpcompressb xmmword ptr [r13+r12*4+64]{k3}, xmm1
vbmi_00119:
  {evex} vpcompressb xmmword ptr [r13+r12*4+64]{k3}, xmm8
vbmi_00120:
  {evex} vpcompressb xmmword ptr [r13+r12*4+64]{k3}, xmm31
vbmi_00121:
  {evex} vpcompressb xmmword ptr [r13+r12*4+64]{k3}, xmm17
vbmi_00122:
  {evex} vpcompressb ymm0{k3}, ymm1
vbmi_00123:
  {evex} vpcompressb ymm7{k3}, ymm8
vbmi_00124:
  {evex} vpcompressb ymm16{k3}, ymm31
vbmi_00125:
  {evex} vpcompressb ymm31{k3}, ymm17
vbmi_00126:
  {evex} vpcompressb ymmword ptr [r13+r12*4+64]{k3}, ymm1
vbmi_00127:
  {evex} vpcompressb ymmword ptr [r13+r12*4+64]{k3}, ymm8
vbmi_00128:
  {evex} vpcompressb ymmword ptr [r13+r12*4+64]{k3}, ymm31
vbmi_00129:
  {evex} vpcompressb ymmword ptr [r13+r12*4+64]{k3}, ymm17
vbmi_00130:
  {evex} vpcompressb zmm0{k3}, zmm1
vbmi_00131:
  {evex} vpcompressb zmm7{k3}, zmm8
vbmi_00132:
  {evex} vpcompressb zmm16{k3}, zmm31
vbmi_00133:
  {evex} vpcompressb zmm31{k3}, zmm17
vbmi_00134:
  {evex} vpcompressb zmmword ptr [r13+r12*4+64]{k3}, zmm1
vbmi_00135:
  {evex} vpcompressb zmmword ptr [r13+r12*4+64]{k3}, zmm8
vbmi_00136:
  {evex} vpcompressb zmmword ptr [r13+r12*4+64]{k3}, zmm31
vbmi_00137:
  {evex} vpcompressb zmmword ptr [r13+r12*4+64]{k3}, zmm17
vbmi_00138:
  {evex} vpcompressw xmm0{k3}, xmm1
vbmi_00139:
  {evex} vpcompressw xmm7{k3}, xmm8
vbmi_00140:
  {evex} vpcompressw xmm16{k3}, xmm31
vbmi_00141:
  {evex} vpcompressw xmm31{k3}, xmm17
vbmi_00142:
  {evex} vpcompressw xmmword ptr [r13+r12*4+64]{k3}, xmm1
vbmi_00143:
  {evex} vpcompressw xmmword ptr [r13+r12*4+64]{k3}, xmm8
vbmi_00144:
  {evex} vpcompressw xmmword ptr [r13+r12*4+64]{k3}, xmm31
vbmi_00145:
  {evex} vpcompressw xmmword ptr [r13+r12*4+64]{k3}, xmm17
vbmi_00146:
  {evex} vpcompressw ymm0{k3}, ymm1
vbmi_00147:
  {evex} vpcompressw ymm7{k3}, ymm8
vbmi_00148:
  {evex} vpcompressw ymm16{k3}, ymm31
vbmi_00149:
  {evex} vpcompressw ymm31{k3}, ymm17
vbmi_00150:
  {evex} vpcompressw ymmword ptr [r13+r12*4+64]{k3}, ymm1
vbmi_00151:
  {evex} vpcompressw ymmword ptr [r13+r12*4+64]{k3}, ymm8
vbmi_00152:
  {evex} vpcompressw ymmword ptr [r13+r12*4+64]{k3}, ymm31
vbmi_00153:
  {evex} vpcompressw ymmword ptr [r13+r12*4+64]{k3}, ymm17
vbmi_00154:
  {evex} vpcompressw zmm0{k3}, zmm1
vbmi_00155:
  {evex} vpcompressw zmm7{k3}, zmm8
vbmi_00156:
  {evex} vpcompressw zmm16{k3}, zmm31
vbmi_00157:
  {evex} vpcompressw zmm31{k3}, zmm17
vbmi_00158:
  {evex} vpcompressw zmmword ptr [r13+r12*4+64]{k3}, zmm1
vbmi_00159:
  {evex} vpcompressw zmmword ptr [r13+r12*4+64]{k3}, zmm8
vbmi_00160:
  {evex} vpcompressw zmmword ptr [r13+r12*4+64]{k3}, zmm31
vbmi_00161:
  {evex} vpcompressw zmmword ptr [r13+r12*4+64]{k3}, zmm17
vbmi_00162:
  {evex} vpexpandb xmm0{k3}, xmm1
vbmi_00163:
  {evex} vpexpandb xmm7{k3}, xmm8
vbmi_00164:
  {evex} vpexpandb xmm16{k3}, xmm31
vbmi_00165:
  {evex} vpexpandb xmm31{k3}, xmm17
vbmi_00166:
  {evex} vpexpandb xmm0{k3}, xmmword ptr [r13+r12*4+64]
vbmi_00167:
  {evex} vpexpandb xmm7{k3}, xmmword ptr [r13+r12*4+64]
vbmi_00168:
  {evex} vpexpandb xmm16{k3}, xmmword ptr [r13+r12*4+64]
vbmi_00169:
  {evex} vpexpandb xmm31{k3}, xmmword ptr [r13+r12*4+64]
vbmi_00170:
  {evex} vpexpandb ymm0{k3}, ymm1
vbmi_00171:
  {evex} vpexpandb ymm7{k3}, ymm8
vbmi_00172:
  {evex} vpexpandb ymm16{k3}, ymm31
vbmi_00173:
  {evex} vpexpandb ymm31{k3}, ymm17
vbmi_00174:
  {evex} vpexpandb ymm0{k3}, ymmword ptr [r13+r12*4+64]
vbmi_00175:
  {evex} vpexpandb ymm7{k3}, ymmword ptr [r13+r12*4+64]
vbmi_00176:
  {evex} vpexpandb ymm16{k3}, ymmword ptr [r13+r12*4+64]
vbmi_00177:
  {evex} vpexpandb ymm31{k3}, ymmword ptr [r13+r12*4+64]
vbmi_00178:
  {evex} vpexpandb zmm0{k3}, zmm1
vbmi_00179:
  {evex} vpexpandb zmm7{k3}, zmm8
vbmi_00180:
  {evex} vpexpandb zmm16{k3}, zmm31
vbmi_00181:
  {evex} vpexpandb zmm31{k3}, zmm17
vbmi_00182:
  {evex} vpexpandb zmm0{k3}, zmmword ptr [r13+r12*4+64]
vbmi_00183:
  {evex} vpexpandb zmm7{k3}, zmmword ptr [r13+r12*4+64]
vbmi_00184:
  {evex} vpexpandb zmm16{k3}, zmmword ptr [r13+r12*4+64]
vbmi_00185:
  {evex} vpexpandb zmm31{k3}, zmmword ptr [r13+r12*4+64]
vbmi_00186:
  {evex} vpexpandw xmm0{k3}, xmm1
vbmi_00187:
  {evex} vpexpandw xmm7{k3}, xmm8
vbmi_00188:
  {evex} vpexpandw xmm16{k3}, xmm31
vbmi_00189:
  {evex} vpexpandw xmm31{k3}, xmm17
vbmi_00190:
  {evex} vpexpandw xmm0{k3}, xmmword ptr [r13+r12*4+64]
vbmi_00191:
  {evex} vpexpandw xmm7{k3}, xmmword ptr [r13+r12*4+64]
vbmi_00192:
  {evex} vpexpandw xmm16{k3}, xmmword ptr [r13+r12*4+64]
vbmi_00193:
  {evex} vpexpandw xmm31{k3}, xmmword ptr [r13+r12*4+64]
vbmi_00194:
  {evex} vpexpandw ymm0{k3}, ymm1
vbmi_00195:
  {evex} vpexpandw ymm7{k3}, ymm8
vbmi_00196:
  {evex} vpexpandw ymm16{k3}, ymm31
vbmi_00197:
  {evex} vpexpandw ymm31{k3}, ymm17
vbmi_00198:
  {evex} vpexpandw ymm0{k3}, ymmword ptr [r13+r12*4+64]
vbmi_00199:
  {evex} vpexpandw ymm7{k3}, ymmword ptr [r13+r12*4+64]
vbmi_00200:
  {evex} vpexpandw ymm16{k3}, ymmword ptr [r13+r12*4+64]
vbmi_00201:
  {evex} vpexpandw ymm31{k3}, ymmword ptr [r13+r12*4+64]
vbmi_00202:
  {evex} vpexpandw zmm0{k3}, zmm1
vbmi_00203:
  {evex} vpexpandw zmm7{k3}, zmm8
vbmi_00204:
  {evex} vpexpandw zmm16{k3}, zmm31
vbmi_00205:
  {evex} vpexpandw zmm31{k3}, zmm17
vbmi_00206:
  {evex} vpexpandw zmm0{k3}, zmmword ptr [r13+r12*4+64]
vbmi_00207:
  {evex} vpexpandw zmm7{k3}, zmmword ptr [r13+r12*4+64]
vbmi_00208:
  {evex} vpexpandw zmm16{k3}, zmmword ptr [r13+r12*4+64]
vbmi_00209:
  {evex} vpexpandw zmm31{k3}, zmmword ptr [r13+r12*4+64]
vbmi_00210:
  {evex} vpermb xmm17{k1}, xmm23, xmm31
vbmi_00211:
  {evex} vpermb xmm17{k7}{z}, xmm23, xmm31
vbmi_00212:
  {evex} vpermb xmm17{k1}, xmm23, xmmword ptr [r13+r12*4+64]
vbmi_00213:
  {evex} vpermb xmm17{k7}{z}, xmm23, xmmword ptr [r13+r12*4+64]
vbmi_00214:
  {evex} vpermb ymm17{k1}, ymm23, ymm31
vbmi_00215:
  {evex} vpermb ymm17{k7}{z}, ymm23, ymm31
vbmi_00216:
  {evex} vpermb ymm17{k1}, ymm23, ymmword ptr [r13+r12*4+64]
vbmi_00217:
  {evex} vpermb ymm17{k7}{z}, ymm23, ymmword ptr [r13+r12*4+64]
vbmi_00218:
  {evex} vpermb zmm17{k1}, zmm23, zmm31
vbmi_00219:
  {evex} vpermb zmm17{k7}{z}, zmm23, zmm31
vbmi_00220:
  {evex} vpermb zmm17{k1}, zmm23, zmmword ptr [r13+r12*4+64]
vbmi_00221:
  {evex} vpermb zmm17{k7}{z}, zmm23, zmmword ptr [r13+r12*4+64]
vbmi_00222:
  {evex} vpermi2b xmm17{k1}, xmm23, xmm31
vbmi_00223:
  {evex} vpermi2b xmm17{k7}{z}, xmm23, xmm31
vbmi_00224:
  {evex} vpermi2b xmm17{k1}, xmm23, xmmword ptr [r13+r12*4+64]
vbmi_00225:
  {evex} vpermi2b xmm17{k7}{z}, xmm23, xmmword ptr [r13+r12*4+64]
vbmi_00226:
  {evex} vpermi2b ymm17{k1}, ymm23, ymm31
vbmi_00227:
  {evex} vpermi2b ymm17{k7}{z}, ymm23, ymm31
vbmi_00228:
  {evex} vpermi2b ymm17{k1}, ymm23, ymmword ptr [r13+r12*4+64]
vbmi_00229:
  {evex} vpermi2b ymm17{k7}{z}, ymm23, ymmword ptr [r13+r12*4+64]
vbmi_00230:
  {evex} vpermi2b zmm17{k1}, zmm23, zmm31
vbmi_00231:
  {evex} vpermi2b zmm17{k7}{z}, zmm23, zmm31
vbmi_00232:
  {evex} vpermi2b zmm17{k1}, zmm23, zmmword ptr [r13+r12*4+64]
vbmi_00233:
  {evex} vpermi2b zmm17{k7}{z}, zmm23, zmmword ptr [r13+r12*4+64]
vbmi_00234:
  {evex} vpermt2b xmm17{k1}, xmm23, xmm31
vbmi_00235:
  {evex} vpermt2b xmm17{k7}{z}, xmm23, xmm31
vbmi_00236:
  {evex} vpermt2b xmm17{k1}, xmm23, xmmword ptr [r13+r12*4+64]
vbmi_00237:
  {evex} vpermt2b xmm17{k7}{z}, xmm23, xmmword ptr [r13+r12*4+64]
vbmi_00238:
  {evex} vpermt2b ymm17{k1}, ymm23, ymm31
vbmi_00239:
  {evex} vpermt2b ymm17{k7}{z}, ymm23, ymm31
vbmi_00240:
  {evex} vpermt2b ymm17{k1}, ymm23, ymmword ptr [r13+r12*4+64]
vbmi_00241:
  {evex} vpermt2b ymm17{k7}{z}, ymm23, ymmword ptr [r13+r12*4+64]
vbmi_00242:
  {evex} vpermt2b zmm17{k1}, zmm23, zmm31
vbmi_00243:
  {evex} vpermt2b zmm17{k7}{z}, zmm23, zmm31
vbmi_00244:
  {evex} vpermt2b zmm17{k1}, zmm23, zmmword ptr [r13+r12*4+64]
vbmi_00245:
  {evex} vpermt2b zmm17{k7}{z}, zmm23, zmmword ptr [r13+r12*4+64]
vbmi_00246:
  {evex} vpcompressb xmm17{k1}, xmm23
vbmi_00247:
  {evex} vpcompressb xmm17{k7}{z}, xmm23
vbmi_00248:
  {evex} vpcompressb xmmword ptr [r13+r12*4+64]{k1}, xmm23
vbmi_00249:
  {evex} vpcompressb ymm17{k1}, ymm23
vbmi_00250:
  {evex} vpcompressb ymm17{k7}{z}, ymm23
vbmi_00251:
  {evex} vpcompressb ymmword ptr [r13+r12*4+64]{k1}, ymm23
vbmi_00252:
  {evex} vpcompressb zmm17{k1}, zmm23
vbmi_00253:
  {evex} vpcompressb zmm17{k7}{z}, zmm23
vbmi_00254:
  {evex} vpcompressb zmmword ptr [r13+r12*4+64]{k1}, zmm23
vbmi_00255:
  {evex} vpcompressw xmm17{k1}, xmm23
vbmi_00256:
  {evex} vpcompressw xmm17{k7}{z}, xmm23
vbmi_00257:
  {evex} vpcompressw xmmword ptr [r13+r12*4+64]{k1}, xmm23
vbmi_00258:
  {evex} vpcompressw ymm17{k1}, ymm23
vbmi_00259:
  {evex} vpcompressw ymm17{k7}{z}, ymm23
vbmi_00260:
  {evex} vpcompressw ymmword ptr [r13+r12*4+64]{k1}, ymm23
vbmi_00261:
  {evex} vpcompressw zmm17{k1}, zmm23
vbmi_00262:
  {evex} vpcompressw zmm17{k7}{z}, zmm23
vbmi_00263:
  {evex} vpcompressw zmmword ptr [r13+r12*4+64]{k1}, zmm23
vbmi_00264:
  {evex} vpexpandb xmm17{k1}, xmm23
vbmi_00265:
  {evex} vpexpandb xmm17{k7}{z}, xmm23
vbmi_00266:
  {evex} vpexpandb xmm17{k1}, xmmword ptr [r13+r12*4+64]
vbmi_00267:
  {evex} vpexpandb xmm17{k7}{z}, xmmword ptr [r13+r12*4+64]
vbmi_00268:
  {evex} vpexpandb ymm17{k1}, ymm23
vbmi_00269:
  {evex} vpexpandb ymm17{k7}{z}, ymm23
vbmi_00270:
  {evex} vpexpandb ymm17{k1}, ymmword ptr [r13+r12*4+64]
vbmi_00271:
  {evex} vpexpandb ymm17{k7}{z}, ymmword ptr [r13+r12*4+64]
vbmi_00272:
  {evex} vpexpandb zmm17{k1}, zmm23
vbmi_00273:
  {evex} vpexpandb zmm17{k7}{z}, zmm23
vbmi_00274:
  {evex} vpexpandb zmm17{k1}, zmmword ptr [r13+r12*4+64]
vbmi_00275:
  {evex} vpexpandb zmm17{k7}{z}, zmmword ptr [r13+r12*4+64]
vbmi_00276:
  {evex} vpexpandw xmm17{k1}, xmm23
vbmi_00277:
  {evex} vpexpandw xmm17{k7}{z}, xmm23
vbmi_00278:
  {evex} vpexpandw xmm17{k1}, xmmword ptr [r13+r12*4+64]
vbmi_00279:
  {evex} vpexpandw xmm17{k7}{z}, xmmword ptr [r13+r12*4+64]
vbmi_00280:
  {evex} vpexpandw ymm17{k1}, ymm23
vbmi_00281:
  {evex} vpexpandw ymm17{k7}{z}, ymm23
vbmi_00282:
  {evex} vpexpandw ymm17{k1}, ymmword ptr [r13+r12*4+64]
vbmi_00283:
  {evex} vpexpandw ymm17{k7}{z}, ymmword ptr [r13+r12*4+64]
vbmi_00284:
  {evex} vpexpandw zmm17{k1}, zmm23
vbmi_00285:
  {evex} vpexpandw zmm17{k7}{z}, zmm23
vbmi_00286:
  {evex} vpexpandw zmm17{k1}, zmmword ptr [r13+r12*4+64]
vbmi_00287:
  {evex} vpexpandw zmm17{k7}{z}, zmmword ptr [r13+r12*4+64]
vbmi_00288:
  {evex} vpermb xmm17{k2}, xmm23, xmmword ptr [r13-2064]
vbmi_00289:
  {evex} vpermb xmm17{k2}, xmm23, xmmword ptr [r13-2048]
vbmi_00290:
  {evex} vpermb xmm17{k2}, xmm23, xmmword ptr [r13-2032]
vbmi_00291:
  {evex} vpermb xmm17{k2}, xmm23, xmmword ptr [r13-16]
vbmi_00292:
  {evex} vpermb xmm17{k2}, xmm23, xmmword ptr [r13+0]
vbmi_00293:
  {evex} vpermb xmm17{k2}, xmm23, xmmword ptr [r13+16]
vbmi_00294:
  {evex} vpermb xmm17{k2}, xmm23, xmmword ptr [r13+2016]
vbmi_00295:
  {evex} vpermb xmm17{k2}, xmm23, xmmword ptr [r13+2032]
vbmi_00296:
  {evex} vpermb xmm17{k2}, xmm23, xmmword ptr [r13+2048]
vbmi_00297:
  {evex} vpermb ymm17{k2}, ymm23, ymmword ptr [r13-4128]
vbmi_00298:
  {evex} vpermb ymm17{k2}, ymm23, ymmword ptr [r13-4096]
vbmi_00299:
  {evex} vpermb ymm17{k2}, ymm23, ymmword ptr [r13-4064]
vbmi_00300:
  {evex} vpermb ymm17{k2}, ymm23, ymmword ptr [r13-32]
vbmi_00301:
  {evex} vpermb ymm17{k2}, ymm23, ymmword ptr [r13+0]
vbmi_00302:
  {evex} vpermb ymm17{k2}, ymm23, ymmword ptr [r13+32]
vbmi_00303:
  {evex} vpermb ymm17{k2}, ymm23, ymmword ptr [r13+4032]
vbmi_00304:
  {evex} vpermb ymm17{k2}, ymm23, ymmword ptr [r13+4064]
vbmi_00305:
  {evex} vpermb ymm17{k2}, ymm23, ymmword ptr [r13+4096]
vbmi_00306:
  {evex} vpermb zmm17{k2}, zmm23, zmmword ptr [r13-8256]
vbmi_00307:
  {evex} vpermb zmm17{k2}, zmm23, zmmword ptr [r13-8192]
vbmi_00308:
  {evex} vpermb zmm17{k2}, zmm23, zmmword ptr [r13-8128]
vbmi_00309:
  {evex} vpermb zmm17{k2}, zmm23, zmmword ptr [r13-64]
vbmi_00310:
  {evex} vpermb zmm17{k2}, zmm23, zmmword ptr [r13+0]
vbmi_00311:
  {evex} vpermb zmm17{k2}, zmm23, zmmword ptr [r13+64]
vbmi_00312:
  {evex} vpermb zmm17{k2}, zmm23, zmmword ptr [r13+8064]
vbmi_00313:
  {evex} vpermb zmm17{k2}, zmm23, zmmword ptr [r13+8128]
vbmi_00314:
  {evex} vpermb zmm17{k2}, zmm23, zmmword ptr [r13+8192]
vbmi_00315:
  {evex} vpermi2b xmm17{k2}, xmm23, xmmword ptr [r13-2064]
vbmi_00316:
  {evex} vpermi2b xmm17{k2}, xmm23, xmmword ptr [r13-2048]
vbmi_00317:
  {evex} vpermi2b xmm17{k2}, xmm23, xmmword ptr [r13-2032]
vbmi_00318:
  {evex} vpermi2b xmm17{k2}, xmm23, xmmword ptr [r13-16]
vbmi_00319:
  {evex} vpermi2b xmm17{k2}, xmm23, xmmword ptr [r13+0]
vbmi_00320:
  {evex} vpermi2b xmm17{k2}, xmm23, xmmword ptr [r13+16]
vbmi_00321:
  {evex} vpermi2b xmm17{k2}, xmm23, xmmword ptr [r13+2016]
vbmi_00322:
  {evex} vpermi2b xmm17{k2}, xmm23, xmmword ptr [r13+2032]
vbmi_00323:
  {evex} vpermi2b xmm17{k2}, xmm23, xmmword ptr [r13+2048]
vbmi_00324:
  {evex} vpermi2b ymm17{k2}, ymm23, ymmword ptr [r13-4128]
vbmi_00325:
  {evex} vpermi2b ymm17{k2}, ymm23, ymmword ptr [r13-4096]
vbmi_00326:
  {evex} vpermi2b ymm17{k2}, ymm23, ymmword ptr [r13-4064]
vbmi_00327:
  {evex} vpermi2b ymm17{k2}, ymm23, ymmword ptr [r13-32]
vbmi_00328:
  {evex} vpermi2b ymm17{k2}, ymm23, ymmword ptr [r13+0]
vbmi_00329:
  {evex} vpermi2b ymm17{k2}, ymm23, ymmword ptr [r13+32]
vbmi_00330:
  {evex} vpermi2b ymm17{k2}, ymm23, ymmword ptr [r13+4032]
vbmi_00331:
  {evex} vpermi2b ymm17{k2}, ymm23, ymmword ptr [r13+4064]
vbmi_00332:
  {evex} vpermi2b ymm17{k2}, ymm23, ymmword ptr [r13+4096]
vbmi_00333:
  {evex} vpermi2b zmm17{k2}, zmm23, zmmword ptr [r13-8256]
vbmi_00334:
  {evex} vpermi2b zmm17{k2}, zmm23, zmmword ptr [r13-8192]
vbmi_00335:
  {evex} vpermi2b zmm17{k2}, zmm23, zmmword ptr [r13-8128]
vbmi_00336:
  {evex} vpermi2b zmm17{k2}, zmm23, zmmword ptr [r13-64]
vbmi_00337:
  {evex} vpermi2b zmm17{k2}, zmm23, zmmword ptr [r13+0]
vbmi_00338:
  {evex} vpermi2b zmm17{k2}, zmm23, zmmword ptr [r13+64]
vbmi_00339:
  {evex} vpermi2b zmm17{k2}, zmm23, zmmword ptr [r13+8064]
vbmi_00340:
  {evex} vpermi2b zmm17{k2}, zmm23, zmmword ptr [r13+8128]
vbmi_00341:
  {evex} vpermi2b zmm17{k2}, zmm23, zmmword ptr [r13+8192]
vbmi_00342:
  {evex} vpermt2b xmm17{k2}, xmm23, xmmword ptr [r13-2064]
vbmi_00343:
  {evex} vpermt2b xmm17{k2}, xmm23, xmmword ptr [r13-2048]
vbmi_00344:
  {evex} vpermt2b xmm17{k2}, xmm23, xmmword ptr [r13-2032]
vbmi_00345:
  {evex} vpermt2b xmm17{k2}, xmm23, xmmword ptr [r13-16]
vbmi_00346:
  {evex} vpermt2b xmm17{k2}, xmm23, xmmword ptr [r13+0]
vbmi_00347:
  {evex} vpermt2b xmm17{k2}, xmm23, xmmword ptr [r13+16]
vbmi_00348:
  {evex} vpermt2b xmm17{k2}, xmm23, xmmword ptr [r13+2016]
vbmi_00349:
  {evex} vpermt2b xmm17{k2}, xmm23, xmmword ptr [r13+2032]
vbmi_00350:
  {evex} vpermt2b xmm17{k2}, xmm23, xmmword ptr [r13+2048]
vbmi_00351:
  {evex} vpermt2b ymm17{k2}, ymm23, ymmword ptr [r13-4128]
vbmi_00352:
  {evex} vpermt2b ymm17{k2}, ymm23, ymmword ptr [r13-4096]
vbmi_00353:
  {evex} vpermt2b ymm17{k2}, ymm23, ymmword ptr [r13-4064]
vbmi_00354:
  {evex} vpermt2b ymm17{k2}, ymm23, ymmword ptr [r13-32]
vbmi_00355:
  {evex} vpermt2b ymm17{k2}, ymm23, ymmword ptr [r13+0]
vbmi_00356:
  {evex} vpermt2b ymm17{k2}, ymm23, ymmword ptr [r13+32]
vbmi_00357:
  {evex} vpermt2b ymm17{k2}, ymm23, ymmword ptr [r13+4032]
vbmi_00358:
  {evex} vpermt2b ymm17{k2}, ymm23, ymmword ptr [r13+4064]
vbmi_00359:
  {evex} vpermt2b ymm17{k2}, ymm23, ymmword ptr [r13+4096]
vbmi_00360:
  {evex} vpermt2b zmm17{k2}, zmm23, zmmword ptr [r13-8256]
vbmi_00361:
  {evex} vpermt2b zmm17{k2}, zmm23, zmmword ptr [r13-8192]
vbmi_00362:
  {evex} vpermt2b zmm17{k2}, zmm23, zmmword ptr [r13-8128]
vbmi_00363:
  {evex} vpermt2b zmm17{k2}, zmm23, zmmword ptr [r13-64]
vbmi_00364:
  {evex} vpermt2b zmm17{k2}, zmm23, zmmword ptr [r13+0]
vbmi_00365:
  {evex} vpermt2b zmm17{k2}, zmm23, zmmword ptr [r13+64]
vbmi_00366:
  {evex} vpermt2b zmm17{k2}, zmm23, zmmword ptr [r13+8064]
vbmi_00367:
  {evex} vpermt2b zmm17{k2}, zmm23, zmmword ptr [r13+8128]
vbmi_00368:
  {evex} vpermt2b zmm17{k2}, zmm23, zmmword ptr [r13+8192]
vbmi_00369:
  {evex} vpcompressb xmmword ptr [r13-129]{k2}, xmm23
vbmi_00370:
  {evex} vpcompressb xmmword ptr [r13-128]{k2}, xmm23
vbmi_00371:
  {evex} vpcompressb xmmword ptr [r13-127]{k2}, xmm23
vbmi_00372:
  {evex} vpcompressb xmmword ptr [r13-1]{k2}, xmm23
vbmi_00373:
  {evex} vpcompressb xmmword ptr [r13+0]{k2}, xmm23
vbmi_00374:
  {evex} vpcompressb xmmword ptr [r13+1]{k2}, xmm23
vbmi_00375:
  {evex} vpcompressb xmmword ptr [r13+126]{k2}, xmm23
vbmi_00376:
  {evex} vpcompressb xmmword ptr [r13+127]{k2}, xmm23
vbmi_00377:
  {evex} vpcompressb xmmword ptr [r13+128]{k2}, xmm23
vbmi_00378:
  {evex} vpcompressb ymmword ptr [r13-129]{k2}, ymm23
vbmi_00379:
  {evex} vpcompressb ymmword ptr [r13-128]{k2}, ymm23
vbmi_00380:
  {evex} vpcompressb ymmword ptr [r13-127]{k2}, ymm23
vbmi_00381:
  {evex} vpcompressb ymmword ptr [r13-1]{k2}, ymm23
vbmi_00382:
  {evex} vpcompressb ymmword ptr [r13+0]{k2}, ymm23
vbmi_00383:
  {evex} vpcompressb ymmword ptr [r13+1]{k2}, ymm23
vbmi_00384:
  {evex} vpcompressb ymmword ptr [r13+126]{k2}, ymm23
vbmi_00385:
  {evex} vpcompressb ymmword ptr [r13+127]{k2}, ymm23
vbmi_00386:
  {evex} vpcompressb ymmword ptr [r13+128]{k2}, ymm23
vbmi_00387:
  {evex} vpcompressb zmmword ptr [r13-129]{k2}, zmm23
vbmi_00388:
  {evex} vpcompressb zmmword ptr [r13-128]{k2}, zmm23
vbmi_00389:
  {evex} vpcompressb zmmword ptr [r13-127]{k2}, zmm23
vbmi_00390:
  {evex} vpcompressb zmmword ptr [r13-1]{k2}, zmm23
vbmi_00391:
  {evex} vpcompressb zmmword ptr [r13+0]{k2}, zmm23
vbmi_00392:
  {evex} vpcompressb zmmword ptr [r13+1]{k2}, zmm23
vbmi_00393:
  {evex} vpcompressb zmmword ptr [r13+126]{k2}, zmm23
vbmi_00394:
  {evex} vpcompressb zmmword ptr [r13+127]{k2}, zmm23
vbmi_00395:
  {evex} vpcompressb zmmword ptr [r13+128]{k2}, zmm23
vbmi_00396:
  {evex} vpcompressw xmmword ptr [r13-258]{k2}, xmm23
vbmi_00397:
  {evex} vpcompressw xmmword ptr [r13-256]{k2}, xmm23
vbmi_00398:
  {evex} vpcompressw xmmword ptr [r13-254]{k2}, xmm23
vbmi_00399:
  {evex} vpcompressw xmmword ptr [r13-2]{k2}, xmm23
vbmi_00400:
  {evex} vpcompressw xmmword ptr [r13+0]{k2}, xmm23
vbmi_00401:
  {evex} vpcompressw xmmword ptr [r13+2]{k2}, xmm23
vbmi_00402:
  {evex} vpcompressw xmmword ptr [r13+252]{k2}, xmm23
vbmi_00403:
  {evex} vpcompressw xmmword ptr [r13+254]{k2}, xmm23
vbmi_00404:
  {evex} vpcompressw xmmword ptr [r13+256]{k2}, xmm23
vbmi_00405:
  {evex} vpcompressw ymmword ptr [r13-258]{k2}, ymm23
vbmi_00406:
  {evex} vpcompressw ymmword ptr [r13-256]{k2}, ymm23
vbmi_00407:
  {evex} vpcompressw ymmword ptr [r13-254]{k2}, ymm23
vbmi_00408:
  {evex} vpcompressw ymmword ptr [r13-2]{k2}, ymm23
vbmi_00409:
  {evex} vpcompressw ymmword ptr [r13+0]{k2}, ymm23
vbmi_00410:
  {evex} vpcompressw ymmword ptr [r13+2]{k2}, ymm23
vbmi_00411:
  {evex} vpcompressw ymmword ptr [r13+252]{k2}, ymm23
vbmi_00412:
  {evex} vpcompressw ymmword ptr [r13+254]{k2}, ymm23
vbmi_00413:
  {evex} vpcompressw ymmword ptr [r13+256]{k2}, ymm23
vbmi_00414:
  {evex} vpcompressw zmmword ptr [r13-258]{k2}, zmm23
vbmi_00415:
  {evex} vpcompressw zmmword ptr [r13-256]{k2}, zmm23
vbmi_00416:
  {evex} vpcompressw zmmword ptr [r13-254]{k2}, zmm23
vbmi_00417:
  {evex} vpcompressw zmmword ptr [r13-2]{k2}, zmm23
vbmi_00418:
  {evex} vpcompressw zmmword ptr [r13+0]{k2}, zmm23
vbmi_00419:
  {evex} vpcompressw zmmword ptr [r13+2]{k2}, zmm23
vbmi_00420:
  {evex} vpcompressw zmmword ptr [r13+252]{k2}, zmm23
vbmi_00421:
  {evex} vpcompressw zmmword ptr [r13+254]{k2}, zmm23
vbmi_00422:
  {evex} vpcompressw zmmword ptr [r13+256]{k2}, zmm23
vbmi_00423:
  {evex} vpexpandb xmm17{k2}, xmmword ptr [r13-129]
vbmi_00424:
  {evex} vpexpandb xmm17{k2}, xmmword ptr [r13-128]
vbmi_00425:
  {evex} vpexpandb xmm17{k2}, xmmword ptr [r13-127]
vbmi_00426:
  {evex} vpexpandb xmm17{k2}, xmmword ptr [r13-1]
vbmi_00427:
  {evex} vpexpandb xmm17{k2}, xmmword ptr [r13+0]
vbmi_00428:
  {evex} vpexpandb xmm17{k2}, xmmword ptr [r13+1]
vbmi_00429:
  {evex} vpexpandb xmm17{k2}, xmmword ptr [r13+126]
vbmi_00430:
  {evex} vpexpandb xmm17{k2}, xmmword ptr [r13+127]
vbmi_00431:
  {evex} vpexpandb xmm17{k2}, xmmword ptr [r13+128]
vbmi_00432:
  {evex} vpexpandb ymm17{k2}, ymmword ptr [r13-129]
vbmi_00433:
  {evex} vpexpandb ymm17{k2}, ymmword ptr [r13-128]
vbmi_00434:
  {evex} vpexpandb ymm17{k2}, ymmword ptr [r13-127]
vbmi_00435:
  {evex} vpexpandb ymm17{k2}, ymmword ptr [r13-1]
vbmi_00436:
  {evex} vpexpandb ymm17{k2}, ymmword ptr [r13+0]
vbmi_00437:
  {evex} vpexpandb ymm17{k2}, ymmword ptr [r13+1]
vbmi_00438:
  {evex} vpexpandb ymm17{k2}, ymmword ptr [r13+126]
vbmi_00439:
  {evex} vpexpandb ymm17{k2}, ymmword ptr [r13+127]
vbmi_00440:
  {evex} vpexpandb ymm17{k2}, ymmword ptr [r13+128]
vbmi_00441:
  {evex} vpexpandb zmm17{k2}, zmmword ptr [r13-129]
vbmi_00442:
  {evex} vpexpandb zmm17{k2}, zmmword ptr [r13-128]
vbmi_00443:
  {evex} vpexpandb zmm17{k2}, zmmword ptr [r13-127]
vbmi_00444:
  {evex} vpexpandb zmm17{k2}, zmmword ptr [r13-1]
vbmi_00445:
  {evex} vpexpandb zmm17{k2}, zmmword ptr [r13+0]
vbmi_00446:
  {evex} vpexpandb zmm17{k2}, zmmword ptr [r13+1]
vbmi_00447:
  {evex} vpexpandb zmm17{k2}, zmmword ptr [r13+126]
vbmi_00448:
  {evex} vpexpandb zmm17{k2}, zmmword ptr [r13+127]
vbmi_00449:
  {evex} vpexpandb zmm17{k2}, zmmword ptr [r13+128]
vbmi_00450:
  {evex} vpexpandw xmm17{k2}, xmmword ptr [r13-258]
vbmi_00451:
  {evex} vpexpandw xmm17{k2}, xmmword ptr [r13-256]
vbmi_00452:
  {evex} vpexpandw xmm17{k2}, xmmword ptr [r13-254]
vbmi_00453:
  {evex} vpexpandw xmm17{k2}, xmmword ptr [r13-2]
vbmi_00454:
  {evex} vpexpandw xmm17{k2}, xmmword ptr [r13+0]
vbmi_00455:
  {evex} vpexpandw xmm17{k2}, xmmword ptr [r13+2]
vbmi_00456:
  {evex} vpexpandw xmm17{k2}, xmmword ptr [r13+252]
vbmi_00457:
  {evex} vpexpandw xmm17{k2}, xmmword ptr [r13+254]
vbmi_00458:
  {evex} vpexpandw xmm17{k2}, xmmword ptr [r13+256]
vbmi_00459:
  {evex} vpexpandw ymm17{k2}, ymmword ptr [r13-258]
vbmi_00460:
  {evex} vpexpandw ymm17{k2}, ymmword ptr [r13-256]
vbmi_00461:
  {evex} vpexpandw ymm17{k2}, ymmword ptr [r13-254]
vbmi_00462:
  {evex} vpexpandw ymm17{k2}, ymmword ptr [r13-2]
vbmi_00463:
  {evex} vpexpandw ymm17{k2}, ymmword ptr [r13+0]
vbmi_00464:
  {evex} vpexpandw ymm17{k2}, ymmword ptr [r13+2]
vbmi_00465:
  {evex} vpexpandw ymm17{k2}, ymmword ptr [r13+252]
vbmi_00466:
  {evex} vpexpandw ymm17{k2}, ymmword ptr [r13+254]
vbmi_00467:
  {evex} vpexpandw ymm17{k2}, ymmword ptr [r13+256]
vbmi_00468:
  {evex} vpexpandw zmm17{k2}, zmmword ptr [r13-258]
vbmi_00469:
  {evex} vpexpandw zmm17{k2}, zmmword ptr [r13-256]
vbmi_00470:
  {evex} vpexpandw zmm17{k2}, zmmword ptr [r13-254]
vbmi_00471:
  {evex} vpexpandw zmm17{k2}, zmmword ptr [r13-2]
vbmi_00472:
  {evex} vpexpandw zmm17{k2}, zmmword ptr [r13+0]
vbmi_00473:
  {evex} vpexpandw zmm17{k2}, zmmword ptr [r13+2]
vbmi_00474:
  {evex} vpexpandw zmm17{k2}, zmmword ptr [r13+252]
vbmi_00475:
  {evex} vpexpandw zmm17{k2}, zmmword ptr [r13+254]
vbmi_00476:
  {evex} vpexpandw zmm17{k2}, zmmword ptr [r13+256]
vbmi_00477:
  {evex} vpermb xmm17{k2}, xmm23, xmmword ptr [rax]
vbmi_00478:
  {evex} vpermb xmm17{k2}, xmm23, xmmword ptr [rip+64]
vbmi_00479:
  {evex} vpermb xmm17{k2}, xmm23, xmmword ptr [r12*8+504]
vbmi_00480:
  {evex} vpermb xmm17{k2}, xmm23, xmmword ptr [r13+r12*4+252]
vbmi_00481:
  {evex} vpermb ymm17{k2}, ymm23, ymmword ptr [rax]
vbmi_00482:
  {evex} vpermb ymm17{k2}, ymm23, ymmword ptr [rip+64]
vbmi_00483:
  {evex} vpermb ymm17{k2}, ymm23, ymmword ptr [r12*8+504]
vbmi_00484:
  {evex} vpermb ymm17{k2}, ymm23, ymmword ptr [r13+r12*4+252]
vbmi_00485:
  {evex} vpermb zmm17{k2}, zmm23, zmmword ptr [rax]
vbmi_00486:
  {evex} vpermb zmm17{k2}, zmm23, zmmword ptr [rip+64]
vbmi_00487:
  {evex} vpermb zmm17{k2}, zmm23, zmmword ptr [r12*8+504]
vbmi_00488:
  {evex} vpermb zmm17{k2}, zmm23, zmmword ptr [r13+r12*4+252]
vbmi_00489:
  {evex} vpermi2b xmm17{k2}, xmm23, xmmword ptr [rax]
vbmi_00490:
  {evex} vpermi2b xmm17{k2}, xmm23, xmmword ptr [rip+64]
vbmi_00491:
  {evex} vpermi2b xmm17{k2}, xmm23, xmmword ptr [r12*8+504]
vbmi_00492:
  {evex} vpermi2b xmm17{k2}, xmm23, xmmword ptr [r13+r12*4+252]
vbmi_00493:
  {evex} vpermi2b ymm17{k2}, ymm23, ymmword ptr [rax]
vbmi_00494:
  {evex} vpermi2b ymm17{k2}, ymm23, ymmword ptr [rip+64]
vbmi_00495:
  {evex} vpermi2b ymm17{k2}, ymm23, ymmword ptr [r12*8+504]
vbmi_00496:
  {evex} vpermi2b ymm17{k2}, ymm23, ymmword ptr [r13+r12*4+252]
vbmi_00497:
  {evex} vpermi2b zmm17{k2}, zmm23, zmmword ptr [rax]
vbmi_00498:
  {evex} vpermi2b zmm17{k2}, zmm23, zmmword ptr [rip+64]
vbmi_00499:
  {evex} vpermi2b zmm17{k2}, zmm23, zmmword ptr [r12*8+504]
vbmi_00500:
  {evex} vpermi2b zmm17{k2}, zmm23, zmmword ptr [r13+r12*4+252]
vbmi_00501:
  {evex} vpermt2b xmm17{k2}, xmm23, xmmword ptr [rax]
vbmi_00502:
  {evex} vpermt2b xmm17{k2}, xmm23, xmmword ptr [rip+64]
vbmi_00503:
  {evex} vpermt2b xmm17{k2}, xmm23, xmmword ptr [r12*8+504]
vbmi_00504:
  {evex} vpermt2b xmm17{k2}, xmm23, xmmword ptr [r13+r12*4+252]
vbmi_00505:
  {evex} vpermt2b ymm17{k2}, ymm23, ymmword ptr [rax]
vbmi_00506:
  {evex} vpermt2b ymm17{k2}, ymm23, ymmword ptr [rip+64]
vbmi_00507:
  {evex} vpermt2b ymm17{k2}, ymm23, ymmword ptr [r12*8+504]
vbmi_00508:
  {evex} vpermt2b ymm17{k2}, ymm23, ymmword ptr [r13+r12*4+252]
vbmi_00509:
  {evex} vpermt2b zmm17{k2}, zmm23, zmmword ptr [rax]
vbmi_00510:
  {evex} vpermt2b zmm17{k2}, zmm23, zmmword ptr [rip+64]
vbmi_00511:
  {evex} vpermt2b zmm17{k2}, zmm23, zmmword ptr [r12*8+504]
vbmi_00512:
  {evex} vpermt2b zmm17{k2}, zmm23, zmmword ptr [r13+r12*4+252]
vbmi_00513:
  {evex} vpcompressb xmmword ptr [rax]{k2}, xmm23
vbmi_00514:
  {evex} vpcompressb xmmword ptr [rip+64]{k2}, xmm23
vbmi_00515:
  {evex} vpcompressb xmmword ptr [r12*8+504]{k2}, xmm23
vbmi_00516:
  {evex} vpcompressb xmmword ptr [r13+r12*4+252]{k2}, xmm23
vbmi_00517:
  {evex} vpcompressb ymmword ptr [rax]{k2}, ymm23
vbmi_00518:
  {evex} vpcompressb ymmword ptr [rip+64]{k2}, ymm23
vbmi_00519:
  {evex} vpcompressb ymmword ptr [r12*8+504]{k2}, ymm23
vbmi_00520:
  {evex} vpcompressb ymmword ptr [r13+r12*4+252]{k2}, ymm23
vbmi_00521:
  {evex} vpcompressb zmmword ptr [rax]{k2}, zmm23
vbmi_00522:
  {evex} vpcompressb zmmword ptr [rip+64]{k2}, zmm23
vbmi_00523:
  {evex} vpcompressb zmmword ptr [r12*8+504]{k2}, zmm23
vbmi_00524:
  {evex} vpcompressb zmmword ptr [r13+r12*4+252]{k2}, zmm23
vbmi_00525:
  {evex} vpcompressw xmmword ptr [rax]{k2}, xmm23
vbmi_00526:
  {evex} vpcompressw xmmword ptr [rip+64]{k2}, xmm23
vbmi_00527:
  {evex} vpcompressw xmmword ptr [r12*8+504]{k2}, xmm23
vbmi_00528:
  {evex} vpcompressw xmmword ptr [r13+r12*4+252]{k2}, xmm23
vbmi_00529:
  {evex} vpcompressw ymmword ptr [rax]{k2}, ymm23
vbmi_00530:
  {evex} vpcompressw ymmword ptr [rip+64]{k2}, ymm23
vbmi_00531:
  {evex} vpcompressw ymmword ptr [r12*8+504]{k2}, ymm23
vbmi_00532:
  {evex} vpcompressw ymmword ptr [r13+r12*4+252]{k2}, ymm23
vbmi_00533:
  {evex} vpcompressw zmmword ptr [rax]{k2}, zmm23
vbmi_00534:
  {evex} vpcompressw zmmword ptr [rip+64]{k2}, zmm23
vbmi_00535:
  {evex} vpcompressw zmmword ptr [r12*8+504]{k2}, zmm23
vbmi_00536:
  {evex} vpcompressw zmmword ptr [r13+r12*4+252]{k2}, zmm23
vbmi_00537:
  {evex} vpexpandb xmm17{k2}, xmmword ptr [rax]
vbmi_00538:
  {evex} vpexpandb xmm17{k2}, xmmword ptr [rip+64]
vbmi_00539:
  {evex} vpexpandb xmm17{k2}, xmmword ptr [r12*8+504]
vbmi_00540:
  {evex} vpexpandb xmm17{k2}, xmmword ptr [r13+r12*4+252]
vbmi_00541:
  {evex} vpexpandb ymm17{k2}, ymmword ptr [rax]
vbmi_00542:
  {evex} vpexpandb ymm17{k2}, ymmword ptr [rip+64]
vbmi_00543:
  {evex} vpexpandb ymm17{k2}, ymmword ptr [r12*8+504]
vbmi_00544:
  {evex} vpexpandb ymm17{k2}, ymmword ptr [r13+r12*4+252]
vbmi_00545:
  {evex} vpexpandb zmm17{k2}, zmmword ptr [rax]
vbmi_00546:
  {evex} vpexpandb zmm17{k2}, zmmword ptr [rip+64]
vbmi_00547:
  {evex} vpexpandb zmm17{k2}, zmmword ptr [r12*8+504]
vbmi_00548:
  {evex} vpexpandb zmm17{k2}, zmmword ptr [r13+r12*4+252]
vbmi_00549:
  {evex} vpexpandw xmm17{k2}, xmmword ptr [rax]
vbmi_00550:
  {evex} vpexpandw xmm17{k2}, xmmword ptr [rip+64]
vbmi_00551:
  {evex} vpexpandw xmm17{k2}, xmmword ptr [r12*8+504]
vbmi_00552:
  {evex} vpexpandw xmm17{k2}, xmmword ptr [r13+r12*4+252]
vbmi_00553:
  {evex} vpexpandw ymm17{k2}, ymmword ptr [rax]
vbmi_00554:
  {evex} vpexpandw ymm17{k2}, ymmword ptr [rip+64]
vbmi_00555:
  {evex} vpexpandw ymm17{k2}, ymmword ptr [r12*8+504]
vbmi_00556:
  {evex} vpexpandw ymm17{k2}, ymmword ptr [r13+r12*4+252]
vbmi_00557:
  {evex} vpexpandw zmm17{k2}, zmmword ptr [rax]
vbmi_00558:
  {evex} vpexpandw zmm17{k2}, zmmword ptr [rip+64]
vbmi_00559:
  {evex} vpexpandw zmm17{k2}, zmmword ptr [r12*8+504]
vbmi_00560:
  {evex} vpexpandw zmm17{k2}, zmmword ptr [r13+r12*4+252]
