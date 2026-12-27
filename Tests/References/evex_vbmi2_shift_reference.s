.intel_syntax noprefix
.text
vbmi2_shift_00000:
  {evex} vpshldw xmm17, xmm23, xmm31, 27
vbmi2_shift_00001:
  {evex} vpshldw xmm17, xmm23, xmmword ptr [r13+r12*4+64], 27
vbmi2_shift_00002:
  {evex} vpshldw ymm17, ymm23, ymm31, 27
vbmi2_shift_00003:
  {evex} vpshldw ymm17, ymm23, ymmword ptr [r13+r12*4+64], 27
vbmi2_shift_00004:
  {evex} vpshldw zmm17, zmm23, zmm31, 27
vbmi2_shift_00005:
  {evex} vpshldw zmm17, zmm23, zmmword ptr [r13+r12*4+64], 27
vbmi2_shift_00006:
  {evex} vpshldd xmm17, xmm23, xmm31, 27
vbmi2_shift_00007:
  {evex} vpshldd xmm17, xmm23, xmmword ptr [r13+r12*4+64], 27
vbmi2_shift_00008:
  {evex} vpshldd xmm17, xmm23, dword ptr [r13+r12*4+64]{1to4}, 27
vbmi2_shift_00009:
  {evex} vpshldd ymm17, ymm23, ymm31, 27
vbmi2_shift_00010:
  {evex} vpshldd ymm17, ymm23, ymmword ptr [r13+r12*4+64], 27
vbmi2_shift_00011:
  {evex} vpshldd ymm17, ymm23, dword ptr [r13+r12*4+64]{1to8}, 27
vbmi2_shift_00012:
  {evex} vpshldd zmm17, zmm23, zmm31, 27
vbmi2_shift_00013:
  {evex} vpshldd zmm17, zmm23, zmmword ptr [r13+r12*4+64], 27
vbmi2_shift_00014:
  {evex} vpshldd zmm17, zmm23, dword ptr [r13+r12*4+64]{1to16}, 27
vbmi2_shift_00015:
  {evex} vpshldq xmm17, xmm23, xmm31, 27
vbmi2_shift_00016:
  {evex} vpshldq xmm17, xmm23, xmmword ptr [r13+r12*4+64], 27
vbmi2_shift_00017:
  {evex} vpshldq xmm17, xmm23, qword ptr [r13+r12*4+64]{1to2}, 27
vbmi2_shift_00018:
  {evex} vpshldq ymm17, ymm23, ymm31, 27
vbmi2_shift_00019:
  {evex} vpshldq ymm17, ymm23, ymmword ptr [r13+r12*4+64], 27
vbmi2_shift_00020:
  {evex} vpshldq ymm17, ymm23, qword ptr [r13+r12*4+64]{1to4}, 27
vbmi2_shift_00021:
  {evex} vpshldq zmm17, zmm23, zmm31, 27
vbmi2_shift_00022:
  {evex} vpshldq zmm17, zmm23, zmmword ptr [r13+r12*4+64], 27
vbmi2_shift_00023:
  {evex} vpshldq zmm17, zmm23, qword ptr [r13+r12*4+64]{1to8}, 27
vbmi2_shift_00024:
  {evex} vpshrdw xmm17, xmm23, xmm31, 27
vbmi2_shift_00025:
  {evex} vpshrdw xmm17, xmm23, xmmword ptr [r13+r12*4+64], 27
vbmi2_shift_00026:
  {evex} vpshrdw ymm17, ymm23, ymm31, 27
vbmi2_shift_00027:
  {evex} vpshrdw ymm17, ymm23, ymmword ptr [r13+r12*4+64], 27
vbmi2_shift_00028:
  {evex} vpshrdw zmm17, zmm23, zmm31, 27
vbmi2_shift_00029:
  {evex} vpshrdw zmm17, zmm23, zmmword ptr [r13+r12*4+64], 27
vbmi2_shift_00030:
  {evex} vpshrdd xmm17, xmm23, xmm31, 27
vbmi2_shift_00031:
  {evex} vpshrdd xmm17, xmm23, xmmword ptr [r13+r12*4+64], 27
vbmi2_shift_00032:
  {evex} vpshrdd xmm17, xmm23, dword ptr [r13+r12*4+64]{1to4}, 27
vbmi2_shift_00033:
  {evex} vpshrdd ymm17, ymm23, ymm31, 27
vbmi2_shift_00034:
  {evex} vpshrdd ymm17, ymm23, ymmword ptr [r13+r12*4+64], 27
vbmi2_shift_00035:
  {evex} vpshrdd ymm17, ymm23, dword ptr [r13+r12*4+64]{1to8}, 27
vbmi2_shift_00036:
  {evex} vpshrdd zmm17, zmm23, zmm31, 27
vbmi2_shift_00037:
  {evex} vpshrdd zmm17, zmm23, zmmword ptr [r13+r12*4+64], 27
vbmi2_shift_00038:
  {evex} vpshrdd zmm17, zmm23, dword ptr [r13+r12*4+64]{1to16}, 27
vbmi2_shift_00039:
  {evex} vpshrdq xmm17, xmm23, xmm31, 27
vbmi2_shift_00040:
  {evex} vpshrdq xmm17, xmm23, xmmword ptr [r13+r12*4+64], 27
vbmi2_shift_00041:
  {evex} vpshrdq xmm17, xmm23, qword ptr [r13+r12*4+64]{1to2}, 27
vbmi2_shift_00042:
  {evex} vpshrdq ymm17, ymm23, ymm31, 27
vbmi2_shift_00043:
  {evex} vpshrdq ymm17, ymm23, ymmword ptr [r13+r12*4+64], 27
vbmi2_shift_00044:
  {evex} vpshrdq ymm17, ymm23, qword ptr [r13+r12*4+64]{1to4}, 27
vbmi2_shift_00045:
  {evex} vpshrdq zmm17, zmm23, zmm31, 27
vbmi2_shift_00046:
  {evex} vpshrdq zmm17, zmm23, zmmword ptr [r13+r12*4+64], 27
vbmi2_shift_00047:
  {evex} vpshrdq zmm17, zmm23, qword ptr [r13+r12*4+64]{1to8}, 27
vbmi2_shift_00048:
  {evex} vpshldvw xmm17, xmm23, xmm31
vbmi2_shift_00049:
  {evex} vpshldvw xmm17, xmm23, xmmword ptr [r13+r12*4+64]
vbmi2_shift_00050:
  {evex} vpshldvw ymm17, ymm23, ymm31
vbmi2_shift_00051:
  {evex} vpshldvw ymm17, ymm23, ymmword ptr [r13+r12*4+64]
vbmi2_shift_00052:
  {evex} vpshldvw zmm17, zmm23, zmm31
vbmi2_shift_00053:
  {evex} vpshldvw zmm17, zmm23, zmmword ptr [r13+r12*4+64]
vbmi2_shift_00054:
  {evex} vpshldvd xmm17, xmm23, xmm31
vbmi2_shift_00055:
  {evex} vpshldvd xmm17, xmm23, xmmword ptr [r13+r12*4+64]
vbmi2_shift_00056:
  {evex} vpshldvd xmm17, xmm23, dword ptr [r13+r12*4+64]{1to4}
vbmi2_shift_00057:
  {evex} vpshldvd ymm17, ymm23, ymm31
vbmi2_shift_00058:
  {evex} vpshldvd ymm17, ymm23, ymmword ptr [r13+r12*4+64]
vbmi2_shift_00059:
  {evex} vpshldvd ymm17, ymm23, dword ptr [r13+r12*4+64]{1to8}
vbmi2_shift_00060:
  {evex} vpshldvd zmm17, zmm23, zmm31
vbmi2_shift_00061:
  {evex} vpshldvd zmm17, zmm23, zmmword ptr [r13+r12*4+64]
vbmi2_shift_00062:
  {evex} vpshldvd zmm17, zmm23, dword ptr [r13+r12*4+64]{1to16}
vbmi2_shift_00063:
  {evex} vpshldvq xmm17, xmm23, xmm31
vbmi2_shift_00064:
  {evex} vpshldvq xmm17, xmm23, xmmword ptr [r13+r12*4+64]
vbmi2_shift_00065:
  {evex} vpshldvq xmm17, xmm23, qword ptr [r13+r12*4+64]{1to2}
vbmi2_shift_00066:
  {evex} vpshldvq ymm17, ymm23, ymm31
vbmi2_shift_00067:
  {evex} vpshldvq ymm17, ymm23, ymmword ptr [r13+r12*4+64]
vbmi2_shift_00068:
  {evex} vpshldvq ymm17, ymm23, qword ptr [r13+r12*4+64]{1to4}
vbmi2_shift_00069:
  {evex} vpshldvq zmm17, zmm23, zmm31
vbmi2_shift_00070:
  {evex} vpshldvq zmm17, zmm23, zmmword ptr [r13+r12*4+64]
vbmi2_shift_00071:
  {evex} vpshldvq zmm17, zmm23, qword ptr [r13+r12*4+64]{1to8}
vbmi2_shift_00072:
  {evex} vpshrdvw xmm17, xmm23, xmm31
vbmi2_shift_00073:
  {evex} vpshrdvw xmm17, xmm23, xmmword ptr [r13+r12*4+64]
vbmi2_shift_00074:
  {evex} vpshrdvw ymm17, ymm23, ymm31
vbmi2_shift_00075:
  {evex} vpshrdvw ymm17, ymm23, ymmword ptr [r13+r12*4+64]
vbmi2_shift_00076:
  {evex} vpshrdvw zmm17, zmm23, zmm31
vbmi2_shift_00077:
  {evex} vpshrdvw zmm17, zmm23, zmmword ptr [r13+r12*4+64]
vbmi2_shift_00078:
  {evex} vpshrdvd xmm17, xmm23, xmm31
vbmi2_shift_00079:
  {evex} vpshrdvd xmm17, xmm23, xmmword ptr [r13+r12*4+64]
vbmi2_shift_00080:
  {evex} vpshrdvd xmm17, xmm23, dword ptr [r13+r12*4+64]{1to4}
vbmi2_shift_00081:
  {evex} vpshrdvd ymm17, ymm23, ymm31
vbmi2_shift_00082:
  {evex} vpshrdvd ymm17, ymm23, ymmword ptr [r13+r12*4+64]
vbmi2_shift_00083:
  {evex} vpshrdvd ymm17, ymm23, dword ptr [r13+r12*4+64]{1to8}
vbmi2_shift_00084:
  {evex} vpshrdvd zmm17, zmm23, zmm31
vbmi2_shift_00085:
  {evex} vpshrdvd zmm17, zmm23, zmmword ptr [r13+r12*4+64]
vbmi2_shift_00086:
  {evex} vpshrdvd zmm17, zmm23, dword ptr [r13+r12*4+64]{1to16}
vbmi2_shift_00087:
  {evex} vpshrdvq xmm17, xmm23, xmm31
vbmi2_shift_00088:
  {evex} vpshrdvq xmm17, xmm23, xmmword ptr [r13+r12*4+64]
vbmi2_shift_00089:
  {evex} vpshrdvq xmm17, xmm23, qword ptr [r13+r12*4+64]{1to2}
vbmi2_shift_00090:
  {evex} vpshrdvq ymm17, ymm23, ymm31
vbmi2_shift_00091:
  {evex} vpshrdvq ymm17, ymm23, ymmword ptr [r13+r12*4+64]
vbmi2_shift_00092:
  {evex} vpshrdvq ymm17, ymm23, qword ptr [r13+r12*4+64]{1to4}
vbmi2_shift_00093:
  {evex} vpshrdvq zmm17, zmm23, zmm31
vbmi2_shift_00094:
  {evex} vpshrdvq zmm17, zmm23, zmmword ptr [r13+r12*4+64]
vbmi2_shift_00095:
  {evex} vpshrdvq zmm17, zmm23, qword ptr [r13+r12*4+64]{1to8}
vbmi2_shift_00096:
  {evex} vpshldw xmm0{k3}, xmm1, xmm2, 27
vbmi2_shift_00097:
  {evex} vpshldw xmm7{k3}, xmm8, xmm15, 27
vbmi2_shift_00098:
  {evex} vpshldw xmm16{k3}, xmm31, xmm17, 27
vbmi2_shift_00099:
  {evex} vpshldw xmm31{k3}, xmm17, xmm16, 27
vbmi2_shift_00100:
  {evex} vpshldw xmm0{k3}, xmm1, xmmword ptr [r13+r12*4+64], 27
vbmi2_shift_00101:
  {evex} vpshldw xmm7{k3}, xmm8, xmmword ptr [r13+r12*4+64], 27
vbmi2_shift_00102:
  {evex} vpshldw xmm16{k3}, xmm31, xmmword ptr [r13+r12*4+64], 27
vbmi2_shift_00103:
  {evex} vpshldw xmm31{k3}, xmm17, xmmword ptr [r13+r12*4+64], 27
vbmi2_shift_00104:
  {evex} vpshldw ymm0{k3}, ymm1, ymm2, 27
vbmi2_shift_00105:
  {evex} vpshldw ymm7{k3}, ymm8, ymm15, 27
vbmi2_shift_00106:
  {evex} vpshldw ymm16{k3}, ymm31, ymm17, 27
vbmi2_shift_00107:
  {evex} vpshldw ymm31{k3}, ymm17, ymm16, 27
vbmi2_shift_00108:
  {evex} vpshldw ymm0{k3}, ymm1, ymmword ptr [r13+r12*4+64], 27
vbmi2_shift_00109:
  {evex} vpshldw ymm7{k3}, ymm8, ymmword ptr [r13+r12*4+64], 27
vbmi2_shift_00110:
  {evex} vpshldw ymm16{k3}, ymm31, ymmword ptr [r13+r12*4+64], 27
vbmi2_shift_00111:
  {evex} vpshldw ymm31{k3}, ymm17, ymmword ptr [r13+r12*4+64], 27
vbmi2_shift_00112:
  {evex} vpshldw zmm0{k3}, zmm1, zmm2, 27
vbmi2_shift_00113:
  {evex} vpshldw zmm7{k3}, zmm8, zmm15, 27
vbmi2_shift_00114:
  {evex} vpshldw zmm16{k3}, zmm31, zmm17, 27
vbmi2_shift_00115:
  {evex} vpshldw zmm31{k3}, zmm17, zmm16, 27
vbmi2_shift_00116:
  {evex} vpshldw zmm0{k3}, zmm1, zmmword ptr [r13+r12*4+64], 27
vbmi2_shift_00117:
  {evex} vpshldw zmm7{k3}, zmm8, zmmword ptr [r13+r12*4+64], 27
vbmi2_shift_00118:
  {evex} vpshldw zmm16{k3}, zmm31, zmmword ptr [r13+r12*4+64], 27
vbmi2_shift_00119:
  {evex} vpshldw zmm31{k3}, zmm17, zmmword ptr [r13+r12*4+64], 27
vbmi2_shift_00120:
  {evex} vpshldd xmm0{k3}, xmm1, xmm2, 27
vbmi2_shift_00121:
  {evex} vpshldd xmm7{k3}, xmm8, xmm15, 27
vbmi2_shift_00122:
  {evex} vpshldd xmm16{k3}, xmm31, xmm17, 27
vbmi2_shift_00123:
  {evex} vpshldd xmm31{k3}, xmm17, xmm16, 27
vbmi2_shift_00124:
  {evex} vpshldd xmm0{k3}, xmm1, xmmword ptr [r13+r12*4+64], 27
vbmi2_shift_00125:
  {evex} vpshldd xmm7{k3}, xmm8, xmmword ptr [r13+r12*4+64], 27
vbmi2_shift_00126:
  {evex} vpshldd xmm16{k3}, xmm31, xmmword ptr [r13+r12*4+64], 27
vbmi2_shift_00127:
  {evex} vpshldd xmm31{k3}, xmm17, xmmword ptr [r13+r12*4+64], 27
vbmi2_shift_00128:
  {evex} vpshldd xmm0{k3}, xmm1, dword ptr [r13+r12*4+64]{1to4}, 27
vbmi2_shift_00129:
  {evex} vpshldd xmm7{k3}, xmm8, dword ptr [r13+r12*4+64]{1to4}, 27
vbmi2_shift_00130:
  {evex} vpshldd xmm16{k3}, xmm31, dword ptr [r13+r12*4+64]{1to4}, 27
vbmi2_shift_00131:
  {evex} vpshldd xmm31{k3}, xmm17, dword ptr [r13+r12*4+64]{1to4}, 27
vbmi2_shift_00132:
  {evex} vpshldd ymm0{k3}, ymm1, ymm2, 27
vbmi2_shift_00133:
  {evex} vpshldd ymm7{k3}, ymm8, ymm15, 27
vbmi2_shift_00134:
  {evex} vpshldd ymm16{k3}, ymm31, ymm17, 27
vbmi2_shift_00135:
  {evex} vpshldd ymm31{k3}, ymm17, ymm16, 27
vbmi2_shift_00136:
  {evex} vpshldd ymm0{k3}, ymm1, ymmword ptr [r13+r12*4+64], 27
vbmi2_shift_00137:
  {evex} vpshldd ymm7{k3}, ymm8, ymmword ptr [r13+r12*4+64], 27
vbmi2_shift_00138:
  {evex} vpshldd ymm16{k3}, ymm31, ymmword ptr [r13+r12*4+64], 27
vbmi2_shift_00139:
  {evex} vpshldd ymm31{k3}, ymm17, ymmword ptr [r13+r12*4+64], 27
vbmi2_shift_00140:
  {evex} vpshldd ymm0{k3}, ymm1, dword ptr [r13+r12*4+64]{1to8}, 27
vbmi2_shift_00141:
  {evex} vpshldd ymm7{k3}, ymm8, dword ptr [r13+r12*4+64]{1to8}, 27
vbmi2_shift_00142:
  {evex} vpshldd ymm16{k3}, ymm31, dword ptr [r13+r12*4+64]{1to8}, 27
vbmi2_shift_00143:
  {evex} vpshldd ymm31{k3}, ymm17, dword ptr [r13+r12*4+64]{1to8}, 27
vbmi2_shift_00144:
  {evex} vpshldd zmm0{k3}, zmm1, zmm2, 27
vbmi2_shift_00145:
  {evex} vpshldd zmm7{k3}, zmm8, zmm15, 27
vbmi2_shift_00146:
  {evex} vpshldd zmm16{k3}, zmm31, zmm17, 27
vbmi2_shift_00147:
  {evex} vpshldd zmm31{k3}, zmm17, zmm16, 27
vbmi2_shift_00148:
  {evex} vpshldd zmm0{k3}, zmm1, zmmword ptr [r13+r12*4+64], 27
vbmi2_shift_00149:
  {evex} vpshldd zmm7{k3}, zmm8, zmmword ptr [r13+r12*4+64], 27
vbmi2_shift_00150:
  {evex} vpshldd zmm16{k3}, zmm31, zmmword ptr [r13+r12*4+64], 27
vbmi2_shift_00151:
  {evex} vpshldd zmm31{k3}, zmm17, zmmword ptr [r13+r12*4+64], 27
vbmi2_shift_00152:
  {evex} vpshldd zmm0{k3}, zmm1, dword ptr [r13+r12*4+64]{1to16}, 27
vbmi2_shift_00153:
  {evex} vpshldd zmm7{k3}, zmm8, dword ptr [r13+r12*4+64]{1to16}, 27
vbmi2_shift_00154:
  {evex} vpshldd zmm16{k3}, zmm31, dword ptr [r13+r12*4+64]{1to16}, 27
vbmi2_shift_00155:
  {evex} vpshldd zmm31{k3}, zmm17, dword ptr [r13+r12*4+64]{1to16}, 27
vbmi2_shift_00156:
  {evex} vpshldq xmm0{k3}, xmm1, xmm2, 27
vbmi2_shift_00157:
  {evex} vpshldq xmm7{k3}, xmm8, xmm15, 27
vbmi2_shift_00158:
  {evex} vpshldq xmm16{k3}, xmm31, xmm17, 27
vbmi2_shift_00159:
  {evex} vpshldq xmm31{k3}, xmm17, xmm16, 27
vbmi2_shift_00160:
  {evex} vpshldq xmm0{k3}, xmm1, xmmword ptr [r13+r12*4+64], 27
vbmi2_shift_00161:
  {evex} vpshldq xmm7{k3}, xmm8, xmmword ptr [r13+r12*4+64], 27
vbmi2_shift_00162:
  {evex} vpshldq xmm16{k3}, xmm31, xmmword ptr [r13+r12*4+64], 27
vbmi2_shift_00163:
  {evex} vpshldq xmm31{k3}, xmm17, xmmword ptr [r13+r12*4+64], 27
vbmi2_shift_00164:
  {evex} vpshldq xmm0{k3}, xmm1, qword ptr [r13+r12*4+64]{1to2}, 27
vbmi2_shift_00165:
  {evex} vpshldq xmm7{k3}, xmm8, qword ptr [r13+r12*4+64]{1to2}, 27
vbmi2_shift_00166:
  {evex} vpshldq xmm16{k3}, xmm31, qword ptr [r13+r12*4+64]{1to2}, 27
vbmi2_shift_00167:
  {evex} vpshldq xmm31{k3}, xmm17, qword ptr [r13+r12*4+64]{1to2}, 27
vbmi2_shift_00168:
  {evex} vpshldq ymm0{k3}, ymm1, ymm2, 27
vbmi2_shift_00169:
  {evex} vpshldq ymm7{k3}, ymm8, ymm15, 27
vbmi2_shift_00170:
  {evex} vpshldq ymm16{k3}, ymm31, ymm17, 27
vbmi2_shift_00171:
  {evex} vpshldq ymm31{k3}, ymm17, ymm16, 27
vbmi2_shift_00172:
  {evex} vpshldq ymm0{k3}, ymm1, ymmword ptr [r13+r12*4+64], 27
vbmi2_shift_00173:
  {evex} vpshldq ymm7{k3}, ymm8, ymmword ptr [r13+r12*4+64], 27
vbmi2_shift_00174:
  {evex} vpshldq ymm16{k3}, ymm31, ymmword ptr [r13+r12*4+64], 27
vbmi2_shift_00175:
  {evex} vpshldq ymm31{k3}, ymm17, ymmword ptr [r13+r12*4+64], 27
vbmi2_shift_00176:
  {evex} vpshldq ymm0{k3}, ymm1, qword ptr [r13+r12*4+64]{1to4}, 27
vbmi2_shift_00177:
  {evex} vpshldq ymm7{k3}, ymm8, qword ptr [r13+r12*4+64]{1to4}, 27
vbmi2_shift_00178:
  {evex} vpshldq ymm16{k3}, ymm31, qword ptr [r13+r12*4+64]{1to4}, 27
vbmi2_shift_00179:
  {evex} vpshldq ymm31{k3}, ymm17, qword ptr [r13+r12*4+64]{1to4}, 27
vbmi2_shift_00180:
  {evex} vpshldq zmm0{k3}, zmm1, zmm2, 27
vbmi2_shift_00181:
  {evex} vpshldq zmm7{k3}, zmm8, zmm15, 27
vbmi2_shift_00182:
  {evex} vpshldq zmm16{k3}, zmm31, zmm17, 27
vbmi2_shift_00183:
  {evex} vpshldq zmm31{k3}, zmm17, zmm16, 27
vbmi2_shift_00184:
  {evex} vpshldq zmm0{k3}, zmm1, zmmword ptr [r13+r12*4+64], 27
vbmi2_shift_00185:
  {evex} vpshldq zmm7{k3}, zmm8, zmmword ptr [r13+r12*4+64], 27
vbmi2_shift_00186:
  {evex} vpshldq zmm16{k3}, zmm31, zmmword ptr [r13+r12*4+64], 27
vbmi2_shift_00187:
  {evex} vpshldq zmm31{k3}, zmm17, zmmword ptr [r13+r12*4+64], 27
vbmi2_shift_00188:
  {evex} vpshldq zmm0{k3}, zmm1, qword ptr [r13+r12*4+64]{1to8}, 27
vbmi2_shift_00189:
  {evex} vpshldq zmm7{k3}, zmm8, qword ptr [r13+r12*4+64]{1to8}, 27
vbmi2_shift_00190:
  {evex} vpshldq zmm16{k3}, zmm31, qword ptr [r13+r12*4+64]{1to8}, 27
vbmi2_shift_00191:
  {evex} vpshldq zmm31{k3}, zmm17, qword ptr [r13+r12*4+64]{1to8}, 27
vbmi2_shift_00192:
  {evex} vpshrdw xmm0{k3}, xmm1, xmm2, 27
vbmi2_shift_00193:
  {evex} vpshrdw xmm7{k3}, xmm8, xmm15, 27
vbmi2_shift_00194:
  {evex} vpshrdw xmm16{k3}, xmm31, xmm17, 27
vbmi2_shift_00195:
  {evex} vpshrdw xmm31{k3}, xmm17, xmm16, 27
vbmi2_shift_00196:
  {evex} vpshrdw xmm0{k3}, xmm1, xmmword ptr [r13+r12*4+64], 27
vbmi2_shift_00197:
  {evex} vpshrdw xmm7{k3}, xmm8, xmmword ptr [r13+r12*4+64], 27
vbmi2_shift_00198:
  {evex} vpshrdw xmm16{k3}, xmm31, xmmword ptr [r13+r12*4+64], 27
vbmi2_shift_00199:
  {evex} vpshrdw xmm31{k3}, xmm17, xmmword ptr [r13+r12*4+64], 27
vbmi2_shift_00200:
  {evex} vpshrdw ymm0{k3}, ymm1, ymm2, 27
vbmi2_shift_00201:
  {evex} vpshrdw ymm7{k3}, ymm8, ymm15, 27
vbmi2_shift_00202:
  {evex} vpshrdw ymm16{k3}, ymm31, ymm17, 27
vbmi2_shift_00203:
  {evex} vpshrdw ymm31{k3}, ymm17, ymm16, 27
vbmi2_shift_00204:
  {evex} vpshrdw ymm0{k3}, ymm1, ymmword ptr [r13+r12*4+64], 27
vbmi2_shift_00205:
  {evex} vpshrdw ymm7{k3}, ymm8, ymmword ptr [r13+r12*4+64], 27
vbmi2_shift_00206:
  {evex} vpshrdw ymm16{k3}, ymm31, ymmword ptr [r13+r12*4+64], 27
vbmi2_shift_00207:
  {evex} vpshrdw ymm31{k3}, ymm17, ymmword ptr [r13+r12*4+64], 27
vbmi2_shift_00208:
  {evex} vpshrdw zmm0{k3}, zmm1, zmm2, 27
vbmi2_shift_00209:
  {evex} vpshrdw zmm7{k3}, zmm8, zmm15, 27
vbmi2_shift_00210:
  {evex} vpshrdw zmm16{k3}, zmm31, zmm17, 27
vbmi2_shift_00211:
  {evex} vpshrdw zmm31{k3}, zmm17, zmm16, 27
vbmi2_shift_00212:
  {evex} vpshrdw zmm0{k3}, zmm1, zmmword ptr [r13+r12*4+64], 27
vbmi2_shift_00213:
  {evex} vpshrdw zmm7{k3}, zmm8, zmmword ptr [r13+r12*4+64], 27
vbmi2_shift_00214:
  {evex} vpshrdw zmm16{k3}, zmm31, zmmword ptr [r13+r12*4+64], 27
vbmi2_shift_00215:
  {evex} vpshrdw zmm31{k3}, zmm17, zmmword ptr [r13+r12*4+64], 27
vbmi2_shift_00216:
  {evex} vpshrdd xmm0{k3}, xmm1, xmm2, 27
vbmi2_shift_00217:
  {evex} vpshrdd xmm7{k3}, xmm8, xmm15, 27
vbmi2_shift_00218:
  {evex} vpshrdd xmm16{k3}, xmm31, xmm17, 27
vbmi2_shift_00219:
  {evex} vpshrdd xmm31{k3}, xmm17, xmm16, 27
vbmi2_shift_00220:
  {evex} vpshrdd xmm0{k3}, xmm1, xmmword ptr [r13+r12*4+64], 27
vbmi2_shift_00221:
  {evex} vpshrdd xmm7{k3}, xmm8, xmmword ptr [r13+r12*4+64], 27
vbmi2_shift_00222:
  {evex} vpshrdd xmm16{k3}, xmm31, xmmword ptr [r13+r12*4+64], 27
vbmi2_shift_00223:
  {evex} vpshrdd xmm31{k3}, xmm17, xmmword ptr [r13+r12*4+64], 27
vbmi2_shift_00224:
  {evex} vpshrdd xmm0{k3}, xmm1, dword ptr [r13+r12*4+64]{1to4}, 27
vbmi2_shift_00225:
  {evex} vpshrdd xmm7{k3}, xmm8, dword ptr [r13+r12*4+64]{1to4}, 27
vbmi2_shift_00226:
  {evex} vpshrdd xmm16{k3}, xmm31, dword ptr [r13+r12*4+64]{1to4}, 27
vbmi2_shift_00227:
  {evex} vpshrdd xmm31{k3}, xmm17, dword ptr [r13+r12*4+64]{1to4}, 27
vbmi2_shift_00228:
  {evex} vpshrdd ymm0{k3}, ymm1, ymm2, 27
vbmi2_shift_00229:
  {evex} vpshrdd ymm7{k3}, ymm8, ymm15, 27
vbmi2_shift_00230:
  {evex} vpshrdd ymm16{k3}, ymm31, ymm17, 27
vbmi2_shift_00231:
  {evex} vpshrdd ymm31{k3}, ymm17, ymm16, 27
vbmi2_shift_00232:
  {evex} vpshrdd ymm0{k3}, ymm1, ymmword ptr [r13+r12*4+64], 27
vbmi2_shift_00233:
  {evex} vpshrdd ymm7{k3}, ymm8, ymmword ptr [r13+r12*4+64], 27
vbmi2_shift_00234:
  {evex} vpshrdd ymm16{k3}, ymm31, ymmword ptr [r13+r12*4+64], 27
vbmi2_shift_00235:
  {evex} vpshrdd ymm31{k3}, ymm17, ymmword ptr [r13+r12*4+64], 27
vbmi2_shift_00236:
  {evex} vpshrdd ymm0{k3}, ymm1, dword ptr [r13+r12*4+64]{1to8}, 27
vbmi2_shift_00237:
  {evex} vpshrdd ymm7{k3}, ymm8, dword ptr [r13+r12*4+64]{1to8}, 27
vbmi2_shift_00238:
  {evex} vpshrdd ymm16{k3}, ymm31, dword ptr [r13+r12*4+64]{1to8}, 27
vbmi2_shift_00239:
  {evex} vpshrdd ymm31{k3}, ymm17, dword ptr [r13+r12*4+64]{1to8}, 27
vbmi2_shift_00240:
  {evex} vpshrdd zmm0{k3}, zmm1, zmm2, 27
vbmi2_shift_00241:
  {evex} vpshrdd zmm7{k3}, zmm8, zmm15, 27
vbmi2_shift_00242:
  {evex} vpshrdd zmm16{k3}, zmm31, zmm17, 27
vbmi2_shift_00243:
  {evex} vpshrdd zmm31{k3}, zmm17, zmm16, 27
vbmi2_shift_00244:
  {evex} vpshrdd zmm0{k3}, zmm1, zmmword ptr [r13+r12*4+64], 27
vbmi2_shift_00245:
  {evex} vpshrdd zmm7{k3}, zmm8, zmmword ptr [r13+r12*4+64], 27
vbmi2_shift_00246:
  {evex} vpshrdd zmm16{k3}, zmm31, zmmword ptr [r13+r12*4+64], 27
vbmi2_shift_00247:
  {evex} vpshrdd zmm31{k3}, zmm17, zmmword ptr [r13+r12*4+64], 27
vbmi2_shift_00248:
  {evex} vpshrdd zmm0{k3}, zmm1, dword ptr [r13+r12*4+64]{1to16}, 27
vbmi2_shift_00249:
  {evex} vpshrdd zmm7{k3}, zmm8, dword ptr [r13+r12*4+64]{1to16}, 27
vbmi2_shift_00250:
  {evex} vpshrdd zmm16{k3}, zmm31, dword ptr [r13+r12*4+64]{1to16}, 27
vbmi2_shift_00251:
  {evex} vpshrdd zmm31{k3}, zmm17, dword ptr [r13+r12*4+64]{1to16}, 27
vbmi2_shift_00252:
  {evex} vpshrdq xmm0{k3}, xmm1, xmm2, 27
vbmi2_shift_00253:
  {evex} vpshrdq xmm7{k3}, xmm8, xmm15, 27
vbmi2_shift_00254:
  {evex} vpshrdq xmm16{k3}, xmm31, xmm17, 27
vbmi2_shift_00255:
  {evex} vpshrdq xmm31{k3}, xmm17, xmm16, 27
