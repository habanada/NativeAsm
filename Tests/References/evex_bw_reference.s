.intel_syntax noprefix
.text
bw_00000:
  {evex} vpaddb xmm17, xmm18, xmm31
bw_00001:
  {evex} vpaddb xmm17{k1}, xmm18, xmm31
bw_00002:
  {evex} vpaddb xmm17{k7}{z}, xmm18, xmm31
bw_00003:
  {evex} vpaddb xmm17, xmm18, xmmword ptr [r13+r12*4+64]
bw_00004:
  {evex} vpaddb xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
bw_00005:
  {evex} vpaddb xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
bw_00006:
  {evex} vpaddb ymm17, ymm18, ymm31
bw_00007:
  {evex} vpaddb ymm17{k1}, ymm18, ymm31
bw_00008:
  {evex} vpaddb ymm17{k7}{z}, ymm18, ymm31
bw_00009:
  {evex} vpaddb ymm17, ymm18, ymmword ptr [r13+r12*4+64]
bw_00010:
  {evex} vpaddb ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
bw_00011:
  {evex} vpaddb ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
bw_00012:
  {evex} vpaddb zmm17, zmm18, zmm31
bw_00013:
  {evex} vpaddb zmm17{k1}, zmm18, zmm31
bw_00014:
  {evex} vpaddb zmm17{k7}{z}, zmm18, zmm31
bw_00015:
  {evex} vpaddb zmm17, zmm18, zmmword ptr [r13+r12*4+64]
bw_00016:
  {evex} vpaddb zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
bw_00017:
  {evex} vpaddb zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
bw_00018:
  {evex} vpaddw xmm17, xmm18, xmm31
bw_00019:
  {evex} vpaddw xmm17{k1}, xmm18, xmm31
bw_00020:
  {evex} vpaddw xmm17{k7}{z}, xmm18, xmm31
bw_00021:
  {evex} vpaddw xmm17, xmm18, xmmword ptr [r13+r12*4+64]
bw_00022:
  {evex} vpaddw xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
bw_00023:
  {evex} vpaddw xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
bw_00024:
  {evex} vpaddw ymm17, ymm18, ymm31
bw_00025:
  {evex} vpaddw ymm17{k1}, ymm18, ymm31
bw_00026:
  {evex} vpaddw ymm17{k7}{z}, ymm18, ymm31
bw_00027:
  {evex} vpaddw ymm17, ymm18, ymmword ptr [r13+r12*4+64]
bw_00028:
  {evex} vpaddw ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
bw_00029:
  {evex} vpaddw ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
bw_00030:
  {evex} vpaddw zmm17, zmm18, zmm31
bw_00031:
  {evex} vpaddw zmm17{k1}, zmm18, zmm31
bw_00032:
  {evex} vpaddw zmm17{k7}{z}, zmm18, zmm31
bw_00033:
  {evex} vpaddw zmm17, zmm18, zmmword ptr [r13+r12*4+64]
bw_00034:
  {evex} vpaddw zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
bw_00035:
  {evex} vpaddw zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
bw_00036:
  {evex} vpsubb xmm17, xmm18, xmm31
bw_00037:
  {evex} vpsubb xmm17{k1}, xmm18, xmm31
bw_00038:
  {evex} vpsubb xmm17{k7}{z}, xmm18, xmm31
bw_00039:
  {evex} vpsubb xmm17, xmm18, xmmword ptr [r13+r12*4+64]
bw_00040:
  {evex} vpsubb xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
bw_00041:
  {evex} vpsubb xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
bw_00042:
  {evex} vpsubb ymm17, ymm18, ymm31
bw_00043:
  {evex} vpsubb ymm17{k1}, ymm18, ymm31
bw_00044:
  {evex} vpsubb ymm17{k7}{z}, ymm18, ymm31
bw_00045:
  {evex} vpsubb ymm17, ymm18, ymmword ptr [r13+r12*4+64]
bw_00046:
  {evex} vpsubb ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
bw_00047:
  {evex} vpsubb ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
bw_00048:
  {evex} vpsubb zmm17, zmm18, zmm31
bw_00049:
  {evex} vpsubb zmm17{k1}, zmm18, zmm31
bw_00050:
  {evex} vpsubb zmm17{k7}{z}, zmm18, zmm31
bw_00051:
  {evex} vpsubb zmm17, zmm18, zmmword ptr [r13+r12*4+64]
bw_00052:
  {evex} vpsubb zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
bw_00053:
  {evex} vpsubb zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
bw_00054:
  {evex} vpsubw xmm17, xmm18, xmm31
bw_00055:
  {evex} vpsubw xmm17{k1}, xmm18, xmm31
bw_00056:
  {evex} vpsubw xmm17{k7}{z}, xmm18, xmm31
bw_00057:
  {evex} vpsubw xmm17, xmm18, xmmword ptr [r13+r12*4+64]
bw_00058:
  {evex} vpsubw xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
bw_00059:
  {evex} vpsubw xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
bw_00060:
  {evex} vpsubw ymm17, ymm18, ymm31
bw_00061:
  {evex} vpsubw ymm17{k1}, ymm18, ymm31
bw_00062:
  {evex} vpsubw ymm17{k7}{z}, ymm18, ymm31
bw_00063:
  {evex} vpsubw ymm17, ymm18, ymmword ptr [r13+r12*4+64]
bw_00064:
  {evex} vpsubw ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
bw_00065:
  {evex} vpsubw ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
bw_00066:
  {evex} vpsubw zmm17, zmm18, zmm31
bw_00067:
  {evex} vpsubw zmm17{k1}, zmm18, zmm31
bw_00068:
  {evex} vpsubw zmm17{k7}{z}, zmm18, zmm31
bw_00069:
  {evex} vpsubw zmm17, zmm18, zmmword ptr [r13+r12*4+64]
bw_00070:
  {evex} vpsubw zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
bw_00071:
  {evex} vpsubw zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
bw_00072:
  {evex} vpaddsb xmm17, xmm18, xmm31
bw_00073:
  {evex} vpaddsb xmm17{k1}, xmm18, xmm31
bw_00074:
  {evex} vpaddsb xmm17{k7}{z}, xmm18, xmm31
bw_00075:
  {evex} vpaddsb xmm17, xmm18, xmmword ptr [r13+r12*4+64]
bw_00076:
  {evex} vpaddsb xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
bw_00077:
  {evex} vpaddsb xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
bw_00078:
  {evex} vpaddsb ymm17, ymm18, ymm31
bw_00079:
  {evex} vpaddsb ymm17{k1}, ymm18, ymm31
bw_00080:
  {evex} vpaddsb ymm17{k7}{z}, ymm18, ymm31
bw_00081:
  {evex} vpaddsb ymm17, ymm18, ymmword ptr [r13+r12*4+64]
bw_00082:
  {evex} vpaddsb ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
bw_00083:
  {evex} vpaddsb ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
bw_00084:
  {evex} vpaddsb zmm17, zmm18, zmm31
bw_00085:
  {evex} vpaddsb zmm17{k1}, zmm18, zmm31
bw_00086:
  {evex} vpaddsb zmm17{k7}{z}, zmm18, zmm31
bw_00087:
  {evex} vpaddsb zmm17, zmm18, zmmword ptr [r13+r12*4+64]
bw_00088:
  {evex} vpaddsb zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
bw_00089:
  {evex} vpaddsb zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
bw_00090:
  {evex} vpaddsw xmm17, xmm18, xmm31
bw_00091:
  {evex} vpaddsw xmm17{k1}, xmm18, xmm31
bw_00092:
  {evex} vpaddsw xmm17{k7}{z}, xmm18, xmm31
bw_00093:
  {evex} vpaddsw xmm17, xmm18, xmmword ptr [r13+r12*4+64]
bw_00094:
  {evex} vpaddsw xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
bw_00095:
  {evex} vpaddsw xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
bw_00096:
  {evex} vpaddsw ymm17, ymm18, ymm31
bw_00097:
  {evex} vpaddsw ymm17{k1}, ymm18, ymm31
bw_00098:
  {evex} vpaddsw ymm17{k7}{z}, ymm18, ymm31
bw_00099:
  {evex} vpaddsw ymm17, ymm18, ymmword ptr [r13+r12*4+64]
bw_00100:
  {evex} vpaddsw ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
bw_00101:
  {evex} vpaddsw ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
bw_00102:
  {evex} vpaddsw zmm17, zmm18, zmm31
bw_00103:
  {evex} vpaddsw zmm17{k1}, zmm18, zmm31
bw_00104:
  {evex} vpaddsw zmm17{k7}{z}, zmm18, zmm31
bw_00105:
  {evex} vpaddsw zmm17, zmm18, zmmword ptr [r13+r12*4+64]
bw_00106:
  {evex} vpaddsw zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
bw_00107:
  {evex} vpaddsw zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
bw_00108:
  {evex} vpaddusb xmm17, xmm18, xmm31
bw_00109:
  {evex} vpaddusb xmm17{k1}, xmm18, xmm31
bw_00110:
  {evex} vpaddusb xmm17{k7}{z}, xmm18, xmm31
bw_00111:
  {evex} vpaddusb xmm17, xmm18, xmmword ptr [r13+r12*4+64]
bw_00112:
  {evex} vpaddusb xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
bw_00113:
  {evex} vpaddusb xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
bw_00114:
  {evex} vpaddusb ymm17, ymm18, ymm31
bw_00115:
  {evex} vpaddusb ymm17{k1}, ymm18, ymm31
bw_00116:
  {evex} vpaddusb ymm17{k7}{z}, ymm18, ymm31
bw_00117:
  {evex} vpaddusb ymm17, ymm18, ymmword ptr [r13+r12*4+64]
bw_00118:
  {evex} vpaddusb ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
bw_00119:
  {evex} vpaddusb ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
bw_00120:
  {evex} vpaddusb zmm17, zmm18, zmm31
bw_00121:
  {evex} vpaddusb zmm17{k1}, zmm18, zmm31
bw_00122:
  {evex} vpaddusb zmm17{k7}{z}, zmm18, zmm31
bw_00123:
  {evex} vpaddusb zmm17, zmm18, zmmword ptr [r13+r12*4+64]
bw_00124:
  {evex} vpaddusb zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
bw_00125:
  {evex} vpaddusb zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
bw_00126:
  {evex} vpaddusw xmm17, xmm18, xmm31
bw_00127:
  {evex} vpaddusw xmm17{k1}, xmm18, xmm31
bw_00128:
  {evex} vpaddusw xmm17{k7}{z}, xmm18, xmm31
bw_00129:
  {evex} vpaddusw xmm17, xmm18, xmmword ptr [r13+r12*4+64]
bw_00130:
  {evex} vpaddusw xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
bw_00131:
  {evex} vpaddusw xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
bw_00132:
  {evex} vpaddusw ymm17, ymm18, ymm31
bw_00133:
  {evex} vpaddusw ymm17{k1}, ymm18, ymm31
bw_00134:
  {evex} vpaddusw ymm17{k7}{z}, ymm18, ymm31
bw_00135:
  {evex} vpaddusw ymm17, ymm18, ymmword ptr [r13+r12*4+64]
bw_00136:
  {evex} vpaddusw ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
bw_00137:
  {evex} vpaddusw ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
bw_00138:
  {evex} vpaddusw zmm17, zmm18, zmm31
bw_00139:
  {evex} vpaddusw zmm17{k1}, zmm18, zmm31
bw_00140:
  {evex} vpaddusw zmm17{k7}{z}, zmm18, zmm31
bw_00141:
  {evex} vpaddusw zmm17, zmm18, zmmword ptr [r13+r12*4+64]
bw_00142:
  {evex} vpaddusw zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
bw_00143:
  {evex} vpaddusw zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
bw_00144:
  {evex} vpsubsb xmm17, xmm18, xmm31
bw_00145:
  {evex} vpsubsb xmm17{k1}, xmm18, xmm31
bw_00146:
  {evex} vpsubsb xmm17{k7}{z}, xmm18, xmm31
bw_00147:
  {evex} vpsubsb xmm17, xmm18, xmmword ptr [r13+r12*4+64]
bw_00148:
  {evex} vpsubsb xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
bw_00149:
  {evex} vpsubsb xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
bw_00150:
  {evex} vpsubsb ymm17, ymm18, ymm31
bw_00151:
  {evex} vpsubsb ymm17{k1}, ymm18, ymm31
bw_00152:
  {evex} vpsubsb ymm17{k7}{z}, ymm18, ymm31
bw_00153:
  {evex} vpsubsb ymm17, ymm18, ymmword ptr [r13+r12*4+64]
bw_00154:
  {evex} vpsubsb ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
bw_00155:
  {evex} vpsubsb ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
bw_00156:
  {evex} vpsubsb zmm17, zmm18, zmm31
bw_00157:
  {evex} vpsubsb zmm17{k1}, zmm18, zmm31
bw_00158:
  {evex} vpsubsb zmm17{k7}{z}, zmm18, zmm31
bw_00159:
  {evex} vpsubsb zmm17, zmm18, zmmword ptr [r13+r12*4+64]
bw_00160:
  {evex} vpsubsb zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
bw_00161:
  {evex} vpsubsb zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
bw_00162:
  {evex} vpsubsw xmm17, xmm18, xmm31
bw_00163:
  {evex} vpsubsw xmm17{k1}, xmm18, xmm31
bw_00164:
  {evex} vpsubsw xmm17{k7}{z}, xmm18, xmm31
bw_00165:
  {evex} vpsubsw xmm17, xmm18, xmmword ptr [r13+r12*4+64]
bw_00166:
  {evex} vpsubsw xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
bw_00167:
  {evex} vpsubsw xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
bw_00168:
  {evex} vpsubsw ymm17, ymm18, ymm31
bw_00169:
  {evex} vpsubsw ymm17{k1}, ymm18, ymm31
bw_00170:
  {evex} vpsubsw ymm17{k7}{z}, ymm18, ymm31
bw_00171:
  {evex} vpsubsw ymm17, ymm18, ymmword ptr [r13+r12*4+64]
bw_00172:
  {evex} vpsubsw ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
bw_00173:
  {evex} vpsubsw ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
bw_00174:
  {evex} vpsubsw zmm17, zmm18, zmm31
bw_00175:
  {evex} vpsubsw zmm17{k1}, zmm18, zmm31
bw_00176:
  {evex} vpsubsw zmm17{k7}{z}, zmm18, zmm31
bw_00177:
  {evex} vpsubsw zmm17, zmm18, zmmword ptr [r13+r12*4+64]
bw_00178:
  {evex} vpsubsw zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
bw_00179:
  {evex} vpsubsw zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
bw_00180:
  {evex} vpsubusb xmm17, xmm18, xmm31
bw_00181:
  {evex} vpsubusb xmm17{k1}, xmm18, xmm31
bw_00182:
  {evex} vpsubusb xmm17{k7}{z}, xmm18, xmm31
bw_00183:
  {evex} vpsubusb xmm17, xmm18, xmmword ptr [r13+r12*4+64]
bw_00184:
  {evex} vpsubusb xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
bw_00185:
  {evex} vpsubusb xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
bw_00186:
  {evex} vpsubusb ymm17, ymm18, ymm31
bw_00187:
  {evex} vpsubusb ymm17{k1}, ymm18, ymm31
bw_00188:
  {evex} vpsubusb ymm17{k7}{z}, ymm18, ymm31
bw_00189:
  {evex} vpsubusb ymm17, ymm18, ymmword ptr [r13+r12*4+64]
bw_00190:
  {evex} vpsubusb ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
bw_00191:
  {evex} vpsubusb ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
bw_00192:
  {evex} vpsubusb zmm17, zmm18, zmm31
bw_00193:
  {evex} vpsubusb zmm17{k1}, zmm18, zmm31
bw_00194:
  {evex} vpsubusb zmm17{k7}{z}, zmm18, zmm31
bw_00195:
  {evex} vpsubusb zmm17, zmm18, zmmword ptr [r13+r12*4+64]
bw_00196:
  {evex} vpsubusb zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
bw_00197:
  {evex} vpsubusb zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
bw_00198:
  {evex} vpsubusw xmm17, xmm18, xmm31
bw_00199:
  {evex} vpsubusw xmm17{k1}, xmm18, xmm31
bw_00200:
  {evex} vpsubusw xmm17{k7}{z}, xmm18, xmm31
bw_00201:
  {evex} vpsubusw xmm17, xmm18, xmmword ptr [r13+r12*4+64]
bw_00202:
  {evex} vpsubusw xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
bw_00203:
  {evex} vpsubusw xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
bw_00204:
  {evex} vpsubusw ymm17, ymm18, ymm31
bw_00205:
  {evex} vpsubusw ymm17{k1}, ymm18, ymm31
bw_00206:
  {evex} vpsubusw ymm17{k7}{z}, ymm18, ymm31
bw_00207:
  {evex} vpsubusw ymm17, ymm18, ymmword ptr [r13+r12*4+64]
bw_00208:
  {evex} vpsubusw ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
bw_00209:
  {evex} vpsubusw ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
bw_00210:
  {evex} vpsubusw zmm17, zmm18, zmm31
bw_00211:
  {evex} vpsubusw zmm17{k1}, zmm18, zmm31
bw_00212:
  {evex} vpsubusw zmm17{k7}{z}, zmm18, zmm31
bw_00213:
  {evex} vpsubusw zmm17, zmm18, zmmword ptr [r13+r12*4+64]
bw_00214:
  {evex} vpsubusw zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
bw_00215:
  {evex} vpsubusw zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
bw_00216:
  {evex} vpavgb xmm17, xmm18, xmm31
bw_00217:
  {evex} vpavgb xmm17{k1}, xmm18, xmm31
bw_00218:
  {evex} vpavgb xmm17{k7}{z}, xmm18, xmm31
bw_00219:
  {evex} vpavgb xmm17, xmm18, xmmword ptr [r13+r12*4+64]
bw_00220:
  {evex} vpavgb xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
bw_00221:
  {evex} vpavgb xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
bw_00222:
  {evex} vpavgb ymm17, ymm18, ymm31
bw_00223:
  {evex} vpavgb ymm17{k1}, ymm18, ymm31
bw_00224:
  {evex} vpavgb ymm17{k7}{z}, ymm18, ymm31
bw_00225:
  {evex} vpavgb ymm17, ymm18, ymmword ptr [r13+r12*4+64]
bw_00226:
  {evex} vpavgb ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
bw_00227:
  {evex} vpavgb ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
bw_00228:
  {evex} vpavgb zmm17, zmm18, zmm31
bw_00229:
  {evex} vpavgb zmm17{k1}, zmm18, zmm31
bw_00230:
  {evex} vpavgb zmm17{k7}{z}, zmm18, zmm31
bw_00231:
  {evex} vpavgb zmm17, zmm18, zmmword ptr [r13+r12*4+64]
bw_00232:
  {evex} vpavgb zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
bw_00233:
  {evex} vpavgb zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
bw_00234:
  {evex} vpavgw xmm17, xmm18, xmm31
bw_00235:
  {evex} vpavgw xmm17{k1}, xmm18, xmm31
bw_00236:
  {evex} vpavgw xmm17{k7}{z}, xmm18, xmm31
bw_00237:
  {evex} vpavgw xmm17, xmm18, xmmword ptr [r13+r12*4+64]
bw_00238:
  {evex} vpavgw xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
bw_00239:
  {evex} vpavgw xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
bw_00240:
  {evex} vpavgw ymm17, ymm18, ymm31
bw_00241:
  {evex} vpavgw ymm17{k1}, ymm18, ymm31
bw_00242:
  {evex} vpavgw ymm17{k7}{z}, ymm18, ymm31
bw_00243:
  {evex} vpavgw ymm17, ymm18, ymmword ptr [r13+r12*4+64]
bw_00244:
  {evex} vpavgw ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
bw_00245:
  {evex} vpavgw ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
bw_00246:
  {evex} vpavgw zmm17, zmm18, zmm31
bw_00247:
  {evex} vpavgw zmm17{k1}, zmm18, zmm31
bw_00248:
  {evex} vpavgw zmm17{k7}{z}, zmm18, zmm31
bw_00249:
  {evex} vpavgw zmm17, zmm18, zmmword ptr [r13+r12*4+64]
bw_00250:
  {evex} vpavgw zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
bw_00251:
  {evex} vpavgw zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
bw_00252:
  {evex} vpminsb xmm17, xmm18, xmm31
bw_00253:
  {evex} vpminsb xmm17{k1}, xmm18, xmm31
bw_00254:
  {evex} vpminsb xmm17{k7}{z}, xmm18, xmm31
bw_00255:
  {evex} vpminsb xmm17, xmm18, xmmword ptr [r13+r12*4+64]
bw_00256:
  {evex} vpminsb xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
bw_00257:
  {evex} vpminsb xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
bw_00258:
  {evex} vpminsb ymm17, ymm18, ymm31
bw_00259:
  {evex} vpminsb ymm17{k1}, ymm18, ymm31
bw_00260:
  {evex} vpminsb ymm17{k7}{z}, ymm18, ymm31
bw_00261:
  {evex} vpminsb ymm17, ymm18, ymmword ptr [r13+r12*4+64]
bw_00262:
  {evex} vpminsb ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
bw_00263:
  {evex} vpminsb ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
bw_00264:
  {evex} vpminsb zmm17, zmm18, zmm31
bw_00265:
  {evex} vpminsb zmm17{k1}, zmm18, zmm31
bw_00266:
  {evex} vpminsb zmm17{k7}{z}, zmm18, zmm31
bw_00267:
  {evex} vpminsb zmm17, zmm18, zmmword ptr [r13+r12*4+64]
bw_00268:
  {evex} vpminsb zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
bw_00269:
  {evex} vpminsb zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
bw_00270:
  {evex} vpminsw xmm17, xmm18, xmm31
bw_00271:
  {evex} vpminsw xmm17{k1}, xmm18, xmm31
bw_00272:
  {evex} vpminsw xmm17{k7}{z}, xmm18, xmm31
bw_00273:
  {evex} vpminsw xmm17, xmm18, xmmword ptr [r13+r12*4+64]
bw_00274:
  {evex} vpminsw xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
bw_00275:
  {evex} vpminsw xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
bw_00276:
  {evex} vpminsw ymm17, ymm18, ymm31
bw_00277:
  {evex} vpminsw ymm17{k1}, ymm18, ymm31
bw_00278:
  {evex} vpminsw ymm17{k7}{z}, ymm18, ymm31
bw_00279:
  {evex} vpminsw ymm17, ymm18, ymmword ptr [r13+r12*4+64]
bw_00280:
  {evex} vpminsw ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
bw_00281:
  {evex} vpminsw ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
bw_00282:
  {evex} vpminsw zmm17, zmm18, zmm31
bw_00283:
  {evex} vpminsw zmm17{k1}, zmm18, zmm31
bw_00284:
  {evex} vpminsw zmm17{k7}{z}, zmm18, zmm31
bw_00285:
  {evex} vpminsw zmm17, zmm18, zmmword ptr [r13+r12*4+64]
bw_00286:
  {evex} vpminsw zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
bw_00287:
  {evex} vpminsw zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
bw_00288:
  {evex} vpminub xmm17, xmm18, xmm31
bw_00289:
  {evex} vpminub xmm17{k1}, xmm18, xmm31
bw_00290:
  {evex} vpminub xmm17{k7}{z}, xmm18, xmm31
bw_00291:
  {evex} vpminub xmm17, xmm18, xmmword ptr [r13+r12*4+64]
bw_00292:
  {evex} vpminub xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
bw_00293:
  {evex} vpminub xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
bw_00294:
  {evex} vpminub ymm17, ymm18, ymm31
bw_00295:
  {evex} vpminub ymm17{k1}, ymm18, ymm31
bw_00296:
  {evex} vpminub ymm17{k7}{z}, ymm18, ymm31
bw_00297:
  {evex} vpminub ymm17, ymm18, ymmword ptr [r13+r12*4+64]
bw_00298:
  {evex} vpminub ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
bw_00299:
  {evex} vpminub ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
bw_00300:
  {evex} vpminub zmm17, zmm18, zmm31
bw_00301:
  {evex} vpminub zmm17{k1}, zmm18, zmm31
bw_00302:
  {evex} vpminub zmm17{k7}{z}, zmm18, zmm31
bw_00303:
  {evex} vpminub zmm17, zmm18, zmmword ptr [r13+r12*4+64]
bw_00304:
  {evex} vpminub zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
bw_00305:
  {evex} vpminub zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
bw_00306:
  {evex} vpminuw xmm17, xmm18, xmm31
bw_00307:
  {evex} vpminuw xmm17{k1}, xmm18, xmm31
bw_00308:
  {evex} vpminuw xmm17{k7}{z}, xmm18, xmm31
bw_00309:
  {evex} vpminuw xmm17, xmm18, xmmword ptr [r13+r12*4+64]
bw_00310:
  {evex} vpminuw xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
bw_00311:
  {evex} vpminuw xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
bw_00312:
  {evex} vpminuw ymm17, ymm18, ymm31
bw_00313:
  {evex} vpminuw ymm17{k1}, ymm18, ymm31
bw_00314:
  {evex} vpminuw ymm17{k7}{z}, ymm18, ymm31
bw_00315:
  {evex} vpminuw ymm17, ymm18, ymmword ptr [r13+r12*4+64]
bw_00316:
  {evex} vpminuw ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
bw_00317:
  {evex} vpminuw ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
bw_00318:
  {evex} vpminuw zmm17, zmm18, zmm31
bw_00319:
  {evex} vpminuw zmm17{k1}, zmm18, zmm31
bw_00320:
  {evex} vpminuw zmm17{k7}{z}, zmm18, zmm31
bw_00321:
  {evex} vpminuw zmm17, zmm18, zmmword ptr [r13+r12*4+64]
bw_00322:
  {evex} vpminuw zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
bw_00323:
  {evex} vpminuw zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
bw_00324:
  {evex} vpmaxsb xmm17, xmm18, xmm31
bw_00325:
  {evex} vpmaxsb xmm17{k1}, xmm18, xmm31
bw_00326:
  {evex} vpmaxsb xmm17{k7}{z}, xmm18, xmm31
bw_00327:
  {evex} vpmaxsb xmm17, xmm18, xmmword ptr [r13+r12*4+64]
bw_00328:
  {evex} vpmaxsb xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
bw_00329:
  {evex} vpmaxsb xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
bw_00330:
  {evex} vpmaxsb ymm17, ymm18, ymm31
bw_00331:
  {evex} vpmaxsb ymm17{k1}, ymm18, ymm31
bw_00332:
  {evex} vpmaxsb ymm17{k7}{z}, ymm18, ymm31
bw_00333:
  {evex} vpmaxsb ymm17, ymm18, ymmword ptr [r13+r12*4+64]
bw_00334:
  {evex} vpmaxsb ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
bw_00335:
  {evex} vpmaxsb ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
bw_00336:
  {evex} vpmaxsb zmm17, zmm18, zmm31
bw_00337:
  {evex} vpmaxsb zmm17{k1}, zmm18, zmm31
bw_00338:
  {evex} vpmaxsb zmm17{k7}{z}, zmm18, zmm31
bw_00339:
  {evex} vpmaxsb zmm17, zmm18, zmmword ptr [r13+r12*4+64]
bw_00340:
  {evex} vpmaxsb zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
bw_00341:
  {evex} vpmaxsb zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
bw_00342:
  {evex} vpmaxsw xmm17, xmm18, xmm31
bw_00343:
  {evex} vpmaxsw xmm17{k1}, xmm18, xmm31
