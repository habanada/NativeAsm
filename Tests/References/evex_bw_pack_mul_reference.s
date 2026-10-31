.intel_syntax noprefix
.text
bw_00000:
  {evex} vpmullw xmm17, xmm18, xmm31
bw_00001:
  {evex} vpmullw xmm17{k1}, xmm18, xmm31
bw_00002:
  {evex} vpmullw xmm17{k7}{z}, xmm18, xmm31
bw_00003:
  {evex} vpmullw xmm17, xmm18, xmmword ptr [r13+r12*4+64]
bw_00004:
  {evex} vpmullw xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
bw_00005:
  {evex} vpmullw xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
bw_00006:
  {evex} vpmullw ymm17, ymm18, ymm31
bw_00007:
  {evex} vpmullw ymm17{k1}, ymm18, ymm31
bw_00008:
  {evex} vpmullw ymm17{k7}{z}, ymm18, ymm31
bw_00009:
  {evex} vpmullw ymm17, ymm18, ymmword ptr [r13+r12*4+64]
bw_00010:
  {evex} vpmullw ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
bw_00011:
  {evex} vpmullw ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
bw_00012:
  {evex} vpmullw zmm17, zmm18, zmm31
bw_00013:
  {evex} vpmullw zmm17{k1}, zmm18, zmm31
bw_00014:
  {evex} vpmullw zmm17{k7}{z}, zmm18, zmm31
bw_00015:
  {evex} vpmullw zmm17, zmm18, zmmword ptr [r13+r12*4+64]
bw_00016:
  {evex} vpmullw zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
bw_00017:
  {evex} vpmullw zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
bw_00018:
  {evex} vpmulhw xmm17, xmm18, xmm31
bw_00019:
  {evex} vpmulhw xmm17{k1}, xmm18, xmm31
bw_00020:
  {evex} vpmulhw xmm17{k7}{z}, xmm18, xmm31
bw_00021:
  {evex} vpmulhw xmm17, xmm18, xmmword ptr [r13+r12*4+64]
bw_00022:
  {evex} vpmulhw xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
bw_00023:
  {evex} vpmulhw xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
bw_00024:
  {evex} vpmulhw ymm17, ymm18, ymm31
bw_00025:
  {evex} vpmulhw ymm17{k1}, ymm18, ymm31
bw_00026:
  {evex} vpmulhw ymm17{k7}{z}, ymm18, ymm31
bw_00027:
  {evex} vpmulhw ymm17, ymm18, ymmword ptr [r13+r12*4+64]
bw_00028:
  {evex} vpmulhw ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
bw_00029:
  {evex} vpmulhw ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
bw_00030:
  {evex} vpmulhw zmm17, zmm18, zmm31
bw_00031:
  {evex} vpmulhw zmm17{k1}, zmm18, zmm31
bw_00032:
  {evex} vpmulhw zmm17{k7}{z}, zmm18, zmm31
bw_00033:
  {evex} vpmulhw zmm17, zmm18, zmmword ptr [r13+r12*4+64]
bw_00034:
  {evex} vpmulhw zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
bw_00035:
  {evex} vpmulhw zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
bw_00036:
  {evex} vpmulhuw xmm17, xmm18, xmm31
bw_00037:
  {evex} vpmulhuw xmm17{k1}, xmm18, xmm31
bw_00038:
  {evex} vpmulhuw xmm17{k7}{z}, xmm18, xmm31
bw_00039:
  {evex} vpmulhuw xmm17, xmm18, xmmword ptr [r13+r12*4+64]
bw_00040:
  {evex} vpmulhuw xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
bw_00041:
  {evex} vpmulhuw xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
bw_00042:
  {evex} vpmulhuw ymm17, ymm18, ymm31
bw_00043:
  {evex} vpmulhuw ymm17{k1}, ymm18, ymm31
bw_00044:
  {evex} vpmulhuw ymm17{k7}{z}, ymm18, ymm31
bw_00045:
  {evex} vpmulhuw ymm17, ymm18, ymmword ptr [r13+r12*4+64]
bw_00046:
  {evex} vpmulhuw ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
bw_00047:
  {evex} vpmulhuw ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
bw_00048:
  {evex} vpmulhuw zmm17, zmm18, zmm31
bw_00049:
  {evex} vpmulhuw zmm17{k1}, zmm18, zmm31
bw_00050:
  {evex} vpmulhuw zmm17{k7}{z}, zmm18, zmm31
bw_00051:
  {evex} vpmulhuw zmm17, zmm18, zmmword ptr [r13+r12*4+64]
bw_00052:
  {evex} vpmulhuw zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
bw_00053:
  {evex} vpmulhuw zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
bw_00054:
  {evex} vpmulhrsw xmm17, xmm18, xmm31
bw_00055:
  {evex} vpmulhrsw xmm17{k1}, xmm18, xmm31
bw_00056:
  {evex} vpmulhrsw xmm17{k7}{z}, xmm18, xmm31
bw_00057:
  {evex} vpmulhrsw xmm17, xmm18, xmmword ptr [r13+r12*4+64]
bw_00058:
  {evex} vpmulhrsw xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
bw_00059:
  {evex} vpmulhrsw xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
bw_00060:
  {evex} vpmulhrsw ymm17, ymm18, ymm31
bw_00061:
  {evex} vpmulhrsw ymm17{k1}, ymm18, ymm31
bw_00062:
  {evex} vpmulhrsw ymm17{k7}{z}, ymm18, ymm31
bw_00063:
  {evex} vpmulhrsw ymm17, ymm18, ymmword ptr [r13+r12*4+64]
bw_00064:
  {evex} vpmulhrsw ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
bw_00065:
  {evex} vpmulhrsw ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
bw_00066:
  {evex} vpmulhrsw zmm17, zmm18, zmm31
bw_00067:
  {evex} vpmulhrsw zmm17{k1}, zmm18, zmm31
bw_00068:
  {evex} vpmulhrsw zmm17{k7}{z}, zmm18, zmm31
bw_00069:
  {evex} vpmulhrsw zmm17, zmm18, zmmword ptr [r13+r12*4+64]
bw_00070:
  {evex} vpmulhrsw zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
bw_00071:
  {evex} vpmulhrsw zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
bw_00072:
  {evex} vpmaddwd xmm17, xmm18, xmm31
bw_00073:
  {evex} vpmaddwd xmm17{k1}, xmm18, xmm31
bw_00074:
  {evex} vpmaddwd xmm17{k7}{z}, xmm18, xmm31
bw_00075:
  {evex} vpmaddwd xmm17, xmm18, xmmword ptr [r13+r12*4+64]
bw_00076:
  {evex} vpmaddwd xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
bw_00077:
  {evex} vpmaddwd xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
bw_00078:
  {evex} vpmaddwd ymm17, ymm18, ymm31
bw_00079:
  {evex} vpmaddwd ymm17{k1}, ymm18, ymm31
bw_00080:
  {evex} vpmaddwd ymm17{k7}{z}, ymm18, ymm31
bw_00081:
  {evex} vpmaddwd ymm17, ymm18, ymmword ptr [r13+r12*4+64]
bw_00082:
  {evex} vpmaddwd ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
bw_00083:
  {evex} vpmaddwd ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
bw_00084:
  {evex} vpmaddwd zmm17, zmm18, zmm31
bw_00085:
  {evex} vpmaddwd zmm17{k1}, zmm18, zmm31
bw_00086:
  {evex} vpmaddwd zmm17{k7}{z}, zmm18, zmm31
bw_00087:
  {evex} vpmaddwd zmm17, zmm18, zmmword ptr [r13+r12*4+64]
bw_00088:
  {evex} vpmaddwd zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
bw_00089:
  {evex} vpmaddwd zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
bw_00090:
  {evex} vpmaddubsw xmm17, xmm18, xmm31
bw_00091:
  {evex} vpmaddubsw xmm17{k1}, xmm18, xmm31
bw_00092:
  {evex} vpmaddubsw xmm17{k7}{z}, xmm18, xmm31
bw_00093:
  {evex} vpmaddubsw xmm17, xmm18, xmmword ptr [r13+r12*4+64]
bw_00094:
  {evex} vpmaddubsw xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
bw_00095:
  {evex} vpmaddubsw xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
bw_00096:
  {evex} vpmaddubsw ymm17, ymm18, ymm31
bw_00097:
  {evex} vpmaddubsw ymm17{k1}, ymm18, ymm31
bw_00098:
  {evex} vpmaddubsw ymm17{k7}{z}, ymm18, ymm31
bw_00099:
  {evex} vpmaddubsw ymm17, ymm18, ymmword ptr [r13+r12*4+64]
bw_00100:
  {evex} vpmaddubsw ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
bw_00101:
  {evex} vpmaddubsw ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
bw_00102:
  {evex} vpmaddubsw zmm17, zmm18, zmm31
bw_00103:
  {evex} vpmaddubsw zmm17{k1}, zmm18, zmm31
bw_00104:
  {evex} vpmaddubsw zmm17{k7}{z}, zmm18, zmm31
bw_00105:
  {evex} vpmaddubsw zmm17, zmm18, zmmword ptr [r13+r12*4+64]
bw_00106:
  {evex} vpmaddubsw zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
bw_00107:
  {evex} vpmaddubsw zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
bw_00108:
  {evex} vpacksswb xmm17, xmm18, xmm31
bw_00109:
  {evex} vpacksswb xmm17{k1}, xmm18, xmm31
bw_00110:
  {evex} vpacksswb xmm17{k7}{z}, xmm18, xmm31
bw_00111:
  {evex} vpacksswb xmm17, xmm18, xmmword ptr [r13+r12*4+64]
bw_00112:
  {evex} vpacksswb xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
bw_00113:
  {evex} vpacksswb xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
bw_00114:
  {evex} vpacksswb ymm17, ymm18, ymm31
bw_00115:
  {evex} vpacksswb ymm17{k1}, ymm18, ymm31
bw_00116:
  {evex} vpacksswb ymm17{k7}{z}, ymm18, ymm31
bw_00117:
  {evex} vpacksswb ymm17, ymm18, ymmword ptr [r13+r12*4+64]
bw_00118:
  {evex} vpacksswb ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
bw_00119:
  {evex} vpacksswb ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
bw_00120:
  {evex} vpacksswb zmm17, zmm18, zmm31
bw_00121:
  {evex} vpacksswb zmm17{k1}, zmm18, zmm31
bw_00122:
  {evex} vpacksswb zmm17{k7}{z}, zmm18, zmm31
bw_00123:
  {evex} vpacksswb zmm17, zmm18, zmmword ptr [r13+r12*4+64]
bw_00124:
  {evex} vpacksswb zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
bw_00125:
  {evex} vpacksswb zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
bw_00126:
  {evex} vpackuswb xmm17, xmm18, xmm31
bw_00127:
  {evex} vpackuswb xmm17{k1}, xmm18, xmm31
bw_00128:
  {evex} vpackuswb xmm17{k7}{z}, xmm18, xmm31
bw_00129:
  {evex} vpackuswb xmm17, xmm18, xmmword ptr [r13+r12*4+64]
bw_00130:
  {evex} vpackuswb xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
bw_00131:
  {evex} vpackuswb xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
bw_00132:
  {evex} vpackuswb ymm17, ymm18, ymm31
bw_00133:
  {evex} vpackuswb ymm17{k1}, ymm18, ymm31
bw_00134:
  {evex} vpackuswb ymm17{k7}{z}, ymm18, ymm31
bw_00135:
  {evex} vpackuswb ymm17, ymm18, ymmword ptr [r13+r12*4+64]
bw_00136:
  {evex} vpackuswb ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
bw_00137:
  {evex} vpackuswb ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
bw_00138:
  {evex} vpackuswb zmm17, zmm18, zmm31
bw_00139:
  {evex} vpackuswb zmm17{k1}, zmm18, zmm31
bw_00140:
  {evex} vpackuswb zmm17{k7}{z}, zmm18, zmm31
bw_00141:
  {evex} vpackuswb zmm17, zmm18, zmmword ptr [r13+r12*4+64]
bw_00142:
  {evex} vpackuswb zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
bw_00143:
  {evex} vpackuswb zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
bw_00144:
  {evex} vpackssdw xmm17, xmm18, xmm31
bw_00145:
  {evex} vpackssdw xmm17{k1}, xmm18, xmm31
bw_00146:
  {evex} vpackssdw xmm17{k7}{z}, xmm18, xmm31
bw_00147:
  {evex} vpackssdw xmm17, xmm18, xmmword ptr [r13+r12*4+64]
bw_00148:
  {evex} vpackssdw xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
bw_00149:
  {evex} vpackssdw xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
bw_00150:
  {evex} vpackssdw ymm17, ymm18, ymm31
bw_00151:
  {evex} vpackssdw ymm17{k1}, ymm18, ymm31
bw_00152:
  {evex} vpackssdw ymm17{k7}{z}, ymm18, ymm31
bw_00153:
  {evex} vpackssdw ymm17, ymm18, ymmword ptr [r13+r12*4+64]
bw_00154:
  {evex} vpackssdw ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
bw_00155:
  {evex} vpackssdw ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
bw_00156:
  {evex} vpackssdw zmm17, zmm18, zmm31
bw_00157:
  {evex} vpackssdw zmm17{k1}, zmm18, zmm31
bw_00158:
  {evex} vpackssdw zmm17{k7}{z}, zmm18, zmm31
bw_00159:
  {evex} vpackssdw zmm17, zmm18, zmmword ptr [r13+r12*4+64]
bw_00160:
  {evex} vpackssdw zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
bw_00161:
  {evex} vpackssdw zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
bw_00162:
  {evex} vpackusdw xmm17, xmm18, xmm31
bw_00163:
  {evex} vpackusdw xmm17{k1}, xmm18, xmm31
bw_00164:
  {evex} vpackusdw xmm17{k7}{z}, xmm18, xmm31
bw_00165:
  {evex} vpackusdw xmm17, xmm18, xmmword ptr [r13+r12*4+64]
bw_00166:
  {evex} vpackusdw xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
bw_00167:
  {evex} vpackusdw xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
bw_00168:
  {evex} vpackusdw ymm17, ymm18, ymm31
bw_00169:
  {evex} vpackusdw ymm17{k1}, ymm18, ymm31
bw_00170:
  {evex} vpackusdw ymm17{k7}{z}, ymm18, ymm31
bw_00171:
  {evex} vpackusdw ymm17, ymm18, ymmword ptr [r13+r12*4+64]
bw_00172:
  {evex} vpackusdw ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
bw_00173:
  {evex} vpackusdw ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
bw_00174:
  {evex} vpackusdw zmm17, zmm18, zmm31
bw_00175:
  {evex} vpackusdw zmm17{k1}, zmm18, zmm31
bw_00176:
  {evex} vpackusdw zmm17{k7}{z}, zmm18, zmm31
bw_00177:
  {evex} vpackusdw zmm17, zmm18, zmmword ptr [r13+r12*4+64]
bw_00178:
  {evex} vpackusdw zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
bw_00179:
  {evex} vpackusdw zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
bw_00180:
  {evex} vpunpcklbw xmm17, xmm18, xmm31
bw_00181:
  {evex} vpunpcklbw xmm17{k1}, xmm18, xmm31
bw_00182:
  {evex} vpunpcklbw xmm17{k7}{z}, xmm18, xmm31
bw_00183:
  {evex} vpunpcklbw xmm17, xmm18, xmmword ptr [r13+r12*4+64]
bw_00184:
  {evex} vpunpcklbw xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
bw_00185:
  {evex} vpunpcklbw xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
bw_00186:
  {evex} vpunpcklbw ymm17, ymm18, ymm31
bw_00187:
  {evex} vpunpcklbw ymm17{k1}, ymm18, ymm31
bw_00188:
  {evex} vpunpcklbw ymm17{k7}{z}, ymm18, ymm31
bw_00189:
  {evex} vpunpcklbw ymm17, ymm18, ymmword ptr [r13+r12*4+64]
bw_00190:
  {evex} vpunpcklbw ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
bw_00191:
  {evex} vpunpcklbw ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
bw_00192:
  {evex} vpunpcklbw zmm17, zmm18, zmm31
bw_00193:
  {evex} vpunpcklbw zmm17{k1}, zmm18, zmm31
bw_00194:
  {evex} vpunpcklbw zmm17{k7}{z}, zmm18, zmm31
bw_00195:
  {evex} vpunpcklbw zmm17, zmm18, zmmword ptr [r13+r12*4+64]
bw_00196:
  {evex} vpunpcklbw zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
bw_00197:
  {evex} vpunpcklbw zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
bw_00198:
  {evex} vpunpcklwd xmm17, xmm18, xmm31
bw_00199:
  {evex} vpunpcklwd xmm17{k1}, xmm18, xmm31
bw_00200:
  {evex} vpunpcklwd xmm17{k7}{z}, xmm18, xmm31
bw_00201:
  {evex} vpunpcklwd xmm17, xmm18, xmmword ptr [r13+r12*4+64]
bw_00202:
  {evex} vpunpcklwd xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
bw_00203:
  {evex} vpunpcklwd xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
bw_00204:
  {evex} vpunpcklwd ymm17, ymm18, ymm31
bw_00205:
  {evex} vpunpcklwd ymm17{k1}, ymm18, ymm31
bw_00206:
  {evex} vpunpcklwd ymm17{k7}{z}, ymm18, ymm31
bw_00207:
  {evex} vpunpcklwd ymm17, ymm18, ymmword ptr [r13+r12*4+64]
bw_00208:
  {evex} vpunpcklwd ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
bw_00209:
  {evex} vpunpcklwd ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
bw_00210:
  {evex} vpunpcklwd zmm17, zmm18, zmm31
bw_00211:
  {evex} vpunpcklwd zmm17{k1}, zmm18, zmm31
bw_00212:
  {evex} vpunpcklwd zmm17{k7}{z}, zmm18, zmm31
bw_00213:
  {evex} vpunpcklwd zmm17, zmm18, zmmword ptr [r13+r12*4+64]
bw_00214:
  {evex} vpunpcklwd zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
bw_00215:
  {evex} vpunpcklwd zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
bw_00216:
  {evex} vpunpckhbw xmm17, xmm18, xmm31
bw_00217:
  {evex} vpunpckhbw xmm17{k1}, xmm18, xmm31
bw_00218:
  {evex} vpunpckhbw xmm17{k7}{z}, xmm18, xmm31
bw_00219:
  {evex} vpunpckhbw xmm17, xmm18, xmmword ptr [r13+r12*4+64]
bw_00220:
  {evex} vpunpckhbw xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
bw_00221:
  {evex} vpunpckhbw xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
bw_00222:
  {evex} vpunpckhbw ymm17, ymm18, ymm31
bw_00223:
  {evex} vpunpckhbw ymm17{k1}, ymm18, ymm31
bw_00224:
  {evex} vpunpckhbw ymm17{k7}{z}, ymm18, ymm31
bw_00225:
  {evex} vpunpckhbw ymm17, ymm18, ymmword ptr [r13+r12*4+64]
bw_00226:
  {evex} vpunpckhbw ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
bw_00227:
  {evex} vpunpckhbw ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
bw_00228:
  {evex} vpunpckhbw zmm17, zmm18, zmm31
bw_00229:
  {evex} vpunpckhbw zmm17{k1}, zmm18, zmm31
bw_00230:
  {evex} vpunpckhbw zmm17{k7}{z}, zmm18, zmm31