vbmi2_shift_00256:
  {evex} vpshrdq xmm0{k3}, xmm1, xmmword ptr [r13+r12*4+64], 27
vbmi2_shift_00257:
  {evex} vpshrdq xmm7{k3}, xmm8, xmmword ptr [r13+r12*4+64], 27
vbmi2_shift_00258:
  {evex} vpshrdq xmm16{k3}, xmm31, xmmword ptr [r13+r12*4+64], 27
vbmi2_shift_00259:
  {evex} vpshrdq xmm31{k3}, xmm17, xmmword ptr [r13+r12*4+64], 27
vbmi2_shift_00260:
  {evex} vpshrdq xmm0{k3}, xmm1, qword ptr [r13+r12*4+64]{1to2}, 27
vbmi2_shift_00261:
  {evex} vpshrdq xmm7{k3}, xmm8, qword ptr [r13+r12*4+64]{1to2}, 27
vbmi2_shift_00262:
  {evex} vpshrdq xmm16{k3}, xmm31, qword ptr [r13+r12*4+64]{1to2}, 27
vbmi2_shift_00263:
  {evex} vpshrdq xmm31{k3}, xmm17, qword ptr [r13+r12*4+64]{1to2}, 27
vbmi2_shift_00264:
  {evex} vpshrdq ymm0{k3}, ymm1, ymm2, 27
vbmi2_shift_00265:
  {evex} vpshrdq ymm7{k3}, ymm8, ymm15, 27
vbmi2_shift_00266:
  {evex} vpshrdq ymm16{k3}, ymm31, ymm17, 27
vbmi2_shift_00267:
  {evex} vpshrdq ymm31{k3}, ymm17, ymm16, 27
vbmi2_shift_00268:
  {evex} vpshrdq ymm0{k3}, ymm1, ymmword ptr [r13+r12*4+64], 27
vbmi2_shift_00269:
  {evex} vpshrdq ymm7{k3}, ymm8, ymmword ptr [r13+r12*4+64], 27
vbmi2_shift_00270:
  {evex} vpshrdq ymm16{k3}, ymm31, ymmword ptr [r13+r12*4+64], 27
vbmi2_shift_00271:
  {evex} vpshrdq ymm31{k3}, ymm17, ymmword ptr [r13+r12*4+64], 27
vbmi2_shift_00272:
  {evex} vpshrdq ymm0{k3}, ymm1, qword ptr [r13+r12*4+64]{1to4}, 27
vbmi2_shift_00273:
  {evex} vpshrdq ymm7{k3}, ymm8, qword ptr [r13+r12*4+64]{1to4}, 27
vbmi2_shift_00274:
  {evex} vpshrdq ymm16{k3}, ymm31, qword ptr [r13+r12*4+64]{1to4}, 27
vbmi2_shift_00275:
  {evex} vpshrdq ymm31{k3}, ymm17, qword ptr [r13+r12*4+64]{1to4}, 27
vbmi2_shift_00276:
  {evex} vpshrdq zmm0{k3}, zmm1, zmm2, 27
vbmi2_shift_00277:
  {evex} vpshrdq zmm7{k3}, zmm8, zmm15, 27
vbmi2_shift_00278:
  {evex} vpshrdq zmm16{k3}, zmm31, zmm17, 27
vbmi2_shift_00279:
  {evex} vpshrdq zmm31{k3}, zmm17, zmm16, 27
vbmi2_shift_00280:
  {evex} vpshrdq zmm0{k3}, zmm1, zmmword ptr [r13+r12*4+64], 27
vbmi2_shift_00281:
  {evex} vpshrdq zmm7{k3}, zmm8, zmmword ptr [r13+r12*4+64], 27
vbmi2_shift_00282:
  {evex} vpshrdq zmm16{k3}, zmm31, zmmword ptr [r13+r12*4+64], 27
vbmi2_shift_00283:
  {evex} vpshrdq zmm31{k3}, zmm17, zmmword ptr [r13+r12*4+64], 27
vbmi2_shift_00284:
  {evex} vpshrdq zmm0{k3}, zmm1, qword ptr [r13+r12*4+64]{1to8}, 27
vbmi2_shift_00285:
  {evex} vpshrdq zmm7{k3}, zmm8, qword ptr [r13+r12*4+64]{1to8}, 27
vbmi2_shift_00286:
  {evex} vpshrdq zmm16{k3}, zmm31, qword ptr [r13+r12*4+64]{1to8}, 27
vbmi2_shift_00287:
  {evex} vpshrdq zmm31{k3}, zmm17, qword ptr [r13+r12*4+64]{1to8}, 27
vbmi2_shift_00288:
  {evex} vpshldvw xmm0{k3}, xmm1, xmm2
vbmi2_shift_00289:
  {evex} vpshldvw xmm7{k3}, xmm8, xmm15
vbmi2_shift_00290:
  {evex} vpshldvw xmm16{k3}, xmm31, xmm17
vbmi2_shift_00291:
  {evex} vpshldvw xmm31{k3}, xmm17, xmm16
vbmi2_shift_00292:
  {evex} vpshldvw xmm0{k3}, xmm1, xmmword ptr [r13+r12*4+64]
vbmi2_shift_00293:
  {evex} vpshldvw xmm7{k3}, xmm8, xmmword ptr [r13+r12*4+64]
vbmi2_shift_00294:
  {evex} vpshldvw xmm16{k3}, xmm31, xmmword ptr [r13+r12*4+64]
vbmi2_shift_00295:
  {evex} vpshldvw xmm31{k3}, xmm17, xmmword ptr [r13+r12*4+64]
vbmi2_shift_00296:
  {evex} vpshldvw ymm0{k3}, ymm1, ymm2
vbmi2_shift_00297:
  {evex} vpshldvw ymm7{k3}, ymm8, ymm15
vbmi2_shift_00298:
  {evex} vpshldvw ymm16{k3}, ymm31, ymm17
vbmi2_shift_00299:
  {evex} vpshldvw ymm31{k3}, ymm17, ymm16
vbmi2_shift_00300:
  {evex} vpshldvw ymm0{k3}, ymm1, ymmword ptr [r13+r12*4+64]
vbmi2_shift_00301:
  {evex} vpshldvw ymm7{k3}, ymm8, ymmword ptr [r13+r12*4+64]
vbmi2_shift_00302:
  {evex} vpshldvw ymm16{k3}, ymm31, ymmword ptr [r13+r12*4+64]
vbmi2_shift_00303:
  {evex} vpshldvw ymm31{k3}, ymm17, ymmword ptr [r13+r12*4+64]
vbmi2_shift_00304:
  {evex} vpshldvw zmm0{k3}, zmm1, zmm2
vbmi2_shift_00305:
  {evex} vpshldvw zmm7{k3}, zmm8, zmm15
vbmi2_shift_00306:
  {evex} vpshldvw zmm16{k3}, zmm31, zmm17
vbmi2_shift_00307:
  {evex} vpshldvw zmm31{k3}, zmm17, zmm16
vbmi2_shift_00308:
  {evex} vpshldvw zmm0{k3}, zmm1, zmmword ptr [r13+r12*4+64]
vbmi2_shift_00309:
  {evex} vpshldvw zmm7{k3}, zmm8, zmmword ptr [r13+r12*4+64]
vbmi2_shift_00310:
  {evex} vpshldvw zmm16{k3}, zmm31, zmmword ptr [r13+r12*4+64]
vbmi2_shift_00311:
  {evex} vpshldvw zmm31{k3}, zmm17, zmmword ptr [r13+r12*4+64]
vbmi2_shift_00312:
  {evex} vpshldvd xmm0{k3}, xmm1, xmm2
vbmi2_shift_00313:
  {evex} vpshldvd xmm7{k3}, xmm8, xmm15
vbmi2_shift_00314:
  {evex} vpshldvd xmm16{k3}, xmm31, xmm17
vbmi2_shift_00315:
  {evex} vpshldvd xmm31{k3}, xmm17, xmm16
vbmi2_shift_00316:
  {evex} vpshldvd xmm0{k3}, xmm1, xmmword ptr [r13+r12*4+64]
vbmi2_shift_00317:
  {evex} vpshldvd xmm7{k3}, xmm8, xmmword ptr [r13+r12*4+64]
vbmi2_shift_00318:
  {evex} vpshldvd xmm16{k3}, xmm31, xmmword ptr [r13+r12*4+64]
vbmi2_shift_00319:
  {evex} vpshldvd xmm31{k3}, xmm17, xmmword ptr [r13+r12*4+64]
vbmi2_shift_00320:
  {evex} vpshldvd xmm0{k3}, xmm1, dword ptr [r13+r12*4+64]{1to4}
vbmi2_shift_00321:
  {evex} vpshldvd xmm7{k3}, xmm8, dword ptr [r13+r12*4+64]{1to4}
vbmi2_shift_00322:
  {evex} vpshldvd xmm16{k3}, xmm31, dword ptr [r13+r12*4+64]{1to4}
vbmi2_shift_00323:
  {evex} vpshldvd xmm31{k3}, xmm17, dword ptr [r13+r12*4+64]{1to4}
vbmi2_shift_00324:
  {evex} vpshldvd ymm0{k3}, ymm1, ymm2
vbmi2_shift_00325:
  {evex} vpshldvd ymm7{k3}, ymm8, ymm15
vbmi2_shift_00326:
  {evex} vpshldvd ymm16{k3}, ymm31, ymm17
vbmi2_shift_00327:
  {evex} vpshldvd ymm31{k3}, ymm17, ymm16
vbmi2_shift_00328:
  {evex} vpshldvd ymm0{k3}, ymm1, ymmword ptr [r13+r12*4+64]
vbmi2_shift_00329:
  {evex} vpshldvd ymm7{k3}, ymm8, ymmword ptr [r13+r12*4+64]
vbmi2_shift_00330:
  {evex} vpshldvd ymm16{k3}, ymm31, ymmword ptr [r13+r12*4+64]
vbmi2_shift_00331:
  {evex} vpshldvd ymm31{k3}, ymm17, ymmword ptr [r13+r12*4+64]
vbmi2_shift_00332:
  {evex} vpshldvd ymm0{k3}, ymm1, dword ptr [r13+r12*4+64]{1to8}
vbmi2_shift_00333:
  {evex} vpshldvd ymm7{k3}, ymm8, dword ptr [r13+r12*4+64]{1to8}
vbmi2_shift_00334:
  {evex} vpshldvd ymm16{k3}, ymm31, dword ptr [r13+r12*4+64]{1to8}
vbmi2_shift_00335:
  {evex} vpshldvd ymm31{k3}, ymm17, dword ptr [r13+r12*4+64]{1to8}
vbmi2_shift_00336:
  {evex} vpshldvd zmm0{k3}, zmm1, zmm2
vbmi2_shift_00337:
  {evex} vpshldvd zmm7{k3}, zmm8, zmm15
vbmi2_shift_00338:
  {evex} vpshldvd zmm16{k3}, zmm31, zmm17
vbmi2_shift_00339:
  {evex} vpshldvd zmm31{k3}, zmm17, zmm16
vbmi2_shift_00340:
  {evex} vpshldvd zmm0{k3}, zmm1, zmmword ptr [r13+r12*4+64]
vbmi2_shift_00341:
  {evex} vpshldvd zmm7{k3}, zmm8, zmmword ptr [r13+r12*4+64]
vbmi2_shift_00342:
  {evex} vpshldvd zmm16{k3}, zmm31, zmmword ptr [r13+r12*4+64]
vbmi2_shift_00343:
  {evex} vpshldvd zmm31{k3}, zmm17, zmmword ptr [r13+r12*4+64]
vbmi2_shift_00344:
  {evex} vpshldvd zmm0{k3}, zmm1, dword ptr [r13+r12*4+64]{1to16}
vbmi2_shift_00345:
  {evex} vpshldvd zmm7{k3}, zmm8, dword ptr [r13+r12*4+64]{1to16}
vbmi2_shift_00346:
  {evex} vpshldvd zmm16{k3}, zmm31, dword ptr [r13+r12*4+64]{1to16}
vbmi2_shift_00347:
  {evex} vpshldvd zmm31{k3}, zmm17, dword ptr [r13+r12*4+64]{1to16}
vbmi2_shift_00348:
  {evex} vpshldvq xmm0{k3}, xmm1, xmm2
vbmi2_shift_00349:
  {evex} vpshldvq xmm7{k3}, xmm8, xmm15
vbmi2_shift_00350:
  {evex} vpshldvq xmm16{k3}, xmm31, xmm17
vbmi2_shift_00351:
  {evex} vpshldvq xmm31{k3}, xmm17, xmm16
vbmi2_shift_00352:
  {evex} vpshldvq xmm0{k3}, xmm1, xmmword ptr [r13+r12*4+64]
vbmi2_shift_00353:
  {evex} vpshldvq xmm7{k3}, xmm8, xmmword ptr [r13+r12*4+64]
vbmi2_shift_00354:
  {evex} vpshldvq xmm16{k3}, xmm31, xmmword ptr [r13+r12*4+64]
vbmi2_shift_00355:
  {evex} vpshldvq xmm31{k3}, xmm17, xmmword ptr [r13+r12*4+64]
vbmi2_shift_00356:
  {evex} vpshldvq xmm0{k3}, xmm1, qword ptr [r13+r12*4+64]{1to2}
vbmi2_shift_00357:
  {evex} vpshldvq xmm7{k3}, xmm8, qword ptr [r13+r12*4+64]{1to2}
vbmi2_shift_00358:
  {evex} vpshldvq xmm16{k3}, xmm31, qword ptr [r13+r12*4+64]{1to2}
vbmi2_shift_00359:
  {evex} vpshldvq xmm31{k3}, xmm17, qword ptr [r13+r12*4+64]{1to2}
vbmi2_shift_00360:
  {evex} vpshldvq ymm0{k3}, ymm1, ymm2
vbmi2_shift_00361:
  {evex} vpshldvq ymm7{k3}, ymm8, ymm15
vbmi2_shift_00362:
  {evex} vpshldvq ymm16{k3}, ymm31, ymm17
vbmi2_shift_00363:
  {evex} vpshldvq ymm31{k3}, ymm17, ymm16
vbmi2_shift_00364:
  {evex} vpshldvq ymm0{k3}, ymm1, ymmword ptr [r13+r12*4+64]
vbmi2_shift_00365:
  {evex} vpshldvq ymm7{k3}, ymm8, ymmword ptr [r13+r12*4+64]
vbmi2_shift_00366:
  {evex} vpshldvq ymm16{k3}, ymm31, ymmword ptr [r13+r12*4+64]
vbmi2_shift_00367:
  {evex} vpshldvq ymm31{k3}, ymm17, ymmword ptr [r13+r12*4+64]
vbmi2_shift_00368:
  {evex} vpshldvq ymm0{k3}, ymm1, qword ptr [r13+r12*4+64]{1to4}
vbmi2_shift_00369:
  {evex} vpshldvq ymm7{k3}, ymm8, qword ptr [r13+r12*4+64]{1to4}
vbmi2_shift_00370:
  {evex} vpshldvq ymm16{k3}, ymm31, qword ptr [r13+r12*4+64]{1to4}
vbmi2_shift_00371:
  {evex} vpshldvq ymm31{k3}, ymm17, qword ptr [r13+r12*4+64]{1to4}
vbmi2_shift_00372:
  {evex} vpshldvq zmm0{k3}, zmm1, zmm2
vbmi2_shift_00373:
  {evex} vpshldvq zmm7{k3}, zmm8, zmm15
vbmi2_shift_00374:
  {evex} vpshldvq zmm16{k3}, zmm31, zmm17
vbmi2_shift_00375:
  {evex} vpshldvq zmm31{k3}, zmm17, zmm16
vbmi2_shift_00376:
  {evex} vpshldvq zmm0{k3}, zmm1, zmmword ptr [r13+r12*4+64]
vbmi2_shift_00377:
  {evex} vpshldvq zmm7{k3}, zmm8, zmmword ptr [r13+r12*4+64]
vbmi2_shift_00378:
  {evex} vpshldvq zmm16{k3}, zmm31, zmmword ptr [r13+r12*4+64]
vbmi2_shift_00379:
  {evex} vpshldvq zmm31{k3}, zmm17, zmmword ptr [r13+r12*4+64]
vbmi2_shift_00380:
  {evex} vpshldvq zmm0{k3}, zmm1, qword ptr [r13+r12*4+64]{1to8}
vbmi2_shift_00381:
  {evex} vpshldvq zmm7{k3}, zmm8, qword ptr [r13+r12*4+64]{1to8}
vbmi2_shift_00382:
  {evex} vpshldvq zmm16{k3}, zmm31, qword ptr [r13+r12*4+64]{1to8}
vbmi2_shift_00383:
  {evex} vpshldvq zmm31{k3}, zmm17, qword ptr [r13+r12*4+64]{1to8}
vbmi2_shift_00384:
  {evex} vpshrdvw xmm0{k3}, xmm1, xmm2
vbmi2_shift_00385:
  {evex} vpshrdvw xmm7{k3}, xmm8, xmm15
vbmi2_shift_00386:
  {evex} vpshrdvw xmm16{k3}, xmm31, xmm17
vbmi2_shift_00387:
  {evex} vpshrdvw xmm31{k3}, xmm17, xmm16
vbmi2_shift_00388:
  {evex} vpshrdvw xmm0{k3}, xmm1, xmmword ptr [r13+r12*4+64]
vbmi2_shift_00389:
  {evex} vpshrdvw xmm7{k3}, xmm8, xmmword ptr [r13+r12*4+64]
vbmi2_shift_00390:
  {evex} vpshrdvw xmm16{k3}, xmm31, xmmword ptr [r13+r12*4+64]
vbmi2_shift_00391:
  {evex} vpshrdvw xmm31{k3}, xmm17, xmmword ptr [r13+r12*4+64]
vbmi2_shift_00392:
  {evex} vpshrdvw ymm0{k3}, ymm1, ymm2
vbmi2_shift_00393:
  {evex} vpshrdvw ymm7{k3}, ymm8, ymm15
vbmi2_shift_00394:
  {evex} vpshrdvw ymm16{k3}, ymm31, ymm17
vbmi2_shift_00395:
  {evex} vpshrdvw ymm31{k3}, ymm17, ymm16
vbmi2_shift_00396:
  {evex} vpshrdvw ymm0{k3}, ymm1, ymmword ptr [r13+r12*4+64]
vbmi2_shift_00397:
  {evex} vpshrdvw ymm7{k3}, ymm8, ymmword ptr [r13+r12*4+64]
vbmi2_shift_00398:
  {evex} vpshrdvw ymm16{k3}, ymm31, ymmword ptr [r13+r12*4+64]
vbmi2_shift_00399:
  {evex} vpshrdvw ymm31{k3}, ymm17, ymmword ptr [r13+r12*4+64]
vbmi2_shift_00400:
  {evex} vpshrdvw zmm0{k3}, zmm1, zmm2
vbmi2_shift_00401:
  {evex} vpshrdvw zmm7{k3}, zmm8, zmm15
vbmi2_shift_00402:
  {evex} vpshrdvw zmm16{k3}, zmm31, zmm17
vbmi2_shift_00403:
  {evex} vpshrdvw zmm31{k3}, zmm17, zmm16
vbmi2_shift_00404:
  {evex} vpshrdvw zmm0{k3}, zmm1, zmmword ptr [r13+r12*4+64]
vbmi2_shift_00405:
  {evex} vpshrdvw zmm7{k3}, zmm8, zmmword ptr [r13+r12*4+64]
vbmi2_shift_00406:
  {evex} vpshrdvw zmm16{k3}, zmm31, zmmword ptr [r13+r12*4+64]
vbmi2_shift_00407:
  {evex} vpshrdvw zmm31{k3}, zmm17, zmmword ptr [r13+r12*4+64]
vbmi2_shift_00408:
  {evex} vpshrdvd xmm0{k3}, xmm1, xmm2
vbmi2_shift_00409:
  {evex} vpshrdvd xmm7{k3}, xmm8, xmm15
vbmi2_shift_00410:
  {evex} vpshrdvd xmm16{k3}, xmm31, xmm17
vbmi2_shift_00411:
  {evex} vpshrdvd xmm31{k3}, xmm17, xmm16
vbmi2_shift_00412:
  {evex} vpshrdvd xmm0{k3}, xmm1, xmmword ptr [r13+r12*4+64]
vbmi2_shift_00413:
  {evex} vpshrdvd xmm7{k3}, xmm8, xmmword ptr [r13+r12*4+64]
vbmi2_shift_00414:
  {evex} vpshrdvd xmm16{k3}, xmm31, xmmword ptr [r13+r12*4+64]
vbmi2_shift_00415:
  {evex} vpshrdvd xmm31{k3}, xmm17, xmmword ptr [r13+r12*4+64]
vbmi2_shift_00416:
  {evex} vpshrdvd xmm0{k3}, xmm1, dword ptr [r13+r12*4+64]{1to4}
vbmi2_shift_00417:
  {evex} vpshrdvd xmm7{k3}, xmm8, dword ptr [r13+r12*4+64]{1to4}
vbmi2_shift_00418:
  {evex} vpshrdvd xmm16{k3}, xmm31, dword ptr [r13+r12*4+64]{1to4}
vbmi2_shift_00419:
  {evex} vpshrdvd xmm31{k3}, xmm17, dword ptr [r13+r12*4+64]{1to4}
vbmi2_shift_00420:
  {evex} vpshrdvd ymm0{k3}, ymm1, ymm2
vbmi2_shift_00421:
  {evex} vpshrdvd ymm7{k3}, ymm8, ymm15
vbmi2_shift_00422:
  {evex} vpshrdvd ymm16{k3}, ymm31, ymm17
vbmi2_shift_00423:
  {evex} vpshrdvd ymm31{k3}, ymm17, ymm16
vbmi2_shift_00424:
  {evex} vpshrdvd ymm0{k3}, ymm1, ymmword ptr [r13+r12*4+64]
vbmi2_shift_00425:
  {evex} vpshrdvd ymm7{k3}, ymm8, ymmword ptr [r13+r12*4+64]
vbmi2_shift_00426:
  {evex} vpshrdvd ymm16{k3}, ymm31, ymmword ptr [r13+r12*4+64]
vbmi2_shift_00427:
  {evex} vpshrdvd ymm31{k3}, ymm17, ymmword ptr [r13+r12*4+64]
vbmi2_shift_00428:
  {evex} vpshrdvd ymm0{k3}, ymm1, dword ptr [r13+r12*4+64]{1to8}
vbmi2_shift_00429:
  {evex} vpshrdvd ymm7{k3}, ymm8, dword ptr [r13+r12*4+64]{1to8}
vbmi2_shift_00430:
  {evex} vpshrdvd ymm16{k3}, ymm31, dword ptr [r13+r12*4+64]{1to8}
vbmi2_shift_00431:
  {evex} vpshrdvd ymm31{k3}, ymm17, dword ptr [r13+r12*4+64]{1to8}
vbmi2_shift_00432:
  {evex} vpshrdvd zmm0{k3}, zmm1, zmm2
vbmi2_shift_00433:
  {evex} vpshrdvd zmm7{k3}, zmm8, zmm15
vbmi2_shift_00434:
  {evex} vpshrdvd zmm16{k3}, zmm31, zmm17
vbmi2_shift_00435:
  {evex} vpshrdvd zmm31{k3}, zmm17, zmm16
vbmi2_shift_00436:
  {evex} vpshrdvd zmm0{k3}, zmm1, zmmword ptr [r13+r12*4+64]
vbmi2_shift_00437:
  {evex} vpshrdvd zmm7{k3}, zmm8, zmmword ptr [r13+r12*4+64]
vbmi2_shift_00438:
  {evex} vpshrdvd zmm16{k3}, zmm31, zmmword ptr [r13+r12*4+64]
vbmi2_shift_00439:
  {evex} vpshrdvd zmm31{k3}, zmm17, zmmword ptr [r13+r12*4+64]
vbmi2_shift_00440:
  {evex} vpshrdvd zmm0{k3}, zmm1, dword ptr [r13+r12*4+64]{1to16}
vbmi2_shift_00441:
  {evex} vpshrdvd zmm7{k3}, zmm8, dword ptr [r13+r12*4+64]{1to16}
vbmi2_shift_00442:
  {evex} vpshrdvd zmm16{k3}, zmm31, dword ptr [r13+r12*4+64]{1to16}
vbmi2_shift_00443:
  {evex} vpshrdvd zmm31{k3}, zmm17, dword ptr [r13+r12*4+64]{1to16}
vbmi2_shift_00444:
  {evex} vpshrdvq xmm0{k3}, xmm1, xmm2
vbmi2_shift_00445:
  {evex} vpshrdvq xmm7{k3}, xmm8, xmm15
vbmi2_shift_00446:
  {evex} vpshrdvq xmm16{k3}, xmm31, xmm17
vbmi2_shift_00447:
  {evex} vpshrdvq xmm31{k3}, xmm17, xmm16
vbmi2_shift_00448:
  {evex} vpshrdvq xmm0{k3}, xmm1, xmmword ptr [r13+r12*4+64]
vbmi2_shift_00449:
  {evex} vpshrdvq xmm7{k3}, xmm8, xmmword ptr [r13+r12*4+64]
vbmi2_shift_00450:
  {evex} vpshrdvq xmm16{k3}, xmm31, xmmword ptr [r13+r12*4+64]
vbmi2_shift_00451:
  {evex} vpshrdvq xmm31{k3}, xmm17, xmmword ptr [r13+r12*4+64]
vbmi2_shift_00452:
  {evex} vpshrdvq xmm0{k3}, xmm1, qword ptr [r13+r12*4+64]{1to2}
vbmi2_shift_00453:
  {evex} vpshrdvq xmm7{k3}, xmm8, qword ptr [r13+r12*4+64]{1to2}
vbmi2_shift_00454:
  {evex} vpshrdvq xmm16{k3}, xmm31, qword ptr [r13+r12*4+64]{1to2}
vbmi2_shift_00455:
  {evex} vpshrdvq xmm31{k3}, xmm17, qword ptr [r13+r12*4+64]{1to2}
vbmi2_shift_00456:
  {evex} vpshrdvq ymm0{k3}, ymm1, ymm2
vbmi2_shift_00457:
  {evex} vpshrdvq ymm7{k3}, ymm8, ymm15
vbmi2_shift_00458:
  {evex} vpshrdvq ymm16{k3}, ymm31, ymm17
vbmi2_shift_00459:
  {evex} vpshrdvq ymm31{k3}, ymm17, ymm16
vbmi2_shift_00460:
  {evex} vpshrdvq ymm0{k3}, ymm1, ymmword ptr [r13+r12*4+64]
vbmi2_shift_00461:
  {evex} vpshrdvq ymm7{k3}, ymm8, ymmword ptr [r13+r12*4+64]
vbmi2_shift_00462:
  {evex} vpshrdvq ymm16{k3}, ymm31, ymmword ptr [r13+r12*4+64]
vbmi2_shift_00463:
  {evex} vpshrdvq ymm31{k3}, ymm17, ymmword ptr [r13+r12*4+64]
vbmi2_shift_00464:
  {evex} vpshrdvq ymm0{k3}, ymm1, qword ptr [r13+r12*4+64]{1to4}
vbmi2_shift_00465:
  {evex} vpshrdvq ymm7{k3}, ymm8, qword ptr [r13+r12*4+64]{1to4}
vbmi2_shift_00466:
  {evex} vpshrdvq ymm16{k3}, ymm31, qword ptr [r13+r12*4+64]{1to4}
vbmi2_shift_00467:
  {evex} vpshrdvq ymm31{k3}, ymm17, qword ptr [r13+r12*4+64]{1to4}
vbmi2_shift_00468:
  {evex} vpshrdvq zmm0{k3}, zmm1, zmm2
vbmi2_shift_00469:
  {evex} vpshrdvq zmm7{k3}, zmm8, zmm15
vbmi2_shift_00470:
  {evex} vpshrdvq zmm16{k3}, zmm31, zmm17
vbmi2_shift_00471:
  {evex} vpshrdvq zmm31{k3}, zmm17, zmm16
vbmi2_shift_00472:
  {evex} vpshrdvq zmm0{k3}, zmm1, zmmword ptr [r13+r12*4+64]
vbmi2_shift_00473:
  {evex} vpshrdvq zmm7{k3}, zmm8, zmmword ptr [r13+r12*4+64]
vbmi2_shift_00474:
  {evex} vpshrdvq zmm16{k3}, zmm31, zmmword ptr [r13+r12*4+64]
vbmi2_shift_00475:
  {evex} vpshrdvq zmm31{k3}, zmm17, zmmword ptr [r13+r12*4+64]
vbmi2_shift_00476:
  {evex} vpshrdvq zmm0{k3}, zmm1, qword ptr [r13+r12*4+64]{1to8}
vbmi2_shift_00477:
  {evex} vpshrdvq zmm7{k3}, zmm8, qword ptr [r13+r12*4+64]{1to8}
vbmi2_shift_00478:
  {evex} vpshrdvq zmm16{k3}, zmm31, qword ptr [r13+r12*4+64]{1to8}
vbmi2_shift_00479:
  {evex} vpshrdvq zmm31{k3}, zmm17, qword ptr [r13+r12*4+64]{1to8}
vbmi2_shift_00480:
  {evex} vpshldw xmm17{k1}, xmm23, xmm31, 27
vbmi2_shift_00481:
  {evex} vpshldw xmm17{k7}{z}, xmm23, xmm31, 27
vbmi2_shift_00482:
  {evex} vpshldw xmm17{k1}, xmm23, xmmword ptr [r13+r12*4+64], 27
vbmi2_shift_00483:
  {evex} vpshldw xmm17{k7}{z}, xmm23, xmmword ptr [r13+r12*4+64], 27
vbmi2_shift_00484:
  {evex} vpshldw ymm17{k1}, ymm23, ymm31, 27
vbmi2_shift_00485:
  {evex} vpshldw ymm17{k7}{z}, ymm23, ymm31, 27
vbmi2_shift_00486:
  {evex} vpshldw ymm17{k1}, ymm23, ymmword ptr [r13+r12*4+64], 27
vbmi2_shift_00487:
  {evex} vpshldw ymm17{k7}{z}, ymm23, ymmword ptr [r13+r12*4+64], 27
vbmi2_shift_00488:
  {evex} vpshldw zmm17{k1}, zmm23, zmm31, 27
vbmi2_shift_00489:
  {evex} vpshldw zmm17{k7}{z}, zmm23, zmm31, 27
vbmi2_shift_00490:
  {evex} vpshldw zmm17{k1}, zmm23, zmmword ptr [r13+r12*4+64], 27
vbmi2_shift_00491:
  {evex} vpshldw zmm17{k7}{z}, zmm23, zmmword ptr [r13+r12*4+64], 27
vbmi2_shift_00492:
  {evex} vpshldd xmm17{k1}, xmm23, xmm31, 27
vbmi2_shift_00493:
  {evex} vpshldd xmm17{k7}{z}, xmm23, xmm31, 27
vbmi2_shift_00494:
  {evex} vpshldd xmm17{k1}, xmm23, xmmword ptr [r13+r12*4+64], 27
vbmi2_shift_00495:
  {evex} vpshldd xmm17{k7}{z}, xmm23, xmmword ptr [r13+r12*4+64], 27
vbmi2_shift_00496:
  {evex} vpshldd xmm17{k1}, xmm23, dword ptr [r13+r12*4+64]{1to4}, 27
vbmi2_shift_00497:
  {evex} vpshldd xmm17{k7}{z}, xmm23, dword ptr [r13+r12*4+64]{1to4}, 27
vbmi2_shift_00498:
  {evex} vpshldd ymm17{k1}, ymm23, ymm31, 27
vbmi2_shift_00499:
  {evex} vpshldd ymm17{k7}{z}, ymm23, ymm31, 27
vbmi2_shift_00500:
  {evex} vpshldd ymm17{k1}, ymm23, ymmword ptr [r13+r12*4+64], 27
vbmi2_shift_00501:
  {evex} vpshldd ymm17{k7}{z}, ymm23, ymmword ptr [r13+r12*4+64], 27
vbmi2_shift_00502:
  {evex} vpshldd ymm17{k1}, ymm23, dword ptr [r13+r12*4+64]{1to8}, 27
vbmi2_shift_00503:
  {evex} vpshldd ymm17{k7}{z}, ymm23, dword ptr [r13+r12*4+64]{1to8}, 27
vbmi2_shift_00504:
  {evex} vpshldd zmm17{k1}, zmm23, zmm31, 27
vbmi2_shift_00505:
  {evex} vpshldd zmm17{k7}{z}, zmm23, zmm31, 27
vbmi2_shift_00506:
  {evex} vpshldd zmm17{k1}, zmm23, zmmword ptr [r13+r12*4+64], 27
vbmi2_shift_00507:
  {evex} vpshldd zmm17{k7}{z}, zmm23, zmmword ptr [r13+r12*4+64], 27