bw_00344:
  {evex} vpmaxsw xmm17{k7}{z}, xmm18, xmm31
bw_00345:
  {evex} vpmaxsw xmm17, xmm18, xmmword ptr [r13+r12*4+64]
bw_00346:
  {evex} vpmaxsw xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
bw_00347:
  {evex} vpmaxsw xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
bw_00348:
  {evex} vpmaxsw ymm17, ymm18, ymm31
bw_00349:
  {evex} vpmaxsw ymm17{k1}, ymm18, ymm31
bw_00350:
  {evex} vpmaxsw ymm17{k7}{z}, ymm18, ymm31
bw_00351:
  {evex} vpmaxsw ymm17, ymm18, ymmword ptr [r13+r12*4+64]
bw_00352:
  {evex} vpmaxsw ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
bw_00353:
  {evex} vpmaxsw ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
bw_00354:
  {evex} vpmaxsw zmm17, zmm18, zmm31
bw_00355:
  {evex} vpmaxsw zmm17{k1}, zmm18, zmm31
bw_00356:
  {evex} vpmaxsw zmm17{k7}{z}, zmm18, zmm31
bw_00357:
  {evex} vpmaxsw zmm17, zmm18, zmmword ptr [r13+r12*4+64]
bw_00358:
  {evex} vpmaxsw zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
bw_00359:
  {evex} vpmaxsw zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
bw_00360:
  {evex} vpmaxub xmm17, xmm18, xmm31
bw_00361:
  {evex} vpmaxub xmm17{k1}, xmm18, xmm31
bw_00362:
  {evex} vpmaxub xmm17{k7}{z}, xmm18, xmm31
bw_00363:
  {evex} vpmaxub xmm17, xmm18, xmmword ptr [r13+r12*4+64]
bw_00364:
  {evex} vpmaxub xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
bw_00365:
  {evex} vpmaxub xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
bw_00366:
  {evex} vpmaxub ymm17, ymm18, ymm31
bw_00367:
  {evex} vpmaxub ymm17{k1}, ymm18, ymm31
bw_00368:
  {evex} vpmaxub ymm17{k7}{z}, ymm18, ymm31
bw_00369:
  {evex} vpmaxub ymm17, ymm18, ymmword ptr [r13+r12*4+64]
bw_00370:
  {evex} vpmaxub ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
bw_00371:
  {evex} vpmaxub ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
bw_00372:
  {evex} vpmaxub zmm17, zmm18, zmm31
bw_00373:
  {evex} vpmaxub zmm17{k1}, zmm18, zmm31
bw_00374:
  {evex} vpmaxub zmm17{k7}{z}, zmm18, zmm31
bw_00375:
  {evex} vpmaxub zmm17, zmm18, zmmword ptr [r13+r12*4+64]
bw_00376:
  {evex} vpmaxub zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
bw_00377:
  {evex} vpmaxub zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
bw_00378:
  {evex} vpmaxuw xmm17, xmm18, xmm31
bw_00379:
  {evex} vpmaxuw xmm17{k1}, xmm18, xmm31
bw_00380:
  {evex} vpmaxuw xmm17{k7}{z}, xmm18, xmm31
bw_00381:
  {evex} vpmaxuw xmm17, xmm18, xmmword ptr [r13+r12*4+64]
bw_00382:
  {evex} vpmaxuw xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
bw_00383:
  {evex} vpmaxuw xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
bw_00384:
  {evex} vpmaxuw ymm17, ymm18, ymm31
bw_00385:
  {evex} vpmaxuw ymm17{k1}, ymm18, ymm31
bw_00386:
  {evex} vpmaxuw ymm17{k7}{z}, ymm18, ymm31
bw_00387:
  {evex} vpmaxuw ymm17, ymm18, ymmword ptr [r13+r12*4+64]
bw_00388:
  {evex} vpmaxuw ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
bw_00389:
  {evex} vpmaxuw ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
bw_00390:
  {evex} vpmaxuw zmm17, zmm18, zmm31
bw_00391:
  {evex} vpmaxuw zmm17{k1}, zmm18, zmm31
bw_00392:
  {evex} vpmaxuw zmm17{k7}{z}, zmm18, zmm31
bw_00393:
  {evex} vpmaxuw zmm17, zmm18, zmmword ptr [r13+r12*4+64]
bw_00394:
  {evex} vpmaxuw zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
bw_00395:
  {evex} vpmaxuw zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
bw_00396:
  {evex} vpaddb xmm0{k3}{z}, xmm11, xmm3
bw_00397:
  {evex} vpaddb xmm7{k3}{z}, xmm18, xmm20
bw_00398:
  {evex} vpaddb xmm15{k3}{z}, xmm26, xmm12
bw_00399:
  {evex} vpaddb xmm16{k3}{z}, xmm27, xmm19
bw_00400:
  {evex} vpaddb xmm23{k3}{z}, xmm2, xmm4
bw_00401:
  {evex} vpaddb xmm31{k3}{z}, xmm10, xmm28
bw_00402:
  {evex} vpaddb ymm0{k3}{z}, ymm11, ymm3
bw_00403:
  {evex} vpaddb ymm7{k3}{z}, ymm18, ymm20
bw_00404:
  {evex} vpaddb ymm15{k3}{z}, ymm26, ymm12
bw_00405:
  {evex} vpaddb ymm16{k3}{z}, ymm27, ymm19
bw_00406:
  {evex} vpaddb ymm23{k3}{z}, ymm2, ymm4
bw_00407:
  {evex} vpaddb ymm31{k3}{z}, ymm10, ymm28
bw_00408:
  {evex} vpaddb zmm0{k3}{z}, zmm11, zmm3
bw_00409:
  {evex} vpaddb zmm7{k3}{z}, zmm18, zmm20
bw_00410:
  {evex} vpaddb zmm15{k3}{z}, zmm26, zmm12
bw_00411:
  {evex} vpaddb zmm16{k3}{z}, zmm27, zmm19
bw_00412:
  {evex} vpaddb zmm23{k3}{z}, zmm2, zmm4
bw_00413:
  {evex} vpaddb zmm31{k3}{z}, zmm10, zmm28
bw_00414:
  {evex} vpaddw xmm0{k3}{z}, xmm11, xmm3
bw_00415:
  {evex} vpaddw xmm7{k3}{z}, xmm18, xmm20
bw_00416:
  {evex} vpaddw xmm15{k3}{z}, xmm26, xmm12
bw_00417:
  {evex} vpaddw xmm16{k3}{z}, xmm27, xmm19
bw_00418:
  {evex} vpaddw xmm23{k3}{z}, xmm2, xmm4
bw_00419:
  {evex} vpaddw xmm31{k3}{z}, xmm10, xmm28
bw_00420:
  {evex} vpaddw ymm0{k3}{z}, ymm11, ymm3
bw_00421:
  {evex} vpaddw ymm7{k3}{z}, ymm18, ymm20
bw_00422:
  {evex} vpaddw ymm15{k3}{z}, ymm26, ymm12
bw_00423:
  {evex} vpaddw ymm16{k3}{z}, ymm27, ymm19
bw_00424:
  {evex} vpaddw ymm23{k3}{z}, ymm2, ymm4
bw_00425:
  {evex} vpaddw ymm31{k3}{z}, ymm10, ymm28
bw_00426:
  {evex} vpaddw zmm0{k3}{z}, zmm11, zmm3
bw_00427:
  {evex} vpaddw zmm7{k3}{z}, zmm18, zmm20
bw_00428:
  {evex} vpaddw zmm15{k3}{z}, zmm26, zmm12
bw_00429:
  {evex} vpaddw zmm16{k3}{z}, zmm27, zmm19
bw_00430:
  {evex} vpaddw zmm23{k3}{z}, zmm2, zmm4
bw_00431:
  {evex} vpaddw zmm31{k3}{z}, zmm10, zmm28
bw_00432:
  {evex} vpsubb xmm0{k3}{z}, xmm11, xmm3
bw_00433:
  {evex} vpsubb xmm7{k3}{z}, xmm18, xmm20
bw_00434:
  {evex} vpsubb xmm15{k3}{z}, xmm26, xmm12
bw_00435:
  {evex} vpsubb xmm16{k3}{z}, xmm27, xmm19
bw_00436:
  {evex} vpsubb xmm23{k3}{z}, xmm2, xmm4
bw_00437:
  {evex} vpsubb xmm31{k3}{z}, xmm10, xmm28
bw_00438:
  {evex} vpsubb ymm0{k3}{z}, ymm11, ymm3
bw_00439:
  {evex} vpsubb ymm7{k3}{z}, ymm18, ymm20
bw_00440:
  {evex} vpsubb ymm15{k3}{z}, ymm26, ymm12
bw_00441:
  {evex} vpsubb ymm16{k3}{z}, ymm27, ymm19
bw_00442:
  {evex} vpsubb ymm23{k3}{z}, ymm2, ymm4
bw_00443:
  {evex} vpsubb ymm31{k3}{z}, ymm10, ymm28
bw_00444:
  {evex} vpsubb zmm0{k3}{z}, zmm11, zmm3
bw_00445:
  {evex} vpsubb zmm7{k3}{z}, zmm18, zmm20
bw_00446:
  {evex} vpsubb zmm15{k3}{z}, zmm26, zmm12
bw_00447:
  {evex} vpsubb zmm16{k3}{z}, zmm27, zmm19
bw_00448:
  {evex} vpsubb zmm23{k3}{z}, zmm2, zmm4
bw_00449:
  {evex} vpsubb zmm31{k3}{z}, zmm10, zmm28
bw_00450:
  {evex} vpsubw xmm0{k3}{z}, xmm11, xmm3
bw_00451:
  {evex} vpsubw xmm7{k3}{z}, xmm18, xmm20
bw_00452:
  {evex} vpsubw xmm15{k3}{z}, xmm26, xmm12
bw_00453:
  {evex} vpsubw xmm16{k3}{z}, xmm27, xmm19
bw_00454:
  {evex} vpsubw xmm23{k3}{z}, xmm2, xmm4
bw_00455:
  {evex} vpsubw xmm31{k3}{z}, xmm10, xmm28
bw_00456:
  {evex} vpsubw ymm0{k3}{z}, ymm11, ymm3
bw_00457:
  {evex} vpsubw ymm7{k3}{z}, ymm18, ymm20
bw_00458:
  {evex} vpsubw ymm15{k3}{z}, ymm26, ymm12
bw_00459:
  {evex} vpsubw ymm16{k3}{z}, ymm27, ymm19
bw_00460:
  {evex} vpsubw ymm23{k3}{z}, ymm2, ymm4
bw_00461:
  {evex} vpsubw ymm31{k3}{z}, ymm10, ymm28
bw_00462:
  {evex} vpsubw zmm0{k3}{z}, zmm11, zmm3
bw_00463:
  {evex} vpsubw zmm7{k3}{z}, zmm18, zmm20
bw_00464:
  {evex} vpsubw zmm15{k3}{z}, zmm26, zmm12
bw_00465:
  {evex} vpsubw zmm16{k3}{z}, zmm27, zmm19
bw_00466:
  {evex} vpsubw zmm23{k3}{z}, zmm2, zmm4
bw_00467:
  {evex} vpsubw zmm31{k3}{z}, zmm10, zmm28
bw_00468:
  {evex} vpaddsb xmm0{k3}{z}, xmm11, xmm3
bw_00469:
  {evex} vpaddsb xmm7{k3}{z}, xmm18, xmm20
bw_00470:
  {evex} vpaddsb xmm15{k3}{z}, xmm26, xmm12
bw_00471:
  {evex} vpaddsb xmm16{k3}{z}, xmm27, xmm19
bw_00472:
  {evex} vpaddsb xmm23{k3}{z}, xmm2, xmm4
bw_00473:
  {evex} vpaddsb xmm31{k3}{z}, xmm10, xmm28
bw_00474:
  {evex} vpaddsb ymm0{k3}{z}, ymm11, ymm3
bw_00475:
  {evex} vpaddsb ymm7{k3}{z}, ymm18, ymm20
bw_00476:
  {evex} vpaddsb ymm15{k3}{z}, ymm26, ymm12
bw_00477:
  {evex} vpaddsb ymm16{k3}{z}, ymm27, ymm19
bw_00478:
  {evex} vpaddsb ymm23{k3}{z}, ymm2, ymm4
bw_00479:
  {evex} vpaddsb ymm31{k3}{z}, ymm10, ymm28
bw_00480:
  {evex} vpaddsb zmm0{k3}{z}, zmm11, zmm3
bw_00481:
  {evex} vpaddsb zmm7{k3}{z}, zmm18, zmm20
bw_00482:
  {evex} vpaddsb zmm15{k3}{z}, zmm26, zmm12
bw_00483:
  {evex} vpaddsb zmm16{k3}{z}, zmm27, zmm19
bw_00484:
  {evex} vpaddsb zmm23{k3}{z}, zmm2, zmm4
bw_00485:
  {evex} vpaddsb zmm31{k3}{z}, zmm10, zmm28
bw_00486:
  {evex} vpaddsw xmm0{k3}{z}, xmm11, xmm3
bw_00487:
  {evex} vpaddsw xmm7{k3}{z}, xmm18, xmm20
bw_00488:
  {evex} vpaddsw xmm15{k3}{z}, xmm26, xmm12
bw_00489:
  {evex} vpaddsw xmm16{k3}{z}, xmm27, xmm19
bw_00490:
  {evex} vpaddsw xmm23{k3}{z}, xmm2, xmm4
bw_00491:
  {evex} vpaddsw xmm31{k3}{z}, xmm10, xmm28
bw_00492:
  {evex} vpaddsw ymm0{k3}{z}, ymm11, ymm3
bw_00493:
  {evex} vpaddsw ymm7{k3}{z}, ymm18, ymm20
bw_00494:
  {evex} vpaddsw ymm15{k3}{z}, ymm26, ymm12
bw_00495:
  {evex} vpaddsw ymm16{k3}{z}, ymm27, ymm19
bw_00496:
  {evex} vpaddsw ymm23{k3}{z}, ymm2, ymm4
bw_00497:
  {evex} vpaddsw ymm31{k3}{z}, ymm10, ymm28
bw_00498:
  {evex} vpaddsw zmm0{k3}{z}, zmm11, zmm3
bw_00499:
  {evex} vpaddsw zmm7{k3}{z}, zmm18, zmm20
bw_00500:
  {evex} vpaddsw zmm15{k3}{z}, zmm26, zmm12
bw_00501:
  {evex} vpaddsw zmm16{k3}{z}, zmm27, zmm19
bw_00502:
  {evex} vpaddsw zmm23{k3}{z}, zmm2, zmm4
bw_00503:
  {evex} vpaddsw zmm31{k3}{z}, zmm10, zmm28
bw_00504:
  {evex} vpaddusb xmm0{k3}{z}, xmm11, xmm3
bw_00505:
  {evex} vpaddusb xmm7{k3}{z}, xmm18, xmm20
bw_00506:
  {evex} vpaddusb xmm15{k3}{z}, xmm26, xmm12
bw_00507:
  {evex} vpaddusb xmm16{k3}{z}, xmm27, xmm19
bw_00508:
  {evex} vpaddusb xmm23{k3}{z}, xmm2, xmm4
bw_00509:
  {evex} vpaddusb xmm31{k3}{z}, xmm10, xmm28
bw_00510:
  {evex} vpaddusb ymm0{k3}{z}, ymm11, ymm3
bw_00511:
  {evex} vpaddusb ymm7{k3}{z}, ymm18, ymm20
bw_00512:
  {evex} vpaddusb ymm15{k3}{z}, ymm26, ymm12
bw_00513:
  {evex} vpaddusb ymm16{k3}{z}, ymm27, ymm19
bw_00514:
  {evex} vpaddusb ymm23{k3}{z}, ymm2, ymm4
bw_00515:
  {evex} vpaddusb ymm31{k3}{z}, ymm10, ymm28
bw_00516:
  {evex} vpaddusb zmm0{k3}{z}, zmm11, zmm3
bw_00517:
  {evex} vpaddusb zmm7{k3}{z}, zmm18, zmm20
bw_00518:
  {evex} vpaddusb zmm15{k3}{z}, zmm26, zmm12
bw_00519:
  {evex} vpaddusb zmm16{k3}{z}, zmm27, zmm19
bw_00520:
  {evex} vpaddusb zmm23{k3}{z}, zmm2, zmm4
bw_00521:
  {evex} vpaddusb zmm31{k3}{z}, zmm10, zmm28
bw_00522:
  {evex} vpaddusw xmm0{k3}{z}, xmm11, xmm3
bw_00523:
  {evex} vpaddusw xmm7{k3}{z}, xmm18, xmm20
bw_00524:
  {evex} vpaddusw xmm15{k3}{z}, xmm26, xmm12
bw_00525:
  {evex} vpaddusw xmm16{k3}{z}, xmm27, xmm19
bw_00526:
  {evex} vpaddusw xmm23{k3}{z}, xmm2, xmm4
bw_00527:
  {evex} vpaddusw xmm31{k3}{z}, xmm10, xmm28
bw_00528:
  {evex} vpaddusw ymm0{k3}{z}, ymm11, ymm3
bw_00529:
  {evex} vpaddusw ymm7{k3}{z}, ymm18, ymm20
bw_00530:
  {evex} vpaddusw ymm15{k3}{z}, ymm26, ymm12
bw_00531:
  {evex} vpaddusw ymm16{k3}{z}, ymm27, ymm19
bw_00532:
  {evex} vpaddusw ymm23{k3}{z}, ymm2, ymm4
bw_00533:
  {evex} vpaddusw ymm31{k3}{z}, ymm10, ymm28
bw_00534:
  {evex} vpaddusw zmm0{k3}{z}, zmm11, zmm3
bw_00535:
  {evex} vpaddusw zmm7{k3}{z}, zmm18, zmm20
bw_00536:
  {evex} vpaddusw zmm15{k3}{z}, zmm26, zmm12
bw_00537:
  {evex} vpaddusw zmm16{k3}{z}, zmm27, zmm19
bw_00538:
  {evex} vpaddusw zmm23{k3}{z}, zmm2, zmm4
bw_00539:
  {evex} vpaddusw zmm31{k3}{z}, zmm10, zmm28
bw_00540:
  {evex} vpsubsb xmm0{k3}{z}, xmm11, xmm3
bw_00541:
  {evex} vpsubsb xmm7{k3}{z}, xmm18, xmm20
bw_00542:
  {evex} vpsubsb xmm15{k3}{z}, xmm26, xmm12
bw_00543:
  {evex} vpsubsb xmm16{k3}{z}, xmm27, xmm19
bw_00544:
  {evex} vpsubsb xmm23{k3}{z}, xmm2, xmm4
bw_00545:
  {evex} vpsubsb xmm31{k3}{z}, xmm10, xmm28
bw_00546:
  {evex} vpsubsb ymm0{k3}{z}, ymm11, ymm3
bw_00547:
  {evex} vpsubsb ymm7{k3}{z}, ymm18, ymm20
bw_00548:
  {evex} vpsubsb ymm15{k3}{z}, ymm26, ymm12
bw_00549:
  {evex} vpsubsb ymm16{k3}{z}, ymm27, ymm19
bw_00550:
  {evex} vpsubsb ymm23{k3}{z}, ymm2, ymm4
bw_00551:
  {evex} vpsubsb ymm31{k3}{z}, ymm10, ymm28
bw_00552:
  {evex} vpsubsb zmm0{k3}{z}, zmm11, zmm3
bw_00553:
  {evex} vpsubsb zmm7{k3}{z}, zmm18, zmm20
bw_00554:
  {evex} vpsubsb zmm15{k3}{z}, zmm26, zmm12
bw_00555:
  {evex} vpsubsb zmm16{k3}{z}, zmm27, zmm19
bw_00556:
  {evex} vpsubsb zmm23{k3}{z}, zmm2, zmm4
bw_00557:
  {evex} vpsubsb zmm31{k3}{z}, zmm10, zmm28
bw_00558:
  {evex} vpsubsw xmm0{k3}{z}, xmm11, xmm3
bw_00559:
  {evex} vpsubsw xmm7{k3}{z}, xmm18, xmm20
bw_00560:
  {evex} vpsubsw xmm15{k3}{z}, xmm26, xmm12
bw_00561:
  {evex} vpsubsw xmm16{k3}{z}, xmm27, xmm19
bw_00562:
  {evex} vpsubsw xmm23{k3}{z}, xmm2, xmm4
bw_00563:
  {evex} vpsubsw xmm31{k3}{z}, xmm10, xmm28
bw_00564:
  {evex} vpsubsw ymm0{k3}{z}, ymm11, ymm3
bw_00565:
  {evex} vpsubsw ymm7{k3}{z}, ymm18, ymm20
bw_00566:
  {evex} vpsubsw ymm15{k3}{z}, ymm26, ymm12
bw_00567:
  {evex} vpsubsw ymm16{k3}{z}, ymm27, ymm19
bw_00568:
  {evex} vpsubsw ymm23{k3}{z}, ymm2, ymm4
bw_00569:
  {evex} vpsubsw ymm31{k3}{z}, ymm10, ymm28
bw_00570:
  {evex} vpsubsw zmm0{k3}{z}, zmm11, zmm3
bw_00571:
  {evex} vpsubsw zmm7{k3}{z}, zmm18, zmm20
bw_00572:
  {evex} vpsubsw zmm15{k3}{z}, zmm26, zmm12
bw_00573:
  {evex} vpsubsw zmm16{k3}{z}, zmm27, zmm19
bw_00574:
  {evex} vpsubsw zmm23{k3}{z}, zmm2, zmm4
bw_00575:
  {evex} vpsubsw zmm31{k3}{z}, zmm10, zmm28
bw_00576:
  {evex} vpsubusb xmm0{k3}{z}, xmm11, xmm3
bw_00577:
  {evex} vpsubusb xmm7{k3}{z}, xmm18, xmm20
bw_00578:
  {evex} vpsubusb xmm15{k3}{z}, xmm26, xmm12
bw_00579:
  {evex} vpsubusb xmm16{k3}{z}, xmm27, xmm19
bw_00580:
  {evex} vpsubusb xmm23{k3}{z}, xmm2, xmm4
bw_00581:
  {evex} vpsubusb xmm31{k3}{z}, xmm10, xmm28
bw_00582:
  {evex} vpsubusb ymm0{k3}{z}, ymm11, ymm3
bw_00583:
  {evex} vpsubusb ymm7{k3}{z}, ymm18, ymm20
bw_00584:
  {evex} vpsubusb ymm15{k3}{z}, ymm26, ymm12
bw_00585:
  {evex} vpsubusb ymm16{k3}{z}, ymm27, ymm19
bw_00586:
  {evex} vpsubusb ymm23{k3}{z}, ymm2, ymm4
bw_00587:
  {evex} vpsubusb ymm31{k3}{z}, ymm10, ymm28
bw_00588:
  {evex} vpsubusb zmm0{k3}{z}, zmm11, zmm3
bw_00589:
  {evex} vpsubusb zmm7{k3}{z}, zmm18, zmm20
bw_00590:
  {evex} vpsubusb zmm15{k3}{z}, zmm26, zmm12
bw_00591:
  {evex} vpsubusb zmm16{k3}{z}, zmm27, zmm19
bw_00592:
  {evex} vpsubusb zmm23{k3}{z}, zmm2, zmm4
bw_00593:
  {evex} vpsubusb zmm31{k3}{z}, zmm10, zmm28
bw_00594:
  {evex} vpsubusw xmm0{k3}{z}, xmm11, xmm3
bw_00595:
  {evex} vpsubusw xmm7{k3}{z}, xmm18, xmm20
bw_00596:
  {evex} vpsubusw xmm15{k3}{z}, xmm26, xmm12
bw_00597:
  {evex} vpsubusw xmm16{k3}{z}, xmm27, xmm19
bw_00598:
  {evex} vpsubusw xmm23{k3}{z}, xmm2, xmm4
bw_00599:
  {evex} vpsubusw xmm31{k3}{z}, xmm10, xmm28
bw_00600:
  {evex} vpsubusw ymm0{k3}{z}, ymm11, ymm3
bw_00601:
  {evex} vpsubusw ymm7{k3}{z}, ymm18, ymm20
bw_00602:
  {evex} vpsubusw ymm15{k3}{z}, ymm26, ymm12
bw_00603:
  {evex} vpsubusw ymm16{k3}{z}, ymm27, ymm19
bw_00604:
  {evex} vpsubusw ymm23{k3}{z}, ymm2, ymm4
bw_00605:
  {evex} vpsubusw ymm31{k3}{z}, ymm10, ymm28
bw_00606:
  {evex} vpsubusw zmm0{k3}{z}, zmm11, zmm3
bw_00607:
  {evex} vpsubusw zmm7{k3}{z}, zmm18, zmm20
bw_00608:
  {evex} vpsubusw zmm15{k3}{z}, zmm26, zmm12
bw_00609:
  {evex} vpsubusw zmm16{k3}{z}, zmm27, zmm19
bw_00610:
  {evex} vpsubusw zmm23{k3}{z}, zmm2, zmm4
bw_00611:
  {evex} vpsubusw zmm31{k3}{z}, zmm10, zmm28
bw_00612:
  {evex} vpavgb xmm0{k3}{z}, xmm11, xmm3
bw_00613:
  {evex} vpavgb xmm7{k3}{z}, xmm18, xmm20
bw_00614:
  {evex} vpavgb xmm15{k3}{z}, xmm26, xmm12
bw_00615:
  {evex} vpavgb xmm16{k3}{z}, xmm27, xmm19
bw_00616:
  {evex} vpavgb xmm23{k3}{z}, xmm2, xmm4
bw_00617:
  {evex} vpavgb xmm31{k3}{z}, xmm10, xmm28
bw_00618:
  {evex} vpavgb ymm0{k3}{z}, ymm11, ymm3
bw_00619:
  {evex} vpavgb ymm7{k3}{z}, ymm18, ymm20
bw_00620:
  {evex} vpavgb ymm15{k3}{z}, ymm26, ymm12
bw_00621:
  {evex} vpavgb ymm16{k3}{z}, ymm27, ymm19
bw_00622:
  {evex} vpavgb ymm23{k3}{z}, ymm2, ymm4
bw_00623:
  {evex} vpavgb ymm31{k3}{z}, ymm10, ymm28
bw_00624:
  {evex} vpavgb zmm0{k3}{z}, zmm11, zmm3
bw_00625:
  {evex} vpavgb zmm7{k3}{z}, zmm18, zmm20
bw_00626:
  {evex} vpavgb zmm15{k3}{z}, zmm26, zmm12
bw_00627:
  {evex} vpavgb zmm16{k3}{z}, zmm27, zmm19
bw_00628:
  {evex} vpavgb zmm23{k3}{z}, zmm2, zmm4
bw_00629:
  {evex} vpavgb zmm31{k3}{z}, zmm10, zmm28
bw_00630:
  {evex} vpavgw xmm0{k3}{z}, xmm11, xmm3
bw_00631:
  {evex} vpavgw xmm7{k3}{z}, xmm18, xmm20
bw_00632:
  {evex} vpavgw xmm15{k3}{z}, xmm26, xmm12
bw_00633:
  {evex} vpavgw xmm16{k3}{z}, xmm27, xmm19
bw_00634:
  {evex} vpavgw xmm23{k3}{z}, xmm2, xmm4
bw_00635:
  {evex} vpavgw xmm31{k3}{z}, xmm10, xmm28