bw_00231:
  {evex} vpunpckhbw zmm17, zmm18, zmmword ptr [r13+r12*4+64]
bw_00232:
  {evex} vpunpckhbw zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
bw_00233:
  {evex} vpunpckhbw zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
bw_00234:
  {evex} vpunpckhwd xmm17, xmm18, xmm31
bw_00235:
  {evex} vpunpckhwd xmm17{k1}, xmm18, xmm31
bw_00236:
  {evex} vpunpckhwd xmm17{k7}{z}, xmm18, xmm31
bw_00237:
  {evex} vpunpckhwd xmm17, xmm18, xmmword ptr [r13+r12*4+64]
bw_00238:
  {evex} vpunpckhwd xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
bw_00239:
  {evex} vpunpckhwd xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
bw_00240:
  {evex} vpunpckhwd ymm17, ymm18, ymm31
bw_00241:
  {evex} vpunpckhwd ymm17{k1}, ymm18, ymm31
bw_00242:
  {evex} vpunpckhwd ymm17{k7}{z}, ymm18, ymm31
bw_00243:
  {evex} vpunpckhwd ymm17, ymm18, ymmword ptr [r13+r12*4+64]
bw_00244:
  {evex} vpunpckhwd ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
bw_00245:
  {evex} vpunpckhwd ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
bw_00246:
  {evex} vpunpckhwd zmm17, zmm18, zmm31
bw_00247:
  {evex} vpunpckhwd zmm17{k1}, zmm18, zmm31
bw_00248:
  {evex} vpunpckhwd zmm17{k7}{z}, zmm18, zmm31
bw_00249:
  {evex} vpunpckhwd zmm17, zmm18, zmmword ptr [r13+r12*4+64]
bw_00250:
  {evex} vpunpckhwd zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
bw_00251:
  {evex} vpunpckhwd zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
bw_00252:
  {evex} vpshufb xmm17, xmm18, xmm31
bw_00253:
  {evex} vpshufb xmm17{k1}, xmm18, xmm31
bw_00254:
  {evex} vpshufb xmm17{k7}{z}, xmm18, xmm31
bw_00255:
  {evex} vpshufb xmm17, xmm18, xmmword ptr [r13+r12*4+64]
bw_00256:
  {evex} vpshufb xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
bw_00257:
  {evex} vpshufb xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
bw_00258:
  {evex} vpshufb ymm17, ymm18, ymm31
bw_00259:
  {evex} vpshufb ymm17{k1}, ymm18, ymm31
bw_00260:
  {evex} vpshufb ymm17{k7}{z}, ymm18, ymm31
bw_00261:
  {evex} vpshufb ymm17, ymm18, ymmword ptr [r13+r12*4+64]
bw_00262:
  {evex} vpshufb ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
bw_00263:
  {evex} vpshufb ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
bw_00264:
  {evex} vpshufb zmm17, zmm18, zmm31
bw_00265:
  {evex} vpshufb zmm17{k1}, zmm18, zmm31
bw_00266:
  {evex} vpshufb zmm17{k7}{z}, zmm18, zmm31
bw_00267:
  {evex} vpshufb zmm17, zmm18, zmmword ptr [r13+r12*4+64]
bw_00268:
  {evex} vpshufb zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
bw_00269:
  {evex} vpshufb zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
bw_00270:
  {evex} vpmullw xmm0{k3}{z}, xmm11, xmm3
bw_00271:
  {evex} vpmullw xmm7{k3}{z}, xmm18, xmm20
bw_00272:
  {evex} vpmullw xmm15{k3}{z}, xmm26, xmm12
bw_00273:
  {evex} vpmullw xmm16{k3}{z}, xmm27, xmm19
bw_00274:
  {evex} vpmullw xmm23{k3}{z}, xmm2, xmm4
bw_00275:
  {evex} vpmullw xmm31{k3}{z}, xmm10, xmm28
bw_00276:
  {evex} vpmullw ymm0{k3}{z}, ymm11, ymm3
bw_00277:
  {evex} vpmullw ymm7{k3}{z}, ymm18, ymm20
bw_00278:
  {evex} vpmullw ymm15{k3}{z}, ymm26, ymm12
bw_00279:
  {evex} vpmullw ymm16{k3}{z}, ymm27, ymm19
bw_00280:
  {evex} vpmullw ymm23{k3}{z}, ymm2, ymm4
bw_00281:
  {evex} vpmullw ymm31{k3}{z}, ymm10, ymm28
bw_00282:
  {evex} vpmullw zmm0{k3}{z}, zmm11, zmm3
bw_00283:
  {evex} vpmullw zmm7{k3}{z}, zmm18, zmm20
bw_00284:
  {evex} vpmullw zmm15{k3}{z}, zmm26, zmm12
bw_00285:
  {evex} vpmullw zmm16{k3}{z}, zmm27, zmm19
bw_00286:
  {evex} vpmullw zmm23{k3}{z}, zmm2, zmm4
bw_00287:
  {evex} vpmullw zmm31{k3}{z}, zmm10, zmm28
bw_00288:
  {evex} vpmulhw xmm0{k3}{z}, xmm11, xmm3
bw_00289:
  {evex} vpmulhw xmm7{k3}{z}, xmm18, xmm20
bw_00290:
  {evex} vpmulhw xmm15{k3}{z}, xmm26, xmm12
bw_00291:
  {evex} vpmulhw xmm16{k3}{z}, xmm27, xmm19
bw_00292:
  {evex} vpmulhw xmm23{k3}{z}, xmm2, xmm4
bw_00293:
  {evex} vpmulhw xmm31{k3}{z}, xmm10, xmm28
bw_00294:
  {evex} vpmulhw ymm0{k3}{z}, ymm11, ymm3
bw_00295:
  {evex} vpmulhw ymm7{k3}{z}, ymm18, ymm20
bw_00296:
  {evex} vpmulhw ymm15{k3}{z}, ymm26, ymm12
bw_00297:
  {evex} vpmulhw ymm16{k3}{z}, ymm27, ymm19
bw_00298:
  {evex} vpmulhw ymm23{k3}{z}, ymm2, ymm4
bw_00299:
  {evex} vpmulhw ymm31{k3}{z}, ymm10, ymm28
bw_00300:
  {evex} vpmulhw zmm0{k3}{z}, zmm11, zmm3
bw_00301:
  {evex} vpmulhw zmm7{k3}{z}, zmm18, zmm20
bw_00302:
  {evex} vpmulhw zmm15{k3}{z}, zmm26, zmm12
bw_00303:
  {evex} vpmulhw zmm16{k3}{z}, zmm27, zmm19
bw_00304:
  {evex} vpmulhw zmm23{k3}{z}, zmm2, zmm4
bw_00305:
  {evex} vpmulhw zmm31{k3}{z}, zmm10, zmm28
bw_00306:
  {evex} vpmulhuw xmm0{k3}{z}, xmm11, xmm3
bw_00307:
  {evex} vpmulhuw xmm7{k3}{z}, xmm18, xmm20
bw_00308:
  {evex} vpmulhuw xmm15{k3}{z}, xmm26, xmm12
bw_00309:
  {evex} vpmulhuw xmm16{k3}{z}, xmm27, xmm19
bw_00310:
  {evex} vpmulhuw xmm23{k3}{z}, xmm2, xmm4
bw_00311:
  {evex} vpmulhuw xmm31{k3}{z}, xmm10, xmm28
bw_00312:
  {evex} vpmulhuw ymm0{k3}{z}, ymm11, ymm3
bw_00313:
  {evex} vpmulhuw ymm7{k3}{z}, ymm18, ymm20
bw_00314:
  {evex} vpmulhuw ymm15{k3}{z}, ymm26, ymm12
bw_00315:
  {evex} vpmulhuw ymm16{k3}{z}, ymm27, ymm19
bw_00316:
  {evex} vpmulhuw ymm23{k3}{z}, ymm2, ymm4
bw_00317:
  {evex} vpmulhuw ymm31{k3}{z}, ymm10, ymm28
bw_00318:
  {evex} vpmulhuw zmm0{k3}{z}, zmm11, zmm3
bw_00319:
  {evex} vpmulhuw zmm7{k3}{z}, zmm18, zmm20
bw_00320:
  {evex} vpmulhuw zmm15{k3}{z}, zmm26, zmm12
bw_00321:
  {evex} vpmulhuw zmm16{k3}{z}, zmm27, zmm19
bw_00322:
  {evex} vpmulhuw zmm23{k3}{z}, zmm2, zmm4
bw_00323:
  {evex} vpmulhuw zmm31{k3}{z}, zmm10, zmm28
bw_00324:
  {evex} vpmulhrsw xmm0{k3}{z}, xmm11, xmm3
bw_00325:
  {evex} vpmulhrsw xmm7{k3}{z}, xmm18, xmm20
bw_00326:
  {evex} vpmulhrsw xmm15{k3}{z}, xmm26, xmm12
bw_00327:
  {evex} vpmulhrsw xmm16{k3}{z}, xmm27, xmm19
bw_00328:
  {evex} vpmulhrsw xmm23{k3}{z}, xmm2, xmm4
bw_00329:
  {evex} vpmulhrsw xmm31{k3}{z}, xmm10, xmm28
bw_00330:
  {evex} vpmulhrsw ymm0{k3}{z}, ymm11, ymm3
bw_00331:
  {evex} vpmulhrsw ymm7{k3}{z}, ymm18, ymm20
bw_00332:
  {evex} vpmulhrsw ymm15{k3}{z}, ymm26, ymm12
bw_00333:
  {evex} vpmulhrsw ymm16{k3}{z}, ymm27, ymm19
bw_00334:
  {evex} vpmulhrsw ymm23{k3}{z}, ymm2, ymm4
bw_00335:
  {evex} vpmulhrsw ymm31{k3}{z}, ymm10, ymm28
bw_00336:
  {evex} vpmulhrsw zmm0{k3}{z}, zmm11, zmm3
bw_00337:
  {evex} vpmulhrsw zmm7{k3}{z}, zmm18, zmm20
bw_00338:
  {evex} vpmulhrsw zmm15{k3}{z}, zmm26, zmm12
bw_00339:
  {evex} vpmulhrsw zmm16{k3}{z}, zmm27, zmm19
bw_00340:
  {evex} vpmulhrsw zmm23{k3}{z}, zmm2, zmm4
bw_00341:
  {evex} vpmulhrsw zmm31{k3}{z}, zmm10, zmm28
bw_00342:
  {evex} vpmaddwd xmm0{k3}{z}, xmm11, xmm3
bw_00343:
  {evex} vpmaddwd xmm7{k3}{z}, xmm18, xmm20
bw_00344:
  {evex} vpmaddwd xmm15{k3}{z}, xmm26, xmm12
bw_00345:
  {evex} vpmaddwd xmm16{k3}{z}, xmm27, xmm19
bw_00346:
  {evex} vpmaddwd xmm23{k3}{z}, xmm2, xmm4
bw_00347:
  {evex} vpmaddwd xmm31{k3}{z}, xmm10, xmm28
bw_00348:
  {evex} vpmaddwd ymm0{k3}{z}, ymm11, ymm3
bw_00349:
  {evex} vpmaddwd ymm7{k3}{z}, ymm18, ymm20
bw_00350:
  {evex} vpmaddwd ymm15{k3}{z}, ymm26, ymm12
bw_00351:
  {evex} vpmaddwd ymm16{k3}{z}, ymm27, ymm19
bw_00352:
  {evex} vpmaddwd ymm23{k3}{z}, ymm2, ymm4
bw_00353:
  {evex} vpmaddwd ymm31{k3}{z}, ymm10, ymm28
bw_00354:
  {evex} vpmaddwd zmm0{k3}{z}, zmm11, zmm3
bw_00355:
  {evex} vpmaddwd zmm7{k3}{z}, zmm18, zmm20
bw_00356:
  {evex} vpmaddwd zmm15{k3}{z}, zmm26, zmm12
bw_00357:
  {evex} vpmaddwd zmm16{k3}{z}, zmm27, zmm19
bw_00358:
  {evex} vpmaddwd zmm23{k3}{z}, zmm2, zmm4
bw_00359:
  {evex} vpmaddwd zmm31{k3}{z}, zmm10, zmm28
bw_00360:
  {evex} vpmaddubsw xmm0{k3}{z}, xmm11, xmm3
bw_00361:
  {evex} vpmaddubsw xmm7{k3}{z}, xmm18, xmm20
bw_00362:
  {evex} vpmaddubsw xmm15{k3}{z}, xmm26, xmm12
bw_00363:
  {evex} vpmaddubsw xmm16{k3}{z}, xmm27, xmm19
bw_00364:
  {evex} vpmaddubsw xmm23{k3}{z}, xmm2, xmm4
bw_00365:
  {evex} vpmaddubsw xmm31{k3}{z}, xmm10, xmm28
bw_00366:
  {evex} vpmaddubsw ymm0{k3}{z}, ymm11, ymm3
bw_00367:
  {evex} vpmaddubsw ymm7{k3}{z}, ymm18, ymm20
bw_00368:
  {evex} vpmaddubsw ymm15{k3}{z}, ymm26, ymm12
bw_00369:
  {evex} vpmaddubsw ymm16{k3}{z}, ymm27, ymm19
bw_00370:
  {evex} vpmaddubsw ymm23{k3}{z}, ymm2, ymm4
bw_00371:
  {evex} vpmaddubsw ymm31{k3}{z}, ymm10, ymm28
bw_00372:
  {evex} vpmaddubsw zmm0{k3}{z}, zmm11, zmm3
bw_00373:
  {evex} vpmaddubsw zmm7{k3}{z}, zmm18, zmm20
bw_00374:
  {evex} vpmaddubsw zmm15{k3}{z}, zmm26, zmm12
bw_00375:
  {evex} vpmaddubsw zmm16{k3}{z}, zmm27, zmm19
bw_00376:
  {evex} vpmaddubsw zmm23{k3}{z}, zmm2, zmm4
bw_00377:
  {evex} vpmaddubsw zmm31{k3}{z}, zmm10, zmm28
bw_00378:
  {evex} vpacksswb xmm0{k3}{z}, xmm11, xmm3
bw_00379:
  {evex} vpacksswb xmm7{k3}{z}, xmm18, xmm20
bw_00380:
  {evex} vpacksswb xmm15{k3}{z}, xmm26, xmm12
bw_00381:
  {evex} vpacksswb xmm16{k3}{z}, xmm27, xmm19
bw_00382:
  {evex} vpacksswb xmm23{k3}{z}, xmm2, xmm4
bw_00383:
  {evex} vpacksswb xmm31{k3}{z}, xmm10, xmm28
bw_00384:
  {evex} vpacksswb ymm0{k3}{z}, ymm11, ymm3
bw_00385:
  {evex} vpacksswb ymm7{k3}{z}, ymm18, ymm20
bw_00386:
  {evex} vpacksswb ymm15{k3}{z}, ymm26, ymm12
bw_00387:
  {evex} vpacksswb ymm16{k3}{z}, ymm27, ymm19
bw_00388:
  {evex} vpacksswb ymm23{k3}{z}, ymm2, ymm4
bw_00389:
  {evex} vpacksswb ymm31{k3}{z}, ymm10, ymm28
bw_00390:
  {evex} vpacksswb zmm0{k3}{z}, zmm11, zmm3
bw_00391:
  {evex} vpacksswb zmm7{k3}{z}, zmm18, zmm20
bw_00392:
  {evex} vpacksswb zmm15{k3}{z}, zmm26, zmm12
bw_00393:
  {evex} vpacksswb zmm16{k3}{z}, zmm27, zmm19
bw_00394:
  {evex} vpacksswb zmm23{k3}{z}, zmm2, zmm4
bw_00395:
  {evex} vpacksswb zmm31{k3}{z}, zmm10, zmm28
bw_00396:
  {evex} vpackuswb xmm0{k3}{z}, xmm11, xmm3
bw_00397:
  {evex} vpackuswb xmm7{k3}{z}, xmm18, xmm20
bw_00398:
  {evex} vpackuswb xmm15{k3}{z}, xmm26, xmm12
bw_00399:
  {evex} vpackuswb xmm16{k3}{z}, xmm27, xmm19
bw_00400:
  {evex} vpackuswb xmm23{k3}{z}, xmm2, xmm4
bw_00401:
  {evex} vpackuswb xmm31{k3}{z}, xmm10, xmm28
bw_00402:
  {evex} vpackuswb ymm0{k3}{z}, ymm11, ymm3
bw_00403:
  {evex} vpackuswb ymm7{k3}{z}, ymm18, ymm20
bw_00404:
  {evex} vpackuswb ymm15{k3}{z}, ymm26, ymm12
bw_00405:
  {evex} vpackuswb ymm16{k3}{z}, ymm27, ymm19
bw_00406:
  {evex} vpackuswb ymm23{k3}{z}, ymm2, ymm4
bw_00407:
  {evex} vpackuswb ymm31{k3}{z}, ymm10, ymm28
bw_00408:
  {evex} vpackuswb zmm0{k3}{z}, zmm11, zmm3
bw_00409:
  {evex} vpackuswb zmm7{k3}{z}, zmm18, zmm20
bw_00410:
  {evex} vpackuswb zmm15{k3}{z}, zmm26, zmm12
bw_00411:
  {evex} vpackuswb zmm16{k3}{z}, zmm27, zmm19
bw_00412:
  {evex} vpackuswb zmm23{k3}{z}, zmm2, zmm4
bw_00413:
  {evex} vpackuswb zmm31{k3}{z}, zmm10, zmm28
bw_00414:
  {evex} vpackssdw xmm0{k3}{z}, xmm11, xmm3
bw_00415:
  {evex} vpackssdw xmm7{k3}{z}, xmm18, xmm20
bw_00416:
  {evex} vpackssdw xmm15{k3}{z}, xmm26, xmm12
bw_00417:
  {evex} vpackssdw xmm16{k3}{z}, xmm27, xmm19
bw_00418:
  {evex} vpackssdw xmm23{k3}{z}, xmm2, xmm4
bw_00419:
  {evex} vpackssdw xmm31{k3}{z}, xmm10, xmm28
bw_00420:
  {evex} vpackssdw ymm0{k3}{z}, ymm11, ymm3
bw_00421:
  {evex} vpackssdw ymm7{k3}{z}, ymm18, ymm20
bw_00422:
  {evex} vpackssdw ymm15{k3}{z}, ymm26, ymm12
bw_00423:
  {evex} vpackssdw ymm16{k3}{z}, ymm27, ymm19
bw_00424:
  {evex} vpackssdw ymm23{k3}{z}, ymm2, ymm4
bw_00425:
  {evex} vpackssdw ymm31{k3}{z}, ymm10, ymm28
bw_00426:
  {evex} vpackssdw zmm0{k3}{z}, zmm11, zmm3
bw_00427:
  {evex} vpackssdw zmm7{k3}{z}, zmm18, zmm20
bw_00428:
  {evex} vpackssdw zmm15{k3}{z}, zmm26, zmm12
bw_00429:
  {evex} vpackssdw zmm16{k3}{z}, zmm27, zmm19
bw_00430:
  {evex} vpackssdw zmm23{k3}{z}, zmm2, zmm4
bw_00431:
  {evex} vpackssdw zmm31{k3}{z}, zmm10, zmm28