vbmi2_shift_00508:
  {evex} vpshldd zmm17{k1}, zmm23, dword ptr [r13+r12*4+64]{1to16}, 27
vbmi2_shift_00509:
  {evex} vpshldd zmm17{k7}{z}, zmm23, dword ptr [r13+r12*4+64]{1to16}, 27
vbmi2_shift_00510:
  {evex} vpshldq xmm17{k1}, xmm23, xmm31, 27
vbmi2_shift_00511:
  {evex} vpshldq xmm17{k7}{z}, xmm23, xmm31, 27
vbmi2_shift_00512:
  {evex} vpshldq xmm17{k1}, xmm23, xmmword ptr [r13+r12*4+64], 27
vbmi2_shift_00513:
  {evex} vpshldq xmm17{k7}{z}, xmm23, xmmword ptr [r13+r12*4+64], 27
vbmi2_shift_00514:
  {evex} vpshldq xmm17{k1}, xmm23, qword ptr [r13+r12*4+64]{1to2}, 27
vbmi2_shift_00515:
  {evex} vpshldq xmm17{k7}{z}, xmm23, qword ptr [r13+r12*4+64]{1to2}, 27
vbmi2_shift_00516:
  {evex} vpshldq ymm17{k1}, ymm23, ymm31, 27
vbmi2_shift_00517:
  {evex} vpshldq ymm17{k7}{z}, ymm23, ymm31, 27
vbmi2_shift_00518:
  {evex} vpshldq ymm17{k1}, ymm23, ymmword ptr [r13+r12*4+64], 27
vbmi2_shift_00519:
  {evex} vpshldq ymm17{k7}{z}, ymm23, ymmword ptr [r13+r12*4+64], 27
vbmi2_shift_00520:
  {evex} vpshldq ymm17{k1}, ymm23, qword ptr [r13+r12*4+64]{1to4}, 27
vbmi2_shift_00521:
  {evex} vpshldq ymm17{k7}{z}, ymm23, qword ptr [r13+r12*4+64]{1to4}, 27
vbmi2_shift_00522:
  {evex} vpshldq zmm17{k1}, zmm23, zmm31, 27
vbmi2_shift_00523:
  {evex} vpshldq zmm17{k7}{z}, zmm23, zmm31, 27
vbmi2_shift_00524:
  {evex} vpshldq zmm17{k1}, zmm23, zmmword ptr [r13+r12*4+64], 27
vbmi2_shift_00525:
  {evex} vpshldq zmm17{k7}{z}, zmm23, zmmword ptr [r13+r12*4+64], 27
vbmi2_shift_00526:
  {evex} vpshldq zmm17{k1}, zmm23, qword ptr [r13+r12*4+64]{1to8}, 27
vbmi2_shift_00527:
  {evex} vpshldq zmm17{k7}{z}, zmm23, qword ptr [r13+r12*4+64]{1to8}, 27
vbmi2_shift_00528:
  {evex} vpshrdw xmm17{k1}, xmm23, xmm31, 27
vbmi2_shift_00529:
  {evex} vpshrdw xmm17{k7}{z}, xmm23, xmm31, 27
vbmi2_shift_00530:
  {evex} vpshrdw xmm17{k1}, xmm23, xmmword ptr [r13+r12*4+64], 27
vbmi2_shift_00531:
  {evex} vpshrdw xmm17{k7}{z}, xmm23, xmmword ptr [r13+r12*4+64], 27
vbmi2_shift_00532:
  {evex} vpshrdw ymm17{k1}, ymm23, ymm31, 27
vbmi2_shift_00533:
  {evex} vpshrdw ymm17{k7}{z}, ymm23, ymm31, 27
vbmi2_shift_00534:
  {evex} vpshrdw ymm17{k1}, ymm23, ymmword ptr [r13+r12*4+64], 27
vbmi2_shift_00535:
  {evex} vpshrdw ymm17{k7}{z}, ymm23, ymmword ptr [r13+r12*4+64], 27
vbmi2_shift_00536:
  {evex} vpshrdw zmm17{k1}, zmm23, zmm31, 27
vbmi2_shift_00537:
  {evex} vpshrdw zmm17{k7}{z}, zmm23, zmm31, 27
vbmi2_shift_00538:
  {evex} vpshrdw zmm17{k1}, zmm23, zmmword ptr [r13+r12*4+64], 27
vbmi2_shift_00539:
  {evex} vpshrdw zmm17{k7}{z}, zmm23, zmmword ptr [r13+r12*4+64], 27
vbmi2_shift_00540:
  {evex} vpshrdd xmm17{k1}, xmm23, xmm31, 27
vbmi2_shift_00541:
  {evex} vpshrdd xmm17{k7}{z}, xmm23, xmm31, 27
vbmi2_shift_00542:
  {evex} vpshrdd xmm17{k1}, xmm23, xmmword ptr [r13+r12*4+64], 27
vbmi2_shift_00543:
  {evex} vpshrdd xmm17{k7}{z}, xmm23, xmmword ptr [r13+r12*4+64], 27
vbmi2_shift_00544:
  {evex} vpshrdd xmm17{k1}, xmm23, dword ptr [r13+r12*4+64]{1to4}, 27
vbmi2_shift_00545:
  {evex} vpshrdd xmm17{k7}{z}, xmm23, dword ptr [r13+r12*4+64]{1to4}, 27
vbmi2_shift_00546:
  {evex} vpshrdd ymm17{k1}, ymm23, ymm31, 27
vbmi2_shift_00547:
  {evex} vpshrdd ymm17{k7}{z}, ymm23, ymm31, 27
vbmi2_shift_00548:
  {evex} vpshrdd ymm17{k1}, ymm23, ymmword ptr [r13+r12*4+64], 27
vbmi2_shift_00549:
  {evex} vpshrdd ymm17{k7}{z}, ymm23, ymmword ptr [r13+r12*4+64], 27
vbmi2_shift_00550:
  {evex} vpshrdd ymm17{k1}, ymm23, dword ptr [r13+r12*4+64]{1to8}, 27
vbmi2_shift_00551:
  {evex} vpshrdd ymm17{k7}{z}, ymm23, dword ptr [r13+r12*4+64]{1to8}, 27
vbmi2_shift_00552:
  {evex} vpshrdd zmm17{k1}, zmm23, zmm31, 27
vbmi2_shift_00553:
  {evex} vpshrdd zmm17{k7}{z}, zmm23, zmm31, 27
vbmi2_shift_00554:
  {evex} vpshrdd zmm17{k1}, zmm23, zmmword ptr [r13+r12*4+64], 27
vbmi2_shift_00555:
  {evex} vpshrdd zmm17{k7}{z}, zmm23, zmmword ptr [r13+r12*4+64], 27
vbmi2_shift_00556:
  {evex} vpshrdd zmm17{k1}, zmm23, dword ptr [r13+r12*4+64]{1to16}, 27
vbmi2_shift_00557:
  {evex} vpshrdd zmm17{k7}{z}, zmm23, dword ptr [r13+r12*4+64]{1to16}, 27
vbmi2_shift_00558:
  {evex} vpshrdq xmm17{k1}, xmm23, xmm31, 27
vbmi2_shift_00559:
  {evex} vpshrdq xmm17{k7}{z}, xmm23, xmm31, 27
vbmi2_shift_00560:
  {evex} vpshrdq xmm17{k1}, xmm23, xmmword ptr [r13+r12*4+64], 27
vbmi2_shift_00561:
  {evex} vpshrdq xmm17{k7}{z}, xmm23, xmmword ptr [r13+r12*4+64], 27
vbmi2_shift_00562:
  {evex} vpshrdq xmm17{k1}, xmm23, qword ptr [r13+r12*4+64]{1to2}, 27
vbmi2_shift_00563:
  {evex} vpshrdq xmm17{k7}{z}, xmm23, qword ptr [r13+r12*4+64]{1to2}, 27
vbmi2_shift_00564:
  {evex} vpshrdq ymm17{k1}, ymm23, ymm31, 27
vbmi2_shift_00565:
  {evex} vpshrdq ymm17{k7}{z}, ymm23, ymm31, 27
vbmi2_shift_00566:
  {evex} vpshrdq ymm17{k1}, ymm23, ymmword ptr [r13+r12*4+64], 27
vbmi2_shift_00567:
  {evex} vpshrdq ymm17{k7}{z}, ymm23, ymmword ptr [r13+r12*4+64], 27
vbmi2_shift_00568:
  {evex} vpshrdq ymm17{k1}, ymm23, qword ptr [r13+r12*4+64]{1to4}, 27
vbmi2_shift_00569:
  {evex} vpshrdq ymm17{k7}{z}, ymm23, qword ptr [r13+r12*4+64]{1to4}, 27
vbmi2_shift_00570:
  {evex} vpshrdq zmm17{k1}, zmm23, zmm31, 27
vbmi2_shift_00571:
  {evex} vpshrdq zmm17{k7}{z}, zmm23, zmm31, 27
vbmi2_shift_00572:
  {evex} vpshrdq zmm17{k1}, zmm23, zmmword ptr [r13+r12*4+64], 27
vbmi2_shift_00573:
  {evex} vpshrdq zmm17{k7}{z}, zmm23, zmmword ptr [r13+r12*4+64], 27
vbmi2_shift_00574:
  {evex} vpshrdq zmm17{k1}, zmm23, qword ptr [r13+r12*4+64]{1to8}, 27
vbmi2_shift_00575:
  {evex} vpshrdq zmm17{k7}{z}, zmm23, qword ptr [r13+r12*4+64]{1to8}, 27
vbmi2_shift_00576:
  {evex} vpshldvw xmm17{k1}, xmm23, xmm31
vbmi2_shift_00577:
  {evex} vpshldvw xmm17{k7}{z}, xmm23, xmm31
vbmi2_shift_00578:
  {evex} vpshldvw xmm17{k1}, xmm23, xmmword ptr [r13+r12*4+64]
vbmi2_shift_00579:
  {evex} vpshldvw xmm17{k7}{z}, xmm23, xmmword ptr [r13+r12*4+64]
vbmi2_shift_00580:
  {evex} vpshldvw ymm17{k1}, ymm23, ymm31
vbmi2_shift_00581:
  {evex} vpshldvw ymm17{k7}{z}, ymm23, ymm31
vbmi2_shift_00582:
  {evex} vpshldvw ymm17{k1}, ymm23, ymmword ptr [r13+r12*4+64]
vbmi2_shift_00583:
  {evex} vpshldvw ymm17{k7}{z}, ymm23, ymmword ptr [r13+r12*4+64]
vbmi2_shift_00584:
  {evex} vpshldvw zmm17{k1}, zmm23, zmm31
vbmi2_shift_00585:
  {evex} vpshldvw zmm17{k7}{z}, zmm23, zmm31
vbmi2_shift_00586:
  {evex} vpshldvw zmm17{k1}, zmm23, zmmword ptr [r13+r12*4+64]
vbmi2_shift_00587:
  {evex} vpshldvw zmm17{k7}{z}, zmm23, zmmword ptr [r13+r12*4+64]
vbmi2_shift_00588:
  {evex} vpshldvd xmm17{k1}, xmm23, xmm31
vbmi2_shift_00589:
  {evex} vpshldvd xmm17{k7}{z}, xmm23, xmm31
vbmi2_shift_00590:
  {evex} vpshldvd xmm17{k1}, xmm23, xmmword ptr [r13+r12*4+64]
vbmi2_shift_00591:
  {evex} vpshldvd xmm17{k7}{z}, xmm23, xmmword ptr [r13+r12*4+64]
vbmi2_shift_00592:
  {evex} vpshldvd xmm17{k1}, xmm23, dword ptr [r13+r12*4+64]{1to4}
vbmi2_shift_00593:
  {evex} vpshldvd xmm17{k7}{z}, xmm23, dword ptr [r13+r12*4+64]{1to4}
vbmi2_shift_00594:
  {evex} vpshldvd ymm17{k1}, ymm23, ymm31
vbmi2_shift_00595:
  {evex} vpshldvd ymm17{k7}{z}, ymm23, ymm31
vbmi2_shift_00596:
  {evex} vpshldvd ymm17{k1}, ymm23, ymmword ptr [r13+r12*4+64]
vbmi2_shift_00597:
  {evex} vpshldvd ymm17{k7}{z}, ymm23, ymmword ptr [r13+r12*4+64]
vbmi2_shift_00598:
  {evex} vpshldvd ymm17{k1}, ymm23, dword ptr [r13+r12*4+64]{1to8}
vbmi2_shift_00599:
  {evex} vpshldvd ymm17{k7}{z}, ymm23, dword ptr [r13+r12*4+64]{1to8}
vbmi2_shift_00600:
  {evex} vpshldvd zmm17{k1}, zmm23, zmm31
vbmi2_shift_00601:
  {evex} vpshldvd zmm17{k7}{z}, zmm23, zmm31
vbmi2_shift_00602:
  {evex} vpshldvd zmm17{k1}, zmm23, zmmword ptr [r13+r12*4+64]
vbmi2_shift_00603:
  {evex} vpshldvd zmm17{k7}{z}, zmm23, zmmword ptr [r13+r12*4+64]
vbmi2_shift_00604:
  {evex} vpshldvd zmm17{k1}, zmm23, dword ptr [r13+r12*4+64]{1to16}
vbmi2_shift_00605:
  {evex} vpshldvd zmm17{k7}{z}, zmm23, dword ptr [r13+r12*4+64]{1to16}
vbmi2_shift_00606:
  {evex} vpshldvq xmm17{k1}, xmm23, xmm31
vbmi2_shift_00607:
  {evex} vpshldvq xmm17{k7}{z}, xmm23, xmm31
vbmi2_shift_00608:
  {evex} vpshldvq xmm17{k1}, xmm23, xmmword ptr [r13+r12*4+64]
vbmi2_shift_00609:
  {evex} vpshldvq xmm17{k7}{z}, xmm23, xmmword ptr [r13+r12*4+64]
vbmi2_shift_00610:
  {evex} vpshldvq xmm17{k1}, xmm23, qword ptr [r13+r12*4+64]{1to2}
vbmi2_shift_00611:
  {evex} vpshldvq xmm17{k7}{z}, xmm23, qword ptr [r13+r12*4+64]{1to2}
vbmi2_shift_00612:
  {evex} vpshldvq ymm17{k1}, ymm23, ymm31
vbmi2_shift_00613:
  {evex} vpshldvq ymm17{k7}{z}, ymm23, ymm31
vbmi2_shift_00614:
  {evex} vpshldvq ymm17{k1}, ymm23, ymmword ptr [r13+r12*4+64]
vbmi2_shift_00615:
  {evex} vpshldvq ymm17{k7}{z}, ymm23, ymmword ptr [r13+r12*4+64]
vbmi2_shift_00616:
  {evex} vpshldvq ymm17{k1}, ymm23, qword ptr [r13+r12*4+64]{1to4}
vbmi2_shift_00617:
  {evex} vpshldvq ymm17{k7}{z}, ymm23, qword ptr [r13+r12*4+64]{1to4}
vbmi2_shift_00618:
  {evex} vpshldvq zmm17{k1}, zmm23, zmm31
vbmi2_shift_00619:
  {evex} vpshldvq zmm17{k7}{z}, zmm23, zmm31
vbmi2_shift_00620:
  {evex} vpshldvq zmm17{k1}, zmm23, zmmword ptr [r13+r12*4+64]
vbmi2_shift_00621:
  {evex} vpshldvq zmm17{k7}{z}, zmm23, zmmword ptr [r13+r12*4+64]
vbmi2_shift_00622:
  {evex} vpshldvq zmm17{k1}, zmm23, qword ptr [r13+r12*4+64]{1to8}
vbmi2_shift_00623:
  {evex} vpshldvq zmm17{k7}{z}, zmm23, qword ptr [r13+r12*4+64]{1to8}
vbmi2_shift_00624:
  {evex} vpshrdvw xmm17{k1}, xmm23, xmm31
vbmi2_shift_00625:
  {evex} vpshrdvw xmm17{k7}{z}, xmm23, xmm31
vbmi2_shift_00626:
  {evex} vpshrdvw xmm17{k1}, xmm23, xmmword ptr [r13+r12*4+64]
vbmi2_shift_00627:
  {evex} vpshrdvw xmm17{k7}{z}, xmm23, xmmword ptr [r13+r12*4+64]
vbmi2_shift_00628:
  {evex} vpshrdvw ymm17{k1}, ymm23, ymm31
vbmi2_shift_00629:
  {evex} vpshrdvw ymm17{k7}{z}, ymm23, ymm31
vbmi2_shift_00630:
  {evex} vpshrdvw ymm17{k1}, ymm23, ymmword ptr [r13+r12*4+64]
vbmi2_shift_00631:
  {evex} vpshrdvw ymm17{k7}{z}, ymm23, ymmword ptr [r13+r12*4+64]
vbmi2_shift_00632:
  {evex} vpshrdvw zmm17{k1}, zmm23, zmm31
vbmi2_shift_00633:
  {evex} vpshrdvw zmm17{k7}{z}, zmm23, zmm31
vbmi2_shift_00634:
  {evex} vpshrdvw zmm17{k1}, zmm23, zmmword ptr [r13+r12*4+64]
vbmi2_shift_00635:
  {evex} vpshrdvw zmm17{k7}{z}, zmm23, zmmword ptr [r13+r12*4+64]
vbmi2_shift_00636:
  {evex} vpshrdvd xmm17{k1}, xmm23, xmm31
vbmi2_shift_00637:
  {evex} vpshrdvd xmm17{k7}{z}, xmm23, xmm31
vbmi2_shift_00638:
  {evex} vpshrdvd xmm17{k1}, xmm23, xmmword ptr [r13+r12*4+64]
vbmi2_shift_00639:
  {evex} vpshrdvd xmm17{k7}{z}, xmm23, xmmword ptr [r13+r12*4+64]
vbmi2_shift_00640:
  {evex} vpshrdvd xmm17{k1}, xmm23, dword ptr [r13+r12*4+64]{1to4}
vbmi2_shift_00641:
  {evex} vpshrdvd xmm17{k7}{z}, xmm23, dword ptr [r13+r12*4+64]{1to4}
vbmi2_shift_00642:
  {evex} vpshrdvd ymm17{k1}, ymm23, ymm31
vbmi2_shift_00643:
  {evex} vpshrdvd ymm17{k7}{z}, ymm23, ymm31
vbmi2_shift_00644:
  {evex} vpshrdvd ymm17{k1}, ymm23, ymmword ptr [r13+r12*4+64]
vbmi2_shift_00645:
  {evex} vpshrdvd ymm17{k7}{z}, ymm23, ymmword ptr [r13+r12*4+64]
vbmi2_shift_00646:
  {evex} vpshrdvd ymm17{k1}, ymm23, dword ptr [r13+r12*4+64]{1to8}
vbmi2_shift_00647:
  {evex} vpshrdvd ymm17{k7}{z}, ymm23, dword ptr [r13+r12*4+64]{1to8}
vbmi2_shift_00648:
  {evex} vpshrdvd zmm17{k1}, zmm23, zmm31
vbmi2_shift_00649:
  {evex} vpshrdvd zmm17{k7}{z}, zmm23, zmm31
vbmi2_shift_00650:
  {evex} vpshrdvd zmm17{k1}, zmm23, zmmword ptr [r13+r12*4+64]
vbmi2_shift_00651:
  {evex} vpshrdvd zmm17{k7}{z}, zmm23, zmmword ptr [r13+r12*4+64]
vbmi2_shift_00652:
  {evex} vpshrdvd zmm17{k1}, zmm23, dword ptr [r13+r12*4+64]{1to16}
vbmi2_shift_00653:
  {evex} vpshrdvd zmm17{k7}{z}, zmm23, dword ptr [r13+r12*4+64]{1to16}
vbmi2_shift_00654:
  {evex} vpshrdvq xmm17{k1}, xmm23, xmm31
vbmi2_shift_00655:
  {evex} vpshrdvq xmm17{k7}{z}, xmm23, xmm31
vbmi2_shift_00656:
  {evex} vpshrdvq xmm17{k1}, xmm23, xmmword ptr [r13+r12*4+64]
vbmi2_shift_00657:
  {evex} vpshrdvq xmm17{k7}{z}, xmm23, xmmword ptr [r13+r12*4+64]
vbmi2_shift_00658:
  {evex} vpshrdvq xmm17{k1}, xmm23, qword ptr [r13+r12*4+64]{1to2}
vbmi2_shift_00659:
  {evex} vpshrdvq xmm17{k7}{z}, xmm23, qword ptr [r13+r12*4+64]{1to2}
vbmi2_shift_00660:
  {evex} vpshrdvq ymm17{k1}, ymm23, ymm31
vbmi2_shift_00661:
  {evex} vpshrdvq ymm17{k7}{z}, ymm23, ymm31
vbmi2_shift_00662:
  {evex} vpshrdvq ymm17{k1}, ymm23, ymmword ptr [r13+r12*4+64]
vbmi2_shift_00663:
  {evex} vpshrdvq ymm17{k7}{z}, ymm23, ymmword ptr [r13+r12*4+64]
vbmi2_shift_00664:
  {evex} vpshrdvq ymm17{k1}, ymm23, qword ptr [r13+r12*4+64]{1to4}
vbmi2_shift_00665:
  {evex} vpshrdvq ymm17{k7}{z}, ymm23, qword ptr [r13+r12*4+64]{1to4}
vbmi2_shift_00666:
  {evex} vpshrdvq zmm17{k1}, zmm23, zmm31
vbmi2_shift_00667:
  {evex} vpshrdvq zmm17{k7}{z}, zmm23, zmm31
vbmi2_shift_00668:
  {evex} vpshrdvq zmm17{k1}, zmm23, zmmword ptr [r13+r12*4+64]
vbmi2_shift_00669:
  {evex} vpshrdvq zmm17{k7}{z}, zmm23, zmmword ptr [r13+r12*4+64]
vbmi2_shift_00670:
  {evex} vpshrdvq zmm17{k1}, zmm23, qword ptr [r13+r12*4+64]{1to8}
vbmi2_shift_00671:
  {evex} vpshrdvq zmm17{k7}{z}, zmm23, qword ptr [r13+r12*4+64]{1to8}
vbmi2_shift_00672:
  {evex} vpshldw xmm17{k2}, xmm23, xmmword ptr [r13-2064], 27
vbmi2_shift_00673:
  {evex} vpshldw xmm17{k2}, xmm23, xmmword ptr [r13-2048], 27
vbmi2_shift_00674:
  {evex} vpshldw xmm17{k2}, xmm23, xmmword ptr [r13-2032], 27
vbmi2_shift_00675:
  {evex} vpshldw xmm17{k2}, xmm23, xmmword ptr [r13-16], 27
vbmi2_shift_00676:
  {evex} vpshldw xmm17{k2}, xmm23, xmmword ptr [r13+0], 27
vbmi2_shift_00677:
  {evex} vpshldw xmm17{k2}, xmm23, xmmword ptr [r13+16], 27
vbmi2_shift_00678:
  {evex} vpshldw xmm17{k2}, xmm23, xmmword ptr [r13+2016], 27
vbmi2_shift_00679:
  {evex} vpshldw xmm17{k2}, xmm23, xmmword ptr [r13+2032], 27
vbmi2_shift_00680:
  {evex} vpshldw xmm17{k2}, xmm23, xmmword ptr [r13+2048], 27
vbmi2_shift_00681:
  {evex} vpshldw ymm17{k2}, ymm23, ymmword ptr [r13-4128], 27
vbmi2_shift_00682:
  {evex} vpshldw ymm17{k2}, ymm23, ymmword ptr [r13-4096], 27
vbmi2_shift_00683:
  {evex} vpshldw ymm17{k2}, ymm23, ymmword ptr [r13-4064], 27
vbmi2_shift_00684:
  {evex} vpshldw ymm17{k2}, ymm23, ymmword ptr [r13-32], 27
vbmi2_shift_00685:
  {evex} vpshldw ymm17{k2}, ymm23, ymmword ptr [r13+0], 27
vbmi2_shift_00686:
  {evex} vpshldw ymm17{k2}, ymm23, ymmword ptr [r13+32], 27
vbmi2_shift_00687:
  {evex} vpshldw ymm17{k2}, ymm23, ymmword ptr [r13+4032], 27
vbmi2_shift_00688:
  {evex} vpshldw ymm17{k2}, ymm23, ymmword ptr [r13+4064], 27
vbmi2_shift_00689:
  {evex} vpshldw ymm17{k2}, ymm23, ymmword ptr [r13+4096], 27
vbmi2_shift_00690:
  {evex} vpshldw zmm17{k2}, zmm23, zmmword ptr [r13-8256], 27
vbmi2_shift_00691:
  {evex} vpshldw zmm17{k2}, zmm23, zmmword ptr [r13-8192], 27
vbmi2_shift_00692:
  {evex} vpshldw zmm17{k2}, zmm23, zmmword ptr [r13-8128], 27
vbmi2_shift_00693:
  {evex} vpshldw zmm17{k2}, zmm23, zmmword ptr [r13-64], 27
vbmi2_shift_00694:
  {evex} vpshldw zmm17{k2}, zmm23, zmmword ptr [r13+0], 27
vbmi2_shift_00695:
  {evex} vpshldw zmm17{k2}, zmm23, zmmword ptr [r13+64], 27
vbmi2_shift_00696:
  {evex} vpshldw zmm17{k2}, zmm23, zmmword ptr [r13+8064], 27
vbmi2_shift_00697:
  {evex} vpshldw zmm17{k2}, zmm23, zmmword ptr [r13+8128], 27
vbmi2_shift_00698:
  {evex} vpshldw zmm17{k2}, zmm23, zmmword ptr [r13+8192], 27
vbmi2_shift_00699:
  {evex} vpshldd xmm17{k2}, xmm23, xmmword ptr [r13-2064], 27
vbmi2_shift_00700:
  {evex} vpshldd xmm17{k2}, xmm23, xmmword ptr [r13-2048], 27
vbmi2_shift_00701:
  {evex} vpshldd xmm17{k2}, xmm23, xmmword ptr [r13-2032], 27
vbmi2_shift_00702:
  {evex} vpshldd xmm17{k2}, xmm23, xmmword ptr [r13-16], 27
vbmi2_shift_00703:
  {evex} vpshldd xmm17{k2}, xmm23, xmmword ptr [r13+0], 27
vbmi2_shift_00704:
  {evex} vpshldd xmm17{k2}, xmm23, xmmword ptr [r13+16], 27
vbmi2_shift_00705:
  {evex} vpshldd xmm17{k2}, xmm23, xmmword ptr [r13+2016], 27
vbmi2_shift_00706:
  {evex} vpshldd xmm17{k2}, xmm23, xmmword ptr [r13+2032], 27
vbmi2_shift_00707:
  {evex} vpshldd xmm17{k2}, xmm23, xmmword ptr [r13+2048], 27
vbmi2_shift_00708:
  {evex} vpshldd xmm17{k2}, xmm23, dword ptr [r13-516]{1to4}, 27
vbmi2_shift_00709:
  {evex} vpshldd xmm17{k2}, xmm23, dword ptr [r13-512]{1to4}, 27
vbmi2_shift_00710:
  {evex} vpshldd xmm17{k2}, xmm23, dword ptr [r13-508]{1to4}, 27
vbmi2_shift_00711:
  {evex} vpshldd xmm17{k2}, xmm23, dword ptr [r13-4]{1to4}, 27
vbmi2_shift_00712:
  {evex} vpshldd xmm17{k2}, xmm23, dword ptr [r13+0]{1to4}, 27
vbmi2_shift_00713:
  {evex} vpshldd xmm17{k2}, xmm23, dword ptr [r13+4]{1to4}, 27
vbmi2_shift_00714:
  {evex} vpshldd xmm17{k2}, xmm23, dword ptr [r13+504]{1to4}, 27
vbmi2_shift_00715:
  {evex} vpshldd xmm17{k2}, xmm23, dword ptr [r13+508]{1to4}, 27
vbmi2_shift_00716:
  {evex} vpshldd xmm17{k2}, xmm23, dword ptr [r13+512]{1to4}, 27
vbmi2_shift_00717:
  {evex} vpshldd ymm17{k2}, ymm23, ymmword ptr [r13-4128], 27
vbmi2_shift_00718:
  {evex} vpshldd ymm17{k2}, ymm23, ymmword ptr [r13-4096], 27
vbmi2_shift_00719:
  {evex} vpshldd ymm17{k2}, ymm23, ymmword ptr [r13-4064], 27
vbmi2_shift_00720:
  {evex} vpshldd ymm17{k2}, ymm23, ymmword ptr [r13-32], 27
vbmi2_shift_00721:
  {evex} vpshldd ymm17{k2}, ymm23, ymmword ptr [r13+0], 27
vbmi2_shift_00722:
  {evex} vpshldd ymm17{k2}, ymm23, ymmword ptr [r13+32], 27
vbmi2_shift_00723:
  {evex} vpshldd ymm17{k2}, ymm23, ymmword ptr [r13+4032], 27
vbmi2_shift_00724:
  {evex} vpshldd ymm17{k2}, ymm23, ymmword ptr [r13+4064], 27
vbmi2_shift_00725:
  {evex} vpshldd ymm17{k2}, ymm23, ymmword ptr [r13+4096], 27
vbmi2_shift_00726:
  {evex} vpshldd ymm17{k2}, ymm23, dword ptr [r13-516]{1to8}, 27
vbmi2_shift_00727:
  {evex} vpshldd ymm17{k2}, ymm23, dword ptr [r13-512]{1to8}, 27
vbmi2_shift_00728:
  {evex} vpshldd ymm17{k2}, ymm23, dword ptr [r13-508]{1to8}, 27
vbmi2_shift_00729:
  {evex} vpshldd ymm17{k2}, ymm23, dword ptr [r13-4]{1to8}, 27
vbmi2_shift_00730:
  {evex} vpshldd ymm17{k2}, ymm23, dword ptr [r13+0]{1to8}, 27
vbmi2_shift_00731:
  {evex} vpshldd ymm17{k2}, ymm23, dword ptr [r13+4]{1to8}, 27
vbmi2_shift_00732:
  {evex} vpshldd ymm17{k2}, ymm23, dword ptr [r13+504]{1to8}, 27
vbmi2_shift_00733:
  {evex} vpshldd ymm17{k2}, ymm23, dword ptr [r13+508]{1to8}, 27
vbmi2_shift_00734:
  {evex} vpshldd ymm17{k2}, ymm23, dword ptr [r13+512]{1to8}, 27
vbmi2_shift_00735:
  {evex} vpshldd zmm17{k2}, zmm23, zmmword ptr [r13-8256], 27
vbmi2_shift_00736:
  {evex} vpshldd zmm17{k2}, zmm23, zmmword ptr [r13-8192], 27
vbmi2_shift_00737:
  {evex} vpshldd zmm17{k2}, zmm23, zmmword ptr [r13-8128], 27
vbmi2_shift_00738:
  {evex} vpshldd zmm17{k2}, zmm23, zmmword ptr [r13-64], 27
vbmi2_shift_00739:
  {evex} vpshldd zmm17{k2}, zmm23, zmmword ptr [r13+0], 27
vbmi2_shift_00740:
  {evex} vpshldd zmm17{k2}, zmm23, zmmword ptr [r13+64], 27
vbmi2_shift_00741:
  {evex} vpshldd zmm17{k2}, zmm23, zmmword ptr [r13+8064], 27
vbmi2_shift_00742:
  {evex} vpshldd zmm17{k2}, zmm23, zmmword ptr [r13+8128], 27
vbmi2_shift_00743:
  {evex} vpshldd zmm17{k2}, zmm23, zmmword ptr [r13+8192], 27
vbmi2_shift_00744:
  {evex} vpshldd zmm17{k2}, zmm23, dword ptr [r13-516]{1to16}, 27
vbmi2_shift_00745:
  {evex} vpshldd zmm17{k2}, zmm23, dword ptr [r13-512]{1to16}, 27
vbmi2_shift_00746:
  {evex} vpshldd zmm17{k2}, zmm23, dword ptr [r13-508]{1to16}, 27
vbmi2_shift_00747:
  {evex} vpshldd zmm17{k2}, zmm23, dword ptr [r13-4]{1to16}, 27
vbmi2_shift_00748:
  {evex} vpshldd zmm17{k2}, zmm23, dword ptr [r13+0]{1to16}, 27
vbmi2_shift_00749:
  {evex} vpshldd zmm17{k2}, zmm23, dword ptr [r13+4]{1to16}, 27
vbmi2_shift_00750:
  {evex} vpshldd zmm17{k2}, zmm23, dword ptr [r13+504]{1to16}, 27
vbmi2_shift_00751:
  {evex} vpshldd zmm17{k2}, zmm23, dword ptr [r13+508]{1to16}, 27