bw_00636:
  {evex} vpavgw ymm0{k3}{z}, ymm11, ymm3
bw_00637:
  {evex} vpavgw ymm7{k3}{z}, ymm18, ymm20
bw_00638:
  {evex} vpavgw ymm15{k3}{z}, ymm26, ymm12
bw_00639:
  {evex} vpavgw ymm16{k3}{z}, ymm27, ymm19
bw_00640:
  {evex} vpavgw ymm23{k3}{z}, ymm2, ymm4
bw_00641:
  {evex} vpavgw ymm31{k3}{z}, ymm10, ymm28
bw_00642:
  {evex} vpavgw zmm0{k3}{z}, zmm11, zmm3
bw_00643:
  {evex} vpavgw zmm7{k3}{z}, zmm18, zmm20
bw_00644:
  {evex} vpavgw zmm15{k3}{z}, zmm26, zmm12
bw_00645:
  {evex} vpavgw zmm16{k3}{z}, zmm27, zmm19
bw_00646:
  {evex} vpavgw zmm23{k3}{z}, zmm2, zmm4
bw_00647:
  {evex} vpavgw zmm31{k3}{z}, zmm10, zmm28
bw_00648:
  {evex} vpminsb xmm0{k3}{z}, xmm11, xmm3
bw_00649:
  {evex} vpminsb xmm7{k3}{z}, xmm18, xmm20
bw_00650:
  {evex} vpminsb xmm15{k3}{z}, xmm26, xmm12
bw_00651:
  {evex} vpminsb xmm16{k3}{z}, xmm27, xmm19
bw_00652:
  {evex} vpminsb xmm23{k3}{z}, xmm2, xmm4
bw_00653:
  {evex} vpminsb xmm31{k3}{z}, xmm10, xmm28
bw_00654:
  {evex} vpminsb ymm0{k3}{z}, ymm11, ymm3
bw_00655:
  {evex} vpminsb ymm7{k3}{z}, ymm18, ymm20
bw_00656:
  {evex} vpminsb ymm15{k3}{z}, ymm26, ymm12
bw_00657:
  {evex} vpminsb ymm16{k3}{z}, ymm27, ymm19
bw_00658:
  {evex} vpminsb ymm23{k3}{z}, ymm2, ymm4
bw_00659:
  {evex} vpminsb ymm31{k3}{z}, ymm10, ymm28
bw_00660:
  {evex} vpminsb zmm0{k3}{z}, zmm11, zmm3
bw_00661:
  {evex} vpminsb zmm7{k3}{z}, zmm18, zmm20
bw_00662:
  {evex} vpminsb zmm15{k3}{z}, zmm26, zmm12
bw_00663:
  {evex} vpminsb zmm16{k3}{z}, zmm27, zmm19
bw_00664:
  {evex} vpminsb zmm23{k3}{z}, zmm2, zmm4
bw_00665:
  {evex} vpminsb zmm31{k3}{z}, zmm10, zmm28
bw_00666:
  {evex} vpminsw xmm0{k3}{z}, xmm11, xmm3
bw_00667:
  {evex} vpminsw xmm7{k3}{z}, xmm18, xmm20
bw_00668:
  {evex} vpminsw xmm15{k3}{z}, xmm26, xmm12
bw_00669:
  {evex} vpminsw xmm16{k3}{z}, xmm27, xmm19
bw_00670:
  {evex} vpminsw xmm23{k3}{z}, xmm2, xmm4
bw_00671:
  {evex} vpminsw xmm31{k3}{z}, xmm10, xmm28
bw_00672:
  {evex} vpminsw ymm0{k3}{z}, ymm11, ymm3
bw_00673:
  {evex} vpminsw ymm7{k3}{z}, ymm18, ymm20
bw_00674:
  {evex} vpminsw ymm15{k3}{z}, ymm26, ymm12
bw_00675:
  {evex} vpminsw ymm16{k3}{z}, ymm27, ymm19
bw_00676:
  {evex} vpminsw ymm23{k3}{z}, ymm2, ymm4
bw_00677:
  {evex} vpminsw ymm31{k3}{z}, ymm10, ymm28
bw_00678:
  {evex} vpminsw zmm0{k3}{z}, zmm11, zmm3
bw_00679:
  {evex} vpminsw zmm7{k3}{z}, zmm18, zmm20
bw_00680:
  {evex} vpminsw zmm15{k3}{z}, zmm26, zmm12
bw_00681:
  {evex} vpminsw zmm16{k3}{z}, zmm27, zmm19
bw_00682:
  {evex} vpminsw zmm23{k3}{z}, zmm2, zmm4
bw_00683:
  {evex} vpminsw zmm31{k3}{z}, zmm10, zmm28
bw_00684:
  {evex} vpminub xmm0{k3}{z}, xmm11, xmm3
bw_00685:
  {evex} vpminub xmm7{k3}{z}, xmm18, xmm20
bw_00686:
  {evex} vpminub xmm15{k3}{z}, xmm26, xmm12
bw_00687:
  {evex} vpminub xmm16{k3}{z}, xmm27, xmm19
bw_00688:
  {evex} vpminub xmm23{k3}{z}, xmm2, xmm4
bw_00689:
  {evex} vpminub xmm31{k3}{z}, xmm10, xmm28
bw_00690:
  {evex} vpminub ymm0{k3}{z}, ymm11, ymm3
bw_00691:
  {evex} vpminub ymm7{k3}{z}, ymm18, ymm20
bw_00692:
  {evex} vpminub ymm15{k3}{z}, ymm26, ymm12
bw_00693:
  {evex} vpminub ymm16{k3}{z}, ymm27, ymm19
bw_00694:
  {evex} vpminub ymm23{k3}{z}, ymm2, ymm4
bw_00695:
  {evex} vpminub ymm31{k3}{z}, ymm10, ymm28
bw_00696:
  {evex} vpminub zmm0{k3}{z}, zmm11, zmm3
bw_00697:
  {evex} vpminub zmm7{k3}{z}, zmm18, zmm20
bw_00698:
  {evex} vpminub zmm15{k3}{z}, zmm26, zmm12
bw_00699:
  {evex} vpminub zmm16{k3}{z}, zmm27, zmm19
bw_00700:
  {evex} vpminub zmm23{k3}{z}, zmm2, zmm4
bw_00701:
  {evex} vpminub zmm31{k3}{z}, zmm10, zmm28
bw_00702:
  {evex} vpminuw xmm0{k3}{z}, xmm11, xmm3
bw_00703:
  {evex} vpminuw xmm7{k3}{z}, xmm18, xmm20
bw_00704:
  {evex} vpminuw xmm15{k3}{z}, xmm26, xmm12
bw_00705:
  {evex} vpminuw xmm16{k3}{z}, xmm27, xmm19
bw_00706:
  {evex} vpminuw xmm23{k3}{z}, xmm2, xmm4
bw_00707:
  {evex} vpminuw xmm31{k3}{z}, xmm10, xmm28
bw_00708:
  {evex} vpminuw ymm0{k3}{z}, ymm11, ymm3
bw_00709:
  {evex} vpminuw ymm7{k3}{z}, ymm18, ymm20
bw_00710:
  {evex} vpminuw ymm15{k3}{z}, ymm26, ymm12
bw_00711:
  {evex} vpminuw ymm16{k3}{z}, ymm27, ymm19
bw_00712:
  {evex} vpminuw ymm23{k3}{z}, ymm2, ymm4
bw_00713:
  {evex} vpminuw ymm31{k3}{z}, ymm10, ymm28
bw_00714:
  {evex} vpminuw zmm0{k3}{z}, zmm11, zmm3
bw_00715:
  {evex} vpminuw zmm7{k3}{z}, zmm18, zmm20
bw_00716:
  {evex} vpminuw zmm15{k3}{z}, zmm26, zmm12
bw_00717:
  {evex} vpminuw zmm16{k3}{z}, zmm27, zmm19
bw_00718:
  {evex} vpminuw zmm23{k3}{z}, zmm2, zmm4
bw_00719:
  {evex} vpminuw zmm31{k3}{z}, zmm10, zmm28
bw_00720:
  {evex} vpmaxsb xmm0{k3}{z}, xmm11, xmm3
bw_00721:
  {evex} vpmaxsb xmm7{k3}{z}, xmm18, xmm20
bw_00722:
  {evex} vpmaxsb xmm15{k3}{z}, xmm26, xmm12
bw_00723:
  {evex} vpmaxsb xmm16{k3}{z}, xmm27, xmm19
bw_00724:
  {evex} vpmaxsb xmm23{k3}{z}, xmm2, xmm4
bw_00725:
  {evex} vpmaxsb xmm31{k3}{z}, xmm10, xmm28
bw_00726:
  {evex} vpmaxsb ymm0{k3}{z}, ymm11, ymm3
bw_00727:
  {evex} vpmaxsb ymm7{k3}{z}, ymm18, ymm20
bw_00728:
  {evex} vpmaxsb ymm15{k3}{z}, ymm26, ymm12
bw_00729:
  {evex} vpmaxsb ymm16{k3}{z}, ymm27, ymm19
bw_00730:
  {evex} vpmaxsb ymm23{k3}{z}, ymm2, ymm4
bw_00731:
  {evex} vpmaxsb ymm31{k3}{z}, ymm10, ymm28
bw_00732:
  {evex} vpmaxsb zmm0{k3}{z}, zmm11, zmm3
bw_00733:
  {evex} vpmaxsb zmm7{k3}{z}, zmm18, zmm20
bw_00734:
  {evex} vpmaxsb zmm15{k3}{z}, zmm26, zmm12
bw_00735:
  {evex} vpmaxsb zmm16{k3}{z}, zmm27, zmm19
bw_00736:
  {evex} vpmaxsb zmm23{k3}{z}, zmm2, zmm4
bw_00737:
  {evex} vpmaxsb zmm31{k3}{z}, zmm10, zmm28
bw_00738:
  {evex} vpmaxsw xmm0{k3}{z}, xmm11, xmm3
bw_00739:
  {evex} vpmaxsw xmm7{k3}{z}, xmm18, xmm20
bw_00740:
  {evex} vpmaxsw xmm15{k3}{z}, xmm26, xmm12
bw_00741:
  {evex} vpmaxsw xmm16{k3}{z}, xmm27, xmm19
bw_00742:
  {evex} vpmaxsw xmm23{k3}{z}, xmm2, xmm4
bw_00743:
  {evex} vpmaxsw xmm31{k3}{z}, xmm10, xmm28
bw_00744:
  {evex} vpmaxsw ymm0{k3}{z}, ymm11, ymm3
bw_00745:
  {evex} vpmaxsw ymm7{k3}{z}, ymm18, ymm20
bw_00746:
  {evex} vpmaxsw ymm15{k3}{z}, ymm26, ymm12
bw_00747:
  {evex} vpmaxsw ymm16{k3}{z}, ymm27, ymm19
bw_00748:
  {evex} vpmaxsw ymm23{k3}{z}, ymm2, ymm4
bw_00749:
  {evex} vpmaxsw ymm31{k3}{z}, ymm10, ymm28
bw_00750:
  {evex} vpmaxsw zmm0{k3}{z}, zmm11, zmm3
bw_00751:
  {evex} vpmaxsw zmm7{k3}{z}, zmm18, zmm20
bw_00752:
  {evex} vpmaxsw zmm15{k3}{z}, zmm26, zmm12
bw_00753:
  {evex} vpmaxsw zmm16{k3}{z}, zmm27, zmm19
bw_00754:
  {evex} vpmaxsw zmm23{k3}{z}, zmm2, zmm4
bw_00755:
  {evex} vpmaxsw zmm31{k3}{z}, zmm10, zmm28
bw_00756:
  {evex} vpmaxub xmm0{k3}{z}, xmm11, xmm3
bw_00757:
  {evex} vpmaxub xmm7{k3}{z}, xmm18, xmm20
bw_00758:
  {evex} vpmaxub xmm15{k3}{z}, xmm26, xmm12
bw_00759:
  {evex} vpmaxub xmm16{k3}{z}, xmm27, xmm19
bw_00760:
  {evex} vpmaxub xmm23{k3}{z}, xmm2, xmm4
bw_00761:
  {evex} vpmaxub xmm31{k3}{z}, xmm10, xmm28
bw_00762:
  {evex} vpmaxub ymm0{k3}{z}, ymm11, ymm3
bw_00763:
  {evex} vpmaxub ymm7{k3}{z}, ymm18, ymm20
bw_00764:
  {evex} vpmaxub ymm15{k3}{z}, ymm26, ymm12
bw_00765:
  {evex} vpmaxub ymm16{k3}{z}, ymm27, ymm19
bw_00766:
  {evex} vpmaxub ymm23{k3}{z}, ymm2, ymm4
bw_00767:
  {evex} vpmaxub ymm31{k3}{z}, ymm10, ymm28
bw_00768:
  {evex} vpmaxub zmm0{k3}{z}, zmm11, zmm3
bw_00769:
  {evex} vpmaxub zmm7{k3}{z}, zmm18, zmm20
bw_00770:
  {evex} vpmaxub zmm15{k3}{z}, zmm26, zmm12
bw_00771:
  {evex} vpmaxub zmm16{k3}{z}, zmm27, zmm19
bw_00772:
  {evex} vpmaxub zmm23{k3}{z}, zmm2, zmm4
bw_00773:
  {evex} vpmaxub zmm31{k3}{z}, zmm10, zmm28
bw_00774:
  {evex} vpmaxuw xmm0{k3}{z}, xmm11, xmm3
bw_00775:
  {evex} vpmaxuw xmm7{k3}{z}, xmm18, xmm20
bw_00776:
  {evex} vpmaxuw xmm15{k3}{z}, xmm26, xmm12
bw_00777:
  {evex} vpmaxuw xmm16{k3}{z}, xmm27, xmm19
bw_00778:
  {evex} vpmaxuw xmm23{k3}{z}, xmm2, xmm4
bw_00779:
  {evex} vpmaxuw xmm31{k3}{z}, xmm10, xmm28
bw_00780:
  {evex} vpmaxuw ymm0{k3}{z}, ymm11, ymm3
bw_00781:
  {evex} vpmaxuw ymm7{k3}{z}, ymm18, ymm20
bw_00782:
  {evex} vpmaxuw ymm15{k3}{z}, ymm26, ymm12
bw_00783:
  {evex} vpmaxuw ymm16{k3}{z}, ymm27, ymm19
bw_00784:
  {evex} vpmaxuw ymm23{k3}{z}, ymm2, ymm4
bw_00785:
  {evex} vpmaxuw ymm31{k3}{z}, ymm10, ymm28
bw_00786:
  {evex} vpmaxuw zmm0{k3}{z}, zmm11, zmm3
bw_00787:
  {evex} vpmaxuw zmm7{k3}{z}, zmm18, zmm20
bw_00788:
  {evex} vpmaxuw zmm15{k3}{z}, zmm26, zmm12
bw_00789:
  {evex} vpmaxuw zmm16{k3}{z}, zmm27, zmm19
bw_00790:
  {evex} vpmaxuw zmm23{k3}{z}, zmm2, zmm4
bw_00791:
  {evex} vpmaxuw zmm31{k3}{z}, zmm10, zmm28
bw_00792:
  {evex} vpaddb xmm17{k1}, xmm18, xmm31
bw_00793:
  {evex} vpaddb xmm17{k7}, xmm18, xmm31
bw_00794:
  {evex} vpaddb xmm17{k1}{z}, xmm18, xmm31
bw_00795:
  {evex} vpaddb xmm17{k7}{z}, xmm18, xmm31
bw_00796:
  {evex} vpaddb xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
bw_00797:
  {evex} vpaddb xmm17{k7}, xmm18, xmmword ptr [r13+r12*4+64]
bw_00798:
  {evex} vpaddb xmm17{k1}{z}, xmm18, xmmword ptr [r13+r12*4+64]
bw_00799:
  {evex} vpaddb xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
bw_00800:
  {evex} vpaddb ymm17{k1}, ymm18, ymm31
bw_00801:
  {evex} vpaddb ymm17{k7}, ymm18, ymm31
bw_00802:
  {evex} vpaddb ymm17{k1}{z}, ymm18, ymm31
bw_00803:
  {evex} vpaddb ymm17{k7}{z}, ymm18, ymm31
bw_00804:
  {evex} vpaddb ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
bw_00805:
  {evex} vpaddb ymm17{k7}, ymm18, ymmword ptr [r13+r12*4+64]
bw_00806:
  {evex} vpaddb ymm17{k1}{z}, ymm18, ymmword ptr [r13+r12*4+64]
bw_00807:
  {evex} vpaddb ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
bw_00808:
  {evex} vpaddb zmm17{k1}, zmm18, zmm31
bw_00809:
  {evex} vpaddb zmm17{k7}, zmm18, zmm31
bw_00810:
  {evex} vpaddb zmm17{k1}{z}, zmm18, zmm31
bw_00811:
  {evex} vpaddb zmm17{k7}{z}, zmm18, zmm31
bw_00812:
  {evex} vpaddb zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
bw_00813:
  {evex} vpaddb zmm17{k7}, zmm18, zmmword ptr [r13+r12*4+64]
bw_00814:
  {evex} vpaddb zmm17{k1}{z}, zmm18, zmmword ptr [r13+r12*4+64]
bw_00815:
  {evex} vpaddb zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
bw_00816:
  {evex} vpaddw xmm17{k1}, xmm18, xmm31
bw_00817:
  {evex} vpaddw xmm17{k7}, xmm18, xmm31
bw_00818:
  {evex} vpaddw xmm17{k1}{z}, xmm18, xmm31
bw_00819:
  {evex} vpaddw xmm17{k7}{z}, xmm18, xmm31
bw_00820:
  {evex} vpaddw xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
bw_00821:
  {evex} vpaddw xmm17{k7}, xmm18, xmmword ptr [r13+r12*4+64]
bw_00822:
  {evex} vpaddw xmm17{k1}{z}, xmm18, xmmword ptr [r13+r12*4+64]
bw_00823:
  {evex} vpaddw xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
bw_00824:
  {evex} vpaddw ymm17{k1}, ymm18, ymm31
bw_00825:
  {evex} vpaddw ymm17{k7}, ymm18, ymm31
bw_00826:
  {evex} vpaddw ymm17{k1}{z}, ymm18, ymm31
bw_00827:
  {evex} vpaddw ymm17{k7}{z}, ymm18, ymm31
bw_00828:
  {evex} vpaddw ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
bw_00829:
  {evex} vpaddw ymm17{k7}, ymm18, ymmword ptr [r13+r12*4+64]
bw_00830:
  {evex} vpaddw ymm17{k1}{z}, ymm18, ymmword ptr [r13+r12*4+64]
bw_00831:
  {evex} vpaddw ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
bw_00832:
  {evex} vpaddw zmm17{k1}, zmm18, zmm31
bw_00833:
  {evex} vpaddw zmm17{k7}, zmm18, zmm31
bw_00834:
  {evex} vpaddw zmm17{k1}{z}, zmm18, zmm31
bw_00835:
  {evex} vpaddw zmm17{k7}{z}, zmm18, zmm31
bw_00836:
  {evex} vpaddw zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
bw_00837:
  {evex} vpaddw zmm17{k7}, zmm18, zmmword ptr [r13+r12*4+64]
bw_00838:
  {evex} vpaddw zmm17{k1}{z}, zmm18, zmmword ptr [r13+r12*4+64]
bw_00839:
  {evex} vpaddw zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
bw_00840:
  {evex} vpsubb xmm17{k1}, xmm18, xmm31
bw_00841:
  {evex} vpsubb xmm17{k7}, xmm18, xmm31
bw_00842:
  {evex} vpsubb xmm17{k1}{z}, xmm18, xmm31
bw_00843:
  {evex} vpsubb xmm17{k7}{z}, xmm18, xmm31
bw_00844:
  {evex} vpsubb xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
bw_00845:
  {evex} vpsubb xmm17{k7}, xmm18, xmmword ptr [r13+r12*4+64]
bw_00846:
  {evex} vpsubb xmm17{k1}{z}, xmm18, xmmword ptr [r13+r12*4+64]
bw_00847:
  {evex} vpsubb xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
bw_00848:
  {evex} vpsubb ymm17{k1}, ymm18, ymm31
bw_00849:
  {evex} vpsubb ymm17{k7}, ymm18, ymm31
bw_00850:
  {evex} vpsubb ymm17{k1}{z}, ymm18, ymm31
bw_00851:
  {evex} vpsubb ymm17{k7}{z}, ymm18, ymm31
bw_00852:
  {evex} vpsubb ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
bw_00853:
  {evex} vpsubb ymm17{k7}, ymm18, ymmword ptr [r13+r12*4+64]
bw_00854:
  {evex} vpsubb ymm17{k1}{z}, ymm18, ymmword ptr [r13+r12*4+64]
bw_00855:
  {evex} vpsubb ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
bw_00856:
  {evex} vpsubb zmm17{k1}, zmm18, zmm31
bw_00857:
  {evex} vpsubb zmm17{k7}, zmm18, zmm31
bw_00858:
  {evex} vpsubb zmm17{k1}{z}, zmm18, zmm31
bw_00859:
  {evex} vpsubb zmm17{k7}{z}, zmm18, zmm31
bw_00860:
  {evex} vpsubb zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
bw_00861:
  {evex} vpsubb zmm17{k7}, zmm18, zmmword ptr [r13+r12*4+64]
bw_00862:
  {evex} vpsubb zmm17{k1}{z}, zmm18, zmmword ptr [r13+r12*4+64]
bw_00863:
  {evex} vpsubb zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
bw_00864:
  {evex} vpsubw xmm17{k1}, xmm18, xmm31
bw_00865:
  {evex} vpsubw xmm17{k7}, xmm18, xmm31
bw_00866:
  {evex} vpsubw xmm17{k1}{z}, xmm18, xmm31
bw_00867:
  {evex} vpsubw xmm17{k7}{z}, xmm18, xmm31
bw_00868:
  {evex} vpsubw xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
bw_00869:
  {evex} vpsubw xmm17{k7}, xmm18, xmmword ptr [r13+r12*4+64]
bw_00870:
  {evex} vpsubw xmm17{k1}{z}, xmm18, xmmword ptr [r13+r12*4+64]
bw_00871:
  {evex} vpsubw xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
bw_00872:
  {evex} vpsubw ymm17{k1}, ymm18, ymm31
bw_00873:
  {evex} vpsubw ymm17{k7}, ymm18, ymm31
bw_00874:
  {evex} vpsubw ymm17{k1}{z}, ymm18, ymm31
bw_00875:
  {evex} vpsubw ymm17{k7}{z}, ymm18, ymm31
bw_00876:
  {evex} vpsubw ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
bw_00877:
  {evex} vpsubw ymm17{k7}, ymm18, ymmword ptr [r13+r12*4+64]
bw_00878:
  {evex} vpsubw ymm17{k1}{z}, ymm18, ymmword ptr [r13+r12*4+64]
bw_00879:
  {evex} vpsubw ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
bw_00880:
  {evex} vpsubw zmm17{k1}, zmm18, zmm31
bw_00881:
  {evex} vpsubw zmm17{k7}, zmm18, zmm31
bw_00882:
  {evex} vpsubw zmm17{k1}{z}, zmm18, zmm31
bw_00883:
  {evex} vpsubw zmm17{k7}{z}, zmm18, zmm31
bw_00884:
  {evex} vpsubw zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
bw_00885:
  {evex} vpsubw zmm17{k7}, zmm18, zmmword ptr [r13+r12*4+64]
bw_00886:
  {evex} vpsubw zmm17{k1}{z}, zmm18, zmmword ptr [r13+r12*4+64]
bw_00887:
  {evex} vpsubw zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
bw_00888:
  {evex} vpaddsb xmm17{k1}, xmm18, xmm31
bw_00889:
  {evex} vpaddsb xmm17{k7}, xmm18, xmm31
bw_00890:
  {evex} vpaddsb xmm17{k1}{z}, xmm18, xmm31
bw_00891:
  {evex} vpaddsb xmm17{k7}{z}, xmm18, xmm31
bw_00892:
  {evex} vpaddsb xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
bw_00893:
  {evex} vpaddsb xmm17{k7}, xmm18, xmmword ptr [r13+r12*4+64]
bw_00894:
  {evex} vpaddsb xmm17{k1}{z}, xmm18, xmmword ptr [r13+r12*4+64]
bw_00895:
  {evex} vpaddsb xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
bw_00896:
  {evex} vpaddsb ymm17{k1}, ymm18, ymm31
bw_00897:
  {evex} vpaddsb ymm17{k7}, ymm18, ymm31
bw_00898:
  {evex} vpaddsb ymm17{k1}{z}, ymm18, ymm31
bw_00899:
  {evex} vpaddsb ymm17{k7}{z}, ymm18, ymm31
bw_00900:
  {evex} vpaddsb ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
bw_00901:
  {evex} vpaddsb ymm17{k7}, ymm18, ymmword ptr [r13+r12*4+64]
bw_00902:
  {evex} vpaddsb ymm17{k1}{z}, ymm18, ymmword ptr [r13+r12*4+64]
bw_00903:
  {evex} vpaddsb ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
bw_00904:
  {evex} vpaddsb zmm17{k1}, zmm18, zmm31
bw_00905:
  {evex} vpaddsb zmm17{k7}, zmm18, zmm31
bw_00906:
  {evex} vpaddsb zmm17{k1}{z}, zmm18, zmm31
bw_00907:
  {evex} vpaddsb zmm17{k7}{z}, zmm18, zmm31
bw_00908:
  {evex} vpaddsb zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
bw_00909:
  {evex} vpaddsb zmm17{k7}, zmm18, zmmword ptr [r13+r12*4+64]
bw_00910:
  {evex} vpaddsb zmm17{k1}{z}, zmm18, zmmword ptr [r13+r12*4+64]
bw_00911:
  {evex} vpaddsb zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
bw_00912:
  {evex} vpaddsw xmm17{k1}, xmm18, xmm31
bw_00913:
  {evex} vpaddsw xmm17{k7}, xmm18, xmm31
bw_00914:
  {evex} vpaddsw xmm17{k1}{z}, xmm18, xmm31
bw_00915:
  {evex} vpaddsw xmm17{k7}{z}, xmm18, xmm31
bw_00916:
  {evex} vpaddsw xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
bw_00917:
  {evex} vpaddsw xmm17{k7}, xmm18, xmmword ptr [r13+r12*4+64]
bw_00918:
  {evex} vpaddsw xmm17{k1}{z}, xmm18, xmmword ptr [r13+r12*4+64]
bw_00919:
  {evex} vpaddsw xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
bw_00920:
  {evex} vpaddsw ymm17{k1}, ymm18, ymm31
bw_00921:
  {evex} vpaddsw ymm17{k7}, ymm18, ymm31
bw_00922:
  {evex} vpaddsw ymm17{k1}{z}, ymm18, ymm31
bw_00923:
  {evex} vpaddsw ymm17{k7}{z}, ymm18, ymm31
bw_00924:
  {evex} vpaddsw ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
bw_00925:
  {evex} vpaddsw ymm17{k7}, ymm18, ymmword ptr [r13+r12*4+64]
bw_00926:
  {evex} vpaddsw ymm17{k1}{z}, ymm18, ymmword ptr [r13+r12*4+64]
bw_00927:
  {evex} vpaddsw ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
bw_00928:
  {evex} vpaddsw zmm17{k1}, zmm18, zmm31