bw_00432:
  {evex} vpackusdw xmm0{k3}{z}, xmm11, xmm3
bw_00433:
  {evex} vpackusdw xmm7{k3}{z}, xmm18, xmm20
bw_00434:
  {evex} vpackusdw xmm15{k3}{z}, xmm26, xmm12
bw_00435:
  {evex} vpackusdw xmm16{k3}{z}, xmm27, xmm19
bw_00436:
  {evex} vpackusdw xmm23{k3}{z}, xmm2, xmm4
bw_00437:
  {evex} vpackusdw xmm31{k3}{z}, xmm10, xmm28
bw_00438:
  {evex} vpackusdw ymm0{k3}{z}, ymm11, ymm3
bw_00439:
  {evex} vpackusdw ymm7{k3}{z}, ymm18, ymm20
bw_00440:
  {evex} vpackusdw ymm15{k3}{z}, ymm26, ymm12
bw_00441:
  {evex} vpackusdw ymm16{k3}{z}, ymm27, ymm19
bw_00442:
  {evex} vpackusdw ymm23{k3}{z}, ymm2, ymm4
bw_00443:
  {evex} vpackusdw ymm31{k3}{z}, ymm10, ymm28
bw_00444:
  {evex} vpackusdw zmm0{k3}{z}, zmm11, zmm3
bw_00445:
  {evex} vpackusdw zmm7{k3}{z}, zmm18, zmm20
bw_00446:
  {evex} vpackusdw zmm15{k3}{z}, zmm26, zmm12
bw_00447:
  {evex} vpackusdw zmm16{k3}{z}, zmm27, zmm19
bw_00448:
  {evex} vpackusdw zmm23{k3}{z}, zmm2, zmm4
bw_00449:
  {evex} vpackusdw zmm31{k3}{z}, zmm10, zmm28
bw_00450:
  {evex} vpunpcklbw xmm0{k3}{z}, xmm11, xmm3
bw_00451:
  {evex} vpunpcklbw xmm7{k3}{z}, xmm18, xmm20
bw_00452:
  {evex} vpunpcklbw xmm15{k3}{z}, xmm26, xmm12
bw_00453:
  {evex} vpunpcklbw xmm16{k3}{z}, xmm27, xmm19
bw_00454:
  {evex} vpunpcklbw xmm23{k3}{z}, xmm2, xmm4
bw_00455:
  {evex} vpunpcklbw xmm31{k3}{z}, xmm10, xmm28
bw_00456:
  {evex} vpunpcklbw ymm0{k3}{z}, ymm11, ymm3
bw_00457:
  {evex} vpunpcklbw ymm7{k3}{z}, ymm18, ymm20
bw_00458:
  {evex} vpunpcklbw ymm15{k3}{z}, ymm26, ymm12
bw_00459:
  {evex} vpunpcklbw ymm16{k3}{z}, ymm27, ymm19
bw_00460:
  {evex} vpunpcklbw ymm23{k3}{z}, ymm2, ymm4
bw_00461:
  {evex} vpunpcklbw ymm31{k3}{z}, ymm10, ymm28
bw_00462:
  {evex} vpunpcklbw zmm0{k3}{z}, zmm11, zmm3
bw_00463:
  {evex} vpunpcklbw zmm7{k3}{z}, zmm18, zmm20
bw_00464:
  {evex} vpunpcklbw zmm15{k3}{z}, zmm26, zmm12
bw_00465:
  {evex} vpunpcklbw zmm16{k3}{z}, zmm27, zmm19
bw_00466:
  {evex} vpunpcklbw zmm23{k3}{z}, zmm2, zmm4
bw_00467:
  {evex} vpunpcklbw zmm31{k3}{z}, zmm10, zmm28
bw_00468:
  {evex} vpunpcklwd xmm0{k3}{z}, xmm11, xmm3
bw_00469:
  {evex} vpunpcklwd xmm7{k3}{z}, xmm18, xmm20
bw_00470:
  {evex} vpunpcklwd xmm15{k3}{z}, xmm26, xmm12
bw_00471:
  {evex} vpunpcklwd xmm16{k3}{z}, xmm27, xmm19
bw_00472:
  {evex} vpunpcklwd xmm23{k3}{z}, xmm2, xmm4
bw_00473:
  {evex} vpunpcklwd xmm31{k3}{z}, xmm10, xmm28
bw_00474:
  {evex} vpunpcklwd ymm0{k3}{z}, ymm11, ymm3
bw_00475:
  {evex} vpunpcklwd ymm7{k3}{z}, ymm18, ymm20
bw_00476:
  {evex} vpunpcklwd ymm15{k3}{z}, ymm26, ymm12
bw_00477:
  {evex} vpunpcklwd ymm16{k3}{z}, ymm27, ymm19
bw_00478:
  {evex} vpunpcklwd ymm23{k3}{z}, ymm2, ymm4
bw_00479:
  {evex} vpunpcklwd ymm31{k3}{z}, ymm10, ymm28
bw_00480:
  {evex} vpunpcklwd zmm0{k3}{z}, zmm11, zmm3
bw_00481:
  {evex} vpunpcklwd zmm7{k3}{z}, zmm18, zmm20
bw_00482:
  {evex} vpunpcklwd zmm15{k3}{z}, zmm26, zmm12
bw_00483:
  {evex} vpunpcklwd zmm16{k3}{z}, zmm27, zmm19
bw_00484:
  {evex} vpunpcklwd zmm23{k3}{z}, zmm2, zmm4
bw_00485:
  {evex} vpunpcklwd zmm31{k3}{z}, zmm10, zmm28
bw_00486:
  {evex} vpunpckhbw xmm0{k3}{z}, xmm11, xmm3
bw_00487:
  {evex} vpunpckhbw xmm7{k3}{z}, xmm18, xmm20
bw_00488:
  {evex} vpunpckhbw xmm15{k3}{z}, xmm26, xmm12
bw_00489:
  {evex} vpunpckhbw xmm16{k3}{z}, xmm27, xmm19
bw_00490:
  {evex} vpunpckhbw xmm23{k3}{z}, xmm2, xmm4
bw_00491:
  {evex} vpunpckhbw xmm31{k3}{z}, xmm10, xmm28
bw_00492:
  {evex} vpunpckhbw ymm0{k3}{z}, ymm11, ymm3
bw_00493:
  {evex} vpunpckhbw ymm7{k3}{z}, ymm18, ymm20
bw_00494:
  {evex} vpunpckhbw ymm15{k3}{z}, ymm26, ymm12
bw_00495:
  {evex} vpunpckhbw ymm16{k3}{z}, ymm27, ymm19
bw_00496:
  {evex} vpunpckhbw ymm23{k3}{z}, ymm2, ymm4
bw_00497:
  {evex} vpunpckhbw ymm31{k3}{z}, ymm10, ymm28
bw_00498:
  {evex} vpunpckhbw zmm0{k3}{z}, zmm11, zmm3
bw_00499:
  {evex} vpunpckhbw zmm7{k3}{z}, zmm18, zmm20
bw_00500:
  {evex} vpunpckhbw zmm15{k3}{z}, zmm26, zmm12
bw_00501:
  {evex} vpunpckhbw zmm16{k3}{z}, zmm27, zmm19
bw_00502:
  {evex} vpunpckhbw zmm23{k3}{z}, zmm2, zmm4
bw_00503:
  {evex} vpunpckhbw zmm31{k3}{z}, zmm10, zmm28
bw_00504:
  {evex} vpunpckhwd xmm0{k3}{z}, xmm11, xmm3
bw_00505:
  {evex} vpunpckhwd xmm7{k3}{z}, xmm18, xmm20
bw_00506:
  {evex} vpunpckhwd xmm15{k3}{z}, xmm26, xmm12
bw_00507:
  {evex} vpunpckhwd xmm16{k3}{z}, xmm27, xmm19
bw_00508:
  {evex} vpunpckhwd xmm23{k3}{z}, xmm2, xmm4
bw_00509:
  {evex} vpunpckhwd xmm31{k3}{z}, xmm10, xmm28
bw_00510:
  {evex} vpunpckhwd ymm0{k3}{z}, ymm11, ymm3
bw_00511:
  {evex} vpunpckhwd ymm7{k3}{z}, ymm18, ymm20
bw_00512:
  {evex} vpunpckhwd ymm15{k3}{z}, ymm26, ymm12
bw_00513:
  {evex} vpunpckhwd ymm16{k3}{z}, ymm27, ymm19
bw_00514:
  {evex} vpunpckhwd ymm23{k3}{z}, ymm2, ymm4
bw_00515:
  {evex} vpunpckhwd ymm31{k3}{z}, ymm10, ymm28
bw_00516:
  {evex} vpunpckhwd zmm0{k3}{z}, zmm11, zmm3
bw_00517:
  {evex} vpunpckhwd zmm7{k3}{z}, zmm18, zmm20
bw_00518:
  {evex} vpunpckhwd zmm15{k3}{z}, zmm26, zmm12
bw_00519:
  {evex} vpunpckhwd zmm16{k3}{z}, zmm27, zmm19
bw_00520:
  {evex} vpunpckhwd zmm23{k3}{z}, zmm2, zmm4
bw_00521:
  {evex} vpunpckhwd zmm31{k3}{z}, zmm10, zmm28
bw_00522:
  {evex} vpshufb xmm0{k3}{z}, xmm11, xmm3
bw_00523:
  {evex} vpshufb xmm7{k3}{z}, xmm18, xmm20
bw_00524:
  {evex} vpshufb xmm15{k3}{z}, xmm26, xmm12
bw_00525:
  {evex} vpshufb xmm16{k3}{z}, xmm27, xmm19
bw_00526:
  {evex} vpshufb xmm23{k3}{z}, xmm2, xmm4
bw_00527:
  {evex} vpshufb xmm31{k3}{z}, xmm10, xmm28
bw_00528:
  {evex} vpshufb ymm0{k3}{z}, ymm11, ymm3
bw_00529:
  {evex} vpshufb ymm7{k3}{z}, ymm18, ymm20
bw_00530:
  {evex} vpshufb ymm15{k3}{z}, ymm26, ymm12
bw_00531:
  {evex} vpshufb ymm16{k3}{z}, ymm27, ymm19
bw_00532:
  {evex} vpshufb ymm23{k3}{z}, ymm2, ymm4
bw_00533:
  {evex} vpshufb ymm31{k3}{z}, ymm10, ymm28
bw_00534:
  {evex} vpshufb zmm0{k3}{z}, zmm11, zmm3
bw_00535:
  {evex} vpshufb zmm7{k3}{z}, zmm18, zmm20
bw_00536:
  {evex} vpshufb zmm15{k3}{z}, zmm26, zmm12
bw_00537:
  {evex} vpshufb zmm16{k3}{z}, zmm27, zmm19
bw_00538:
  {evex} vpshufb zmm23{k3}{z}, zmm2, zmm4
bw_00539:
  {evex} vpshufb zmm31{k3}{z}, zmm10, zmm28
bw_00540:
  {evex} vpmullw xmm17{k1}, xmm18, xmm31
bw_00541:
  {evex} vpmullw xmm17{k7}, xmm18, xmm31
bw_00542:
  {evex} vpmullw xmm17{k1}{z}, xmm18, xmm31
bw_00543:
  {evex} vpmullw xmm17{k7}{z}, xmm18, xmm31
bw_00544:
  {evex} vpmullw xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
bw_00545:
  {evex} vpmullw xmm17{k7}, xmm18, xmmword ptr [r13+r12*4+64]
bw_00546:
  {evex} vpmullw xmm17{k1}{z}, xmm18, xmmword ptr [r13+r12*4+64]
bw_00547:
  {evex} vpmullw xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
bw_00548:
  {evex} vpmullw ymm17{k1}, ymm18, ymm31
bw_00549:
  {evex} vpmullw ymm17{k7}, ymm18, ymm31
bw_00550:
  {evex} vpmullw ymm17{k1}{z}, ymm18, ymm31
bw_00551:
  {evex} vpmullw ymm17{k7}{z}, ymm18, ymm31
bw_00552:
  {evex} vpmullw ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
bw_00553:
  {evex} vpmullw ymm17{k7}, ymm18, ymmword ptr [r13+r12*4+64]
bw_00554:
  {evex} vpmullw ymm17{k1}{z}, ymm18, ymmword ptr [r13+r12*4+64]
bw_00555:
  {evex} vpmullw ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
bw_00556:
  {evex} vpmullw zmm17{k1}, zmm18, zmm31
bw_00557:
  {evex} vpmullw zmm17{k7}, zmm18, zmm31
bw_00558:
  {evex} vpmullw zmm17{k1}{z}, zmm18, zmm31
bw_00559:
  {evex} vpmullw zmm17{k7}{z}, zmm18, zmm31
bw_00560:
  {evex} vpmullw zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
bw_00561:
  {evex} vpmullw zmm17{k7}, zmm18, zmmword ptr [r13+r12*4+64]
bw_00562:
  {evex} vpmullw zmm17{k1}{z}, zmm18, zmmword ptr [r13+r12*4+64]
bw_00563:
  {evex} vpmullw zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
bw_00564:
  {evex} vpmulhw xmm17{k1}, xmm18, xmm31
bw_00565:
  {evex} vpmulhw xmm17{k7}, xmm18, xmm31
bw_00566:
  {evex} vpmulhw xmm17{k1}{z}, xmm18, xmm31
bw_00567:
  {evex} vpmulhw xmm17{k7}{z}, xmm18, xmm31
bw_00568:
  {evex} vpmulhw xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
bw_00569:
  {evex} vpmulhw xmm17{k7}, xmm18, xmmword ptr [r13+r12*4+64]
bw_00570:
  {evex} vpmulhw xmm17{k1}{z}, xmm18, xmmword ptr [r13+r12*4+64]
bw_00571:
  {evex} vpmulhw xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
bw_00572:
  {evex} vpmulhw ymm17{k1}, ymm18, ymm31
bw_00573:
  {evex} vpmulhw ymm17{k7}, ymm18, ymm31
bw_00574:
  {evex} vpmulhw ymm17{k1}{z}, ymm18, ymm31
bw_00575:
  {evex} vpmulhw ymm17{k7}{z}, ymm18, ymm31
bw_00576:
  {evex} vpmulhw ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
bw_00577:
  {evex} vpmulhw ymm17{k7}, ymm18, ymmword ptr [r13+r12*4+64]
bw_00578:
  {evex} vpmulhw ymm17{k1}{z}, ymm18, ymmword ptr [r13+r12*4+64]
bw_00579:
  {evex} vpmulhw ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
bw_00580:
  {evex} vpmulhw zmm17{k1}, zmm18, zmm31
bw_00581:
  {evex} vpmulhw zmm17{k7}, zmm18, zmm31
bw_00582:
  {evex} vpmulhw zmm17{k1}{z}, zmm18, zmm31
bw_00583:
  {evex} vpmulhw zmm17{k7}{z}, zmm18, zmm31
bw_00584:
  {evex} vpmulhw zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
bw_00585:
  {evex} vpmulhw zmm17{k7}, zmm18, zmmword ptr [r13+r12*4+64]
bw_00586:
  {evex} vpmulhw zmm17{k1}{z}, zmm18, zmmword ptr [r13+r12*4+64]
bw_00587:
  {evex} vpmulhw zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
bw_00588:
  {evex} vpmulhuw xmm17{k1}, xmm18, xmm31
bw_00589:
  {evex} vpmulhuw xmm17{k7}, xmm18, xmm31
bw_00590:
  {evex} vpmulhuw xmm17{k1}{z}, xmm18, xmm31
bw_00591:
  {evex} vpmulhuw xmm17{k7}{z}, xmm18, xmm31
bw_00592:
  {evex} vpmulhuw xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
bw_00593:
  {evex} vpmulhuw xmm17{k7}, xmm18, xmmword ptr [r13+r12*4+64]
bw_00594:
  {evex} vpmulhuw xmm17{k1}{z}, xmm18, xmmword ptr [r13+r12*4+64]
bw_00595:
  {evex} vpmulhuw xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
bw_00596:
  {evex} vpmulhuw ymm17{k1}, ymm18, ymm31
bw_00597:
  {evex} vpmulhuw ymm17{k7}, ymm18, ymm31
bw_00598:
  {evex} vpmulhuw ymm17{k1}{z}, ymm18, ymm31
bw_00599:
  {evex} vpmulhuw ymm17{k7}{z}, ymm18, ymm31
bw_00600:
  {evex} vpmulhuw ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
bw_00601:
  {evex} vpmulhuw ymm17{k7}, ymm18, ymmword ptr [r13+r12*4+64]
bw_00602:
  {evex} vpmulhuw ymm17{k1}{z}, ymm18, ymmword ptr [r13+r12*4+64]
bw_00603:
  {evex} vpmulhuw ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
bw_00604:
  {evex} vpmulhuw zmm17{k1}, zmm18, zmm31
bw_00605:
  {evex} vpmulhuw zmm17{k7}, zmm18, zmm31
bw_00606:
  {evex} vpmulhuw zmm17{k1}{z}, zmm18, zmm31
bw_00607:
  {evex} vpmulhuw zmm17{k7}{z}, zmm18, zmm31
bw_00608:
  {evex} vpmulhuw zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
bw_00609:
  {evex} vpmulhuw zmm17{k7}, zmm18, zmmword ptr [r13+r12*4+64]
bw_00610:
  {evex} vpmulhuw zmm17{k1}{z}, zmm18, zmmword ptr [r13+r12*4+64]
bw_00611:
  {evex} vpmulhuw zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
bw_00612:
  {evex} vpmulhrsw xmm17{k1}, xmm18, xmm31
bw_00613:
  {evex} vpmulhrsw xmm17{k7}, xmm18, xmm31
bw_00614:
  {evex} vpmulhrsw xmm17{k1}{z}, xmm18, xmm31
bw_00615:
  {evex} vpmulhrsw xmm17{k7}{z}, xmm18, xmm31
bw_00616:
  {evex} vpmulhrsw xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
bw_00617:
  {evex} vpmulhrsw xmm17{k7}, xmm18, xmmword ptr [r13+r12*4+64]
bw_00618:
  {evex} vpmulhrsw xmm17{k1}{z}, xmm18, xmmword ptr [r13+r12*4+64]
bw_00619:
  {evex} vpmulhrsw xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
bw_00620:
  {evex} vpmulhrsw ymm17{k1}, ymm18, ymm31
bw_00621:
  {evex} vpmulhrsw ymm17{k7}, ymm18, ymm31
bw_00622:
  {evex} vpmulhrsw ymm17{k1}{z}, ymm18, ymm31
bw_00623:
  {evex} vpmulhrsw ymm17{k7}{z}, ymm18, ymm31
bw_00624:
  {evex} vpmulhrsw ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
bw_00625:
  {evex} vpmulhrsw ymm17{k7}, ymm18, ymmword ptr [r13+r12*4+64]
bw_00626:
  {evex} vpmulhrsw ymm17{k1}{z}, ymm18, ymmword ptr [r13+r12*4+64]
bw_00627:
  {evex} vpmulhrsw ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
bw_00628:
  {evex} vpmulhrsw zmm17{k1}, zmm18, zmm31
bw_00629:
  {evex} vpmulhrsw zmm17{k7}, zmm18, zmm31
bw_00630:
  {evex} vpmulhrsw zmm17{k1}{z}, zmm18, zmm31