vbmi2_shift_00752:
  {evex} vpshldd zmm17{k2}, zmm23, dword ptr [r13+512]{1to16}, 27
vbmi2_shift_00753:
  {evex} vpshldq xmm17{k2}, xmm23, xmmword ptr [r13-2064], 27
vbmi2_shift_00754:
  {evex} vpshldq xmm17{k2}, xmm23, xmmword ptr [r13-2048], 27
vbmi2_shift_00755:
  {evex} vpshldq xmm17{k2}, xmm23, xmmword ptr [r13-2032], 27
vbmi2_shift_00756:
  {evex} vpshldq xmm17{k2}, xmm23, xmmword ptr [r13-16], 27
vbmi2_shift_00757:
  {evex} vpshldq xmm17{k2}, xmm23, xmmword ptr [r13+0], 27
vbmi2_shift_00758:
  {evex} vpshldq xmm17{k2}, xmm23, xmmword ptr [r13+16], 27
vbmi2_shift_00759:
  {evex} vpshldq xmm17{k2}, xmm23, xmmword ptr [r13+2016], 27
vbmi2_shift_00760:
  {evex} vpshldq xmm17{k2}, xmm23, xmmword ptr [r13+2032], 27
vbmi2_shift_00761:
  {evex} vpshldq xmm17{k2}, xmm23, xmmword ptr [r13+2048], 27
vbmi2_shift_00762:
  {evex} vpshldq xmm17{k2}, xmm23, qword ptr [r13-1032]{1to2}, 27
vbmi2_shift_00763:
  {evex} vpshldq xmm17{k2}, xmm23, qword ptr [r13-1024]{1to2}, 27
vbmi2_shift_00764:
  {evex} vpshldq xmm17{k2}, xmm23, qword ptr [r13-1016]{1to2}, 27
vbmi2_shift_00765:
  {evex} vpshldq xmm17{k2}, xmm23, qword ptr [r13-8]{1to2}, 27
vbmi2_shift_00766:
  {evex} vpshldq xmm17{k2}, xmm23, qword ptr [r13+0]{1to2}, 27
vbmi2_shift_00767:
  {evex} vpshldq xmm17{k2}, xmm23, qword ptr [r13+8]{1to2}, 27
vbmi2_shift_00768:
  {evex} vpshldq xmm17{k2}, xmm23, qword ptr [r13+1008]{1to2}, 27
vbmi2_shift_00769:
  {evex} vpshldq xmm17{k2}, xmm23, qword ptr [r13+1016]{1to2}, 27
vbmi2_shift_00770:
  {evex} vpshldq xmm17{k2}, xmm23, qword ptr [r13+1024]{1to2}, 27
vbmi2_shift_00771:
  {evex} vpshldq ymm17{k2}, ymm23, ymmword ptr [r13-4128], 27
vbmi2_shift_00772:
  {evex} vpshldq ymm17{k2}, ymm23, ymmword ptr [r13-4096], 27
vbmi2_shift_00773:
  {evex} vpshldq ymm17{k2}, ymm23, ymmword ptr [r13-4064], 27
vbmi2_shift_00774:
  {evex} vpshldq ymm17{k2}, ymm23, ymmword ptr [r13-32], 27
vbmi2_shift_00775:
  {evex} vpshldq ymm17{k2}, ymm23, ymmword ptr [r13+0], 27
vbmi2_shift_00776:
  {evex} vpshldq ymm17{k2}, ymm23, ymmword ptr [r13+32], 27
vbmi2_shift_00777:
  {evex} vpshldq ymm17{k2}, ymm23, ymmword ptr [r13+4032], 27
vbmi2_shift_00778:
  {evex} vpshldq ymm17{k2}, ymm23, ymmword ptr [r13+4064], 27
vbmi2_shift_00779:
  {evex} vpshldq ymm17{k2}, ymm23, ymmword ptr [r13+4096], 27
vbmi2_shift_00780:
  {evex} vpshldq ymm17{k2}, ymm23, qword ptr [r13-1032]{1to4}, 27
vbmi2_shift_00781:
  {evex} vpshldq ymm17{k2}, ymm23, qword ptr [r13-1024]{1to4}, 27
vbmi2_shift_00782:
  {evex} vpshldq ymm17{k2}, ymm23, qword ptr [r13-1016]{1to4}, 27
vbmi2_shift_00783:
  {evex} vpshldq ymm17{k2}, ymm23, qword ptr [r13-8]{1to4}, 27
vbmi2_shift_00784:
  {evex} vpshldq ymm17{k2}, ymm23, qword ptr [r13+0]{1to4}, 27
vbmi2_shift_00785:
  {evex} vpshldq ymm17{k2}, ymm23, qword ptr [r13+8]{1to4}, 27
vbmi2_shift_00786:
  {evex} vpshldq ymm17{k2}, ymm23, qword ptr [r13+1008]{1to4}, 27
vbmi2_shift_00787:
  {evex} vpshldq ymm17{k2}, ymm23, qword ptr [r13+1016]{1to4}, 27
vbmi2_shift_00788:
  {evex} vpshldq ymm17{k2}, ymm23, qword ptr [r13+1024]{1to4}, 27
vbmi2_shift_00789:
  {evex} vpshldq zmm17{k2}, zmm23, zmmword ptr [r13-8256], 27
vbmi2_shift_00790:
  {evex} vpshldq zmm17{k2}, zmm23, zmmword ptr [r13-8192], 27
vbmi2_shift_00791:
  {evex} vpshldq zmm17{k2}, zmm23, zmmword ptr [r13-8128], 27
vbmi2_shift_00792:
  {evex} vpshldq zmm17{k2}, zmm23, zmmword ptr [r13-64], 27
vbmi2_shift_00793:
  {evex} vpshldq zmm17{k2}, zmm23, zmmword ptr [r13+0], 27
vbmi2_shift_00794:
  {evex} vpshldq zmm17{k2}, zmm23, zmmword ptr [r13+64], 27
vbmi2_shift_00795:
  {evex} vpshldq zmm17{k2}, zmm23, zmmword ptr [r13+8064], 27
vbmi2_shift_00796:
  {evex} vpshldq zmm17{k2}, zmm23, zmmword ptr [r13+8128], 27
vbmi2_shift_00797:
  {evex} vpshldq zmm17{k2}, zmm23, zmmword ptr [r13+8192], 27
vbmi2_shift_00798:
  {evex} vpshldq zmm17{k2}, zmm23, qword ptr [r13-1032]{1to8}, 27
vbmi2_shift_00799:
  {evex} vpshldq zmm17{k2}, zmm23, qword ptr [r13-1024]{1to8}, 27
vbmi2_shift_00800:
  {evex} vpshldq zmm17{k2}, zmm23, qword ptr [r13-1016]{1to8}, 27
vbmi2_shift_00801:
  {evex} vpshldq zmm17{k2}, zmm23, qword ptr [r13-8]{1to8}, 27
vbmi2_shift_00802:
  {evex} vpshldq zmm17{k2}, zmm23, qword ptr [r13+0]{1to8}, 27
vbmi2_shift_00803:
  {evex} vpshldq zmm17{k2}, zmm23, qword ptr [r13+8]{1to8}, 27
vbmi2_shift_00804:
  {evex} vpshldq zmm17{k2}, zmm23, qword ptr [r13+1008]{1to8}, 27
vbmi2_shift_00805:
  {evex} vpshldq zmm17{k2}, zmm23, qword ptr [r13+1016]{1to8}, 27
vbmi2_shift_00806:
  {evex} vpshldq zmm17{k2}, zmm23, qword ptr [r13+1024]{1to8}, 27
vbmi2_shift_00807:
  {evex} vpshrdw xmm17{k2}, xmm23, xmmword ptr [r13-2064], 27
vbmi2_shift_00808:
  {evex} vpshrdw xmm17{k2}, xmm23, xmmword ptr [r13-2048], 27
vbmi2_shift_00809:
  {evex} vpshrdw xmm17{k2}, xmm23, xmmword ptr [r13-2032], 27
vbmi2_shift_00810:
  {evex} vpshrdw xmm17{k2}, xmm23, xmmword ptr [r13-16], 27
vbmi2_shift_00811:
  {evex} vpshrdw xmm17{k2}, xmm23, xmmword ptr [r13+0], 27
vbmi2_shift_00812:
  {evex} vpshrdw xmm17{k2}, xmm23, xmmword ptr [r13+16], 27
vbmi2_shift_00813:
  {evex} vpshrdw xmm17{k2}, xmm23, xmmword ptr [r13+2016], 27
vbmi2_shift_00814:
  {evex} vpshrdw xmm17{k2}, xmm23, xmmword ptr [r13+2032], 27
vbmi2_shift_00815:
  {evex} vpshrdw xmm17{k2}, xmm23, xmmword ptr [r13+2048], 27
vbmi2_shift_00816:
  {evex} vpshrdw ymm17{k2}, ymm23, ymmword ptr [r13-4128], 27
vbmi2_shift_00817:
  {evex} vpshrdw ymm17{k2}, ymm23, ymmword ptr [r13-4096], 27
vbmi2_shift_00818:
  {evex} vpshrdw ymm17{k2}, ymm23, ymmword ptr [r13-4064], 27
vbmi2_shift_00819:
  {evex} vpshrdw ymm17{k2}, ymm23, ymmword ptr [r13-32], 27
vbmi2_shift_00820:
  {evex} vpshrdw ymm17{k2}, ymm23, ymmword ptr [r13+0], 27
vbmi2_shift_00821:
  {evex} vpshrdw ymm17{k2}, ymm23, ymmword ptr [r13+32], 27
vbmi2_shift_00822:
  {evex} vpshrdw ymm17{k2}, ymm23, ymmword ptr [r13+4032], 27
vbmi2_shift_00823:
  {evex} vpshrdw ymm17{k2}, ymm23, ymmword ptr [r13+4064], 27
vbmi2_shift_00824:
  {evex} vpshrdw ymm17{k2}, ymm23, ymmword ptr [r13+4096], 27
vbmi2_shift_00825:
  {evex} vpshrdw zmm17{k2}, zmm23, zmmword ptr [r13-8256], 27
vbmi2_shift_00826:
  {evex} vpshrdw zmm17{k2}, zmm23, zmmword ptr [r13-8192], 27
vbmi2_shift_00827:
  {evex} vpshrdw zmm17{k2}, zmm23, zmmword ptr [r13-8128], 27
vbmi2_shift_00828:
  {evex} vpshrdw zmm17{k2}, zmm23, zmmword ptr [r13-64], 27
vbmi2_shift_00829:
  {evex} vpshrdw zmm17{k2}, zmm23, zmmword ptr [r13+0], 27
vbmi2_shift_00830:
  {evex} vpshrdw zmm17{k2}, zmm23, zmmword ptr [r13+64], 27
vbmi2_shift_00831:
  {evex} vpshrdw zmm17{k2}, zmm23, zmmword ptr [r13+8064], 27
vbmi2_shift_00832:
  {evex} vpshrdw zmm17{k2}, zmm23, zmmword ptr [r13+8128], 27
vbmi2_shift_00833:
  {evex} vpshrdw zmm17{k2}, zmm23, zmmword ptr [r13+8192], 27
vbmi2_shift_00834:
  {evex} vpshrdd xmm17{k2}, xmm23, xmmword ptr [r13-2064], 27
vbmi2_shift_00835:
  {evex} vpshrdd xmm17{k2}, xmm23, xmmword ptr [r13-2048], 27
vbmi2_shift_00836:
  {evex} vpshrdd xmm17{k2}, xmm23, xmmword ptr [r13-2032], 27
vbmi2_shift_00837:
  {evex} vpshrdd xmm17{k2}, xmm23, xmmword ptr [r13-16], 27
vbmi2_shift_00838:
  {evex} vpshrdd xmm17{k2}, xmm23, xmmword ptr [r13+0], 27
vbmi2_shift_00839:
  {evex} vpshrdd xmm17{k2}, xmm23, xmmword ptr [r13+16], 27
vbmi2_shift_00840:
  {evex} vpshrdd xmm17{k2}, xmm23, xmmword ptr [r13+2016], 27
vbmi2_shift_00841:
  {evex} vpshrdd xmm17{k2}, xmm23, xmmword ptr [r13+2032], 27
vbmi2_shift_00842:
  {evex} vpshrdd xmm17{k2}, xmm23, xmmword ptr [r13+2048], 27
vbmi2_shift_00843:
  {evex} vpshrdd xmm17{k2}, xmm23, dword ptr [r13-516]{1to4}, 27
vbmi2_shift_00844:
  {evex} vpshrdd xmm17{k2}, xmm23, dword ptr [r13-512]{1to4}, 27
vbmi2_shift_00845:
  {evex} vpshrdd xmm17{k2}, xmm23, dword ptr [r13-508]{1to4}, 27
vbmi2_shift_00846:
  {evex} vpshrdd xmm17{k2}, xmm23, dword ptr [r13-4]{1to4}, 27
vbmi2_shift_00847:
  {evex} vpshrdd xmm17{k2}, xmm23, dword ptr [r13+0]{1to4}, 27
vbmi2_shift_00848:
  {evex} vpshrdd xmm17{k2}, xmm23, dword ptr [r13+4]{1to4}, 27
vbmi2_shift_00849:
  {evex} vpshrdd xmm17{k2}, xmm23, dword ptr [r13+504]{1to4}, 27
vbmi2_shift_00850:
  {evex} vpshrdd xmm17{k2}, xmm23, dword ptr [r13+508]{1to4}, 27
vbmi2_shift_00851:
  {evex} vpshrdd xmm17{k2}, xmm23, dword ptr [r13+512]{1to4}, 27
vbmi2_shift_00852:
  {evex} vpshrdd ymm17{k2}, ymm23, ymmword ptr [r13-4128], 27
vbmi2_shift_00853:
  {evex} vpshrdd ymm17{k2}, ymm23, ymmword ptr [r13-4096], 27
vbmi2_shift_00854:
  {evex} vpshrdd ymm17{k2}, ymm23, ymmword ptr [r13-4064], 27
vbmi2_shift_00855:
  {evex} vpshrdd ymm17{k2}, ymm23, ymmword ptr [r13-32], 27
vbmi2_shift_00856:
  {evex} vpshrdd ymm17{k2}, ymm23, ymmword ptr [r13+0], 27
vbmi2_shift_00857:
  {evex} vpshrdd ymm17{k2}, ymm23, ymmword ptr [r13+32], 27
vbmi2_shift_00858:
  {evex} vpshrdd ymm17{k2}, ymm23, ymmword ptr [r13+4032], 27
vbmi2_shift_00859:
  {evex} vpshrdd ymm17{k2}, ymm23, ymmword ptr [r13+4064], 27
vbmi2_shift_00860:
  {evex} vpshrdd ymm17{k2}, ymm23, ymmword ptr [r13+4096], 27
vbmi2_shift_00861:
  {evex} vpshrdd ymm17{k2}, ymm23, dword ptr [r13-516]{1to8}, 27
vbmi2_shift_00862:
  {evex} vpshrdd ymm17{k2}, ymm23, dword ptr [r13-512]{1to8}, 27
vbmi2_shift_00863:
  {evex} vpshrdd ymm17{k2}, ymm23, dword ptr [r13-508]{1to8}, 27
vbmi2_shift_00864:
  {evex} vpshrdd ymm17{k2}, ymm23, dword ptr [r13-4]{1to8}, 27
vbmi2_shift_00865:
  {evex} vpshrdd ymm17{k2}, ymm23, dword ptr [r13+0]{1to8}, 27
vbmi2_shift_00866:
  {evex} vpshrdd ymm17{k2}, ymm23, dword ptr [r13+4]{1to8}, 27
vbmi2_shift_00867:
  {evex} vpshrdd ymm17{k2}, ymm23, dword ptr [r13+504]{1to8}, 27
vbmi2_shift_00868:
  {evex} vpshrdd ymm17{k2}, ymm23, dword ptr [r13+508]{1to8}, 27
vbmi2_shift_00869:
  {evex} vpshrdd ymm17{k2}, ymm23, dword ptr [r13+512]{1to8}, 27
vbmi2_shift_00870:
  {evex} vpshrdd zmm17{k2}, zmm23, zmmword ptr [r13-8256], 27
vbmi2_shift_00871:
  {evex} vpshrdd zmm17{k2}, zmm23, zmmword ptr [r13-8192], 27
vbmi2_shift_00872:
  {evex} vpshrdd zmm17{k2}, zmm23, zmmword ptr [r13-8128], 27
vbmi2_shift_00873:
  {evex} vpshrdd zmm17{k2}, zmm23, zmmword ptr [r13-64], 27
vbmi2_shift_00874:
  {evex} vpshrdd zmm17{k2}, zmm23, zmmword ptr [r13+0], 27
vbmi2_shift_00875:
  {evex} vpshrdd zmm17{k2}, zmm23, zmmword ptr [r13+64], 27
vbmi2_shift_00876:
  {evex} vpshrdd zmm17{k2}, zmm23, zmmword ptr [r13+8064], 27
vbmi2_shift_00877:
  {evex} vpshrdd zmm17{k2}, zmm23, zmmword ptr [r13+8128], 27
vbmi2_shift_00878:
  {evex} vpshrdd zmm17{k2}, zmm23, zmmword ptr [r13+8192], 27
vbmi2_shift_00879:
  {evex} vpshrdd zmm17{k2}, zmm23, dword ptr [r13-516]{1to16}, 27
vbmi2_shift_00880:
  {evex} vpshrdd zmm17{k2}, zmm23, dword ptr [r13-512]{1to16}, 27
vbmi2_shift_00881:
  {evex} vpshrdd zmm17{k2}, zmm23, dword ptr [r13-508]{1to16}, 27
vbmi2_shift_00882:
  {evex} vpshrdd zmm17{k2}, zmm23, dword ptr [r13-4]{1to16}, 27
vbmi2_shift_00883:
  {evex} vpshrdd zmm17{k2}, zmm23, dword ptr [r13+0]{1to16}, 27
vbmi2_shift_00884:
  {evex} vpshrdd zmm17{k2}, zmm23, dword ptr [r13+4]{1to16}, 27
vbmi2_shift_00885:
  {evex} vpshrdd zmm17{k2}, zmm23, dword ptr [r13+504]{1to16}, 27
vbmi2_shift_00886:
  {evex} vpshrdd zmm17{k2}, zmm23, dword ptr [r13+508]{1to16}, 27
vbmi2_shift_00887:
  {evex} vpshrdd zmm17{k2}, zmm23, dword ptr [r13+512]{1to16}, 27
vbmi2_shift_00888:
  {evex} vpshrdq xmm17{k2}, xmm23, xmmword ptr [r13-2064], 27
vbmi2_shift_00889:
  {evex} vpshrdq xmm17{k2}, xmm23, xmmword ptr [r13-2048], 27
vbmi2_shift_00890:
  {evex} vpshrdq xmm17{k2}, xmm23, xmmword ptr [r13-2032], 27
vbmi2_shift_00891:
  {evex} vpshrdq xmm17{k2}, xmm23, xmmword ptr [r13-16], 27
vbmi2_shift_00892:
  {evex} vpshrdq xmm17{k2}, xmm23, xmmword ptr [r13+0], 27
vbmi2_shift_00893:
  {evex} vpshrdq xmm17{k2}, xmm23, xmmword ptr [r13+16], 27
vbmi2_shift_00894:
  {evex} vpshrdq xmm17{k2}, xmm23, xmmword ptr [r13+2016], 27
vbmi2_shift_00895:
  {evex} vpshrdq xmm17{k2}, xmm23, xmmword ptr [r13+2032], 27
vbmi2_shift_00896:
  {evex} vpshrdq xmm17{k2}, xmm23, xmmword ptr [r13+2048], 27
vbmi2_shift_00897:
  {evex} vpshrdq xmm17{k2}, xmm23, qword ptr [r13-1032]{1to2}, 27
vbmi2_shift_00898:
  {evex} vpshrdq xmm17{k2}, xmm23, qword ptr [r13-1024]{1to2}, 27
vbmi2_shift_00899:
  {evex} vpshrdq xmm17{k2}, xmm23, qword ptr [r13-1016]{1to2}, 27
vbmi2_shift_00900:
  {evex} vpshrdq xmm17{k2}, xmm23, qword ptr [r13-8]{1to2}, 27
vbmi2_shift_00901:
  {evex} vpshrdq xmm17{k2}, xmm23, qword ptr [r13+0]{1to2}, 27
vbmi2_shift_00902:
  {evex} vpshrdq xmm17{k2}, xmm23, qword ptr [r13+8]{1to2}, 27
vbmi2_shift_00903:
  {evex} vpshrdq xmm17{k2}, xmm23, qword ptr [r13+1008]{1to2}, 27
vbmi2_shift_00904:
  {evex} vpshrdq xmm17{k2}, xmm23, qword ptr [r13+1016]{1to2}, 27
vbmi2_shift_00905:
  {evex} vpshrdq xmm17{k2}, xmm23, qword ptr [r13+1024]{1to2}, 27
vbmi2_shift_00906:
  {evex} vpshrdq ymm17{k2}, ymm23, ymmword ptr [r13-4128], 27
vbmi2_shift_00907:
  {evex} vpshrdq ymm17{k2}, ymm23, ymmword ptr [r13-4096], 27
vbmi2_shift_00908:
  {evex} vpshrdq ymm17{k2}, ymm23, ymmword ptr [r13-4064], 27
vbmi2_shift_00909:
  {evex} vpshrdq ymm17{k2}, ymm23, ymmword ptr [r13-32], 27
vbmi2_shift_00910:
  {evex} vpshrdq ymm17{k2}, ymm23, ymmword ptr [r13+0], 27
vbmi2_shift_00911:
  {evex} vpshrdq ymm17{k2}, ymm23, ymmword ptr [r13+32], 27
vbmi2_shift_00912:
  {evex} vpshrdq ymm17{k2}, ymm23, ymmword ptr [r13+4032], 27
vbmi2_shift_00913:
  {evex} vpshrdq ymm17{k2}, ymm23, ymmword ptr [r13+4064], 27
vbmi2_shift_00914:
  {evex} vpshrdq ymm17{k2}, ymm23, ymmword ptr [r13+4096], 27
vbmi2_shift_00915:
  {evex} vpshrdq ymm17{k2}, ymm23, qword ptr [r13-1032]{1to4}, 27
vbmi2_shift_00916:
  {evex} vpshrdq ymm17{k2}, ymm23, qword ptr [r13-1024]{1to4}, 27
vbmi2_shift_00917:
  {evex} vpshrdq ymm17{k2}, ymm23, qword ptr [r13-1016]{1to4}, 27
vbmi2_shift_00918:
  {evex} vpshrdq ymm17{k2}, ymm23, qword ptr [r13-8]{1to4}, 27
vbmi2_shift_00919:
  {evex} vpshrdq ymm17{k2}, ymm23, qword ptr [r13+0]{1to4}, 27
vbmi2_shift_00920:
  {evex} vpshrdq ymm17{k2}, ymm23, qword ptr [r13+8]{1to4}, 27
vbmi2_shift_00921:
  {evex} vpshrdq ymm17{k2}, ymm23, qword ptr [r13+1008]{1to4}, 27
vbmi2_shift_00922:
  {evex} vpshrdq ymm17{k2}, ymm23, qword ptr [r13+1016]{1to4}, 27
vbmi2_shift_00923:
  {evex} vpshrdq ymm17{k2}, ymm23, qword ptr [r13+1024]{1to4}, 27
vbmi2_shift_00924:
  {evex} vpshrdq zmm17{k2}, zmm23, zmmword ptr [r13-8256], 27
vbmi2_shift_00925:
  {evex} vpshrdq zmm17{k2}, zmm23, zmmword ptr [r13-8192], 27
vbmi2_shift_00926:
  {evex} vpshrdq zmm17{k2}, zmm23, zmmword ptr [r13-8128], 27
vbmi2_shift_00927:
  {evex} vpshrdq zmm17{k2}, zmm23, zmmword ptr [r13-64], 27
vbmi2_shift_00928:
  {evex} vpshrdq zmm17{k2}, zmm23, zmmword ptr [r13+0], 27
vbmi2_shift_00929:
  {evex} vpshrdq zmm17{k2}, zmm23, zmmword ptr [r13+64], 27
vbmi2_shift_00930:
  {evex} vpshrdq zmm17{k2}, zmm23, zmmword ptr [r13+8064], 27
vbmi2_shift_00931:
  {evex} vpshrdq zmm17{k2}, zmm23, zmmword ptr [r13+8128], 27
vbmi2_shift_00932:
  {evex} vpshrdq zmm17{k2}, zmm23, zmmword ptr [r13+8192], 27
vbmi2_shift_00933:
  {evex} vpshrdq zmm17{k2}, zmm23, qword ptr [r13-1032]{1to8}, 27
vbmi2_shift_00934:
  {evex} vpshrdq zmm17{k2}, zmm23, qword ptr [r13-1024]{1to8}, 27
vbmi2_shift_00935:
  {evex} vpshrdq zmm17{k2}, zmm23, qword ptr [r13-1016]{1to8}, 27
vbmi2_shift_00936:
  {evex} vpshrdq zmm17{k2}, zmm23, qword ptr [r13-8]{1to8}, 27
vbmi2_shift_00937:
  {evex} vpshrdq zmm17{k2}, zmm23, qword ptr [r13+0]{1to8}, 27
vbmi2_shift_00938:
  {evex} vpshrdq zmm17{k2}, zmm23, qword ptr [r13+8]{1to8}, 27
vbmi2_shift_00939:
  {evex} vpshrdq zmm17{k2}, zmm23, qword ptr [r13+1008]{1to8}, 27
vbmi2_shift_00940:
  {evex} vpshrdq zmm17{k2}, zmm23, qword ptr [r13+1016]{1to8}, 27
vbmi2_shift_00941:
  {evex} vpshrdq zmm17{k2}, zmm23, qword ptr [r13+1024]{1to8}, 27
vbmi2_shift_00942:
  {evex} vpshldvw xmm17{k2}, xmm23, xmmword ptr [r13-2064]
vbmi2_shift_00943:
  {evex} vpshldvw xmm17{k2}, xmm23, xmmword ptr [r13-2048]
vbmi2_shift_00944:
  {evex} vpshldvw xmm17{k2}, xmm23, xmmword ptr [r13-2032]
vbmi2_shift_00945:
  {evex} vpshldvw xmm17{k2}, xmm23, xmmword ptr [r13-16]
vbmi2_shift_00946:
  {evex} vpshldvw xmm17{k2}, xmm23, xmmword ptr [r13+0]
vbmi2_shift_00947:
  {evex} vpshldvw xmm17{k2}, xmm23, xmmword ptr [r13+16]
vbmi2_shift_00948:
  {evex} vpshldvw xmm17{k2}, xmm23, xmmword ptr [r13+2016]
vbmi2_shift_00949:
  {evex} vpshldvw xmm17{k2}, xmm23, xmmword ptr [r13+2032]
vbmi2_shift_00950:
  {evex} vpshldvw xmm17{k2}, xmm23, xmmword ptr [r13+2048]
vbmi2_shift_00951:
  {evex} vpshldvw ymm17{k2}, ymm23, ymmword ptr [r13-4128]
vbmi2_shift_00952:
  {evex} vpshldvw ymm17{k2}, ymm23, ymmword ptr [r13-4096]
vbmi2_shift_00953:
  {evex} vpshldvw ymm17{k2}, ymm23, ymmword ptr [r13-4064]
vbmi2_shift_00954:
  {evex} vpshldvw ymm17{k2}, ymm23, ymmword ptr [r13-32]
vbmi2_shift_00955:
  {evex} vpshldvw ymm17{k2}, ymm23, ymmword ptr [r13+0]
vbmi2_shift_00956:
  {evex} vpshldvw ymm17{k2}, ymm23, ymmword ptr [r13+32]
vbmi2_shift_00957:
  {evex} vpshldvw ymm17{k2}, ymm23, ymmword ptr [r13+4032]
vbmi2_shift_00958:
  {evex} vpshldvw ymm17{k2}, ymm23, ymmword ptr [r13+4064]
vbmi2_shift_00959:
  {evex} vpshldvw ymm17{k2}, ymm23, ymmword ptr [r13+4096]
vbmi2_shift_00960:
  {evex} vpshldvw zmm17{k2}, zmm23, zmmword ptr [r13-8256]
vbmi2_shift_00961:
  {evex} vpshldvw zmm17{k2}, zmm23, zmmword ptr [r13-8192]
vbmi2_shift_00962:
  {evex} vpshldvw zmm17{k2}, zmm23, zmmword ptr [r13-8128]
vbmi2_shift_00963:
  {evex} vpshldvw zmm17{k2}, zmm23, zmmword ptr [r13-64]
vbmi2_shift_00964:
  {evex} vpshldvw zmm17{k2}, zmm23, zmmword ptr [r13+0]
vbmi2_shift_00965:
  {evex} vpshldvw zmm17{k2}, zmm23, zmmword ptr [r13+64]
vbmi2_shift_00966:
  {evex} vpshldvw zmm17{k2}, zmm23, zmmword ptr [r13+8064]
vbmi2_shift_00967:
  {evex} vpshldvw zmm17{k2}, zmm23, zmmword ptr [r13+8128]
vbmi2_shift_00968:
  {evex} vpshldvw zmm17{k2}, zmm23, zmmword ptr [r13+8192]
vbmi2_shift_00969:
  {evex} vpshldvd xmm17{k2}, xmm23, xmmword ptr [r13-2064]
vbmi2_shift_00970:
  {evex} vpshldvd xmm17{k2}, xmm23, xmmword ptr [r13-2048]
vbmi2_shift_00971:
  {evex} vpshldvd xmm17{k2}, xmm23, xmmword ptr [r13-2032]
vbmi2_shift_00972:
  {evex} vpshldvd xmm17{k2}, xmm23, xmmword ptr [r13-16]
vbmi2_shift_00973:
  {evex} vpshldvd xmm17{k2}, xmm23, xmmword ptr [r13+0]
vbmi2_shift_00974:
  {evex} vpshldvd xmm17{k2}, xmm23, xmmword ptr [r13+16]
vbmi2_shift_00975:
  {evex} vpshldvd xmm17{k2}, xmm23, xmmword ptr [r13+2016]
vbmi2_shift_00976:
  {evex} vpshldvd xmm17{k2}, xmm23, xmmword ptr [r13+2032]
vbmi2_shift_00977:
  {evex} vpshldvd xmm17{k2}, xmm23, xmmword ptr [r13+2048]
vbmi2_shift_00978:
  {evex} vpshldvd xmm17{k2}, xmm23, dword ptr [r13-516]{1to4}
vbmi2_shift_00979:
  {evex} vpshldvd xmm17{k2}, xmm23, dword ptr [r13-512]{1to4}
vbmi2_shift_00980:
  {evex} vpshldvd xmm17{k2}, xmm23, dword ptr [r13-508]{1to4}
vbmi2_shift_00981:
  {evex} vpshldvd xmm17{k2}, xmm23, dword ptr [r13-4]{1to4}
vbmi2_shift_00982:
  {evex} vpshldvd xmm17{k2}, xmm23, dword ptr [r13+0]{1to4}
vbmi2_shift_00983:
  {evex} vpshldvd xmm17{k2}, xmm23, dword ptr [r13+4]{1to4}
vbmi2_shift_00984:
  {evex} vpshldvd xmm17{k2}, xmm23, dword ptr [r13+504]{1to4}
vbmi2_shift_00985:
  {evex} vpshldvd xmm17{k2}, xmm23, dword ptr [r13+508]{1to4}
vbmi2_shift_00986:
  {evex} vpshldvd xmm17{k2}, xmm23, dword ptr [r13+512]{1to4}
vbmi2_shift_00987:
  {evex} vpshldvd ymm17{k2}, ymm23, ymmword ptr [r13-4128]
vbmi2_shift_00988:
  {evex} vpshldvd ymm17{k2}, ymm23, ymmword ptr [r13-4096]
vbmi2_shift_00989:
  {evex} vpshldvd ymm17{k2}, ymm23, ymmword ptr [r13-4064]
vbmi2_shift_00990:
  {evex} vpshldvd ymm17{k2}, ymm23, ymmword ptr [r13-32]
vbmi2_shift_00991:
  {evex} vpshldvd ymm17{k2}, ymm23, ymmword ptr [r13+0]
vbmi2_shift_00992:
  {evex} vpshldvd ymm17{k2}, ymm23, ymmword ptr [r13+32]
vbmi2_shift_00993:
  {evex} vpshldvd ymm17{k2}, ymm23, ymmword ptr [r13+4032]
vbmi2_shift_00994:
  {evex} vpshldvd ymm17{k2}, ymm23, ymmword ptr [r13+4064]
vbmi2_shift_00995:
  {evex} vpshldvd ymm17{k2}, ymm23, ymmword ptr [r13+4096]