bw_00929:
  {evex} vpaddsw zmm17{k7}, zmm18, zmm31
bw_00930:
  {evex} vpaddsw zmm17{k1}{z}, zmm18, zmm31
bw_00931:
  {evex} vpaddsw zmm17{k7}{z}, zmm18, zmm31
bw_00932:
  {evex} vpaddsw zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
bw_00933:
  {evex} vpaddsw zmm17{k7}, zmm18, zmmword ptr [r13+r12*4+64]
bw_00934:
  {evex} vpaddsw zmm17{k1}{z}, zmm18, zmmword ptr [r13+r12*4+64]
bw_00935:
  {evex} vpaddsw zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
bw_00936:
  {evex} vpaddusb xmm17{k1}, xmm18, xmm31
bw_00937:
  {evex} vpaddusb xmm17{k7}, xmm18, xmm31
bw_00938:
  {evex} vpaddusb xmm17{k1}{z}, xmm18, xmm31
bw_00939:
  {evex} vpaddusb xmm17{k7}{z}, xmm18, xmm31
bw_00940:
  {evex} vpaddusb xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
bw_00941:
  {evex} vpaddusb xmm17{k7}, xmm18, xmmword ptr [r13+r12*4+64]
bw_00942:
  {evex} vpaddusb xmm17{k1}{z}, xmm18, xmmword ptr [r13+r12*4+64]
bw_00943:
  {evex} vpaddusb xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
bw_00944:
  {evex} vpaddusb ymm17{k1}, ymm18, ymm31
bw_00945:
  {evex} vpaddusb ymm17{k7}, ymm18, ymm31
bw_00946:
  {evex} vpaddusb ymm17{k1}{z}, ymm18, ymm31
bw_00947:
  {evex} vpaddusb ymm17{k7}{z}, ymm18, ymm31
bw_00948:
  {evex} vpaddusb ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
bw_00949:
  {evex} vpaddusb ymm17{k7}, ymm18, ymmword ptr [r13+r12*4+64]
bw_00950:
  {evex} vpaddusb ymm17{k1}{z}, ymm18, ymmword ptr [r13+r12*4+64]
bw_00951:
  {evex} vpaddusb ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
bw_00952:
  {evex} vpaddusb zmm17{k1}, zmm18, zmm31
bw_00953:
  {evex} vpaddusb zmm17{k7}, zmm18, zmm31
bw_00954:
  {evex} vpaddusb zmm17{k1}{z}, zmm18, zmm31
bw_00955:
  {evex} vpaddusb zmm17{k7}{z}, zmm18, zmm31
bw_00956:
  {evex} vpaddusb zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
bw_00957:
  {evex} vpaddusb zmm17{k7}, zmm18, zmmword ptr [r13+r12*4+64]
bw_00958:
  {evex} vpaddusb zmm17{k1}{z}, zmm18, zmmword ptr [r13+r12*4+64]
bw_00959:
  {evex} vpaddusb zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
bw_00960:
  {evex} vpaddusw xmm17{k1}, xmm18, xmm31
bw_00961:
  {evex} vpaddusw xmm17{k7}, xmm18, xmm31
bw_00962:
  {evex} vpaddusw xmm17{k1}{z}, xmm18, xmm31
bw_00963:
  {evex} vpaddusw xmm17{k7}{z}, xmm18, xmm31
bw_00964:
  {evex} vpaddusw xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
bw_00965:
  {evex} vpaddusw xmm17{k7}, xmm18, xmmword ptr [r13+r12*4+64]
bw_00966:
  {evex} vpaddusw xmm17{k1}{z}, xmm18, xmmword ptr [r13+r12*4+64]
bw_00967:
  {evex} vpaddusw xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
bw_00968:
  {evex} vpaddusw ymm17{k1}, ymm18, ymm31
bw_00969:
  {evex} vpaddusw ymm17{k7}, ymm18, ymm31
bw_00970:
  {evex} vpaddusw ymm17{k1}{z}, ymm18, ymm31
bw_00971:
  {evex} vpaddusw ymm17{k7}{z}, ymm18, ymm31
bw_00972:
  {evex} vpaddusw ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
bw_00973:
  {evex} vpaddusw ymm17{k7}, ymm18, ymmword ptr [r13+r12*4+64]
bw_00974:
  {evex} vpaddusw ymm17{k1}{z}, ymm18, ymmword ptr [r13+r12*4+64]
bw_00975:
  {evex} vpaddusw ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
bw_00976:
  {evex} vpaddusw zmm17{k1}, zmm18, zmm31
bw_00977:
  {evex} vpaddusw zmm17{k7}, zmm18, zmm31
bw_00978:
  {evex} vpaddusw zmm17{k1}{z}, zmm18, zmm31
bw_00979:
  {evex} vpaddusw zmm17{k7}{z}, zmm18, zmm31
bw_00980:
  {evex} vpaddusw zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
bw_00981:
  {evex} vpaddusw zmm17{k7}, zmm18, zmmword ptr [r13+r12*4+64]
bw_00982:
  {evex} vpaddusw zmm17{k1}{z}, zmm18, zmmword ptr [r13+r12*4+64]
bw_00983:
  {evex} vpaddusw zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
bw_00984:
  {evex} vpsubsb xmm17{k1}, xmm18, xmm31
bw_00985:
  {evex} vpsubsb xmm17{k7}, xmm18, xmm31
bw_00986:
  {evex} vpsubsb xmm17{k1}{z}, xmm18, xmm31
bw_00987:
  {evex} vpsubsb xmm17{k7}{z}, xmm18, xmm31
bw_00988:
  {evex} vpsubsb xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
bw_00989:
  {evex} vpsubsb xmm17{k7}, xmm18, xmmword ptr [r13+r12*4+64]
bw_00990:
  {evex} vpsubsb xmm17{k1}{z}, xmm18, xmmword ptr [r13+r12*4+64]
bw_00991:
  {evex} vpsubsb xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
bw_00992:
  {evex} vpsubsb ymm17{k1}, ymm18, ymm31
bw_00993:
  {evex} vpsubsb ymm17{k7}, ymm18, ymm31
bw_00994:
  {evex} vpsubsb ymm17{k1}{z}, ymm18, ymm31
bw_00995:
  {evex} vpsubsb ymm17{k7}{z}, ymm18, ymm31
bw_00996:
  {evex} vpsubsb ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
bw_00997:
  {evex} vpsubsb ymm17{k7}, ymm18, ymmword ptr [r13+r12*4+64]
bw_00998:
  {evex} vpsubsb ymm17{k1}{z}, ymm18, ymmword ptr [r13+r12*4+64]
bw_00999:
  {evex} vpsubsb ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
bw_01000:
  {evex} vpsubsb zmm17{k1}, zmm18, zmm31
bw_01001:
  {evex} vpsubsb zmm17{k7}, zmm18, zmm31
bw_01002:
  {evex} vpsubsb zmm17{k1}{z}, zmm18, zmm31
bw_01003:
  {evex} vpsubsb zmm17{k7}{z}, zmm18, zmm31
bw_01004:
  {evex} vpsubsb zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
bw_01005:
  {evex} vpsubsb zmm17{k7}, zmm18, zmmword ptr [r13+r12*4+64]
bw_01006:
  {evex} vpsubsb zmm17{k1}{z}, zmm18, zmmword ptr [r13+r12*4+64]
bw_01007:
  {evex} vpsubsb zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
bw_01008:
  {evex} vpsubsw xmm17{k1}, xmm18, xmm31
bw_01009:
  {evex} vpsubsw xmm17{k7}, xmm18, xmm31
bw_01010:
  {evex} vpsubsw xmm17{k1}{z}, xmm18, xmm31
bw_01011:
  {evex} vpsubsw xmm17{k7}{z}, xmm18, xmm31
bw_01012:
  {evex} vpsubsw xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
bw_01013:
  {evex} vpsubsw xmm17{k7}, xmm18, xmmword ptr [r13+r12*4+64]
bw_01014:
  {evex} vpsubsw xmm17{k1}{z}, xmm18, xmmword ptr [r13+r12*4+64]
bw_01015:
  {evex} vpsubsw xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
bw_01016:
  {evex} vpsubsw ymm17{k1}, ymm18, ymm31
bw_01017:
  {evex} vpsubsw ymm17{k7}, ymm18, ymm31
bw_01018:
  {evex} vpsubsw ymm17{k1}{z}, ymm18, ymm31
bw_01019:
  {evex} vpsubsw ymm17{k7}{z}, ymm18, ymm31
bw_01020:
  {evex} vpsubsw ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
bw_01021:
  {evex} vpsubsw ymm17{k7}, ymm18, ymmword ptr [r13+r12*4+64]
bw_01022:
  {evex} vpsubsw ymm17{k1}{z}, ymm18, ymmword ptr [r13+r12*4+64]
bw_01023:
  {evex} vpsubsw ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
bw_01024:
  {evex} vpsubsw zmm17{k1}, zmm18, zmm31
bw_01025:
  {evex} vpsubsw zmm17{k7}, zmm18, zmm31
bw_01026:
  {evex} vpsubsw zmm17{k1}{z}, zmm18, zmm31
bw_01027:
  {evex} vpsubsw zmm17{k7}{z}, zmm18, zmm31
bw_01028:
  {evex} vpsubsw zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
bw_01029:
  {evex} vpsubsw zmm17{k7}, zmm18, zmmword ptr [r13+r12*4+64]
bw_01030:
  {evex} vpsubsw zmm17{k1}{z}, zmm18, zmmword ptr [r13+r12*4+64]
bw_01031:
  {evex} vpsubsw zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
bw_01032:
  {evex} vpsubusb xmm17{k1}, xmm18, xmm31
bw_01033:
  {evex} vpsubusb xmm17{k7}, xmm18, xmm31
bw_01034:
  {evex} vpsubusb xmm17{k1}{z}, xmm18, xmm31
bw_01035:
  {evex} vpsubusb xmm17{k7}{z}, xmm18, xmm31
bw_01036:
  {evex} vpsubusb xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
bw_01037:
  {evex} vpsubusb xmm17{k7}, xmm18, xmmword ptr [r13+r12*4+64]
bw_01038:
  {evex} vpsubusb xmm17{k1}{z}, xmm18, xmmword ptr [r13+r12*4+64]
bw_01039:
  {evex} vpsubusb xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
bw_01040:
  {evex} vpsubusb ymm17{k1}, ymm18, ymm31
bw_01041:
  {evex} vpsubusb ymm17{k7}, ymm18, ymm31
bw_01042:
  {evex} vpsubusb ymm17{k1}{z}, ymm18, ymm31
bw_01043:
  {evex} vpsubusb ymm17{k7}{z}, ymm18, ymm31
bw_01044:
  {evex} vpsubusb ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
bw_01045:
  {evex} vpsubusb ymm17{k7}, ymm18, ymmword ptr [r13+r12*4+64]
bw_01046:
  {evex} vpsubusb ymm17{k1}{z}, ymm18, ymmword ptr [r13+r12*4+64]
bw_01047:
  {evex} vpsubusb ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
bw_01048:
  {evex} vpsubusb zmm17{k1}, zmm18, zmm31
bw_01049:
  {evex} vpsubusb zmm17{k7}, zmm18, zmm31
bw_01050:
  {evex} vpsubusb zmm17{k1}{z}, zmm18, zmm31
bw_01051:
  {evex} vpsubusb zmm17{k7}{z}, zmm18, zmm31
bw_01052:
  {evex} vpsubusb zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
bw_01053:
  {evex} vpsubusb zmm17{k7}, zmm18, zmmword ptr [r13+r12*4+64]
bw_01054:
  {evex} vpsubusb zmm17{k1}{z}, zmm18, zmmword ptr [r13+r12*4+64]
bw_01055:
  {evex} vpsubusb zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
bw_01056:
  {evex} vpsubusw xmm17{k1}, xmm18, xmm31
bw_01057:
  {evex} vpsubusw xmm17{k7}, xmm18, xmm31
bw_01058:
  {evex} vpsubusw xmm17{k1}{z}, xmm18, xmm31
bw_01059:
  {evex} vpsubusw xmm17{k7}{z}, xmm18, xmm31
bw_01060:
  {evex} vpsubusw xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
bw_01061:
  {evex} vpsubusw xmm17{k7}, xmm18, xmmword ptr [r13+r12*4+64]
bw_01062:
  {evex} vpsubusw xmm17{k1}{z}, xmm18, xmmword ptr [r13+r12*4+64]
bw_01063:
  {evex} vpsubusw xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
bw_01064:
  {evex} vpsubusw ymm17{k1}, ymm18, ymm31
bw_01065:
  {evex} vpsubusw ymm17{k7}, ymm18, ymm31
bw_01066:
  {evex} vpsubusw ymm17{k1}{z}, ymm18, ymm31
bw_01067:
  {evex} vpsubusw ymm17{k7}{z}, ymm18, ymm31
bw_01068:
  {evex} vpsubusw ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
bw_01069:
  {evex} vpsubusw ymm17{k7}, ymm18, ymmword ptr [r13+r12*4+64]
bw_01070:
  {evex} vpsubusw ymm17{k1}{z}, ymm18, ymmword ptr [r13+r12*4+64]
bw_01071:
  {evex} vpsubusw ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
bw_01072:
  {evex} vpsubusw zmm17{k1}, zmm18, zmm31
bw_01073:
  {evex} vpsubusw zmm17{k7}, zmm18, zmm31
bw_01074:
  {evex} vpsubusw zmm17{k1}{z}, zmm18, zmm31
bw_01075:
  {evex} vpsubusw zmm17{k7}{z}, zmm18, zmm31
bw_01076:
  {evex} vpsubusw zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
bw_01077:
  {evex} vpsubusw zmm17{k7}, zmm18, zmmword ptr [r13+r12*4+64]
bw_01078:
  {evex} vpsubusw zmm17{k1}{z}, zmm18, zmmword ptr [r13+r12*4+64]
bw_01079:
  {evex} vpsubusw zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
bw_01080:
  {evex} vpavgb xmm17{k1}, xmm18, xmm31
bw_01081:
  {evex} vpavgb xmm17{k7}, xmm18, xmm31
bw_01082:
  {evex} vpavgb xmm17{k1}{z}, xmm18, xmm31
bw_01083:
  {evex} vpavgb xmm17{k7}{z}, xmm18, xmm31
bw_01084:
  {evex} vpavgb xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
bw_01085:
  {evex} vpavgb xmm17{k7}, xmm18, xmmword ptr [r13+r12*4+64]
bw_01086:
  {evex} vpavgb xmm17{k1}{z}, xmm18, xmmword ptr [r13+r12*4+64]
bw_01087:
  {evex} vpavgb xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
bw_01088:
  {evex} vpavgb ymm17{k1}, ymm18, ymm31
bw_01089:
  {evex} vpavgb ymm17{k7}, ymm18, ymm31
bw_01090:
  {evex} vpavgb ymm17{k1}{z}, ymm18, ymm31
bw_01091:
  {evex} vpavgb ymm17{k7}{z}, ymm18, ymm31
bw_01092:
  {evex} vpavgb ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
bw_01093:
  {evex} vpavgb ymm17{k7}, ymm18, ymmword ptr [r13+r12*4+64]
bw_01094:
  {evex} vpavgb ymm17{k1}{z}, ymm18, ymmword ptr [r13+r12*4+64]
bw_01095:
  {evex} vpavgb ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
bw_01096:
  {evex} vpavgb zmm17{k1}, zmm18, zmm31
bw_01097:
  {evex} vpavgb zmm17{k7}, zmm18, zmm31
bw_01098:
  {evex} vpavgb zmm17{k1}{z}, zmm18, zmm31
bw_01099:
  {evex} vpavgb zmm17{k7}{z}, zmm18, zmm31
bw_01100:
  {evex} vpavgb zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
bw_01101:
  {evex} vpavgb zmm17{k7}, zmm18, zmmword ptr [r13+r12*4+64]
bw_01102:
  {evex} vpavgb zmm17{k1}{z}, zmm18, zmmword ptr [r13+r12*4+64]
bw_01103:
  {evex} vpavgb zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
bw_01104:
  {evex} vpavgw xmm17{k1}, xmm18, xmm31
bw_01105:
  {evex} vpavgw xmm17{k7}, xmm18, xmm31
bw_01106:
  {evex} vpavgw xmm17{k1}{z}, xmm18, xmm31
bw_01107:
  {evex} vpavgw xmm17{k7}{z}, xmm18, xmm31
bw_01108:
  {evex} vpavgw xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
bw_01109:
  {evex} vpavgw xmm17{k7}, xmm18, xmmword ptr [r13+r12*4+64]
bw_01110:
  {evex} vpavgw xmm17{k1}{z}, xmm18, xmmword ptr [r13+r12*4+64]
bw_01111:
  {evex} vpavgw xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
bw_01112:
  {evex} vpavgw ymm17{k1}, ymm18, ymm31
bw_01113:
  {evex} vpavgw ymm17{k7}, ymm18, ymm31
bw_01114:
  {evex} vpavgw ymm17{k1}{z}, ymm18, ymm31
bw_01115:
  {evex} vpavgw ymm17{k7}{z}, ymm18, ymm31
bw_01116:
  {evex} vpavgw ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
bw_01117:
  {evex} vpavgw ymm17{k7}, ymm18, ymmword ptr [r13+r12*4+64]
bw_01118:
  {evex} vpavgw ymm17{k1}{z}, ymm18, ymmword ptr [r13+r12*4+64]
bw_01119:
  {evex} vpavgw ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
bw_01120:
  {evex} vpavgw zmm17{k1}, zmm18, zmm31
bw_01121:
  {evex} vpavgw zmm17{k7}, zmm18, zmm31
bw_01122:
  {evex} vpavgw zmm17{k1}{z}, zmm18, zmm31
bw_01123:
  {evex} vpavgw zmm17{k7}{z}, zmm18, zmm31
bw_01124:
  {evex} vpavgw zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
bw_01125:
  {evex} vpavgw zmm17{k7}, zmm18, zmmword ptr [r13+r12*4+64]
bw_01126:
  {evex} vpavgw zmm17{k1}{z}, zmm18, zmmword ptr [r13+r12*4+64]
bw_01127:
  {evex} vpavgw zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
bw_01128:
  {evex} vpminsb xmm17{k1}, xmm18, xmm31
bw_01129:
  {evex} vpminsb xmm17{k7}, xmm18, xmm31
bw_01130:
  {evex} vpminsb xmm17{k1}{z}, xmm18, xmm31
bw_01131:
  {evex} vpminsb xmm17{k7}{z}, xmm18, xmm31
bw_01132:
  {evex} vpminsb xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
bw_01133:
  {evex} vpminsb xmm17{k7}, xmm18, xmmword ptr [r13+r12*4+64]
bw_01134:
  {evex} vpminsb xmm17{k1}{z}, xmm18, xmmword ptr [r13+r12*4+64]
bw_01135:
  {evex} vpminsb xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
bw_01136:
  {evex} vpminsb ymm17{k1}, ymm18, ymm31
bw_01137:
  {evex} vpminsb ymm17{k7}, ymm18, ymm31
bw_01138:
  {evex} vpminsb ymm17{k1}{z}, ymm18, ymm31
bw_01139:
  {evex} vpminsb ymm17{k7}{z}, ymm18, ymm31
bw_01140:
  {evex} vpminsb ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
bw_01141:
  {evex} vpminsb ymm17{k7}, ymm18, ymmword ptr [r13+r12*4+64]
bw_01142:
  {evex} vpminsb ymm17{k1}{z}, ymm18, ymmword ptr [r13+r12*4+64]
bw_01143:
  {evex} vpminsb ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
bw_01144:
  {evex} vpminsb zmm17{k1}, zmm18, zmm31
bw_01145:
  {evex} vpminsb zmm17{k7}, zmm18, zmm31
bw_01146:
  {evex} vpminsb zmm17{k1}{z}, zmm18, zmm31
bw_01147:
  {evex} vpminsb zmm17{k7}{z}, zmm18, zmm31
bw_01148:
  {evex} vpminsb zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
bw_01149:
  {evex} vpminsb zmm17{k7}, zmm18, zmmword ptr [r13+r12*4+64]
bw_01150:
  {evex} vpminsb zmm17{k1}{z}, zmm18, zmmword ptr [r13+r12*4+64]
bw_01151:
  {evex} vpminsb zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
bw_01152:
  {evex} vpminsw xmm17{k1}, xmm18, xmm31
bw_01153:
  {evex} vpminsw xmm17{k7}, xmm18, xmm31
bw_01154:
  {evex} vpminsw xmm17{k1}{z}, xmm18, xmm31
bw_01155:
  {evex} vpminsw xmm17{k7}{z}, xmm18, xmm31
bw_01156:
  {evex} vpminsw xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
bw_01157:
  {evex} vpminsw xmm17{k7}, xmm18, xmmword ptr [r13+r12*4+64]
bw_01158:
  {evex} vpminsw xmm17{k1}{z}, xmm18, xmmword ptr [r13+r12*4+64]
bw_01159:
  {evex} vpminsw xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
bw_01160:
  {evex} vpminsw ymm17{k1}, ymm18, ymm31
bw_01161:
  {evex} vpminsw ymm17{k7}, ymm18, ymm31
bw_01162:
  {evex} vpminsw ymm17{k1}{z}, ymm18, ymm31
bw_01163:
  {evex} vpminsw ymm17{k7}{z}, ymm18, ymm31
bw_01164:
  {evex} vpminsw ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
bw_01165:
  {evex} vpminsw ymm17{k7}, ymm18, ymmword ptr [r13+r12*4+64]
bw_01166:
  {evex} vpminsw ymm17{k1}{z}, ymm18, ymmword ptr [r13+r12*4+64]
bw_01167:
  {evex} vpminsw ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
bw_01168:
  {evex} vpminsw zmm17{k1}, zmm18, zmm31
bw_01169:
  {evex} vpminsw zmm17{k7}, zmm18, zmm31
bw_01170:
  {evex} vpminsw zmm17{k1}{z}, zmm18, zmm31
bw_01171:
  {evex} vpminsw zmm17{k7}{z}, zmm18, zmm31
bw_01172:
  {evex} vpminsw zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
bw_01173:
  {evex} vpminsw zmm17{k7}, zmm18, zmmword ptr [r13+r12*4+64]
bw_01174:
  {evex} vpminsw zmm17{k1}{z}, zmm18, zmmword ptr [r13+r12*4+64]
bw_01175:
  {evex} vpminsw zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
bw_01176:
  {evex} vpminub xmm17{k1}, xmm18, xmm31
bw_01177:
  {evex} vpminub xmm17{k7}, xmm18, xmm31
bw_01178:
  {evex} vpminub xmm17{k1}{z}, xmm18, xmm31
bw_01179:
  {evex} vpminub xmm17{k7}{z}, xmm18, xmm31
bw_01180:
  {evex} vpminub xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
bw_01181:
  {evex} vpminub xmm17{k7}, xmm18, xmmword ptr [r13+r12*4+64]
bw_01182:
  {evex} vpminub xmm17{k1}{z}, xmm18, xmmword ptr [r13+r12*4+64]
bw_01183:
  {evex} vpminub xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
bw_01184:
  {evex} vpminub ymm17{k1}, ymm18, ymm31
bw_01185:
  {evex} vpminub ymm17{k7}, ymm18, ymm31
bw_01186:
  {evex} vpminub ymm17{k1}{z}, ymm18, ymm31
bw_01187:
  {evex} vpminub ymm17{k7}{z}, ymm18, ymm31
bw_01188:
  {evex} vpminub ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
bw_01189:
  {evex} vpminub ymm17{k7}, ymm18, ymmword ptr [r13+r12*4+64]
bw_01190:
  {evex} vpminub ymm17{k1}{z}, ymm18, ymmword ptr [r13+r12*4+64]
bw_01191:
  {evex} vpminub ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
bw_01192:
  {evex} vpminub zmm17{k1}, zmm18, zmm31
bw_01193:
  {evex} vpminub zmm17{k7}, zmm18, zmm31
bw_01194:
  {evex} vpminub zmm17{k1}{z}, zmm18, zmm31
bw_01195:
  {evex} vpminub zmm17{k7}{z}, zmm18, zmm31
bw_01196:
  {evex} vpminub zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
bw_01197:
  {evex} vpminub zmm17{k7}, zmm18, zmmword ptr [r13+r12*4+64]
bw_01198:
  {evex} vpminub zmm17{k1}{z}, zmm18, zmmword ptr [r13+r12*4+64]
bw_01199:
  {evex} vpminub zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
bw_01200:
  {evex} vpminuw xmm17{k1}, xmm18, xmm31
bw_01201:
  {evex} vpminuw xmm17{k7}, xmm18, xmm31
bw_01202:
  {evex} vpminuw xmm17{k1}{z}, xmm18, xmm31
bw_01203:
  {evex} vpminuw xmm17{k7}{z}, xmm18, xmm31
bw_01204:
  {evex} vpminuw xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
bw_01205:
  {evex} vpminuw xmm17{k7}, xmm18, xmmword ptr [r13+r12*4+64]
bw_01206:
  {evex} vpminuw xmm17{k1}{z}, xmm18, xmmword ptr [r13+r12*4+64]
bw_01207:
  {evex} vpminuw xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
bw_01208:
  {evex} vpminuw ymm17{k1}, ymm18, ymm31
bw_01209:
  {evex} vpminuw ymm17{k7}, ymm18, ymm31
bw_01210:
  {evex} vpminuw ymm17{k1}{z}, ymm18, ymm31
bw_01211:
  {evex} vpminuw ymm17{k7}{z}, ymm18, ymm31
bw_01212:
  {evex} vpminuw ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
bw_01213:
  {evex} vpminuw ymm17{k7}, ymm18, ymmword ptr [r13+r12*4+64]
bw_01214:
  {evex} vpminuw ymm17{k1}{z}, ymm18, ymmword ptr [r13+r12*4+64]
bw_01215:
  {evex} vpminuw ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
bw_01216:
  {evex} vpminuw zmm17{k1}, zmm18, zmm31
bw_01217:
  {evex} vpminuw zmm17{k7}, zmm18, zmm31
bw_01218:
  {evex} vpminuw zmm17{k1}{z}, zmm18, zmm31
bw_01219:
  {evex} vpminuw zmm17{k7}{z}, zmm18, zmm31
bw_01220:
  {evex} vpminuw zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
bw_01221:
  {evex} vpminuw zmm17{k7}, zmm18, zmmword ptr [r13+r12*4+64]
bw_01222:
  {evex} vpminuw zmm17{k1}{z}, zmm18, zmmword ptr [r13+r12*4+64]
bw_01223:
  {evex} vpminuw zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
bw_01224:
  {evex} vpmaxsb xmm17{k1}, xmm18, xmm31
bw_01225:
  {evex} vpmaxsb xmm17{k7}, xmm18, xmm31
bw_01226:
  {evex} vpmaxsb xmm17{k1}{z}, xmm18, xmm31
bw_01227:
  {evex} vpmaxsb xmm17{k7}{z}, xmm18, xmm31
bw_01228:
  {evex} vpmaxsb xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
bw_01229:
  {evex} vpmaxsb xmm17{k7}, xmm18, xmmword ptr [r13+r12*4+64]
bw_01230:
  {evex} vpmaxsb xmm17{k1}{z}, xmm18, xmmword ptr [r13+r12*4+64]
bw_01231:
  {evex} vpmaxsb xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
bw_01232:
  {evex} vpmaxsb ymm17{k1}, ymm18, ymm31