bw_00631:
  {evex} vpmulhrsw zmm17{k7}{z}, zmm18, zmm31
bw_00632:
  {evex} vpmulhrsw zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
bw_00633:
  {evex} vpmulhrsw zmm17{k7}, zmm18, zmmword ptr [r13+r12*4+64]
bw_00634:
  {evex} vpmulhrsw zmm17{k1}{z}, zmm18, zmmword ptr [r13+r12*4+64]
bw_00635:
  {evex} vpmulhrsw zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
bw_00636:
  {evex} vpmaddwd xmm17{k1}, xmm18, xmm31
bw_00637:
  {evex} vpmaddwd xmm17{k7}, xmm18, xmm31
bw_00638:
  {evex} vpmaddwd xmm17{k1}{z}, xmm18, xmm31
bw_00639:
  {evex} vpmaddwd xmm17{k7}{z}, xmm18, xmm31
bw_00640:
  {evex} vpmaddwd xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
bw_00641:
  {evex} vpmaddwd xmm17{k7}, xmm18, xmmword ptr [r13+r12*4+64]
bw_00642:
  {evex} vpmaddwd xmm17{k1}{z}, xmm18, xmmword ptr [r13+r12*4+64]
bw_00643:
  {evex} vpmaddwd xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
bw_00644:
  {evex} vpmaddwd ymm17{k1}, ymm18, ymm31
bw_00645:
  {evex} vpmaddwd ymm17{k7}, ymm18, ymm31
bw_00646:
  {evex} vpmaddwd ymm17{k1}{z}, ymm18, ymm31
bw_00647:
  {evex} vpmaddwd ymm17{k7}{z}, ymm18, ymm31
bw_00648:
  {evex} vpmaddwd ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
bw_00649:
  {evex} vpmaddwd ymm17{k7}, ymm18, ymmword ptr [r13+r12*4+64]
bw_00650:
  {evex} vpmaddwd ymm17{k1}{z}, ymm18, ymmword ptr [r13+r12*4+64]
bw_00651:
  {evex} vpmaddwd ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
bw_00652:
  {evex} vpmaddwd zmm17{k1}, zmm18, zmm31
bw_00653:
  {evex} vpmaddwd zmm17{k7}, zmm18, zmm31
bw_00654:
  {evex} vpmaddwd zmm17{k1}{z}, zmm18, zmm31
bw_00655:
  {evex} vpmaddwd zmm17{k7}{z}, zmm18, zmm31
bw_00656:
  {evex} vpmaddwd zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
bw_00657:
  {evex} vpmaddwd zmm17{k7}, zmm18, zmmword ptr [r13+r12*4+64]
bw_00658:
  {evex} vpmaddwd zmm17{k1}{z}, zmm18, zmmword ptr [r13+r12*4+64]
bw_00659:
  {evex} vpmaddwd zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
bw_00660:
  {evex} vpmaddubsw xmm17{k1}, xmm18, xmm31
bw_00661:
  {evex} vpmaddubsw xmm17{k7}, xmm18, xmm31
bw_00662:
  {evex} vpmaddubsw xmm17{k1}{z}, xmm18, xmm31
bw_00663:
  {evex} vpmaddubsw xmm17{k7}{z}, xmm18, xmm31
bw_00664:
  {evex} vpmaddubsw xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
bw_00665:
  {evex} vpmaddubsw xmm17{k7}, xmm18, xmmword ptr [r13+r12*4+64]
bw_00666:
  {evex} vpmaddubsw xmm17{k1}{z}, xmm18, xmmword ptr [r13+r12*4+64]
bw_00667:
  {evex} vpmaddubsw xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
bw_00668:
  {evex} vpmaddubsw ymm17{k1}, ymm18, ymm31
bw_00669:
  {evex} vpmaddubsw ymm17{k7}, ymm18, ymm31
bw_00670:
  {evex} vpmaddubsw ymm17{k1}{z}, ymm18, ymm31
bw_00671:
  {evex} vpmaddubsw ymm17{k7}{z}, ymm18, ymm31
bw_00672:
  {evex} vpmaddubsw ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
bw_00673:
  {evex} vpmaddubsw ymm17{k7}, ymm18, ymmword ptr [r13+r12*4+64]
bw_00674:
  {evex} vpmaddubsw ymm17{k1}{z}, ymm18, ymmword ptr [r13+r12*4+64]
bw_00675:
  {evex} vpmaddubsw ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
bw_00676:
  {evex} vpmaddubsw zmm17{k1}, zmm18, zmm31
bw_00677:
  {evex} vpmaddubsw zmm17{k7}, zmm18, zmm31
bw_00678:
  {evex} vpmaddubsw zmm17{k1}{z}, zmm18, zmm31
bw_00679:
  {evex} vpmaddubsw zmm17{k7}{z}, zmm18, zmm31
bw_00680:
  {evex} vpmaddubsw zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
bw_00681:
  {evex} vpmaddubsw zmm17{k7}, zmm18, zmmword ptr [r13+r12*4+64]
bw_00682:
  {evex} vpmaddubsw zmm17{k1}{z}, zmm18, zmmword ptr [r13+r12*4+64]
bw_00683:
  {evex} vpmaddubsw zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
bw_00684:
  {evex} vpacksswb xmm17{k1}, xmm18, xmm31
bw_00685:
  {evex} vpacksswb xmm17{k7}, xmm18, xmm31
bw_00686:
  {evex} vpacksswb xmm17{k1}{z}, xmm18, xmm31
bw_00687:
  {evex} vpacksswb xmm17{k7}{z}, xmm18, xmm31
bw_00688:
  {evex} vpacksswb xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
bw_00689:
  {evex} vpacksswb xmm17{k7}, xmm18, xmmword ptr [r13+r12*4+64]
bw_00690:
  {evex} vpacksswb xmm17{k1}{z}, xmm18, xmmword ptr [r13+r12*4+64]
bw_00691:
  {evex} vpacksswb xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
bw_00692:
  {evex} vpacksswb ymm17{k1}, ymm18, ymm31
bw_00693:
  {evex} vpacksswb ymm17{k7}, ymm18, ymm31
bw_00694:
  {evex} vpacksswb ymm17{k1}{z}, ymm18, ymm31
bw_00695:
  {evex} vpacksswb ymm17{k7}{z}, ymm18, ymm31
bw_00696:
  {evex} vpacksswb ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
bw_00697:
  {evex} vpacksswb ymm17{k7}, ymm18, ymmword ptr [r13+r12*4+64]
bw_00698:
  {evex} vpacksswb ymm17{k1}{z}, ymm18, ymmword ptr [r13+r12*4+64]
bw_00699:
  {evex} vpacksswb ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
bw_00700:
  {evex} vpacksswb zmm17{k1}, zmm18, zmm31
bw_00701:
  {evex} vpacksswb zmm17{k7}, zmm18, zmm31
bw_00702:
  {evex} vpacksswb zmm17{k1}{z}, zmm18, zmm31
bw_00703:
  {evex} vpacksswb zmm17{k7}{z}, zmm18, zmm31
bw_00704:
  {evex} vpacksswb zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
bw_00705:
  {evex} vpacksswb zmm17{k7}, zmm18, zmmword ptr [r13+r12*4+64]
bw_00706:
  {evex} vpacksswb zmm17{k1}{z}, zmm18, zmmword ptr [r13+r12*4+64]
bw_00707:
  {evex} vpacksswb zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
bw_00708:
  {evex} vpackuswb xmm17{k1}, xmm18, xmm31
bw_00709:
  {evex} vpackuswb xmm17{k7}, xmm18, xmm31
bw_00710:
  {evex} vpackuswb xmm17{k1}{z}, xmm18, xmm31
bw_00711:
  {evex} vpackuswb xmm17{k7}{z}, xmm18, xmm31
bw_00712:
  {evex} vpackuswb xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
bw_00713:
  {evex} vpackuswb xmm17{k7}, xmm18, xmmword ptr [r13+r12*4+64]
bw_00714:
  {evex} vpackuswb xmm17{k1}{z}, xmm18, xmmword ptr [r13+r12*4+64]
bw_00715:
  {evex} vpackuswb xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
bw_00716:
  {evex} vpackuswb ymm17{k1}, ymm18, ymm31
bw_00717:
  {evex} vpackuswb ymm17{k7}, ymm18, ymm31
bw_00718:
  {evex} vpackuswb ymm17{k1}{z}, ymm18, ymm31
bw_00719:
  {evex} vpackuswb ymm17{k7}{z}, ymm18, ymm31
bw_00720:
  {evex} vpackuswb ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
bw_00721:
  {evex} vpackuswb ymm17{k7}, ymm18, ymmword ptr [r13+r12*4+64]
bw_00722:
  {evex} vpackuswb ymm17{k1}{z}, ymm18, ymmword ptr [r13+r12*4+64]
bw_00723:
  {evex} vpackuswb ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
bw_00724:
  {evex} vpackuswb zmm17{k1}, zmm18, zmm31
bw_00725:
  {evex} vpackuswb zmm17{k7}, zmm18, zmm31
bw_00726:
  {evex} vpackuswb zmm17{k1}{z}, zmm18, zmm31
bw_00727:
  {evex} vpackuswb zmm17{k7}{z}, zmm18, zmm31
bw_00728:
  {evex} vpackuswb zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
bw_00729:
  {evex} vpackuswb zmm17{k7}, zmm18, zmmword ptr [r13+r12*4+64]
bw_00730:
  {evex} vpackuswb zmm17{k1}{z}, zmm18, zmmword ptr [r13+r12*4+64]
bw_00731:
  {evex} vpackuswb zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
bw_00732:
  {evex} vpackssdw xmm17{k1}, xmm18, xmm31
bw_00733:
  {evex} vpackssdw xmm17{k7}, xmm18, xmm31
bw_00734:
  {evex} vpackssdw xmm17{k1}{z}, xmm18, xmm31
bw_00735:
  {evex} vpackssdw xmm17{k7}{z}, xmm18, xmm31
bw_00736:
  {evex} vpackssdw xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
bw_00737:
  {evex} vpackssdw xmm17{k7}, xmm18, xmmword ptr [r13+r12*4+64]
bw_00738:
  {evex} vpackssdw xmm17{k1}{z}, xmm18, xmmword ptr [r13+r12*4+64]
bw_00739:
  {evex} vpackssdw xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
bw_00740:
  {evex} vpackssdw ymm17{k1}, ymm18, ymm31
bw_00741:
  {evex} vpackssdw ymm17{k7}, ymm18, ymm31
bw_00742:
  {evex} vpackssdw ymm17{k1}{z}, ymm18, ymm31
bw_00743:
  {evex} vpackssdw ymm17{k7}{z}, ymm18, ymm31
bw_00744:
  {evex} vpackssdw ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
bw_00745:
  {evex} vpackssdw ymm17{k7}, ymm18, ymmword ptr [r13+r12*4+64]
bw_00746:
  {evex} vpackssdw ymm17{k1}{z}, ymm18, ymmword ptr [r13+r12*4+64]
bw_00747:
  {evex} vpackssdw ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
bw_00748:
  {evex} vpackssdw zmm17{k1}, zmm18, zmm31
bw_00749:
  {evex} vpackssdw zmm17{k7}, zmm18, zmm31
bw_00750:
  {evex} vpackssdw zmm17{k1}{z}, zmm18, zmm31
bw_00751:
  {evex} vpackssdw zmm17{k7}{z}, zmm18, zmm31
bw_00752:
  {evex} vpackssdw zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
bw_00753:
  {evex} vpackssdw zmm17{k7}, zmm18, zmmword ptr [r13+r12*4+64]
bw_00754:
  {evex} vpackssdw zmm17{k1}{z}, zmm18, zmmword ptr [r13+r12*4+64]
bw_00755:
  {evex} vpackssdw zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
bw_00756:
  {evex} vpackusdw xmm17{k1}, xmm18, xmm31
bw_00757:
  {evex} vpackusdw xmm17{k7}, xmm18, xmm31
bw_00758:
  {evex} vpackusdw xmm17{k1}{z}, xmm18, xmm31
bw_00759:
  {evex} vpackusdw xmm17{k7}{z}, xmm18, xmm31
bw_00760:
  {evex} vpackusdw xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
bw_00761:
  {evex} vpackusdw xmm17{k7}, xmm18, xmmword ptr [r13+r12*4+64]
bw_00762:
  {evex} vpackusdw xmm17{k1}{z}, xmm18, xmmword ptr [r13+r12*4+64]
bw_00763:
  {evex} vpackusdw xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
bw_00764:
  {evex} vpackusdw ymm17{k1}, ymm18, ymm31
bw_00765:
  {evex} vpackusdw ymm17{k7}, ymm18, ymm31
bw_00766:
  {evex} vpackusdw ymm17{k1}{z}, ymm18, ymm31
bw_00767:
  {evex} vpackusdw ymm17{k7}{z}, ymm18, ymm31
bw_00768:
  {evex} vpackusdw ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
bw_00769:
  {evex} vpackusdw ymm17{k7}, ymm18, ymmword ptr [r13+r12*4+64]
bw_00770:
  {evex} vpackusdw ymm17{k1}{z}, ymm18, ymmword ptr [r13+r12*4+64]
bw_00771:
  {evex} vpackusdw ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
bw_00772:
  {evex} vpackusdw zmm17{k1}, zmm18, zmm31
bw_00773:
  {evex} vpackusdw zmm17{k7}, zmm18, zmm31
bw_00774:
  {evex} vpackusdw zmm17{k1}{z}, zmm18, zmm31
bw_00775:
  {evex} vpackusdw zmm17{k7}{z}, zmm18, zmm31
bw_00776:
  {evex} vpackusdw zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
bw_00777:
  {evex} vpackusdw zmm17{k7}, zmm18, zmmword ptr [r13+r12*4+64]
bw_00778:
  {evex} vpackusdw zmm17{k1}{z}, zmm18, zmmword ptr [r13+r12*4+64]
bw_00779:
  {evex} vpackusdw zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
bw_00780:
  {evex} vpunpcklbw xmm17{k1}, xmm18, xmm31
bw_00781:
  {evex} vpunpcklbw xmm17{k7}, xmm18, xmm31
bw_00782:
  {evex} vpunpcklbw xmm17{k1}{z}, xmm18, xmm31
bw_00783:
  {evex} vpunpcklbw xmm17{k7}{z}, xmm18, xmm31
bw_00784:
  {evex} vpunpcklbw xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
bw_00785:
  {evex} vpunpcklbw xmm17{k7}, xmm18, xmmword ptr [r13+r12*4+64]
bw_00786:
  {evex} vpunpcklbw xmm17{k1}{z}, xmm18, xmmword ptr [r13+r12*4+64]
bw_00787:
  {evex} vpunpcklbw xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
bw_00788:
  {evex} vpunpcklbw ymm17{k1}, ymm18, ymm31
bw_00789:
  {evex} vpunpcklbw ymm17{k7}, ymm18, ymm31
bw_00790:
  {evex} vpunpcklbw ymm17{k1}{z}, ymm18, ymm31
bw_00791:
  {evex} vpunpcklbw ymm17{k7}{z}, ymm18, ymm31
bw_00792:
  {evex} vpunpcklbw ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
bw_00793:
  {evex} vpunpcklbw ymm17{k7}, ymm18, ymmword ptr [r13+r12*4+64]
bw_00794:
  {evex} vpunpcklbw ymm17{k1}{z}, ymm18, ymmword ptr [r13+r12*4+64]
bw_00795:
  {evex} vpunpcklbw ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
bw_00796:
  {evex} vpunpcklbw zmm17{k1}, zmm18, zmm31
bw_00797:
  {evex} vpunpcklbw zmm17{k7}, zmm18, zmm31
bw_00798:
  {evex} vpunpcklbw zmm17{k1}{z}, zmm18, zmm31
bw_00799:
  {evex} vpunpcklbw zmm17{k7}{z}, zmm18, zmm31
bw_00800:
  {evex} vpunpcklbw zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
bw_00801:
  {evex} vpunpcklbw zmm17{k7}, zmm18, zmmword ptr [r13+r12*4+64]
bw_00802:
  {evex} vpunpcklbw zmm17{k1}{z}, zmm18, zmmword ptr [r13+r12*4+64]
bw_00803:
  {evex} vpunpcklbw zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
bw_00804:
  {evex} vpunpcklwd xmm17{k1}, xmm18, xmm31
bw_00805:
  {evex} vpunpcklwd xmm17{k7}, xmm18, xmm31
bw_00806:
  {evex} vpunpcklwd xmm17{k1}{z}, xmm18, xmm31
bw_00807:
  {evex} vpunpcklwd xmm17{k7}{z}, xmm18, xmm31
bw_00808:
  {evex} vpunpcklwd xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
bw_00809:
  {evex} vpunpcklwd xmm17{k7}, xmm18, xmmword ptr [r13+r12*4+64]
bw_00810:
  {evex} vpunpcklwd xmm17{k1}{z}, xmm18, xmmword ptr [r13+r12*4+64]
bw_00811:
  {evex} vpunpcklwd xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
bw_00812:
  {evex} vpunpcklwd ymm17{k1}, ymm18, ymm31
bw_00813:
  {evex} vpunpcklwd ymm17{k7}, ymm18, ymm31
bw_00814:
  {evex} vpunpcklwd ymm17{k1}{z}, ymm18, ymm31
bw_00815:
  {evex} vpunpcklwd ymm17{k7}{z}, ymm18, ymm31
bw_00816:
  {evex} vpunpcklwd ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
bw_00817:
  {evex} vpunpcklwd ymm17{k7}, ymm18, ymmword ptr [r13+r12*4+64]
bw_00818:
  {evex} vpunpcklwd ymm17{k1}{z}, ymm18, ymmword ptr [r13+r12*4+64]
bw_00819:
  {evex} vpunpcklwd ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
bw_00820:
  {evex} vpunpcklwd zmm17{k1}, zmm18, zmm31
bw_00821:
  {evex} vpunpcklwd zmm17{k7}, zmm18, zmm31
bw_00822:
  {evex} vpunpcklwd zmm17{k1}{z}, zmm18, zmm31
bw_00823:
  {evex} vpunpcklwd zmm17{k7}{z}, zmm18, zmm31
bw_00824:
  {evex} vpunpcklwd zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
bw_00825:
  {evex} vpunpcklwd zmm17{k7}, zmm18, zmmword ptr [r13+r12*4+64]
bw_00826:
  {evex} vpunpcklwd zmm17{k1}{z}, zmm18, zmmword ptr [r13+r12*4+64]
bw_00827:
  {evex} vpunpcklwd zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
bw_00828:
  {evex} vpunpckhbw xmm17{k1}, xmm18, xmm31
bw_00829:
  {evex} vpunpckhbw xmm17{k7}, xmm18, xmm31
bw_00830:
  {evex} vpunpckhbw xmm17{k1}{z}, xmm18, xmm31
bw_00831:
  {evex} vpunpckhbw xmm17{k7}{z}, xmm18, xmm31
bw_00832:
  {evex} vpunpckhbw xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
bw_00833:
  {evex} vpunpckhbw xmm17{k7}, xmm18, xmmword ptr [r13+r12*4+64]
bw_00834:
  {evex} vpunpckhbw xmm17{k1}{z}, xmm18, xmmword ptr [r13+r12*4+64]
bw_00835:
  {evex} vpunpckhbw xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