vbmi2_shift_00996:
  {evex} vpshldvd ymm17{k2}, ymm23, dword ptr [r13-516]{1to8}
vbmi2_shift_00997:
  {evex} vpshldvd ymm17{k2}, ymm23, dword ptr [r13-512]{1to8}
vbmi2_shift_00998:
  {evex} vpshldvd ymm17{k2}, ymm23, dword ptr [r13-508]{1to8}
vbmi2_shift_00999:
  {evex} vpshldvd ymm17{k2}, ymm23, dword ptr [r13-4]{1to8}
vbmi2_shift_01000:
  {evex} vpshldvd ymm17{k2}, ymm23, dword ptr [r13+0]{1to8}
vbmi2_shift_01001:
  {evex} vpshldvd ymm17{k2}, ymm23, dword ptr [r13+4]{1to8}
vbmi2_shift_01002:
  {evex} vpshldvd ymm17{k2}, ymm23, dword ptr [r13+504]{1to8}
vbmi2_shift_01003:
  {evex} vpshldvd ymm17{k2}, ymm23, dword ptr [r13+508]{1to8}
vbmi2_shift_01004:
  {evex} vpshldvd ymm17{k2}, ymm23, dword ptr [r13+512]{1to8}
vbmi2_shift_01005:
  {evex} vpshldvd zmm17{k2}, zmm23, zmmword ptr [r13-8256]
vbmi2_shift_01006:
  {evex} vpshldvd zmm17{k2}, zmm23, zmmword ptr [r13-8192]
vbmi2_shift_01007:
  {evex} vpshldvd zmm17{k2}, zmm23, zmmword ptr [r13-8128]
vbmi2_shift_01008:
  {evex} vpshldvd zmm17{k2}, zmm23, zmmword ptr [r13-64]
vbmi2_shift_01009:
  {evex} vpshldvd zmm17{k2}, zmm23, zmmword ptr [r13+0]
vbmi2_shift_01010:
  {evex} vpshldvd zmm17{k2}, zmm23, zmmword ptr [r13+64]
vbmi2_shift_01011:
  {evex} vpshldvd zmm17{k2}, zmm23, zmmword ptr [r13+8064]
vbmi2_shift_01012:
  {evex} vpshldvd zmm17{k2}, zmm23, zmmword ptr [r13+8128]
vbmi2_shift_01013:
  {evex} vpshldvd zmm17{k2}, zmm23, zmmword ptr [r13+8192]
vbmi2_shift_01014:
  {evex} vpshldvd zmm17{k2}, zmm23, dword ptr [r13-516]{1to16}
vbmi2_shift_01015:
  {evex} vpshldvd zmm17{k2}, zmm23, dword ptr [r13-512]{1to16}
vbmi2_shift_01016:
  {evex} vpshldvd zmm17{k2}, zmm23, dword ptr [r13-508]{1to16}
vbmi2_shift_01017:
  {evex} vpshldvd zmm17{k2}, zmm23, dword ptr [r13-4]{1to16}
vbmi2_shift_01018:
  {evex} vpshldvd zmm17{k2}, zmm23, dword ptr [r13+0]{1to16}
vbmi2_shift_01019:
  {evex} vpshldvd zmm17{k2}, zmm23, dword ptr [r13+4]{1to16}
vbmi2_shift_01020:
  {evex} vpshldvd zmm17{k2}, zmm23, dword ptr [r13+504]{1to16}
vbmi2_shift_01021:
  {evex} vpshldvd zmm17{k2}, zmm23, dword ptr [r13+508]{1to16}
vbmi2_shift_01022:
  {evex} vpshldvd zmm17{k2}, zmm23, dword ptr [r13+512]{1to16}
vbmi2_shift_01023:
  {evex} vpshldvq xmm17{k2}, xmm23, xmmword ptr [r13-2064]
vbmi2_shift_01024:
  {evex} vpshldvq xmm17{k2}, xmm23, xmmword ptr [r13-2048]
vbmi2_shift_01025:
  {evex} vpshldvq xmm17{k2}, xmm23, xmmword ptr [r13-2032]
vbmi2_shift_01026:
  {evex} vpshldvq xmm17{k2}, xmm23, xmmword ptr [r13-16]
vbmi2_shift_01027:
  {evex} vpshldvq xmm17{k2}, xmm23, xmmword ptr [r13+0]
vbmi2_shift_01028:
  {evex} vpshldvq xmm17{k2}, xmm23, xmmword ptr [r13+16]
vbmi2_shift_01029:
  {evex} vpshldvq xmm17{k2}, xmm23, xmmword ptr [r13+2016]
vbmi2_shift_01030:
  {evex} vpshldvq xmm17{k2}, xmm23, xmmword ptr [r13+2032]
vbmi2_shift_01031:
  {evex} vpshldvq xmm17{k2}, xmm23, xmmword ptr [r13+2048]
vbmi2_shift_01032:
  {evex} vpshldvq xmm17{k2}, xmm23, qword ptr [r13-1032]{1to2}
vbmi2_shift_01033:
  {evex} vpshldvq xmm17{k2}, xmm23, qword ptr [r13-1024]{1to2}
vbmi2_shift_01034:
  {evex} vpshldvq xmm17{k2}, xmm23, qword ptr [r13-1016]{1to2}
vbmi2_shift_01035:
  {evex} vpshldvq xmm17{k2}, xmm23, qword ptr [r13-8]{1to2}
vbmi2_shift_01036:
  {evex} vpshldvq xmm17{k2}, xmm23, qword ptr [r13+0]{1to2}
vbmi2_shift_01037:
  {evex} vpshldvq xmm17{k2}, xmm23, qword ptr [r13+8]{1to2}
vbmi2_shift_01038:
  {evex} vpshldvq xmm17{k2}, xmm23, qword ptr [r13+1008]{1to2}
vbmi2_shift_01039:
  {evex} vpshldvq xmm17{k2}, xmm23, qword ptr [r13+1016]{1to2}
vbmi2_shift_01040:
  {evex} vpshldvq xmm17{k2}, xmm23, qword ptr [r13+1024]{1to2}
vbmi2_shift_01041:
  {evex} vpshldvq ymm17{k2}, ymm23, ymmword ptr [r13-4128]
vbmi2_shift_01042:
  {evex} vpshldvq ymm17{k2}, ymm23, ymmword ptr [r13-4096]
vbmi2_shift_01043:
  {evex} vpshldvq ymm17{k2}, ymm23, ymmword ptr [r13-4064]
vbmi2_shift_01044:
  {evex} vpshldvq ymm17{k2}, ymm23, ymmword ptr [r13-32]
vbmi2_shift_01045:
  {evex} vpshldvq ymm17{k2}, ymm23, ymmword ptr [r13+0]
vbmi2_shift_01046:
  {evex} vpshldvq ymm17{k2}, ymm23, ymmword ptr [r13+32]
vbmi2_shift_01047:
  {evex} vpshldvq ymm17{k2}, ymm23, ymmword ptr [r13+4032]
vbmi2_shift_01048:
  {evex} vpshldvq ymm17{k2}, ymm23, ymmword ptr [r13+4064]
vbmi2_shift_01049:
  {evex} vpshldvq ymm17{k2}, ymm23, ymmword ptr [r13+4096]
vbmi2_shift_01050:
  {evex} vpshldvq ymm17{k2}, ymm23, qword ptr [r13-1032]{1to4}
vbmi2_shift_01051:
  {evex} vpshldvq ymm17{k2}, ymm23, qword ptr [r13-1024]{1to4}
vbmi2_shift_01052:
  {evex} vpshldvq ymm17{k2}, ymm23, qword ptr [r13-1016]{1to4}
vbmi2_shift_01053:
  {evex} vpshldvq ymm17{k2}, ymm23, qword ptr [r13-8]{1to4}
vbmi2_shift_01054:
  {evex} vpshldvq ymm17{k2}, ymm23, qword ptr [r13+0]{1to4}
vbmi2_shift_01055:
  {evex} vpshldvq ymm17{k2}, ymm23, qword ptr [r13+8]{1to4}
vbmi2_shift_01056:
  {evex} vpshldvq ymm17{k2}, ymm23, qword ptr [r13+1008]{1to4}
vbmi2_shift_01057:
  {evex} vpshldvq ymm17{k2}, ymm23, qword ptr [r13+1016]{1to4}
vbmi2_shift_01058:
  {evex} vpshldvq ymm17{k2}, ymm23, qword ptr [r13+1024]{1to4}
vbmi2_shift_01059:
  {evex} vpshldvq zmm17{k2}, zmm23, zmmword ptr [r13-8256]
vbmi2_shift_01060:
  {evex} vpshldvq zmm17{k2}, zmm23, zmmword ptr [r13-8192]
vbmi2_shift_01061:
  {evex} vpshldvq zmm17{k2}, zmm23, zmmword ptr [r13-8128]
vbmi2_shift_01062:
  {evex} vpshldvq zmm17{k2}, zmm23, zmmword ptr [r13-64]
vbmi2_shift_01063:
  {evex} vpshldvq zmm17{k2}, zmm23, zmmword ptr [r13+0]
vbmi2_shift_01064:
  {evex} vpshldvq zmm17{k2}, zmm23, zmmword ptr [r13+64]
vbmi2_shift_01065:
  {evex} vpshldvq zmm17{k2}, zmm23, zmmword ptr [r13+8064]
vbmi2_shift_01066:
  {evex} vpshldvq zmm17{k2}, zmm23, zmmword ptr [r13+8128]
vbmi2_shift_01067:
  {evex} vpshldvq zmm17{k2}, zmm23, zmmword ptr [r13+8192]
vbmi2_shift_01068:
  {evex} vpshldvq zmm17{k2}, zmm23, qword ptr [r13-1032]{1to8}
vbmi2_shift_01069:
  {evex} vpshldvq zmm17{k2}, zmm23, qword ptr [r13-1024]{1to8}
vbmi2_shift_01070:
  {evex} vpshldvq zmm17{k2}, zmm23, qword ptr [r13-1016]{1to8}
vbmi2_shift_01071:
  {evex} vpshldvq zmm17{k2}, zmm23, qword ptr [r13-8]{1to8}
vbmi2_shift_01072:
  {evex} vpshldvq zmm17{k2}, zmm23, qword ptr [r13+0]{1to8}
vbmi2_shift_01073:
  {evex} vpshldvq zmm17{k2}, zmm23, qword ptr [r13+8]{1to8}
vbmi2_shift_01074:
  {evex} vpshldvq zmm17{k2}, zmm23, qword ptr [r13+1008]{1to8}
vbmi2_shift_01075:
  {evex} vpshldvq zmm17{k2}, zmm23, qword ptr [r13+1016]{1to8}
vbmi2_shift_01076:
  {evex} vpshldvq zmm17{k2}, zmm23, qword ptr [r13+1024]{1to8}
vbmi2_shift_01077:
  {evex} vpshrdvw xmm17{k2}, xmm23, xmmword ptr [r13-2064]
vbmi2_shift_01078:
  {evex} vpshrdvw xmm17{k2}, xmm23, xmmword ptr [r13-2048]
vbmi2_shift_01079:
  {evex} vpshrdvw xmm17{k2}, xmm23, xmmword ptr [r13-2032]
vbmi2_shift_01080:
  {evex} vpshrdvw xmm17{k2}, xmm23, xmmword ptr [r13-16]
vbmi2_shift_01081:
  {evex} vpshrdvw xmm17{k2}, xmm23, xmmword ptr [r13+0]
vbmi2_shift_01082:
  {evex} vpshrdvw xmm17{k2}, xmm23, xmmword ptr [r13+16]
vbmi2_shift_01083:
  {evex} vpshrdvw xmm17{k2}, xmm23, xmmword ptr [r13+2016]
vbmi2_shift_01084:
  {evex} vpshrdvw xmm17{k2}, xmm23, xmmword ptr [r13+2032]
vbmi2_shift_01085:
  {evex} vpshrdvw xmm17{k2}, xmm23, xmmword ptr [r13+2048]
vbmi2_shift_01086:
  {evex} vpshrdvw ymm17{k2}, ymm23, ymmword ptr [r13-4128]
vbmi2_shift_01087:
  {evex} vpshrdvw ymm17{k2}, ymm23, ymmword ptr [r13-4096]
vbmi2_shift_01088:
  {evex} vpshrdvw ymm17{k2}, ymm23, ymmword ptr [r13-4064]
vbmi2_shift_01089:
  {evex} vpshrdvw ymm17{k2}, ymm23, ymmword ptr [r13-32]
vbmi2_shift_01090:
  {evex} vpshrdvw ymm17{k2}, ymm23, ymmword ptr [r13+0]
vbmi2_shift_01091:
  {evex} vpshrdvw ymm17{k2}, ymm23, ymmword ptr [r13+32]
vbmi2_shift_01092:
  {evex} vpshrdvw ymm17{k2}, ymm23, ymmword ptr [r13+4032]
vbmi2_shift_01093:
  {evex} vpshrdvw ymm17{k2}, ymm23, ymmword ptr [r13+4064]
vbmi2_shift_01094:
  {evex} vpshrdvw ymm17{k2}, ymm23, ymmword ptr [r13+4096]
vbmi2_shift_01095:
  {evex} vpshrdvw zmm17{k2}, zmm23, zmmword ptr [r13-8256]
vbmi2_shift_01096:
  {evex} vpshrdvw zmm17{k2}, zmm23, zmmword ptr [r13-8192]
vbmi2_shift_01097:
  {evex} vpshrdvw zmm17{k2}, zmm23, zmmword ptr [r13-8128]
vbmi2_shift_01098:
  {evex} vpshrdvw zmm17{k2}, zmm23, zmmword ptr [r13-64]
vbmi2_shift_01099:
  {evex} vpshrdvw zmm17{k2}, zmm23, zmmword ptr [r13+0]
vbmi2_shift_01100:
  {evex} vpshrdvw zmm17{k2}, zmm23, zmmword ptr [r13+64]
vbmi2_shift_01101:
  {evex} vpshrdvw zmm17{k2}, zmm23, zmmword ptr [r13+8064]
vbmi2_shift_01102:
  {evex} vpshrdvw zmm17{k2}, zmm23, zmmword ptr [r13+8128]
vbmi2_shift_01103:
  {evex} vpshrdvw zmm17{k2}, zmm23, zmmword ptr [r13+8192]
vbmi2_shift_01104:
  {evex} vpshrdvd xmm17{k2}, xmm23, xmmword ptr [r13-2064]
vbmi2_shift_01105:
  {evex} vpshrdvd xmm17{k2}, xmm23, xmmword ptr [r13-2048]
vbmi2_shift_01106:
  {evex} vpshrdvd xmm17{k2}, xmm23, xmmword ptr [r13-2032]
vbmi2_shift_01107:
  {evex} vpshrdvd xmm17{k2}, xmm23, xmmword ptr [r13-16]
vbmi2_shift_01108:
  {evex} vpshrdvd xmm17{k2}, xmm23, xmmword ptr [r13+0]
vbmi2_shift_01109:
  {evex} vpshrdvd xmm17{k2}, xmm23, xmmword ptr [r13+16]
vbmi2_shift_01110:
  {evex} vpshrdvd xmm17{k2}, xmm23, xmmword ptr [r13+2016]
vbmi2_shift_01111:
  {evex} vpshrdvd xmm17{k2}, xmm23, xmmword ptr [r13+2032]
vbmi2_shift_01112:
  {evex} vpshrdvd xmm17{k2}, xmm23, xmmword ptr [r13+2048]
vbmi2_shift_01113:
  {evex} vpshrdvd xmm17{k2}, xmm23, dword ptr [r13-516]{1to4}
vbmi2_shift_01114:
  {evex} vpshrdvd xmm17{k2}, xmm23, dword ptr [r13-512]{1to4}
vbmi2_shift_01115:
  {evex} vpshrdvd xmm17{k2}, xmm23, dword ptr [r13-508]{1to4}
vbmi2_shift_01116:
  {evex} vpshrdvd xmm17{k2}, xmm23, dword ptr [r13-4]{1to4}
vbmi2_shift_01117:
  {evex} vpshrdvd xmm17{k2}, xmm23, dword ptr [r13+0]{1to4}
vbmi2_shift_01118:
  {evex} vpshrdvd xmm17{k2}, xmm23, dword ptr [r13+4]{1to4}
vbmi2_shift_01119:
  {evex} vpshrdvd xmm17{k2}, xmm23, dword ptr [r13+504]{1to4}
vbmi2_shift_01120:
  {evex} vpshrdvd xmm17{k2}, xmm23, dword ptr [r13+508]{1to4}
vbmi2_shift_01121:
  {evex} vpshrdvd xmm17{k2}, xmm23, dword ptr [r13+512]{1to4}
vbmi2_shift_01122:
  {evex} vpshrdvd ymm17{k2}, ymm23, ymmword ptr [r13-4128]
vbmi2_shift_01123:
  {evex} vpshrdvd ymm17{k2}, ymm23, ymmword ptr [r13-4096]
vbmi2_shift_01124:
  {evex} vpshrdvd ymm17{k2}, ymm23, ymmword ptr [r13-4064]
vbmi2_shift_01125:
  {evex} vpshrdvd ymm17{k2}, ymm23, ymmword ptr [r13-32]
vbmi2_shift_01126:
  {evex} vpshrdvd ymm17{k2}, ymm23, ymmword ptr [r13+0]
vbmi2_shift_01127:
  {evex} vpshrdvd ymm17{k2}, ymm23, ymmword ptr [r13+32]
vbmi2_shift_01128:
  {evex} vpshrdvd ymm17{k2}, ymm23, ymmword ptr [r13+4032]
vbmi2_shift_01129:
  {evex} vpshrdvd ymm17{k2}, ymm23, ymmword ptr [r13+4064]
vbmi2_shift_01130:
  {evex} vpshrdvd ymm17{k2}, ymm23, ymmword ptr [r13+4096]
vbmi2_shift_01131:
  {evex} vpshrdvd ymm17{k2}, ymm23, dword ptr [r13-516]{1to8}
vbmi2_shift_01132:
  {evex} vpshrdvd ymm17{k2}, ymm23, dword ptr [r13-512]{1to8}
vbmi2_shift_01133:
  {evex} vpshrdvd ymm17{k2}, ymm23, dword ptr [r13-508]{1to8}
vbmi2_shift_01134:
  {evex} vpshrdvd ymm17{k2}, ymm23, dword ptr [r13-4]{1to8}
vbmi2_shift_01135:
  {evex} vpshrdvd ymm17{k2}, ymm23, dword ptr [r13+0]{1to8}
vbmi2_shift_01136:
  {evex} vpshrdvd ymm17{k2}, ymm23, dword ptr [r13+4]{1to8}
vbmi2_shift_01137:
  {evex} vpshrdvd ymm17{k2}, ymm23, dword ptr [r13+504]{1to8}
vbmi2_shift_01138:
  {evex} vpshrdvd ymm17{k2}, ymm23, dword ptr [r13+508]{1to8}
vbmi2_shift_01139:
  {evex} vpshrdvd ymm17{k2}, ymm23, dword ptr [r13+512]{1to8}
vbmi2_shift_01140:
  {evex} vpshrdvd zmm17{k2}, zmm23, zmmword ptr [r13-8256]
vbmi2_shift_01141:
  {evex} vpshrdvd zmm17{k2}, zmm23, zmmword ptr [r13-8192]
vbmi2_shift_01142:
  {evex} vpshrdvd zmm17{k2}, zmm23, zmmword ptr [r13-8128]
vbmi2_shift_01143:
  {evex} vpshrdvd zmm17{k2}, zmm23, zmmword ptr [r13-64]
vbmi2_shift_01144:
  {evex} vpshrdvd zmm17{k2}, zmm23, zmmword ptr [r13+0]
vbmi2_shift_01145:
  {evex} vpshrdvd zmm17{k2}, zmm23, zmmword ptr [r13+64]
vbmi2_shift_01146:
  {evex} vpshrdvd zmm17{k2}, zmm23, zmmword ptr [r13+8064]
vbmi2_shift_01147:
  {evex} vpshrdvd zmm17{k2}, zmm23, zmmword ptr [r13+8128]
vbmi2_shift_01148:
  {evex} vpshrdvd zmm17{k2}, zmm23, zmmword ptr [r13+8192]
vbmi2_shift_01149:
  {evex} vpshrdvd zmm17{k2}, zmm23, dword ptr [r13-516]{1to16}
vbmi2_shift_01150:
  {evex} vpshrdvd zmm17{k2}, zmm23, dword ptr [r13-512]{1to16}
vbmi2_shift_01151:
  {evex} vpshrdvd zmm17{k2}, zmm23, dword ptr [r13-508]{1to16}
vbmi2_shift_01152:
  {evex} vpshrdvd zmm17{k2}, zmm23, dword ptr [r13-4]{1to16}
vbmi2_shift_01153:
  {evex} vpshrdvd zmm17{k2}, zmm23, dword ptr [r13+0]{1to16}
vbmi2_shift_01154:
  {evex} vpshrdvd zmm17{k2}, zmm23, dword ptr [r13+4]{1to16}
vbmi2_shift_01155:
  {evex} vpshrdvd zmm17{k2}, zmm23, dword ptr [r13+504]{1to16}
vbmi2_shift_01156:
  {evex} vpshrdvd zmm17{k2}, zmm23, dword ptr [r13+508]{1to16}
vbmi2_shift_01157:
  {evex} vpshrdvd zmm17{k2}, zmm23, dword ptr [r13+512]{1to16}
vbmi2_shift_01158:
  {evex} vpshrdvq xmm17{k2}, xmm23, xmmword ptr [r13-2064]
vbmi2_shift_01159:
  {evex} vpshrdvq xmm17{k2}, xmm23, xmmword ptr [r13-2048]
vbmi2_shift_01160:
  {evex} vpshrdvq xmm17{k2}, xmm23, xmmword ptr [r13-2032]
vbmi2_shift_01161:
  {evex} vpshrdvq xmm17{k2}, xmm23, xmmword ptr [r13-16]
vbmi2_shift_01162:
  {evex} vpshrdvq xmm17{k2}, xmm23, xmmword ptr [r13+0]
vbmi2_shift_01163:
  {evex} vpshrdvq xmm17{k2}, xmm23, xmmword ptr [r13+16]
vbmi2_shift_01164:
  {evex} vpshrdvq xmm17{k2}, xmm23, xmmword ptr [r13+2016]
vbmi2_shift_01165:
  {evex} vpshrdvq xmm17{k2}, xmm23, xmmword ptr [r13+2032]
vbmi2_shift_01166:
  {evex} vpshrdvq xmm17{k2}, xmm23, xmmword ptr [r13+2048]
vbmi2_shift_01167:
  {evex} vpshrdvq xmm17{k2}, xmm23, qword ptr [r13-1032]{1to2}
vbmi2_shift_01168:
  {evex} vpshrdvq xmm17{k2}, xmm23, qword ptr [r13-1024]{1to2}
vbmi2_shift_01169:
  {evex} vpshrdvq xmm17{k2}, xmm23, qword ptr [r13-1016]{1to2}
vbmi2_shift_01170:
  {evex} vpshrdvq xmm17{k2}, xmm23, qword ptr [r13-8]{1to2}
vbmi2_shift_01171:
  {evex} vpshrdvq xmm17{k2}, xmm23, qword ptr [r13+0]{1to2}
vbmi2_shift_01172:
  {evex} vpshrdvq xmm17{k2}, xmm23, qword ptr [r13+8]{1to2}
vbmi2_shift_01173:
  {evex} vpshrdvq xmm17{k2}, xmm23, qword ptr [r13+1008]{1to2}
vbmi2_shift_01174:
  {evex} vpshrdvq xmm17{k2}, xmm23, qword ptr [r13+1016]{1to2}
vbmi2_shift_01175:
  {evex} vpshrdvq xmm17{k2}, xmm23, qword ptr [r13+1024]{1to2}
vbmi2_shift_01176:
  {evex} vpshrdvq ymm17{k2}, ymm23, ymmword ptr [r13-4128]
vbmi2_shift_01177:
  {evex} vpshrdvq ymm17{k2}, ymm23, ymmword ptr [r13-4096]
vbmi2_shift_01178:
  {evex} vpshrdvq ymm17{k2}, ymm23, ymmword ptr [r13-4064]
vbmi2_shift_01179:
  {evex} vpshrdvq ymm17{k2}, ymm23, ymmword ptr [r13-32]
vbmi2_shift_01180:
  {evex} vpshrdvq ymm17{k2}, ymm23, ymmword ptr [r13+0]
vbmi2_shift_01181:
  {evex} vpshrdvq ymm17{k2}, ymm23, ymmword ptr [r13+32]
vbmi2_shift_01182:
  {evex} vpshrdvq ymm17{k2}, ymm23, ymmword ptr [r13+4032]
vbmi2_shift_01183:
  {evex} vpshrdvq ymm17{k2}, ymm23, ymmword ptr [r13+4064]
vbmi2_shift_01184:
  {evex} vpshrdvq ymm17{k2}, ymm23, ymmword ptr [r13+4096]
vbmi2_shift_01185:
  {evex} vpshrdvq ymm17{k2}, ymm23, qword ptr [r13-1032]{1to4}
vbmi2_shift_01186:
  {evex} vpshrdvq ymm17{k2}, ymm23, qword ptr [r13-1024]{1to4}
vbmi2_shift_01187:
  {evex} vpshrdvq ymm17{k2}, ymm23, qword ptr [r13-1016]{1to4}
vbmi2_shift_01188:
  {evex} vpshrdvq ymm17{k2}, ymm23, qword ptr [r13-8]{1to4}
vbmi2_shift_01189:
  {evex} vpshrdvq ymm17{k2}, ymm23, qword ptr [r13+0]{1to4}
vbmi2_shift_01190:
  {evex} vpshrdvq ymm17{k2}, ymm23, qword ptr [r13+8]{1to4}
vbmi2_shift_01191:
  {evex} vpshrdvq ymm17{k2}, ymm23, qword ptr [r13+1008]{1to4}
vbmi2_shift_01192:
  {evex} vpshrdvq ymm17{k2}, ymm23, qword ptr [r13+1016]{1to4}
vbmi2_shift_01193:
  {evex} vpshrdvq ymm17{k2}, ymm23, qword ptr [r13+1024]{1to4}
vbmi2_shift_01194:
  {evex} vpshrdvq zmm17{k2}, zmm23, zmmword ptr [r13-8256]
vbmi2_shift_01195:
  {evex} vpshrdvq zmm17{k2}, zmm23, zmmword ptr [r13-8192]
vbmi2_shift_01196:
  {evex} vpshrdvq zmm17{k2}, zmm23, zmmword ptr [r13-8128]
vbmi2_shift_01197:
  {evex} vpshrdvq zmm17{k2}, zmm23, zmmword ptr [r13-64]
vbmi2_shift_01198:
  {evex} vpshrdvq zmm17{k2}, zmm23, zmmword ptr [r13+0]
vbmi2_shift_01199:
  {evex} vpshrdvq zmm17{k2}, zmm23, zmmword ptr [r13+64]
vbmi2_shift_01200:
  {evex} vpshrdvq zmm17{k2}, zmm23, zmmword ptr [r13+8064]
vbmi2_shift_01201:
  {evex} vpshrdvq zmm17{k2}, zmm23, zmmword ptr [r13+8128]
vbmi2_shift_01202:
  {evex} vpshrdvq zmm17{k2}, zmm23, zmmword ptr [r13+8192]
vbmi2_shift_01203:
  {evex} vpshrdvq zmm17{k2}, zmm23, qword ptr [r13-1032]{1to8}
vbmi2_shift_01204:
  {evex} vpshrdvq zmm17{k2}, zmm23, qword ptr [r13-1024]{1to8}
vbmi2_shift_01205:
  {evex} vpshrdvq zmm17{k2}, zmm23, qword ptr [r13-1016]{1to8}
vbmi2_shift_01206:
  {evex} vpshrdvq zmm17{k2}, zmm23, qword ptr [r13-8]{1to8}
vbmi2_shift_01207:
  {evex} vpshrdvq zmm17{k2}, zmm23, qword ptr [r13+0]{1to8}
vbmi2_shift_01208:
  {evex} vpshrdvq zmm17{k2}, zmm23, qword ptr [r13+8]{1to8}
vbmi2_shift_01209:
  {evex} vpshrdvq zmm17{k2}, zmm23, qword ptr [r13+1008]{1to8}
vbmi2_shift_01210:
  {evex} vpshrdvq zmm17{k2}, zmm23, qword ptr [r13+1016]{1to8}
vbmi2_shift_01211:
  {evex} vpshrdvq zmm17{k2}, zmm23, qword ptr [r13+1024]{1to8}
vbmi2_shift_01212:
  {evex} vpshldw xmm17{k2}, xmm23, xmmword ptr [rax], 27
vbmi2_shift_01213:
  {evex} vpshldw xmm17{k2}, xmm23, xmmword ptr [rip+64], 27
vbmi2_shift_01214:
  {evex} vpshldw xmm17{k2}, xmm23, xmmword ptr [r12*8+504], 27
vbmi2_shift_01215:
  {evex} vpshldw xmm17{k2}, xmm23, xmmword ptr [r13+r12*4+252], 27
vbmi2_shift_01216:
  {evex} vpshldw ymm17{k2}, ymm23, ymmword ptr [rax], 27
vbmi2_shift_01217:
  {evex} vpshldw ymm17{k2}, ymm23, ymmword ptr [rip+64], 27
vbmi2_shift_01218:
  {evex} vpshldw ymm17{k2}, ymm23, ymmword ptr [r12*8+504], 27
vbmi2_shift_01219:
  {evex} vpshldw ymm17{k2}, ymm23, ymmword ptr [r13+r12*4+252], 27
vbmi2_shift_01220:
  {evex} vpshldw zmm17{k2}, zmm23, zmmword ptr [rax], 27
vbmi2_shift_01221:
  {evex} vpshldw zmm17{k2}, zmm23, zmmword ptr [rip+64], 27
vbmi2_shift_01222:
  {evex} vpshldw zmm17{k2}, zmm23, zmmword ptr [r12*8+504], 27
vbmi2_shift_01223:
  {evex} vpshldw zmm17{k2}, zmm23, zmmword ptr [r13+r12*4+252], 27
vbmi2_shift_01224:
  {evex} vpshldd xmm17{k2}, xmm23, xmmword ptr [rax], 27
vbmi2_shift_01225:
  {evex} vpshldd xmm17{k2}, xmm23, xmmword ptr [rip+64], 27
vbmi2_shift_01226:
  {evex} vpshldd xmm17{k2}, xmm23, xmmword ptr [r12*8+504], 27
vbmi2_shift_01227:
  {evex} vpshldd xmm17{k2}, xmm23, xmmword ptr [r13+r12*4+252], 27
vbmi2_shift_01228:
  {evex} vpshldd xmm17{k2}, xmm23, dword ptr [rax]{1to4}, 27
vbmi2_shift_01229:
  {evex} vpshldd xmm17{k2}, xmm23, dword ptr [rip+64]{1to4}, 27
vbmi2_shift_01230:
  {evex} vpshldd xmm17{k2}, xmm23, dword ptr [r12*8+504]{1to4}, 27
vbmi2_shift_01231:
  {evex} vpshldd xmm17{k2}, xmm23, dword ptr [r13+r12*4+252]{1to4}, 27
vbmi2_shift_01232:
  {evex} vpshldd ymm17{k2}, ymm23, ymmword ptr [rax], 27
vbmi2_shift_01233:
  {evex} vpshldd ymm17{k2}, ymm23, ymmword ptr [rip+64], 27
vbmi2_shift_01234:
  {evex} vpshldd ymm17{k2}, ymm23, ymmword ptr [r12*8+504], 27
vbmi2_shift_01235:
  {evex} vpshldd ymm17{k2}, ymm23, ymmword ptr [r13+r12*4+252], 27
vbmi2_shift_01236:
  {evex} vpshldd ymm17{k2}, ymm23, dword ptr [rax]{1to8}, 27
vbmi2_shift_01237:
  {evex} vpshldd ymm17{k2}, ymm23, dword ptr [rip+64]{1to8}, 27
vbmi2_shift_01238:
  {evex} vpshldd ymm17{k2}, ymm23, dword ptr [r12*8+504]{1to8}, 27
vbmi2_shift_01239:
  {evex} vpshldd ymm17{k2}, ymm23, dword ptr [r13+r12*4+252]{1to8}, 27
vbmi2_shift_01240:
  {evex} vpshldd zmm17{k2}, zmm23, zmmword ptr [rax], 27
vbmi2_shift_01241:
  {evex} vpshldd zmm17{k2}, zmm23, zmmword ptr [rip+64], 27
vbmi2_shift_01242:
  {evex} vpshldd zmm17{k2}, zmm23, zmmword ptr [r12*8+504], 27