bw_01233:
  {evex} vpmaxsb ymm17{k7}, ymm18, ymm31
bw_01234:
  {evex} vpmaxsb ymm17{k1}{z}, ymm18, ymm31
bw_01235:
  {evex} vpmaxsb ymm17{k7}{z}, ymm18, ymm31
bw_01236:
  {evex} vpmaxsb ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
bw_01237:
  {evex} vpmaxsb ymm17{k7}, ymm18, ymmword ptr [r13+r12*4+64]
bw_01238:
  {evex} vpmaxsb ymm17{k1}{z}, ymm18, ymmword ptr [r13+r12*4+64]
bw_01239:
  {evex} vpmaxsb ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
bw_01240:
  {evex} vpmaxsb zmm17{k1}, zmm18, zmm31
bw_01241:
  {evex} vpmaxsb zmm17{k7}, zmm18, zmm31
bw_01242:
  {evex} vpmaxsb zmm17{k1}{z}, zmm18, zmm31
bw_01243:
  {evex} vpmaxsb zmm17{k7}{z}, zmm18, zmm31
bw_01244:
  {evex} vpmaxsb zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
bw_01245:
  {evex} vpmaxsb zmm17{k7}, zmm18, zmmword ptr [r13+r12*4+64]
bw_01246:
  {evex} vpmaxsb zmm17{k1}{z}, zmm18, zmmword ptr [r13+r12*4+64]
bw_01247:
  {evex} vpmaxsb zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
bw_01248:
  {evex} vpmaxsw xmm17{k1}, xmm18, xmm31
bw_01249:
  {evex} vpmaxsw xmm17{k7}, xmm18, xmm31
bw_01250:
  {evex} vpmaxsw xmm17{k1}{z}, xmm18, xmm31
bw_01251:
  {evex} vpmaxsw xmm17{k7}{z}, xmm18, xmm31
bw_01252:
  {evex} vpmaxsw xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
bw_01253:
  {evex} vpmaxsw xmm17{k7}, xmm18, xmmword ptr [r13+r12*4+64]
bw_01254:
  {evex} vpmaxsw xmm17{k1}{z}, xmm18, xmmword ptr [r13+r12*4+64]
bw_01255:
  {evex} vpmaxsw xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
bw_01256:
  {evex} vpmaxsw ymm17{k1}, ymm18, ymm31
bw_01257:
  {evex} vpmaxsw ymm17{k7}, ymm18, ymm31
bw_01258:
  {evex} vpmaxsw ymm17{k1}{z}, ymm18, ymm31
bw_01259:
  {evex} vpmaxsw ymm17{k7}{z}, ymm18, ymm31
bw_01260:
  {evex} vpmaxsw ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
bw_01261:
  {evex} vpmaxsw ymm17{k7}, ymm18, ymmword ptr [r13+r12*4+64]
bw_01262:
  {evex} vpmaxsw ymm17{k1}{z}, ymm18, ymmword ptr [r13+r12*4+64]
bw_01263:
  {evex} vpmaxsw ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
bw_01264:
  {evex} vpmaxsw zmm17{k1}, zmm18, zmm31
bw_01265:
  {evex} vpmaxsw zmm17{k7}, zmm18, zmm31
bw_01266:
  {evex} vpmaxsw zmm17{k1}{z}, zmm18, zmm31
bw_01267:
  {evex} vpmaxsw zmm17{k7}{z}, zmm18, zmm31
bw_01268:
  {evex} vpmaxsw zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
bw_01269:
  {evex} vpmaxsw zmm17{k7}, zmm18, zmmword ptr [r13+r12*4+64]
bw_01270:
  {evex} vpmaxsw zmm17{k1}{z}, zmm18, zmmword ptr [r13+r12*4+64]
bw_01271:
  {evex} vpmaxsw zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
bw_01272:
  {evex} vpmaxub xmm17{k1}, xmm18, xmm31
bw_01273:
  {evex} vpmaxub xmm17{k7}, xmm18, xmm31
bw_01274:
  {evex} vpmaxub xmm17{k1}{z}, xmm18, xmm31
bw_01275:
  {evex} vpmaxub xmm17{k7}{z}, xmm18, xmm31
bw_01276:
  {evex} vpmaxub xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
bw_01277:
  {evex} vpmaxub xmm17{k7}, xmm18, xmmword ptr [r13+r12*4+64]
bw_01278:
  {evex} vpmaxub xmm17{k1}{z}, xmm18, xmmword ptr [r13+r12*4+64]
bw_01279:
  {evex} vpmaxub xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
bw_01280:
  {evex} vpmaxub ymm17{k1}, ymm18, ymm31
bw_01281:
  {evex} vpmaxub ymm17{k7}, ymm18, ymm31
bw_01282:
  {evex} vpmaxub ymm17{k1}{z}, ymm18, ymm31
bw_01283:
  {evex} vpmaxub ymm17{k7}{z}, ymm18, ymm31
bw_01284:
  {evex} vpmaxub ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
bw_01285:
  {evex} vpmaxub ymm17{k7}, ymm18, ymmword ptr [r13+r12*4+64]
bw_01286:
  {evex} vpmaxub ymm17{k1}{z}, ymm18, ymmword ptr [r13+r12*4+64]
bw_01287:
  {evex} vpmaxub ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
bw_01288:
  {evex} vpmaxub zmm17{k1}, zmm18, zmm31
bw_01289:
  {evex} vpmaxub zmm17{k7}, zmm18, zmm31
bw_01290:
  {evex} vpmaxub zmm17{k1}{z}, zmm18, zmm31
bw_01291:
  {evex} vpmaxub zmm17{k7}{z}, zmm18, zmm31
bw_01292:
  {evex} vpmaxub zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
bw_01293:
  {evex} vpmaxub zmm17{k7}, zmm18, zmmword ptr [r13+r12*4+64]
bw_01294:
  {evex} vpmaxub zmm17{k1}{z}, zmm18, zmmword ptr [r13+r12*4+64]
bw_01295:
  {evex} vpmaxub zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
bw_01296:
  {evex} vpmaxuw xmm17{k1}, xmm18, xmm31
bw_01297:
  {evex} vpmaxuw xmm17{k7}, xmm18, xmm31
bw_01298:
  {evex} vpmaxuw xmm17{k1}{z}, xmm18, xmm31
bw_01299:
  {evex} vpmaxuw xmm17{k7}{z}, xmm18, xmm31
bw_01300:
  {evex} vpmaxuw xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
bw_01301:
  {evex} vpmaxuw xmm17{k7}, xmm18, xmmword ptr [r13+r12*4+64]
bw_01302:
  {evex} vpmaxuw xmm17{k1}{z}, xmm18, xmmword ptr [r13+r12*4+64]
bw_01303:
  {evex} vpmaxuw xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
bw_01304:
  {evex} vpmaxuw ymm17{k1}, ymm18, ymm31
bw_01305:
  {evex} vpmaxuw ymm17{k7}, ymm18, ymm31
bw_01306:
  {evex} vpmaxuw ymm17{k1}{z}, ymm18, ymm31
bw_01307:
  {evex} vpmaxuw ymm17{k7}{z}, ymm18, ymm31
bw_01308:
  {evex} vpmaxuw ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
bw_01309:
  {evex} vpmaxuw ymm17{k7}, ymm18, ymmword ptr [r13+r12*4+64]
bw_01310:
  {evex} vpmaxuw ymm17{k1}{z}, ymm18, ymmword ptr [r13+r12*4+64]
bw_01311:
  {evex} vpmaxuw ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
bw_01312:
  {evex} vpmaxuw zmm17{k1}, zmm18, zmm31
bw_01313:
  {evex} vpmaxuw zmm17{k7}, zmm18, zmm31
bw_01314:
  {evex} vpmaxuw zmm17{k1}{z}, zmm18, zmm31
bw_01315:
  {evex} vpmaxuw zmm17{k7}{z}, zmm18, zmm31
bw_01316:
  {evex} vpmaxuw zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
bw_01317:
  {evex} vpmaxuw zmm17{k7}, zmm18, zmmword ptr [r13+r12*4+64]
bw_01318:
  {evex} vpmaxuw zmm17{k1}{z}, zmm18, zmmword ptr [r13+r12*4+64]
bw_01319:
  {evex} vpmaxuw zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
bw_01320:
  {evex} vpaddb xmm17{k3}{z}, xmm18, xmmword ptr [r13-2064]
bw_01321:
  {evex} vpaddb xmm17{k3}{z}, xmm18, xmmword ptr [r13-2048]
bw_01322:
  {evex} vpaddb xmm17{k3}{z}, xmm18, xmmword ptr [r13+2032]
bw_01323:
  {evex} vpaddb xmm17{k3}{z}, xmm18, xmmword ptr [r13+2048]
bw_01324:
  {evex} vpaddb xmm17{k3}{z}, xmm18, xmmword ptr [r13+17]
bw_01325:
  {evex} vpaddb xmm17{k3}{z}, xmm18, xmmword ptr [r13-17]
bw_01326:
  {evex} vpaddb ymm17{k3}{z}, ymm18, ymmword ptr [r13-4128]
bw_01327:
  {evex} vpaddb ymm17{k3}{z}, ymm18, ymmword ptr [r13-4096]
bw_01328:
  {evex} vpaddb ymm17{k3}{z}, ymm18, ymmword ptr [r13+4064]
bw_01329:
  {evex} vpaddb ymm17{k3}{z}, ymm18, ymmword ptr [r13+4096]
bw_01330:
  {evex} vpaddb ymm17{k3}{z}, ymm18, ymmword ptr [r13+33]
bw_01331:
  {evex} vpaddb ymm17{k3}{z}, ymm18, ymmword ptr [r13-33]
bw_01332:
  {evex} vpaddb zmm17{k3}{z}, zmm18, zmmword ptr [r13-8256]
bw_01333:
  {evex} vpaddb zmm17{k3}{z}, zmm18, zmmword ptr [r13-8192]
bw_01334:
  {evex} vpaddb zmm17{k3}{z}, zmm18, zmmword ptr [r13+8128]
bw_01335:
  {evex} vpaddb zmm17{k3}{z}, zmm18, zmmword ptr [r13+8192]
bw_01336:
  {evex} vpaddb zmm17{k3}{z}, zmm18, zmmword ptr [r13+65]
bw_01337:
  {evex} vpaddb zmm17{k3}{z}, zmm18, zmmword ptr [r13-65]
bw_01338:
  {evex} vpaddw xmm17{k3}{z}, xmm18, xmmword ptr [r13-2064]
bw_01339:
  {evex} vpaddw xmm17{k3}{z}, xmm18, xmmword ptr [r13-2048]
bw_01340:
  {evex} vpaddw xmm17{k3}{z}, xmm18, xmmword ptr [r13+2032]
bw_01341:
  {evex} vpaddw xmm17{k3}{z}, xmm18, xmmword ptr [r13+2048]
bw_01342:
  {evex} vpaddw xmm17{k3}{z}, xmm18, xmmword ptr [r13+17]
bw_01343:
  {evex} vpaddw xmm17{k3}{z}, xmm18, xmmword ptr [r13-17]
bw_01344:
  {evex} vpaddw ymm17{k3}{z}, ymm18, ymmword ptr [r13-4128]
bw_01345:
  {evex} vpaddw ymm17{k3}{z}, ymm18, ymmword ptr [r13-4096]
bw_01346:
  {evex} vpaddw ymm17{k3}{z}, ymm18, ymmword ptr [r13+4064]
bw_01347:
  {evex} vpaddw ymm17{k3}{z}, ymm18, ymmword ptr [r13+4096]
bw_01348:
  {evex} vpaddw ymm17{k3}{z}, ymm18, ymmword ptr [r13+33]
bw_01349:
  {evex} vpaddw ymm17{k3}{z}, ymm18, ymmword ptr [r13-33]
bw_01350:
  {evex} vpaddw zmm17{k3}{z}, zmm18, zmmword ptr [r13-8256]
bw_01351:
  {evex} vpaddw zmm17{k3}{z}, zmm18, zmmword ptr [r13-8192]
bw_01352:
  {evex} vpaddw zmm17{k3}{z}, zmm18, zmmword ptr [r13+8128]
bw_01353:
  {evex} vpaddw zmm17{k3}{z}, zmm18, zmmword ptr [r13+8192]
bw_01354:
  {evex} vpaddw zmm17{k3}{z}, zmm18, zmmword ptr [r13+65]
bw_01355:
  {evex} vpaddw zmm17{k3}{z}, zmm18, zmmword ptr [r13-65]
bw_01356:
  {evex} vpsubb xmm17{k3}{z}, xmm18, xmmword ptr [r13-2064]
bw_01357:
  {evex} vpsubb xmm17{k3}{z}, xmm18, xmmword ptr [r13-2048]
bw_01358:
  {evex} vpsubb xmm17{k3}{z}, xmm18, xmmword ptr [r13+2032]
bw_01359:
  {evex} vpsubb xmm17{k3}{z}, xmm18, xmmword ptr [r13+2048]
bw_01360:
  {evex} vpsubb xmm17{k3}{z}, xmm18, xmmword ptr [r13+17]
bw_01361:
  {evex} vpsubb xmm17{k3}{z}, xmm18, xmmword ptr [r13-17]
bw_01362:
  {evex} vpsubb ymm17{k3}{z}, ymm18, ymmword ptr [r13-4128]
bw_01363:
  {evex} vpsubb ymm17{k3}{z}, ymm18, ymmword ptr [r13-4096]
bw_01364:
  {evex} vpsubb ymm17{k3}{z}, ymm18, ymmword ptr [r13+4064]
bw_01365:
  {evex} vpsubb ymm17{k3}{z}, ymm18, ymmword ptr [r13+4096]
bw_01366:
  {evex} vpsubb ymm17{k3}{z}, ymm18, ymmword ptr [r13+33]
bw_01367:
  {evex} vpsubb ymm17{k3}{z}, ymm18, ymmword ptr [r13-33]
bw_01368:
  {evex} vpsubb zmm17{k3}{z}, zmm18, zmmword ptr [r13-8256]
bw_01369:
  {evex} vpsubb zmm17{k3}{z}, zmm18, zmmword ptr [r13-8192]
bw_01370:
  {evex} vpsubb zmm17{k3}{z}, zmm18, zmmword ptr [r13+8128]
bw_01371:
  {evex} vpsubb zmm17{k3}{z}, zmm18, zmmword ptr [r13+8192]
bw_01372:
  {evex} vpsubb zmm17{k3}{z}, zmm18, zmmword ptr [r13+65]
bw_01373:
  {evex} vpsubb zmm17{k3}{z}, zmm18, zmmword ptr [r13-65]
bw_01374:
  {evex} vpsubw xmm17{k3}{z}, xmm18, xmmword ptr [r13-2064]
bw_01375:
  {evex} vpsubw xmm17{k3}{z}, xmm18, xmmword ptr [r13-2048]
bw_01376:
  {evex} vpsubw xmm17{k3}{z}, xmm18, xmmword ptr [r13+2032]
bw_01377:
  {evex} vpsubw xmm17{k3}{z}, xmm18, xmmword ptr [r13+2048]
bw_01378:
  {evex} vpsubw xmm17{k3}{z}, xmm18, xmmword ptr [r13+17]
bw_01379:
  {evex} vpsubw xmm17{k3}{z}, xmm18, xmmword ptr [r13-17]
bw_01380:
  {evex} vpsubw ymm17{k3}{z}, ymm18, ymmword ptr [r13-4128]
bw_01381:
  {evex} vpsubw ymm17{k3}{z}, ymm18, ymmword ptr [r13-4096]
bw_01382:
  {evex} vpsubw ymm17{k3}{z}, ymm18, ymmword ptr [r13+4064]
bw_01383:
  {evex} vpsubw ymm17{k3}{z}, ymm18, ymmword ptr [r13+4096]
bw_01384:
  {evex} vpsubw ymm17{k3}{z}, ymm18, ymmword ptr [r13+33]
bw_01385:
  {evex} vpsubw ymm17{k3}{z}, ymm18, ymmword ptr [r13-33]
bw_01386:
  {evex} vpsubw zmm17{k3}{z}, zmm18, zmmword ptr [r13-8256]
bw_01387:
  {evex} vpsubw zmm17{k3}{z}, zmm18, zmmword ptr [r13-8192]
bw_01388:
  {evex} vpsubw zmm17{k3}{z}, zmm18, zmmword ptr [r13+8128]
bw_01389:
  {evex} vpsubw zmm17{k3}{z}, zmm18, zmmword ptr [r13+8192]
bw_01390:
  {evex} vpsubw zmm17{k3}{z}, zmm18, zmmword ptr [r13+65]
bw_01391:
  {evex} vpsubw zmm17{k3}{z}, zmm18, zmmword ptr [r13-65]
bw_01392:
  {evex} vpaddsb xmm17{k3}{z}, xmm18, xmmword ptr [r13-2064]
bw_01393:
  {evex} vpaddsb xmm17{k3}{z}, xmm18, xmmword ptr [r13-2048]
bw_01394:
  {evex} vpaddsb xmm17{k3}{z}, xmm18, xmmword ptr [r13+2032]
bw_01395:
  {evex} vpaddsb xmm17{k3}{z}, xmm18, xmmword ptr [r13+2048]
bw_01396:
  {evex} vpaddsb xmm17{k3}{z}, xmm18, xmmword ptr [r13+17]
bw_01397:
  {evex} vpaddsb xmm17{k3}{z}, xmm18, xmmword ptr [r13-17]
bw_01398:
  {evex} vpaddsb ymm17{k3}{z}, ymm18, ymmword ptr [r13-4128]
bw_01399:
  {evex} vpaddsb ymm17{k3}{z}, ymm18, ymmword ptr [r13-4096]
bw_01400:
  {evex} vpaddsb ymm17{k3}{z}, ymm18, ymmword ptr [r13+4064]
bw_01401:
  {evex} vpaddsb ymm17{k3}{z}, ymm18, ymmword ptr [r13+4096]
bw_01402:
  {evex} vpaddsb ymm17{k3}{z}, ymm18, ymmword ptr [r13+33]
bw_01403:
  {evex} vpaddsb ymm17{k3}{z}, ymm18, ymmword ptr [r13-33]
bw_01404:
  {evex} vpaddsb zmm17{k3}{z}, zmm18, zmmword ptr [r13-8256]
bw_01405:
  {evex} vpaddsb zmm17{k3}{z}, zmm18, zmmword ptr [r13-8192]
bw_01406:
  {evex} vpaddsb zmm17{k3}{z}, zmm18, zmmword ptr [r13+8128]
bw_01407:
  {evex} vpaddsb zmm17{k3}{z}, zmm18, zmmword ptr [r13+8192]
bw_01408:
  {evex} vpaddsb zmm17{k3}{z}, zmm18, zmmword ptr [r13+65]
bw_01409:
  {evex} vpaddsb zmm17{k3}{z}, zmm18, zmmword ptr [r13-65]
bw_01410:
  {evex} vpaddsw xmm17{k3}{z}, xmm18, xmmword ptr [r13-2064]
bw_01411:
  {evex} vpaddsw xmm17{k3}{z}, xmm18, xmmword ptr [r13-2048]
bw_01412:
  {evex} vpaddsw xmm17{k3}{z}, xmm18, xmmword ptr [r13+2032]
bw_01413:
  {evex} vpaddsw xmm17{k3}{z}, xmm18, xmmword ptr [r13+2048]
bw_01414:
  {evex} vpaddsw xmm17{k3}{z}, xmm18, xmmword ptr [r13+17]
bw_01415:
  {evex} vpaddsw xmm17{k3}{z}, xmm18, xmmword ptr [r13-17]
bw_01416:
  {evex} vpaddsw ymm17{k3}{z}, ymm18, ymmword ptr [r13-4128]
bw_01417:
  {evex} vpaddsw ymm17{k3}{z}, ymm18, ymmword ptr [r13-4096]
bw_01418:
  {evex} vpaddsw ymm17{k3}{z}, ymm18, ymmword ptr [r13+4064]
bw_01419:
  {evex} vpaddsw ymm17{k3}{z}, ymm18, ymmword ptr [r13+4096]
bw_01420:
  {evex} vpaddsw ymm17{k3}{z}, ymm18, ymmword ptr [r13+33]
bw_01421:
  {evex} vpaddsw ymm17{k3}{z}, ymm18, ymmword ptr [r13-33]
bw_01422:
  {evex} vpaddsw zmm17{k3}{z}, zmm18, zmmword ptr [r13-8256]
bw_01423:
  {evex} vpaddsw zmm17{k3}{z}, zmm18, zmmword ptr [r13-8192]
bw_01424:
  {evex} vpaddsw zmm17{k3}{z}, zmm18, zmmword ptr [r13+8128]
bw_01425:
  {evex} vpaddsw zmm17{k3}{z}, zmm18, zmmword ptr [r13+8192]
bw_01426:
  {evex} vpaddsw zmm17{k3}{z}, zmm18, zmmword ptr [r13+65]
bw_01427:
  {evex} vpaddsw zmm17{k3}{z}, zmm18, zmmword ptr [r13-65]
bw_01428:
  {evex} vpaddusb xmm17{k3}{z}, xmm18, xmmword ptr [r13-2064]
bw_01429:
  {evex} vpaddusb xmm17{k3}{z}, xmm18, xmmword ptr [r13-2048]
bw_01430:
  {evex} vpaddusb xmm17{k3}{z}, xmm18, xmmword ptr [r13+2032]
bw_01431:
  {evex} vpaddusb xmm17{k3}{z}, xmm18, xmmword ptr [r13+2048]
bw_01432:
  {evex} vpaddusb xmm17{k3}{z}, xmm18, xmmword ptr [r13+17]
bw_01433:
  {evex} vpaddusb xmm17{k3}{z}, xmm18, xmmword ptr [r13-17]
bw_01434:
  {evex} vpaddusb ymm17{k3}{z}, ymm18, ymmword ptr [r13-4128]
bw_01435:
  {evex} vpaddusb ymm17{k3}{z}, ymm18, ymmword ptr [r13-4096]
bw_01436:
  {evex} vpaddusb ymm17{k3}{z}, ymm18, ymmword ptr [r13+4064]
bw_01437:
  {evex} vpaddusb ymm17{k3}{z}, ymm18, ymmword ptr [r13+4096]
bw_01438:
  {evex} vpaddusb ymm17{k3}{z}, ymm18, ymmword ptr [r13+33]
bw_01439:
  {evex} vpaddusb ymm17{k3}{z}, ymm18, ymmword ptr [r13-33]
bw_01440:
  {evex} vpaddusb zmm17{k3}{z}, zmm18, zmmword ptr [r13-8256]
bw_01441:
  {evex} vpaddusb zmm17{k3}{z}, zmm18, zmmword ptr [r13-8192]
bw_01442:
  {evex} vpaddusb zmm17{k3}{z}, zmm18, zmmword ptr [r13+8128]
bw_01443:
  {evex} vpaddusb zmm17{k3}{z}, zmm18, zmmword ptr [r13+8192]
bw_01444:
  {evex} vpaddusb zmm17{k3}{z}, zmm18, zmmword ptr [r13+65]
bw_01445:
  {evex} vpaddusb zmm17{k3}{z}, zmm18, zmmword ptr [r13-65]
bw_01446:
  {evex} vpaddusw xmm17{k3}{z}, xmm18, xmmword ptr [r13-2064]
bw_01447:
  {evex} vpaddusw xmm17{k3}{z}, xmm18, xmmword ptr [r13-2048]
bw_01448:
  {evex} vpaddusw xmm17{k3}{z}, xmm18, xmmword ptr [r13+2032]
bw_01449:
  {evex} vpaddusw xmm17{k3}{z}, xmm18, xmmword ptr [r13+2048]
bw_01450:
  {evex} vpaddusw xmm17{k3}{z}, xmm18, xmmword ptr [r13+17]
bw_01451:
  {evex} vpaddusw xmm17{k3}{z}, xmm18, xmmword ptr [r13-17]
bw_01452:
  {evex} vpaddusw ymm17{k3}{z}, ymm18, ymmword ptr [r13-4128]
bw_01453:
  {evex} vpaddusw ymm17{k3}{z}, ymm18, ymmword ptr [r13-4096]
bw_01454:
  {evex} vpaddusw ymm17{k3}{z}, ymm18, ymmword ptr [r13+4064]
bw_01455:
  {evex} vpaddusw ymm17{k3}{z}, ymm18, ymmword ptr [r13+4096]
bw_01456:
  {evex} vpaddusw ymm17{k3}{z}, ymm18, ymmword ptr [r13+33]
bw_01457:
  {evex} vpaddusw ymm17{k3}{z}, ymm18, ymmword ptr [r13-33]
bw_01458:
  {evex} vpaddusw zmm17{k3}{z}, zmm18, zmmword ptr [r13-8256]
bw_01459:
  {evex} vpaddusw zmm17{k3}{z}, zmm18, zmmword ptr [r13-8192]
bw_01460:
  {evex} vpaddusw zmm17{k3}{z}, zmm18, zmmword ptr [r13+8128]
bw_01461:
  {evex} vpaddusw zmm17{k3}{z}, zmm18, zmmword ptr [r13+8192]
bw_01462:
  {evex} vpaddusw zmm17{k3}{z}, zmm18, zmmword ptr [r13+65]
bw_01463:
  {evex} vpaddusw zmm17{k3}{z}, zmm18, zmmword ptr [r13-65]
bw_01464:
  {evex} vpsubsb xmm17{k3}{z}, xmm18, xmmword ptr [r13-2064]
bw_01465:
  {evex} vpsubsb xmm17{k3}{z}, xmm18, xmmword ptr [r13-2048]
bw_01466:
  {evex} vpsubsb xmm17{k3}{z}, xmm18, xmmword ptr [r13+2032]
bw_01467:
  {evex} vpsubsb xmm17{k3}{z}, xmm18, xmmword ptr [r13+2048]
bw_01468:
  {evex} vpsubsb xmm17{k3}{z}, xmm18, xmmword ptr [r13+17]
bw_01469:
  {evex} vpsubsb xmm17{k3}{z}, xmm18, xmmword ptr [r13-17]
bw_01470:
  {evex} vpsubsb ymm17{k3}{z}, ymm18, ymmword ptr [r13-4128]
bw_01471:
  {evex} vpsubsb ymm17{k3}{z}, ymm18, ymmword ptr [r13-4096]
bw_01472:
  {evex} vpsubsb ymm17{k3}{z}, ymm18, ymmword ptr [r13+4064]
bw_01473:
  {evex} vpsubsb ymm17{k3}{z}, ymm18, ymmword ptr [r13+4096]
bw_01474:
  {evex} vpsubsb ymm17{k3}{z}, ymm18, ymmword ptr [r13+33]
bw_01475:
  {evex} vpsubsb ymm17{k3}{z}, ymm18, ymmword ptr [r13-33]
bw_01476:
  {evex} vpsubsb zmm17{k3}{z}, zmm18, zmmword ptr [r13-8256]
bw_01477:
  {evex} vpsubsb zmm17{k3}{z}, zmm18, zmmword ptr [r13-8192]
bw_01478:
  {evex} vpsubsb zmm17{k3}{z}, zmm18, zmmword ptr [r13+8128]
bw_01479:
  {evex} vpsubsb zmm17{k3}{z}, zmm18, zmmword ptr [r13+8192]
bw_01480:
  {evex} vpsubsb zmm17{k3}{z}, zmm18, zmmword ptr [r13+65]