bw_00836:
  {evex} vpunpckhbw ymm17{k1}, ymm18, ymm31
bw_00837:
  {evex} vpunpckhbw ymm17{k7}, ymm18, ymm31
bw_00838:
  {evex} vpunpckhbw ymm17{k1}{z}, ymm18, ymm31
bw_00839:
  {evex} vpunpckhbw ymm17{k7}{z}, ymm18, ymm31
bw_00840:
  {evex} vpunpckhbw ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
bw_00841:
  {evex} vpunpckhbw ymm17{k7}, ymm18, ymmword ptr [r13+r12*4+64]
bw_00842:
  {evex} vpunpckhbw ymm17{k1}{z}, ymm18, ymmword ptr [r13+r12*4+64]
bw_00843:
  {evex} vpunpckhbw ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
bw_00844:
  {evex} vpunpckhbw zmm17{k1}, zmm18, zmm31
bw_00845:
  {evex} vpunpckhbw zmm17{k7}, zmm18, zmm31
bw_00846:
  {evex} vpunpckhbw zmm17{k1}{z}, zmm18, zmm31
bw_00847:
  {evex} vpunpckhbw zmm17{k7}{z}, zmm18, zmm31
bw_00848:
  {evex} vpunpckhbw zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
bw_00849:
  {evex} vpunpckhbw zmm17{k7}, zmm18, zmmword ptr [r13+r12*4+64]
bw_00850:
  {evex} vpunpckhbw zmm17{k1}{z}, zmm18, zmmword ptr [r13+r12*4+64]
bw_00851:
  {evex} vpunpckhbw zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
bw_00852:
  {evex} vpunpckhwd xmm17{k1}, xmm18, xmm31
bw_00853:
  {evex} vpunpckhwd xmm17{k7}, xmm18, xmm31
bw_00854:
  {evex} vpunpckhwd xmm17{k1}{z}, xmm18, xmm31
bw_00855:
  {evex} vpunpckhwd xmm17{k7}{z}, xmm18, xmm31
bw_00856:
  {evex} vpunpckhwd xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
bw_00857:
  {evex} vpunpckhwd xmm17{k7}, xmm18, xmmword ptr [r13+r12*4+64]
bw_00858:
  {evex} vpunpckhwd xmm17{k1}{z}, xmm18, xmmword ptr [r13+r12*4+64]
bw_00859:
  {evex} vpunpckhwd xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
bw_00860:
  {evex} vpunpckhwd ymm17{k1}, ymm18, ymm31
bw_00861:
  {evex} vpunpckhwd ymm17{k7}, ymm18, ymm31
bw_00862:
  {evex} vpunpckhwd ymm17{k1}{z}, ymm18, ymm31
bw_00863:
  {evex} vpunpckhwd ymm17{k7}{z}, ymm18, ymm31
bw_00864:
  {evex} vpunpckhwd ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
bw_00865:
  {evex} vpunpckhwd ymm17{k7}, ymm18, ymmword ptr [r13+r12*4+64]
bw_00866:
  {evex} vpunpckhwd ymm17{k1}{z}, ymm18, ymmword ptr [r13+r12*4+64]
bw_00867:
  {evex} vpunpckhwd ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
bw_00868:
  {evex} vpunpckhwd zmm17{k1}, zmm18, zmm31
bw_00869:
  {evex} vpunpckhwd zmm17{k7}, zmm18, zmm31
bw_00870:
  {evex} vpunpckhwd zmm17{k1}{z}, zmm18, zmm31
bw_00871:
  {evex} vpunpckhwd zmm17{k7}{z}, zmm18, zmm31
bw_00872:
  {evex} vpunpckhwd zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
bw_00873:
  {evex} vpunpckhwd zmm17{k7}, zmm18, zmmword ptr [r13+r12*4+64]
bw_00874:
  {evex} vpunpckhwd zmm17{k1}{z}, zmm18, zmmword ptr [r13+r12*4+64]
bw_00875:
  {evex} vpunpckhwd zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
bw_00876:
  {evex} vpshufb xmm17{k1}, xmm18, xmm31
bw_00877:
  {evex} vpshufb xmm17{k7}, xmm18, xmm31
bw_00878:
  {evex} vpshufb xmm17{k1}{z}, xmm18, xmm31
bw_00879:
  {evex} vpshufb xmm17{k7}{z}, xmm18, xmm31
bw_00880:
  {evex} vpshufb xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
bw_00881:
  {evex} vpshufb xmm17{k7}, xmm18, xmmword ptr [r13+r12*4+64]
bw_00882:
  {evex} vpshufb xmm17{k1}{z}, xmm18, xmmword ptr [r13+r12*4+64]
bw_00883:
  {evex} vpshufb xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
bw_00884:
  {evex} vpshufb ymm17{k1}, ymm18, ymm31
bw_00885:
  {evex} vpshufb ymm17{k7}, ymm18, ymm31
bw_00886:
  {evex} vpshufb ymm17{k1}{z}, ymm18, ymm31
bw_00887:
  {evex} vpshufb ymm17{k7}{z}, ymm18, ymm31
bw_00888:
  {evex} vpshufb ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
bw_00889:
  {evex} vpshufb ymm17{k7}, ymm18, ymmword ptr [r13+r12*4+64]
bw_00890:
  {evex} vpshufb ymm17{k1}{z}, ymm18, ymmword ptr [r13+r12*4+64]
bw_00891:
  {evex} vpshufb ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
bw_00892:
  {evex} vpshufb zmm17{k1}, zmm18, zmm31
bw_00893:
  {evex} vpshufb zmm17{k7}, zmm18, zmm31
bw_00894:
  {evex} vpshufb zmm17{k1}{z}, zmm18, zmm31
bw_00895:
  {evex} vpshufb zmm17{k7}{z}, zmm18, zmm31
bw_00896:
  {evex} vpshufb zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
bw_00897:
  {evex} vpshufb zmm17{k7}, zmm18, zmmword ptr [r13+r12*4+64]
bw_00898:
  {evex} vpshufb zmm17{k1}{z}, zmm18, zmmword ptr [r13+r12*4+64]
bw_00899:
  {evex} vpshufb zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
bw_00900:
  {evex} vpmullw xmm17{k3}{z}, xmm18, xmmword ptr [r13-2064]
bw_00901:
  {evex} vpmullw xmm17{k3}{z}, xmm18, xmmword ptr [r13-2048]
bw_00902:
  {evex} vpmullw xmm17{k3}{z}, xmm18, xmmword ptr [r13+2032]
bw_00903:
  {evex} vpmullw xmm17{k3}{z}, xmm18, xmmword ptr [r13+2048]
bw_00904:
  {evex} vpmullw xmm17{k3}{z}, xmm18, xmmword ptr [r13+17]
bw_00905:
  {evex} vpmullw xmm17{k3}{z}, xmm18, xmmword ptr [r13-17]
bw_00906:
  {evex} vpmullw ymm17{k3}{z}, ymm18, ymmword ptr [r13-4128]
bw_00907:
  {evex} vpmullw ymm17{k3}{z}, ymm18, ymmword ptr [r13-4096]
bw_00908:
  {evex} vpmullw ymm17{k3}{z}, ymm18, ymmword ptr [r13+4064]
bw_00909:
  {evex} vpmullw ymm17{k3}{z}, ymm18, ymmword ptr [r13+4096]
bw_00910:
  {evex} vpmullw ymm17{k3}{z}, ymm18, ymmword ptr [r13+33]
bw_00911:
  {evex} vpmullw ymm17{k3}{z}, ymm18, ymmword ptr [r13-33]
bw_00912:
  {evex} vpmullw zmm17{k3}{z}, zmm18, zmmword ptr [r13-8256]
bw_00913:
  {evex} vpmullw zmm17{k3}{z}, zmm18, zmmword ptr [r13-8192]
bw_00914:
  {evex} vpmullw zmm17{k3}{z}, zmm18, zmmword ptr [r13+8128]
bw_00915:
  {evex} vpmullw zmm17{k3}{z}, zmm18, zmmword ptr [r13+8192]
bw_00916:
  {evex} vpmullw zmm17{k3}{z}, zmm18, zmmword ptr [r13+65]
bw_00917:
  {evex} vpmullw zmm17{k3}{z}, zmm18, zmmword ptr [r13-65]
bw_00918:
  {evex} vpmulhw xmm17{k3}{z}, xmm18, xmmword ptr [r13-2064]
bw_00919:
  {evex} vpmulhw xmm17{k3}{z}, xmm18, xmmword ptr [r13-2048]
bw_00920:
  {evex} vpmulhw xmm17{k3}{z}, xmm18, xmmword ptr [r13+2032]
bw_00921:
  {evex} vpmulhw xmm17{k3}{z}, xmm18, xmmword ptr [r13+2048]
bw_00922:
  {evex} vpmulhw xmm17{k3}{z}, xmm18, xmmword ptr [r13+17]
bw_00923:
  {evex} vpmulhw xmm17{k3}{z}, xmm18, xmmword ptr [r13-17]
bw_00924:
  {evex} vpmulhw ymm17{k3}{z}, ymm18, ymmword ptr [r13-4128]
bw_00925:
  {evex} vpmulhw ymm17{k3}{z}, ymm18, ymmword ptr [r13-4096]
bw_00926:
  {evex} vpmulhw ymm17{k3}{z}, ymm18, ymmword ptr [r13+4064]
bw_00927:
  {evex} vpmulhw ymm17{k3}{z}, ymm18, ymmword ptr [r13+4096]
bw_00928:
  {evex} vpmulhw ymm17{k3}{z}, ymm18, ymmword ptr [r13+33]
bw_00929:
  {evex} vpmulhw ymm17{k3}{z}, ymm18, ymmword ptr [r13-33]
bw_00930:
  {evex} vpmulhw zmm17{k3}{z}, zmm18, zmmword ptr [r13-8256]
bw_00931:
  {evex} vpmulhw zmm17{k3}{z}, zmm18, zmmword ptr [r13-8192]
bw_00932:
  {evex} vpmulhw zmm17{k3}{z}, zmm18, zmmword ptr [r13+8128]
bw_00933:
  {evex} vpmulhw zmm17{k3}{z}, zmm18, zmmword ptr [r13+8192]
bw_00934:
  {evex} vpmulhw zmm17{k3}{z}, zmm18, zmmword ptr [r13+65]
bw_00935:
  {evex} vpmulhw zmm17{k3}{z}, zmm18, zmmword ptr [r13-65]
bw_00936:
  {evex} vpmulhuw xmm17{k3}{z}, xmm18, xmmword ptr [r13-2064]
bw_00937:
  {evex} vpmulhuw xmm17{k3}{z}, xmm18, xmmword ptr [r13-2048]
bw_00938:
  {evex} vpmulhuw xmm17{k3}{z}, xmm18, xmmword ptr [r13+2032]
bw_00939:
  {evex} vpmulhuw xmm17{k3}{z}, xmm18, xmmword ptr [r13+2048]
bw_00940:
  {evex} vpmulhuw xmm17{k3}{z}, xmm18, xmmword ptr [r13+17]
bw_00941:
  {evex} vpmulhuw xmm17{k3}{z}, xmm18, xmmword ptr [r13-17]
bw_00942:
  {evex} vpmulhuw ymm17{k3}{z}, ymm18, ymmword ptr [r13-4128]
bw_00943:
  {evex} vpmulhuw ymm17{k3}{z}, ymm18, ymmword ptr [r13-4096]
bw_00944:
  {evex} vpmulhuw ymm17{k3}{z}, ymm18, ymmword ptr [r13+4064]
bw_00945:
  {evex} vpmulhuw ymm17{k3}{z}, ymm18, ymmword ptr [r13+4096]
bw_00946:
  {evex} vpmulhuw ymm17{k3}{z}, ymm18, ymmword ptr [r13+33]
bw_00947:
  {evex} vpmulhuw ymm17{k3}{z}, ymm18, ymmword ptr [r13-33]
bw_00948:
  {evex} vpmulhuw zmm17{k3}{z}, zmm18, zmmword ptr [r13-8256]
bw_00949:
  {evex} vpmulhuw zmm17{k3}{z}, zmm18, zmmword ptr [r13-8192]
bw_00950:
  {evex} vpmulhuw zmm17{k3}{z}, zmm18, zmmword ptr [r13+8128]
bw_00951:
  {evex} vpmulhuw zmm17{k3}{z}, zmm18, zmmword ptr [r13+8192]
bw_00952:
  {evex} vpmulhuw zmm17{k3}{z}, zmm18, zmmword ptr [r13+65]
bw_00953:
  {evex} vpmulhuw zmm17{k3}{z}, zmm18, zmmword ptr [r13-65]
bw_00954:
  {evex} vpmulhrsw xmm17{k3}{z}, xmm18, xmmword ptr [r13-2064]
bw_00955:
  {evex} vpmulhrsw xmm17{k3}{z}, xmm18, xmmword ptr [r13-2048]
bw_00956:
  {evex} vpmulhrsw xmm17{k3}{z}, xmm18, xmmword ptr [r13+2032]
bw_00957:
  {evex} vpmulhrsw xmm17{k3}{z}, xmm18, xmmword ptr [r13+2048]
bw_00958:
  {evex} vpmulhrsw xmm17{k3}{z}, xmm18, xmmword ptr [r13+17]
bw_00959:
  {evex} vpmulhrsw xmm17{k3}{z}, xmm18, xmmword ptr [r13-17]
bw_00960:
  {evex} vpmulhrsw ymm17{k3}{z}, ymm18, ymmword ptr [r13-4128]
bw_00961:
  {evex} vpmulhrsw ymm17{k3}{z}, ymm18, ymmword ptr [r13-4096]
bw_00962:
  {evex} vpmulhrsw ymm17{k3}{z}, ymm18, ymmword ptr [r13+4064]
bw_00963:
  {evex} vpmulhrsw ymm17{k3}{z}, ymm18, ymmword ptr [r13+4096]
bw_00964:
  {evex} vpmulhrsw ymm17{k3}{z}, ymm18, ymmword ptr [r13+33]
bw_00965:
  {evex} vpmulhrsw ymm17{k3}{z}, ymm18, ymmword ptr [r13-33]
bw_00966:
  {evex} vpmulhrsw zmm17{k3}{z}, zmm18, zmmword ptr [r13-8256]
bw_00967:
  {evex} vpmulhrsw zmm17{k3}{z}, zmm18, zmmword ptr [r13-8192]
bw_00968:
  {evex} vpmulhrsw zmm17{k3}{z}, zmm18, zmmword ptr [r13+8128]
bw_00969:
  {evex} vpmulhrsw zmm17{k3}{z}, zmm18, zmmword ptr [r13+8192]
bw_00970:
  {evex} vpmulhrsw zmm17{k3}{z}, zmm18, zmmword ptr [r13+65]
bw_00971:
  {evex} vpmulhrsw zmm17{k3}{z}, zmm18, zmmword ptr [r13-65]
bw_00972:
  {evex} vpmaddwd xmm17{k3}{z}, xmm18, xmmword ptr [r13-2064]
bw_00973:
  {evex} vpmaddwd xmm17{k3}{z}, xmm18, xmmword ptr [r13-2048]
bw_00974:
  {evex} vpmaddwd xmm17{k3}{z}, xmm18, xmmword ptr [r13+2032]
bw_00975:
  {evex} vpmaddwd xmm17{k3}{z}, xmm18, xmmword ptr [r13+2048]
bw_00976:
  {evex} vpmaddwd xmm17{k3}{z}, xmm18, xmmword ptr [r13+17]
bw_00977:
  {evex} vpmaddwd xmm17{k3}{z}, xmm18, xmmword ptr [r13-17]
bw_00978:
  {evex} vpmaddwd ymm17{k3}{z}, ymm18, ymmword ptr [r13-4128]
bw_00979:
  {evex} vpmaddwd ymm17{k3}{z}, ymm18, ymmword ptr [r13-4096]
bw_00980:
  {evex} vpmaddwd ymm17{k3}{z}, ymm18, ymmword ptr [r13+4064]
bw_00981:
  {evex} vpmaddwd ymm17{k3}{z}, ymm18, ymmword ptr [r13+4096]
bw_00982:
  {evex} vpmaddwd ymm17{k3}{z}, ymm18, ymmword ptr [r13+33]
bw_00983:
  {evex} vpmaddwd ymm17{k3}{z}, ymm18, ymmword ptr [r13-33]
bw_00984:
  {evex} vpmaddwd zmm17{k3}{z}, zmm18, zmmword ptr [r13-8256]
bw_00985:
  {evex} vpmaddwd zmm17{k3}{z}, zmm18, zmmword ptr [r13-8192]
bw_00986:
  {evex} vpmaddwd zmm17{k3}{z}, zmm18, zmmword ptr [r13+8128]
bw_00987:
  {evex} vpmaddwd zmm17{k3}{z}, zmm18, zmmword ptr [r13+8192]
bw_00988:
  {evex} vpmaddwd zmm17{k3}{z}, zmm18, zmmword ptr [r13+65]
bw_00989:
  {evex} vpmaddwd zmm17{k3}{z}, zmm18, zmmword ptr [r13-65]
bw_00990:
  {evex} vpmaddubsw xmm17{k3}{z}, xmm18, xmmword ptr [r13-2064]
bw_00991:
  {evex} vpmaddubsw xmm17{k3}{z}, xmm18, xmmword ptr [r13-2048]
bw_00992:
  {evex} vpmaddubsw xmm17{k3}{z}, xmm18, xmmword ptr [r13+2032]
bw_00993:
  {evex} vpmaddubsw xmm17{k3}{z}, xmm18, xmmword ptr [r13+2048]
bw_00994:
  {evex} vpmaddubsw xmm17{k3}{z}, xmm18, xmmword ptr [r13+17]
bw_00995:
  {evex} vpmaddubsw xmm17{k3}{z}, xmm18, xmmword ptr [r13-17]
bw_00996:
  {evex} vpmaddubsw ymm17{k3}{z}, ymm18, ymmword ptr [r13-4128]
bw_00997:
  {evex} vpmaddubsw ymm17{k3}{z}, ymm18, ymmword ptr [r13-4096]
bw_00998:
  {evex} vpmaddubsw ymm17{k3}{z}, ymm18, ymmword ptr [r13+4064]
bw_00999:
  {evex} vpmaddubsw ymm17{k3}{z}, ymm18, ymmword ptr [r13+4096]
bw_01000:
  {evex} vpmaddubsw ymm17{k3}{z}, ymm18, ymmword ptr [r13+33]
bw_01001:
  {evex} vpmaddubsw ymm17{k3}{z}, ymm18, ymmword ptr [r13-33]
bw_01002:
  {evex} vpmaddubsw zmm17{k3}{z}, zmm18, zmmword ptr [r13-8256]
bw_01003:
  {evex} vpmaddubsw zmm17{k3}{z}, zmm18, zmmword ptr [r13-8192]
bw_01004:
  {evex} vpmaddubsw zmm17{k3}{z}, zmm18, zmmword ptr [r13+8128]
bw_01005:
  {evex} vpmaddubsw zmm17{k3}{z}, zmm18, zmmword ptr [r13+8192]
bw_01006:
  {evex} vpmaddubsw zmm17{k3}{z}, zmm18, zmmword ptr [r13+65]
bw_01007:
  {evex} vpmaddubsw zmm17{k3}{z}, zmm18, zmmword ptr [r13-65]