vbmi2_shift_01243:
  {evex} vpshldd zmm17{k2}, zmm23, zmmword ptr [r13+r12*4+252], 27
vbmi2_shift_01244:
  {evex} vpshldd zmm17{k2}, zmm23, dword ptr [rax]{1to16}, 27
vbmi2_shift_01245:
  {evex} vpshldd zmm17{k2}, zmm23, dword ptr [rip+64]{1to16}, 27
vbmi2_shift_01246:
  {evex} vpshldd zmm17{k2}, zmm23, dword ptr [r12*8+504]{1to16}, 27
vbmi2_shift_01247:
  {evex} vpshldd zmm17{k2}, zmm23, dword ptr [r13+r12*4+252]{1to16}, 27
vbmi2_shift_01248:
  {evex} vpshldq xmm17{k2}, xmm23, xmmword ptr [rax], 27
vbmi2_shift_01249:
  {evex} vpshldq xmm17{k2}, xmm23, xmmword ptr [rip+64], 27
vbmi2_shift_01250:
  {evex} vpshldq xmm17{k2}, xmm23, xmmword ptr [r12*8+504], 27
vbmi2_shift_01251:
  {evex} vpshldq xmm17{k2}, xmm23, xmmword ptr [r13+r12*4+252], 27
vbmi2_shift_01252:
  {evex} vpshldq xmm17{k2}, xmm23, qword ptr [rax]{1to2}, 27
vbmi2_shift_01253:
  {evex} vpshldq xmm17{k2}, xmm23, qword ptr [rip+64]{1to2}, 27
vbmi2_shift_01254:
  {evex} vpshldq xmm17{k2}, xmm23, qword ptr [r12*8+504]{1to2}, 27
vbmi2_shift_01255:
  {evex} vpshldq xmm17{k2}, xmm23, qword ptr [r13+r12*4+252]{1to2}, 27
vbmi2_shift_01256:
  {evex} vpshldq ymm17{k2}, ymm23, ymmword ptr [rax], 27
vbmi2_shift_01257:
  {evex} vpshldq ymm17{k2}, ymm23, ymmword ptr [rip+64], 27
vbmi2_shift_01258:
  {evex} vpshldq ymm17{k2}, ymm23, ymmword ptr [r12*8+504], 27
vbmi2_shift_01259:
  {evex} vpshldq ymm17{k2}, ymm23, ymmword ptr [r13+r12*4+252], 27
vbmi2_shift_01260:
  {evex} vpshldq ymm17{k2}, ymm23, qword ptr [rax]{1to4}, 27
vbmi2_shift_01261:
  {evex} vpshldq ymm17{k2}, ymm23, qword ptr [rip+64]{1to4}, 27
vbmi2_shift_01262:
  {evex} vpshldq ymm17{k2}, ymm23, qword ptr [r12*8+504]{1to4}, 27
vbmi2_shift_01263:
  {evex} vpshldq ymm17{k2}, ymm23, qword ptr [r13+r12*4+252]{1to4}, 27
vbmi2_shift_01264:
  {evex} vpshldq zmm17{k2}, zmm23, zmmword ptr [rax], 27
vbmi2_shift_01265:
  {evex} vpshldq zmm17{k2}, zmm23, zmmword ptr [rip+64], 27
vbmi2_shift_01266:
  {evex} vpshldq zmm17{k2}, zmm23, zmmword ptr [r12*8+504], 27
vbmi2_shift_01267:
  {evex} vpshldq zmm17{k2}, zmm23, zmmword ptr [r13+r12*4+252], 27
vbmi2_shift_01268:
  {evex} vpshldq zmm17{k2}, zmm23, qword ptr [rax]{1to8}, 27
vbmi2_shift_01269:
  {evex} vpshldq zmm17{k2}, zmm23, qword ptr [rip+64]{1to8}, 27
vbmi2_shift_01270:
  {evex} vpshldq zmm17{k2}, zmm23, qword ptr [r12*8+504]{1to8}, 27
vbmi2_shift_01271:
  {evex} vpshldq zmm17{k2}, zmm23, qword ptr [r13+r12*4+252]{1to8}, 27
vbmi2_shift_01272:
  {evex} vpshrdw xmm17{k2}, xmm23, xmmword ptr [rax], 27
vbmi2_shift_01273:
  {evex} vpshrdw xmm17{k2}, xmm23, xmmword ptr [rip+64], 27
vbmi2_shift_01274:
  {evex} vpshrdw xmm17{k2}, xmm23, xmmword ptr [r12*8+504], 27
vbmi2_shift_01275:
  {evex} vpshrdw xmm17{k2}, xmm23, xmmword ptr [r13+r12*4+252], 27
vbmi2_shift_01276:
  {evex} vpshrdw ymm17{k2}, ymm23, ymmword ptr [rax], 27
vbmi2_shift_01277:
  {evex} vpshrdw ymm17{k2}, ymm23, ymmword ptr [rip+64], 27
vbmi2_shift_01278:
  {evex} vpshrdw ymm17{k2}, ymm23, ymmword ptr [r12*8+504], 27
vbmi2_shift_01279:
  {evex} vpshrdw ymm17{k2}, ymm23, ymmword ptr [r13+r12*4+252], 27
vbmi2_shift_01280:
  {evex} vpshrdw zmm17{k2}, zmm23, zmmword ptr [rax], 27
vbmi2_shift_01281:
  {evex} vpshrdw zmm17{k2}, zmm23, zmmword ptr [rip+64], 27
vbmi2_shift_01282:
  {evex} vpshrdw zmm17{k2}, zmm23, zmmword ptr [r12*8+504], 27
vbmi2_shift_01283:
  {evex} vpshrdw zmm17{k2}, zmm23, zmmword ptr [r13+r12*4+252], 27
vbmi2_shift_01284:
  {evex} vpshrdd xmm17{k2}, xmm23, xmmword ptr [rax], 27
vbmi2_shift_01285:
  {evex} vpshrdd xmm17{k2}, xmm23, xmmword ptr [rip+64], 27
vbmi2_shift_01286:
  {evex} vpshrdd xmm17{k2}, xmm23, xmmword ptr [r12*8+504], 27
vbmi2_shift_01287:
  {evex} vpshrdd xmm17{k2}, xmm23, xmmword ptr [r13+r12*4+252], 27
vbmi2_shift_01288:
  {evex} vpshrdd xmm17{k2}, xmm23, dword ptr [rax]{1to4}, 27
vbmi2_shift_01289:
  {evex} vpshrdd xmm17{k2}, xmm23, dword ptr [rip+64]{1to4}, 27
vbmi2_shift_01290:
  {evex} vpshrdd xmm17{k2}, xmm23, dword ptr [r12*8+504]{1to4}, 27
vbmi2_shift_01291:
  {evex} vpshrdd xmm17{k2}, xmm23, dword ptr [r13+r12*4+252]{1to4}, 27
vbmi2_shift_01292:
  {evex} vpshrdd ymm17{k2}, ymm23, ymmword ptr [rax], 27
vbmi2_shift_01293:
  {evex} vpshrdd ymm17{k2}, ymm23, ymmword ptr [rip+64], 27
vbmi2_shift_01294:
  {evex} vpshrdd ymm17{k2}, ymm23, ymmword ptr [r12*8+504], 27
vbmi2_shift_01295:
  {evex} vpshrdd ymm17{k2}, ymm23, ymmword ptr [r13+r12*4+252], 27
vbmi2_shift_01296:
  {evex} vpshrdd ymm17{k2}, ymm23, dword ptr [rax]{1to8}, 27
vbmi2_shift_01297:
  {evex} vpshrdd ymm17{k2}, ymm23, dword ptr [rip+64]{1to8}, 27
vbmi2_shift_01298:
  {evex} vpshrdd ymm17{k2}, ymm23, dword ptr [r12*8+504]{1to8}, 27
vbmi2_shift_01299:
  {evex} vpshrdd ymm17{k2}, ymm23, dword ptr [r13+r12*4+252]{1to8}, 27
vbmi2_shift_01300:
  {evex} vpshrdd zmm17{k2}, zmm23, zmmword ptr [rax], 27
vbmi2_shift_01301:
  {evex} vpshrdd zmm17{k2}, zmm23, zmmword ptr [rip+64], 27
vbmi2_shift_01302:
  {evex} vpshrdd zmm17{k2}, zmm23, zmmword ptr [r12*8+504], 27
vbmi2_shift_01303:
  {evex} vpshrdd zmm17{k2}, zmm23, zmmword ptr [r13+r12*4+252], 27
vbmi2_shift_01304:
  {evex} vpshrdd zmm17{k2}, zmm23, dword ptr [rax]{1to16}, 27
vbmi2_shift_01305:
  {evex} vpshrdd zmm17{k2}, zmm23, dword ptr [rip+64]{1to16}, 27
vbmi2_shift_01306:
  {evex} vpshrdd zmm17{k2}, zmm23, dword ptr [r12*8+504]{1to16}, 27
vbmi2_shift_01307:
  {evex} vpshrdd zmm17{k2}, zmm23, dword ptr [r13+r12*4+252]{1to16}, 27
vbmi2_shift_01308:
  {evex} vpshrdq xmm17{k2}, xmm23, xmmword ptr [rax], 27
vbmi2_shift_01309:
  {evex} vpshrdq xmm17{k2}, xmm23, xmmword ptr [rip+64], 27
vbmi2_shift_01310:
  {evex} vpshrdq xmm17{k2}, xmm23, xmmword ptr [r12*8+504], 27
vbmi2_shift_01311:
  {evex} vpshrdq xmm17{k2}, xmm23, xmmword ptr [r13+r12*4+252], 27
vbmi2_shift_01312:
  {evex} vpshrdq xmm17{k2}, xmm23, qword ptr [rax]{1to2}, 27
vbmi2_shift_01313:
  {evex} vpshrdq xmm17{k2}, xmm23, qword ptr [rip+64]{1to2}, 27
vbmi2_shift_01314:
  {evex} vpshrdq xmm17{k2}, xmm23, qword ptr [r12*8+504]{1to2}, 27
vbmi2_shift_01315:
  {evex} vpshrdq xmm17{k2}, xmm23, qword ptr [r13+r12*4+252]{1to2}, 27
vbmi2_shift_01316:
  {evex} vpshrdq ymm17{k2}, ymm23, ymmword ptr [rax], 27
vbmi2_shift_01317:
  {evex} vpshrdq ymm17{k2}, ymm23, ymmword ptr [rip+64], 27
vbmi2_shift_01318:
  {evex} vpshrdq ymm17{k2}, ymm23, ymmword ptr [r12*8+504], 27
vbmi2_shift_01319:
  {evex} vpshrdq ymm17{k2}, ymm23, ymmword ptr [r13+r12*4+252], 27
vbmi2_shift_01320:
  {evex} vpshrdq ymm17{k2}, ymm23, qword ptr [rax]{1to4}, 27
vbmi2_shift_01321:
  {evex} vpshrdq ymm17{k2}, ymm23, qword ptr [rip+64]{1to4}, 27
vbmi2_shift_01322:
  {evex} vpshrdq ymm17{k2}, ymm23, qword ptr [r12*8+504]{1to4}, 27
vbmi2_shift_01323:
  {evex} vpshrdq ymm17{k2}, ymm23, qword ptr [r13+r12*4+252]{1to4}, 27
vbmi2_shift_01324:
  {evex} vpshrdq zmm17{k2}, zmm23, zmmword ptr [rax], 27
vbmi2_shift_01325:
  {evex} vpshrdq zmm17{k2}, zmm23, zmmword ptr [rip+64], 27
vbmi2_shift_01326:
  {evex} vpshrdq zmm17{k2}, zmm23, zmmword ptr [r12*8+504], 27
vbmi2_shift_01327:
  {evex} vpshrdq zmm17{k2}, zmm23, zmmword ptr [r13+r12*4+252], 27
vbmi2_shift_01328:
  {evex} vpshrdq zmm17{k2}, zmm23, qword ptr [rax]{1to8}, 27
vbmi2_shift_01329:
  {evex} vpshrdq zmm17{k2}, zmm23, qword ptr [rip+64]{1to8}, 27
vbmi2_shift_01330:
  {evex} vpshrdq zmm17{k2}, zmm23, qword ptr [r12*8+504]{1to8}, 27
vbmi2_shift_01331:
  {evex} vpshrdq zmm17{k2}, zmm23, qword ptr [r13+r12*4+252]{1to8}, 27
vbmi2_shift_01332:
  {evex} vpshldvw xmm17{k2}, xmm23, xmmword ptr [rax]
vbmi2_shift_01333:
  {evex} vpshldvw xmm17{k2}, xmm23, xmmword ptr [rip+64]
vbmi2_shift_01334:
  {evex} vpshldvw xmm17{k2}, xmm23, xmmword ptr [r12*8+504]
vbmi2_shift_01335:
  {evex} vpshldvw xmm17{k2}, xmm23, xmmword ptr [r13+r12*4+252]
vbmi2_shift_01336:
  {evex} vpshldvw ymm17{k2}, ymm23, ymmword ptr [rax]
vbmi2_shift_01337:
  {evex} vpshldvw ymm17{k2}, ymm23, ymmword ptr [rip+64]
vbmi2_shift_01338:
  {evex} vpshldvw ymm17{k2}, ymm23, ymmword ptr [r12*8+504]
vbmi2_shift_01339:
  {evex} vpshldvw ymm17{k2}, ymm23, ymmword ptr [r13+r12*4+252]
vbmi2_shift_01340:
  {evex} vpshldvw zmm17{k2}, zmm23, zmmword ptr [rax]
vbmi2_shift_01341:
  {evex} vpshldvw zmm17{k2}, zmm23, zmmword ptr [rip+64]
vbmi2_shift_01342:
  {evex} vpshldvw zmm17{k2}, zmm23, zmmword ptr [r12*8+504]
vbmi2_shift_01343:
  {evex} vpshldvw zmm17{k2}, zmm23, zmmword ptr [r13+r12*4+252]
vbmi2_shift_01344:
  {evex} vpshldvd xmm17{k2}, xmm23, xmmword ptr [rax]
vbmi2_shift_01345:
  {evex} vpshldvd xmm17{k2}, xmm23, xmmword ptr [rip+64]
vbmi2_shift_01346:
  {evex} vpshldvd xmm17{k2}, xmm23, xmmword ptr [r12*8+504]
vbmi2_shift_01347:
  {evex} vpshldvd xmm17{k2}, xmm23, xmmword ptr [r13+r12*4+252]
vbmi2_shift_01348:
  {evex} vpshldvd xmm17{k2}, xmm23, dword ptr [rax]{1to4}
vbmi2_shift_01349:
  {evex} vpshldvd xmm17{k2}, xmm23, dword ptr [rip+64]{1to4}
vbmi2_shift_01350:
  {evex} vpshldvd xmm17{k2}, xmm23, dword ptr [r12*8+504]{1to4}
vbmi2_shift_01351:
  {evex} vpshldvd xmm17{k2}, xmm23, dword ptr [r13+r12*4+252]{1to4}
vbmi2_shift_01352:
  {evex} vpshldvd ymm17{k2}, ymm23, ymmword ptr [rax]
vbmi2_shift_01353:
  {evex} vpshldvd ymm17{k2}, ymm23, ymmword ptr [rip+64]
vbmi2_shift_01354:
  {evex} vpshldvd ymm17{k2}, ymm23, ymmword ptr [r12*8+504]
vbmi2_shift_01355:
  {evex} vpshldvd ymm17{k2}, ymm23, ymmword ptr [r13+r12*4+252]
vbmi2_shift_01356:
  {evex} vpshldvd ymm17{k2}, ymm23, dword ptr [rax]{1to8}
vbmi2_shift_01357:
  {evex} vpshldvd ymm17{k2}, ymm23, dword ptr [rip+64]{1to8}
vbmi2_shift_01358:
  {evex} vpshldvd ymm17{k2}, ymm23, dword ptr [r12*8+504]{1to8}
vbmi2_shift_01359:
  {evex} vpshldvd ymm17{k2}, ymm23, dword ptr [r13+r12*4+252]{1to8}
vbmi2_shift_01360:
  {evex} vpshldvd zmm17{k2}, zmm23, zmmword ptr [rax]
vbmi2_shift_01361:
  {evex} vpshldvd zmm17{k2}, zmm23, zmmword ptr [rip+64]
vbmi2_shift_01362:
  {evex} vpshldvd zmm17{k2}, zmm23, zmmword ptr [r12*8+504]
vbmi2_shift_01363:
  {evex} vpshldvd zmm17{k2}, zmm23, zmmword ptr [r13+r12*4+252]
vbmi2_shift_01364:
  {evex} vpshldvd zmm17{k2}, zmm23, dword ptr [rax]{1to16}
vbmi2_shift_01365:
  {evex} vpshldvd zmm17{k2}, zmm23, dword ptr [rip+64]{1to16}
vbmi2_shift_01366:
  {evex} vpshldvd zmm17{k2}, zmm23, dword ptr [r12*8+504]{1to16}
vbmi2_shift_01367:
  {evex} vpshldvd zmm17{k2}, zmm23, dword ptr [r13+r12*4+252]{1to16}
vbmi2_shift_01368:
  {evex} vpshldvq xmm17{k2}, xmm23, xmmword ptr [rax]
vbmi2_shift_01369:
  {evex} vpshldvq xmm17{k2}, xmm23, xmmword ptr [rip+64]
vbmi2_shift_01370:
  {evex} vpshldvq xmm17{k2}, xmm23, xmmword ptr [r12*8+504]
vbmi2_shift_01371:
  {evex} vpshldvq xmm17{k2}, xmm23, xmmword ptr [r13+r12*4+252]
vbmi2_shift_01372:
  {evex} vpshldvq xmm17{k2}, xmm23, qword ptr [rax]{1to2}
vbmi2_shift_01373:
  {evex} vpshldvq xmm17{k2}, xmm23, qword ptr [rip+64]{1to2}
vbmi2_shift_01374:
  {evex} vpshldvq xmm17{k2}, xmm23, qword ptr [r12*8+504]{1to2}
vbmi2_shift_01375:
  {evex} vpshldvq xmm17{k2}, xmm23, qword ptr [r13+r12*4+252]{1to2}
vbmi2_shift_01376:
  {evex} vpshldvq ymm17{k2}, ymm23, ymmword ptr [rax]
vbmi2_shift_01377:
  {evex} vpshldvq ymm17{k2}, ymm23, ymmword ptr [rip+64]
vbmi2_shift_01378:
  {evex} vpshldvq ymm17{k2}, ymm23, ymmword ptr [r12*8+504]
vbmi2_shift_01379:
  {evex} vpshldvq ymm17{k2}, ymm23, ymmword ptr [r13+r12*4+252]
vbmi2_shift_01380:
  {evex} vpshldvq ymm17{k2}, ymm23, qword ptr [rax]{1to4}
vbmi2_shift_01381:
  {evex} vpshldvq ymm17{k2}, ymm23, qword ptr [rip+64]{1to4}
vbmi2_shift_01382:
  {evex} vpshldvq ymm17{k2}, ymm23, qword ptr [r12*8+504]{1to4}
vbmi2_shift_01383:
  {evex} vpshldvq ymm17{k2}, ymm23, qword ptr [r13+r12*4+252]{1to4}
vbmi2_shift_01384:
  {evex} vpshldvq zmm17{k2}, zmm23, zmmword ptr [rax]
vbmi2_shift_01385:
  {evex} vpshldvq zmm17{k2}, zmm23, zmmword ptr [rip+64]
vbmi2_shift_01386:
  {evex} vpshldvq zmm17{k2}, zmm23, zmmword ptr [r12*8+504]
vbmi2_shift_01387:
  {evex} vpshldvq zmm17{k2}, zmm23, zmmword ptr [r13+r12*4+252]
vbmi2_shift_01388:
  {evex} vpshldvq zmm17{k2}, zmm23, qword ptr [rax]{1to8}
vbmi2_shift_01389:
  {evex} vpshldvq zmm17{k2}, zmm23, qword ptr [rip+64]{1to8}
vbmi2_shift_01390:
  {evex} vpshldvq zmm17{k2}, zmm23, qword ptr [r12*8+504]{1to8}
vbmi2_shift_01391:
  {evex} vpshldvq zmm17{k2}, zmm23, qword ptr [r13+r12*4+252]{1to8}
vbmi2_shift_01392:
  {evex} vpshrdvw xmm17{k2}, xmm23, xmmword ptr [rax]
vbmi2_shift_01393:
  {evex} vpshrdvw xmm17{k2}, xmm23, xmmword ptr [rip+64]
vbmi2_shift_01394:
  {evex} vpshrdvw xmm17{k2}, xmm23, xmmword ptr [r12*8+504]
vbmi2_shift_01395:
  {evex} vpshrdvw xmm17{k2}, xmm23, xmmword ptr [r13+r12*4+252]
vbmi2_shift_01396:
  {evex} vpshrdvw ymm17{k2}, ymm23, ymmword ptr [rax]
vbmi2_shift_01397:
  {evex} vpshrdvw ymm17{k2}, ymm23, ymmword ptr [rip+64]
vbmi2_shift_01398:
  {evex} vpshrdvw ymm17{k2}, ymm23, ymmword ptr [r12*8+504]
vbmi2_shift_01399:
  {evex} vpshrdvw ymm17{k2}, ymm23, ymmword ptr [r13+r12*4+252]
vbmi2_shift_01400:
  {evex} vpshrdvw zmm17{k2}, zmm23, zmmword ptr [rax]
vbmi2_shift_01401:
  {evex} vpshrdvw zmm17{k2}, zmm23, zmmword ptr [rip+64]
vbmi2_shift_01402:
  {evex} vpshrdvw zmm17{k2}, zmm23, zmmword ptr [r12*8+504]
vbmi2_shift_01403:
  {evex} vpshrdvw zmm17{k2}, zmm23, zmmword ptr [r13+r12*4+252]
vbmi2_shift_01404:
  {evex} vpshrdvd xmm17{k2}, xmm23, xmmword ptr [rax]
vbmi2_shift_01405:
  {evex} vpshrdvd xmm17{k2}, xmm23, xmmword ptr [rip+64]
vbmi2_shift_01406:
  {evex} vpshrdvd xmm17{k2}, xmm23, xmmword ptr [r12*8+504]
vbmi2_shift_01407:
  {evex} vpshrdvd xmm17{k2}, xmm23, xmmword ptr [r13+r12*4+252]
vbmi2_shift_01408:
  {evex} vpshrdvd xmm17{k2}, xmm23, dword ptr [rax]{1to4}
vbmi2_shift_01409:
  {evex} vpshrdvd xmm17{k2}, xmm23, dword ptr [rip+64]{1to4}
vbmi2_shift_01410:
  {evex} vpshrdvd xmm17{k2}, xmm23, dword ptr [r12*8+504]{1to4}
vbmi2_shift_01411:
  {evex} vpshrdvd xmm17{k2}, xmm23, dword ptr [r13+r12*4+252]{1to4}
vbmi2_shift_01412:
  {evex} vpshrdvd ymm17{k2}, ymm23, ymmword ptr [rax]
vbmi2_shift_01413:
  {evex} vpshrdvd ymm17{k2}, ymm23, ymmword ptr [rip+64]
vbmi2_shift_01414:
  {evex} vpshrdvd ymm17{k2}, ymm23, ymmword ptr [r12*8+504]
vbmi2_shift_01415:
  {evex} vpshrdvd ymm17{k2}, ymm23, ymmword ptr [r13+r12*4+252]
vbmi2_shift_01416:
  {evex} vpshrdvd ymm17{k2}, ymm23, dword ptr [rax]{1to8}
vbmi2_shift_01417:
  {evex} vpshrdvd ymm17{k2}, ymm23, dword ptr [rip+64]{1to8}
vbmi2_shift_01418:
  {evex} vpshrdvd ymm17{k2}, ymm23, dword ptr [r12*8+504]{1to8}
vbmi2_shift_01419:
  {evex} vpshrdvd ymm17{k2}, ymm23, dword ptr [r13+r12*4+252]{1to8}
vbmi2_shift_01420:
  {evex} vpshrdvd zmm17{k2}, zmm23, zmmword ptr [rax]
vbmi2_shift_01421:
  {evex} vpshrdvd zmm17{k2}, zmm23, zmmword ptr [rip+64]
vbmi2_shift_01422:
  {evex} vpshrdvd zmm17{k2}, zmm23, zmmword ptr [r12*8+504]
vbmi2_shift_01423:
  {evex} vpshrdvd zmm17{k2}, zmm23, zmmword ptr [r13+r12*4+252]
vbmi2_shift_01424:
  {evex} vpshrdvd zmm17{k2}, zmm23, dword ptr [rax]{1to16}
vbmi2_shift_01425:
  {evex} vpshrdvd zmm17{k2}, zmm23, dword ptr [rip+64]{1to16}
vbmi2_shift_01426:
  {evex} vpshrdvd zmm17{k2}, zmm23, dword ptr [r12*8+504]{1to16}
vbmi2_shift_01427:
  {evex} vpshrdvd zmm17{k2}, zmm23, dword ptr [r13+r12*4+252]{1to16}
vbmi2_shift_01428:
  {evex} vpshrdvq xmm17{k2}, xmm23, xmmword ptr [rax]
vbmi2_shift_01429:
  {evex} vpshrdvq xmm17{k2}, xmm23, xmmword ptr [rip+64]
vbmi2_shift_01430:
  {evex} vpshrdvq xmm17{k2}, xmm23, xmmword ptr [r12*8+504]
vbmi2_shift_01431:
  {evex} vpshrdvq xmm17{k2}, xmm23, xmmword ptr [r13+r12*4+252]
vbmi2_shift_01432:
  {evex} vpshrdvq xmm17{k2}, xmm23, qword ptr [rax]{1to2}
vbmi2_shift_01433:
  {evex} vpshrdvq xmm17{k2}, xmm23, qword ptr [rip+64]{1to2}
vbmi2_shift_01434:
  {evex} vpshrdvq xmm17{k2}, xmm23, qword ptr [r12*8+504]{1to2}
vbmi2_shift_01435:
  {evex} vpshrdvq xmm17{k2}, xmm23, qword ptr [r13+r12*4+252]{1to2}
vbmi2_shift_01436:
  {evex} vpshrdvq ymm17{k2}, ymm23, ymmword ptr [rax]
vbmi2_shift_01437:
  {evex} vpshrdvq ymm17{k2}, ymm23, ymmword ptr [rip+64]
vbmi2_shift_01438:
  {evex} vpshrdvq ymm17{k2}, ymm23, ymmword ptr [r12*8+504]
vbmi2_shift_01439:
  {evex} vpshrdvq ymm17{k2}, ymm23, ymmword ptr [r13+r12*4+252]
vbmi2_shift_01440:
  {evex} vpshrdvq ymm17{k2}, ymm23, qword ptr [rax]{1to4}
vbmi2_shift_01441:
  {evex} vpshrdvq ymm17{k2}, ymm23, qword ptr [rip+64]{1to4}
vbmi2_shift_01442:
  {evex} vpshrdvq ymm17{k2}, ymm23, qword ptr [r12*8+504]{1to4}
vbmi2_shift_01443:
  {evex} vpshrdvq ymm17{k2}, ymm23, qword ptr [r13+r12*4+252]{1to4}
vbmi2_shift_01444:
  {evex} vpshrdvq zmm17{k2}, zmm23, zmmword ptr [rax]
vbmi2_shift_01445:
  {evex} vpshrdvq zmm17{k2}, zmm23, zmmword ptr [rip+64]
vbmi2_shift_01446:
  {evex} vpshrdvq zmm17{k2}, zmm23, zmmword ptr [r12*8+504]
vbmi2_shift_01447:
  {evex} vpshrdvq zmm17{k2}, zmm23, zmmword ptr [r13+r12*4+252]
vbmi2_shift_01448:
  {evex} vpshrdvq zmm17{k2}, zmm23, qword ptr [rax]{1to8}
vbmi2_shift_01449:
  {evex} vpshrdvq zmm17{k2}, zmm23, qword ptr [rip+64]{1to8}
vbmi2_shift_01450:
  {evex} vpshrdvq zmm17{k2}, zmm23, qword ptr [r12*8+504]{1to8}
vbmi2_shift_01451:
  {evex} vpshrdvq zmm17{k2}, zmm23, qword ptr [r13+r12*4+252]{1to8}
vbmi2_shift_01452:
  {evex} vpshldw xmm17{k1}, xmm23, xmm31, 0
vbmi2_shift_01453:
  {evex} vpshldw xmm17{k1}, xmm23, xmm31, 1
vbmi2_shift_01454:
  {evex} vpshldw xmm17{k1}, xmm23, xmm31, 15
vbmi2_shift_01455:
  {evex} vpshldw xmm17{k1}, xmm23, xmm31, 16
vbmi2_shift_01456:
  {evex} vpshldw xmm17{k1}, xmm23, xmm31, 31
vbmi2_shift_01457:
  {evex} vpshldw xmm17{k1}, xmm23, xmm31, 32
vbmi2_shift_01458:
  {evex} vpshldw xmm17{k1}, xmm23, xmm31, 63
vbmi2_shift_01459:
  {evex} vpshldw xmm17{k1}, xmm23, xmm31, 64
vbmi2_shift_01460:
  {evex} vpshldw xmm17{k1}, xmm23, xmm31, 127
vbmi2_shift_01461:
  {evex} vpshldw xmm17{k1}, xmm23, xmm31, 128
vbmi2_shift_01462:
  {evex} vpshldw xmm17{k1}, xmm23, xmm31, 255
vbmi2_shift_01463:
  {evex} vpshldw xmm17{k1}, xmm23, xmmword ptr [r13+r12*4+64], 0
vbmi2_shift_01464:
  {evex} vpshldw xmm17{k1}, xmm23, xmmword ptr [r13+r12*4+64], 1
vbmi2_shift_01465:
  {evex} vpshldw xmm17{k1}, xmm23, xmmword ptr [r13+r12*4+64], 15
vbmi2_shift_01466:
  {evex} vpshldw xmm17{k1}, xmm23, xmmword ptr [r13+r12*4+64], 16
vbmi2_shift_01467:
  {evex} vpshldw xmm17{k1}, xmm23, xmmword ptr [r13+r12*4+64], 31
vbmi2_shift_01468:
  {evex} vpshldw xmm17{k1}, xmm23, xmmword ptr [r13+r12*4+64], 32
vbmi2_shift_01469:
  {evex} vpshldw xmm17{k1}, xmm23, xmmword ptr [r13+r12*4+64], 63
vbmi2_shift_01470:
  {evex} vpshldw xmm17{k1}, xmm23, xmmword ptr [r13+r12*4+64], 64
vbmi2_shift_01471:
  {evex} vpshldw xmm17{k1}, xmm23, xmmword ptr [r13+r12*4+64], 127
vbmi2_shift_01472:
  {evex} vpshldw xmm17{k1}, xmm23, xmmword ptr [r13+r12*4+64], 128
vbmi2_shift_01473:
  {evex} vpshldw xmm17{k1}, xmm23, xmmword ptr [r13+r12*4+64], 255
vbmi2_shift_01474:
  {evex} vpshldw ymm17{k1}, ymm23, ymm31, 0
vbmi2_shift_01475:
  {evex} vpshldw ymm17{k1}, ymm23, ymm31, 1
vbmi2_shift_01476:
  {evex} vpshldw ymm17{k1}, ymm23, ymm31, 15
vbmi2_shift_01477:
  {evex} vpshldw ymm17{k1}, ymm23, ymm31, 16
vbmi2_shift_01478:
  {evex} vpshldw ymm17{k1}, ymm23, ymm31, 31
vbmi2_shift_01479:
  {evex} vpshldw ymm17{k1}, ymm23, ymm31, 32
vbmi2_shift_01480:
  {evex} vpshldw ymm17{k1}, ymm23, ymm31, 63
vbmi2_shift_01481:
  {evex} vpshldw ymm17{k1}, ymm23, ymm31, 64
vbmi2_shift_01482:
  {evex} vpshldw ymm17{k1}, ymm23, ymm31, 127
vbmi2_shift_01483:
  {evex} vpshldw ymm17{k1}, ymm23, ymm31, 128
vbmi2_shift_01484:
  {evex} vpshldw ymm17{k1}, ymm23, ymm31, 255
vbmi2_shift_01485:
  {evex} vpshldw ymm17{k1}, ymm23, ymmword ptr [r13+r12*4+64], 0
vbmi2_shift_01486:
  {evex} vpshldw ymm17{k1}, ymm23, ymmword ptr [r13+r12*4+64], 1
vbmi2_shift_01487:
  {evex} vpshldw ymm17{k1}, ymm23, ymmword ptr [r13+r12*4+64], 15
vbmi2_shift_01488:
  {evex} vpshldw ymm17{k1}, ymm23, ymmword ptr [r13+r12*4+64], 16