bw_01481:
  {evex} vpsubsb zmm17{k3}{z}, zmm18, zmmword ptr [r13-65]
bw_01482:
  {evex} vpsubsw xmm17{k3}{z}, xmm18, xmmword ptr [r13-2064]
bw_01483:
  {evex} vpsubsw xmm17{k3}{z}, xmm18, xmmword ptr [r13-2048]
bw_01484:
  {evex} vpsubsw xmm17{k3}{z}, xmm18, xmmword ptr [r13+2032]
bw_01485:
  {evex} vpsubsw xmm17{k3}{z}, xmm18, xmmword ptr [r13+2048]
bw_01486:
  {evex} vpsubsw xmm17{k3}{z}, xmm18, xmmword ptr [r13+17]
bw_01487:
  {evex} vpsubsw xmm17{k3}{z}, xmm18, xmmword ptr [r13-17]
bw_01488:
  {evex} vpsubsw ymm17{k3}{z}, ymm18, ymmword ptr [r13-4128]
bw_01489:
  {evex} vpsubsw ymm17{k3}{z}, ymm18, ymmword ptr [r13-4096]
bw_01490:
  {evex} vpsubsw ymm17{k3}{z}, ymm18, ymmword ptr [r13+4064]
bw_01491:
  {evex} vpsubsw ymm17{k3}{z}, ymm18, ymmword ptr [r13+4096]
bw_01492:
  {evex} vpsubsw ymm17{k3}{z}, ymm18, ymmword ptr [r13+33]
bw_01493:
  {evex} vpsubsw ymm17{k3}{z}, ymm18, ymmword ptr [r13-33]
bw_01494:
  {evex} vpsubsw zmm17{k3}{z}, zmm18, zmmword ptr [r13-8256]
bw_01495:
  {evex} vpsubsw zmm17{k3}{z}, zmm18, zmmword ptr [r13-8192]
bw_01496:
  {evex} vpsubsw zmm17{k3}{z}, zmm18, zmmword ptr [r13+8128]
bw_01497:
  {evex} vpsubsw zmm17{k3}{z}, zmm18, zmmword ptr [r13+8192]
bw_01498:
  {evex} vpsubsw zmm17{k3}{z}, zmm18, zmmword ptr [r13+65]
bw_01499:
  {evex} vpsubsw zmm17{k3}{z}, zmm18, zmmword ptr [r13-65]
bw_01500:
  {evex} vpsubusb xmm17{k3}{z}, xmm18, xmmword ptr [r13-2064]
bw_01501:
  {evex} vpsubusb xmm17{k3}{z}, xmm18, xmmword ptr [r13-2048]
bw_01502:
  {evex} vpsubusb xmm17{k3}{z}, xmm18, xmmword ptr [r13+2032]
bw_01503:
  {evex} vpsubusb xmm17{k3}{z}, xmm18, xmmword ptr [r13+2048]
bw_01504:
  {evex} vpsubusb xmm17{k3}{z}, xmm18, xmmword ptr [r13+17]
bw_01505:
  {evex} vpsubusb xmm17{k3}{z}, xmm18, xmmword ptr [r13-17]
bw_01506:
  {evex} vpsubusb ymm17{k3}{z}, ymm18, ymmword ptr [r13-4128]
bw_01507:
  {evex} vpsubusb ymm17{k3}{z}, ymm18, ymmword ptr [r13-4096]
bw_01508:
  {evex} vpsubusb ymm17{k3}{z}, ymm18, ymmword ptr [r13+4064]
bw_01509:
  {evex} vpsubusb ymm17{k3}{z}, ymm18, ymmword ptr [r13+4096]
bw_01510:
  {evex} vpsubusb ymm17{k3}{z}, ymm18, ymmword ptr [r13+33]
bw_01511:
  {evex} vpsubusb ymm17{k3}{z}, ymm18, ymmword ptr [r13-33]
bw_01512:
  {evex} vpsubusb zmm17{k3}{z}, zmm18, zmmword ptr [r13-8256]
bw_01513:
  {evex} vpsubusb zmm17{k3}{z}, zmm18, zmmword ptr [r13-8192]
bw_01514:
  {evex} vpsubusb zmm17{k3}{z}, zmm18, zmmword ptr [r13+8128]
bw_01515:
  {evex} vpsubusb zmm17{k3}{z}, zmm18, zmmword ptr [r13+8192]
bw_01516:
  {evex} vpsubusb zmm17{k3}{z}, zmm18, zmmword ptr [r13+65]
bw_01517:
  {evex} vpsubusb zmm17{k3}{z}, zmm18, zmmword ptr [r13-65]
bw_01518:
  {evex} vpsubusw xmm17{k3}{z}, xmm18, xmmword ptr [r13-2064]
bw_01519:
  {evex} vpsubusw xmm17{k3}{z}, xmm18, xmmword ptr [r13-2048]
bw_01520:
  {evex} vpsubusw xmm17{k3}{z}, xmm18, xmmword ptr [r13+2032]
bw_01521:
  {evex} vpsubusw xmm17{k3}{z}, xmm18, xmmword ptr [r13+2048]
bw_01522:
  {evex} vpsubusw xmm17{k3}{z}, xmm18, xmmword ptr [r13+17]
bw_01523:
  {evex} vpsubusw xmm17{k3}{z}, xmm18, xmmword ptr [r13-17]
bw_01524:
  {evex} vpsubusw ymm17{k3}{z}, ymm18, ymmword ptr [r13-4128]
bw_01525:
  {evex} vpsubusw ymm17{k3}{z}, ymm18, ymmword ptr [r13-4096]
bw_01526:
  {evex} vpsubusw ymm17{k3}{z}, ymm18, ymmword ptr [r13+4064]
bw_01527:
  {evex} vpsubusw ymm17{k3}{z}, ymm18, ymmword ptr [r13+4096]
bw_01528:
  {evex} vpsubusw ymm17{k3}{z}, ymm18, ymmword ptr [r13+33]
bw_01529:
  {evex} vpsubusw ymm17{k3}{z}, ymm18, ymmword ptr [r13-33]
bw_01530:
  {evex} vpsubusw zmm17{k3}{z}, zmm18, zmmword ptr [r13-8256]
bw_01531:
  {evex} vpsubusw zmm17{k3}{z}, zmm18, zmmword ptr [r13-8192]
bw_01532:
  {evex} vpsubusw zmm17{k3}{z}, zmm18, zmmword ptr [r13+8128]
bw_01533:
  {evex} vpsubusw zmm17{k3}{z}, zmm18, zmmword ptr [r13+8192]
bw_01534:
  {evex} vpsubusw zmm17{k3}{z}, zmm18, zmmword ptr [r13+65]
bw_01535:
  {evex} vpsubusw zmm17{k3}{z}, zmm18, zmmword ptr [r13-65]
bw_01536:
  {evex} vpavgb xmm17{k3}{z}, xmm18, xmmword ptr [r13-2064]
bw_01537:
  {evex} vpavgb xmm17{k3}{z}, xmm18, xmmword ptr [r13-2048]
bw_01538:
  {evex} vpavgb xmm17{k3}{z}, xmm18, xmmword ptr [r13+2032]
bw_01539:
  {evex} vpavgb xmm17{k3}{z}, xmm18, xmmword ptr [r13+2048]
bw_01540:
  {evex} vpavgb xmm17{k3}{z}, xmm18, xmmword ptr [r13+17]
bw_01541:
  {evex} vpavgb xmm17{k3}{z}, xmm18, xmmword ptr [r13-17]
bw_01542:
  {evex} vpavgb ymm17{k3}{z}, ymm18, ymmword ptr [r13-4128]
bw_01543:
  {evex} vpavgb ymm17{k3}{z}, ymm18, ymmword ptr [r13-4096]
bw_01544:
  {evex} vpavgb ymm17{k3}{z}, ymm18, ymmword ptr [r13+4064]
bw_01545:
  {evex} vpavgb ymm17{k3}{z}, ymm18, ymmword ptr [r13+4096]
bw_01546:
  {evex} vpavgb ymm17{k3}{z}, ymm18, ymmword ptr [r13+33]
bw_01547:
  {evex} vpavgb ymm17{k3}{z}, ymm18, ymmword ptr [r13-33]
bw_01548:
  {evex} vpavgb zmm17{k3}{z}, zmm18, zmmword ptr [r13-8256]
bw_01549:
  {evex} vpavgb zmm17{k3}{z}, zmm18, zmmword ptr [r13-8192]
bw_01550:
  {evex} vpavgb zmm17{k3}{z}, zmm18, zmmword ptr [r13+8128]
bw_01551:
  {evex} vpavgb zmm17{k3}{z}, zmm18, zmmword ptr [r13+8192]
bw_01552:
  {evex} vpavgb zmm17{k3}{z}, zmm18, zmmword ptr [r13+65]
bw_01553:
  {evex} vpavgb zmm17{k3}{z}, zmm18, zmmword ptr [r13-65]
bw_01554:
  {evex} vpavgw xmm17{k3}{z}, xmm18, xmmword ptr [r13-2064]
bw_01555:
  {evex} vpavgw xmm17{k3}{z}, xmm18, xmmword ptr [r13-2048]
bw_01556:
  {evex} vpavgw xmm17{k3}{z}, xmm18, xmmword ptr [r13+2032]
bw_01557:
  {evex} vpavgw xmm17{k3}{z}, xmm18, xmmword ptr [r13+2048]
bw_01558:
  {evex} vpavgw xmm17{k3}{z}, xmm18, xmmword ptr [r13+17]
bw_01559:
  {evex} vpavgw xmm17{k3}{z}, xmm18, xmmword ptr [r13-17]
bw_01560:
  {evex} vpavgw ymm17{k3}{z}, ymm18, ymmword ptr [r13-4128]
bw_01561:
  {evex} vpavgw ymm17{k3}{z}, ymm18, ymmword ptr [r13-4096]
bw_01562:
  {evex} vpavgw ymm17{k3}{z}, ymm18, ymmword ptr [r13+4064]
bw_01563:
  {evex} vpavgw ymm17{k3}{z}, ymm18, ymmword ptr [r13+4096]
bw_01564:
  {evex} vpavgw ymm17{k3}{z}, ymm18, ymmword ptr [r13+33]
bw_01565:
  {evex} vpavgw ymm17{k3}{z}, ymm18, ymmword ptr [r13-33]
bw_01566:
  {evex} vpavgw zmm17{k3}{z}, zmm18, zmmword ptr [r13-8256]
bw_01567:
  {evex} vpavgw zmm17{k3}{z}, zmm18, zmmword ptr [r13-8192]
bw_01568:
  {evex} vpavgw zmm17{k3}{z}, zmm18, zmmword ptr [r13+8128]
bw_01569:
  {evex} vpavgw zmm17{k3}{z}, zmm18, zmmword ptr [r13+8192]
bw_01570:
  {evex} vpavgw zmm17{k3}{z}, zmm18, zmmword ptr [r13+65]
bw_01571:
  {evex} vpavgw zmm17{k3}{z}, zmm18, zmmword ptr [r13-65]
bw_01572:
  {evex} vpminsb xmm17{k3}{z}, xmm18, xmmword ptr [r13-2064]
bw_01573:
  {evex} vpminsb xmm17{k3}{z}, xmm18, xmmword ptr [r13-2048]
bw_01574:
  {evex} vpminsb xmm17{k3}{z}, xmm18, xmmword ptr [r13+2032]
bw_01575:
  {evex} vpminsb xmm17{k3}{z}, xmm18, xmmword ptr [r13+2048]
bw_01576:
  {evex} vpminsb xmm17{k3}{z}, xmm18, xmmword ptr [r13+17]
bw_01577:
  {evex} vpminsb xmm17{k3}{z}, xmm18, xmmword ptr [r13-17]
bw_01578:
  {evex} vpminsb ymm17{k3}{z}, ymm18, ymmword ptr [r13-4128]
bw_01579:
  {evex} vpminsb ymm17{k3}{z}, ymm18, ymmword ptr [r13-4096]
bw_01580:
  {evex} vpminsb ymm17{k3}{z}, ymm18, ymmword ptr [r13+4064]
bw_01581:
  {evex} vpminsb ymm17{k3}{z}, ymm18, ymmword ptr [r13+4096]
bw_01582:
  {evex} vpminsb ymm17{k3}{z}, ymm18, ymmword ptr [r13+33]
bw_01583:
  {evex} vpminsb ymm17{k3}{z}, ymm18, ymmword ptr [r13-33]
bw_01584:
  {evex} vpminsb zmm17{k3}{z}, zmm18, zmmword ptr [r13-8256]
bw_01585:
  {evex} vpminsb zmm17{k3}{z}, zmm18, zmmword ptr [r13-8192]
bw_01586:
  {evex} vpminsb zmm17{k3}{z}, zmm18, zmmword ptr [r13+8128]
bw_01587:
  {evex} vpminsb zmm17{k3}{z}, zmm18, zmmword ptr [r13+8192]
bw_01588:
  {evex} vpminsb zmm17{k3}{z}, zmm18, zmmword ptr [r13+65]
bw_01589:
  {evex} vpminsb zmm17{k3}{z}, zmm18, zmmword ptr [r13-65]
bw_01590:
  {evex} vpminsw xmm17{k3}{z}, xmm18, xmmword ptr [r13-2064]
bw_01591:
  {evex} vpminsw xmm17{k3}{z}, xmm18, xmmword ptr [r13-2048]
bw_01592:
  {evex} vpminsw xmm17{k3}{z}, xmm18, xmmword ptr [r13+2032]
bw_01593:
  {evex} vpminsw xmm17{k3}{z}, xmm18, xmmword ptr [r13+2048]
bw_01594:
  {evex} vpminsw xmm17{k3}{z}, xmm18, xmmword ptr [r13+17]
bw_01595:
  {evex} vpminsw xmm17{k3}{z}, xmm18, xmmword ptr [r13-17]
bw_01596:
  {evex} vpminsw ymm17{k3}{z}, ymm18, ymmword ptr [r13-4128]
bw_01597:
  {evex} vpminsw ymm17{k3}{z}, ymm18, ymmword ptr [r13-4096]
bw_01598:
  {evex} vpminsw ymm17{k3}{z}, ymm18, ymmword ptr [r13+4064]
bw_01599:
  {evex} vpminsw ymm17{k3}{z}, ymm18, ymmword ptr [r13+4096]
bw_01600:
  {evex} vpminsw ymm17{k3}{z}, ymm18, ymmword ptr [r13+33]
bw_01601:
  {evex} vpminsw ymm17{k3}{z}, ymm18, ymmword ptr [r13-33]
bw_01602:
  {evex} vpminsw zmm17{k3}{z}, zmm18, zmmword ptr [r13-8256]
bw_01603:
  {evex} vpminsw zmm17{k3}{z}, zmm18, zmmword ptr [r13-8192]
bw_01604:
  {evex} vpminsw zmm17{k3}{z}, zmm18, zmmword ptr [r13+8128]
bw_01605:
  {evex} vpminsw zmm17{k3}{z}, zmm18, zmmword ptr [r13+8192]
bw_01606:
  {evex} vpminsw zmm17{k3}{z}, zmm18, zmmword ptr [r13+65]
bw_01607:
  {evex} vpminsw zmm17{k3}{z}, zmm18, zmmword ptr [r13-65]
bw_01608:
  {evex} vpminub xmm17{k3}{z}, xmm18, xmmword ptr [r13-2064]
bw_01609:
  {evex} vpminub xmm17{k3}{z}, xmm18, xmmword ptr [r13-2048]
bw_01610:
  {evex} vpminub xmm17{k3}{z}, xmm18, xmmword ptr [r13+2032]
bw_01611:
  {evex} vpminub xmm17{k3}{z}, xmm18, xmmword ptr [r13+2048]
bw_01612:
  {evex} vpminub xmm17{k3}{z}, xmm18, xmmword ptr [r13+17]
bw_01613:
  {evex} vpminub xmm17{k3}{z}, xmm18, xmmword ptr [r13-17]
bw_01614:
  {evex} vpminub ymm17{k3}{z}, ymm18, ymmword ptr [r13-4128]
bw_01615:
  {evex} vpminub ymm17{k3}{z}, ymm18, ymmword ptr [r13-4096]
bw_01616:
  {evex} vpminub ymm17{k3}{z}, ymm18, ymmword ptr [r13+4064]
bw_01617:
  {evex} vpminub ymm17{k3}{z}, ymm18, ymmword ptr [r13+4096]
bw_01618:
  {evex} vpminub ymm17{k3}{z}, ymm18, ymmword ptr [r13+33]
bw_01619:
  {evex} vpminub ymm17{k3}{z}, ymm18, ymmword ptr [r13-33]
bw_01620:
  {evex} vpminub zmm17{k3}{z}, zmm18, zmmword ptr [r13-8256]
bw_01621:
  {evex} vpminub zmm17{k3}{z}, zmm18, zmmword ptr [r13-8192]
bw_01622:
  {evex} vpminub zmm17{k3}{z}, zmm18, zmmword ptr [r13+8128]
bw_01623:
  {evex} vpminub zmm17{k3}{z}, zmm18, zmmword ptr [r13+8192]
bw_01624:
  {evex} vpminub zmm17{k3}{z}, zmm18, zmmword ptr [r13+65]
bw_01625:
  {evex} vpminub zmm17{k3}{z}, zmm18, zmmword ptr [r13-65]
bw_01626:
  {evex} vpminuw xmm17{k3}{z}, xmm18, xmmword ptr [r13-2064]
bw_01627:
  {evex} vpminuw xmm17{k3}{z}, xmm18, xmmword ptr [r13-2048]
bw_01628:
  {evex} vpminuw xmm17{k3}{z}, xmm18, xmmword ptr [r13+2032]
bw_01629:
  {evex} vpminuw xmm17{k3}{z}, xmm18, xmmword ptr [r13+2048]
bw_01630:
  {evex} vpminuw xmm17{k3}{z}, xmm18, xmmword ptr [r13+17]
bw_01631:
  {evex} vpminuw xmm17{k3}{z}, xmm18, xmmword ptr [r13-17]
bw_01632:
  {evex} vpminuw ymm17{k3}{z}, ymm18, ymmword ptr [r13-4128]
bw_01633:
  {evex} vpminuw ymm17{k3}{z}, ymm18, ymmword ptr [r13-4096]
bw_01634:
  {evex} vpminuw ymm17{k3}{z}, ymm18, ymmword ptr [r13+4064]
bw_01635:
  {evex} vpminuw ymm17{k3}{z}, ymm18, ymmword ptr [r13+4096]
bw_01636:
  {evex} vpminuw ymm17{k3}{z}, ymm18, ymmword ptr [r13+33]
bw_01637:
  {evex} vpminuw ymm17{k3}{z}, ymm18, ymmword ptr [r13-33]
bw_01638:
  {evex} vpminuw zmm17{k3}{z}, zmm18, zmmword ptr [r13-8256]
bw_01639:
  {evex} vpminuw zmm17{k3}{z}, zmm18, zmmword ptr [r13-8192]
bw_01640:
  {evex} vpminuw zmm17{k3}{z}, zmm18, zmmword ptr [r13+8128]
bw_01641:
  {evex} vpminuw zmm17{k3}{z}, zmm18, zmmword ptr [r13+8192]
bw_01642:
  {evex} vpminuw zmm17{k3}{z}, zmm18, zmmword ptr [r13+65]
bw_01643:
  {evex} vpminuw zmm17{k3}{z}, zmm18, zmmword ptr [r13-65]
bw_01644:
  {evex} vpmaxsb xmm17{k3}{z}, xmm18, xmmword ptr [r13-2064]
bw_01645:
  {evex} vpmaxsb xmm17{k3}{z}, xmm18, xmmword ptr [r13-2048]
bw_01646:
  {evex} vpmaxsb xmm17{k3}{z}, xmm18, xmmword ptr [r13+2032]
bw_01647:
  {evex} vpmaxsb xmm17{k3}{z}, xmm18, xmmword ptr [r13+2048]
bw_01648:
  {evex} vpmaxsb xmm17{k3}{z}, xmm18, xmmword ptr [r13+17]
bw_01649:
  {evex} vpmaxsb xmm17{k3}{z}, xmm18, xmmword ptr [r13-17]
bw_01650:
  {evex} vpmaxsb ymm17{k3}{z}, ymm18, ymmword ptr [r13-4128]
bw_01651:
  {evex} vpmaxsb ymm17{k3}{z}, ymm18, ymmword ptr [r13-4096]
bw_01652:
  {evex} vpmaxsb ymm17{k3}{z}, ymm18, ymmword ptr [r13+4064]
bw_01653:
  {evex} vpmaxsb ymm17{k3}{z}, ymm18, ymmword ptr [r13+4096]
bw_01654:
  {evex} vpmaxsb ymm17{k3}{z}, ymm18, ymmword ptr [r13+33]
bw_01655:
  {evex} vpmaxsb ymm17{k3}{z}, ymm18, ymmword ptr [r13-33]
bw_01656:
  {evex} vpmaxsb zmm17{k3}{z}, zmm18, zmmword ptr [r13-8256]
bw_01657:
  {evex} vpmaxsb zmm17{k3}{z}, zmm18, zmmword ptr [r13-8192]
bw_01658:
  {evex} vpmaxsb zmm17{k3}{z}, zmm18, zmmword ptr [r13+8128]
bw_01659:
  {evex} vpmaxsb zmm17{k3}{z}, zmm18, zmmword ptr [r13+8192]
bw_01660:
  {evex} vpmaxsb zmm17{k3}{z}, zmm18, zmmword ptr [r13+65]
bw_01661:
  {evex} vpmaxsb zmm17{k3}{z}, zmm18, zmmword ptr [r13-65]
bw_01662:
  {evex} vpmaxsw xmm17{k3}{z}, xmm18, xmmword ptr [r13-2064]
bw_01663:
  {evex} vpmaxsw xmm17{k3}{z}, xmm18, xmmword ptr [r13-2048]
bw_01664:
  {evex} vpmaxsw xmm17{k3}{z}, xmm18, xmmword ptr [r13+2032]
bw_01665:
  {evex} vpmaxsw xmm17{k3}{z}, xmm18, xmmword ptr [r13+2048]
bw_01666:
  {evex} vpmaxsw xmm17{k3}{z}, xmm18, xmmword ptr [r13+17]
bw_01667:
  {evex} vpmaxsw xmm17{k3}{z}, xmm18, xmmword ptr [r13-17]
bw_01668:
  {evex} vpmaxsw ymm17{k3}{z}, ymm18, ymmword ptr [r13-4128]
bw_01669:
  {evex} vpmaxsw ymm17{k3}{z}, ymm18, ymmword ptr [r13-4096]
bw_01670:
  {evex} vpmaxsw ymm17{k3}{z}, ymm18, ymmword ptr [r13+4064]
bw_01671:
  {evex} vpmaxsw ymm17{k3}{z}, ymm18, ymmword ptr [r13+4096]
bw_01672:
  {evex} vpmaxsw ymm17{k3}{z}, ymm18, ymmword ptr [r13+33]
bw_01673:
  {evex} vpmaxsw ymm17{k3}{z}, ymm18, ymmword ptr [r13-33]
bw_01674:
  {evex} vpmaxsw zmm17{k3}{z}, zmm18, zmmword ptr [r13-8256]
bw_01675:
  {evex} vpmaxsw zmm17{k3}{z}, zmm18, zmmword ptr [r13-8192]
bw_01676:
  {evex} vpmaxsw zmm17{k3}{z}, zmm18, zmmword ptr [r13+8128]
bw_01677:
  {evex} vpmaxsw zmm17{k3}{z}, zmm18, zmmword ptr [r13+8192]
bw_01678:
  {evex} vpmaxsw zmm17{k3}{z}, zmm18, zmmword ptr [r13+65]
bw_01679:
  {evex} vpmaxsw zmm17{k3}{z}, zmm18, zmmword ptr [r13-65]
bw_01680:
  {evex} vpmaxub xmm17{k3}{z}, xmm18, xmmword ptr [r13-2064]
bw_01681:
  {evex} vpmaxub xmm17{k3}{z}, xmm18, xmmword ptr [r13-2048]
bw_01682:
  {evex} vpmaxub xmm17{k3}{z}, xmm18, xmmword ptr [r13+2032]
bw_01683:
  {evex} vpmaxub xmm17{k3}{z}, xmm18, xmmword ptr [r13+2048]
bw_01684:
  {evex} vpmaxub xmm17{k3}{z}, xmm18, xmmword ptr [r13+17]
bw_01685:
  {evex} vpmaxub xmm17{k3}{z}, xmm18, xmmword ptr [r13-17]
bw_01686:
  {evex} vpmaxub ymm17{k3}{z}, ymm18, ymmword ptr [r13-4128]
bw_01687:
  {evex} vpmaxub ymm17{k3}{z}, ymm18, ymmword ptr [r13-4096]
bw_01688:
  {evex} vpmaxub ymm17{k3}{z}, ymm18, ymmword ptr [r13+4064]
bw_01689:
  {evex} vpmaxub ymm17{k3}{z}, ymm18, ymmword ptr [r13+4096]
bw_01690:
  {evex} vpmaxub ymm17{k3}{z}, ymm18, ymmword ptr [r13+33]
bw_01691:
  {evex} vpmaxub ymm17{k3}{z}, ymm18, ymmword ptr [r13-33]
bw_01692:
  {evex} vpmaxub zmm17{k3}{z}, zmm18, zmmword ptr [r13-8256]
bw_01693:
  {evex} vpmaxub zmm17{k3}{z}, zmm18, zmmword ptr [r13-8192]
bw_01694:
  {evex} vpmaxub zmm17{k3}{z}, zmm18, zmmword ptr [r13+8128]
bw_01695:
  {evex} vpmaxub zmm17{k3}{z}, zmm18, zmmword ptr [r13+8192]
bw_01696:
  {evex} vpmaxub zmm17{k3}{z}, zmm18, zmmword ptr [r13+65]
bw_01697:
  {evex} vpmaxub zmm17{k3}{z}, zmm18, zmmword ptr [r13-65]
bw_01698:
  {evex} vpmaxuw xmm17{k3}{z}, xmm18, xmmword ptr [r13-2064]
bw_01699:
  {evex} vpmaxuw xmm17{k3}{z}, xmm18, xmmword ptr [r13-2048]
bw_01700:
  {evex} vpmaxuw xmm17{k3}{z}, xmm18, xmmword ptr [r13+2032]
bw_01701:
  {evex} vpmaxuw xmm17{k3}{z}, xmm18, xmmword ptr [r13+2048]
bw_01702:
  {evex} vpmaxuw xmm17{k3}{z}, xmm18, xmmword ptr [r13+17]
bw_01703:
  {evex} vpmaxuw xmm17{k3}{z}, xmm18, xmmword ptr [r13-17]
bw_01704:
  {evex} vpmaxuw ymm17{k3}{z}, ymm18, ymmword ptr [r13-4128]
bw_01705:
  {evex} vpmaxuw ymm17{k3}{z}, ymm18, ymmword ptr [r13-4096]
bw_01706:
  {evex} vpmaxuw ymm17{k3}{z}, ymm18, ymmword ptr [r13+4064]
bw_01707:
  {evex} vpmaxuw ymm17{k3}{z}, ymm18, ymmword ptr [r13+4096]
bw_01708:
  {evex} vpmaxuw ymm17{k3}{z}, ymm18, ymmword ptr [r13+33]