bw_01008:
  {evex} vpacksswb xmm17{k3}{z}, xmm18, xmmword ptr [r13-2064]
bw_01009:
  {evex} vpacksswb xmm17{k3}{z}, xmm18, xmmword ptr [r13-2048]
bw_01010:
  {evex} vpacksswb xmm17{k3}{z}, xmm18, xmmword ptr [r13+2032]
bw_01011:
  {evex} vpacksswb xmm17{k3}{z}, xmm18, xmmword ptr [r13+2048]
bw_01012:
  {evex} vpacksswb xmm17{k3}{z}, xmm18, xmmword ptr [r13+17]
bw_01013:
  {evex} vpacksswb xmm17{k3}{z}, xmm18, xmmword ptr [r13-17]
bw_01014:
  {evex} vpacksswb ymm17{k3}{z}, ymm18, ymmword ptr [r13-4128]
bw_01015:
  {evex} vpacksswb ymm17{k3}{z}, ymm18, ymmword ptr [r13-4096]
bw_01016:
  {evex} vpacksswb ymm17{k3}{z}, ymm18, ymmword ptr [r13+4064]
bw_01017:
  {evex} vpacksswb ymm17{k3}{z}, ymm18, ymmword ptr [r13+4096]
bw_01018:
  {evex} vpacksswb ymm17{k3}{z}, ymm18, ymmword ptr [r13+33]
bw_01019:
  {evex} vpacksswb ymm17{k3}{z}, ymm18, ymmword ptr [r13-33]
bw_01020:
  {evex} vpacksswb zmm17{k3}{z}, zmm18, zmmword ptr [r13-8256]
bw_01021:
  {evex} vpacksswb zmm17{k3}{z}, zmm18, zmmword ptr [r13-8192]
bw_01022:
  {evex} vpacksswb zmm17{k3}{z}, zmm18, zmmword ptr [r13+8128]
bw_01023:
  {evex} vpacksswb zmm17{k3}{z}, zmm18, zmmword ptr [r13+8192]
bw_01024:
  {evex} vpacksswb zmm17{k3}{z}, zmm18, zmmword ptr [r13+65]
bw_01025:
  {evex} vpacksswb zmm17{k3}{z}, zmm18, zmmword ptr [r13-65]
bw_01026:
  {evex} vpackuswb xmm17{k3}{z}, xmm18, xmmword ptr [r13-2064]
bw_01027:
  {evex} vpackuswb xmm17{k3}{z}, xmm18, xmmword ptr [r13-2048]
bw_01028:
  {evex} vpackuswb xmm17{k3}{z}, xmm18, xmmword ptr [r13+2032]
bw_01029:
  {evex} vpackuswb xmm17{k3}{z}, xmm18, xmmword ptr [r13+2048]
bw_01030:
  {evex} vpackuswb xmm17{k3}{z}, xmm18, xmmword ptr [r13+17]
bw_01031:
  {evex} vpackuswb xmm17{k3}{z}, xmm18, xmmword ptr [r13-17]
bw_01032:
  {evex} vpackuswb ymm17{k3}{z}, ymm18, ymmword ptr [r13-4128]
bw_01033:
  {evex} vpackuswb ymm17{k3}{z}, ymm18, ymmword ptr [r13-4096]
bw_01034:
  {evex} vpackuswb ymm17{k3}{z}, ymm18, ymmword ptr [r13+4064]
bw_01035:
  {evex} vpackuswb ymm17{k3}{z}, ymm18, ymmword ptr [r13+4096]
bw_01036:
  {evex} vpackuswb ymm17{k3}{z}, ymm18, ymmword ptr [r13+33]
bw_01037:
  {evex} vpackuswb ymm17{k3}{z}, ymm18, ymmword ptr [r13-33]
bw_01038:
  {evex} vpackuswb zmm17{k3}{z}, zmm18, zmmword ptr [r13-8256]
bw_01039:
  {evex} vpackuswb zmm17{k3}{z}, zmm18, zmmword ptr [r13-8192]
bw_01040:
  {evex} vpackuswb zmm17{k3}{z}, zmm18, zmmword ptr [r13+8128]
bw_01041:
  {evex} vpackuswb zmm17{k3}{z}, zmm18, zmmword ptr [r13+8192]
bw_01042:
  {evex} vpackuswb zmm17{k3}{z}, zmm18, zmmword ptr [r13+65]
bw_01043:
  {evex} vpackuswb zmm17{k3}{z}, zmm18, zmmword ptr [r13-65]
bw_01044:
  {evex} vpackssdw xmm17{k3}{z}, xmm18, xmmword ptr [r13-2064]
bw_01045:
  {evex} vpackssdw xmm17{k3}{z}, xmm18, xmmword ptr [r13-2048]
bw_01046:
  {evex} vpackssdw xmm17{k3}{z}, xmm18, xmmword ptr [r13+2032]
bw_01047:
  {evex} vpackssdw xmm17{k3}{z}, xmm18, xmmword ptr [r13+2048]
bw_01048:
  {evex} vpackssdw xmm17{k3}{z}, xmm18, xmmword ptr [r13+17]
bw_01049:
  {evex} vpackssdw xmm17{k3}{z}, xmm18, xmmword ptr [r13-17]
bw_01050:
  {evex} vpackssdw ymm17{k3}{z}, ymm18, ymmword ptr [r13-4128]
bw_01051:
  {evex} vpackssdw ymm17{k3}{z}, ymm18, ymmword ptr [r13-4096]
bw_01052:
  {evex} vpackssdw ymm17{k3}{z}, ymm18, ymmword ptr [r13+4064]
bw_01053:
  {evex} vpackssdw ymm17{k3}{z}, ymm18, ymmword ptr [r13+4096]
bw_01054:
  {evex} vpackssdw ymm17{k3}{z}, ymm18, ymmword ptr [r13+33]
bw_01055:
  {evex} vpackssdw ymm17{k3}{z}, ymm18, ymmword ptr [r13-33]
bw_01056:
  {evex} vpackssdw zmm17{k3}{z}, zmm18, zmmword ptr [r13-8256]
bw_01057:
  {evex} vpackssdw zmm17{k3}{z}, zmm18, zmmword ptr [r13-8192]
bw_01058:
  {evex} vpackssdw zmm17{k3}{z}, zmm18, zmmword ptr [r13+8128]
bw_01059:
  {evex} vpackssdw zmm17{k3}{z}, zmm18, zmmword ptr [r13+8192]
bw_01060:
  {evex} vpackssdw zmm17{k3}{z}, zmm18, zmmword ptr [r13+65]
bw_01061:
  {evex} vpackssdw zmm17{k3}{z}, zmm18, zmmword ptr [r13-65]
bw_01062:
  {evex} vpackusdw xmm17{k3}{z}, xmm18, xmmword ptr [r13-2064]
bw_01063:
  {evex} vpackusdw xmm17{k3}{z}, xmm18, xmmword ptr [r13-2048]
bw_01064:
  {evex} vpackusdw xmm17{k3}{z}, xmm18, xmmword ptr [r13+2032]
bw_01065:
  {evex} vpackusdw xmm17{k3}{z}, xmm18, xmmword ptr [r13+2048]
bw_01066:
  {evex} vpackusdw xmm17{k3}{z}, xmm18, xmmword ptr [r13+17]
bw_01067:
  {evex} vpackusdw xmm17{k3}{z}, xmm18, xmmword ptr [r13-17]
bw_01068:
  {evex} vpackusdw ymm17{k3}{z}, ymm18, ymmword ptr [r13-4128]
bw_01069:
  {evex} vpackusdw ymm17{k3}{z}, ymm18, ymmword ptr [r13-4096]
bw_01070:
  {evex} vpackusdw ymm17{k3}{z}, ymm18, ymmword ptr [r13+4064]
bw_01071:
  {evex} vpackusdw ymm17{k3}{z}, ymm18, ymmword ptr [r13+4096]
bw_01072:
  {evex} vpackusdw ymm17{k3}{z}, ymm18, ymmword ptr [r13+33]
bw_01073:
  {evex} vpackusdw ymm17{k3}{z}, ymm18, ymmword ptr [r13-33]
bw_01074:
  {evex} vpackusdw zmm17{k3}{z}, zmm18, zmmword ptr [r13-8256]
bw_01075:
  {evex} vpackusdw zmm17{k3}{z}, zmm18, zmmword ptr [r13-8192]
bw_01076:
  {evex} vpackusdw zmm17{k3}{z}, zmm18, zmmword ptr [r13+8128]
bw_01077:
  {evex} vpackusdw zmm17{k3}{z}, zmm18, zmmword ptr [r13+8192]
bw_01078:
  {evex} vpackusdw zmm17{k3}{z}, zmm18, zmmword ptr [r13+65]
bw_01079:
  {evex} vpackusdw zmm17{k3}{z}, zmm18, zmmword ptr [r13-65]
bw_01080:
  {evex} vpunpcklbw xmm17{k3}{z}, xmm18, xmmword ptr [r13-2064]
bw_01081:
  {evex} vpunpcklbw xmm17{k3}{z}, xmm18, xmmword ptr [r13-2048]
bw_01082:
  {evex} vpunpcklbw xmm17{k3}{z}, xmm18, xmmword ptr [r13+2032]
bw_01083:
  {evex} vpunpcklbw xmm17{k3}{z}, xmm18, xmmword ptr [r13+2048]
bw_01084:
  {evex} vpunpcklbw xmm17{k3}{z}, xmm18, xmmword ptr [r13+17]
bw_01085:
  {evex} vpunpcklbw xmm17{k3}{z}, xmm18, xmmword ptr [r13-17]
bw_01086:
  {evex} vpunpcklbw ymm17{k3}{z}, ymm18, ymmword ptr [r13-4128]
bw_01087:
  {evex} vpunpcklbw ymm17{k3}{z}, ymm18, ymmword ptr [r13-4096]
bw_01088:
  {evex} vpunpcklbw ymm17{k3}{z}, ymm18, ymmword ptr [r13+4064]
bw_01089:
  {evex} vpunpcklbw ymm17{k3}{z}, ymm18, ymmword ptr [r13+4096]
bw_01090:
  {evex} vpunpcklbw ymm17{k3}{z}, ymm18, ymmword ptr [r13+33]
bw_01091:
  {evex} vpunpcklbw ymm17{k3}{z}, ymm18, ymmword ptr [r13-33]
bw_01092:
  {evex} vpunpcklbw zmm17{k3}{z}, zmm18, zmmword ptr [r13-8256]
bw_01093:
  {evex} vpunpcklbw zmm17{k3}{z}, zmm18, zmmword ptr [r13-8192]
bw_01094:
  {evex} vpunpcklbw zmm17{k3}{z}, zmm18, zmmword ptr [r13+8128]
bw_01095:
  {evex} vpunpcklbw zmm17{k3}{z}, zmm18, zmmword ptr [r13+8192]
bw_01096:
  {evex} vpunpcklbw zmm17{k3}{z}, zmm18, zmmword ptr [r13+65]
bw_01097:
  {evex} vpunpcklbw zmm17{k3}{z}, zmm18, zmmword ptr [r13-65]
bw_01098:
  {evex} vpunpcklwd xmm17{k3}{z}, xmm18, xmmword ptr [r13-2064]
bw_01099:
  {evex} vpunpcklwd xmm17{k3}{z}, xmm18, xmmword ptr [r13-2048]
bw_01100:
  {evex} vpunpcklwd xmm17{k3}{z}, xmm18, xmmword ptr [r13+2032]
bw_01101:
  {evex} vpunpcklwd xmm17{k3}{z}, xmm18, xmmword ptr [r13+2048]
bw_01102:
  {evex} vpunpcklwd xmm17{k3}{z}, xmm18, xmmword ptr [r13+17]
bw_01103:
  {evex} vpunpcklwd xmm17{k3}{z}, xmm18, xmmword ptr [r13-17]
bw_01104:
  {evex} vpunpcklwd ymm17{k3}{z}, ymm18, ymmword ptr [r13-4128]
bw_01105:
  {evex} vpunpcklwd ymm17{k3}{z}, ymm18, ymmword ptr [r13-4096]
bw_01106:
  {evex} vpunpcklwd ymm17{k3}{z}, ymm18, ymmword ptr [r13+4064]
bw_01107:
  {evex} vpunpcklwd ymm17{k3}{z}, ymm18, ymmword ptr [r13+4096]
bw_01108:
  {evex} vpunpcklwd ymm17{k3}{z}, ymm18, ymmword ptr [r13+33]
bw_01109:
  {evex} vpunpcklwd ymm17{k3}{z}, ymm18, ymmword ptr [r13-33]
bw_01110:
  {evex} vpunpcklwd zmm17{k3}{z}, zmm18, zmmword ptr [r13-8256]
bw_01111:
  {evex} vpunpcklwd zmm17{k3}{z}, zmm18, zmmword ptr [r13-8192]
bw_01112:
  {evex} vpunpcklwd zmm17{k3}{z}, zmm18, zmmword ptr [r13+8128]
bw_01113:
  {evex} vpunpcklwd zmm17{k3}{z}, zmm18, zmmword ptr [r13+8192]
bw_01114:
  {evex} vpunpcklwd zmm17{k3}{z}, zmm18, zmmword ptr [r13+65]
bw_01115:
  {evex} vpunpcklwd zmm17{k3}{z}, zmm18, zmmword ptr [r13-65]
bw_01116:
  {evex} vpunpckhbw xmm17{k3}{z}, xmm18, xmmword ptr [r13-2064]
bw_01117:
  {evex} vpunpckhbw xmm17{k3}{z}, xmm18, xmmword ptr [r13-2048]
bw_01118:
  {evex} vpunpckhbw xmm17{k3}{z}, xmm18, xmmword ptr [r13+2032]
bw_01119:
  {evex} vpunpckhbw xmm17{k3}{z}, xmm18, xmmword ptr [r13+2048]
bw_01120:
  {evex} vpunpckhbw xmm17{k3}{z}, xmm18, xmmword ptr [r13+17]
bw_01121:
  {evex} vpunpckhbw xmm17{k3}{z}, xmm18, xmmword ptr [r13-17]
bw_01122:
  {evex} vpunpckhbw ymm17{k3}{z}, ymm18, ymmword ptr [r13-4128]
bw_01123:
  {evex} vpunpckhbw ymm17{k3}{z}, ymm18, ymmword ptr [r13-4096]
bw_01124:
  {evex} vpunpckhbw ymm17{k3}{z}, ymm18, ymmword ptr [r13+4064]
bw_01125:
  {evex} vpunpckhbw ymm17{k3}{z}, ymm18, ymmword ptr [r13+4096]
bw_01126:
  {evex} vpunpckhbw ymm17{k3}{z}, ymm18, ymmword ptr [r13+33]
bw_01127:
  {evex} vpunpckhbw ymm17{k3}{z}, ymm18, ymmword ptr [r13-33]
bw_01128:
  {evex} vpunpckhbw zmm17{k3}{z}, zmm18, zmmword ptr [r13-8256]
bw_01129:
  {evex} vpunpckhbw zmm17{k3}{z}, zmm18, zmmword ptr [r13-8192]
bw_01130:
  {evex} vpunpckhbw zmm17{k3}{z}, zmm18, zmmword ptr [r13+8128]
bw_01131:
  {evex} vpunpckhbw zmm17{k3}{z}, zmm18, zmmword ptr [r13+8192]
bw_01132:
  {evex} vpunpckhbw zmm17{k3}{z}, zmm18, zmmword ptr [r13+65]
bw_01133:
  {evex} vpunpckhbw zmm17{k3}{z}, zmm18, zmmword ptr [r13-65]
bw_01134:
  {evex} vpunpckhwd xmm17{k3}{z}, xmm18, xmmword ptr [r13-2064]
bw_01135:
  {evex} vpunpckhwd xmm17{k3}{z}, xmm18, xmmword ptr [r13-2048]
bw_01136:
  {evex} vpunpckhwd xmm17{k3}{z}, xmm18, xmmword ptr [r13+2032]
bw_01137:
  {evex} vpunpckhwd xmm17{k3}{z}, xmm18, xmmword ptr [r13+2048]
bw_01138:
  {evex} vpunpckhwd xmm17{k3}{z}, xmm18, xmmword ptr [r13+17]
bw_01139:
  {evex} vpunpckhwd xmm17{k3}{z}, xmm18, xmmword ptr [r13-17]
bw_01140:
  {evex} vpunpckhwd ymm17{k3}{z}, ymm18, ymmword ptr [r13-4128]
bw_01141:
  {evex} vpunpckhwd ymm17{k3}{z}, ymm18, ymmword ptr [r13-4096]
bw_01142:
  {evex} vpunpckhwd ymm17{k3}{z}, ymm18, ymmword ptr [r13+4064]
bw_01143:
  {evex} vpunpckhwd ymm17{k3}{z}, ymm18, ymmword ptr [r13+4096]
bw_01144:
  {evex} vpunpckhwd ymm17{k3}{z}, ymm18, ymmword ptr [r13+33]
bw_01145:
  {evex} vpunpckhwd ymm17{k3}{z}, ymm18, ymmword ptr [r13-33]
bw_01146:
  {evex} vpunpckhwd zmm17{k3}{z}, zmm18, zmmword ptr [r13-8256]
bw_01147:
  {evex} vpunpckhwd zmm17{k3}{z}, zmm18, zmmword ptr [r13-8192]
bw_01148:
  {evex} vpunpckhwd zmm17{k3}{z}, zmm18, zmmword ptr [r13+8128]
bw_01149:
  {evex} vpunpckhwd zmm17{k3}{z}, zmm18, zmmword ptr [r13+8192]
bw_01150:
  {evex} vpunpckhwd zmm17{k3}{z}, zmm18, zmmword ptr [r13+65]
bw_01151:
  {evex} vpunpckhwd zmm17{k3}{z}, zmm18, zmmword ptr [r13-65]
bw_01152:
  {evex} vpshufb xmm17{k3}{z}, xmm18, xmmword ptr [r13-2064]
bw_01153:
  {evex} vpshufb xmm17{k3}{z}, xmm18, xmmword ptr [r13-2048]
bw_01154:
  {evex} vpshufb xmm17{k3}{z}, xmm18, xmmword ptr [r13+2032]
bw_01155:
  {evex} vpshufb xmm17{k3}{z}, xmm18, xmmword ptr [r13+2048]
bw_01156:
  {evex} vpshufb xmm17{k3}{z}, xmm18, xmmword ptr [r13+17]
bw_01157:
  {evex} vpshufb xmm17{k3}{z}, xmm18, xmmword ptr [r13-17]
bw_01158:
  {evex} vpshufb ymm17{k3}{z}, ymm18, ymmword ptr [r13-4128]
bw_01159:
  {evex} vpshufb ymm17{k3}{z}, ymm18, ymmword ptr [r13-4096]
bw_01160:
  {evex} vpshufb ymm17{k3}{z}, ymm18, ymmword ptr [r13+4064]
bw_01161:
  {evex} vpshufb ymm17{k3}{z}, ymm18, ymmword ptr [r13+4096]
bw_01162:
  {evex} vpshufb ymm17{k3}{z}, ymm18, ymmword ptr [r13+33]
bw_01163:
  {evex} vpshufb ymm17{k3}{z}, ymm18, ymmword ptr [r13-33]