vbmi2_shift_01489:
  {evex} vpshldw ymm17{k1}, ymm23, ymmword ptr [r13+r12*4+64], 31
vbmi2_shift_01490:
  {evex} vpshldw ymm17{k1}, ymm23, ymmword ptr [r13+r12*4+64], 32
vbmi2_shift_01491:
  {evex} vpshldw ymm17{k1}, ymm23, ymmword ptr [r13+r12*4+64], 63
vbmi2_shift_01492:
  {evex} vpshldw ymm17{k1}, ymm23, ymmword ptr [r13+r12*4+64], 64
vbmi2_shift_01493:
  {evex} vpshldw ymm17{k1}, ymm23, ymmword ptr [r13+r12*4+64], 127
vbmi2_shift_01494:
  {evex} vpshldw ymm17{k1}, ymm23, ymmword ptr [r13+r12*4+64], 128
vbmi2_shift_01495:
  {evex} vpshldw ymm17{k1}, ymm23, ymmword ptr [r13+r12*4+64], 255
vbmi2_shift_01496:
  {evex} vpshldw zmm17{k1}, zmm23, zmm31, 0
vbmi2_shift_01497:
  {evex} vpshldw zmm17{k1}, zmm23, zmm31, 1
vbmi2_shift_01498:
  {evex} vpshldw zmm17{k1}, zmm23, zmm31, 15
vbmi2_shift_01499:
  {evex} vpshldw zmm17{k1}, zmm23, zmm31, 16
vbmi2_shift_01500:
  {evex} vpshldw zmm17{k1}, zmm23, zmm31, 31
vbmi2_shift_01501:
  {evex} vpshldw zmm17{k1}, zmm23, zmm31, 32
vbmi2_shift_01502:
  {evex} vpshldw zmm17{k1}, zmm23, zmm31, 63
vbmi2_shift_01503:
  {evex} vpshldw zmm17{k1}, zmm23, zmm31, 64
vbmi2_shift_01504:
  {evex} vpshldw zmm17{k1}, zmm23, zmm31, 127
vbmi2_shift_01505:
  {evex} vpshldw zmm17{k1}, zmm23, zmm31, 128
vbmi2_shift_01506:
  {evex} vpshldw zmm17{k1}, zmm23, zmm31, 255
vbmi2_shift_01507:
  {evex} vpshldw zmm17{k1}, zmm23, zmmword ptr [r13+r12*4+64], 0
vbmi2_shift_01508:
  {evex} vpshldw zmm17{k1}, zmm23, zmmword ptr [r13+r12*4+64], 1
vbmi2_shift_01509:
  {evex} vpshldw zmm17{k1}, zmm23, zmmword ptr [r13+r12*4+64], 15
vbmi2_shift_01510:
  {evex} vpshldw zmm17{k1}, zmm23, zmmword ptr [r13+r12*4+64], 16
vbmi2_shift_01511:
  {evex} vpshldw zmm17{k1}, zmm23, zmmword ptr [r13+r12*4+64], 31
vbmi2_shift_01512:
  {evex} vpshldw zmm17{k1}, zmm23, zmmword ptr [r13+r12*4+64], 32
vbmi2_shift_01513:
  {evex} vpshldw zmm17{k1}, zmm23, zmmword ptr [r13+r12*4+64], 63
vbmi2_shift_01514:
  {evex} vpshldw zmm17{k1}, zmm23, zmmword ptr [r13+r12*4+64], 64
vbmi2_shift_01515:
  {evex} vpshldw zmm17{k1}, zmm23, zmmword ptr [r13+r12*4+64], 127
vbmi2_shift_01516:
  {evex} vpshldw zmm17{k1}, zmm23, zmmword ptr [r13+r12*4+64], 128
vbmi2_shift_01517:
  {evex} vpshldw zmm17{k1}, zmm23, zmmword ptr [r13+r12*4+64], 255
vbmi2_shift_01518:
  {evex} vpshldd xmm17{k1}, xmm23, xmm31, 0
vbmi2_shift_01519:
  {evex} vpshldd xmm17{k1}, xmm23, xmm31, 1
vbmi2_shift_01520:
  {evex} vpshldd xmm17{k1}, xmm23, xmm31, 15
vbmi2_shift_01521:
  {evex} vpshldd xmm17{k1}, xmm23, xmm31, 16
vbmi2_shift_01522:
  {evex} vpshldd xmm17{k1}, xmm23, xmm31, 31
vbmi2_shift_01523:
  {evex} vpshldd xmm17{k1}, xmm23, xmm31, 32
vbmi2_shift_01524:
  {evex} vpshldd xmm17{k1}, xmm23, xmm31, 63
vbmi2_shift_01525:
  {evex} vpshldd xmm17{k1}, xmm23, xmm31, 64
vbmi2_shift_01526:
  {evex} vpshldd xmm17{k1}, xmm23, xmm31, 127
vbmi2_shift_01527:
  {evex} vpshldd xmm17{k1}, xmm23, xmm31, 128
vbmi2_shift_01528:
  {evex} vpshldd xmm17{k1}, xmm23, xmm31, 255
vbmi2_shift_01529:
  {evex} vpshldd xmm17{k1}, xmm23, xmmword ptr [r13+r12*4+64], 0
vbmi2_shift_01530:
  {evex} vpshldd xmm17{k1}, xmm23, xmmword ptr [r13+r12*4+64], 1
vbmi2_shift_01531:
  {evex} vpshldd xmm17{k1}, xmm23, xmmword ptr [r13+r12*4+64], 15
vbmi2_shift_01532:
  {evex} vpshldd xmm17{k1}, xmm23, xmmword ptr [r13+r12*4+64], 16
vbmi2_shift_01533:
  {evex} vpshldd xmm17{k1}, xmm23, xmmword ptr [r13+r12*4+64], 31
vbmi2_shift_01534:
  {evex} vpshldd xmm17{k1}, xmm23, xmmword ptr [r13+r12*4+64], 32
vbmi2_shift_01535:
  {evex} vpshldd xmm17{k1}, xmm23, xmmword ptr [r13+r12*4+64], 63
vbmi2_shift_01536:
  {evex} vpshldd xmm17{k1}, xmm23, xmmword ptr [r13+r12*4+64], 64
vbmi2_shift_01537:
  {evex} vpshldd xmm17{k1}, xmm23, xmmword ptr [r13+r12*4+64], 127
vbmi2_shift_01538:
  {evex} vpshldd xmm17{k1}, xmm23, xmmword ptr [r13+r12*4+64], 128
vbmi2_shift_01539:
  {evex} vpshldd xmm17{k1}, xmm23, xmmword ptr [r13+r12*4+64], 255
vbmi2_shift_01540:
  {evex} vpshldd xmm17{k1}, xmm23, dword ptr [r13+r12*4+64]{1to4}, 0
vbmi2_shift_01541:
  {evex} vpshldd xmm17{k1}, xmm23, dword ptr [r13+r12*4+64]{1to4}, 1
vbmi2_shift_01542:
  {evex} vpshldd xmm17{k1}, xmm23, dword ptr [r13+r12*4+64]{1to4}, 15
vbmi2_shift_01543:
  {evex} vpshldd xmm17{k1}, xmm23, dword ptr [r13+r12*4+64]{1to4}, 16
vbmi2_shift_01544:
  {evex} vpshldd xmm17{k1}, xmm23, dword ptr [r13+r12*4+64]{1to4}, 31
vbmi2_shift_01545:
  {evex} vpshldd xmm17{k1}, xmm23, dword ptr [r13+r12*4+64]{1to4}, 32
vbmi2_shift_01546:
  {evex} vpshldd xmm17{k1}, xmm23, dword ptr [r13+r12*4+64]{1to4}, 63
vbmi2_shift_01547:
  {evex} vpshldd xmm17{k1}, xmm23, dword ptr [r13+r12*4+64]{1to4}, 64
vbmi2_shift_01548:
  {evex} vpshldd xmm17{k1}, xmm23, dword ptr [r13+r12*4+64]{1to4}, 127
vbmi2_shift_01549:
  {evex} vpshldd xmm17{k1}, xmm23, dword ptr [r13+r12*4+64]{1to4}, 128
vbmi2_shift_01550:
  {evex} vpshldd xmm17{k1}, xmm23, dword ptr [r13+r12*4+64]{1to4}, 255
vbmi2_shift_01551:
  {evex} vpshldd ymm17{k1}, ymm23, ymm31, 0
vbmi2_shift_01552:
  {evex} vpshldd ymm17{k1}, ymm23, ymm31, 1
vbmi2_shift_01553:
  {evex} vpshldd ymm17{k1}, ymm23, ymm31, 15
vbmi2_shift_01554:
  {evex} vpshldd ymm17{k1}, ymm23, ymm31, 16
vbmi2_shift_01555:
  {evex} vpshldd ymm17{k1}, ymm23, ymm31, 31
vbmi2_shift_01556:
  {evex} vpshldd ymm17{k1}, ymm23, ymm31, 32
vbmi2_shift_01557:
  {evex} vpshldd ymm17{k1}, ymm23, ymm31, 63
vbmi2_shift_01558:
  {evex} vpshldd ymm17{k1}, ymm23, ymm31, 64
vbmi2_shift_01559:
  {evex} vpshldd ymm17{k1}, ymm23, ymm31, 127
vbmi2_shift_01560:
  {evex} vpshldd ymm17{k1}, ymm23, ymm31, 128
vbmi2_shift_01561:
  {evex} vpshldd ymm17{k1}, ymm23, ymm31, 255
vbmi2_shift_01562:
  {evex} vpshldd ymm17{k1}, ymm23, ymmword ptr [r13+r12*4+64], 0
vbmi2_shift_01563:
  {evex} vpshldd ymm17{k1}, ymm23, ymmword ptr [r13+r12*4+64], 1
vbmi2_shift_01564:
  {evex} vpshldd ymm17{k1}, ymm23, ymmword ptr [r13+r12*4+64], 15
vbmi2_shift_01565:
  {evex} vpshldd ymm17{k1}, ymm23, ymmword ptr [r13+r12*4+64], 16
vbmi2_shift_01566:
  {evex} vpshldd ymm17{k1}, ymm23, ymmword ptr [r13+r12*4+64], 31
vbmi2_shift_01567:
  {evex} vpshldd ymm17{k1}, ymm23, ymmword ptr [r13+r12*4+64], 32
vbmi2_shift_01568:
  {evex} vpshldd ymm17{k1}, ymm23, ymmword ptr [r13+r12*4+64], 63
vbmi2_shift_01569:
  {evex} vpshldd ymm17{k1}, ymm23, ymmword ptr [r13+r12*4+64], 64
vbmi2_shift_01570:
  {evex} vpshldd ymm17{k1}, ymm23, ymmword ptr [r13+r12*4+64], 127
vbmi2_shift_01571:
  {evex} vpshldd ymm17{k1}, ymm23, ymmword ptr [r13+r12*4+64], 128
vbmi2_shift_01572:
  {evex} vpshldd ymm17{k1}, ymm23, ymmword ptr [r13+r12*4+64], 255
vbmi2_shift_01573:
  {evex} vpshldd ymm17{k1}, ymm23, dword ptr [r13+r12*4+64]{1to8}, 0
vbmi2_shift_01574:
  {evex} vpshldd ymm17{k1}, ymm23, dword ptr [r13+r12*4+64]{1to8}, 1
vbmi2_shift_01575:
  {evex} vpshldd ymm17{k1}, ymm23, dword ptr [r13+r12*4+64]{1to8}, 15
vbmi2_shift_01576:
  {evex} vpshldd ymm17{k1}, ymm23, dword ptr [r13+r12*4+64]{1to8}, 16
vbmi2_shift_01577:
  {evex} vpshldd ymm17{k1}, ymm23, dword ptr [r13+r12*4+64]{1to8}, 31
vbmi2_shift_01578:
  {evex} vpshldd ymm17{k1}, ymm23, dword ptr [r13+r12*4+64]{1to8}, 32
vbmi2_shift_01579:
  {evex} vpshldd ymm17{k1}, ymm23, dword ptr [r13+r12*4+64]{1to8}, 63
vbmi2_shift_01580:
  {evex} vpshldd ymm17{k1}, ymm23, dword ptr [r13+r12*4+64]{1to8}, 64
vbmi2_shift_01581:
  {evex} vpshldd ymm17{k1}, ymm23, dword ptr [r13+r12*4+64]{1to8}, 127
vbmi2_shift_01582:
  {evex} vpshldd ymm17{k1}, ymm23, dword ptr [r13+r12*4+64]{1to8}, 128
vbmi2_shift_01583:
  {evex} vpshldd ymm17{k1}, ymm23, dword ptr [r13+r12*4+64]{1to8}, 255
vbmi2_shift_01584:
  {evex} vpshldd zmm17{k1}, zmm23, zmm31, 0
vbmi2_shift_01585:
  {evex} vpshldd zmm17{k1}, zmm23, zmm31, 1
vbmi2_shift_01586:
  {evex} vpshldd zmm17{k1}, zmm23, zmm31, 15
vbmi2_shift_01587:
  {evex} vpshldd zmm17{k1}, zmm23, zmm31, 16
vbmi2_shift_01588:
  {evex} vpshldd zmm17{k1}, zmm23, zmm31, 31
vbmi2_shift_01589:
  {evex} vpshldd zmm17{k1}, zmm23, zmm31, 32
vbmi2_shift_01590:
  {evex} vpshldd zmm17{k1}, zmm23, zmm31, 63
vbmi2_shift_01591:
  {evex} vpshldd zmm17{k1}, zmm23, zmm31, 64
vbmi2_shift_01592:
  {evex} vpshldd zmm17{k1}, zmm23, zmm31, 127
vbmi2_shift_01593:
  {evex} vpshldd zmm17{k1}, zmm23, zmm31, 128
vbmi2_shift_01594:
  {evex} vpshldd zmm17{k1}, zmm23, zmm31, 255
vbmi2_shift_01595:
  {evex} vpshldd zmm17{k1}, zmm23, zmmword ptr [r13+r12*4+64], 0
vbmi2_shift_01596:
  {evex} vpshldd zmm17{k1}, zmm23, zmmword ptr [r13+r12*4+64], 1
vbmi2_shift_01597:
  {evex} vpshldd zmm17{k1}, zmm23, zmmword ptr [r13+r12*4+64], 15
vbmi2_shift_01598:
  {evex} vpshldd zmm17{k1}, zmm23, zmmword ptr [r13+r12*4+64], 16
vbmi2_shift_01599:
  {evex} vpshldd zmm17{k1}, zmm23, zmmword ptr [r13+r12*4+64], 31
vbmi2_shift_01600:
  {evex} vpshldd zmm17{k1}, zmm23, zmmword ptr [r13+r12*4+64], 32
vbmi2_shift_01601:
  {evex} vpshldd zmm17{k1}, zmm23, zmmword ptr [r13+r12*4+64], 63
vbmi2_shift_01602:
  {evex} vpshldd zmm17{k1}, zmm23, zmmword ptr [r13+r12*4+64], 64
vbmi2_shift_01603:
  {evex} vpshldd zmm17{k1}, zmm23, zmmword ptr [r13+r12*4+64], 127
vbmi2_shift_01604:
  {evex} vpshldd zmm17{k1}, zmm23, zmmword ptr [r13+r12*4+64], 128
vbmi2_shift_01605:
  {evex} vpshldd zmm17{k1}, zmm23, zmmword ptr [r13+r12*4+64], 255
vbmi2_shift_01606:
  {evex} vpshldd zmm17{k1}, zmm23, dword ptr [r13+r12*4+64]{1to16}, 0
vbmi2_shift_01607:
  {evex} vpshldd zmm17{k1}, zmm23, dword ptr [r13+r12*4+64]{1to16}, 1
vbmi2_shift_01608:
  {evex} vpshldd zmm17{k1}, zmm23, dword ptr [r13+r12*4+64]{1to16}, 15
vbmi2_shift_01609:
  {evex} vpshldd zmm17{k1}, zmm23, dword ptr [r13+r12*4+64]{1to16}, 16
vbmi2_shift_01610:
  {evex} vpshldd zmm17{k1}, zmm23, dword ptr [r13+r12*4+64]{1to16}, 31
vbmi2_shift_01611:
  {evex} vpshldd zmm17{k1}, zmm23, dword ptr [r13+r12*4+64]{1to16}, 32
vbmi2_shift_01612:
  {evex} vpshldd zmm17{k1}, zmm23, dword ptr [r13+r12*4+64]{1to16}, 63
vbmi2_shift_01613:
  {evex} vpshldd zmm17{k1}, zmm23, dword ptr [r13+r12*4+64]{1to16}, 64
vbmi2_shift_01614:
  {evex} vpshldd zmm17{k1}, zmm23, dword ptr [r13+r12*4+64]{1to16}, 127
vbmi2_shift_01615:
  {evex} vpshldd zmm17{k1}, zmm23, dword ptr [r13+r12*4+64]{1to16}, 128
vbmi2_shift_01616:
  {evex} vpshldd zmm17{k1}, zmm23, dword ptr [r13+r12*4+64]{1to16}, 255
vbmi2_shift_01617:
  {evex} vpshldq xmm17{k1}, xmm23, xmm31, 0
vbmi2_shift_01618:
  {evex} vpshldq xmm17{k1}, xmm23, xmm31, 1
vbmi2_shift_01619:
  {evex} vpshldq xmm17{k1}, xmm23, xmm31, 15
vbmi2_shift_01620:
  {evex} vpshldq xmm17{k1}, xmm23, xmm31, 16
vbmi2_shift_01621:
  {evex} vpshldq xmm17{k1}, xmm23, xmm31, 31
vbmi2_shift_01622:
  {evex} vpshldq xmm17{k1}, xmm23, xmm31, 32
vbmi2_shift_01623:
  {evex} vpshldq xmm17{k1}, xmm23, xmm31, 63
vbmi2_shift_01624:
  {evex} vpshldq xmm17{k1}, xmm23, xmm31, 64
vbmi2_shift_01625:
  {evex} vpshldq xmm17{k1}, xmm23, xmm31, 127
vbmi2_shift_01626:
  {evex} vpshldq xmm17{k1}, xmm23, xmm31, 128
vbmi2_shift_01627:
  {evex} vpshldq xmm17{k1}, xmm23, xmm31, 255
vbmi2_shift_01628:
  {evex} vpshldq xmm17{k1}, xmm23, xmmword ptr [r13+r12*4+64], 0
vbmi2_shift_01629:
  {evex} vpshldq xmm17{k1}, xmm23, xmmword ptr [r13+r12*4+64], 1
vbmi2_shift_01630:
  {evex} vpshldq xmm17{k1}, xmm23, xmmword ptr [r13+r12*4+64], 15
vbmi2_shift_01631:
  {evex} vpshldq xmm17{k1}, xmm23, xmmword ptr [r13+r12*4+64], 16
vbmi2_shift_01632:
  {evex} vpshldq xmm17{k1}, xmm23, xmmword ptr [r13+r12*4+64], 31
vbmi2_shift_01633:
  {evex} vpshldq xmm17{k1}, xmm23, xmmword ptr [r13+r12*4+64], 32
vbmi2_shift_01634:
  {evex} vpshldq xmm17{k1}, xmm23, xmmword ptr [r13+r12*4+64], 63
vbmi2_shift_01635:
  {evex} vpshldq xmm17{k1}, xmm23, xmmword ptr [r13+r12*4+64], 64
vbmi2_shift_01636:
  {evex} vpshldq xmm17{k1}, xmm23, xmmword ptr [r13+r12*4+64], 127
vbmi2_shift_01637:
  {evex} vpshldq xmm17{k1}, xmm23, xmmword ptr [r13+r12*4+64], 128
vbmi2_shift_01638:
  {evex} vpshldq xmm17{k1}, xmm23, xmmword ptr [r13+r12*4+64], 255
vbmi2_shift_01639:
  {evex} vpshldq xmm17{k1}, xmm23, qword ptr [r13+r12*4+64]{1to2}, 0
vbmi2_shift_01640:
  {evex} vpshldq xmm17{k1}, xmm23, qword ptr [r13+r12*4+64]{1to2}, 1
vbmi2_shift_01641:
  {evex} vpshldq xmm17{k1}, xmm23, qword ptr [r13+r12*4+64]{1to2}, 15
vbmi2_shift_01642:
  {evex} vpshldq xmm17{k1}, xmm23, qword ptr [r13+r12*4+64]{1to2}, 16
vbmi2_shift_01643:
  {evex} vpshldq xmm17{k1}, xmm23, qword ptr [r13+r12*4+64]{1to2}, 31
vbmi2_shift_01644:
  {evex} vpshldq xmm17{k1}, xmm23, qword ptr [r13+r12*4+64]{1to2}, 32
vbmi2_shift_01645:
  {evex} vpshldq xmm17{k1}, xmm23, qword ptr [r13+r12*4+64]{1to2}, 63
vbmi2_shift_01646:
  {evex} vpshldq xmm17{k1}, xmm23, qword ptr [r13+r12*4+64]{1to2}, 64
vbmi2_shift_01647:
  {evex} vpshldq xmm17{k1}, xmm23, qword ptr [r13+r12*4+64]{1to2}, 127
vbmi2_shift_01648:
  {evex} vpshldq xmm17{k1}, xmm23, qword ptr [r13+r12*4+64]{1to2}, 128
vbmi2_shift_01649:
  {evex} vpshldq xmm17{k1}, xmm23, qword ptr [r13+r12*4+64]{1to2}, 255
vbmi2_shift_01650:
  {evex} vpshldq ymm17{k1}, ymm23, ymm31, 0
vbmi2_shift_01651:
  {evex} vpshldq ymm17{k1}, ymm23, ymm31, 1
vbmi2_shift_01652:
  {evex} vpshldq ymm17{k1}, ymm23, ymm31, 15
vbmi2_shift_01653:
  {evex} vpshldq ymm17{k1}, ymm23, ymm31, 16
vbmi2_shift_01654:
  {evex} vpshldq ymm17{k1}, ymm23, ymm31, 31
vbmi2_shift_01655:
  {evex} vpshldq ymm17{k1}, ymm23, ymm31, 32
vbmi2_shift_01656:
  {evex} vpshldq ymm17{k1}, ymm23, ymm31, 63
vbmi2_shift_01657:
  {evex} vpshldq ymm17{k1}, ymm23, ymm31, 64
vbmi2_shift_01658:
  {evex} vpshldq ymm17{k1}, ymm23, ymm31, 127
vbmi2_shift_01659:
  {evex} vpshldq ymm17{k1}, ymm23, ymm31, 128
vbmi2_shift_01660:
  {evex} vpshldq ymm17{k1}, ymm23, ymm31, 255
vbmi2_shift_01661:
  {evex} vpshldq ymm17{k1}, ymm23, ymmword ptr [r13+r12*4+64], 0
vbmi2_shift_01662:
  {evex} vpshldq ymm17{k1}, ymm23, ymmword ptr [r13+r12*4+64], 1
vbmi2_shift_01663:
  {evex} vpshldq ymm17{k1}, ymm23, ymmword ptr [r13+r12*4+64], 15
vbmi2_shift_01664:
  {evex} vpshldq ymm17{k1}, ymm23, ymmword ptr [r13+r12*4+64], 16
vbmi2_shift_01665:
  {evex} vpshldq ymm17{k1}, ymm23, ymmword ptr [r13+r12*4+64], 31
vbmi2_shift_01666:
  {evex} vpshldq ymm17{k1}, ymm23, ymmword ptr [r13+r12*4+64], 32
vbmi2_shift_01667:
  {evex} vpshldq ymm17{k1}, ymm23, ymmword ptr [r13+r12*4+64], 63
vbmi2_shift_01668:
  {evex} vpshldq ymm17{k1}, ymm23, ymmword ptr [r13+r12*4+64], 64
vbmi2_shift_01669:
  {evex} vpshldq ymm17{k1}, ymm23, ymmword ptr [r13+r12*4+64], 127
vbmi2_shift_01670:
  {evex} vpshldq ymm17{k1}, ymm23, ymmword ptr [r13+r12*4+64], 128
vbmi2_shift_01671:
  {evex} vpshldq ymm17{k1}, ymm23, ymmword ptr [r13+r12*4+64], 255
vbmi2_shift_01672:
  {evex} vpshldq ymm17{k1}, ymm23, qword ptr [r13+r12*4+64]{1to4}, 0
vbmi2_shift_01673:
  {evex} vpshldq ymm17{k1}, ymm23, qword ptr [r13+r12*4+64]{1to4}, 1
vbmi2_shift_01674:
  {evex} vpshldq ymm17{k1}, ymm23, qword ptr [r13+r12*4+64]{1to4}, 15
vbmi2_shift_01675:
  {evex} vpshldq ymm17{k1}, ymm23, qword ptr [r13+r12*4+64]{1to4}, 16
vbmi2_shift_01676:
  {evex} vpshldq ymm17{k1}, ymm23, qword ptr [r13+r12*4+64]{1to4}, 31
vbmi2_shift_01677:
  {evex} vpshldq ymm17{k1}, ymm23, qword ptr [r13+r12*4+64]{1to4}, 32
vbmi2_shift_01678:
  {evex} vpshldq ymm17{k1}, ymm23, qword ptr [r13+r12*4+64]{1to4}, 63
vbmi2_shift_01679:
  {evex} vpshldq ymm17{k1}, ymm23, qword ptr [r13+r12*4+64]{1to4}, 64
vbmi2_shift_01680:
  {evex} vpshldq ymm17{k1}, ymm23, qword ptr [r13+r12*4+64]{1to4}, 127
vbmi2_shift_01681:
  {evex} vpshldq ymm17{k1}, ymm23, qword ptr [r13+r12*4+64]{1to4}, 128
vbmi2_shift_01682:
  {evex} vpshldq ymm17{k1}, ymm23, qword ptr [r13+r12*4+64]{1to4}, 255
vbmi2_shift_01683:
  {evex} vpshldq zmm17{k1}, zmm23, zmm31, 0
vbmi2_shift_01684:
  {evex} vpshldq zmm17{k1}, zmm23, zmm31, 1
vbmi2_shift_01685:
  {evex} vpshldq zmm17{k1}, zmm23, zmm31, 15
vbmi2_shift_01686:
  {evex} vpshldq zmm17{k1}, zmm23, zmm31, 16
vbmi2_shift_01687:
  {evex} vpshldq zmm17{k1}, zmm23, zmm31, 31
vbmi2_shift_01688:
  {evex} vpshldq zmm17{k1}, zmm23, zmm31, 32
vbmi2_shift_01689:
  {evex} vpshldq zmm17{k1}, zmm23, zmm31, 63
vbmi2_shift_01690:
  {evex} vpshldq zmm17{k1}, zmm23, zmm31, 64
vbmi2_shift_01691:
  {evex} vpshldq zmm17{k1}, zmm23, zmm31, 127
vbmi2_shift_01692:
  {evex} vpshldq zmm17{k1}, zmm23, zmm31, 128
vbmi2_shift_01693:
  {evex} vpshldq zmm17{k1}, zmm23, zmm31, 255
vbmi2_shift_01694:
  {evex} vpshldq zmm17{k1}, zmm23, zmmword ptr [r13+r12*4+64], 0
vbmi2_shift_01695:
  {evex} vpshldq zmm17{k1}, zmm23, zmmword ptr [r13+r12*4+64], 1
vbmi2_shift_01696:
  {evex} vpshldq zmm17{k1}, zmm23, zmmword ptr [r13+r12*4+64], 15
vbmi2_shift_01697:
  {evex} vpshldq zmm17{k1}, zmm23, zmmword ptr [r13+r12*4+64], 16
vbmi2_shift_01698:
  {evex} vpshldq zmm17{k1}, zmm23, zmmword ptr [r13+r12*4+64], 31
vbmi2_shift_01699:
  {evex} vpshldq zmm17{k1}, zmm23, zmmword ptr [r13+r12*4+64], 32
vbmi2_shift_01700:
  {evex} vpshldq zmm17{k1}, zmm23, zmmword ptr [r13+r12*4+64], 63
vbmi2_shift_01701:
  {evex} vpshldq zmm17{k1}, zmm23, zmmword ptr [r13+r12*4+64], 64
vbmi2_shift_01702:
  {evex} vpshldq zmm17{k1}, zmm23, zmmword ptr [r13+r12*4+64], 127
vbmi2_shift_01703:
  {evex} vpshldq zmm17{k1}, zmm23, zmmword ptr [r13+r12*4+64], 128
vbmi2_shift_01704:
  {evex} vpshldq zmm17{k1}, zmm23, zmmword ptr [r13+r12*4+64], 255
vbmi2_shift_01705:
  {evex} vpshldq zmm17{k1}, zmm23, qword ptr [r13+r12*4+64]{1to8}, 0
vbmi2_shift_01706:
  {evex} vpshldq zmm17{k1}, zmm23, qword ptr [r13+r12*4+64]{1to8}, 1
vbmi2_shift_01707:
  {evex} vpshldq zmm17{k1}, zmm23, qword ptr [r13+r12*4+64]{1to8}, 15
vbmi2_shift_01708:
  {evex} vpshldq zmm17{k1}, zmm23, qword ptr [r13+r12*4+64]{1to8}, 16
vbmi2_shift_01709:
  {evex} vpshldq zmm17{k1}, zmm23, qword ptr [r13+r12*4+64]{1to8}, 31
vbmi2_shift_01710:
  {evex} vpshldq zmm17{k1}, zmm23, qword ptr [r13+r12*4+64]{1to8}, 32
vbmi2_shift_01711:
  {evex} vpshldq zmm17{k1}, zmm23, qword ptr [r13+r12*4+64]{1to8}, 63
vbmi2_shift_01712:
  {evex} vpshldq zmm17{k1}, zmm23, qword ptr [r13+r12*4+64]{1to8}, 64
vbmi2_shift_01713:
  {evex} vpshldq zmm17{k1}, zmm23, qword ptr [r13+r12*4+64]{1to8}, 127
vbmi2_shift_01714:
  {evex} vpshldq zmm17{k1}, zmm23, qword ptr [r13+r12*4+64]{1to8}, 128
vbmi2_shift_01715:
  {evex} vpshldq zmm17{k1}, zmm23, qword ptr [r13+r12*4+64]{1to8}, 255
vbmi2_shift_01716:
  {evex} vpshrdw xmm17{k1}, xmm23, xmm31, 0
vbmi2_shift_01717:
  {evex} vpshrdw xmm17{k1}, xmm23, xmm31, 1
vbmi2_shift_01718:
  {evex} vpshrdw xmm17{k1}, xmm23, xmm31, 15
vbmi2_shift_01719:
  {evex} vpshrdw xmm17{k1}, xmm23, xmm31, 16
vbmi2_shift_01720:
  {evex} vpshrdw xmm17{k1}, xmm23, xmm31, 31
vbmi2_shift_01721:
  {evex} vpshrdw xmm17{k1}, xmm23, xmm31, 32
vbmi2_shift_01722:
  {evex} vpshrdw xmm17{k1}, xmm23, xmm31, 63
vbmi2_shift_01723:
  {evex} vpshrdw xmm17{k1}, xmm23, xmm31, 64
vbmi2_shift_01724:
  {evex} vpshrdw xmm17{k1}, xmm23, xmm31, 127
vbmi2_shift_01725:
  {evex} vpshrdw xmm17{k1}, xmm23, xmm31, 128
vbmi2_shift_01726:
  {evex} vpshrdw xmm17{k1}, xmm23, xmm31, 255
vbmi2_shift_01727:
  {evex} vpshrdw xmm17{k1}, xmm23, xmmword ptr [r13+r12*4+64], 0
vbmi2_shift_01728:
  {evex} vpshrdw xmm17{k1}, xmm23, xmmword ptr [r13+r12*4+64], 1
vbmi2_shift_01729:
  {evex} vpshrdw xmm17{k1}, xmm23, xmmword ptr [r13+r12*4+64], 15
vbmi2_shift_01730:
  {evex} vpshrdw xmm17{k1}, xmm23, xmmword ptr [r13+r12*4+64], 16
vbmi2_shift_01731:
  {evex} vpshrdw xmm17{k1}, xmm23, xmmword ptr [r13+r12*4+64], 31
vbmi2_shift_01732:
  {evex} vpshrdw xmm17{k1}, xmm23, xmmword ptr [r13+r12*4+64], 32
vbmi2_shift_01733:
  {evex} vpshrdw xmm17{k1}, xmm23, xmmword ptr [r13+r12*4+64], 63
vbmi2_shift_01734:
  {evex} vpshrdw xmm17{k1}, xmm23, xmmword ptr [r13+r12*4+64], 64
vbmi2_shift_01735:
  {evex} vpshrdw xmm17{k1}, xmm23, xmmword ptr [r13+r12*4+64], 127