bw_01709:
  {evex} vpmaxuw ymm17{k3}{z}, ymm18, ymmword ptr [r13-33]
bw_01710:
  {evex} vpmaxuw zmm17{k3}{z}, zmm18, zmmword ptr [r13-8256]
bw_01711:
  {evex} vpmaxuw zmm17{k3}{z}, zmm18, zmmword ptr [r13-8192]
bw_01712:
  {evex} vpmaxuw zmm17{k3}{z}, zmm18, zmmword ptr [r13+8128]
bw_01713:
  {evex} vpmaxuw zmm17{k3}{z}, zmm18, zmmword ptr [r13+8192]
bw_01714:
  {evex} vpmaxuw zmm17{k3}{z}, zmm18, zmmword ptr [r13+65]
bw_01715:
  {evex} vpmaxuw zmm17{k3}{z}, zmm18, zmmword ptr [r13-65]
bw_01716:
  {evex} vpaddb xmm17{k7}, xmm18, xmmword ptr [rip+64]
bw_01717:
  {evex} vpaddb xmm17{k7}, xmm18, xmmword ptr [r12*4+64]
bw_01718:
  {evex} vpaddb xmm17{k7}, xmm18, xmmword ptr [r13d+r12d*8+508]
bw_01719:
  {evex} vpaddb xmm17{k7}, xmm18, xmmword ptr [rax]
bw_01720:
  {evex} vpaddb ymm17{k7}, ymm18, ymmword ptr [rip+64]
bw_01721:
  {evex} vpaddb ymm17{k7}, ymm18, ymmword ptr [r12*4+64]
bw_01722:
  {evex} vpaddb ymm17{k7}, ymm18, ymmword ptr [r13d+r12d*8+508]
bw_01723:
  {evex} vpaddb ymm17{k7}, ymm18, ymmword ptr [rax]
bw_01724:
  {evex} vpaddb zmm17{k7}, zmm18, zmmword ptr [rip+64]
bw_01725:
  {evex} vpaddb zmm17{k7}, zmm18, zmmword ptr [r12*4+64]
bw_01726:
  {evex} vpaddb zmm17{k7}, zmm18, zmmword ptr [r13d+r12d*8+508]
bw_01727:
  {evex} vpaddb zmm17{k7}, zmm18, zmmword ptr [rax]
bw_01728:
  {evex} vpaddw xmm17{k7}, xmm18, xmmword ptr [rip+64]
bw_01729:
  {evex} vpaddw xmm17{k7}, xmm18, xmmword ptr [r12*4+64]
bw_01730:
  {evex} vpaddw xmm17{k7}, xmm18, xmmword ptr [r13d+r12d*8+508]
bw_01731:
  {evex} vpaddw xmm17{k7}, xmm18, xmmword ptr [rax]
bw_01732:
  {evex} vpaddw ymm17{k7}, ymm18, ymmword ptr [rip+64]
bw_01733:
  {evex} vpaddw ymm17{k7}, ymm18, ymmword ptr [r12*4+64]
bw_01734:
  {evex} vpaddw ymm17{k7}, ymm18, ymmword ptr [r13d+r12d*8+508]
bw_01735:
  {evex} vpaddw ymm17{k7}, ymm18, ymmword ptr [rax]
bw_01736:
  {evex} vpaddw zmm17{k7}, zmm18, zmmword ptr [rip+64]
bw_01737:
  {evex} vpaddw zmm17{k7}, zmm18, zmmword ptr [r12*4+64]
bw_01738:
  {evex} vpaddw zmm17{k7}, zmm18, zmmword ptr [r13d+r12d*8+508]
bw_01739:
  {evex} vpaddw zmm17{k7}, zmm18, zmmword ptr [rax]
bw_01740:
  {evex} vpsubb xmm17{k7}, xmm18, xmmword ptr [rip+64]
bw_01741:
  {evex} vpsubb xmm17{k7}, xmm18, xmmword ptr [r12*4+64]
bw_01742:
  {evex} vpsubb xmm17{k7}, xmm18, xmmword ptr [r13d+r12d*8+508]
bw_01743:
  {evex} vpsubb xmm17{k7}, xmm18, xmmword ptr [rax]
bw_01744:
  {evex} vpsubb ymm17{k7}, ymm18, ymmword ptr [rip+64]
bw_01745:
  {evex} vpsubb ymm17{k7}, ymm18, ymmword ptr [r12*4+64]
bw_01746:
  {evex} vpsubb ymm17{k7}, ymm18, ymmword ptr [r13d+r12d*8+508]
bw_01747:
  {evex} vpsubb ymm17{k7}, ymm18, ymmword ptr [rax]
bw_01748:
  {evex} vpsubb zmm17{k7}, zmm18, zmmword ptr [rip+64]
bw_01749:
  {evex} vpsubb zmm17{k7}, zmm18, zmmword ptr [r12*4+64]
bw_01750:
  {evex} vpsubb zmm17{k7}, zmm18, zmmword ptr [r13d+r12d*8+508]
bw_01751:
  {evex} vpsubb zmm17{k7}, zmm18, zmmword ptr [rax]
bw_01752:
  {evex} vpsubw xmm17{k7}, xmm18, xmmword ptr [rip+64]
bw_01753:
  {evex} vpsubw xmm17{k7}, xmm18, xmmword ptr [r12*4+64]
bw_01754:
  {evex} vpsubw xmm17{k7}, xmm18, xmmword ptr [r13d+r12d*8+508]
bw_01755:
  {evex} vpsubw xmm17{k7}, xmm18, xmmword ptr [rax]
bw_01756:
  {evex} vpsubw ymm17{k7}, ymm18, ymmword ptr [rip+64]
bw_01757:
  {evex} vpsubw ymm17{k7}, ymm18, ymmword ptr [r12*4+64]
bw_01758:
  {evex} vpsubw ymm17{k7}, ymm18, ymmword ptr [r13d+r12d*8+508]
bw_01759:
  {evex} vpsubw ymm17{k7}, ymm18, ymmword ptr [rax]
bw_01760:
  {evex} vpsubw zmm17{k7}, zmm18, zmmword ptr [rip+64]
bw_01761:
  {evex} vpsubw zmm17{k7}, zmm18, zmmword ptr [r12*4+64]
bw_01762:
  {evex} vpsubw zmm17{k7}, zmm18, zmmword ptr [r13d+r12d*8+508]
bw_01763:
  {evex} vpsubw zmm17{k7}, zmm18, zmmword ptr [rax]
bw_01764:
  {evex} vpaddsb xmm17{k7}, xmm18, xmmword ptr [rip+64]
bw_01765:
  {evex} vpaddsb xmm17{k7}, xmm18, xmmword ptr [r12*4+64]
bw_01766:
  {evex} vpaddsb xmm17{k7}, xmm18, xmmword ptr [r13d+r12d*8+508]
bw_01767:
  {evex} vpaddsb xmm17{k7}, xmm18, xmmword ptr [rax]
bw_01768:
  {evex} vpaddsb ymm17{k7}, ymm18, ymmword ptr [rip+64]
bw_01769:
  {evex} vpaddsb ymm17{k7}, ymm18, ymmword ptr [r12*4+64]
bw_01770:
  {evex} vpaddsb ymm17{k7}, ymm18, ymmword ptr [r13d+r12d*8+508]
bw_01771:
  {evex} vpaddsb ymm17{k7}, ymm18, ymmword ptr [rax]
bw_01772:
  {evex} vpaddsb zmm17{k7}, zmm18, zmmword ptr [rip+64]
bw_01773:
  {evex} vpaddsb zmm17{k7}, zmm18, zmmword ptr [r12*4+64]
bw_01774:
  {evex} vpaddsb zmm17{k7}, zmm18, zmmword ptr [r13d+r12d*8+508]
bw_01775:
  {evex} vpaddsb zmm17{k7}, zmm18, zmmword ptr [rax]
bw_01776:
  {evex} vpaddsw xmm17{k7}, xmm18, xmmword ptr [rip+64]
bw_01777:
  {evex} vpaddsw xmm17{k7}, xmm18, xmmword ptr [r12*4+64]
bw_01778:
  {evex} vpaddsw xmm17{k7}, xmm18, xmmword ptr [r13d+r12d*8+508]
bw_01779:
  {evex} vpaddsw xmm17{k7}, xmm18, xmmword ptr [rax]
bw_01780:
  {evex} vpaddsw ymm17{k7}, ymm18, ymmword ptr [rip+64]
bw_01781:
  {evex} vpaddsw ymm17{k7}, ymm18, ymmword ptr [r12*4+64]
bw_01782:
  {evex} vpaddsw ymm17{k7}, ymm18, ymmword ptr [r13d+r12d*8+508]
bw_01783:
  {evex} vpaddsw ymm17{k7}, ymm18, ymmword ptr [rax]
bw_01784:
  {evex} vpaddsw zmm17{k7}, zmm18, zmmword ptr [rip+64]
bw_01785:
  {evex} vpaddsw zmm17{k7}, zmm18, zmmword ptr [r12*4+64]
bw_01786:
  {evex} vpaddsw zmm17{k7}, zmm18, zmmword ptr [r13d+r12d*8+508]
bw_01787:
  {evex} vpaddsw zmm17{k7}, zmm18, zmmword ptr [rax]
bw_01788:
  {evex} vpaddusb xmm17{k7}, xmm18, xmmword ptr [rip+64]
bw_01789:
  {evex} vpaddusb xmm17{k7}, xmm18, xmmword ptr [r12*4+64]
bw_01790:
  {evex} vpaddusb xmm17{k7}, xmm18, xmmword ptr [r13d+r12d*8+508]
bw_01791:
  {evex} vpaddusb xmm17{k7}, xmm18, xmmword ptr [rax]
bw_01792:
  {evex} vpaddusb ymm17{k7}, ymm18, ymmword ptr [rip+64]
bw_01793:
  {evex} vpaddusb ymm17{k7}, ymm18, ymmword ptr [r12*4+64]
bw_01794:
  {evex} vpaddusb ymm17{k7}, ymm18, ymmword ptr [r13d+r12d*8+508]
bw_01795:
  {evex} vpaddusb ymm17{k7}, ymm18, ymmword ptr [rax]
bw_01796:
  {evex} vpaddusb zmm17{k7}, zmm18, zmmword ptr [rip+64]
bw_01797:
  {evex} vpaddusb zmm17{k7}, zmm18, zmmword ptr [r12*4+64]
bw_01798:
  {evex} vpaddusb zmm17{k7}, zmm18, zmmword ptr [r13d+r12d*8+508]
bw_01799:
  {evex} vpaddusb zmm17{k7}, zmm18, zmmword ptr [rax]
bw_01800:
  {evex} vpaddusw xmm17{k7}, xmm18, xmmword ptr [rip+64]
bw_01801:
  {evex} vpaddusw xmm17{k7}, xmm18, xmmword ptr [r12*4+64]
bw_01802:
  {evex} vpaddusw xmm17{k7}, xmm18, xmmword ptr [r13d+r12d*8+508]
bw_01803:
  {evex} vpaddusw xmm17{k7}, xmm18, xmmword ptr [rax]
bw_01804:
  {evex} vpaddusw ymm17{k7}, ymm18, ymmword ptr [rip+64]
bw_01805:
  {evex} vpaddusw ymm17{k7}, ymm18, ymmword ptr [r12*4+64]
bw_01806:
  {evex} vpaddusw ymm17{k7}, ymm18, ymmword ptr [r13d+r12d*8+508]
bw_01807:
  {evex} vpaddusw ymm17{k7}, ymm18, ymmword ptr [rax]
bw_01808:
  {evex} vpaddusw zmm17{k7}, zmm18, zmmword ptr [rip+64]
bw_01809:
  {evex} vpaddusw zmm17{k7}, zmm18, zmmword ptr [r12*4+64]
bw_01810:
  {evex} vpaddusw zmm17{k7}, zmm18, zmmword ptr [r13d+r12d*8+508]
bw_01811:
  {evex} vpaddusw zmm17{k7}, zmm18, zmmword ptr [rax]
bw_01812:
  {evex} vpsubsb xmm17{k7}, xmm18, xmmword ptr [rip+64]
bw_01813:
  {evex} vpsubsb xmm17{k7}, xmm18, xmmword ptr [r12*4+64]
bw_01814:
  {evex} vpsubsb xmm17{k7}, xmm18, xmmword ptr [r13d+r12d*8+508]
bw_01815:
  {evex} vpsubsb xmm17{k7}, xmm18, xmmword ptr [rax]
bw_01816:
  {evex} vpsubsb ymm17{k7}, ymm18, ymmword ptr [rip+64]
bw_01817:
  {evex} vpsubsb ymm17{k7}, ymm18, ymmword ptr [r12*4+64]
bw_01818:
  {evex} vpsubsb ymm17{k7}, ymm18, ymmword ptr [r13d+r12d*8+508]
bw_01819:
  {evex} vpsubsb ymm17{k7}, ymm18, ymmword ptr [rax]
bw_01820:
  {evex} vpsubsb zmm17{k7}, zmm18, zmmword ptr [rip+64]
bw_01821:
  {evex} vpsubsb zmm17{k7}, zmm18, zmmword ptr [r12*4+64]
bw_01822:
  {evex} vpsubsb zmm17{k7}, zmm18, zmmword ptr [r13d+r12d*8+508]
bw_01823:
  {evex} vpsubsb zmm17{k7}, zmm18, zmmword ptr [rax]
bw_01824:
  {evex} vpsubsw xmm17{k7}, xmm18, xmmword ptr [rip+64]
bw_01825:
  {evex} vpsubsw xmm17{k7}, xmm18, xmmword ptr [r12*4+64]
bw_01826:
  {evex} vpsubsw xmm17{k7}, xmm18, xmmword ptr [r13d+r12d*8+508]
bw_01827:
  {evex} vpsubsw xmm17{k7}, xmm18, xmmword ptr [rax]
bw_01828:
  {evex} vpsubsw ymm17{k7}, ymm18, ymmword ptr [rip+64]
bw_01829:
  {evex} vpsubsw ymm17{k7}, ymm18, ymmword ptr [r12*4+64]
bw_01830:
  {evex} vpsubsw ymm17{k7}, ymm18, ymmword ptr [r13d+r12d*8+508]
bw_01831:
  {evex} vpsubsw ymm17{k7}, ymm18, ymmword ptr [rax]
bw_01832:
  {evex} vpsubsw zmm17{k7}, zmm18, zmmword ptr [rip+64]
bw_01833:
  {evex} vpsubsw zmm17{k7}, zmm18, zmmword ptr [r12*4+64]
bw_01834:
  {evex} vpsubsw zmm17{k7}, zmm18, zmmword ptr [r13d+r12d*8+508]
bw_01835:
  {evex} vpsubsw zmm17{k7}, zmm18, zmmword ptr [rax]
bw_01836:
  {evex} vpsubusb xmm17{k7}, xmm18, xmmword ptr [rip+64]
bw_01837:
  {evex} vpsubusb xmm17{k7}, xmm18, xmmword ptr [r12*4+64]
bw_01838:
  {evex} vpsubusb xmm17{k7}, xmm18, xmmword ptr [r13d+r12d*8+508]
bw_01839:
  {evex} vpsubusb xmm17{k7}, xmm18, xmmword ptr [rax]
bw_01840:
  {evex} vpsubusb ymm17{k7}, ymm18, ymmword ptr [rip+64]
bw_01841:
  {evex} vpsubusb ymm17{k7}, ymm18, ymmword ptr [r12*4+64]
bw_01842:
  {evex} vpsubusb ymm17{k7}, ymm18, ymmword ptr [r13d+r12d*8+508]
bw_01843:
  {evex} vpsubusb ymm17{k7}, ymm18, ymmword ptr [rax]
bw_01844:
  {evex} vpsubusb zmm17{k7}, zmm18, zmmword ptr [rip+64]
bw_01845:
  {evex} vpsubusb zmm17{k7}, zmm18, zmmword ptr [r12*4+64]
bw_01846:
  {evex} vpsubusb zmm17{k7}, zmm18, zmmword ptr [r13d+r12d*8+508]
bw_01847:
  {evex} vpsubusb zmm17{k7}, zmm18, zmmword ptr [rax]
bw_01848:
  {evex} vpsubusw xmm17{k7}, xmm18, xmmword ptr [rip+64]
bw_01849:
  {evex} vpsubusw xmm17{k7}, xmm18, xmmword ptr [r12*4+64]
bw_01850:
  {evex} vpsubusw xmm17{k7}, xmm18, xmmword ptr [r13d+r12d*8+508]
bw_01851:
  {evex} vpsubusw xmm17{k7}, xmm18, xmmword ptr [rax]
bw_01852:
  {evex} vpsubusw ymm17{k7}, ymm18, ymmword ptr [rip+64]
bw_01853:
  {evex} vpsubusw ymm17{k7}, ymm18, ymmword ptr [r12*4+64]
bw_01854:
  {evex} vpsubusw ymm17{k7}, ymm18, ymmword ptr [r13d+r12d*8+508]
bw_01855:
  {evex} vpsubusw ymm17{k7}, ymm18, ymmword ptr [rax]
bw_01856:
  {evex} vpsubusw zmm17{k7}, zmm18, zmmword ptr [rip+64]
bw_01857:
  {evex} vpsubusw zmm17{k7}, zmm18, zmmword ptr [r12*4+64]
bw_01858:
  {evex} vpsubusw zmm17{k7}, zmm18, zmmword ptr [r13d+r12d*8+508]
bw_01859:
  {evex} vpsubusw zmm17{k7}, zmm18, zmmword ptr [rax]
bw_01860:
  {evex} vpavgb xmm17{k7}, xmm18, xmmword ptr [rip+64]
bw_01861:
  {evex} vpavgb xmm17{k7}, xmm18, xmmword ptr [r12*4+64]
bw_01862:
  {evex} vpavgb xmm17{k7}, xmm18, xmmword ptr [r13d+r12d*8+508]
bw_01863:
  {evex} vpavgb xmm17{k7}, xmm18, xmmword ptr [rax]
bw_01864:
  {evex} vpavgb ymm17{k7}, ymm18, ymmword ptr [rip+64]
bw_01865:
  {evex} vpavgb ymm17{k7}, ymm18, ymmword ptr [r12*4+64]
bw_01866:
  {evex} vpavgb ymm17{k7}, ymm18, ymmword ptr [r13d+r12d*8+508]
bw_01867:
  {evex} vpavgb ymm17{k7}, ymm18, ymmword ptr [rax]
bw_01868:
  {evex} vpavgb zmm17{k7}, zmm18, zmmword ptr [rip+64]
bw_01869:
  {evex} vpavgb zmm17{k7}, zmm18, zmmword ptr [r12*4+64]
bw_01870:
  {evex} vpavgb zmm17{k7}, zmm18, zmmword ptr [r13d+r12d*8+508]
bw_01871:
  {evex} vpavgb zmm17{k7}, zmm18, zmmword ptr [rax]
bw_01872:
  {evex} vpavgw xmm17{k7}, xmm18, xmmword ptr [rip+64]
bw_01873:
  {evex} vpavgw xmm17{k7}, xmm18, xmmword ptr [r12*4+64]
bw_01874:
  {evex} vpavgw xmm17{k7}, xmm18, xmmword ptr [r13d+r12d*8+508]
bw_01875:
  {evex} vpavgw xmm17{k7}, xmm18, xmmword ptr [rax]
bw_01876:
  {evex} vpavgw ymm17{k7}, ymm18, ymmword ptr [rip+64]
bw_01877:
  {evex} vpavgw ymm17{k7}, ymm18, ymmword ptr [r12*4+64]
bw_01878:
  {evex} vpavgw ymm17{k7}, ymm18, ymmword ptr [r13d+r12d*8+508]
bw_01879:
  {evex} vpavgw ymm17{k7}, ymm18, ymmword ptr [rax]
bw_01880:
  {evex} vpavgw zmm17{k7}, zmm18, zmmword ptr [rip+64]
bw_01881:
  {evex} vpavgw zmm17{k7}, zmm18, zmmword ptr [r12*4+64]
bw_01882:
  {evex} vpavgw zmm17{k7}, zmm18, zmmword ptr [r13d+r12d*8+508]
bw_01883:
  {evex} vpavgw zmm17{k7}, zmm18, zmmword ptr [rax]
bw_01884:
  {evex} vpminsb xmm17{k7}, xmm18, xmmword ptr [rip+64]
bw_01885:
  {evex} vpminsb xmm17{k7}, xmm18, xmmword ptr [r12*4+64]
bw_01886:
  {evex} vpminsb xmm17{k7}, xmm18, xmmword ptr [r13d+r12d*8+508]
bw_01887:
  {evex} vpminsb xmm17{k7}, xmm18, xmmword ptr [rax]
bw_01888:
  {evex} vpminsb ymm17{k7}, ymm18, ymmword ptr [rip+64]
bw_01889:
  {evex} vpminsb ymm17{k7}, ymm18, ymmword ptr [r12*4+64]
bw_01890:
  {evex} vpminsb ymm17{k7}, ymm18, ymmword ptr [r13d+r12d*8+508]
bw_01891:
  {evex} vpminsb ymm17{k7}, ymm18, ymmword ptr [rax]
bw_01892:
  {evex} vpminsb zmm17{k7}, zmm18, zmmword ptr [rip+64]
bw_01893:
  {evex} vpminsb zmm17{k7}, zmm18, zmmword ptr [r12*4+64]
bw_01894:
  {evex} vpminsb zmm17{k7}, zmm18, zmmword ptr [r13d+r12d*8+508]
bw_01895:
  {evex} vpminsb zmm17{k7}, zmm18, zmmword ptr [rax]
bw_01896:
  {evex} vpminsw xmm17{k7}, xmm18, xmmword ptr [rip+64]
bw_01897:
  {evex} vpminsw xmm17{k7}, xmm18, xmmword ptr [r12*4+64]
bw_01898:
  {evex} vpminsw xmm17{k7}, xmm18, xmmword ptr [r13d+r12d*8+508]
bw_01899:
  {evex} vpminsw xmm17{k7}, xmm18, xmmword ptr [rax]
bw_01900:
  {evex} vpminsw ymm17{k7}, ymm18, ymmword ptr [rip+64]
bw_01901:
  {evex} vpminsw ymm17{k7}, ymm18, ymmword ptr [r12*4+64]
bw_01902:
  {evex} vpminsw ymm17{k7}, ymm18, ymmword ptr [r13d+r12d*8+508]
bw_01903:
  {evex} vpminsw ymm17{k7}, ymm18, ymmword ptr [rax]
bw_01904:
  {evex} vpminsw zmm17{k7}, zmm18, zmmword ptr [rip+64]
bw_01905:
  {evex} vpminsw zmm17{k7}, zmm18, zmmword ptr [r12*4+64]
bw_01906:
  {evex} vpminsw zmm17{k7}, zmm18, zmmword ptr [r13d+r12d*8+508]
bw_01907:
  {evex} vpminsw zmm17{k7}, zmm18, zmmword ptr [rax]
bw_01908:
  {evex} vpminub xmm17{k7}, xmm18, xmmword ptr [rip+64]
bw_01909:
  {evex} vpminub xmm17{k7}, xmm18, xmmword ptr [r12*4+64]
bw_01910:
  {evex} vpminub xmm17{k7}, xmm18, xmmword ptr [r13d+r12d*8+508]
bw_01911:
  {evex} vpminub xmm17{k7}, xmm18, xmmword ptr [rax]
bw_01912:
  {evex} vpminub ymm17{k7}, ymm18, ymmword ptr [rip+64]
bw_01913:
  {evex} vpminub ymm17{k7}, ymm18, ymmword ptr [r12*4+64]
bw_01914:
  {evex} vpminub ymm17{k7}, ymm18, ymmword ptr [r13d+r12d*8+508]
bw_01915:
  {evex} vpminub ymm17{k7}, ymm18, ymmword ptr [rax]
bw_01916:
  {evex} vpminub zmm17{k7}, zmm18, zmmword ptr [rip+64]
bw_01917:
  {evex} vpminub zmm17{k7}, zmm18, zmmword ptr [r12*4+64]
bw_01918:
  {evex} vpminub zmm17{k7}, zmm18, zmmword ptr [r13d+r12d*8+508]
bw_01919:
  {evex} vpminub zmm17{k7}, zmm18, zmmword ptr [rax]
bw_01920:
  {evex} vpminuw xmm17{k7}, xmm18, xmmword ptr [rip+64]
bw_01921:
  {evex} vpminuw xmm17{k7}, xmm18, xmmword ptr [r12*4+64]
bw_01922:
  {evex} vpminuw xmm17{k7}, xmm18, xmmword ptr [r13d+r12d*8+508]
bw_01923:
  {evex} vpminuw xmm17{k7}, xmm18, xmmword ptr [rax]
bw_01924:
  {evex} vpminuw ymm17{k7}, ymm18, ymmword ptr [rip+64]
bw_01925:
  {evex} vpminuw ymm17{k7}, ymm18, ymmword ptr [r12*4+64]
bw_01926:
  {evex} vpminuw ymm17{k7}, ymm18, ymmword ptr [r13d+r12d*8+508]
bw_01927:
  {evex} vpminuw ymm17{k7}, ymm18, ymmword ptr [rax]
bw_01928:
  {evex} vpminuw zmm17{k7}, zmm18, zmmword ptr [rip+64]
bw_01929:
  {evex} vpminuw zmm17{k7}, zmm18, zmmword ptr [r12*4+64]
bw_01930:
  {evex} vpminuw zmm17{k7}, zmm18, zmmword ptr [r13d+r12d*8+508]
bw_01931:
  {evex} vpminuw zmm17{k7}, zmm18, zmmword ptr [rax]
bw_01932:
  {evex} vpmaxsb xmm17{k7}, xmm18, xmmword ptr [rip+64]
bw_01933:
  {evex} vpmaxsb xmm17{k7}, xmm18, xmmword ptr [r12*4+64]
bw_01934:
  {evex} vpmaxsb xmm17{k7}, xmm18, xmmword ptr [r13d+r12d*8+508]
bw_01935:
  {evex} vpmaxsb xmm17{k7}, xmm18, xmmword ptr [rax]
bw_01936:
  {evex} vpmaxsb ymm17{k7}, ymm18, ymmword ptr [rip+64]
bw_01937:
  {evex} vpmaxsb ymm17{k7}, ymm18, ymmword ptr [r12*4+64]
bw_01938:
  {evex} vpmaxsb ymm17{k7}, ymm18, ymmword ptr [r13d+r12d*8+508]
bw_01939:
  {evex} vpmaxsb ymm17{k7}, ymm18, ymmword ptr [rax]
bw_01940:
  {evex} vpmaxsb zmm17{k7}, zmm18, zmmword ptr [rip+64]
bw_01941:
  {evex} vpmaxsb zmm17{k7}, zmm18, zmmword ptr [r12*4+64]
bw_01942:
  {evex} vpmaxsb zmm17{k7}, zmm18, zmmword ptr [r13d+r12d*8+508]
bw_01943:
  {evex} vpmaxsb zmm17{k7}, zmm18, zmmword ptr [rax]
bw_01944:
  {evex} vpmaxsw xmm17{k7}, xmm18, xmmword ptr [rip+64]
bw_01945:
  {evex} vpmaxsw xmm17{k7}, xmm18, xmmword ptr [r12*4+64]
bw_01946:
  {evex} vpmaxsw xmm17{k7}, xmm18, xmmword ptr [r13d+r12d*8+508]