bw_01164:
  {evex} vpshufb zmm17{k3}{z}, zmm18, zmmword ptr [r13-8256]
bw_01165:
  {evex} vpshufb zmm17{k3}{z}, zmm18, zmmword ptr [r13-8192]
bw_01166:
  {evex} vpshufb zmm17{k3}{z}, zmm18, zmmword ptr [r13+8128]
bw_01167:
  {evex} vpshufb zmm17{k3}{z}, zmm18, zmmword ptr [r13+8192]
bw_01168:
  {evex} vpshufb zmm17{k3}{z}, zmm18, zmmword ptr [r13+65]
bw_01169:
  {evex} vpshufb zmm17{k3}{z}, zmm18, zmmword ptr [r13-65]
bw_01170:
  {evex} vpmullw xmm17{k7}, xmm18, xmmword ptr [rip+64]
bw_01171:
  {evex} vpmullw xmm17{k7}, xmm18, xmmword ptr [r12*4+64]
bw_01172:
  {evex} vpmullw xmm17{k7}, xmm18, xmmword ptr [r13d+r12d*8+508]
bw_01173:
  {evex} vpmullw xmm17{k7}, xmm18, xmmword ptr [rax]
bw_01174:
  {evex} vpmullw ymm17{k7}, ymm18, ymmword ptr [rip+64]
bw_01175:
  {evex} vpmullw ymm17{k7}, ymm18, ymmword ptr [r12*4+64]
bw_01176:
  {evex} vpmullw ymm17{k7}, ymm18, ymmword ptr [r13d+r12d*8+508]
bw_01177:
  {evex} vpmullw ymm17{k7}, ymm18, ymmword ptr [rax]
bw_01178:
  {evex} vpmullw zmm17{k7}, zmm18, zmmword ptr [rip+64]
bw_01179:
  {evex} vpmullw zmm17{k7}, zmm18, zmmword ptr [r12*4+64]
bw_01180:
  {evex} vpmullw zmm17{k7}, zmm18, zmmword ptr [r13d+r12d*8+508]
bw_01181:
  {evex} vpmullw zmm17{k7}, zmm18, zmmword ptr [rax]
bw_01182:
  {evex} vpmulhw xmm17{k7}, xmm18, xmmword ptr [rip+64]
bw_01183:
  {evex} vpmulhw xmm17{k7}, xmm18, xmmword ptr [r12*4+64]
bw_01184:
  {evex} vpmulhw xmm17{k7}, xmm18, xmmword ptr [r13d+r12d*8+508]
bw_01185:
  {evex} vpmulhw xmm17{k7}, xmm18, xmmword ptr [rax]
bw_01186:
  {evex} vpmulhw ymm17{k7}, ymm18, ymmword ptr [rip+64]
bw_01187:
  {evex} vpmulhw ymm17{k7}, ymm18, ymmword ptr [r12*4+64]
bw_01188:
  {evex} vpmulhw ymm17{k7}, ymm18, ymmword ptr [r13d+r12d*8+508]
bw_01189:
  {evex} vpmulhw ymm17{k7}, ymm18, ymmword ptr [rax]
bw_01190:
  {evex} vpmulhw zmm17{k7}, zmm18, zmmword ptr [rip+64]
bw_01191:
  {evex} vpmulhw zmm17{k7}, zmm18, zmmword ptr [r12*4+64]
bw_01192:
  {evex} vpmulhw zmm17{k7}, zmm18, zmmword ptr [r13d+r12d*8+508]
bw_01193:
  {evex} vpmulhw zmm17{k7}, zmm18, zmmword ptr [rax]
bw_01194:
  {evex} vpmulhuw xmm17{k7}, xmm18, xmmword ptr [rip+64]
bw_01195:
  {evex} vpmulhuw xmm17{k7}, xmm18, xmmword ptr [r12*4+64]
bw_01196:
  {evex} vpmulhuw xmm17{k7}, xmm18, xmmword ptr [r13d+r12d*8+508]
bw_01197:
  {evex} vpmulhuw xmm17{k7}, xmm18, xmmword ptr [rax]
bw_01198:
  {evex} vpmulhuw ymm17{k7}, ymm18, ymmword ptr [rip+64]
bw_01199:
  {evex} vpmulhuw ymm17{k7}, ymm18, ymmword ptr [r12*4+64]
bw_01200:
  {evex} vpmulhuw ymm17{k7}, ymm18, ymmword ptr [r13d+r12d*8+508]
bw_01201:
  {evex} vpmulhuw ymm17{k7}, ymm18, ymmword ptr [rax]
bw_01202:
  {evex} vpmulhuw zmm17{k7}, zmm18, zmmword ptr [rip+64]
bw_01203:
  {evex} vpmulhuw zmm17{k7}, zmm18, zmmword ptr [r12*4+64]
bw_01204:
  {evex} vpmulhuw zmm17{k7}, zmm18, zmmword ptr [r13d+r12d*8+508]
bw_01205:
  {evex} vpmulhuw zmm17{k7}, zmm18, zmmword ptr [rax]
bw_01206:
  {evex} vpmulhrsw xmm17{k7}, xmm18, xmmword ptr [rip+64]
bw_01207:
  {evex} vpmulhrsw xmm17{k7}, xmm18, xmmword ptr [r12*4+64]
bw_01208:
  {evex} vpmulhrsw xmm17{k7}, xmm18, xmmword ptr [r13d+r12d*8+508]
bw_01209:
  {evex} vpmulhrsw xmm17{k7}, xmm18, xmmword ptr [rax]
bw_01210:
  {evex} vpmulhrsw ymm17{k7}, ymm18, ymmword ptr [rip+64]
bw_01211:
  {evex} vpmulhrsw ymm17{k7}, ymm18, ymmword ptr [r12*4+64]
bw_01212:
  {evex} vpmulhrsw ymm17{k7}, ymm18, ymmword ptr [r13d+r12d*8+508]
bw_01213:
  {evex} vpmulhrsw ymm17{k7}, ymm18, ymmword ptr [rax]
bw_01214:
  {evex} vpmulhrsw zmm17{k7}, zmm18, zmmword ptr [rip+64]
bw_01215:
  {evex} vpmulhrsw zmm17{k7}, zmm18, zmmword ptr [r12*4+64]
bw_01216:
  {evex} vpmulhrsw zmm17{k7}, zmm18, zmmword ptr [r13d+r12d*8+508]
bw_01217:
  {evex} vpmulhrsw zmm17{k7}, zmm18, zmmword ptr [rax]
bw_01218:
  {evex} vpmaddwd xmm17{k7}, xmm18, xmmword ptr [rip+64]
bw_01219:
  {evex} vpmaddwd xmm17{k7}, xmm18, xmmword ptr [r12*4+64]
bw_01220:
  {evex} vpmaddwd xmm17{k7}, xmm18, xmmword ptr [r13d+r12d*8+508]
bw_01221:
  {evex} vpmaddwd xmm17{k7}, xmm18, xmmword ptr [rax]
bw_01222:
  {evex} vpmaddwd ymm17{k7}, ymm18, ymmword ptr [rip+64]
bw_01223:
  {evex} vpmaddwd ymm17{k7}, ymm18, ymmword ptr [r12*4+64]
bw_01224:
  {evex} vpmaddwd ymm17{k7}, ymm18, ymmword ptr [r13d+r12d*8+508]
bw_01225:
  {evex} vpmaddwd ymm17{k7}, ymm18, ymmword ptr [rax]
bw_01226:
  {evex} vpmaddwd zmm17{k7}, zmm18, zmmword ptr [rip+64]
bw_01227:
  {evex} vpmaddwd zmm17{k7}, zmm18, zmmword ptr [r12*4+64]
bw_01228:
  {evex} vpmaddwd zmm17{k7}, zmm18, zmmword ptr [r13d+r12d*8+508]
bw_01229:
  {evex} vpmaddwd zmm17{k7}, zmm18, zmmword ptr [rax]
bw_01230:
  {evex} vpmaddubsw xmm17{k7}, xmm18, xmmword ptr [rip+64]
bw_01231:
  {evex} vpmaddubsw xmm17{k7}, xmm18, xmmword ptr [r12*4+64]
bw_01232:
  {evex} vpmaddubsw xmm17{k7}, xmm18, xmmword ptr [r13d+r12d*8+508]
bw_01233:
  {evex} vpmaddubsw xmm17{k7}, xmm18, xmmword ptr [rax]
bw_01234:
  {evex} vpmaddubsw ymm17{k7}, ymm18, ymmword ptr [rip+64]
bw_01235:
  {evex} vpmaddubsw ymm17{k7}, ymm18, ymmword ptr [r12*4+64]
bw_01236:
  {evex} vpmaddubsw ymm17{k7}, ymm18, ymmword ptr [r13d+r12d*8+508]
bw_01237:
  {evex} vpmaddubsw ymm17{k7}, ymm18, ymmword ptr [rax]
bw_01238:
  {evex} vpmaddubsw zmm17{k7}, zmm18, zmmword ptr [rip+64]
bw_01239:
  {evex} vpmaddubsw zmm17{k7}, zmm18, zmmword ptr [r12*4+64]
bw_01240:
  {evex} vpmaddubsw zmm17{k7}, zmm18, zmmword ptr [r13d+r12d*8+508]
bw_01241:
  {evex} vpmaddubsw zmm17{k7}, zmm18, zmmword ptr [rax]
bw_01242:
  {evex} vpacksswb xmm17{k7}, xmm18, xmmword ptr [rip+64]
bw_01243:
  {evex} vpacksswb xmm17{k7}, xmm18, xmmword ptr [r12*4+64]
bw_01244:
  {evex} vpacksswb xmm17{k7}, xmm18, xmmword ptr [r13d+r12d*8+508]
bw_01245:
  {evex} vpacksswb xmm17{k7}, xmm18, xmmword ptr [rax]
bw_01246:
  {evex} vpacksswb ymm17{k7}, ymm18, ymmword ptr [rip+64]
bw_01247:
  {evex} vpacksswb ymm17{k7}, ymm18, ymmword ptr [r12*4+64]
bw_01248:
  {evex} vpacksswb ymm17{k7}, ymm18, ymmword ptr [r13d+r12d*8+508]
bw_01249:
  {evex} vpacksswb ymm17{k7}, ymm18, ymmword ptr [rax]
bw_01250:
  {evex} vpacksswb zmm17{k7}, zmm18, zmmword ptr [rip+64]
bw_01251:
  {evex} vpacksswb zmm17{k7}, zmm18, zmmword ptr [r12*4+64]
bw_01252:
  {evex} vpacksswb zmm17{k7}, zmm18, zmmword ptr [r13d+r12d*8+508]
bw_01253:
  {evex} vpacksswb zmm17{k7}, zmm18, zmmword ptr [rax]
bw_01254:
  {evex} vpackuswb xmm17{k7}, xmm18, xmmword ptr [rip+64]
bw_01255:
  {evex} vpackuswb xmm17{k7}, xmm18, xmmword ptr [r12*4+64]
bw_01256:
  {evex} vpackuswb xmm17{k7}, xmm18, xmmword ptr [r13d+r12d*8+508]
bw_01257:
  {evex} vpackuswb xmm17{k7}, xmm18, xmmword ptr [rax]
bw_01258:
  {evex} vpackuswb ymm17{k7}, ymm18, ymmword ptr [rip+64]
bw_01259:
  {evex} vpackuswb ymm17{k7}, ymm18, ymmword ptr [r12*4+64]
bw_01260:
  {evex} vpackuswb ymm17{k7}, ymm18, ymmword ptr [r13d+r12d*8+508]
bw_01261:
  {evex} vpackuswb ymm17{k7}, ymm18, ymmword ptr [rax]
bw_01262:
  {evex} vpackuswb zmm17{k7}, zmm18, zmmword ptr [rip+64]
bw_01263:
  {evex} vpackuswb zmm17{k7}, zmm18, zmmword ptr [r12*4+64]
bw_01264:
  {evex} vpackuswb zmm17{k7}, zmm18, zmmword ptr [r13d+r12d*8+508]
bw_01265:
  {evex} vpackuswb zmm17{k7}, zmm18, zmmword ptr [rax]
bw_01266:
  {evex} vpackssdw xmm17{k7}, xmm18, xmmword ptr [rip+64]
bw_01267:
  {evex} vpackssdw xmm17{k7}, xmm18, xmmword ptr [r12*4+64]
bw_01268:
  {evex} vpackssdw xmm17{k7}, xmm18, xmmword ptr [r13d+r12d*8+508]
bw_01269:
  {evex} vpackssdw xmm17{k7}, xmm18, xmmword ptr [rax]
bw_01270:
  {evex} vpackssdw ymm17{k7}, ymm18, ymmword ptr [rip+64]
bw_01271:
  {evex} vpackssdw ymm17{k7}, ymm18, ymmword ptr [r12*4+64]
bw_01272:
  {evex} vpackssdw ymm17{k7}, ymm18, ymmword ptr [r13d+r12d*8+508]
bw_01273:
  {evex} vpackssdw ymm17{k7}, ymm18, ymmword ptr [rax]
bw_01274:
  {evex} vpackssdw zmm17{k7}, zmm18, zmmword ptr [rip+64]
bw_01275:
  {evex} vpackssdw zmm17{k7}, zmm18, zmmword ptr [r12*4+64]
bw_01276:
  {evex} vpackssdw zmm17{k7}, zmm18, zmmword ptr [r13d+r12d*8+508]
bw_01277:
  {evex} vpackssdw zmm17{k7}, zmm18, zmmword ptr [rax]
bw_01278:
  {evex} vpackusdw xmm17{k7}, xmm18, xmmword ptr [rip+64]
bw_01279:
  {evex} vpackusdw xmm17{k7}, xmm18, xmmword ptr [r12*4+64]
bw_01280:
  {evex} vpackusdw xmm17{k7}, xmm18, xmmword ptr [r13d+r12d*8+508]
bw_01281:
  {evex} vpackusdw xmm17{k7}, xmm18, xmmword ptr [rax]
bw_01282:
  {evex} vpackusdw ymm17{k7}, ymm18, ymmword ptr [rip+64]
bw_01283:
  {evex} vpackusdw ymm17{k7}, ymm18, ymmword ptr [r12*4+64]
bw_01284:
  {evex} vpackusdw ymm17{k7}, ymm18, ymmword ptr [r13d+r12d*8+508]
bw_01285:
  {evex} vpackusdw ymm17{k7}, ymm18, ymmword ptr [rax]
bw_01286:
  {evex} vpackusdw zmm17{k7}, zmm18, zmmword ptr [rip+64]
bw_01287:
  {evex} vpackusdw zmm17{k7}, zmm18, zmmword ptr [r12*4+64]
bw_01288:
  {evex} vpackusdw zmm17{k7}, zmm18, zmmword ptr [r13d+r12d*8+508]
bw_01289:
  {evex} vpackusdw zmm17{k7}, zmm18, zmmword ptr [rax]
bw_01290:
  {evex} vpunpcklbw xmm17{k7}, xmm18, xmmword ptr [rip+64]
bw_01291:
  {evex} vpunpcklbw xmm17{k7}, xmm18, xmmword ptr [r12*4+64]
bw_01292:
  {evex} vpunpcklbw xmm17{k7}, xmm18, xmmword ptr [r13d+r12d*8+508]
bw_01293:
  {evex} vpunpcklbw xmm17{k7}, xmm18, xmmword ptr [rax]
bw_01294:
  {evex} vpunpcklbw ymm17{k7}, ymm18, ymmword ptr [rip+64]
bw_01295:
  {evex} vpunpcklbw ymm17{k7}, ymm18, ymmword ptr [r12*4+64]
bw_01296:
  {evex} vpunpcklbw ymm17{k7}, ymm18, ymmword ptr [r13d+r12d*8+508]
bw_01297:
  {evex} vpunpcklbw ymm17{k7}, ymm18, ymmword ptr [rax]
bw_01298:
  {evex} vpunpcklbw zmm17{k7}, zmm18, zmmword ptr [rip+64]
bw_01299:
  {evex} vpunpcklbw zmm17{k7}, zmm18, zmmword ptr [r12*4+64]
bw_01300:
  {evex} vpunpcklbw zmm17{k7}, zmm18, zmmword ptr [r13d+r12d*8+508]
bw_01301:
  {evex} vpunpcklbw zmm17{k7}, zmm18, zmmword ptr [rax]
bw_01302:
  {evex} vpunpcklwd xmm17{k7}, xmm18, xmmword ptr [rip+64]
bw_01303:
  {evex} vpunpcklwd xmm17{k7}, xmm18, xmmword ptr [r12*4+64]
bw_01304:
  {evex} vpunpcklwd xmm17{k7}, xmm18, xmmword ptr [r13d+r12d*8+508]
bw_01305:
  {evex} vpunpcklwd xmm17{k7}, xmm18, xmmword ptr [rax]
bw_01306:
  {evex} vpunpcklwd ymm17{k7}, ymm18, ymmword ptr [rip+64]
bw_01307:
  {evex} vpunpcklwd ymm17{k7}, ymm18, ymmword ptr [r12*4+64]
bw_01308:
  {evex} vpunpcklwd ymm17{k7}, ymm18, ymmword ptr [r13d+r12d*8+508]
bw_01309:
  {evex} vpunpcklwd ymm17{k7}, ymm18, ymmword ptr [rax]
bw_01310:
  {evex} vpunpcklwd zmm17{k7}, zmm18, zmmword ptr [rip+64]
bw_01311:
  {evex} vpunpcklwd zmm17{k7}, zmm18, zmmword ptr [r12*4+64]
bw_01312:
  {evex} vpunpcklwd zmm17{k7}, zmm18, zmmword ptr [r13d+r12d*8+508]
bw_01313:
  {evex} vpunpcklwd zmm17{k7}, zmm18, zmmword ptr [rax]
bw_01314:
  {evex} vpunpckhbw xmm17{k7}, xmm18, xmmword ptr [rip+64]
bw_01315:
  {evex} vpunpckhbw xmm17{k7}, xmm18, xmmword ptr [r12*4+64]
bw_01316:
  {evex} vpunpckhbw xmm17{k7}, xmm18, xmmword ptr [r13d+r12d*8+508]
bw_01317:
  {evex} vpunpckhbw xmm17{k7}, xmm18, xmmword ptr [rax]
bw_01318:
  {evex} vpunpckhbw ymm17{k7}, ymm18, ymmword ptr [rip+64]
bw_01319:
  {evex} vpunpckhbw ymm17{k7}, ymm18, ymmword ptr [r12*4+64]
bw_01320:
  {evex} vpunpckhbw ymm17{k7}, ymm18, ymmword ptr [r13d+r12d*8+508]
bw_01321:
  {evex} vpunpckhbw ymm17{k7}, ymm18, ymmword ptr [rax]
bw_01322:
  {evex} vpunpckhbw zmm17{k7}, zmm18, zmmword ptr [rip+64]
bw_01323:
  {evex} vpunpckhbw zmm17{k7}, zmm18, zmmword ptr [r12*4+64]
bw_01324:
  {evex} vpunpckhbw zmm17{k7}, zmm18, zmmword ptr [r13d+r12d*8+508]
bw_01325:
  {evex} vpunpckhbw zmm17{k7}, zmm18, zmmword ptr [rax]
bw_01326:
  {evex} vpunpckhwd xmm17{k7}, xmm18, xmmword ptr [rip+64]