vbmi2_shift_01736:
  {evex} vpshrdw xmm17{k1}, xmm23, xmmword ptr [r13+r12*4+64], 128
vbmi2_shift_01737:
  {evex} vpshrdw xmm17{k1}, xmm23, xmmword ptr [r13+r12*4+64], 255
vbmi2_shift_01738:
  {evex} vpshrdw ymm17{k1}, ymm23, ymm31, 0
vbmi2_shift_01739:
  {evex} vpshrdw ymm17{k1}, ymm23, ymm31, 1
vbmi2_shift_01740:
  {evex} vpshrdw ymm17{k1}, ymm23, ymm31, 15
vbmi2_shift_01741:
  {evex} vpshrdw ymm17{k1}, ymm23, ymm31, 16
vbmi2_shift_01742:
  {evex} vpshrdw ymm17{k1}, ymm23, ymm31, 31
vbmi2_shift_01743:
  {evex} vpshrdw ymm17{k1}, ymm23, ymm31, 32
vbmi2_shift_01744:
  {evex} vpshrdw ymm17{k1}, ymm23, ymm31, 63
vbmi2_shift_01745:
  {evex} vpshrdw ymm17{k1}, ymm23, ymm31, 64
vbmi2_shift_01746:
  {evex} vpshrdw ymm17{k1}, ymm23, ymm31, 127
vbmi2_shift_01747:
  {evex} vpshrdw ymm17{k1}, ymm23, ymm31, 128
vbmi2_shift_01748:
  {evex} vpshrdw ymm17{k1}, ymm23, ymm31, 255
vbmi2_shift_01749:
  {evex} vpshrdw ymm17{k1}, ymm23, ymmword ptr [r13+r12*4+64], 0
vbmi2_shift_01750:
  {evex} vpshrdw ymm17{k1}, ymm23, ymmword ptr [r13+r12*4+64], 1
vbmi2_shift_01751:
  {evex} vpshrdw ymm17{k1}, ymm23, ymmword ptr [r13+r12*4+64], 15
vbmi2_shift_01752:
  {evex} vpshrdw ymm17{k1}, ymm23, ymmword ptr [r13+r12*4+64], 16
vbmi2_shift_01753:
  {evex} vpshrdw ymm17{k1}, ymm23, ymmword ptr [r13+r12*4+64], 31
vbmi2_shift_01754:
  {evex} vpshrdw ymm17{k1}, ymm23, ymmword ptr [r13+r12*4+64], 32
vbmi2_shift_01755:
  {evex} vpshrdw ymm17{k1}, ymm23, ymmword ptr [r13+r12*4+64], 63
vbmi2_shift_01756:
  {evex} vpshrdw ymm17{k1}, ymm23, ymmword ptr [r13+r12*4+64], 64
vbmi2_shift_01757:
  {evex} vpshrdw ymm17{k1}, ymm23, ymmword ptr [r13+r12*4+64], 127
vbmi2_shift_01758:
  {evex} vpshrdw ymm17{k1}, ymm23, ymmword ptr [r13+r12*4+64], 128
vbmi2_shift_01759:
  {evex} vpshrdw ymm17{k1}, ymm23, ymmword ptr [r13+r12*4+64], 255
vbmi2_shift_01760:
  {evex} vpshrdw zmm17{k1}, zmm23, zmm31, 0
vbmi2_shift_01761:
  {evex} vpshrdw zmm17{k1}, zmm23, zmm31, 1
vbmi2_shift_01762:
  {evex} vpshrdw zmm17{k1}, zmm23, zmm31, 15
vbmi2_shift_01763:
  {evex} vpshrdw zmm17{k1}, zmm23, zmm31, 16
vbmi2_shift_01764:
  {evex} vpshrdw zmm17{k1}, zmm23, zmm31, 31
vbmi2_shift_01765:
  {evex} vpshrdw zmm17{k1}, zmm23, zmm31, 32
vbmi2_shift_01766:
  {evex} vpshrdw zmm17{k1}, zmm23, zmm31, 63
vbmi2_shift_01767:
  {evex} vpshrdw zmm17{k1}, zmm23, zmm31, 64
vbmi2_shift_01768:
  {evex} vpshrdw zmm17{k1}, zmm23, zmm31, 127
vbmi2_shift_01769:
  {evex} vpshrdw zmm17{k1}, zmm23, zmm31, 128
vbmi2_shift_01770:
  {evex} vpshrdw zmm17{k1}, zmm23, zmm31, 255
vbmi2_shift_01771:
  {evex} vpshrdw zmm17{k1}, zmm23, zmmword ptr [r13+r12*4+64], 0
vbmi2_shift_01772:
  {evex} vpshrdw zmm17{k1}, zmm23, zmmword ptr [r13+r12*4+64], 1
vbmi2_shift_01773:
  {evex} vpshrdw zmm17{k1}, zmm23, zmmword ptr [r13+r12*4+64], 15
vbmi2_shift_01774:
  {evex} vpshrdw zmm17{k1}, zmm23, zmmword ptr [r13+r12*4+64], 16
vbmi2_shift_01775:
  {evex} vpshrdw zmm17{k1}, zmm23, zmmword ptr [r13+r12*4+64], 31
vbmi2_shift_01776:
  {evex} vpshrdw zmm17{k1}, zmm23, zmmword ptr [r13+r12*4+64], 32
vbmi2_shift_01777:
  {evex} vpshrdw zmm17{k1}, zmm23, zmmword ptr [r13+r12*4+64], 63
vbmi2_shift_01778:
  {evex} vpshrdw zmm17{k1}, zmm23, zmmword ptr [r13+r12*4+64], 64
vbmi2_shift_01779:
  {evex} vpshrdw zmm17{k1}, zmm23, zmmword ptr [r13+r12*4+64], 127
vbmi2_shift_01780:
  {evex} vpshrdw zmm17{k1}, zmm23, zmmword ptr [r13+r12*4+64], 128
vbmi2_shift_01781:
  {evex} vpshrdw zmm17{k1}, zmm23, zmmword ptr [r13+r12*4+64], 255
vbmi2_shift_01782:
  {evex} vpshrdd xmm17{k1}, xmm23, xmm31, 0
vbmi2_shift_01783:
  {evex} vpshrdd xmm17{k1}, xmm23, xmm31, 1
vbmi2_shift_01784:
  {evex} vpshrdd xmm17{k1}, xmm23, xmm31, 15
vbmi2_shift_01785:
  {evex} vpshrdd xmm17{k1}, xmm23, xmm31, 16
vbmi2_shift_01786:
  {evex} vpshrdd xmm17{k1}, xmm23, xmm31, 31
vbmi2_shift_01787:
  {evex} vpshrdd xmm17{k1}, xmm23, xmm31, 32
vbmi2_shift_01788:
  {evex} vpshrdd xmm17{k1}, xmm23, xmm31, 63
vbmi2_shift_01789:
  {evex} vpshrdd xmm17{k1}, xmm23, xmm31, 64
vbmi2_shift_01790:
  {evex} vpshrdd xmm17{k1}, xmm23, xmm31, 127
vbmi2_shift_01791:
  {evex} vpshrdd xmm17{k1}, xmm23, xmm31, 128
vbmi2_shift_01792:
  {evex} vpshrdd xmm17{k1}, xmm23, xmm31, 255
vbmi2_shift_01793:
  {evex} vpshrdd xmm17{k1}, xmm23, xmmword ptr [r13+r12*4+64], 0
vbmi2_shift_01794:
  {evex} vpshrdd xmm17{k1}, xmm23, xmmword ptr [r13+r12*4+64], 1
vbmi2_shift_01795:
  {evex} vpshrdd xmm17{k1}, xmm23, xmmword ptr [r13+r12*4+64], 15
vbmi2_shift_01796:
  {evex} vpshrdd xmm17{k1}, xmm23, xmmword ptr [r13+r12*4+64], 16
vbmi2_shift_01797:
  {evex} vpshrdd xmm17{k1}, xmm23, xmmword ptr [r13+r12*4+64], 31
vbmi2_shift_01798:
  {evex} vpshrdd xmm17{k1}, xmm23, xmmword ptr [r13+r12*4+64], 32
vbmi2_shift_01799:
  {evex} vpshrdd xmm17{k1}, xmm23, xmmword ptr [r13+r12*4+64], 63
vbmi2_shift_01800:
  {evex} vpshrdd xmm17{k1}, xmm23, xmmword ptr [r13+r12*4+64], 64
vbmi2_shift_01801:
  {evex} vpshrdd xmm17{k1}, xmm23, xmmword ptr [r13+r12*4+64], 127
vbmi2_shift_01802:
  {evex} vpshrdd xmm17{k1}, xmm23, xmmword ptr [r13+r12*4+64], 128
vbmi2_shift_01803:
  {evex} vpshrdd xmm17{k1}, xmm23, xmmword ptr [r13+r12*4+64], 255
vbmi2_shift_01804:
  {evex} vpshrdd xmm17{k1}, xmm23, dword ptr [r13+r12*4+64]{1to4}, 0
vbmi2_shift_01805:
  {evex} vpshrdd xmm17{k1}, xmm23, dword ptr [r13+r12*4+64]{1to4}, 1
vbmi2_shift_01806:
  {evex} vpshrdd xmm17{k1}, xmm23, dword ptr [r13+r12*4+64]{1to4}, 15
vbmi2_shift_01807:
  {evex} vpshrdd xmm17{k1}, xmm23, dword ptr [r13+r12*4+64]{1to4}, 16
vbmi2_shift_01808:
  {evex} vpshrdd xmm17{k1}, xmm23, dword ptr [r13+r12*4+64]{1to4}, 31
vbmi2_shift_01809:
  {evex} vpshrdd xmm17{k1}, xmm23, dword ptr [r13+r12*4+64]{1to4}, 32
vbmi2_shift_01810:
  {evex} vpshrdd xmm17{k1}, xmm23, dword ptr [r13+r12*4+64]{1to4}, 63
vbmi2_shift_01811:
  {evex} vpshrdd xmm17{k1}, xmm23, dword ptr [r13+r12*4+64]{1to4}, 64
vbmi2_shift_01812:
  {evex} vpshrdd xmm17{k1}, xmm23, dword ptr [r13+r12*4+64]{1to4}, 127
vbmi2_shift_01813:
  {evex} vpshrdd xmm17{k1}, xmm23, dword ptr [r13+r12*4+64]{1to4}, 128
vbmi2_shift_01814:
  {evex} vpshrdd xmm17{k1}, xmm23, dword ptr [r13+r12*4+64]{1to4}, 255
vbmi2_shift_01815:
  {evex} vpshrdd ymm17{k1}, ymm23, ymm31, 0
vbmi2_shift_01816:
  {evex} vpshrdd ymm17{k1}, ymm23, ymm31, 1
vbmi2_shift_01817:
  {evex} vpshrdd ymm17{k1}, ymm23, ymm31, 15
vbmi2_shift_01818:
  {evex} vpshrdd ymm17{k1}, ymm23, ymm31, 16
vbmi2_shift_01819:
  {evex} vpshrdd ymm17{k1}, ymm23, ymm31, 31
vbmi2_shift_01820:
  {evex} vpshrdd ymm17{k1}, ymm23, ymm31, 32
vbmi2_shift_01821:
  {evex} vpshrdd ymm17{k1}, ymm23, ymm31, 63
vbmi2_shift_01822:
  {evex} vpshrdd ymm17{k1}, ymm23, ymm31, 64
vbmi2_shift_01823:
  {evex} vpshrdd ymm17{k1}, ymm23, ymm31, 127
vbmi2_shift_01824:
  {evex} vpshrdd ymm17{k1}, ymm23, ymm31, 128
vbmi2_shift_01825:
  {evex} vpshrdd ymm17{k1}, ymm23, ymm31, 255
vbmi2_shift_01826:
  {evex} vpshrdd ymm17{k1}, ymm23, ymmword ptr [r13+r12*4+64], 0
vbmi2_shift_01827:
  {evex} vpshrdd ymm17{k1}, ymm23, ymmword ptr [r13+r12*4+64], 1
vbmi2_shift_01828:
  {evex} vpshrdd ymm17{k1}, ymm23, ymmword ptr [r13+r12*4+64], 15
vbmi2_shift_01829:
  {evex} vpshrdd ymm17{k1}, ymm23, ymmword ptr [r13+r12*4+64], 16
vbmi2_shift_01830:
  {evex} vpshrdd ymm17{k1}, ymm23, ymmword ptr [r13+r12*4+64], 31
vbmi2_shift_01831:
  {evex} vpshrdd ymm17{k1}, ymm23, ymmword ptr [r13+r12*4+64], 32
vbmi2_shift_01832:
  {evex} vpshrdd ymm17{k1}, ymm23, ymmword ptr [r13+r12*4+64], 63
vbmi2_shift_01833:
  {evex} vpshrdd ymm17{k1}, ymm23, ymmword ptr [r13+r12*4+64], 64
vbmi2_shift_01834:
  {evex} vpshrdd ymm17{k1}, ymm23, ymmword ptr [r13+r12*4+64], 127
vbmi2_shift_01835:
  {evex} vpshrdd ymm17{k1}, ymm23, ymmword ptr [r13+r12*4+64], 128
vbmi2_shift_01836:
  {evex} vpshrdd ymm17{k1}, ymm23, ymmword ptr [r13+r12*4+64], 255
vbmi2_shift_01837:
  {evex} vpshrdd ymm17{k1}, ymm23, dword ptr [r13+r12*4+64]{1to8}, 0
vbmi2_shift_01838:
  {evex} vpshrdd ymm17{k1}, ymm23, dword ptr [r13+r12*4+64]{1to8}, 1
vbmi2_shift_01839:
  {evex} vpshrdd ymm17{k1}, ymm23, dword ptr [r13+r12*4+64]{1to8}, 15
vbmi2_shift_01840:
  {evex} vpshrdd ymm17{k1}, ymm23, dword ptr [r13+r12*4+64]{1to8}, 16
vbmi2_shift_01841:
  {evex} vpshrdd ymm17{k1}, ymm23, dword ptr [r13+r12*4+64]{1to8}, 31
vbmi2_shift_01842:
  {evex} vpshrdd ymm17{k1}, ymm23, dword ptr [r13+r12*4+64]{1to8}, 32
vbmi2_shift_01843:
  {evex} vpshrdd ymm17{k1}, ymm23, dword ptr [r13+r12*4+64]{1to8}, 63
vbmi2_shift_01844:
  {evex} vpshrdd ymm17{k1}, ymm23, dword ptr [r13+r12*4+64]{1to8}, 64
vbmi2_shift_01845:
  {evex} vpshrdd ymm17{k1}, ymm23, dword ptr [r13+r12*4+64]{1to8}, 127
vbmi2_shift_01846:
  {evex} vpshrdd ymm17{k1}, ymm23, dword ptr [r13+r12*4+64]{1to8}, 128
vbmi2_shift_01847:
  {evex} vpshrdd ymm17{k1}, ymm23, dword ptr [r13+r12*4+64]{1to8}, 255
vbmi2_shift_01848:
  {evex} vpshrdd zmm17{k1}, zmm23, zmm31, 0
vbmi2_shift_01849:
  {evex} vpshrdd zmm17{k1}, zmm23, zmm31, 1
vbmi2_shift_01850:
  {evex} vpshrdd zmm17{k1}, zmm23, zmm31, 15
vbmi2_shift_01851:
  {evex} vpshrdd zmm17{k1}, zmm23, zmm31, 16
vbmi2_shift_01852:
  {evex} vpshrdd zmm17{k1}, zmm23, zmm31, 31
vbmi2_shift_01853:
  {evex} vpshrdd zmm17{k1}, zmm23, zmm31, 32
vbmi2_shift_01854:
  {evex} vpshrdd zmm17{k1}, zmm23, zmm31, 63
vbmi2_shift_01855:
  {evex} vpshrdd zmm17{k1}, zmm23, zmm31, 64
vbmi2_shift_01856:
  {evex} vpshrdd zmm17{k1}, zmm23, zmm31, 127
vbmi2_shift_01857:
  {evex} vpshrdd zmm17{k1}, zmm23, zmm31, 128
vbmi2_shift_01858:
  {evex} vpshrdd zmm17{k1}, zmm23, zmm31, 255
vbmi2_shift_01859:
  {evex} vpshrdd zmm17{k1}, zmm23, zmmword ptr [r13+r12*4+64], 0
vbmi2_shift_01860:
  {evex} vpshrdd zmm17{k1}, zmm23, zmmword ptr [r13+r12*4+64], 1
vbmi2_shift_01861:
  {evex} vpshrdd zmm17{k1}, zmm23, zmmword ptr [r13+r12*4+64], 15
vbmi2_shift_01862:
  {evex} vpshrdd zmm17{k1}, zmm23, zmmword ptr [r13+r12*4+64], 16
vbmi2_shift_01863:
  {evex} vpshrdd zmm17{k1}, zmm23, zmmword ptr [r13+r12*4+64], 31
vbmi2_shift_01864:
  {evex} vpshrdd zmm17{k1}, zmm23, zmmword ptr [r13+r12*4+64], 32
vbmi2_shift_01865:
  {evex} vpshrdd zmm17{k1}, zmm23, zmmword ptr [r13+r12*4+64], 63
vbmi2_shift_01866:
  {evex} vpshrdd zmm17{k1}, zmm23, zmmword ptr [r13+r12*4+64], 64
vbmi2_shift_01867:
  {evex} vpshrdd zmm17{k1}, zmm23, zmmword ptr [r13+r12*4+64], 127
vbmi2_shift_01868:
  {evex} vpshrdd zmm17{k1}, zmm23, zmmword ptr [r13+r12*4+64], 128
vbmi2_shift_01869:
  {evex} vpshrdd zmm17{k1}, zmm23, zmmword ptr [r13+r12*4+64], 255
vbmi2_shift_01870:
  {evex} vpshrdd zmm17{k1}, zmm23, dword ptr [r13+r12*4+64]{1to16}, 0
vbmi2_shift_01871:
  {evex} vpshrdd zmm17{k1}, zmm23, dword ptr [r13+r12*4+64]{1to16}, 1
vbmi2_shift_01872:
  {evex} vpshrdd zmm17{k1}, zmm23, dword ptr [r13+r12*4+64]{1to16}, 15
vbmi2_shift_01873:
  {evex} vpshrdd zmm17{k1}, zmm23, dword ptr [r13+r12*4+64]{1to16}, 16
vbmi2_shift_01874:
  {evex} vpshrdd zmm17{k1}, zmm23, dword ptr [r13+r12*4+64]{1to16}, 31
vbmi2_shift_01875:
  {evex} vpshrdd zmm17{k1}, zmm23, dword ptr [r13+r12*4+64]{1to16}, 32
vbmi2_shift_01876:
  {evex} vpshrdd zmm17{k1}, zmm23, dword ptr [r13+r12*4+64]{1to16}, 63
vbmi2_shift_01877:
  {evex} vpshrdd zmm17{k1}, zmm23, dword ptr [r13+r12*4+64]{1to16}, 64
vbmi2_shift_01878:
  {evex} vpshrdd zmm17{k1}, zmm23, dword ptr [r13+r12*4+64]{1to16}, 127
vbmi2_shift_01879:
  {evex} vpshrdd zmm17{k1}, zmm23, dword ptr [r13+r12*4+64]{1to16}, 128
vbmi2_shift_01880:
  {evex} vpshrdd zmm17{k1}, zmm23, dword ptr [r13+r12*4+64]{1to16}, 255
vbmi2_shift_01881:
  {evex} vpshrdq xmm17{k1}, xmm23, xmm31, 0
vbmi2_shift_01882:
  {evex} vpshrdq xmm17{k1}, xmm23, xmm31, 1
vbmi2_shift_01883:
  {evex} vpshrdq xmm17{k1}, xmm23, xmm31, 15
vbmi2_shift_01884:
  {evex} vpshrdq xmm17{k1}, xmm23, xmm31, 16
vbmi2_shift_01885:
  {evex} vpshrdq xmm17{k1}, xmm23, xmm31, 31
vbmi2_shift_01886:
  {evex} vpshrdq xmm17{k1}, xmm23, xmm31, 32
vbmi2_shift_01887:
  {evex} vpshrdq xmm17{k1}, xmm23, xmm31, 63
vbmi2_shift_01888:
  {evex} vpshrdq xmm17{k1}, xmm23, xmm31, 64
vbmi2_shift_01889:
  {evex} vpshrdq xmm17{k1}, xmm23, xmm31, 127
vbmi2_shift_01890:
  {evex} vpshrdq xmm17{k1}, xmm23, xmm31, 128
vbmi2_shift_01891:
  {evex} vpshrdq xmm17{k1}, xmm23, xmm31, 255
vbmi2_shift_01892:
  {evex} vpshrdq xmm17{k1}, xmm23, xmmword ptr [r13+r12*4+64], 0
vbmi2_shift_01893:
  {evex} vpshrdq xmm17{k1}, xmm23, xmmword ptr [r13+r12*4+64], 1
vbmi2_shift_01894:
  {evex} vpshrdq xmm17{k1}, xmm23, xmmword ptr [r13+r12*4+64], 15
vbmi2_shift_01895:
  {evex} vpshrdq xmm17{k1}, xmm23, xmmword ptr [r13+r12*4+64], 16
vbmi2_shift_01896:
  {evex} vpshrdq xmm17{k1}, xmm23, xmmword ptr [r13+r12*4+64], 31
vbmi2_shift_01897:
  {evex} vpshrdq xmm17{k1}, xmm23, xmmword ptr [r13+r12*4+64], 32
vbmi2_shift_01898:
  {evex} vpshrdq xmm17{k1}, xmm23, xmmword ptr [r13+r12*4+64], 63
vbmi2_shift_01899:
  {evex} vpshrdq xmm17{k1}, xmm23, xmmword ptr [r13+r12*4+64], 64
vbmi2_shift_01900:
  {evex} vpshrdq xmm17{k1}, xmm23, xmmword ptr [r13+r12*4+64], 127
vbmi2_shift_01901:
  {evex} vpshrdq xmm17{k1}, xmm23, xmmword ptr [r13+r12*4+64], 128
vbmi2_shift_01902:
  {evex} vpshrdq xmm17{k1}, xmm23, xmmword ptr [r13+r12*4+64], 255
vbmi2_shift_01903:
  {evex} vpshrdq xmm17{k1}, xmm23, qword ptr [r13+r12*4+64]{1to2}, 0
vbmi2_shift_01904:
  {evex} vpshrdq xmm17{k1}, xmm23, qword ptr [r13+r12*4+64]{1to2}, 1
vbmi2_shift_01905:
  {evex} vpshrdq xmm17{k1}, xmm23, qword ptr [r13+r12*4+64]{1to2}, 15
vbmi2_shift_01906:
  {evex} vpshrdq xmm17{k1}, xmm23, qword ptr [r13+r12*4+64]{1to2}, 16
vbmi2_shift_01907:
  {evex} vpshrdq xmm17{k1}, xmm23, qword ptr [r13+r12*4+64]{1to2}, 31
vbmi2_shift_01908:
  {evex} vpshrdq xmm17{k1}, xmm23, qword ptr [r13+r12*4+64]{1to2}, 32
vbmi2_shift_01909:
  {evex} vpshrdq xmm17{k1}, xmm23, qword ptr [r13+r12*4+64]{1to2}, 63
vbmi2_shift_01910:
  {evex} vpshrdq xmm17{k1}, xmm23, qword ptr [r13+r12*4+64]{1to2}, 64
vbmi2_shift_01911:
  {evex} vpshrdq xmm17{k1}, xmm23, qword ptr [r13+r12*4+64]{1to2}, 127
vbmi2_shift_01912:
  {evex} vpshrdq xmm17{k1}, xmm23, qword ptr [r13+r12*4+64]{1to2}, 128
vbmi2_shift_01913:
  {evex} vpshrdq xmm17{k1}, xmm23, qword ptr [r13+r12*4+64]{1to2}, 255
vbmi2_shift_01914:
  {evex} vpshrdq ymm17{k1}, ymm23, ymm31, 0
vbmi2_shift_01915:
  {evex} vpshrdq ymm17{k1}, ymm23, ymm31, 1
vbmi2_shift_01916:
  {evex} vpshrdq ymm17{k1}, ymm23, ymm31, 15
vbmi2_shift_01917:
  {evex} vpshrdq ymm17{k1}, ymm23, ymm31, 16
vbmi2_shift_01918:
  {evex} vpshrdq ymm17{k1}, ymm23, ymm31, 31
vbmi2_shift_01919:
  {evex} vpshrdq ymm17{k1}, ymm23, ymm31, 32
vbmi2_shift_01920:
  {evex} vpshrdq ymm17{k1}, ymm23, ymm31, 63
vbmi2_shift_01921:
  {evex} vpshrdq ymm17{k1}, ymm23, ymm31, 64
vbmi2_shift_01922:
  {evex} vpshrdq ymm17{k1}, ymm23, ymm31, 127
vbmi2_shift_01923:
  {evex} vpshrdq ymm17{k1}, ymm23, ymm31, 128
vbmi2_shift_01924:
  {evex} vpshrdq ymm17{k1}, ymm23, ymm31, 255
vbmi2_shift_01925:
  {evex} vpshrdq ymm17{k1}, ymm23, ymmword ptr [r13+r12*4+64], 0
vbmi2_shift_01926:
  {evex} vpshrdq ymm17{k1}, ymm23, ymmword ptr [r13+r12*4+64], 1
vbmi2_shift_01927:
  {evex} vpshrdq ymm17{k1}, ymm23, ymmword ptr [r13+r12*4+64], 15
vbmi2_shift_01928:
  {evex} vpshrdq ymm17{k1}, ymm23, ymmword ptr [r13+r12*4+64], 16
vbmi2_shift_01929:
  {evex} vpshrdq ymm17{k1}, ymm23, ymmword ptr [r13+r12*4+64], 31
vbmi2_shift_01930:
  {evex} vpshrdq ymm17{k1}, ymm23, ymmword ptr [r13+r12*4+64], 32
vbmi2_shift_01931:
  {evex} vpshrdq ymm17{k1}, ymm23, ymmword ptr [r13+r12*4+64], 63
vbmi2_shift_01932:
  {evex} vpshrdq ymm17{k1}, ymm23, ymmword ptr [r13+r12*4+64], 64
vbmi2_shift_01933:
  {evex} vpshrdq ymm17{k1}, ymm23, ymmword ptr [r13+r12*4+64], 127
vbmi2_shift_01934:
  {evex} vpshrdq ymm17{k1}, ymm23, ymmword ptr [r13+r12*4+64], 128
vbmi2_shift_01935:
  {evex} vpshrdq ymm17{k1}, ymm23, ymmword ptr [r13+r12*4+64], 255
vbmi2_shift_01936:
  {evex} vpshrdq ymm17{k1}, ymm23, qword ptr [r13+r12*4+64]{1to4}, 0
vbmi2_shift_01937:
  {evex} vpshrdq ymm17{k1}, ymm23, qword ptr [r13+r12*4+64]{1to4}, 1
vbmi2_shift_01938:
  {evex} vpshrdq ymm17{k1}, ymm23, qword ptr [r13+r12*4+64]{1to4}, 15
vbmi2_shift_01939:
  {evex} vpshrdq ymm17{k1}, ymm23, qword ptr [r13+r12*4+64]{1to4}, 16
vbmi2_shift_01940:
  {evex} vpshrdq ymm17{k1}, ymm23, qword ptr [r13+r12*4+64]{1to4}, 31
vbmi2_shift_01941:
  {evex} vpshrdq ymm17{k1}, ymm23, qword ptr [r13+r12*4+64]{1to4}, 32
vbmi2_shift_01942:
  {evex} vpshrdq ymm17{k1}, ymm23, qword ptr [r13+r12*4+64]{1to4}, 63
vbmi2_shift_01943:
  {evex} vpshrdq ymm17{k1}, ymm23, qword ptr [r13+r12*4+64]{1to4}, 64
vbmi2_shift_01944:
  {evex} vpshrdq ymm17{k1}, ymm23, qword ptr [r13+r12*4+64]{1to4}, 127
vbmi2_shift_01945:
  {evex} vpshrdq ymm17{k1}, ymm23, qword ptr [r13+r12*4+64]{1to4}, 128
vbmi2_shift_01946:
  {evex} vpshrdq ymm17{k1}, ymm23, qword ptr [r13+r12*4+64]{1to4}, 255
vbmi2_shift_01947:
  {evex} vpshrdq zmm17{k1}, zmm23, zmm31, 0
vbmi2_shift_01948:
  {evex} vpshrdq zmm17{k1}, zmm23, zmm31, 1
vbmi2_shift_01949:
  {evex} vpshrdq zmm17{k1}, zmm23, zmm31, 15
vbmi2_shift_01950:
  {evex} vpshrdq zmm17{k1}, zmm23, zmm31, 16
vbmi2_shift_01951:
  {evex} vpshrdq zmm17{k1}, zmm23, zmm31, 31
vbmi2_shift_01952:
  {evex} vpshrdq zmm17{k1}, zmm23, zmm31, 32
vbmi2_shift_01953:
  {evex} vpshrdq zmm17{k1}, zmm23, zmm31, 63
vbmi2_shift_01954:
  {evex} vpshrdq zmm17{k1}, zmm23, zmm31, 64
vbmi2_shift_01955:
  {evex} vpshrdq zmm17{k1}, zmm23, zmm31, 127
vbmi2_shift_01956:
  {evex} vpshrdq zmm17{k1}, zmm23, zmm31, 128
vbmi2_shift_01957:
  {evex} vpshrdq zmm17{k1}, zmm23, zmm31, 255
vbmi2_shift_01958:
  {evex} vpshrdq zmm17{k1}, zmm23, zmmword ptr [r13+r12*4+64], 0
vbmi2_shift_01959:
  {evex} vpshrdq zmm17{k1}, zmm23, zmmword ptr [r13+r12*4+64], 1
vbmi2_shift_01960:
  {evex} vpshrdq zmm17{k1}, zmm23, zmmword ptr [r13+r12*4+64], 15
vbmi2_shift_01961:
  {evex} vpshrdq zmm17{k1}, zmm23, zmmword ptr [r13+r12*4+64], 16
vbmi2_shift_01962:
  {evex} vpshrdq zmm17{k1}, zmm23, zmmword ptr [r13+r12*4+64], 31
vbmi2_shift_01963:
  {evex} vpshrdq zmm17{k1}, zmm23, zmmword ptr [r13+r12*4+64], 32
vbmi2_shift_01964:
  {evex} vpshrdq zmm17{k1}, zmm23, zmmword ptr [r13+r12*4+64], 63
vbmi2_shift_01965:
  {evex} vpshrdq zmm17{k1}, zmm23, zmmword ptr [r13+r12*4+64], 64
vbmi2_shift_01966:
  {evex} vpshrdq zmm17{k1}, zmm23, zmmword ptr [r13+r12*4+64], 127
vbmi2_shift_01967:
  {evex} vpshrdq zmm17{k1}, zmm23, zmmword ptr [r13+r12*4+64], 128
vbmi2_shift_01968:
  {evex} vpshrdq zmm17{k1}, zmm23, zmmword ptr [r13+r12*4+64], 255
vbmi2_shift_01969:
  {evex} vpshrdq zmm17{k1}, zmm23, qword ptr [r13+r12*4+64]{1to8}, 0
vbmi2_shift_01970:
  {evex} vpshrdq zmm17{k1}, zmm23, qword ptr [r13+r12*4+64]{1to8}, 1
vbmi2_shift_01971:
  {evex} vpshrdq zmm17{k1}, zmm23, qword ptr [r13+r12*4+64]{1to8}, 15
vbmi2_shift_01972:
  {evex} vpshrdq zmm17{k1}, zmm23, qword ptr [r13+r12*4+64]{1to8}, 16
vbmi2_shift_01973:
  {evex} vpshrdq zmm17{k1}, zmm23, qword ptr [r13+r12*4+64]{1to8}, 31
vbmi2_shift_01974:
  {evex} vpshrdq zmm17{k1}, zmm23, qword ptr [r13+r12*4+64]{1to8}, 32
vbmi2_shift_01975:
  {evex} vpshrdq zmm17{k1}, zmm23, qword ptr [r13+r12*4+64]{1to8}, 63
vbmi2_shift_01976:
  {evex} vpshrdq zmm17{k1}, zmm23, qword ptr [r13+r12*4+64]{1to8}, 64
vbmi2_shift_01977:
  {evex} vpshrdq zmm17{k1}, zmm23, qword ptr [r13+r12*4+64]{1to8}, 127
vbmi2_shift_01978:
  {evex} vpshrdq zmm17{k1}, zmm23, qword ptr [r13+r12*4+64]{1to8}, 128
vbmi2_shift_01979:
  {evex} vpshrdq zmm17{k1}, zmm23, qword ptr [r13+r12*4+64]{1to8}, 255