bw_01947:
  {evex} vpmaxsw xmm17{k7}, xmm18, xmmword ptr [rax]
bw_01948:
  {evex} vpmaxsw ymm17{k7}, ymm18, ymmword ptr [rip+64]
bw_01949:
  {evex} vpmaxsw ymm17{k7}, ymm18, ymmword ptr [r12*4+64]
bw_01950:
  {evex} vpmaxsw ymm17{k7}, ymm18, ymmword ptr [r13d+r12d*8+508]
bw_01951:
  {evex} vpmaxsw ymm17{k7}, ymm18, ymmword ptr [rax]
bw_01952:
  {evex} vpmaxsw zmm17{k7}, zmm18, zmmword ptr [rip+64]
bw_01953:
  {evex} vpmaxsw zmm17{k7}, zmm18, zmmword ptr [r12*4+64]
bw_01954:
  {evex} vpmaxsw zmm17{k7}, zmm18, zmmword ptr [r13d+r12d*8+508]
bw_01955:
  {evex} vpmaxsw zmm17{k7}, zmm18, zmmword ptr [rax]
bw_01956:
  {evex} vpmaxub xmm17{k7}, xmm18, xmmword ptr [rip+64]
bw_01957:
  {evex} vpmaxub xmm17{k7}, xmm18, xmmword ptr [r12*4+64]
bw_01958:
  {evex} vpmaxub xmm17{k7}, xmm18, xmmword ptr [r13d+r12d*8+508]
bw_01959:
  {evex} vpmaxub xmm17{k7}, xmm18, xmmword ptr [rax]
bw_01960:
  {evex} vpmaxub ymm17{k7}, ymm18, ymmword ptr [rip+64]
bw_01961:
  {evex} vpmaxub ymm17{k7}, ymm18, ymmword ptr [r12*4+64]
bw_01962:
  {evex} vpmaxub ymm17{k7}, ymm18, ymmword ptr [r13d+r12d*8+508]
bw_01963:
  {evex} vpmaxub ymm17{k7}, ymm18, ymmword ptr [rax]
bw_01964:
  {evex} vpmaxub zmm17{k7}, zmm18, zmmword ptr [rip+64]
bw_01965:
  {evex} vpmaxub zmm17{k7}, zmm18, zmmword ptr [r12*4+64]
bw_01966:
  {evex} vpmaxub zmm17{k7}, zmm18, zmmword ptr [r13d+r12d*8+508]
bw_01967:
  {evex} vpmaxub zmm17{k7}, zmm18, zmmword ptr [rax]
bw_01968:
  {evex} vpmaxuw xmm17{k7}, xmm18, xmmword ptr [rip+64]
bw_01969:
  {evex} vpmaxuw xmm17{k7}, xmm18, xmmword ptr [r12*4+64]
bw_01970:
  {evex} vpmaxuw xmm17{k7}, xmm18, xmmword ptr [r13d+r12d*8+508]
bw_01971:
  {evex} vpmaxuw xmm17{k7}, xmm18, xmmword ptr [rax]
bw_01972:
  {evex} vpmaxuw ymm17{k7}, ymm18, ymmword ptr [rip+64]
bw_01973:
  {evex} vpmaxuw ymm17{k7}, ymm18, ymmword ptr [r12*4+64]
bw_01974:
  {evex} vpmaxuw ymm17{k7}, ymm18, ymmword ptr [r13d+r12d*8+508]
bw_01975:
  {evex} vpmaxuw ymm17{k7}, ymm18, ymmword ptr [rax]
bw_01976:
  {evex} vpmaxuw zmm17{k7}, zmm18, zmmword ptr [rip+64]
bw_01977:
  {evex} vpmaxuw zmm17{k7}, zmm18, zmmword ptr [r12*4+64]
bw_01978:
  {evex} vpmaxuw zmm17{k7}, zmm18, zmmword ptr [r13d+r12d*8+508]
bw_01979:
  {evex} vpmaxuw zmm17{k7}, zmm18, zmmword ptr [rax]
bw_01980:
  {evex} vpaddb xmm0{k1}, xmm0, xmm0
bw_01981:
  {evex} vpaddb xmm31{k1}, xmm31, xmm31
bw_01982:
  {evex} vpaddb xmm17{k1}, xmm17, xmm2
bw_01983:
  {evex} vpaddb xmm17{k1}, xmm2, xmm17
bw_01984:
  {evex} vpaddb ymm0{k1}, ymm0, ymm0
bw_01985:
  {evex} vpaddb ymm31{k1}, ymm31, ymm31
bw_01986:
  {evex} vpaddb ymm17{k1}, ymm17, ymm2
bw_01987:
  {evex} vpaddb ymm17{k1}, ymm2, ymm17
bw_01988:
  {evex} vpaddb zmm0{k1}, zmm0, zmm0
bw_01989:
  {evex} vpaddb zmm31{k1}, zmm31, zmm31
bw_01990:
  {evex} vpaddb zmm17{k1}, zmm17, zmm2
bw_01991:
  {evex} vpaddb zmm17{k1}, zmm2, zmm17
bw_01992:
  {evex} vpaddw xmm0{k1}, xmm0, xmm0
bw_01993:
  {evex} vpaddw xmm31{k1}, xmm31, xmm31
bw_01994:
  {evex} vpaddw xmm17{k1}, xmm17, xmm2
bw_01995:
  {evex} vpaddw xmm17{k1}, xmm2, xmm17
bw_01996:
  {evex} vpaddw ymm0{k1}, ymm0, ymm0
bw_01997:
  {evex} vpaddw ymm31{k1}, ymm31, ymm31
bw_01998:
  {evex} vpaddw ymm17{k1}, ymm17, ymm2
bw_01999:
  {evex} vpaddw ymm17{k1}, ymm2, ymm17
bw_02000:
  {evex} vpaddw zmm0{k1}, zmm0, zmm0
bw_02001:
  {evex} vpaddw zmm31{k1}, zmm31, zmm31
bw_02002:
  {evex} vpaddw zmm17{k1}, zmm17, zmm2
bw_02003:
  {evex} vpaddw zmm17{k1}, zmm2, zmm17
bw_02004:
  {evex} vpsubb xmm0{k1}, xmm0, xmm0
bw_02005:
  {evex} vpsubb xmm31{k1}, xmm31, xmm31
bw_02006:
  {evex} vpsubb xmm17{k1}, xmm17, xmm2
bw_02007:
  {evex} vpsubb xmm17{k1}, xmm2, xmm17
bw_02008:
  {evex} vpsubb ymm0{k1}, ymm0, ymm0
bw_02009:
  {evex} vpsubb ymm31{k1}, ymm31, ymm31
bw_02010:
  {evex} vpsubb ymm17{k1}, ymm17, ymm2
bw_02011:
  {evex} vpsubb ymm17{k1}, ymm2, ymm17
bw_02012:
  {evex} vpsubb zmm0{k1}, zmm0, zmm0
bw_02013:
  {evex} vpsubb zmm31{k1}, zmm31, zmm31
bw_02014:
  {evex} vpsubb zmm17{k1}, zmm17, zmm2
bw_02015:
  {evex} vpsubb zmm17{k1}, zmm2, zmm17
bw_02016:
  {evex} vpsubw xmm0{k1}, xmm0, xmm0
bw_02017:
  {evex} vpsubw xmm31{k1}, xmm31, xmm31
bw_02018:
  {evex} vpsubw xmm17{k1}, xmm17, xmm2
bw_02019:
  {evex} vpsubw xmm17{k1}, xmm2, xmm17
bw_02020:
  {evex} vpsubw ymm0{k1}, ymm0, ymm0
bw_02021:
  {evex} vpsubw ymm31{k1}, ymm31, ymm31
bw_02022:
  {evex} vpsubw ymm17{k1}, ymm17, ymm2
bw_02023:
  {evex} vpsubw ymm17{k1}, ymm2, ymm17
bw_02024:
  {evex} vpsubw zmm0{k1}, zmm0, zmm0
bw_02025:
  {evex} vpsubw zmm31{k1}, zmm31, zmm31
bw_02026:
  {evex} vpsubw zmm17{k1}, zmm17, zmm2
bw_02027:
  {evex} vpsubw zmm17{k1}, zmm2, zmm17
bw_02028:
  {evex} vpaddsb xmm0{k1}, xmm0, xmm0
bw_02029:
  {evex} vpaddsb xmm31{k1}, xmm31, xmm31
bw_02030:
  {evex} vpaddsb xmm17{k1}, xmm17, xmm2
bw_02031:
  {evex} vpaddsb xmm17{k1}, xmm2, xmm17
bw_02032:
  {evex} vpaddsb ymm0{k1}, ymm0, ymm0
bw_02033:
  {evex} vpaddsb ymm31{k1}, ymm31, ymm31
bw_02034:
  {evex} vpaddsb ymm17{k1}, ymm17, ymm2
bw_02035:
  {evex} vpaddsb ymm17{k1}, ymm2, ymm17
bw_02036:
  {evex} vpaddsb zmm0{k1}, zmm0, zmm0
bw_02037:
  {evex} vpaddsb zmm31{k1}, zmm31, zmm31
bw_02038:
  {evex} vpaddsb zmm17{k1}, zmm17, zmm2
bw_02039:
  {evex} vpaddsb zmm17{k1}, zmm2, zmm17
bw_02040:
  {evex} vpaddsw xmm0{k1}, xmm0, xmm0
bw_02041:
  {evex} vpaddsw xmm31{k1}, xmm31, xmm31
bw_02042:
  {evex} vpaddsw xmm17{k1}, xmm17, xmm2
bw_02043:
  {evex} vpaddsw xmm17{k1}, xmm2, xmm17
bw_02044:
  {evex} vpaddsw ymm0{k1}, ymm0, ymm0
bw_02045:
  {evex} vpaddsw ymm31{k1}, ymm31, ymm31
bw_02046:
  {evex} vpaddsw ymm17{k1}, ymm17, ymm2
bw_02047:
  {evex} vpaddsw ymm17{k1}, ymm2, ymm17
bw_02048:
  {evex} vpaddsw zmm0{k1}, zmm0, zmm0
bw_02049:
  {evex} vpaddsw zmm31{k1}, zmm31, zmm31
bw_02050:
  {evex} vpaddsw zmm17{k1}, zmm17, zmm2
bw_02051:
  {evex} vpaddsw zmm17{k1}, zmm2, zmm17
bw_02052:
  {evex} vpaddusb xmm0{k1}, xmm0, xmm0
bw_02053:
  {evex} vpaddusb xmm31{k1}, xmm31, xmm31
bw_02054:
  {evex} vpaddusb xmm17{k1}, xmm17, xmm2
bw_02055:
  {evex} vpaddusb xmm17{k1}, xmm2, xmm17
bw_02056:
  {evex} vpaddusb ymm0{k1}, ymm0, ymm0
bw_02057:
  {evex} vpaddusb ymm31{k1}, ymm31, ymm31
bw_02058:
  {evex} vpaddusb ymm17{k1}, ymm17, ymm2
bw_02059:
  {evex} vpaddusb ymm17{k1}, ymm2, ymm17
bw_02060:
  {evex} vpaddusb zmm0{k1}, zmm0, zmm0
bw_02061:
  {evex} vpaddusb zmm31{k1}, zmm31, zmm31
bw_02062:
  {evex} vpaddusb zmm17{k1}, zmm17, zmm2
bw_02063:
  {evex} vpaddusb zmm17{k1}, zmm2, zmm17
bw_02064:
  {evex} vpaddusw xmm0{k1}, xmm0, xmm0
bw_02065:
  {evex} vpaddusw xmm31{k1}, xmm31, xmm31
bw_02066:
  {evex} vpaddusw xmm17{k1}, xmm17, xmm2
bw_02067:
  {evex} vpaddusw xmm17{k1}, xmm2, xmm17
bw_02068:
  {evex} vpaddusw ymm0{k1}, ymm0, ymm0
bw_02069:
  {evex} vpaddusw ymm31{k1}, ymm31, ymm31
bw_02070:
  {evex} vpaddusw ymm17{k1}, ymm17, ymm2
bw_02071:
  {evex} vpaddusw ymm17{k1}, ymm2, ymm17
bw_02072:
  {evex} vpaddusw zmm0{k1}, zmm0, zmm0
bw_02073:
  {evex} vpaddusw zmm31{k1}, zmm31, zmm31
bw_02074:
  {evex} vpaddusw zmm17{k1}, zmm17, zmm2
bw_02075:
  {evex} vpaddusw zmm17{k1}, zmm2, zmm17
bw_02076:
  {evex} vpsubsb xmm0{k1}, xmm0, xmm0
bw_02077:
  {evex} vpsubsb xmm31{k1}, xmm31, xmm31
bw_02078:
  {evex} vpsubsb xmm17{k1}, xmm17, xmm2
bw_02079:
  {evex} vpsubsb xmm17{k1}, xmm2, xmm17
bw_02080:
  {evex} vpsubsb ymm0{k1}, ymm0, ymm0
bw_02081:
  {evex} vpsubsb ymm31{k1}, ymm31, ymm31
bw_02082:
  {evex} vpsubsb ymm17{k1}, ymm17, ymm2
bw_02083:
  {evex} vpsubsb ymm17{k1}, ymm2, ymm17
bw_02084:
  {evex} vpsubsb zmm0{k1}, zmm0, zmm0
bw_02085:
  {evex} vpsubsb zmm31{k1}, zmm31, zmm31
bw_02086:
  {evex} vpsubsb zmm17{k1}, zmm17, zmm2
bw_02087:
  {evex} vpsubsb zmm17{k1}, zmm2, zmm17
bw_02088:
  {evex} vpsubsw xmm0{k1}, xmm0, xmm0
bw_02089:
  {evex} vpsubsw xmm31{k1}, xmm31, xmm31
bw_02090:
  {evex} vpsubsw xmm17{k1}, xmm17, xmm2
bw_02091:
  {evex} vpsubsw xmm17{k1}, xmm2, xmm17
bw_02092:
  {evex} vpsubsw ymm0{k1}, ymm0, ymm0
bw_02093:
  {evex} vpsubsw ymm31{k1}, ymm31, ymm31
bw_02094:
  {evex} vpsubsw ymm17{k1}, ymm17, ymm2
bw_02095:
  {evex} vpsubsw ymm17{k1}, ymm2, ymm17
bw_02096:
  {evex} vpsubsw zmm0{k1}, zmm0, zmm0
bw_02097:
  {evex} vpsubsw zmm31{k1}, zmm31, zmm31
bw_02098:
  {evex} vpsubsw zmm17{k1}, zmm17, zmm2
bw_02099:
  {evex} vpsubsw zmm17{k1}, zmm2, zmm17
bw_02100:
  {evex} vpsubusb xmm0{k1}, xmm0, xmm0
bw_02101:
  {evex} vpsubusb xmm31{k1}, xmm31, xmm31
bw_02102:
  {evex} vpsubusb xmm17{k1}, xmm17, xmm2
bw_02103:
  {evex} vpsubusb xmm17{k1}, xmm2, xmm17
bw_02104:
  {evex} vpsubusb ymm0{k1}, ymm0, ymm0
bw_02105:
  {evex} vpsubusb ymm31{k1}, ymm31, ymm31
bw_02106:
  {evex} vpsubusb ymm17{k1}, ymm17, ymm2
bw_02107:
  {evex} vpsubusb ymm17{k1}, ymm2, ymm17
bw_02108:
  {evex} vpsubusb zmm0{k1}, zmm0, zmm0
bw_02109:
  {evex} vpsubusb zmm31{k1}, zmm31, zmm31
bw_02110:
  {evex} vpsubusb zmm17{k1}, zmm17, zmm2
bw_02111:
  {evex} vpsubusb zmm17{k1}, zmm2, zmm17
bw_02112:
  {evex} vpsubusw xmm0{k1}, xmm0, xmm0
bw_02113:
  {evex} vpsubusw xmm31{k1}, xmm31, xmm31
bw_02114:
  {evex} vpsubusw xmm17{k1}, xmm17, xmm2
bw_02115:
  {evex} vpsubusw xmm17{k1}, xmm2, xmm17
bw_02116:
  {evex} vpsubusw ymm0{k1}, ymm0, ymm0
bw_02117:
  {evex} vpsubusw ymm31{k1}, ymm31, ymm31
bw_02118:
  {evex} vpsubusw ymm17{k1}, ymm17, ymm2
bw_02119:
  {evex} vpsubusw ymm17{k1}, ymm2, ymm17
bw_02120:
  {evex} vpsubusw zmm0{k1}, zmm0, zmm0
bw_02121:
  {evex} vpsubusw zmm31{k1}, zmm31, zmm31
bw_02122:
  {evex} vpsubusw zmm17{k1}, zmm17, zmm2
bw_02123:
  {evex} vpsubusw zmm17{k1}, zmm2, zmm17
bw_02124:
  {evex} vpavgb xmm0{k1}, xmm0, xmm0
bw_02125:
  {evex} vpavgb xmm31{k1}, xmm31, xmm31
bw_02126:
  {evex} vpavgb xmm17{k1}, xmm17, xmm2
bw_02127:
  {evex} vpavgb xmm17{k1}, xmm2, xmm17
bw_02128:
  {evex} vpavgb ymm0{k1}, ymm0, ymm0
bw_02129:
  {evex} vpavgb ymm31{k1}, ymm31, ymm31
bw_02130:
  {evex} vpavgb ymm17{k1}, ymm17, ymm2
bw_02131:
  {evex} vpavgb ymm17{k1}, ymm2, ymm17
bw_02132:
  {evex} vpavgb zmm0{k1}, zmm0, zmm0
bw_02133:
  {evex} vpavgb zmm31{k1}, zmm31, zmm31
bw_02134:
  {evex} vpavgb zmm17{k1}, zmm17, zmm2
bw_02135:
  {evex} vpavgb zmm17{k1}, zmm2, zmm17
bw_02136:
  {evex} vpavgw xmm0{k1}, xmm0, xmm0
bw_02137:
  {evex} vpavgw xmm31{k1}, xmm31, xmm31
bw_02138:
  {evex} vpavgw xmm17{k1}, xmm17, xmm2
bw_02139:
  {evex} vpavgw xmm17{k1}, xmm2, xmm17
bw_02140:
  {evex} vpavgw ymm0{k1}, ymm0, ymm0
bw_02141:
  {evex} vpavgw ymm31{k1}, ymm31, ymm31
bw_02142:
  {evex} vpavgw ymm17{k1}, ymm17, ymm2
bw_02143:
  {evex} vpavgw ymm17{k1}, ymm2, ymm17
bw_02144:
  {evex} vpavgw zmm0{k1}, zmm0, zmm0
bw_02145:
  {evex} vpavgw zmm31{k1}, zmm31, zmm31
bw_02146:
  {evex} vpavgw zmm17{k1}, zmm17, zmm2
bw_02147:
  {evex} vpavgw zmm17{k1}, zmm2, zmm17
bw_02148:
  {evex} vpminsb xmm0{k1}, xmm0, xmm0
bw_02149:
  {evex} vpminsb xmm31{k1}, xmm31, xmm31
bw_02150:
  {evex} vpminsb xmm17{k1}, xmm17, xmm2
bw_02151:
  {evex} vpminsb xmm17{k1}, xmm2, xmm17
bw_02152:
  {evex} vpminsb ymm0{k1}, ymm0, ymm0
bw_02153:
  {evex} vpminsb ymm31{k1}, ymm31, ymm31
bw_02154:
  {evex} vpminsb ymm17{k1}, ymm17, ymm2
bw_02155:
  {evex} vpminsb ymm17{k1}, ymm2, ymm17
bw_02156:
  {evex} vpminsb zmm0{k1}, zmm0, zmm0
bw_02157:
  {evex} vpminsb zmm31{k1}, zmm31, zmm31
bw_02158:
  {evex} vpminsb zmm17{k1}, zmm17, zmm2
bw_02159:
  {evex} vpminsb zmm17{k1}, zmm2, zmm17
bw_02160:
  {evex} vpminsw xmm0{k1}, xmm0, xmm0
bw_02161:
  {evex} vpminsw xmm31{k1}, xmm31, xmm31
bw_02162:
  {evex} vpminsw xmm17{k1}, xmm17, xmm2
bw_02163:
  {evex} vpminsw xmm17{k1}, xmm2, xmm17
bw_02164:
  {evex} vpminsw ymm0{k1}, ymm0, ymm0
bw_02165:
  {evex} vpminsw ymm31{k1}, ymm31, ymm31
bw_02166:
  {evex} vpminsw ymm17{k1}, ymm17, ymm2
bw_02167:
  {evex} vpminsw ymm17{k1}, ymm2, ymm17
bw_02168:
  {evex} vpminsw zmm0{k1}, zmm0, zmm0
bw_02169:
  {evex} vpminsw zmm31{k1}, zmm31, zmm31
bw_02170:
  {evex} vpminsw zmm17{k1}, zmm17, zmm2
bw_02171:
  {evex} vpminsw zmm17{k1}, zmm2, zmm17
bw_02172:
  {evex} vpminub xmm0{k1}, xmm0, xmm0
bw_02173:
  {evex} vpminub xmm31{k1}, xmm31, xmm31
bw_02174:
  {evex} vpminub xmm17{k1}, xmm17, xmm2
bw_02175:
  {evex} vpminub xmm17{k1}, xmm2, xmm17
bw_02176:
  {evex} vpminub ymm0{k1}, ymm0, ymm0
bw_02177:
  {evex} vpminub ymm31{k1}, ymm31, ymm31
bw_02178:
  {evex} vpminub ymm17{k1}, ymm17, ymm2
bw_02179:
  {evex} vpminub ymm17{k1}, ymm2, ymm17
bw_02180:
  {evex} vpminub zmm0{k1}, zmm0, zmm0
bw_02181:
  {evex} vpminub zmm31{k1}, zmm31, zmm31
bw_02182:
  {evex} vpminub zmm17{k1}, zmm17, zmm2
bw_02183:
  {evex} vpminub zmm17{k1}, zmm2, zmm17
bw_02184:
  {evex} vpminuw xmm0{k1}, xmm0, xmm0
bw_02185:
  {evex} vpminuw xmm31{k1}, xmm31, xmm31
bw_02186:
  {evex} vpminuw xmm17{k1}, xmm17, xmm2
bw_02187:
  {evex} vpminuw xmm17{k1}, xmm2, xmm17
bw_02188:
  {evex} vpminuw ymm0{k1}, ymm0, ymm0
bw_02189:
  {evex} vpminuw ymm31{k1}, ymm31, ymm31
bw_02190:
  {evex} vpminuw ymm17{k1}, ymm17, ymm2
bw_02191:
  {evex} vpminuw ymm17{k1}, ymm2, ymm17
bw_02192:
  {evex} vpminuw zmm0{k1}, zmm0, zmm0
bw_02193:
  {evex} vpminuw zmm31{k1}, zmm31, zmm31
bw_02194:
  {evex} vpminuw zmm17{k1}, zmm17, zmm2
bw_02195:
  {evex} vpminuw zmm17{k1}, zmm2, zmm17
bw_02196:
  {evex} vpmaxsb xmm0{k1}, xmm0, xmm0
bw_02197:
  {evex} vpmaxsb xmm31{k1}, xmm31, xmm31
bw_02198:
  {evex} vpmaxsb xmm17{k1}, xmm17, xmm2
bw_02199:
  {evex} vpmaxsb xmm17{k1}, xmm2, xmm17
bw_02200:
  {evex} vpmaxsb ymm0{k1}, ymm0, ymm0
bw_02201:
  {evex} vpmaxsb ymm31{k1}, ymm31, ymm31
bw_02202:
  {evex} vpmaxsb ymm17{k1}, ymm17, ymm2
bw_02203:
  {evex} vpmaxsb ymm17{k1}, ymm2, ymm17
bw_02204:
  {evex} vpmaxsb zmm0{k1}, zmm0, zmm0
bw_02205:
  {evex} vpmaxsb zmm31{k1}, zmm31, zmm31
bw_02206:
  {evex} vpmaxsb zmm17{k1}, zmm17, zmm2
bw_02207:
  {evex} vpmaxsb zmm17{k1}, zmm2, zmm17
bw_02208:
  {evex} vpmaxsw xmm0{k1}, xmm0, xmm0
bw_02209:
  {evex} vpmaxsw xmm31{k1}, xmm31, xmm31
bw_02210:
  {evex} vpmaxsw xmm17{k1}, xmm17, xmm2
bw_02211:
  {evex} vpmaxsw xmm17{k1}, xmm2, xmm17
bw_02212:
  {evex} vpmaxsw ymm0{k1}, ymm0, ymm0
bw_02213:
  {evex} vpmaxsw ymm31{k1}, ymm31, ymm31
bw_02214:
  {evex} vpmaxsw ymm17{k1}, ymm17, ymm2
bw_02215:
  {evex} vpmaxsw ymm17{k1}, ymm2, ymm17
bw_02216:
  {evex} vpmaxsw zmm0{k1}, zmm0, zmm0
bw_02217:
  {evex} vpmaxsw zmm31{k1}, zmm31, zmm31
bw_02218:
  {evex} vpmaxsw zmm17{k1}, zmm17, zmm2
bw_02219:
  {evex} vpmaxsw zmm17{k1}, zmm2, zmm17
bw_02220:
  {evex} vpmaxub xmm0{k1}, xmm0, xmm0
bw_02221:
  {evex} vpmaxub xmm31{k1}, xmm31, xmm31
bw_02222:
  {evex} vpmaxub xmm17{k1}, xmm17, xmm2
bw_02223:
  {evex} vpmaxub xmm17{k1}, xmm2, xmm17
bw_02224:
  {evex} vpmaxub ymm0{k1}, ymm0, ymm0
bw_02225:
  {evex} vpmaxub ymm31{k1}, ymm31, ymm31
bw_02226:
  {evex} vpmaxub ymm17{k1}, ymm17, ymm2
bw_02227:
  {evex} vpmaxub ymm17{k1}, ymm2, ymm17
bw_02228:
  {evex} vpmaxub zmm0{k1}, zmm0, zmm0
bw_02229:
  {evex} vpmaxub zmm31{k1}, zmm31, zmm31
bw_02230:
  {evex} vpmaxub zmm17{k1}, zmm17, zmm2
bw_02231:
  {evex} vpmaxub zmm17{k1}, zmm2, zmm17
bw_02232:
  {evex} vpmaxuw xmm0{k1}, xmm0, xmm0
bw_02233:
  {evex} vpmaxuw xmm31{k1}, xmm31, xmm31
bw_02234:
  {evex} vpmaxuw xmm17{k1}, xmm17, xmm2
bw_02235:
  {evex} vpmaxuw xmm17{k1}, xmm2, xmm17
bw_02236:
  {evex} vpmaxuw ymm0{k1}, ymm0, ymm0
bw_02237:
  {evex} vpmaxuw ymm31{k1}, ymm31, ymm31
bw_02238:
  {evex} vpmaxuw ymm17{k1}, ymm17, ymm2
bw_02239:
  {evex} vpmaxuw ymm17{k1}, ymm2, ymm17
bw_02240:
  {evex} vpmaxuw zmm0{k1}, zmm0, zmm0
bw_02241:
  {evex} vpmaxuw zmm31{k1}, zmm31, zmm31
bw_02242:
  {evex} vpmaxuw zmm17{k1}, zmm17, zmm2
bw_02243:
  {evex} vpmaxuw zmm17{k1}, zmm2, zmm17