bw_01327:
  {evex} vpunpckhwd xmm17{k7}, xmm18, xmmword ptr [r12*4+64]
bw_01328:
  {evex} vpunpckhwd xmm17{k7}, xmm18, xmmword ptr [r13d+r12d*8+508]
bw_01329:
  {evex} vpunpckhwd xmm17{k7}, xmm18, xmmword ptr [rax]
bw_01330:
  {evex} vpunpckhwd ymm17{k7}, ymm18, ymmword ptr [rip+64]
bw_01331:
  {evex} vpunpckhwd ymm17{k7}, ymm18, ymmword ptr [r12*4+64]
bw_01332:
  {evex} vpunpckhwd ymm17{k7}, ymm18, ymmword ptr [r13d+r12d*8+508]
bw_01333:
  {evex} vpunpckhwd ymm17{k7}, ymm18, ymmword ptr [rax]
bw_01334:
  {evex} vpunpckhwd zmm17{k7}, zmm18, zmmword ptr [rip+64]
bw_01335:
  {evex} vpunpckhwd zmm17{k7}, zmm18, zmmword ptr [r12*4+64]
bw_01336:
  {evex} vpunpckhwd zmm17{k7}, zmm18, zmmword ptr [r13d+r12d*8+508]
bw_01337:
  {evex} vpunpckhwd zmm17{k7}, zmm18, zmmword ptr [rax]
bw_01338:
  {evex} vpshufb xmm17{k7}, xmm18, xmmword ptr [rip+64]
bw_01339:
  {evex} vpshufb xmm17{k7}, xmm18, xmmword ptr [r12*4+64]
bw_01340:
  {evex} vpshufb xmm17{k7}, xmm18, xmmword ptr [r13d+r12d*8+508]
bw_01341:
  {evex} vpshufb xmm17{k7}, xmm18, xmmword ptr [rax]
bw_01342:
  {evex} vpshufb ymm17{k7}, ymm18, ymmword ptr [rip+64]
bw_01343:
  {evex} vpshufb ymm17{k7}, ymm18, ymmword ptr [r12*4+64]
bw_01344:
  {evex} vpshufb ymm17{k7}, ymm18, ymmword ptr [r13d+r12d*8+508]
bw_01345:
  {evex} vpshufb ymm17{k7}, ymm18, ymmword ptr [rax]
bw_01346:
  {evex} vpshufb zmm17{k7}, zmm18, zmmword ptr [rip+64]
bw_01347:
  {evex} vpshufb zmm17{k7}, zmm18, zmmword ptr [r12*4+64]
bw_01348:
  {evex} vpshufb zmm17{k7}, zmm18, zmmword ptr [r13d+r12d*8+508]
bw_01349:
  {evex} vpshufb zmm17{k7}, zmm18, zmmword ptr [rax]
bw_01350:
  {evex} vpmullw xmm0{k1}, xmm0, xmm0
bw_01351:
  {evex} vpmullw xmm31{k1}, xmm31, xmm31
bw_01352:
  {evex} vpmullw xmm17{k1}, xmm17, xmm2
bw_01353:
  {evex} vpmullw xmm17{k1}, xmm2, xmm17
bw_01354:
  {evex} vpmullw ymm0{k1}, ymm0, ymm0
bw_01355:
  {evex} vpmullw ymm31{k1}, ymm31, ymm31
bw_01356:
  {evex} vpmullw ymm17{k1}, ymm17, ymm2
bw_01357:
  {evex} vpmullw ymm17{k1}, ymm2, ymm17
bw_01358:
  {evex} vpmullw zmm0{k1}, zmm0, zmm0
bw_01359:
  {evex} vpmullw zmm31{k1}, zmm31, zmm31
bw_01360:
  {evex} vpmullw zmm17{k1}, zmm17, zmm2
bw_01361:
  {evex} vpmullw zmm17{k1}, zmm2, zmm17
bw_01362:
  {evex} vpmulhw xmm0{k1}, xmm0, xmm0
bw_01363:
  {evex} vpmulhw xmm31{k1}, xmm31, xmm31
bw_01364:
  {evex} vpmulhw xmm17{k1}, xmm17, xmm2
bw_01365:
  {evex} vpmulhw xmm17{k1}, xmm2, xmm17
bw_01366:
  {evex} vpmulhw ymm0{k1}, ymm0, ymm0
bw_01367:
  {evex} vpmulhw ymm31{k1}, ymm31, ymm31
bw_01368:
  {evex} vpmulhw ymm17{k1}, ymm17, ymm2
bw_01369:
  {evex} vpmulhw ymm17{k1}, ymm2, ymm17
bw_01370:
  {evex} vpmulhw zmm0{k1}, zmm0, zmm0
bw_01371:
  {evex} vpmulhw zmm31{k1}, zmm31, zmm31
bw_01372:
  {evex} vpmulhw zmm17{k1}, zmm17, zmm2
bw_01373:
  {evex} vpmulhw zmm17{k1}, zmm2, zmm17
bw_01374:
  {evex} vpmulhuw xmm0{k1}, xmm0, xmm0
bw_01375:
  {evex} vpmulhuw xmm31{k1}, xmm31, xmm31
bw_01376:
  {evex} vpmulhuw xmm17{k1}, xmm17, xmm2
bw_01377:
  {evex} vpmulhuw xmm17{k1}, xmm2, xmm17
bw_01378:
  {evex} vpmulhuw ymm0{k1}, ymm0, ymm0
bw_01379:
  {evex} vpmulhuw ymm31{k1}, ymm31, ymm31
bw_01380:
  {evex} vpmulhuw ymm17{k1}, ymm17, ymm2
bw_01381:
  {evex} vpmulhuw ymm17{k1}, ymm2, ymm17
bw_01382:
  {evex} vpmulhuw zmm0{k1}, zmm0, zmm0
bw_01383:
  {evex} vpmulhuw zmm31{k1}, zmm31, zmm31
bw_01384:
  {evex} vpmulhuw zmm17{k1}, zmm17, zmm2
bw_01385:
  {evex} vpmulhuw zmm17{k1}, zmm2, zmm17
bw_01386:
  {evex} vpmulhrsw xmm0{k1}, xmm0, xmm0
bw_01387:
  {evex} vpmulhrsw xmm31{k1}, xmm31, xmm31
bw_01388:
  {evex} vpmulhrsw xmm17{k1}, xmm17, xmm2
bw_01389:
  {evex} vpmulhrsw xmm17{k1}, xmm2, xmm17
bw_01390:
  {evex} vpmulhrsw ymm0{k1}, ymm0, ymm0
bw_01391:
  {evex} vpmulhrsw ymm31{k1}, ymm31, ymm31
bw_01392:
  {evex} vpmulhrsw ymm17{k1}, ymm17, ymm2
bw_01393:
  {evex} vpmulhrsw ymm17{k1}, ymm2, ymm17
bw_01394:
  {evex} vpmulhrsw zmm0{k1}, zmm0, zmm0
bw_01395:
  {evex} vpmulhrsw zmm31{k1}, zmm31, zmm31
bw_01396:
  {evex} vpmulhrsw zmm17{k1}, zmm17, zmm2
bw_01397:
  {evex} vpmulhrsw zmm17{k1}, zmm2, zmm17
bw_01398:
  {evex} vpmaddwd xmm0{k1}, xmm0, xmm0
bw_01399:
  {evex} vpmaddwd xmm31{k1}, xmm31, xmm31
bw_01400:
  {evex} vpmaddwd xmm17{k1}, xmm17, xmm2
bw_01401:
  {evex} vpmaddwd xmm17{k1}, xmm2, xmm17
bw_01402:
  {evex} vpmaddwd ymm0{k1}, ymm0, ymm0
bw_01403:
  {evex} vpmaddwd ymm31{k1}, ymm31, ymm31
bw_01404:
  {evex} vpmaddwd ymm17{k1}, ymm17, ymm2
bw_01405:
  {evex} vpmaddwd ymm17{k1}, ymm2, ymm17
bw_01406:
  {evex} vpmaddwd zmm0{k1}, zmm0, zmm0
bw_01407:
  {evex} vpmaddwd zmm31{k1}, zmm31, zmm31
bw_01408:
  {evex} vpmaddwd zmm17{k1}, zmm17, zmm2
bw_01409:
  {evex} vpmaddwd zmm17{k1}, zmm2, zmm17
bw_01410:
  {evex} vpmaddubsw xmm0{k1}, xmm0, xmm0
bw_01411:
  {evex} vpmaddubsw xmm31{k1}, xmm31, xmm31
bw_01412:
  {evex} vpmaddubsw xmm17{k1}, xmm17, xmm2
bw_01413:
  {evex} vpmaddubsw xmm17{k1}, xmm2, xmm17
bw_01414:
  {evex} vpmaddubsw ymm0{k1}, ymm0, ymm0
bw_01415:
  {evex} vpmaddubsw ymm31{k1}, ymm31, ymm31
bw_01416:
  {evex} vpmaddubsw ymm17{k1}, ymm17, ymm2
bw_01417:
  {evex} vpmaddubsw ymm17{k1}, ymm2, ymm17
bw_01418:
  {evex} vpmaddubsw zmm0{k1}, zmm0, zmm0
bw_01419:
  {evex} vpmaddubsw zmm31{k1}, zmm31, zmm31
bw_01420:
  {evex} vpmaddubsw zmm17{k1}, zmm17, zmm2
bw_01421:
  {evex} vpmaddubsw zmm17{k1}, zmm2, zmm17
bw_01422:
  {evex} vpacksswb xmm0{k1}, xmm0, xmm0
bw_01423:
  {evex} vpacksswb xmm31{k1}, xmm31, xmm31
bw_01424:
  {evex} vpacksswb xmm17{k1}, xmm17, xmm2
bw_01425:
  {evex} vpacksswb xmm17{k1}, xmm2, xmm17
bw_01426:
  {evex} vpacksswb ymm0{k1}, ymm0, ymm0
bw_01427:
  {evex} vpacksswb ymm31{k1}, ymm31, ymm31
bw_01428:
  {evex} vpacksswb ymm17{k1}, ymm17, ymm2
bw_01429:
  {evex} vpacksswb ymm17{k1}, ymm2, ymm17
bw_01430:
  {evex} vpacksswb zmm0{k1}, zmm0, zmm0
bw_01431:
  {evex} vpacksswb zmm31{k1}, zmm31, zmm31
bw_01432:
  {evex} vpacksswb zmm17{k1}, zmm17, zmm2
bw_01433:
  {evex} vpacksswb zmm17{k1}, zmm2, zmm17
bw_01434:
  {evex} vpackuswb xmm0{k1}, xmm0, xmm0
bw_01435:
  {evex} vpackuswb xmm31{k1}, xmm31, xmm31
bw_01436:
  {evex} vpackuswb xmm17{k1}, xmm17, xmm2
bw_01437:
  {evex} vpackuswb xmm17{k1}, xmm2, xmm17
bw_01438:
  {evex} vpackuswb ymm0{k1}, ymm0, ymm0
bw_01439:
  {evex} vpackuswb ymm31{k1}, ymm31, ymm31
bw_01440:
  {evex} vpackuswb ymm17{k1}, ymm17, ymm2
bw_01441:
  {evex} vpackuswb ymm17{k1}, ymm2, ymm17
bw_01442:
  {evex} vpackuswb zmm0{k1}, zmm0, zmm0
bw_01443:
  {evex} vpackuswb zmm31{k1}, zmm31, zmm31
bw_01444:
  {evex} vpackuswb zmm17{k1}, zmm17, zmm2
bw_01445:
  {evex} vpackuswb zmm17{k1}, zmm2, zmm17
bw_01446:
  {evex} vpackssdw xmm0{k1}, xmm0, xmm0
bw_01447:
  {evex} vpackssdw xmm31{k1}, xmm31, xmm31
bw_01448:
  {evex} vpackssdw xmm17{k1}, xmm17, xmm2
bw_01449:
  {evex} vpackssdw xmm17{k1}, xmm2, xmm17
bw_01450:
  {evex} vpackssdw ymm0{k1}, ymm0, ymm0
bw_01451:
  {evex} vpackssdw ymm31{k1}, ymm31, ymm31
bw_01452:
  {evex} vpackssdw ymm17{k1}, ymm17, ymm2
bw_01453:
  {evex} vpackssdw ymm17{k1}, ymm2, ymm17
bw_01454:
  {evex} vpackssdw zmm0{k1}, zmm0, zmm0
bw_01455:
  {evex} vpackssdw zmm31{k1}, zmm31, zmm31
bw_01456:
  {evex} vpackssdw zmm17{k1}, zmm17, zmm2
bw_01457:
  {evex} vpackssdw zmm17{k1}, zmm2, zmm17
bw_01458:
  {evex} vpackusdw xmm0{k1}, xmm0, xmm0
bw_01459:
  {evex} vpackusdw xmm31{k1}, xmm31, xmm31
bw_01460:
  {evex} vpackusdw xmm17{k1}, xmm17, xmm2
bw_01461:
  {evex} vpackusdw xmm17{k1}, xmm2, xmm17
bw_01462:
  {evex} vpackusdw ymm0{k1}, ymm0, ymm0
bw_01463:
  {evex} vpackusdw ymm31{k1}, ymm31, ymm31
bw_01464:
  {evex} vpackusdw ymm17{k1}, ymm17, ymm2
bw_01465:
  {evex} vpackusdw ymm17{k1}, ymm2, ymm17
bw_01466:
  {evex} vpackusdw zmm0{k1}, zmm0, zmm0
bw_01467:
  {evex} vpackusdw zmm31{k1}, zmm31, zmm31
bw_01468:
  {evex} vpackusdw zmm17{k1}, zmm17, zmm2
bw_01469:
  {evex} vpackusdw zmm17{k1}, zmm2, zmm17
bw_01470:
  {evex} vpunpcklbw xmm0{k1}, xmm0, xmm0
bw_01471:
  {evex} vpunpcklbw xmm31{k1}, xmm31, xmm31
bw_01472:
  {evex} vpunpcklbw xmm17{k1}, xmm17, xmm2
bw_01473:
  {evex} vpunpcklbw xmm17{k1}, xmm2, xmm17
bw_01474:
  {evex} vpunpcklbw ymm0{k1}, ymm0, ymm0
bw_01475:
  {evex} vpunpcklbw ymm31{k1}, ymm31, ymm31
bw_01476:
  {evex} vpunpcklbw ymm17{k1}, ymm17, ymm2
bw_01477:
  {evex} vpunpcklbw ymm17{k1}, ymm2, ymm17
bw_01478:
  {evex} vpunpcklbw zmm0{k1}, zmm0, zmm0
bw_01479:
  {evex} vpunpcklbw zmm31{k1}, zmm31, zmm31
bw_01480:
  {evex} vpunpcklbw zmm17{k1}, zmm17, zmm2
bw_01481:
  {evex} vpunpcklbw zmm17{k1}, zmm2, zmm17
bw_01482:
  {evex} vpunpcklwd xmm0{k1}, xmm0, xmm0
bw_01483:
  {evex} vpunpcklwd xmm31{k1}, xmm31, xmm31
bw_01484:
  {evex} vpunpcklwd xmm17{k1}, xmm17, xmm2
bw_01485:
  {evex} vpunpcklwd xmm17{k1}, xmm2, xmm17
bw_01486:
  {evex} vpunpcklwd ymm0{k1}, ymm0, ymm0
bw_01487:
  {evex} vpunpcklwd ymm31{k1}, ymm31, ymm31
bw_01488:
  {evex} vpunpcklwd ymm17{k1}, ymm17, ymm2
bw_01489:
  {evex} vpunpcklwd ymm17{k1}, ymm2, ymm17
bw_01490:
  {evex} vpunpcklwd zmm0{k1}, zmm0, zmm0
bw_01491:
  {evex} vpunpcklwd zmm31{k1}, zmm31, zmm31
bw_01492:
  {evex} vpunpcklwd zmm17{k1}, zmm17, zmm2
bw_01493:
  {evex} vpunpcklwd zmm17{k1}, zmm2, zmm17
bw_01494:
  {evex} vpunpckhbw xmm0{k1}, xmm0, xmm0
bw_01495:
  {evex} vpunpckhbw xmm31{k1}, xmm31, xmm31
bw_01496:
  {evex} vpunpckhbw xmm17{k1}, xmm17, xmm2
bw_01497:
  {evex} vpunpckhbw xmm17{k1}, xmm2, xmm17
bw_01498:
  {evex} vpunpckhbw ymm0{k1}, ymm0, ymm0
bw_01499:
  {evex} vpunpckhbw ymm31{k1}, ymm31, ymm31
bw_01500:
  {evex} vpunpckhbw ymm17{k1}, ymm17, ymm2
bw_01501:
  {evex} vpunpckhbw ymm17{k1}, ymm2, ymm17
bw_01502:
  {evex} vpunpckhbw zmm0{k1}, zmm0, zmm0
bw_01503:
  {evex} vpunpckhbw zmm31{k1}, zmm31, zmm31
bw_01504:
  {evex} vpunpckhbw zmm17{k1}, zmm17, zmm2
bw_01505:
  {evex} vpunpckhbw zmm17{k1}, zmm2, zmm17
bw_01506:
  {evex} vpunpckhwd xmm0{k1}, xmm0, xmm0
bw_01507:
  {evex} vpunpckhwd xmm31{k1}, xmm31, xmm31
bw_01508:
  {evex} vpunpckhwd xmm17{k1}, xmm17, xmm2
bw_01509:
  {evex} vpunpckhwd xmm17{k1}, xmm2, xmm17
bw_01510:
  {evex} vpunpckhwd ymm0{k1}, ymm0, ymm0
bw_01511:
  {evex} vpunpckhwd ymm31{k1}, ymm31, ymm31
bw_01512:
  {evex} vpunpckhwd ymm17{k1}, ymm17, ymm2
bw_01513:
  {evex} vpunpckhwd ymm17{k1}, ymm2, ymm17
bw_01514:
  {evex} vpunpckhwd zmm0{k1}, zmm0, zmm0
bw_01515:
  {evex} vpunpckhwd zmm31{k1}, zmm31, zmm31
bw_01516:
  {evex} vpunpckhwd zmm17{k1}, zmm17, zmm2
bw_01517:
  {evex} vpunpckhwd zmm17{k1}, zmm2, zmm17
bw_01518:
  {evex} vpshufb xmm0{k1}, xmm0, xmm0
bw_01519:
  {evex} vpshufb xmm31{k1}, xmm31, xmm31
bw_01520:
  {evex} vpshufb xmm17{k1}, xmm17, xmm2
bw_01521:
  {evex} vpshufb xmm17{k1}, xmm2, xmm17
bw_01522:
  {evex} vpshufb ymm0{k1}, ymm0, ymm0
bw_01523:
  {evex} vpshufb ymm31{k1}, ymm31, ymm31
bw_01524:
  {evex} vpshufb ymm17{k1}, ymm17, ymm2
bw_01525:
  {evex} vpshufb ymm17{k1}, ymm2, ymm17
bw_01526:
  {evex} vpshufb zmm0{k1}, zmm0, zmm0
bw_01527:
  {evex} vpshufb zmm31{k1}, zmm31, zmm31
bw_01528:
  {evex} vpshufb zmm17{k1}, zmm17, zmm2
bw_01529:
  {evex} vpshufb zmm17{k1}, zmm2, zmm17
