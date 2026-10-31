.intel_syntax noprefix
.text
evex_27006:
  {evex} vcmpps k5{k1}, xmm17, xmm31, 5
evex_27007:
  {evex} vcmpps k5{k1}, xmm17, xmmword ptr [r13+r12*4+64], 5
evex_27008:
  {evex} vcmpps k5{k1}, xmm17, dword ptr [r13+r12*4+64]{1to4}, 5
evex_27009:
  {evex} vcmpps k5{k1}, ymm17, ymm31, 5
evex_27010:
  {evex} vcmpps k5{k1}, ymm17, ymmword ptr [r13+r12*4+64], 5
evex_27011:
  {evex} vcmpps k5{k1}, ymm17, dword ptr [r13+r12*4+64]{1to8}, 5
evex_27012:
  {evex} vcmpps k5{k1}, zmm17, zmm31, 5
evex_27013:
  {evex} vcmpps k5{k1}, zmm17, zmmword ptr [r13+r12*4+64], 5
evex_27014:
  {evex} vcmpps k5{k1}, zmm17, dword ptr [r13+r12*4+64]{1to16}, 5
evex_27015:
  {evex} vcmppd k5{k1}, xmm17, xmm31, 5
evex_27016:
  {evex} vcmppd k5{k1}, xmm17, xmmword ptr [r13+r12*4+64], 5
evex_27017:
  {evex} vcmppd k5{k1}, xmm17, qword ptr [r13+r12*4+64]{1to2}, 5
evex_27018:
  {evex} vcmppd k5{k1}, ymm17, ymm31, 5
evex_27019:
  {evex} vcmppd k5{k1}, ymm17, ymmword ptr [r13+r12*4+64], 5
evex_27020:
  {evex} vcmppd k5{k1}, ymm17, qword ptr [r13+r12*4+64]{1to4}, 5
evex_27021:
  {evex} vcmppd k5{k1}, zmm17, zmm31, 5
evex_27022:
  {evex} vcmppd k5{k1}, zmm17, zmmword ptr [r13+r12*4+64], 5
evex_27023:
  {evex} vcmppd k5{k1}, zmm17, qword ptr [r13+r12*4+64]{1to8}, 5
evex_27024:
  {evex} vpcmpd k5{k1}, xmm17, xmm31, 5
evex_27025:
  {evex} vpcmpd k5{k1}, xmm17, xmmword ptr [r13+r12*4+64], 5
evex_27026:
  {evex} vpcmpd k5{k1}, xmm17, dword ptr [r13+r12*4+64]{1to4}, 5
evex_27027:
  {evex} vpcmpd k5{k1}, ymm17, ymm31, 5
evex_27028:
  {evex} vpcmpd k5{k1}, ymm17, ymmword ptr [r13+r12*4+64], 5
evex_27029:
  {evex} vpcmpd k5{k1}, ymm17, dword ptr [r13+r12*4+64]{1to8}, 5
evex_27030:
  {evex} vpcmpd k5{k1}, zmm17, zmm31, 5
evex_27031:
  {evex} vpcmpd k5{k1}, zmm17, zmmword ptr [r13+r12*4+64], 5
evex_27032:
  {evex} vpcmpd k5{k1}, zmm17, dword ptr [r13+r12*4+64]{1to16}, 5
evex_27033:
  {evex} vpcmpq k5{k1}, xmm17, xmm31, 5
evex_27034:
  {evex} vpcmpq k5{k1}, xmm17, xmmword ptr [r13+r12*4+64], 5
evex_27035:
  {evex} vpcmpq k5{k1}, xmm17, qword ptr [r13+r12*4+64]{1to2}, 5
evex_27036:
  {evex} vpcmpq k5{k1}, ymm17, ymm31, 5
evex_27037:
  {evex} vpcmpq k5{k1}, ymm17, ymmword ptr [r13+r12*4+64], 5
evex_27038:
  {evex} vpcmpq k5{k1}, ymm17, qword ptr [r13+r12*4+64]{1to4}, 5
evex_27039:
  {evex} vpcmpq k5{k1}, zmm17, zmm31, 5
evex_27040:
  {evex} vpcmpq k5{k1}, zmm17, zmmword ptr [r13+r12*4+64], 5
evex_27041:
  {evex} vpcmpq k5{k1}, zmm17, qword ptr [r13+r12*4+64]{1to8}, 5
evex_27042:
  {evex} vpcmpud k5{k1}, xmm17, xmm31, 5
evex_27043:
  {evex} vpcmpud k5{k1}, xmm17, xmmword ptr [r13+r12*4+64], 5
evex_27044:
  {evex} vpcmpud k5{k1}, xmm17, dword ptr [r13+r12*4+64]{1to4}, 5
evex_27045:
  {evex} vpcmpud k5{k1}, ymm17, ymm31, 5
evex_27046:
  {evex} vpcmpud k5{k1}, ymm17, ymmword ptr [r13+r12*4+64], 5
evex_27047:
  {evex} vpcmpud k5{k1}, ymm17, dword ptr [r13+r12*4+64]{1to8}, 5
evex_27048:
  {evex} vpcmpud k5{k1}, zmm17, zmm31, 5
evex_27049:
  {evex} vpcmpud k5{k1}, zmm17, zmmword ptr [r13+r12*4+64], 5
evex_27050:
  {evex} vpcmpud k5{k1}, zmm17, dword ptr [r13+r12*4+64]{1to16}, 5
evex_27051:
  {evex} vpcmpuq k5{k1}, xmm17, xmm31, 5
evex_27052:
  {evex} vpcmpuq k5{k1}, xmm17, xmmword ptr [r13+r12*4+64], 5
evex_27053:
  {evex} vpcmpuq k5{k1}, xmm17, qword ptr [r13+r12*4+64]{1to2}, 5
evex_27054:
  {evex} vpcmpuq k5{k1}, ymm17, ymm31, 5
evex_27055:
  {evex} vpcmpuq k5{k1}, ymm17, ymmword ptr [r13+r12*4+64], 5
evex_27056:
  {evex} vpcmpuq k5{k1}, ymm17, qword ptr [r13+r12*4+64]{1to4}, 5
evex_27057:
  {evex} vpcmpuq k5{k1}, zmm17, zmm31, 5
evex_27058:
  {evex} vpcmpuq k5{k1}, zmm17, zmmword ptr [r13+r12*4+64], 5
evex_27059:
  {evex} vpcmpuq k5{k1}, zmm17, qword ptr [r13+r12*4+64]{1to8}, 5
evex_27060:
  {evex} vpcmpeqd k5{k1}, xmm17, xmm31
evex_27061:
  {evex} vpcmpeqd k5{k1}, xmm17, xmmword ptr [r13+r12*4+64]
evex_27062:
  {evex} vpcmpeqd k5{k1}, xmm17, dword ptr [r13+r12*4+64]{1to4}
evex_27063:
  {evex} vpcmpeqd k5{k1}, ymm17, ymm31
evex_27064:
  {evex} vpcmpeqd k5{k1}, ymm17, ymmword ptr [r13+r12*4+64]
evex_27065:
  {evex} vpcmpeqd k5{k1}, ymm17, dword ptr [r13+r12*4+64]{1to8}
evex_27066:
  {evex} vpcmpeqd k5{k1}, zmm17, zmm31
evex_27067:
  {evex} vpcmpeqd k5{k1}, zmm17, zmmword ptr [r13+r12*4+64]
evex_27068:
  {evex} vpcmpeqd k5{k1}, zmm17, dword ptr [r13+r12*4+64]{1to16}
evex_27069:
  {evex} vpcmpeqq k5{k1}, xmm17, xmm31
evex_27070:
  {evex} vpcmpeqq k5{k1}, xmm17, xmmword ptr [r13+r12*4+64]
evex_27071:
  {evex} vpcmpeqq k5{k1}, xmm17, qword ptr [r13+r12*4+64]{1to2}
evex_27072:
  {evex} vpcmpeqq k5{k1}, ymm17, ymm31
evex_27073:
  {evex} vpcmpeqq k5{k1}, ymm17, ymmword ptr [r13+r12*4+64]
evex_27074:
  {evex} vpcmpeqq k5{k1}, ymm17, qword ptr [r13+r12*4+64]{1to4}
evex_27075:
  {evex} vpcmpeqq k5{k1}, zmm17, zmm31
evex_27076:
  {evex} vpcmpeqq k5{k1}, zmm17, zmmword ptr [r13+r12*4+64]
evex_27077:
  {evex} vpcmpeqq k5{k1}, zmm17, qword ptr [r13+r12*4+64]{1to8}
evex_27078:
  {evex} vpcmpgtd k5{k1}, xmm17, xmm31
evex_27079:
  {evex} vpcmpgtd k5{k1}, xmm17, xmmword ptr [r13+r12*4+64]
evex_27080:
  {evex} vpcmpgtd k5{k1}, xmm17, dword ptr [r13+r12*4+64]{1to4}
evex_27081:
  {evex} vpcmpgtd k5{k1}, ymm17, ymm31
evex_27082:
  {evex} vpcmpgtd k5{k1}, ymm17, ymmword ptr [r13+r12*4+64]
evex_27083:
  {evex} vpcmpgtd k5{k1}, ymm17, dword ptr [r13+r12*4+64]{1to8}
evex_27084:
  {evex} vpcmpgtd k5{k1}, zmm17, zmm31
evex_27085:
  {evex} vpcmpgtd k5{k1}, zmm17, zmmword ptr [r13+r12*4+64]
evex_27086:
  {evex} vpcmpgtd k5{k1}, zmm17, dword ptr [r13+r12*4+64]{1to16}
evex_27087:
  {evex} vpcmpgtq k5{k1}, xmm17, xmm31
evex_27088:
  {evex} vpcmpgtq k5{k1}, xmm17, xmmword ptr [r13+r12*4+64]
evex_27089:
  {evex} vpcmpgtq k5{k1}, xmm17, qword ptr [r13+r12*4+64]{1to2}
evex_27090:
  {evex} vpcmpgtq k5{k1}, ymm17, ymm31
evex_27091:
  {evex} vpcmpgtq k5{k1}, ymm17, ymmword ptr [r13+r12*4+64]
evex_27092:
  {evex} vpcmpgtq k5{k1}, ymm17, qword ptr [r13+r12*4+64]{1to4}
evex_27093:
  {evex} vpcmpgtq k5{k1}, zmm17, zmm31
evex_27094:
  {evex} vpcmpgtq k5{k1}, zmm17, zmmword ptr [r13+r12*4+64]
evex_27095:
  {evex} vpcmpgtq k5{k1}, zmm17, qword ptr [r13+r12*4+64]{1to8}
evex_27096:
  {evex} vptestmd k5{k1}, xmm17, xmm31
evex_27097:
  {evex} vptestmd k5{k1}, xmm17, xmmword ptr [r13+r12*4+64]
evex_27098:
  {evex} vptestmd k5{k1}, xmm17, dword ptr [r13+r12*4+64]{1to4}
evex_27099:
  {evex} vptestmd k5{k1}, ymm17, ymm31
evex_27100:
  {evex} vptestmd k5{k1}, ymm17, ymmword ptr [r13+r12*4+64]
evex_27101:
  {evex} vptestmd k5{k1}, ymm17, dword ptr [r13+r12*4+64]{1to8}
evex_27102:
  {evex} vptestmd k5{k1}, zmm17, zmm31
evex_27103:
  {evex} vptestmd k5{k1}, zmm17, zmmword ptr [r13+r12*4+64]
evex_27104:
  {evex} vptestmd k5{k1}, zmm17, dword ptr [r13+r12*4+64]{1to16}
evex_27105:
  {evex} vptestmq k5{k1}, xmm17, xmm31
evex_27106:
  {evex} vptestmq k5{k1}, xmm17, xmmword ptr [r13+r12*4+64]
evex_27107:
  {evex} vptestmq k5{k1}, xmm17, qword ptr [r13+r12*4+64]{1to2}
evex_27108:
  {evex} vptestmq k5{k1}, ymm17, ymm31
evex_27109:
  {evex} vptestmq k5{k1}, ymm17, ymmword ptr [r13+r12*4+64]
evex_27110:
  {evex} vptestmq k5{k1}, ymm17, qword ptr [r13+r12*4+64]{1to4}
evex_27111:
  {evex} vptestmq k5{k1}, zmm17, zmm31
evex_27112:
  {evex} vptestmq k5{k1}, zmm17, zmmword ptr [r13+r12*4+64]
evex_27113:
  {evex} vptestmq k5{k1}, zmm17, qword ptr [r13+r12*4+64]{1to8}
evex_27114:
  {evex} vptestnmd k5{k1}, xmm17, xmm31
evex_27115:
  {evex} vptestnmd k5{k1}, xmm17, xmmword ptr [r13+r12*4+64]
evex_27116:
  {evex} vptestnmd k5{k1}, xmm17, dword ptr [r13+r12*4+64]{1to4}
evex_27117:
  {evex} vptestnmd k5{k1}, ymm17, ymm31
evex_27118:
  {evex} vptestnmd k5{k1}, ymm17, ymmword ptr [r13+r12*4+64]
evex_27119:
  {evex} vptestnmd k5{k1}, ymm17, dword ptr [r13+r12*4+64]{1to8}
evex_27120:
  {evex} vptestnmd k5{k1}, zmm17, zmm31
evex_27121:
  {evex} vptestnmd k5{k1}, zmm17, zmmword ptr [r13+r12*4+64]
evex_27122:
  {evex} vptestnmd k5{k1}, zmm17, dword ptr [r13+r12*4+64]{1to16}
evex_27123:
  {evex} vptestnmq k5{k1}, xmm17, xmm31
evex_27124:
  {evex} vptestnmq k5{k1}, xmm17, xmmword ptr [r13+r12*4+64]
evex_27125:
  {evex} vptestnmq k5{k1}, xmm17, qword ptr [r13+r12*4+64]{1to2}
evex_27126:
  {evex} vptestnmq k5{k1}, ymm17, ymm31
evex_27127:
  {evex} vptestnmq k5{k1}, ymm17, ymmword ptr [r13+r12*4+64]
evex_27128:
  {evex} vptestnmq k5{k1}, ymm17, qword ptr [r13+r12*4+64]{1to4}
evex_27129:
  {evex} vptestnmq k5{k1}, zmm17, zmm31
evex_27130:
  {evex} vptestnmq k5{k1}, zmm17, zmmword ptr [r13+r12*4+64]
evex_27131:
  {evex} vptestnmq k5{k1}, zmm17, qword ptr [r13+r12*4+64]{1to8}
evex_27132:
  {evex} vcmpps k5{k1}, xmm0, xmm1, 5
evex_27133:
  {evex} vcmpps k5{k1}, xmm7, xmm15, 5
evex_27134:
  {evex} vcmpps k5{k1}, xmm16, xmm31, 5
evex_27135:
  {evex} vcmpps k5{k1}, xmm31, xmm16, 5
evex_27136:
  {evex} vcmpps k5{k1}, ymm0, ymm1, 5
evex_27137:
  {evex} vcmpps k5{k1}, ymm7, ymm15, 5
evex_27138:
  {evex} vcmpps k5{k1}, ymm16, ymm31, 5
evex_27139:
  {evex} vcmpps k5{k1}, ymm31, ymm16, 5
evex_27140:
  {evex} vcmpps k5{k1}, zmm0, zmm1, 5
evex_27141:
  {evex} vcmpps k5{k1}, zmm7, zmm15, 5
evex_27142:
  {evex} vcmpps k5{k1}, zmm16, zmm31, 5
evex_27143:
  {evex} vcmpps k5{k1}, zmm31, zmm16, 5
evex_27144:
  {evex} vcmppd k5{k1}, xmm0, xmm1, 5
evex_27145:
  {evex} vcmppd k5{k1}, xmm7, xmm15, 5
evex_27146:
  {evex} vcmppd k5{k1}, xmm16, xmm31, 5
evex_27147:
  {evex} vcmppd k5{k1}, xmm31, xmm16, 5
evex_27148:
  {evex} vcmppd k5{k1}, ymm0, ymm1, 5
evex_27149:
  {evex} vcmppd k5{k1}, ymm7, ymm15, 5
evex_27150:
  {evex} vcmppd k5{k1}, ymm16, ymm31, 5
evex_27151:
  {evex} vcmppd k5{k1}, ymm31, ymm16, 5
evex_27152:
  {evex} vcmppd k5{k1}, zmm0, zmm1, 5
evex_27153:
  {evex} vcmppd k5{k1}, zmm7, zmm15, 5
evex_27154:
  {evex} vcmppd k5{k1}, zmm16, zmm31, 5
evex_27155:
  {evex} vcmppd k5{k1}, zmm31, zmm16, 5
evex_27156:
  {evex} vpcmpd k5{k1}, xmm0, xmm1, 5
evex_27157:
  {evex} vpcmpd k5{k1}, xmm7, xmm15, 5
evex_27158:
  {evex} vpcmpd k5{k1}, xmm16, xmm31, 5
evex_27159:
  {evex} vpcmpd k5{k1}, xmm31, xmm16, 5
evex_27160:
  {evex} vpcmpd k5{k1}, ymm0, ymm1, 5
evex_27161:
  {evex} vpcmpd k5{k1}, ymm7, ymm15, 5
evex_27162:
  {evex} vpcmpd k5{k1}, ymm16, ymm31, 5
evex_27163:
  {evex} vpcmpd k5{k1}, ymm31, ymm16, 5
evex_27164:
  {evex} vpcmpd k5{k1}, zmm0, zmm1, 5
evex_27165:
  {evex} vpcmpd k5{k1}, zmm7, zmm15, 5
evex_27166:
  {evex} vpcmpd k5{k1}, zmm16, zmm31, 5
evex_27167:
  {evex} vpcmpd k5{k1}, zmm31, zmm16, 5
evex_27168:
  {evex} vpcmpq k5{k1}, xmm0, xmm1, 5
evex_27169:
  {evex} vpcmpq k5{k1}, xmm7, xmm15, 5
evex_27170:
  {evex} vpcmpq k5{k1}, xmm16, xmm31, 5
evex_27171:
  {evex} vpcmpq k5{k1}, xmm31, xmm16, 5
evex_27172:
  {evex} vpcmpq k5{k1}, ymm0, ymm1, 5
evex_27173:
  {evex} vpcmpq k5{k1}, ymm7, ymm15, 5
evex_27174:
  {evex} vpcmpq k5{k1}, ymm16, ymm31, 5
evex_27175:
  {evex} vpcmpq k5{k1}, ymm31, ymm16, 5
evex_27176:
  {evex} vpcmpq k5{k1}, zmm0, zmm1, 5
evex_27177:
  {evex} vpcmpq k5{k1}, zmm7, zmm15, 5
evex_27178:
  {evex} vpcmpq k5{k1}, zmm16, zmm31, 5
evex_27179:
  {evex} vpcmpq k5{k1}, zmm31, zmm16, 5
evex_27180:
  {evex} vpcmpud k5{k1}, xmm0, xmm1, 5
evex_27181:
  {evex} vpcmpud k5{k1}, xmm7, xmm15, 5
evex_27182:
  {evex} vpcmpud k5{k1}, xmm16, xmm31, 5
evex_27183:
  {evex} vpcmpud k5{k1}, xmm31, xmm16, 5
evex_27184:
  {evex} vpcmpud k5{k1}, ymm0, ymm1, 5
evex_27185:
  {evex} vpcmpud k5{k1}, ymm7, ymm15, 5
evex_27186:
  {evex} vpcmpud k5{k1}, ymm16, ymm31, 5
evex_27187:
  {evex} vpcmpud k5{k1}, ymm31, ymm16, 5
evex_27188:
  {evex} vpcmpud k5{k1}, zmm0, zmm1, 5
evex_27189:
  {evex} vpcmpud k5{k1}, zmm7, zmm15, 5
evex_27190:
  {evex} vpcmpud k5{k1}, zmm16, zmm31, 5
evex_27191:
  {evex} vpcmpud k5{k1}, zmm31, zmm16, 5
evex_27192:
  {evex} vpcmpuq k5{k1}, xmm0, xmm1, 5
evex_27193:
  {evex} vpcmpuq k5{k1}, xmm7, xmm15, 5
evex_27194:
  {evex} vpcmpuq k5{k1}, xmm16, xmm31, 5
evex_27195:
  {evex} vpcmpuq k5{k1}, xmm31, xmm16, 5
evex_27196:
  {evex} vpcmpuq k5{k1}, ymm0, ymm1, 5
evex_27197:
  {evex} vpcmpuq k5{k1}, ymm7, ymm15, 5
evex_27198:
  {evex} vpcmpuq k5{k1}, ymm16, ymm31, 5
evex_27199:
  {evex} vpcmpuq k5{k1}, ymm31, ymm16, 5
evex_27200:
  {evex} vpcmpuq k5{k1}, zmm0, zmm1, 5
evex_27201:
  {evex} vpcmpuq k5{k1}, zmm7, zmm15, 5
evex_27202:
  {evex} vpcmpuq k5{k1}, zmm16, zmm31, 5
evex_27203:
  {evex} vpcmpuq k5{k1}, zmm31, zmm16, 5
evex_27204:
  {evex} vpcmpeqd k5{k1}, xmm0, xmm1
evex_27205:
  {evex} vpcmpeqd k5{k1}, xmm7, xmm15
evex_27206:
  {evex} vpcmpeqd k5{k1}, xmm16, xmm31
evex_27207:
  {evex} vpcmpeqd k5{k1}, xmm31, xmm16
evex_27208:
  {evex} vpcmpeqd k5{k1}, ymm0, ymm1
evex_27209:
  {evex} vpcmpeqd k5{k1}, ymm7, ymm15
evex_27210:
  {evex} vpcmpeqd k5{k1}, ymm16, ymm31
evex_27211:
  {evex} vpcmpeqd k5{k1}, ymm31, ymm16
evex_27212:
  {evex} vpcmpeqd k5{k1}, zmm0, zmm1
evex_27213:
  {evex} vpcmpeqd k5{k1}, zmm7, zmm15
evex_27214:
  {evex} vpcmpeqd k5{k1}, zmm16, zmm31
evex_27215:
  {evex} vpcmpeqd k5{k1}, zmm31, zmm16
evex_27216:
  {evex} vpcmpeqq k5{k1}, xmm0, xmm1
evex_27217:
  {evex} vpcmpeqq k5{k1}, xmm7, xmm15
evex_27218:
  {evex} vpcmpeqq k5{k1}, xmm16, xmm31
evex_27219:
  {evex} vpcmpeqq k5{k1}, xmm31, xmm16
evex_27220:
  {evex} vpcmpeqq k5{k1}, ymm0, ymm1
evex_27221:
  {evex} vpcmpeqq k5{k1}, ymm7, ymm15
evex_27222:
  {evex} vpcmpeqq k5{k1}, ymm16, ymm31
evex_27223:
  {evex} vpcmpeqq k5{k1}, ymm31, ymm16
evex_27224:
  {evex} vpcmpeqq k5{k1}, zmm0, zmm1
evex_27225:
  {evex} vpcmpeqq k5{k1}, zmm7, zmm15
evex_27226:
  {evex} vpcmpeqq k5{k1}, zmm16, zmm31
evex_27227:
  {evex} vpcmpeqq k5{k1}, zmm31, zmm16
evex_27228:
  {evex} vpcmpgtd k5{k1}, xmm0, xmm1
evex_27229:
  {evex} vpcmpgtd k5{k1}, xmm7, xmm15
evex_27230:
  {evex} vpcmpgtd k5{k1}, xmm16, xmm31
evex_27231:
  {evex} vpcmpgtd k5{k1}, xmm31, xmm16
evex_27232:
  {evex} vpcmpgtd k5{k1}, ymm0, ymm1
evex_27233:
  {evex} vpcmpgtd k5{k1}, ymm7, ymm15
evex_27234:
  {evex} vpcmpgtd k5{k1}, ymm16, ymm31
evex_27235:
  {evex} vpcmpgtd k5{k1}, ymm31, ymm16
evex_27236:
  {evex} vpcmpgtd k5{k1}, zmm0, zmm1
evex_27237:
  {evex} vpcmpgtd k5{k1}, zmm7, zmm15
evex_27238:
  {evex} vpcmpgtd k5{k1}, zmm16, zmm31
evex_27239:
  {evex} vpcmpgtd k5{k1}, zmm31, zmm16
evex_27240:
  {evex} vpcmpgtq k5{k1}, xmm0, xmm1
evex_27241:
  {evex} vpcmpgtq k5{k1}, xmm7, xmm15
evex_27242:
  {evex} vpcmpgtq k5{k1}, xmm16, xmm31
evex_27243:
  {evex} vpcmpgtq k5{k1}, xmm31, xmm16
evex_27244:
  {evex} vpcmpgtq k5{k1}, ymm0, ymm1
evex_27245:
  {evex} vpcmpgtq k5{k1}, ymm7, ymm15
evex_27246:
  {evex} vpcmpgtq k5{k1}, ymm16, ymm31
evex_27247:
  {evex} vpcmpgtq k5{k1}, ymm31, ymm16
evex_27248:
  {evex} vpcmpgtq k5{k1}, zmm0, zmm1
evex_27249:
  {evex} vpcmpgtq k5{k1}, zmm7, zmm15
evex_27250:
  {evex} vpcmpgtq k5{k1}, zmm16, zmm31
evex_27251:
  {evex} vpcmpgtq k5{k1}, zmm31, zmm16
evex_27252:
  {evex} vptestmd k5{k1}, xmm0, xmm1
evex_27253:
  {evex} vptestmd k5{k1}, xmm7, xmm15
evex_27254:
  {evex} vptestmd k5{k1}, xmm16, xmm31
evex_27255:
  {evex} vptestmd k5{k1}, xmm31, xmm16
evex_27256:
  {evex} vptestmd k5{k1}, ymm0, ymm1
evex_27257:
  {evex} vptestmd k5{k1}, ymm7, ymm15
evex_27258:
  {evex} vptestmd k5{k1}, ymm16, ymm31
evex_27259:
  {evex} vptestmd k5{k1}, ymm31, ymm16
evex_27260:
  {evex} vptestmd k5{k1}, zmm0, zmm1
evex_27261:
  {evex} vptestmd k5{k1}, zmm7, zmm15
evex_27262:
  {evex} vptestmd k5{k1}, zmm16, zmm31
evex_27263:
  {evex} vptestmd k5{k1}, zmm31, zmm16
evex_27264:
  {evex} vptestmq k5{k1}, xmm0, xmm1
evex_27265:
  {evex} vptestmq k5{k1}, xmm7, xmm15
evex_27266:
  {evex} vptestmq k5{k1}, xmm16, xmm31
evex_27267:
  {evex} vptestmq k5{k1}, xmm31, xmm16
evex_27268:
  {evex} vptestmq k5{k1}, ymm0, ymm1
evex_27269:
  {evex} vptestmq k5{k1}, ymm7, ymm15
evex_27270:
  {evex} vptestmq k5{k1}, ymm16, ymm31
evex_27271:
  {evex} vptestmq k5{k1}, ymm31, ymm16
evex_27272:
  {evex} vptestmq k5{k1}, zmm0, zmm1
evex_27273:
  {evex} vptestmq k5{k1}, zmm7, zmm15
evex_27274:
  {evex} vptestmq k5{k1}, zmm16, zmm31
evex_27275:
  {evex} vptestmq k5{k1}, zmm31, zmm16
evex_27276:
  {evex} vptestnmd k5{k1}, xmm0, xmm1
evex_27277:
  {evex} vptestnmd k5{k1}, xmm7, xmm15
evex_27278:
  {evex} vptestnmd k5{k1}, xmm16, xmm31
evex_27279:
  {evex} vptestnmd k5{k1}, xmm31, xmm16
evex_27280:
  {evex} vptestnmd k5{k1}, ymm0, ymm1
evex_27281:
  {evex} vptestnmd k5{k1}, ymm7, ymm15
evex_27282:
  {evex} vptestnmd k5{k1}, ymm16, ymm31
evex_27283:
  {evex} vptestnmd k5{k1}, ymm31, ymm16
evex_27284:
  {evex} vptestnmd k5{k1}, zmm0, zmm1
evex_27285:
  {evex} vptestnmd k5{k1}, zmm7, zmm15
evex_27286:
  {evex} vptestnmd k5{k1}, zmm16, zmm31
evex_27287:
  {evex} vptestnmd k5{k1}, zmm31, zmm16
evex_27288:
  {evex} vptestnmq k5{k1}, xmm0, xmm1
evex_27289:
  {evex} vptestnmq k5{k1}, xmm7, xmm15
evex_27290:
  {evex} vptestnmq k5{k1}, xmm16, xmm31
evex_27291:
  {evex} vptestnmq k5{k1}, xmm31, xmm16
evex_27292:
  {evex} vptestnmq k5{k1}, ymm0, ymm1
evex_27293:
  {evex} vptestnmq k5{k1}, ymm7, ymm15
evex_27294:
  {evex} vptestnmq k5{k1}, ymm16, ymm31
evex_27295:
  {evex} vptestnmq k5{k1}, ymm31, ymm16
evex_27296:
  {evex} vptestnmq k5{k1}, zmm0, zmm1
evex_27297:
  {evex} vptestnmq k5{k1}, zmm7, zmm15
evex_27298:
  {evex} vptestnmq k5{k1}, zmm16, zmm31
evex_27299:
  {evex} vptestnmq k5{k1}, zmm31, zmm16
evex_27300:
  {evex} vcmpps k0, xmm17, xmm31, 3
evex_27301:
  {evex} vcmpps k1, xmm17, xmm31, 3
evex_27302:
  {evex} vcmpps k7, xmm17, xmm31, 3
evex_27303:
  {evex} vcmpps k0{k1}, xmm17, xmm31, 3
evex_27304:
  {evex} vcmpps k1{k2}, xmm17, xmm31, 3
evex_27305:
  {evex} vcmpps k7{k7}, xmm17, xmm31, 3
evex_27306:
  {evex} vcmpps k0, ymm17, ymm31, 3
evex_27307:
  {evex} vcmpps k1, ymm17, ymm31, 3
evex_27308:
  {evex} vcmpps k7, ymm17, ymm31, 3
evex_27309:
  {evex} vcmpps k0{k1}, ymm17, ymm31, 3
evex_27310:
  {evex} vcmpps k1{k2}, ymm17, ymm31, 3
evex_27311:
  {evex} vcmpps k7{k7}, ymm17, ymm31, 3
evex_27312:
  {evex} vcmpps k0, zmm17, zmm31, 3
evex_27313:
  {evex} vcmpps k1, zmm17, zmm31, 3
evex_27314:
  {evex} vcmpps k7, zmm17, zmm31, 3
evex_27315:
  {evex} vcmpps k0{k1}, zmm17, zmm31, 3
evex_27316:
  {evex} vcmpps k1{k2}, zmm17, zmm31, 3
evex_27317:
  {evex} vcmpps k7{k7}, zmm17, zmm31, 3
evex_27318:
  {evex} vcmppd k0, xmm17, xmm31, 3
evex_27319:
  {evex} vcmppd k1, xmm17, xmm31, 3
evex_27320:
  {evex} vcmppd k7, xmm17, xmm31, 3
evex_27321:
  {evex} vcmppd k0{k1}, xmm17, xmm31, 3
evex_27322:
  {evex} vcmppd k1{k2}, xmm17, xmm31, 3
evex_27323:
  {evex} vcmppd k7{k7}, xmm17, xmm31, 3
evex_27324:
  {evex} vcmppd k0, ymm17, ymm31, 3
evex_27325:
  {evex} vcmppd k1, ymm17, ymm31, 3
evex_27326:
  {evex} vcmppd k7, ymm17, ymm31, 3
evex_27327:
  {evex} vcmppd k0{k1}, ymm17, ymm31, 3
evex_27328:
  {evex} vcmppd k1{k2}, ymm17, ymm31, 3
evex_27329:
  {evex} vcmppd k7{k7}, ymm17, ymm31, 3
evex_27330:
  {evex} vcmppd k0, zmm17, zmm31, 3
evex_27331:
  {evex} vcmppd k1, zmm17, zmm31, 3
evex_27332:
  {evex} vcmppd k7, zmm17, zmm31, 3
evex_27333:
  {evex} vcmppd k0{k1}, zmm17, zmm31, 3
evex_27334:
  {evex} vcmppd k1{k2}, zmm17, zmm31, 3
evex_27335:
  {evex} vcmppd k7{k7}, zmm17, zmm31, 3
evex_27336:
  {evex} vpcmpd k0, xmm17, xmm31, 3
evex_27337:
  {evex} vpcmpd k1, xmm17, xmm31, 3
evex_27338:
  {evex} vpcmpd k7, xmm17, xmm31, 3
evex_27339:
  {evex} vpcmpd k0{k1}, xmm17, xmm31, 3
evex_27340:
  {evex} vpcmpd k1{k2}, xmm17, xmm31, 3
evex_27341:
  {evex} vpcmpd k7{k7}, xmm17, xmm31, 3
evex_27342:
  {evex} vpcmpd k0, ymm17, ymm31, 3
evex_27343:
  {evex} vpcmpd k1, ymm17, ymm31, 3
evex_27344:
  {evex} vpcmpd k7, ymm17, ymm31, 3
evex_27345:
  {evex} vpcmpd k0{k1}, ymm17, ymm31, 3
evex_27346:
  {evex} vpcmpd k1{k2}, ymm17, ymm31, 3
evex_27347:
  {evex} vpcmpd k7{k7}, ymm17, ymm31, 3
evex_27348:
  {evex} vpcmpd k0, zmm17, zmm31, 3
evex_27349:
  {evex} vpcmpd k1, zmm17, zmm31, 3
evex_27350:
  {evex} vpcmpd k7, zmm17, zmm31, 3
evex_27351:
  {evex} vpcmpd k0{k1}, zmm17, zmm31, 3
evex_27352:
  {evex} vpcmpd k1{k2}, zmm17, zmm31, 3
evex_27353:
  {evex} vpcmpd k7{k7}, zmm17, zmm31, 3
evex_27354:
  {evex} vpcmpq k0, xmm17, xmm31, 3
evex_27355:
  {evex} vpcmpq k1, xmm17, xmm31, 3
evex_27356:
  {evex} vpcmpq k7, xmm17, xmm31, 3
evex_27357:
  {evex} vpcmpq k0{k1}, xmm17, xmm31, 3
evex_27358:
  {evex} vpcmpq k1{k2}, xmm17, xmm31, 3
evex_27359:
  {evex} vpcmpq k7{k7}, xmm17, xmm31, 3
evex_27360:
  {evex} vpcmpq k0, ymm17, ymm31, 3
evex_27361:
  {evex} vpcmpq k1, ymm17, ymm31, 3
evex_27362:
  {evex} vpcmpq k7, ymm17, ymm31, 3
evex_27363:
  {evex} vpcmpq k0{k1}, ymm17, ymm31, 3
evex_27364:
  {evex} vpcmpq k1{k2}, ymm17, ymm31, 3
evex_27365:
  {evex} vpcmpq k7{k7}, ymm17, ymm31, 3
evex_27366:
  {evex} vpcmpq k0, zmm17, zmm31, 3
evex_27367:
  {evex} vpcmpq k1, zmm17, zmm31, 3
evex_27368:
  {evex} vpcmpq k7, zmm17, zmm31, 3
evex_27369:
  {evex} vpcmpq k0{k1}, zmm17, zmm31, 3
evex_27370:
  {evex} vpcmpq k1{k2}, zmm17, zmm31, 3
evex_27371:
  {evex} vpcmpq k7{k7}, zmm17, zmm31, 3
evex_27372:
  {evex} vpcmpud k0, xmm17, xmm31, 3
evex_27373:
  {evex} vpcmpud k1, xmm17, xmm31, 3
evex_27374:
  {evex} vpcmpud k7, xmm17, xmm31, 3
evex_27375:
  {evex} vpcmpud k0{k1}, xmm17, xmm31, 3
evex_27376:
  {evex} vpcmpud k1{k2}, xmm17, xmm31, 3
evex_27377:
  {evex} vpcmpud k7{k7}, xmm17, xmm31, 3
evex_27378:
  {evex} vpcmpud k0, ymm17, ymm31, 3
evex_27379:
  {evex} vpcmpud k1, ymm17, ymm31, 3
evex_27380:
  {evex} vpcmpud k7, ymm17, ymm31, 3
evex_27381:
  {evex} vpcmpud k0{k1}, ymm17, ymm31, 3
evex_27382:
  {evex} vpcmpud k1{k2}, ymm17, ymm31, 3
evex_27383:
  {evex} vpcmpud k7{k7}, ymm17, ymm31, 3
evex_27384:
  {evex} vpcmpud k0, zmm17, zmm31, 3
evex_27385:
  {evex} vpcmpud k1, zmm17, zmm31, 3
evex_27386:
  {evex} vpcmpud k7, zmm17, zmm31, 3
evex_27387:
  {evex} vpcmpud k0{k1}, zmm17, zmm31, 3
evex_27388:
  {evex} vpcmpud k1{k2}, zmm17, zmm31, 3
evex_27389:
  {evex} vpcmpud k7{k7}, zmm17, zmm31, 3
evex_27390:
  {evex} vpcmpuq k0, xmm17, xmm31, 3
evex_27391:
  {evex} vpcmpuq k1, xmm17, xmm31, 3
evex_27392:
  {evex} vpcmpuq k7, xmm17, xmm31, 3
evex_27393:
  {evex} vpcmpuq k0{k1}, xmm17, xmm31, 3
evex_27394:
  {evex} vpcmpuq k1{k2}, xmm17, xmm31, 3
evex_27395:
  {evex} vpcmpuq k7{k7}, xmm17, xmm31, 3
evex_27396:
  {evex} vpcmpuq k0, ymm17, ymm31, 3
evex_27397:
  {evex} vpcmpuq k1, ymm17, ymm31, 3
evex_27398:
  {evex} vpcmpuq k7, ymm17, ymm31, 3
evex_27399:
  {evex} vpcmpuq k0{k1}, ymm17, ymm31, 3
evex_27400:
  {evex} vpcmpuq k1{k2}, ymm17, ymm31, 3
evex_27401:
  {evex} vpcmpuq k7{k7}, ymm17, ymm31, 3
evex_27402:
  {evex} vpcmpuq k0, zmm17, zmm31, 3
evex_27403:
  {evex} vpcmpuq k1, zmm17, zmm31, 3
evex_27404:
  {evex} vpcmpuq k7, zmm17, zmm31, 3
evex_27405:
  {evex} vpcmpuq k0{k1}, zmm17, zmm31, 3
evex_27406:
  {evex} vpcmpuq k1{k2}, zmm17, zmm31, 3
evex_27407:
  {evex} vpcmpuq k7{k7}, zmm17, zmm31, 3
evex_27408:
  {evex} vpcmpeqd k0, xmm17, xmm31
evex_27409:
  {evex} vpcmpeqd k1, xmm17, xmm31
evex_27410:
  {evex} vpcmpeqd k7, xmm17, xmm31
evex_27411:
  {evex} vpcmpeqd k0{k1}, xmm17, xmm31
evex_27412:
  {evex} vpcmpeqd k1{k2}, xmm17, xmm31
evex_27413:
  {evex} vpcmpeqd k7{k7}, xmm17, xmm31
evex_27414:
  {evex} vpcmpeqd k0, ymm17, ymm31
evex_27415:
  {evex} vpcmpeqd k1, ymm17, ymm31
evex_27416:
  {evex} vpcmpeqd k7, ymm17, ymm31
evex_27417:
  {evex} vpcmpeqd k0{k1}, ymm17, ymm31
evex_27418:
  {evex} vpcmpeqd k1{k2}, ymm17, ymm31
evex_27419:
  {evex} vpcmpeqd k7{k7}, ymm17, ymm31
evex_27420:
  {evex} vpcmpeqd k0, zmm17, zmm31
evex_27421:
  {evex} vpcmpeqd k1, zmm17, zmm31
evex_27422:
  {evex} vpcmpeqd k7, zmm17, zmm31
evex_27423:
  {evex} vpcmpeqd k0{k1}, zmm17, zmm31
evex_27424:
  {evex} vpcmpeqd k1{k2}, zmm17, zmm31
evex_27425:
  {evex} vpcmpeqd k7{k7}, zmm17, zmm31
evex_27426:
  {evex} vpcmpeqq k0, xmm17, xmm31
evex_27427:
  {evex} vpcmpeqq k1, xmm17, xmm31
evex_27428:
  {evex} vpcmpeqq k7, xmm17, xmm31
evex_27429:
  {evex} vpcmpeqq k0{k1}, xmm17, xmm31
evex_27430:
  {evex} vpcmpeqq k1{k2}, xmm17, xmm31
evex_27431:
  {evex} vpcmpeqq k7{k7}, xmm17, xmm31
evex_27432:
  {evex} vpcmpeqq k0, ymm17, ymm31
evex_27433:
  {evex} vpcmpeqq k1, ymm17, ymm31
evex_27434:
  {evex} vpcmpeqq k7, ymm17, ymm31
evex_27435:
  {evex} vpcmpeqq k0{k1}, ymm17, ymm31
evex_27436:
  {evex} vpcmpeqq k1{k2}, ymm17, ymm31
evex_27437:
  {evex} vpcmpeqq k7{k7}, ymm17, ymm31
evex_27438:
  {evex} vpcmpeqq k0, zmm17, zmm31
evex_27439:
  {evex} vpcmpeqq k1, zmm17, zmm31
evex_27440:
  {evex} vpcmpeqq k7, zmm17, zmm31
evex_27441:
  {evex} vpcmpeqq k0{k1}, zmm17, zmm31
evex_27442:
  {evex} vpcmpeqq k1{k2}, zmm17, zmm31
evex_27443:
  {evex} vpcmpeqq k7{k7}, zmm17, zmm31
evex_27444:
  {evex} vpcmpgtd k0, xmm17, xmm31
evex_27445:
  {evex} vpcmpgtd k1, xmm17, xmm31
evex_27446:
  {evex} vpcmpgtd k7, xmm17, xmm31
evex_27447:
  {evex} vpcmpgtd k0{k1}, xmm17, xmm31
evex_27448:
  {evex} vpcmpgtd k1{k2}, xmm17, xmm31
evex_27449:
  {evex} vpcmpgtd k7{k7}, xmm17, xmm31
evex_27450:
  {evex} vpcmpgtd k0, ymm17, ymm31
evex_27451:
  {evex} vpcmpgtd k1, ymm17, ymm31
evex_27452:
  {evex} vpcmpgtd k7, ymm17, ymm31
evex_27453:
  {evex} vpcmpgtd k0{k1}, ymm17, ymm31
evex_27454:
  {evex} vpcmpgtd k1{k2}, ymm17, ymm31
evex_27455:
  {evex} vpcmpgtd k7{k7}, ymm17, ymm31
evex_27456:
  {evex} vpcmpgtd k0, zmm17, zmm31
evex_27457:
  {evex} vpcmpgtd k1, zmm17, zmm31
evex_27458:
  {evex} vpcmpgtd k7, zmm17, zmm31
evex_27459:
  {evex} vpcmpgtd k0{k1}, zmm17, zmm31
evex_27460:
  {evex} vpcmpgtd k1{k2}, zmm17, zmm31
evex_27461:
  {evex} vpcmpgtd k7{k7}, zmm17, zmm31
evex_27462:
  {evex} vpcmpgtq k0, xmm17, xmm31
evex_27463:
  {evex} vpcmpgtq k1, xmm17, xmm31
evex_27464:
  {evex} vpcmpgtq k7, xmm17, xmm31
evex_27465:
  {evex} vpcmpgtq k0{k1}, xmm17, xmm31
evex_27466:
  {evex} vpcmpgtq k1{k2}, xmm17, xmm31
evex_27467:
  {evex} vpcmpgtq k7{k7}, xmm17, xmm31
evex_27468:
  {evex} vpcmpgtq k0, ymm17, ymm31
evex_27469:
  {evex} vpcmpgtq k1, ymm17, ymm31
evex_27470:
  {evex} vpcmpgtq k7, ymm17, ymm31
evex_27471:
  {evex} vpcmpgtq k0{k1}, ymm17, ymm31
evex_27472:
  {evex} vpcmpgtq k1{k2}, ymm17, ymm31
evex_27473:
  {evex} vpcmpgtq k7{k7}, ymm17, ymm31
evex_27474:
  {evex} vpcmpgtq k0, zmm17, zmm31
evex_27475:
  {evex} vpcmpgtq k1, zmm17, zmm31
evex_27476:
  {evex} vpcmpgtq k7, zmm17, zmm31
evex_27477:
  {evex} vpcmpgtq k0{k1}, zmm17, zmm31
evex_27478:
  {evex} vpcmpgtq k1{k2}, zmm17, zmm31
evex_27479:
  {evex} vpcmpgtq k7{k7}, zmm17, zmm31
evex_27480:
  {evex} vptestmd k0, xmm17, xmm31
evex_27481:
  {evex} vptestmd k1, xmm17, xmm31
evex_27482:
  {evex} vptestmd k7, xmm17, xmm31
evex_27483:
  {evex} vptestmd k0{k1}, xmm17, xmm31
evex_27484:
  {evex} vptestmd k1{k2}, xmm17, xmm31
evex_27485:
  {evex} vptestmd k7{k7}, xmm17, xmm31
evex_27486:
  {evex} vptestmd k0, ymm17, ymm31
evex_27487:
  {evex} vptestmd k1, ymm17, ymm31
evex_27488:
  {evex} vptestmd k7, ymm17, ymm31
evex_27489:
  {evex} vptestmd k0{k1}, ymm17, ymm31
evex_27490:
  {evex} vptestmd k1{k2}, ymm17, ymm31
evex_27491:
  {evex} vptestmd k7{k7}, ymm17, ymm31
evex_27492:
  {evex} vptestmd k0, zmm17, zmm31
evex_27493:
  {evex} vptestmd k1, zmm17, zmm31
evex_27494:
  {evex} vptestmd k7, zmm17, zmm31
evex_27495:
  {evex} vptestmd k0{k1}, zmm17, zmm31
evex_27496:
  {evex} vptestmd k1{k2}, zmm17, zmm31
evex_27497:
  {evex} vptestmd k7{k7}, zmm17, zmm31
evex_27498:
  {evex} vptestmq k0, xmm17, xmm31
evex_27499:
  {evex} vptestmq k1, xmm17, xmm31
evex_27500:
  {evex} vptestmq k7, xmm17, xmm31
evex_27501:
  {evex} vptestmq k0{k1}, xmm17, xmm31
evex_27502:
  {evex} vptestmq k1{k2}, xmm17, xmm31
evex_27503:
  {evex} vptestmq k7{k7}, xmm17, xmm31
evex_27504:
  {evex} vptestmq k0, ymm17, ymm31
evex_27505:
  {evex} vptestmq k1, ymm17, ymm31
evex_27506:
  {evex} vptestmq k7, ymm17, ymm31
evex_27507:
  {evex} vptestmq k0{k1}, ymm17, ymm31
evex_27508:
  {evex} vptestmq k1{k2}, ymm17, ymm31
evex_27509:
  {evex} vptestmq k7{k7}, ymm17, ymm31
evex_27510:
  {evex} vptestmq k0, zmm17, zmm31
evex_27511:
  {evex} vptestmq k1, zmm17, zmm31
evex_27512:
  {evex} vptestmq k7, zmm17, zmm31
evex_27513:
  {evex} vptestmq k0{k1}, zmm17, zmm31
evex_27514:
  {evex} vptestmq k1{k2}, zmm17, zmm31
evex_27515:
  {evex} vptestmq k7{k7}, zmm17, zmm31
evex_27516:
  {evex} vptestnmd k0, xmm17, xmm31
evex_27517:
  {evex} vptestnmd k1, xmm17, xmm31
evex_27518:
  {evex} vptestnmd k7, xmm17, xmm31
evex_27519:
  {evex} vptestnmd k0{k1}, xmm17, xmm31
evex_27520:
  {evex} vptestnmd k1{k2}, xmm17, xmm31
evex_27521:
  {evex} vptestnmd k7{k7}, xmm17, xmm31
evex_27522:
  {evex} vptestnmd k0, ymm17, ymm31
evex_27523:
  {evex} vptestnmd k1, ymm17, ymm31
evex_27524:
  {evex} vptestnmd k7, ymm17, ymm31
evex_27525:
  {evex} vptestnmd k0{k1}, ymm17, ymm31
evex_27526:
  {evex} vptestnmd k1{k2}, ymm17, ymm31
evex_27527:
  {evex} vptestnmd k7{k7}, ymm17, ymm31
evex_27528:
  {evex} vptestnmd k0, zmm17, zmm31
evex_27529:
  {evex} vptestnmd k1, zmm17, zmm31
evex_27530:
  {evex} vptestnmd k7, zmm17, zmm31
evex_27531:
  {evex} vptestnmd k0{k1}, zmm17, zmm31
evex_27532:
  {evex} vptestnmd k1{k2}, zmm17, zmm31
evex_27533:
  {evex} vptestnmd k7{k7}, zmm17, zmm31
evex_27534:
  {evex} vptestnmq k0, xmm17, xmm31
evex_27535:
  {evex} vptestnmq k1, xmm17, xmm31
evex_27536:
  {evex} vptestnmq k7, xmm17, xmm31
evex_27537:
  {evex} vptestnmq k0{k1}, xmm17, xmm31
evex_27538:
  {evex} vptestnmq k1{k2}, xmm17, xmm31
evex_27539:
  {evex} vptestnmq k7{k7}, xmm17, xmm31
evex_27540:
  {evex} vptestnmq k0, ymm17, ymm31
evex_27541:
  {evex} vptestnmq k1, ymm17, ymm31
evex_27542:
  {evex} vptestnmq k7, ymm17, ymm31
evex_27543:
  {evex} vptestnmq k0{k1}, ymm17, ymm31
evex_27544:
  {evex} vptestnmq k1{k2}, ymm17, ymm31
evex_27545:
  {evex} vptestnmq k7{k7}, ymm17, ymm31
evex_27546:
  {evex} vptestnmq k0, zmm17, zmm31
evex_27547:
  {evex} vptestnmq k1, zmm17, zmm31
evex_27548:
  {evex} vptestnmq k7, zmm17, zmm31
evex_27549:
  {evex} vptestnmq k0{k1}, zmm17, zmm31
evex_27550:
  {evex} vptestnmq k1{k2}, zmm17, zmm31
evex_27551:
  {evex} vptestnmq k7{k7}, zmm17, zmm31
evex_27552:
  {evex} vcmpps k5{k1}, xmm17, xmmword ptr [r13+2032], 2
evex_27553:
  {evex} vcmpps k5{k1}, xmm17, xmmword ptr [r13+2048], 2
evex_27554:
  {evex} vcmpps k5{k1}, xmm17, xmmword ptr [r13-2048], 2
evex_27555:
  {evex} vcmpps k5{k1}, xmm17, xmmword ptr [r13-2064], 2
evex_27556:
  {evex} vcmpps k5{k1}, xmm17, dword ptr [r13+508]{1to4}, 2
evex_27557:
  {evex} vcmpps k5{k1}, xmm17, dword ptr [r13+512]{1to4}, 2
evex_27558:
  {evex} vcmpps k5{k1}, xmm17, dword ptr [r13-512]{1to4}, 2
evex_27559:
  {evex} vcmpps k5{k1}, xmm17, dword ptr [r13-516]{1to4}, 2
evex_27560:
  {evex} vcmpps k5{k1}, ymm17, ymmword ptr [r13+4064], 2
evex_27561:
  {evex} vcmpps k5{k1}, ymm17, ymmword ptr [r13+4096], 2
evex_27562:
  {evex} vcmpps k5{k1}, ymm17, ymmword ptr [r13-4096], 2
evex_27563:
  {evex} vcmpps k5{k1}, ymm17, ymmword ptr [r13-4128], 2
evex_27564:
  {evex} vcmpps k5{k1}, ymm17, dword ptr [r13+508]{1to8}, 2
evex_27565:
  {evex} vcmpps k5{k1}, ymm17, dword ptr [r13+512]{1to8}, 2
evex_27566:
  {evex} vcmpps k5{k1}, ymm17, dword ptr [r13-512]{1to8}, 2
evex_27567:
  {evex} vcmpps k5{k1}, ymm17, dword ptr [r13-516]{1to8}, 2
evex_27568:
  {evex} vcmpps k5{k1}, zmm17, zmmword ptr [r13+8128], 2
evex_27569:
  {evex} vcmpps k5{k1}, zmm17, zmmword ptr [r13+8192], 2
evex_27570:
  {evex} vcmpps k5{k1}, zmm17, zmmword ptr [r13-8192], 2
evex_27571:
  {evex} vcmpps k5{k1}, zmm17, zmmword ptr [r13-8256], 2
evex_27572:
  {evex} vcmpps k5{k1}, zmm17, dword ptr [r13+508]{1to16}, 2
evex_27573:
  {evex} vcmpps k5{k1}, zmm17, dword ptr [r13+512]{1to16}, 2
evex_27574:
  {evex} vcmpps k5{k1}, zmm17, dword ptr [r13-512]{1to16}, 2
evex_27575:
  {evex} vcmpps k5{k1}, zmm17, dword ptr [r13-516]{1to16}, 2
evex_27576:
  {evex} vcmppd k5{k1}, xmm17, xmmword ptr [r13+2032], 2
evex_27577:
  {evex} vcmppd k5{k1}, xmm17, xmmword ptr [r13+2048], 2
evex_27578:
  {evex} vcmppd k5{k1}, xmm17, xmmword ptr [r13-2048], 2
evex_27579:
  {evex} vcmppd k5{k1}, xmm17, xmmword ptr [r13-2064], 2
evex_27580:
  {evex} vcmppd k5{k1}, xmm17, qword ptr [r13+1016]{1to2}, 2
evex_27581:
  {evex} vcmppd k5{k1}, xmm17, qword ptr [r13+1024]{1to2}, 2
evex_27582:
  {evex} vcmppd k5{k1}, xmm17, qword ptr [r13-1024]{1to2}, 2
evex_27583:
  {evex} vcmppd k5{k1}, xmm17, qword ptr [r13-1032]{1to2}, 2
evex_27584:
  {evex} vcmppd k5{k1}, ymm17, ymmword ptr [r13+4064], 2
evex_27585:
  {evex} vcmppd k5{k1}, ymm17, ymmword ptr [r13+4096], 2
evex_27586:
  {evex} vcmppd k5{k1}, ymm17, ymmword ptr [r13-4096], 2
evex_27587:
  {evex} vcmppd k5{k1}, ymm17, ymmword ptr [r13-4128], 2
evex_27588:
  {evex} vcmppd k5{k1}, ymm17, qword ptr [r13+1016]{1to4}, 2
evex_27589:
  {evex} vcmppd k5{k1}, ymm17, qword ptr [r13+1024]{1to4}, 2
evex_27590:
  {evex} vcmppd k5{k1}, ymm17, qword ptr [r13-1024]{1to4}, 2
evex_27591:
  {evex} vcmppd k5{k1}, ymm17, qword ptr [r13-1032]{1to4}, 2
evex_27592:
  {evex} vcmppd k5{k1}, zmm17, zmmword ptr [r13+8128], 2
evex_27593:
  {evex} vcmppd k5{k1}, zmm17, zmmword ptr [r13+8192], 2
evex_27594:
  {evex} vcmppd k5{k1}, zmm17, zmmword ptr [r13-8192], 2
evex_27595:
  {evex} vcmppd k5{k1}, zmm17, zmmword ptr [r13-8256], 2
evex_27596:
  {evex} vcmppd k5{k1}, zmm17, qword ptr [r13+1016]{1to8}, 2
evex_27597:
  {evex} vcmppd k5{k1}, zmm17, qword ptr [r13+1024]{1to8}, 2
evex_27598:
  {evex} vcmppd k5{k1}, zmm17, qword ptr [r13-1024]{1to8}, 2
evex_27599:
  {evex} vcmppd k5{k1}, zmm17, qword ptr [r13-1032]{1to8}, 2
evex_27600:
  {evex} vpcmpd k5{k1}, xmm17, xmmword ptr [r13+2032], 2
evex_27601:
  {evex} vpcmpd k5{k1}, xmm17, xmmword ptr [r13+2048], 2
evex_27602:
  {evex} vpcmpd k5{k1}, xmm17, xmmword ptr [r13-2048], 2
evex_27603:
  {evex} vpcmpd k5{k1}, xmm17, xmmword ptr [r13-2064], 2
evex_27604:
  {evex} vpcmpd k5{k1}, xmm17, dword ptr [r13+508]{1to4}, 2
evex_27605:
  {evex} vpcmpd k5{k1}, xmm17, dword ptr [r13+512]{1to4}, 2
evex_27606:
  {evex} vpcmpd k5{k1}, xmm17, dword ptr [r13-512]{1to4}, 2
evex_27607:
  {evex} vpcmpd k5{k1}, xmm17, dword ptr [r13-516]{1to4}, 2
evex_27608:
  {evex} vpcmpd k5{k1}, ymm17, ymmword ptr [r13+4064], 2
evex_27609:
  {evex} vpcmpd k5{k1}, ymm17, ymmword ptr [r13+4096], 2
evex_27610:
  {evex} vpcmpd k5{k1}, ymm17, ymmword ptr [r13-4096], 2
evex_27611:
  {evex} vpcmpd k5{k1}, ymm17, ymmword ptr [r13-4128], 2
evex_27612:
  {evex} vpcmpd k5{k1}, ymm17, dword ptr [r13+508]{1to8}, 2
evex_27613:
  {evex} vpcmpd k5{k1}, ymm17, dword ptr [r13+512]{1to8}, 2
evex_27614:
  {evex} vpcmpd k5{k1}, ymm17, dword ptr [r13-512]{1to8}, 2
evex_27615:
  {evex} vpcmpd k5{k1}, ymm17, dword ptr [r13-516]{1to8}, 2
evex_27616:
  {evex} vpcmpd k5{k1}, zmm17, zmmword ptr [r13+8128], 2
evex_27617:
  {evex} vpcmpd k5{k1}, zmm17, zmmword ptr [r13+8192], 2
evex_27618:
  {evex} vpcmpd k5{k1}, zmm17, zmmword ptr [r13-8192], 2
evex_27619:
  {evex} vpcmpd k5{k1}, zmm17, zmmword ptr [r13-8256], 2
evex_27620:
  {evex} vpcmpd k5{k1}, zmm17, dword ptr [r13+508]{1to16}, 2
evex_27621:
  {evex} vpcmpd k5{k1}, zmm17, dword ptr [r13+512]{1to16}, 2
evex_27622:
  {evex} vpcmpd k5{k1}, zmm17, dword ptr [r13-512]{1to16}, 2
evex_27623:
  {evex} vpcmpd k5{k1}, zmm17, dword ptr [r13-516]{1to16}, 2
evex_27624:
  {evex} vpcmpq k5{k1}, xmm17, xmmword ptr [r13+2032], 2
evex_27625:
  {evex} vpcmpq k5{k1}, xmm17, xmmword ptr [r13+2048], 2
evex_27626:
  {evex} vpcmpq k5{k1}, xmm17, xmmword ptr [r13-2048], 2
evex_27627:
  {evex} vpcmpq k5{k1}, xmm17, xmmword ptr [r13-2064], 2
evex_27628:
  {evex} vpcmpq k5{k1}, xmm17, qword ptr [r13+1016]{1to2}, 2
evex_27629:
  {evex} vpcmpq k5{k1}, xmm17, qword ptr [r13+1024]{1to2}, 2
evex_27630:
  {evex} vpcmpq k5{k1}, xmm17, qword ptr [r13-1024]{1to2}, 2
evex_27631:
  {evex} vpcmpq k5{k1}, xmm17, qword ptr [r13-1032]{1to2}, 2
evex_27632:
  {evex} vpcmpq k5{k1}, ymm17, ymmword ptr [r13+4064], 2
evex_27633:
  {evex} vpcmpq k5{k1}, ymm17, ymmword ptr [r13+4096], 2
evex_27634:
  {evex} vpcmpq k5{k1}, ymm17, ymmword ptr [r13-4096], 2
evex_27635:
  {evex} vpcmpq k5{k1}, ymm17, ymmword ptr [r13-4128], 2
evex_27636:
  {evex} vpcmpq k5{k1}, ymm17, qword ptr [r13+1016]{1to4}, 2
evex_27637:
  {evex} vpcmpq k5{k1}, ymm17, qword ptr [r13+1024]{1to4}, 2
evex_27638:
  {evex} vpcmpq k5{k1}, ymm17, qword ptr [r13-1024]{1to4}, 2
evex_27639:
  {evex} vpcmpq k5{k1}, ymm17, qword ptr [r13-1032]{1to4}, 2
evex_27640:
  {evex} vpcmpq k5{k1}, zmm17, zmmword ptr [r13+8128], 2
evex_27641:
  {evex} vpcmpq k5{k1}, zmm17, zmmword ptr [r13+8192], 2
evex_27642:
  {evex} vpcmpq k5{k1}, zmm17, zmmword ptr [r13-8192], 2
evex_27643:
  {evex} vpcmpq k5{k1}, zmm17, zmmword ptr [r13-8256], 2
evex_27644:
  {evex} vpcmpq k5{k1}, zmm17, qword ptr [r13+1016]{1to8}, 2
evex_27645:
  {evex} vpcmpq k5{k1}, zmm17, qword ptr [r13+1024]{1to8}, 2
evex_27646:
  {evex} vpcmpq k5{k1}, zmm17, qword ptr [r13-1024]{1to8}, 2
evex_27647:
  {evex} vpcmpq k5{k1}, zmm17, qword ptr [r13-1032]{1to8}, 2
evex_27648:
  {evex} vpcmpud k5{k1}, xmm17, xmmword ptr [r13+2032], 2
evex_27649:
  {evex} vpcmpud k5{k1}, xmm17, xmmword ptr [r13+2048], 2
evex_27650:
  {evex} vpcmpud k5{k1}, xmm17, xmmword ptr [r13-2048], 2
evex_27651:
  {evex} vpcmpud k5{k1}, xmm17, xmmword ptr [r13-2064], 2
evex_27652:
  {evex} vpcmpud k5{k1}, xmm17, dword ptr [r13+508]{1to4}, 2
evex_27653:
  {evex} vpcmpud k5{k1}, xmm17, dword ptr [r13+512]{1to4}, 2
evex_27654:
  {evex} vpcmpud k5{k1}, xmm17, dword ptr [r13-512]{1to4}, 2
evex_27655:
  {evex} vpcmpud k5{k1}, xmm17, dword ptr [r13-516]{1to4}, 2
evex_27656:
  {evex} vpcmpud k5{k1}, ymm17, ymmword ptr [r13+4064], 2
evex_27657:
  {evex} vpcmpud k5{k1}, ymm17, ymmword ptr [r13+4096], 2
evex_27658:
  {evex} vpcmpud k5{k1}, ymm17, ymmword ptr [r13-4096], 2
evex_27659:
  {evex} vpcmpud k5{k1}, ymm17, ymmword ptr [r13-4128], 2
evex_27660:
  {evex} vpcmpud k5{k1}, ymm17, dword ptr [r13+508]{1to8}, 2
evex_27661:
  {evex} vpcmpud k5{k1}, ymm17, dword ptr [r13+512]{1to8}, 2
evex_27662:
  {evex} vpcmpud k5{k1}, ymm17, dword ptr [r13-512]{1to8}, 2
evex_27663:
  {evex} vpcmpud k5{k1}, ymm17, dword ptr [r13-516]{1to8}, 2
evex_27664:
  {evex} vpcmpud k5{k1}, zmm17, zmmword ptr [r13+8128], 2
evex_27665:
  {evex} vpcmpud k5{k1}, zmm17, zmmword ptr [r13+8192], 2
evex_27666:
  {evex} vpcmpud k5{k1}, zmm17, zmmword ptr [r13-8192], 2
evex_27667:
  {evex} vpcmpud k5{k1}, zmm17, zmmword ptr [r13-8256], 2
evex_27668:
  {evex} vpcmpud k5{k1}, zmm17, dword ptr [r13+508]{1to16}, 2
evex_27669:
  {evex} vpcmpud k5{k1}, zmm17, dword ptr [r13+512]{1to16}, 2
evex_27670:
  {evex} vpcmpud k5{k1}, zmm17, dword ptr [r13-512]{1to16}, 2
evex_27671:
  {evex} vpcmpud k5{k1}, zmm17, dword ptr [r13-516]{1to16}, 2
evex_27672:
  {evex} vpcmpuq k5{k1}, xmm17, xmmword ptr [r13+2032], 2
evex_27673:
  {evex} vpcmpuq k5{k1}, xmm17, xmmword ptr [r13+2048], 2
evex_27674:
  {evex} vpcmpuq k5{k1}, xmm17, xmmword ptr [r13-2048], 2
evex_27675:
  {evex} vpcmpuq k5{k1}, xmm17, xmmword ptr [r13-2064], 2
evex_27676:
  {evex} vpcmpuq k5{k1}, xmm17, qword ptr [r13+1016]{1to2}, 2
evex_27677:
  {evex} vpcmpuq k5{k1}, xmm17, qword ptr [r13+1024]{1to2}, 2
evex_27678:
  {evex} vpcmpuq k5{k1}, xmm17, qword ptr [r13-1024]{1to2}, 2
evex_27679:
  {evex} vpcmpuq k5{k1}, xmm17, qword ptr [r13-1032]{1to2}, 2
evex_27680:
  {evex} vpcmpuq k5{k1}, ymm17, ymmword ptr [r13+4064], 2
evex_27681:
  {evex} vpcmpuq k5{k1}, ymm17, ymmword ptr [r13+4096], 2
evex_27682:
  {evex} vpcmpuq k5{k1}, ymm17, ymmword ptr [r13-4096], 2
evex_27683:
  {evex} vpcmpuq k5{k1}, ymm17, ymmword ptr [r13-4128], 2
evex_27684:
  {evex} vpcmpuq k5{k1}, ymm17, qword ptr [r13+1016]{1to4}, 2
evex_27685:
  {evex} vpcmpuq k5{k1}, ymm17, qword ptr [r13+1024]{1to4}, 2
evex_27686:
  {evex} vpcmpuq k5{k1}, ymm17, qword ptr [r13-1024]{1to4}, 2
evex_27687:
  {evex} vpcmpuq k5{k1}, ymm17, qword ptr [r13-1032]{1to4}, 2
evex_27688:
  {evex} vpcmpuq k5{k1}, zmm17, zmmword ptr [r13+8128], 2
evex_27689:
  {evex} vpcmpuq k5{k1}, zmm17, zmmword ptr [r13+8192], 2
evex_27690:
  {evex} vpcmpuq k5{k1}, zmm17, zmmword ptr [r13-8192], 2
evex_27691:
  {evex} vpcmpuq k5{k1}, zmm17, zmmword ptr [r13-8256], 2
evex_27692:
  {evex} vpcmpuq k5{k1}, zmm17, qword ptr [r13+1016]{1to8}, 2
evex_27693:
  {evex} vpcmpuq k5{k1}, zmm17, qword ptr [r13+1024]{1to8}, 2
evex_27694:
  {evex} vpcmpuq k5{k1}, zmm17, qword ptr [r13-1024]{1to8}, 2
evex_27695:
  {evex} vpcmpuq k5{k1}, zmm17, qword ptr [r13-1032]{1to8}, 2
evex_27696:
  {evex} vpcmpeqd k5{k1}, xmm17, xmmword ptr [r13+2032]
evex_27697:
  {evex} vpcmpeqd k5{k1}, xmm17, xmmword ptr [r13+2048]
evex_27698:
  {evex} vpcmpeqd k5{k1}, xmm17, xmmword ptr [r13-2048]
evex_27699:
  {evex} vpcmpeqd k5{k1}, xmm17, xmmword ptr [r13-2064]
evex_27700:
  {evex} vpcmpeqd k5{k1}, xmm17, dword ptr [r13+508]{1to4}
evex_27701:
  {evex} vpcmpeqd k5{k1}, xmm17, dword ptr [r13+512]{1to4}
evex_27702:
  {evex} vpcmpeqd k5{k1}, xmm17, dword ptr [r13-512]{1to4}
evex_27703:
  {evex} vpcmpeqd k5{k1}, xmm17, dword ptr [r13-516]{1to4}
evex_27704:
  {evex} vpcmpeqd k5{k1}, ymm17, ymmword ptr [r13+4064]
evex_27705:
  {evex} vpcmpeqd k5{k1}, ymm17, ymmword ptr [r13+4096]
evex_27706:
  {evex} vpcmpeqd k5{k1}, ymm17, ymmword ptr [r13-4096]
evex_27707:
  {evex} vpcmpeqd k5{k1}, ymm17, ymmword ptr [r13-4128]
evex_27708:
  {evex} vpcmpeqd k5{k1}, ymm17, dword ptr [r13+508]{1to8}
evex_27709:
  {evex} vpcmpeqd k5{k1}, ymm17, dword ptr [r13+512]{1to8}
evex_27710:
  {evex} vpcmpeqd k5{k1}, ymm17, dword ptr [r13-512]{1to8}
evex_27711:
  {evex} vpcmpeqd k5{k1}, ymm17, dword ptr [r13-516]{1to8}
evex_27712:
  {evex} vpcmpeqd k5{k1}, zmm17, zmmword ptr [r13+8128]
evex_27713:
  {evex} vpcmpeqd k5{k1}, zmm17, zmmword ptr [r13+8192]
evex_27714:
  {evex} vpcmpeqd k5{k1}, zmm17, zmmword ptr [r13-8192]
evex_27715:
  {evex} vpcmpeqd k5{k1}, zmm17, zmmword ptr [r13-8256]
evex_27716:
  {evex} vpcmpeqd k5{k1}, zmm17, dword ptr [r13+508]{1to16}
evex_27717:
  {evex} vpcmpeqd k5{k1}, zmm17, dword ptr [r13+512]{1to16}
evex_27718:
  {evex} vpcmpeqd k5{k1}, zmm17, dword ptr [r13-512]{1to16}
evex_27719:
  {evex} vpcmpeqd k5{k1}, zmm17, dword ptr [r13-516]{1to16}
evex_27720:
  {evex} vpcmpeqq k5{k1}, xmm17, xmmword ptr [r13+2032]
evex_27721:
  {evex} vpcmpeqq k5{k1}, xmm17, xmmword ptr [r13+2048]
evex_27722:
  {evex} vpcmpeqq k5{k1}, xmm17, xmmword ptr [r13-2048]
evex_27723:
  {evex} vpcmpeqq k5{k1}, xmm17, xmmword ptr [r13-2064]
evex_27724:
  {evex} vpcmpeqq k5{k1}, xmm17, qword ptr [r13+1016]{1to2}
evex_27725:
  {evex} vpcmpeqq k5{k1}, xmm17, qword ptr [r13+1024]{1to2}
evex_27726:
  {evex} vpcmpeqq k5{k1}, xmm17, qword ptr [r13-1024]{1to2}
evex_27727:
  {evex} vpcmpeqq k5{k1}, xmm17, qword ptr [r13-1032]{1to2}
evex_27728:
  {evex} vpcmpeqq k5{k1}, ymm17, ymmword ptr [r13+4064]
evex_27729:
  {evex} vpcmpeqq k5{k1}, ymm17, ymmword ptr [r13+4096]
evex_27730:
  {evex} vpcmpeqq k5{k1}, ymm17, ymmword ptr [r13-4096]
evex_27731:
  {evex} vpcmpeqq k5{k1}, ymm17, ymmword ptr [r13-4128]
evex_27732:
  {evex} vpcmpeqq k5{k1}, ymm17, qword ptr [r13+1016]{1to4}
evex_27733:
  {evex} vpcmpeqq k5{k1}, ymm17, qword ptr [r13+1024]{1to4}
evex_27734:
  {evex} vpcmpeqq k5{k1}, ymm17, qword ptr [r13-1024]{1to4}
evex_27735:
  {evex} vpcmpeqq k5{k1}, ymm17, qword ptr [r13-1032]{1to4}
evex_27736:
  {evex} vpcmpeqq k5{k1}, zmm17, zmmword ptr [r13+8128]
evex_27737:
  {evex} vpcmpeqq k5{k1}, zmm17, zmmword ptr [r13+8192]
evex_27738:
  {evex} vpcmpeqq k5{k1}, zmm17, zmmword ptr [r13-8192]
evex_27739:
  {evex} vpcmpeqq k5{k1}, zmm17, zmmword ptr [r13-8256]
evex_27740:
  {evex} vpcmpeqq k5{k1}, zmm17, qword ptr [r13+1016]{1to8}
evex_27741:
  {evex} vpcmpeqq k5{k1}, zmm17, qword ptr [r13+1024]{1to8}
evex_27742:
  {evex} vpcmpeqq k5{k1}, zmm17, qword ptr [r13-1024]{1to8}
evex_27743:
  {evex} vpcmpeqq k5{k1}, zmm17, qword ptr [r13-1032]{1to8}
evex_27744:
  {evex} vpcmpgtd k5{k1}, xmm17, xmmword ptr [r13+2032]
evex_27745:
  {evex} vpcmpgtd k5{k1}, xmm17, xmmword ptr [r13+2048]
evex_27746:
  {evex} vpcmpgtd k5{k1}, xmm17, xmmword ptr [r13-2048]
evex_27747:
  {evex} vpcmpgtd k5{k1}, xmm17, xmmword ptr [r13-2064]
evex_27748:
  {evex} vpcmpgtd k5{k1}, xmm17, dword ptr [r13+508]{1to4}
evex_27749:
  {evex} vpcmpgtd k5{k1}, xmm17, dword ptr [r13+512]{1to4}
evex_27750:
  {evex} vpcmpgtd k5{k1}, xmm17, dword ptr [r13-512]{1to4}
evex_27751:
  {evex} vpcmpgtd k5{k1}, xmm17, dword ptr [r13-516]{1to4}
evex_27752:
  {evex} vpcmpgtd k5{k1}, ymm17, ymmword ptr [r13+4064]
evex_27753:
  {evex} vpcmpgtd k5{k1}, ymm17, ymmword ptr [r13+4096]
evex_27754:
  {evex} vpcmpgtd k5{k1}, ymm17, ymmword ptr [r13-4096]
evex_27755:
  {evex} vpcmpgtd k5{k1}, ymm17, ymmword ptr [r13-4128]
evex_27756:
  {evex} vpcmpgtd k5{k1}, ymm17, dword ptr [r13+508]{1to8}
evex_27757:
  {evex} vpcmpgtd k5{k1}, ymm17, dword ptr [r13+512]{1to8}
evex_27758:
  {evex} vpcmpgtd k5{k1}, ymm17, dword ptr [r13-512]{1to8}
evex_27759:
  {evex} vpcmpgtd k5{k1}, ymm17, dword ptr [r13-516]{1to8}
evex_27760:
  {evex} vpcmpgtd k5{k1}, zmm17, zmmword ptr [r13+8128]
evex_27761:
  {evex} vpcmpgtd k5{k1}, zmm17, zmmword ptr [r13+8192]
evex_27762:
  {evex} vpcmpgtd k5{k1}, zmm17, zmmword ptr [r13-8192]
evex_27763:
  {evex} vpcmpgtd k5{k1}, zmm17, zmmword ptr [r13-8256]
evex_27764:
  {evex} vpcmpgtd k5{k1}, zmm17, dword ptr [r13+508]{1to16}
evex_27765:
  {evex} vpcmpgtd k5{k1}, zmm17, dword ptr [r13+512]{1to16}
evex_27766:
  {evex} vpcmpgtd k5{k1}, zmm17, dword ptr [r13-512]{1to16}
evex_27767:
  {evex} vpcmpgtd k5{k1}, zmm17, dword ptr [r13-516]{1to16}
evex_27768:
  {evex} vpcmpgtq k5{k1}, xmm17, xmmword ptr [r13+2032]
evex_27769:
  {evex} vpcmpgtq k5{k1}, xmm17, xmmword ptr [r13+2048]
evex_27770:
  {evex} vpcmpgtq k5{k1}, xmm17, xmmword ptr [r13-2048]
evex_27771:
  {evex} vpcmpgtq k5{k1}, xmm17, xmmword ptr [r13-2064]
evex_27772:
  {evex} vpcmpgtq k5{k1}, xmm17, qword ptr [r13+1016]{1to2}
evex_27773:
  {evex} vpcmpgtq k5{k1}, xmm17, qword ptr [r13+1024]{1to2}
evex_27774:
  {evex} vpcmpgtq k5{k1}, xmm17, qword ptr [r13-1024]{1to2}
evex_27775:
  {evex} vpcmpgtq k5{k1}, xmm17, qword ptr [r13-1032]{1to2}
evex_27776:
  {evex} vpcmpgtq k5{k1}, ymm17, ymmword ptr [r13+4064]
evex_27777:
  {evex} vpcmpgtq k5{k1}, ymm17, ymmword ptr [r13+4096]
evex_27778:
  {evex} vpcmpgtq k5{k1}, ymm17, ymmword ptr [r13-4096]
evex_27779:
  {evex} vpcmpgtq k5{k1}, ymm17, ymmword ptr [r13-4128]
evex_27780:
  {evex} vpcmpgtq k5{k1}, ymm17, qword ptr [r13+1016]{1to4}
evex_27781:
  {evex} vpcmpgtq k5{k1}, ymm17, qword ptr [r13+1024]{1to4}
evex_27782:
  {evex} vpcmpgtq k5{k1}, ymm17, qword ptr [r13-1024]{1to4}
evex_27783:
  {evex} vpcmpgtq k5{k1}, ymm17, qword ptr [r13-1032]{1to4}
evex_27784:
  {evex} vpcmpgtq k5{k1}, zmm17, zmmword ptr [r13+8128]
evex_27785:
  {evex} vpcmpgtq k5{k1}, zmm17, zmmword ptr [r13+8192]
evex_27786:
  {evex} vpcmpgtq k5{k1}, zmm17, zmmword ptr [r13-8192]
evex_27787:
  {evex} vpcmpgtq k5{k1}, zmm17, zmmword ptr [r13-8256]
evex_27788:
  {evex} vpcmpgtq k5{k1}, zmm17, qword ptr [r13+1016]{1to8}
evex_27789:
  {evex} vpcmpgtq k5{k1}, zmm17, qword ptr [r13+1024]{1to8}
evex_27790:
  {evex} vpcmpgtq k5{k1}, zmm17, qword ptr [r13-1024]{1to8}
evex_27791:
  {evex} vpcmpgtq k5{k1}, zmm17, qword ptr [r13-1032]{1to8}
evex_27792:
  {evex} vptestmd k5{k1}, xmm17, xmmword ptr [r13+2032]
evex_27793:
  {evex} vptestmd k5{k1}, xmm17, xmmword ptr [r13+2048]
evex_27794:
  {evex} vptestmd k5{k1}, xmm17, xmmword ptr [r13-2048]
evex_27795:
  {evex} vptestmd k5{k1}, xmm17, xmmword ptr [r13-2064]
evex_27796:
  {evex} vptestmd k5{k1}, xmm17, dword ptr [r13+508]{1to4}
evex_27797:
  {evex} vptestmd k5{k1}, xmm17, dword ptr [r13+512]{1to4}
evex_27798:
  {evex} vptestmd k5{k1}, xmm17, dword ptr [r13-512]{1to4}
evex_27799:
  {evex} vptestmd k5{k1}, xmm17, dword ptr [r13-516]{1to4}
evex_27800:
  {evex} vptestmd k5{k1}, ymm17, ymmword ptr [r13+4064]
evex_27801:
  {evex} vptestmd k5{k1}, ymm17, ymmword ptr [r13+4096]
evex_27802:
  {evex} vptestmd k5{k1}, ymm17, ymmword ptr [r13-4096]
evex_27803:
  {evex} vptestmd k5{k1}, ymm17, ymmword ptr [r13-4128]
evex_27804:
  {evex} vptestmd k5{k1}, ymm17, dword ptr [r13+508]{1to8}
evex_27805:
  {evex} vptestmd k5{k1}, ymm17, dword ptr [r13+512]{1to8}
evex_27806:
  {evex} vptestmd k5{k1}, ymm17, dword ptr [r13-512]{1to8}
evex_27807:
  {evex} vptestmd k5{k1}, ymm17, dword ptr [r13-516]{1to8}
evex_27808:
  {evex} vptestmd k5{k1}, zmm17, zmmword ptr [r13+8128]
evex_27809:
  {evex} vptestmd k5{k1}, zmm17, zmmword ptr [r13+8192]
evex_27810:
  {evex} vptestmd k5{k1}, zmm17, zmmword ptr [r13-8192]
evex_27811:
  {evex} vptestmd k5{k1}, zmm17, zmmword ptr [r13-8256]
evex_27812:
  {evex} vptestmd k5{k1}, zmm17, dword ptr [r13+508]{1to16}
evex_27813:
  {evex} vptestmd k5{k1}, zmm17, dword ptr [r13+512]{1to16}
evex_27814:
  {evex} vptestmd k5{k1}, zmm17, dword ptr [r13-512]{1to16}
evex_27815:
  {evex} vptestmd k5{k1}, zmm17, dword ptr [r13-516]{1to16}
evex_27816:
  {evex} vptestmq k5{k1}, xmm17, xmmword ptr [r13+2032]
evex_27817:
  {evex} vptestmq k5{k1}, xmm17, xmmword ptr [r13+2048]
evex_27818:
  {evex} vptestmq k5{k1}, xmm17, xmmword ptr [r13-2048]
evex_27819:
  {evex} vptestmq k5{k1}, xmm17, xmmword ptr [r13-2064]
evex_27820:
  {evex} vptestmq k5{k1}, xmm17, qword ptr [r13+1016]{1to2}
evex_27821:
  {evex} vptestmq k5{k1}, xmm17, qword ptr [r13+1024]{1to2}
evex_27822:
  {evex} vptestmq k5{k1}, xmm17, qword ptr [r13-1024]{1to2}
evex_27823:
  {evex} vptestmq k5{k1}, xmm17, qword ptr [r13-1032]{1to2}
evex_27824:
  {evex} vptestmq k5{k1}, ymm17, ymmword ptr [r13+4064]
evex_27825:
  {evex} vptestmq k5{k1}, ymm17, ymmword ptr [r13+4096]
evex_27826:
  {evex} vptestmq k5{k1}, ymm17, ymmword ptr [r13-4096]
evex_27827:
  {evex} vptestmq k5{k1}, ymm17, ymmword ptr [r13-4128]
evex_27828:
  {evex} vptestmq k5{k1}, ymm17, qword ptr [r13+1016]{1to4}
evex_27829:
  {evex} vptestmq k5{k1}, ymm17, qword ptr [r13+1024]{1to4}
evex_27830:
  {evex} vptestmq k5{k1}, ymm17, qword ptr [r13-1024]{1to4}
evex_27831:
  {evex} vptestmq k5{k1}, ymm17, qword ptr [r13-1032]{1to4}
evex_27832:
  {evex} vptestmq k5{k1}, zmm17, zmmword ptr [r13+8128]
evex_27833:
  {evex} vptestmq k5{k1}, zmm17, zmmword ptr [r13+8192]
evex_27834:
  {evex} vptestmq k5{k1}, zmm17, zmmword ptr [r13-8192]
evex_27835:
  {evex} vptestmq k5{k1}, zmm17, zmmword ptr [r13-8256]
evex_27836:
  {evex} vptestmq k5{k1}, zmm17, qword ptr [r13+1016]{1to8}
evex_27837:
  {evex} vptestmq k5{k1}, zmm17, qword ptr [r13+1024]{1to8}
evex_27838:
  {evex} vptestmq k5{k1}, zmm17, qword ptr [r13-1024]{1to8}
evex_27839:
  {evex} vptestmq k5{k1}, zmm17, qword ptr [r13-1032]{1to8}
evex_27840:
  {evex} vptestnmd k5{k1}, xmm17, xmmword ptr [r13+2032]
evex_27841:
  {evex} vptestnmd k5{k1}, xmm17, xmmword ptr [r13+2048]
evex_27842:
  {evex} vptestnmd k5{k1}, xmm17, xmmword ptr [r13-2048]
evex_27843:
  {evex} vptestnmd k5{k1}, xmm17, xmmword ptr [r13-2064]
evex_27844:
  {evex} vptestnmd k5{k1}, xmm17, dword ptr [r13+508]{1to4}
evex_27845:
  {evex} vptestnmd k5{k1}, xmm17, dword ptr [r13+512]{1to4}
evex_27846:
  {evex} vptestnmd k5{k1}, xmm17, dword ptr [r13-512]{1to4}
evex_27847:
  {evex} vptestnmd k5{k1}, xmm17, dword ptr [r13-516]{1to4}
evex_27848:
  {evex} vptestnmd k5{k1}, ymm17, ymmword ptr [r13+4064]
evex_27849:
  {evex} vptestnmd k5{k1}, ymm17, ymmword ptr [r13+4096]
evex_27850:
  {evex} vptestnmd k5{k1}, ymm17, ymmword ptr [r13-4096]
evex_27851:
  {evex} vptestnmd k5{k1}, ymm17, ymmword ptr [r13-4128]
evex_27852:
  {evex} vptestnmd k5{k1}, ymm17, dword ptr [r13+508]{1to8}
evex_27853:
  {evex} vptestnmd k5{k1}, ymm17, dword ptr [r13+512]{1to8}
evex_27854:
  {evex} vptestnmd k5{k1}, ymm17, dword ptr [r13-512]{1to8}
evex_27855:
  {evex} vptestnmd k5{k1}, ymm17, dword ptr [r13-516]{1to8}
evex_27856:
  {evex} vptestnmd k5{k1}, zmm17, zmmword ptr [r13+8128]
evex_27857:
  {evex} vptestnmd k5{k1}, zmm17, zmmword ptr [r13+8192]
evex_27858:
  {evex} vptestnmd k5{k1}, zmm17, zmmword ptr [r13-8192]
evex_27859:
  {evex} vptestnmd k5{k1}, zmm17, zmmword ptr [r13-8256]
evex_27860:
  {evex} vptestnmd k5{k1}, zmm17, dword ptr [r13+508]{1to16}
evex_27861:
  {evex} vptestnmd k5{k1}, zmm17, dword ptr [r13+512]{1to16}
evex_27862:
  {evex} vptestnmd k5{k1}, zmm17, dword ptr [r13-512]{1to16}
evex_27863:
  {evex} vptestnmd k5{k1}, zmm17, dword ptr [r13-516]{1to16}
evex_27864:
  {evex} vptestnmq k5{k1}, xmm17, xmmword ptr [r13+2032]
evex_27865:
  {evex} vptestnmq k5{k1}, xmm17, xmmword ptr [r13+2048]
evex_27866:
  {evex} vptestnmq k5{k1}, xmm17, xmmword ptr [r13-2048]
evex_27867:
  {evex} vptestnmq k5{k1}, xmm17, xmmword ptr [r13-2064]
evex_27868:
  {evex} vptestnmq k5{k1}, xmm17, qword ptr [r13+1016]{1to2}
evex_27869:
  {evex} vptestnmq k5{k1}, xmm17, qword ptr [r13+1024]{1to2}
evex_27870:
  {evex} vptestnmq k5{k1}, xmm17, qword ptr [r13-1024]{1to2}
evex_27871:
  {evex} vptestnmq k5{k1}, xmm17, qword ptr [r13-1032]{1to2}
evex_27872:
  {evex} vptestnmq k5{k1}, ymm17, ymmword ptr [r13+4064]
evex_27873:
  {evex} vptestnmq k5{k1}, ymm17, ymmword ptr [r13+4096]
evex_27874:
  {evex} vptestnmq k5{k1}, ymm17, ymmword ptr [r13-4096]
evex_27875:
  {evex} vptestnmq k5{k1}, ymm17, ymmword ptr [r13-4128]
evex_27876:
  {evex} vptestnmq k5{k1}, ymm17, qword ptr [r13+1016]{1to4}
evex_27877:
  {evex} vptestnmq k5{k1}, ymm17, qword ptr [r13+1024]{1to4}
evex_27878:
  {evex} vptestnmq k5{k1}, ymm17, qword ptr [r13-1024]{1to4}
evex_27879:
  {evex} vptestnmq k5{k1}, ymm17, qword ptr [r13-1032]{1to4}
evex_27880:
  {evex} vptestnmq k5{k1}, zmm17, zmmword ptr [r13+8128]
evex_27881:
  {evex} vptestnmq k5{k1}, zmm17, zmmword ptr [r13+8192]
evex_27882:
  {evex} vptestnmq k5{k1}, zmm17, zmmword ptr [r13-8192]
evex_27883:
  {evex} vptestnmq k5{k1}, zmm17, zmmword ptr [r13-8256]
evex_27884:
  {evex} vptestnmq k5{k1}, zmm17, qword ptr [r13+1016]{1to8}
evex_27885:
  {evex} vptestnmq k5{k1}, zmm17, qword ptr [r13+1024]{1to8}
evex_27886:
  {evex} vptestnmq k5{k1}, zmm17, qword ptr [r13-1024]{1to8}
evex_27887:
  {evex} vptestnmq k5{k1}, zmm17, qword ptr [r13-1032]{1to8}
evex_27888:
  {evex} vcmpps k5{k1}, xmm17, xmmword ptr [rax], 4
evex_27889:
  {evex} vcmpps k5{k1}, xmm17, xmmword ptr [r13+r12*4+64], 4
evex_27890:
  {evex} vcmpps k5{k1}, xmm17, xmmword ptr [r12*8+4660], 4
evex_27891:
  {evex} vcmpps k5{k1}, xmm17, xmmword ptr [rip+256], 4
evex_27892:
  {evex} vcmpps k5{k1}, xmm17, dword ptr [rax]{1to4}, 4
evex_27893:
  {evex} vcmpps k5{k1}, xmm17, dword ptr [r13+r12*4+64]{1to4}, 4
evex_27894:
  {evex} vcmpps k5{k1}, xmm17, dword ptr [r12*8+4660]{1to4}, 4
evex_27895:
  {evex} vcmpps k5{k1}, xmm17, dword ptr [rip+256]{1to4}, 4
evex_27896:
  {evex} vcmpps k5{k1}, ymm17, ymmword ptr [rax], 4
evex_27897:
  {evex} vcmpps k5{k1}, ymm17, ymmword ptr [r13+r12*4+64], 4
evex_27898:
  {evex} vcmpps k5{k1}, ymm17, ymmword ptr [r12*8+4660], 4
evex_27899:
  {evex} vcmpps k5{k1}, ymm17, ymmword ptr [rip+256], 4
evex_27900:
  {evex} vcmpps k5{k1}, ymm17, dword ptr [rax]{1to8}, 4
evex_27901:
  {evex} vcmpps k5{k1}, ymm17, dword ptr [r13+r12*4+64]{1to8}, 4
evex_27902:
  {evex} vcmpps k5{k1}, ymm17, dword ptr [r12*8+4660]{1to8}, 4
evex_27903:
  {evex} vcmpps k5{k1}, ymm17, dword ptr [rip+256]{1to8}, 4
evex_27904:
  {evex} vcmpps k5{k1}, zmm17, zmmword ptr [rax], 4
evex_27905:
  {evex} vcmpps k5{k1}, zmm17, zmmword ptr [r13+r12*4+64], 4
evex_27906:
  {evex} vcmpps k5{k1}, zmm17, zmmword ptr [r12*8+4660], 4
evex_27907:
  {evex} vcmpps k5{k1}, zmm17, zmmword ptr [rip+256], 4
evex_27908:
  {evex} vcmpps k5{k1}, zmm17, dword ptr [rax]{1to16}, 4
evex_27909:
  {evex} vcmpps k5{k1}, zmm17, dword ptr [r13+r12*4+64]{1to16}, 4
evex_27910:
  {evex} vcmpps k5{k1}, zmm17, dword ptr [r12*8+4660]{1to16}, 4
evex_27911:
  {evex} vcmpps k5{k1}, zmm17, dword ptr [rip+256]{1to16}, 4
evex_27912:
  {evex} vcmppd k5{k1}, xmm17, xmmword ptr [rax], 4
evex_27913:
  {evex} vcmppd k5{k1}, xmm17, xmmword ptr [r13+r12*4+64], 4
evex_27914:
  {evex} vcmppd k5{k1}, xmm17, xmmword ptr [r12*8+4660], 4
evex_27915:
  {evex} vcmppd k5{k1}, xmm17, xmmword ptr [rip+256], 4
evex_27916:
  {evex} vcmppd k5{k1}, xmm17, qword ptr [rax]{1to2}, 4
evex_27917:
  {evex} vcmppd k5{k1}, xmm17, qword ptr [r13+r12*4+64]{1to2}, 4
evex_27918:
  {evex} vcmppd k5{k1}, xmm17, qword ptr [r12*8+4660]{1to2}, 4
evex_27919:
  {evex} vcmppd k5{k1}, xmm17, qword ptr [rip+256]{1to2}, 4
evex_27920:
  {evex} vcmppd k5{k1}, ymm17, ymmword ptr [rax], 4
evex_27921:
  {evex} vcmppd k5{k1}, ymm17, ymmword ptr [r13+r12*4+64], 4
evex_27922:
  {evex} vcmppd k5{k1}, ymm17, ymmword ptr [r12*8+4660], 4
evex_27923:
  {evex} vcmppd k5{k1}, ymm17, ymmword ptr [rip+256], 4
evex_27924:
  {evex} vcmppd k5{k1}, ymm17, qword ptr [rax]{1to4}, 4
evex_27925:
  {evex} vcmppd k5{k1}, ymm17, qword ptr [r13+r12*4+64]{1to4}, 4
evex_27926:
  {evex} vcmppd k5{k1}, ymm17, qword ptr [r12*8+4660]{1to4}, 4
evex_27927:
  {evex} vcmppd k5{k1}, ymm17, qword ptr [rip+256]{1to4}, 4
evex_27928:
  {evex} vcmppd k5{k1}, zmm17, zmmword ptr [rax], 4
evex_27929:
  {evex} vcmppd k5{k1}, zmm17, zmmword ptr [r13+r12*4+64], 4
evex_27930:
  {evex} vcmppd k5{k1}, zmm17, zmmword ptr [r12*8+4660], 4
evex_27931:
  {evex} vcmppd k5{k1}, zmm17, zmmword ptr [rip+256], 4
evex_27932:
  {evex} vcmppd k5{k1}, zmm17, qword ptr [rax]{1to8}, 4
evex_27933:
  {evex} vcmppd k5{k1}, zmm17, qword ptr [r13+r12*4+64]{1to8}, 4
evex_27934:
  {evex} vcmppd k5{k1}, zmm17, qword ptr [r12*8+4660]{1to8}, 4
evex_27935:
  {evex} vcmppd k5{k1}, zmm17, qword ptr [rip+256]{1to8}, 4
evex_27936:
  {evex} vpcmpd k5{k1}, xmm17, xmmword ptr [rax], 4
evex_27937:
  {evex} vpcmpd k5{k1}, xmm17, xmmword ptr [r13+r12*4+64], 4
evex_27938:
  {evex} vpcmpd k5{k1}, xmm17, xmmword ptr [r12*8+4660], 4
evex_27939:
  {evex} vpcmpd k5{k1}, xmm17, xmmword ptr [rip+256], 4
evex_27940:
  {evex} vpcmpd k5{k1}, xmm17, dword ptr [rax]{1to4}, 4
evex_27941:
  {evex} vpcmpd k5{k1}, xmm17, dword ptr [r13+r12*4+64]{1to4}, 4
evex_27942:
  {evex} vpcmpd k5{k1}, xmm17, dword ptr [r12*8+4660]{1to4}, 4
evex_27943:
  {evex} vpcmpd k5{k1}, xmm17, dword ptr [rip+256]{1to4}, 4
evex_27944:
  {evex} vpcmpd k5{k1}, ymm17, ymmword ptr [rax], 4
evex_27945:
  {evex} vpcmpd k5{k1}, ymm17, ymmword ptr [r13+r12*4+64], 4
evex_27946:
  {evex} vpcmpd k5{k1}, ymm17, ymmword ptr [r12*8+4660], 4
evex_27947:
  {evex} vpcmpd k5{k1}, ymm17, ymmword ptr [rip+256], 4
evex_27948:
  {evex} vpcmpd k5{k1}, ymm17, dword ptr [rax]{1to8}, 4
evex_27949:
  {evex} vpcmpd k5{k1}, ymm17, dword ptr [r13+r12*4+64]{1to8}, 4
evex_27950:
  {evex} vpcmpd k5{k1}, ymm17, dword ptr [r12*8+4660]{1to8}, 4
evex_27951:
  {evex} vpcmpd k5{k1}, ymm17, dword ptr [rip+256]{1to8}, 4
evex_27952:
  {evex} vpcmpd k5{k1}, zmm17, zmmword ptr [rax], 4
evex_27953:
  {evex} vpcmpd k5{k1}, zmm17, zmmword ptr [r13+r12*4+64], 4
evex_27954:
  {evex} vpcmpd k5{k1}, zmm17, zmmword ptr [r12*8+4660], 4
evex_27955:
  {evex} vpcmpd k5{k1}, zmm17, zmmword ptr [rip+256], 4
evex_27956:
  {evex} vpcmpd k5{k1}, zmm17, dword ptr [rax]{1to16}, 4
evex_27957:
  {evex} vpcmpd k5{k1}, zmm17, dword ptr [r13+r12*4+64]{1to16}, 4
evex_27958:
  {evex} vpcmpd k5{k1}, zmm17, dword ptr [r12*8+4660]{1to16}, 4
evex_27959:
  {evex} vpcmpd k5{k1}, zmm17, dword ptr [rip+256]{1to16}, 4
evex_27960:
  {evex} vpcmpq k5{k1}, xmm17, xmmword ptr [rax], 4
evex_27961:
  {evex} vpcmpq k5{k1}, xmm17, xmmword ptr [r13+r12*4+64], 4
evex_27962:
  {evex} vpcmpq k5{k1}, xmm17, xmmword ptr [r12*8+4660], 4
evex_27963:
  {evex} vpcmpq k5{k1}, xmm17, xmmword ptr [rip+256], 4
evex_27964:
  {evex} vpcmpq k5{k1}, xmm17, qword ptr [rax]{1to2}, 4
evex_27965:
  {evex} vpcmpq k5{k1}, xmm17, qword ptr [r13+r12*4+64]{1to2}, 4
evex_27966:
  {evex} vpcmpq k5{k1}, xmm17, qword ptr [r12*8+4660]{1to2}, 4
evex_27967:
  {evex} vpcmpq k5{k1}, xmm17, qword ptr [rip+256]{1to2}, 4
evex_27968:
  {evex} vpcmpq k5{k1}, ymm17, ymmword ptr [rax], 4
evex_27969:
  {evex} vpcmpq k5{k1}, ymm17, ymmword ptr [r13+r12*4+64], 4
evex_27970:
  {evex} vpcmpq k5{k1}, ymm17, ymmword ptr [r12*8+4660], 4
evex_27971:
  {evex} vpcmpq k5{k1}, ymm17, ymmword ptr [rip+256], 4
evex_27972:
  {evex} vpcmpq k5{k1}, ymm17, qword ptr [rax]{1to4}, 4
evex_27973:
  {evex} vpcmpq k5{k1}, ymm17, qword ptr [r13+r12*4+64]{1to4}, 4
evex_27974:
  {evex} vpcmpq k5{k1}, ymm17, qword ptr [r12*8+4660]{1to4}, 4
evex_27975:
  {evex} vpcmpq k5{k1}, ymm17, qword ptr [rip+256]{1to4}, 4
evex_27976:
  {evex} vpcmpq k5{k1}, zmm17, zmmword ptr [rax], 4
evex_27977:
  {evex} vpcmpq k5{k1}, zmm17, zmmword ptr [r13+r12*4+64], 4
evex_27978:
  {evex} vpcmpq k5{k1}, zmm17, zmmword ptr [r12*8+4660], 4
evex_27979:
  {evex} vpcmpq k5{k1}, zmm17, zmmword ptr [rip+256], 4
evex_27980:
  {evex} vpcmpq k5{k1}, zmm17, qword ptr [rax]{1to8}, 4
evex_27981:
  {evex} vpcmpq k5{k1}, zmm17, qword ptr [r13+r12*4+64]{1to8}, 4
evex_27982:
  {evex} vpcmpq k5{k1}, zmm17, qword ptr [r12*8+4660]{1to8}, 4
evex_27983:
  {evex} vpcmpq k5{k1}, zmm17, qword ptr [rip+256]{1to8}, 4
evex_27984:
  {evex} vpcmpud k5{k1}, xmm17, xmmword ptr [rax], 4
evex_27985:
  {evex} vpcmpud k5{k1}, xmm17, xmmword ptr [r13+r12*4+64], 4
evex_27986:
  {evex} vpcmpud k5{k1}, xmm17, xmmword ptr [r12*8+4660], 4
evex_27987:
  {evex} vpcmpud k5{k1}, xmm17, xmmword ptr [rip+256], 4
evex_27988:
  {evex} vpcmpud k5{k1}, xmm17, dword ptr [rax]{1to4}, 4
evex_27989:
  {evex} vpcmpud k5{k1}, xmm17, dword ptr [r13+r12*4+64]{1to4}, 4
evex_27990:
  {evex} vpcmpud k5{k1}, xmm17, dword ptr [r12*8+4660]{1to4}, 4
evex_27991:
  {evex} vpcmpud k5{k1}, xmm17, dword ptr [rip+256]{1to4}, 4
evex_27992:
  {evex} vpcmpud k5{k1}, ymm17, ymmword ptr [rax], 4
evex_27993:
  {evex} vpcmpud k5{k1}, ymm17, ymmword ptr [r13+r12*4+64], 4
evex_27994:
  {evex} vpcmpud k5{k1}, ymm17, ymmword ptr [r12*8+4660], 4
evex_27995:
  {evex} vpcmpud k5{k1}, ymm17, ymmword ptr [rip+256], 4
evex_27996:
  {evex} vpcmpud k5{k1}, ymm17, dword ptr [rax]{1to8}, 4
evex_27997:
  {evex} vpcmpud k5{k1}, ymm17, dword ptr [r13+r12*4+64]{1to8}, 4
evex_27998:
  {evex} vpcmpud k5{k1}, ymm17, dword ptr [r12*8+4660]{1to8}, 4
evex_27999:
  {evex} vpcmpud k5{k1}, ymm17, dword ptr [rip+256]{1to8}, 4
evex_28000:
  {evex} vpcmpud k5{k1}, zmm17, zmmword ptr [rax], 4
evex_28001:
  {evex} vpcmpud k5{k1}, zmm17, zmmword ptr [r13+r12*4+64], 4
evex_28002:
  {evex} vpcmpud k5{k1}, zmm17, zmmword ptr [r12*8+4660], 4
evex_28003:
  {evex} vpcmpud k5{k1}, zmm17, zmmword ptr [rip+256], 4
evex_28004:
  {evex} vpcmpud k5{k1}, zmm17, dword ptr [rax]{1to16}, 4
evex_28005:
  {evex} vpcmpud k5{k1}, zmm17, dword ptr [r13+r12*4+64]{1to16}, 4
evex_28006:
  {evex} vpcmpud k5{k1}, zmm17, dword ptr [r12*8+4660]{1to16}, 4
evex_28007:
  {evex} vpcmpud k5{k1}, zmm17, dword ptr [rip+256]{1to16}, 4
evex_28008:
  {evex} vpcmpuq k5{k1}, xmm17, xmmword ptr [rax], 4
evex_28009:
  {evex} vpcmpuq k5{k1}, xmm17, xmmword ptr [r13+r12*4+64], 4
evex_28010:
  {evex} vpcmpuq k5{k1}, xmm17, xmmword ptr [r12*8+4660], 4
evex_28011:
  {evex} vpcmpuq k5{k1}, xmm17, xmmword ptr [rip+256], 4
evex_28012:
  {evex} vpcmpuq k5{k1}, xmm17, qword ptr [rax]{1to2}, 4
evex_28013:
  {evex} vpcmpuq k5{k1}, xmm17, qword ptr [r13+r12*4+64]{1to2}, 4
evex_28014:
  {evex} vpcmpuq k5{k1}, xmm17, qword ptr [r12*8+4660]{1to2}, 4
evex_28015:
  {evex} vpcmpuq k5{k1}, xmm17, qword ptr [rip+256]{1to2}, 4
evex_28016:
  {evex} vpcmpuq k5{k1}, ymm17, ymmword ptr [rax], 4
evex_28017:
  {evex} vpcmpuq k5{k1}, ymm17, ymmword ptr [r13+r12*4+64], 4
evex_28018:
  {evex} vpcmpuq k5{k1}, ymm17, ymmword ptr [r12*8+4660], 4
evex_28019:
  {evex} vpcmpuq k5{k1}, ymm17, ymmword ptr [rip+256], 4
evex_28020:
  {evex} vpcmpuq k5{k1}, ymm17, qword ptr [rax]{1to4}, 4
evex_28021:
  {evex} vpcmpuq k5{k1}, ymm17, qword ptr [r13+r12*4+64]{1to4}, 4
evex_28022:
  {evex} vpcmpuq k5{k1}, ymm17, qword ptr [r12*8+4660]{1to4}, 4
evex_28023:
  {evex} vpcmpuq k5{k1}, ymm17, qword ptr [rip+256]{1to4}, 4
evex_28024:
  {evex} vpcmpuq k5{k1}, zmm17, zmmword ptr [rax], 4
evex_28025:
  {evex} vpcmpuq k5{k1}, zmm17, zmmword ptr [r13+r12*4+64], 4
evex_28026:
  {evex} vpcmpuq k5{k1}, zmm17, zmmword ptr [r12*8+4660], 4
evex_28027:
  {evex} vpcmpuq k5{k1}, zmm17, zmmword ptr [rip+256], 4
evex_28028:
  {evex} vpcmpuq k5{k1}, zmm17, qword ptr [rax]{1to8}, 4
evex_28029:
  {evex} vpcmpuq k5{k1}, zmm17, qword ptr [r13+r12*4+64]{1to8}, 4
evex_28030:
  {evex} vpcmpuq k5{k1}, zmm17, qword ptr [r12*8+4660]{1to8}, 4
evex_28031:
  {evex} vpcmpuq k5{k1}, zmm17, qword ptr [rip+256]{1to8}, 4
evex_28032:
  {evex} vpcmpeqd k5{k1}, xmm17, xmmword ptr [rax]
evex_28033:
  {evex} vpcmpeqd k5{k1}, xmm17, xmmword ptr [r13+r12*4+64]
evex_28034:
  {evex} vpcmpeqd k5{k1}, xmm17, xmmword ptr [r12*8+4660]
evex_28035:
  {evex} vpcmpeqd k5{k1}, xmm17, xmmword ptr [rip+256]
evex_28036:
  {evex} vpcmpeqd k5{k1}, xmm17, dword ptr [rax]{1to4}
evex_28037:
  {evex} vpcmpeqd k5{k1}, xmm17, dword ptr [r13+r12*4+64]{1to4}
evex_28038:
  {evex} vpcmpeqd k5{k1}, xmm17, dword ptr [r12*8+4660]{1to4}
evex_28039:
  {evex} vpcmpeqd k5{k1}, xmm17, dword ptr [rip+256]{1to4}
evex_28040:
  {evex} vpcmpeqd k5{k1}, ymm17, ymmword ptr [rax]
evex_28041:
  {evex} vpcmpeqd k5{k1}, ymm17, ymmword ptr [r13+r12*4+64]
evex_28042:
  {evex} vpcmpeqd k5{k1}, ymm17, ymmword ptr [r12*8+4660]
evex_28043:
  {evex} vpcmpeqd k5{k1}, ymm17, ymmword ptr [rip+256]
evex_28044:
  {evex} vpcmpeqd k5{k1}, ymm17, dword ptr [rax]{1to8}
evex_28045:
  {evex} vpcmpeqd k5{k1}, ymm17, dword ptr [r13+r12*4+64]{1to8}
evex_28046:
  {evex} vpcmpeqd k5{k1}, ymm17, dword ptr [r12*8+4660]{1to8}
evex_28047:
  {evex} vpcmpeqd k5{k1}, ymm17, dword ptr [rip+256]{1to8}
evex_28048:
  {evex} vpcmpeqd k5{k1}, zmm17, zmmword ptr [rax]
evex_28049:
  {evex} vpcmpeqd k5{k1}, zmm17, zmmword ptr [r13+r12*4+64]
evex_28050:
  {evex} vpcmpeqd k5{k1}, zmm17, zmmword ptr [r12*8+4660]
evex_28051:
  {evex} vpcmpeqd k5{k1}, zmm17, zmmword ptr [rip+256]
evex_28052:
  {evex} vpcmpeqd k5{k1}, zmm17, dword ptr [rax]{1to16}
evex_28053:
  {evex} vpcmpeqd k5{k1}, zmm17, dword ptr [r13+r12*4+64]{1to16}
evex_28054:
  {evex} vpcmpeqd k5{k1}, zmm17, dword ptr [r12*8+4660]{1to16}
evex_28055:
  {evex} vpcmpeqd k5{k1}, zmm17, dword ptr [rip+256]{1to16}
evex_28056:
  {evex} vpcmpeqq k5{k1}, xmm17, xmmword ptr [rax]
evex_28057:
  {evex} vpcmpeqq k5{k1}, xmm17, xmmword ptr [r13+r12*4+64]
evex_28058:
  {evex} vpcmpeqq k5{k1}, xmm17, xmmword ptr [r12*8+4660]
evex_28059:
  {evex} vpcmpeqq k5{k1}, xmm17, xmmword ptr [rip+256]
evex_28060:
  {evex} vpcmpeqq k5{k1}, xmm17, qword ptr [rax]{1to2}
evex_28061:
  {evex} vpcmpeqq k5{k1}, xmm17, qword ptr [r13+r12*4+64]{1to2}
evex_28062:
  {evex} vpcmpeqq k5{k1}, xmm17, qword ptr [r12*8+4660]{1to2}
evex_28063:
  {evex} vpcmpeqq k5{k1}, xmm17, qword ptr [rip+256]{1to2}
evex_28064:
  {evex} vpcmpeqq k5{k1}, ymm17, ymmword ptr [rax]
evex_28065:
  {evex} vpcmpeqq k5{k1}, ymm17, ymmword ptr [r13+r12*4+64]
evex_28066:
  {evex} vpcmpeqq k5{k1}, ymm17, ymmword ptr [r12*8+4660]
evex_28067:
  {evex} vpcmpeqq k5{k1}, ymm17, ymmword ptr [rip+256]
evex_28068:
  {evex} vpcmpeqq k5{k1}, ymm17, qword ptr [rax]{1to4}
evex_28069:
  {evex} vpcmpeqq k5{k1}, ymm17, qword ptr [r13+r12*4+64]{1to4}
evex_28070:
  {evex} vpcmpeqq k5{k1}, ymm17, qword ptr [r12*8+4660]{1to4}
evex_28071:
  {evex} vpcmpeqq k5{k1}, ymm17, qword ptr [rip+256]{1to4}
evex_28072:
  {evex} vpcmpeqq k5{k1}, zmm17, zmmword ptr [rax]
evex_28073:
  {evex} vpcmpeqq k5{k1}, zmm17, zmmword ptr [r13+r12*4+64]
evex_28074:
  {evex} vpcmpeqq k5{k1}, zmm17, zmmword ptr [r12*8+4660]
evex_28075:
  {evex} vpcmpeqq k5{k1}, zmm17, zmmword ptr [rip+256]
evex_28076:
  {evex} vpcmpeqq k5{k1}, zmm17, qword ptr [rax]{1to8}
evex_28077:
  {evex} vpcmpeqq k5{k1}, zmm17, qword ptr [r13+r12*4+64]{1to8}
evex_28078:
  {evex} vpcmpeqq k5{k1}, zmm17, qword ptr [r12*8+4660]{1to8}
evex_28079:
  {evex} vpcmpeqq k5{k1}, zmm17, qword ptr [rip+256]{1to8}
evex_28080:
  {evex} vpcmpgtd k5{k1}, xmm17, xmmword ptr [rax]
evex_28081:
  {evex} vpcmpgtd k5{k1}, xmm17, xmmword ptr [r13+r12*4+64]
evex_28082:
  {evex} vpcmpgtd k5{k1}, xmm17, xmmword ptr [r12*8+4660]
evex_28083:
  {evex} vpcmpgtd k5{k1}, xmm17, xmmword ptr [rip+256]
evex_28084:
  {evex} vpcmpgtd k5{k1}, xmm17, dword ptr [rax]{1to4}
evex_28085:
  {evex} vpcmpgtd k5{k1}, xmm17, dword ptr [r13+r12*4+64]{1to4}
evex_28086:
  {evex} vpcmpgtd k5{k1}, xmm17, dword ptr [r12*8+4660]{1to4}
evex_28087:
  {evex} vpcmpgtd k5{k1}, xmm17, dword ptr [rip+256]{1to4}
evex_28088:
  {evex} vpcmpgtd k5{k1}, ymm17, ymmword ptr [rax]
evex_28089:
  {evex} vpcmpgtd k5{k1}, ymm17, ymmword ptr [r13+r12*4+64]
evex_28090:
  {evex} vpcmpgtd k5{k1}, ymm17, ymmword ptr [r12*8+4660]
evex_28091:
  {evex} vpcmpgtd k5{k1}, ymm17, ymmword ptr [rip+256]
evex_28092:
  {evex} vpcmpgtd k5{k1}, ymm17, dword ptr [rax]{1to8}
evex_28093:
  {evex} vpcmpgtd k5{k1}, ymm17, dword ptr [r13+r12*4+64]{1to8}
evex_28094:
  {evex} vpcmpgtd k5{k1}, ymm17, dword ptr [r12*8+4660]{1to8}
evex_28095:
  {evex} vpcmpgtd k5{k1}, ymm17, dword ptr [rip+256]{1to8}
evex_28096:
  {evex} vpcmpgtd k5{k1}, zmm17, zmmword ptr [rax]
evex_28097:
  {evex} vpcmpgtd k5{k1}, zmm17, zmmword ptr [r13+r12*4+64]
evex_28098:
  {evex} vpcmpgtd k5{k1}, zmm17, zmmword ptr [r12*8+4660]
evex_28099:
  {evex} vpcmpgtd k5{k1}, zmm17, zmmword ptr [rip+256]
evex_28100:
  {evex} vpcmpgtd k5{k1}, zmm17, dword ptr [rax]{1to16}
evex_28101:
  {evex} vpcmpgtd k5{k1}, zmm17, dword ptr [r13+r12*4+64]{1to16}
evex_28102:
  {evex} vpcmpgtd k5{k1}, zmm17, dword ptr [r12*8+4660]{1to16}
evex_28103:
  {evex} vpcmpgtd k5{k1}, zmm17, dword ptr [rip+256]{1to16}
evex_28104:
  {evex} vpcmpgtq k5{k1}, xmm17, xmmword ptr [rax]
evex_28105:
  {evex} vpcmpgtq k5{k1}, xmm17, xmmword ptr [r13+r12*4+64]
evex_28106:
  {evex} vpcmpgtq k5{k1}, xmm17, xmmword ptr [r12*8+4660]
evex_28107:
  {evex} vpcmpgtq k5{k1}, xmm17, xmmword ptr [rip+256]
evex_28108:
  {evex} vpcmpgtq k5{k1}, xmm17, qword ptr [rax]{1to2}
evex_28109:
  {evex} vpcmpgtq k5{k1}, xmm17, qword ptr [r13+r12*4+64]{1to2}
evex_28110:
  {evex} vpcmpgtq k5{k1}, xmm17, qword ptr [r12*8+4660]{1to2}
evex_28111:
  {evex} vpcmpgtq k5{k1}, xmm17, qword ptr [rip+256]{1to2}
evex_28112:
  {evex} vpcmpgtq k5{k1}, ymm17, ymmword ptr [rax]
evex_28113:
  {evex} vpcmpgtq k5{k1}, ymm17, ymmword ptr [r13+r12*4+64]
evex_28114:
  {evex} vpcmpgtq k5{k1}, ymm17, ymmword ptr [r12*8+4660]
evex_28115:
  {evex} vpcmpgtq k5{k1}, ymm17, ymmword ptr [rip+256]
evex_28116:
  {evex} vpcmpgtq k5{k1}, ymm17, qword ptr [rax]{1to4}
evex_28117:
  {evex} vpcmpgtq k5{k1}, ymm17, qword ptr [r13+r12*4+64]{1to4}
evex_28118:
  {evex} vpcmpgtq k5{k1}, ymm17, qword ptr [r12*8+4660]{1to4}
evex_28119:
  {evex} vpcmpgtq k5{k1}, ymm17, qword ptr [rip+256]{1to4}
evex_28120:
  {evex} vpcmpgtq k5{k1}, zmm17, zmmword ptr [rax]
evex_28121:
  {evex} vpcmpgtq k5{k1}, zmm17, zmmword ptr [r13+r12*4+64]
evex_28122:
  {evex} vpcmpgtq k5{k1}, zmm17, zmmword ptr [r12*8+4660]
evex_28123:
  {evex} vpcmpgtq k5{k1}, zmm17, zmmword ptr [rip+256]
evex_28124:
  {evex} vpcmpgtq k5{k1}, zmm17, qword ptr [rax]{1to8}
evex_28125:
  {evex} vpcmpgtq k5{k1}, zmm17, qword ptr [r13+r12*4+64]{1to8}
evex_28126:
  {evex} vpcmpgtq k5{k1}, zmm17, qword ptr [r12*8+4660]{1to8}
evex_28127:
  {evex} vpcmpgtq k5{k1}, zmm17, qword ptr [rip+256]{1to8}
evex_28128:
  {evex} vptestmd k5{k1}, xmm17, xmmword ptr [rax]
evex_28129:
  {evex} vptestmd k5{k1}, xmm17, xmmword ptr [r13+r12*4+64]
evex_28130:
  {evex} vptestmd k5{k1}, xmm17, xmmword ptr [r12*8+4660]
evex_28131:
  {evex} vptestmd k5{k1}, xmm17, xmmword ptr [rip+256]
evex_28132:
  {evex} vptestmd k5{k1}, xmm17, dword ptr [rax]{1to4}
evex_28133:
  {evex} vptestmd k5{k1}, xmm17, dword ptr [r13+r12*4+64]{1to4}
evex_28134:
  {evex} vptestmd k5{k1}, xmm17, dword ptr [r12*8+4660]{1to4}
evex_28135:
  {evex} vptestmd k5{k1}, xmm17, dword ptr [rip+256]{1to4}
evex_28136:
  {evex} vptestmd k5{k1}, ymm17, ymmword ptr [rax]
evex_28137:
  {evex} vptestmd k5{k1}, ymm17, ymmword ptr [r13+r12*4+64]
evex_28138:
  {evex} vptestmd k5{k1}, ymm17, ymmword ptr [r12*8+4660]
evex_28139:
  {evex} vptestmd k5{k1}, ymm17, ymmword ptr [rip+256]
evex_28140:
  {evex} vptestmd k5{k1}, ymm17, dword ptr [rax]{1to8}
evex_28141:
  {evex} vptestmd k5{k1}, ymm17, dword ptr [r13+r12*4+64]{1to8}
evex_28142:
  {evex} vptestmd k5{k1}, ymm17, dword ptr [r12*8+4660]{1to8}
evex_28143:
  {evex} vptestmd k5{k1}, ymm17, dword ptr [rip+256]{1to8}
evex_28144:
  {evex} vptestmd k5{k1}, zmm17, zmmword ptr [rax]
evex_28145:
  {evex} vptestmd k5{k1}, zmm17, zmmword ptr [r13+r12*4+64]
evex_28146:
  {evex} vptestmd k5{k1}, zmm17, zmmword ptr [r12*8+4660]
evex_28147:
  {evex} vptestmd k5{k1}, zmm17, zmmword ptr [rip+256]
evex_28148:
  {evex} vptestmd k5{k1}, zmm17, dword ptr [rax]{1to16}
evex_28149:
  {evex} vptestmd k5{k1}, zmm17, dword ptr [r13+r12*4+64]{1to16}
evex_28150:
  {evex} vptestmd k5{k1}, zmm17, dword ptr [r12*8+4660]{1to16}
evex_28151:
  {evex} vptestmd k5{k1}, zmm17, dword ptr [rip+256]{1to16}
evex_28152:
  {evex} vptestmq k5{k1}, xmm17, xmmword ptr [rax]
evex_28153:
  {evex} vptestmq k5{k1}, xmm17, xmmword ptr [r13+r12*4+64]
evex_28154:
  {evex} vptestmq k5{k1}, xmm17, xmmword ptr [r12*8+4660]
evex_28155:
  {evex} vptestmq k5{k1}, xmm17, xmmword ptr [rip+256]
evex_28156:
  {evex} vptestmq k5{k1}, xmm17, qword ptr [rax]{1to2}
evex_28157:
  {evex} vptestmq k5{k1}, xmm17, qword ptr [r13+r12*4+64]{1to2}
evex_28158:
  {evex} vptestmq k5{k1}, xmm17, qword ptr [r12*8+4660]{1to2}
evex_28159:
  {evex} vptestmq k5{k1}, xmm17, qword ptr [rip+256]{1to2}
evex_28160:
  {evex} vptestmq k5{k1}, ymm17, ymmword ptr [rax]
evex_28161:
  {evex} vptestmq k5{k1}, ymm17, ymmword ptr [r13+r12*4+64]
evex_28162:
  {evex} vptestmq k5{k1}, ymm17, ymmword ptr [r12*8+4660]
evex_28163:
  {evex} vptestmq k5{k1}, ymm17, ymmword ptr [rip+256]
evex_28164:
  {evex} vptestmq k5{k1}, ymm17, qword ptr [rax]{1to4}
evex_28165:
  {evex} vptestmq k5{k1}, ymm17, qword ptr [r13+r12*4+64]{1to4}
evex_28166:
  {evex} vptestmq k5{k1}, ymm17, qword ptr [r12*8+4660]{1to4}
evex_28167:
  {evex} vptestmq k5{k1}, ymm17, qword ptr [rip+256]{1to4}
evex_28168:
  {evex} vptestmq k5{k1}, zmm17, zmmword ptr [rax]
evex_28169:
  {evex} vptestmq k5{k1}, zmm17, zmmword ptr [r13+r12*4+64]
evex_28170:
  {evex} vptestmq k5{k1}, zmm17, zmmword ptr [r12*8+4660]
evex_28171:
  {evex} vptestmq k5{k1}, zmm17, zmmword ptr [rip+256]
evex_28172:
  {evex} vptestmq k5{k1}, zmm17, qword ptr [rax]{1to8}
evex_28173:
  {evex} vptestmq k5{k1}, zmm17, qword ptr [r13+r12*4+64]{1to8}
evex_28174:
  {evex} vptestmq k5{k1}, zmm17, qword ptr [r12*8+4660]{1to8}
evex_28175:
  {evex} vptestmq k5{k1}, zmm17, qword ptr [rip+256]{1to8}
evex_28176:
  {evex} vptestnmd k5{k1}, xmm17, xmmword ptr [rax]
evex_28177:
  {evex} vptestnmd k5{k1}, xmm17, xmmword ptr [r13+r12*4+64]
evex_28178:
  {evex} vptestnmd k5{k1}, xmm17, xmmword ptr [r12*8+4660]
evex_28179:
  {evex} vptestnmd k5{k1}, xmm17, xmmword ptr [rip+256]
evex_28180:
  {evex} vptestnmd k5{k1}, xmm17, dword ptr [rax]{1to4}
evex_28181:
  {evex} vptestnmd k5{k1}, xmm17, dword ptr [r13+r12*4+64]{1to4}
evex_28182:
  {evex} vptestnmd k5{k1}, xmm17, dword ptr [r12*8+4660]{1to4}
evex_28183:
  {evex} vptestnmd k5{k1}, xmm17, dword ptr [rip+256]{1to4}
evex_28184:
  {evex} vptestnmd k5{k1}, ymm17, ymmword ptr [rax]
evex_28185:
  {evex} vptestnmd k5{k1}, ymm17, ymmword ptr [r13+r12*4+64]
evex_28186:
  {evex} vptestnmd k5{k1}, ymm17, ymmword ptr [r12*8+4660]
evex_28187:
  {evex} vptestnmd k5{k1}, ymm17, ymmword ptr [rip+256]
evex_28188:
  {evex} vptestnmd k5{k1}, ymm17, dword ptr [rax]{1to8}
evex_28189:
  {evex} vptestnmd k5{k1}, ymm17, dword ptr [r13+r12*4+64]{1to8}
evex_28190:
  {evex} vptestnmd k5{k1}, ymm17, dword ptr [r12*8+4660]{1to8}
evex_28191:
  {evex} vptestnmd k5{k1}, ymm17, dword ptr [rip+256]{1to8}
evex_28192:
  {evex} vptestnmd k5{k1}, zmm17, zmmword ptr [rax]
evex_28193:
  {evex} vptestnmd k5{k1}, zmm17, zmmword ptr [r13+r12*4+64]
evex_28194:
  {evex} vptestnmd k5{k1}, zmm17, zmmword ptr [r12*8+4660]
evex_28195:
  {evex} vptestnmd k5{k1}, zmm17, zmmword ptr [rip+256]
evex_28196:
  {evex} vptestnmd k5{k1}, zmm17, dword ptr [rax]{1to16}
evex_28197:
  {evex} vptestnmd k5{k1}, zmm17, dword ptr [r13+r12*4+64]{1to16}
evex_28198:
  {evex} vptestnmd k5{k1}, zmm17, dword ptr [r12*8+4660]{1to16}
evex_28199:
  {evex} vptestnmd k5{k1}, zmm17, dword ptr [rip+256]{1to16}
evex_28200:
  {evex} vptestnmq k5{k1}, xmm17, xmmword ptr [rax]
evex_28201:
  {evex} vptestnmq k5{k1}, xmm17, xmmword ptr [r13+r12*4+64]
evex_28202:
  {evex} vptestnmq k5{k1}, xmm17, xmmword ptr [r12*8+4660]
evex_28203:
  {evex} vptestnmq k5{k1}, xmm17, xmmword ptr [rip+256]
evex_28204:
  {evex} vptestnmq k5{k1}, xmm17, qword ptr [rax]{1to2}
evex_28205:
  {evex} vptestnmq k5{k1}, xmm17, qword ptr [r13+r12*4+64]{1to2}
evex_28206:
  {evex} vptestnmq k5{k1}, xmm17, qword ptr [r12*8+4660]{1to2}
evex_28207:
  {evex} vptestnmq k5{k1}, xmm17, qword ptr [rip+256]{1to2}
evex_28208:
  {evex} vptestnmq k5{k1}, ymm17, ymmword ptr [rax]
evex_28209:
  {evex} vptestnmq k5{k1}, ymm17, ymmword ptr [r13+r12*4+64]
evex_28210:
  {evex} vptestnmq k5{k1}, ymm17, ymmword ptr [r12*8+4660]
evex_28211:
  {evex} vptestnmq k5{k1}, ymm17, ymmword ptr [rip+256]
evex_28212:
  {evex} vptestnmq k5{k1}, ymm17, qword ptr [rax]{1to4}
evex_28213:
  {evex} vptestnmq k5{k1}, ymm17, qword ptr [r13+r12*4+64]{1to4}
evex_28214:
  {evex} vptestnmq k5{k1}, ymm17, qword ptr [r12*8+4660]{1to4}
evex_28215:
  {evex} vptestnmq k5{k1}, ymm17, qword ptr [rip+256]{1to4}
evex_28216:
  {evex} vptestnmq k5{k1}, zmm17, zmmword ptr [rax]
evex_28217:
  {evex} vptestnmq k5{k1}, zmm17, zmmword ptr [r13+r12*4+64]
evex_28218:
  {evex} vptestnmq k5{k1}, zmm17, zmmword ptr [r12*8+4660]
evex_28219:
  {evex} vptestnmq k5{k1}, zmm17, zmmword ptr [rip+256]
evex_28220:
  {evex} vptestnmq k5{k1}, zmm17, qword ptr [rax]{1to8}
evex_28221:
  {evex} vptestnmq k5{k1}, zmm17, qword ptr [r13+r12*4+64]{1to8}
evex_28222:
  {evex} vptestnmq k5{k1}, zmm17, qword ptr [r12*8+4660]{1to8}
evex_28223:
  {evex} vptestnmq k5{k1}, zmm17, qword ptr [rip+256]{1to8}
evex_28224:
  {evex} vcmpps k5{k1}, xmm17, xmm31, 0
evex_28225:
  {evex} vcmpps k5{k1}, xmm17, xmm31, 1
evex_28226:
  {evex} vcmpps k5{k1}, xmm17, xmm31, 7
evex_28227:
  {evex} vcmpps k5{k1}, xmm17, xmm31, 8
evex_28228:
  {evex} vcmpps k5{k1}, xmm17, xmm31, 15
evex_28229:
  {evex} vcmpps k5{k1}, xmm17, xmm31, 31
evex_28230:
  {evex} vcmpps k5{k1}, xmm17, xmm31, 32
evex_28231:
  {evex} vcmpps k5{k1}, xmm17, xmm31, 127
evex_28232:
  {evex} vcmpps k5{k1}, xmm17, xmm31, 128
evex_28233:
  {evex} vcmpps k5{k1}, xmm17, xmm31, 255
evex_28234:
  {evex} vcmpps k5{k1}, ymm17, ymm31, 0
evex_28235:
  {evex} vcmpps k5{k1}, ymm17, ymm31, 1
evex_28236:
  {evex} vcmpps k5{k1}, ymm17, ymm31, 7
evex_28237:
  {evex} vcmpps k5{k1}, ymm17, ymm31, 8
evex_28238:
  {evex} vcmpps k5{k1}, ymm17, ymm31, 15
evex_28239:
  {evex} vcmpps k5{k1}, ymm17, ymm31, 31
evex_28240:
  {evex} vcmpps k5{k1}, ymm17, ymm31, 32
evex_28241:
  {evex} vcmpps k5{k1}, ymm17, ymm31, 127
evex_28242:
  {evex} vcmpps k5{k1}, ymm17, ymm31, 128
evex_28243:
  {evex} vcmpps k5{k1}, ymm17, ymm31, 255
evex_28244:
  {evex} vcmpps k5{k1}, zmm17, zmm31, 0
evex_28245:
  {evex} vcmpps k5{k1}, zmm17, zmm31, 1
evex_28246:
  {evex} vcmpps k5{k1}, zmm17, zmm31, 7
evex_28247:
  {evex} vcmpps k5{k1}, zmm17, zmm31, 8
evex_28248:
  {evex} vcmpps k5{k1}, zmm17, zmm31, 15
evex_28249:
  {evex} vcmpps k5{k1}, zmm17, zmm31, 31
evex_28250:
  {evex} vcmpps k5{k1}, zmm17, zmm31, 32
evex_28251:
  {evex} vcmpps k5{k1}, zmm17, zmm31, 127
evex_28252:
  {evex} vcmpps k5{k1}, zmm17, zmm31, 128
evex_28253:
  {evex} vcmpps k5{k1}, zmm17, zmm31, 255
evex_28254:
  {evex} vcmppd k5{k1}, xmm17, xmm31, 0
evex_28255:
  {evex} vcmppd k5{k1}, xmm17, xmm31, 1
evex_28256:
  {evex} vcmppd k5{k1}, xmm17, xmm31, 7
evex_28257:
  {evex} vcmppd k5{k1}, xmm17, xmm31, 8
evex_28258:
  {evex} vcmppd k5{k1}, xmm17, xmm31, 15
evex_28259:
  {evex} vcmppd k5{k1}, xmm17, xmm31, 31
evex_28260:
  {evex} vcmppd k5{k1}, xmm17, xmm31, 32
evex_28261:
  {evex} vcmppd k5{k1}, xmm17, xmm31, 127
evex_28262:
  {evex} vcmppd k5{k1}, xmm17, xmm31, 128
evex_28263:
  {evex} vcmppd k5{k1}, xmm17, xmm31, 255
evex_28264:
  {evex} vcmppd k5{k1}, ymm17, ymm31, 0
evex_28265:
  {evex} vcmppd k5{k1}, ymm17, ymm31, 1
evex_28266:
  {evex} vcmppd k5{k1}, ymm17, ymm31, 7
evex_28267:
  {evex} vcmppd k5{k1}, ymm17, ymm31, 8
evex_28268:
  {evex} vcmppd k5{k1}, ymm17, ymm31, 15
evex_28269:
  {evex} vcmppd k5{k1}, ymm17, ymm31, 31
evex_28270:
  {evex} vcmppd k5{k1}, ymm17, ymm31, 32
evex_28271:
  {evex} vcmppd k5{k1}, ymm17, ymm31, 127
evex_28272:
  {evex} vcmppd k5{k1}, ymm17, ymm31, 128
evex_28273:
  {evex} vcmppd k5{k1}, ymm17, ymm31, 255
evex_28274:
  {evex} vcmppd k5{k1}, zmm17, zmm31, 0
evex_28275:
  {evex} vcmppd k5{k1}, zmm17, zmm31, 1
evex_28276:
  {evex} vcmppd k5{k1}, zmm17, zmm31, 7
evex_28277:
  {evex} vcmppd k5{k1}, zmm17, zmm31, 8
evex_28278:
  {evex} vcmppd k5{k1}, zmm17, zmm31, 15
evex_28279:
  {evex} vcmppd k5{k1}, zmm17, zmm31, 31
evex_28280:
  {evex} vcmppd k5{k1}, zmm17, zmm31, 32
evex_28281:
  {evex} vcmppd k5{k1}, zmm17, zmm31, 127
evex_28282:
  {evex} vcmppd k5{k1}, zmm17, zmm31, 128
evex_28283:
  {evex} vcmppd k5{k1}, zmm17, zmm31, 255
evex_28284:
  {evex} vpcmpd k5{k1}, xmm17, xmm31, 0
evex_28285:
  {evex} vpcmpd k5{k1}, xmm17, xmm31, 1
evex_28286:
  {evex} vpcmpd k5{k1}, xmm17, xmm31, 7
evex_28287:
  {evex} vpcmpd k5{k1}, xmm17, xmm31, 8
evex_28288:
  {evex} vpcmpd k5{k1}, xmm17, xmm31, 15
evex_28289:
  {evex} vpcmpd k5{k1}, xmm17, xmm31, 31
evex_28290:
  {evex} vpcmpd k5{k1}, xmm17, xmm31, 32
evex_28291:
  {evex} vpcmpd k5{k1}, xmm17, xmm31, 127
evex_28292:
  {evex} vpcmpd k5{k1}, xmm17, xmm31, 128
evex_28293:
  {evex} vpcmpd k5{k1}, xmm17, xmm31, 255
evex_28294:
  {evex} vpcmpd k5{k1}, ymm17, ymm31, 0
evex_28295:
  {evex} vpcmpd k5{k1}, ymm17, ymm31, 1
evex_28296:
  {evex} vpcmpd k5{k1}, ymm17, ymm31, 7
evex_28297:
  {evex} vpcmpd k5{k1}, ymm17, ymm31, 8
evex_28298:
  {evex} vpcmpd k5{k1}, ymm17, ymm31, 15
evex_28299:
  {evex} vpcmpd k5{k1}, ymm17, ymm31, 31
evex_28300:
  {evex} vpcmpd k5{k1}, ymm17, ymm31, 32
evex_28301:
  {evex} vpcmpd k5{k1}, ymm17, ymm31, 127
evex_28302:
  {evex} vpcmpd k5{k1}, ymm17, ymm31, 128
evex_28303:
  {evex} vpcmpd k5{k1}, ymm17, ymm31, 255
evex_28304:
  {evex} vpcmpd k5{k1}, zmm17, zmm31, 0
evex_28305:
  {evex} vpcmpd k5{k1}, zmm17, zmm31, 1
evex_28306:
  {evex} vpcmpd k5{k1}, zmm17, zmm31, 7
evex_28307:
  {evex} vpcmpd k5{k1}, zmm17, zmm31, 8
evex_28308:
  {evex} vpcmpd k5{k1}, zmm17, zmm31, 15
evex_28309:
  {evex} vpcmpd k5{k1}, zmm17, zmm31, 31
evex_28310:
  {evex} vpcmpd k5{k1}, zmm17, zmm31, 32
evex_28311:
  {evex} vpcmpd k5{k1}, zmm17, zmm31, 127
evex_28312:
  {evex} vpcmpd k5{k1}, zmm17, zmm31, 128
evex_28313:
  {evex} vpcmpd k5{k1}, zmm17, zmm31, 255
evex_28314:
  {evex} vpcmpq k5{k1}, xmm17, xmm31, 0
evex_28315:
  {evex} vpcmpq k5{k1}, xmm17, xmm31, 1
evex_28316:
  {evex} vpcmpq k5{k1}, xmm17, xmm31, 7
evex_28317:
  {evex} vpcmpq k5{k1}, xmm17, xmm31, 8
evex_28318:
  {evex} vpcmpq k5{k1}, xmm17, xmm31, 15
evex_28319:
  {evex} vpcmpq k5{k1}, xmm17, xmm31, 31
evex_28320:
  {evex} vpcmpq k5{k1}, xmm17, xmm31, 32
evex_28321:
  {evex} vpcmpq k5{k1}, xmm17, xmm31, 127
evex_28322:
  {evex} vpcmpq k5{k1}, xmm17, xmm31, 128
evex_28323:
  {evex} vpcmpq k5{k1}, xmm17, xmm31, 255
evex_28324:
  {evex} vpcmpq k5{k1}, ymm17, ymm31, 0
evex_28325:
  {evex} vpcmpq k5{k1}, ymm17, ymm31, 1
evex_28326:
  {evex} vpcmpq k5{k1}, ymm17, ymm31, 7
evex_28327:
  {evex} vpcmpq k5{k1}, ymm17, ymm31, 8
evex_28328:
  {evex} vpcmpq k5{k1}, ymm17, ymm31, 15
evex_28329:
  {evex} vpcmpq k5{k1}, ymm17, ymm31, 31
evex_28330:
  {evex} vpcmpq k5{k1}, ymm17, ymm31, 32
evex_28331:
  {evex} vpcmpq k5{k1}, ymm17, ymm31, 127
evex_28332:
  {evex} vpcmpq k5{k1}, ymm17, ymm31, 128
evex_28333:
  {evex} vpcmpq k5{k1}, ymm17, ymm31, 255
evex_28334:
  {evex} vpcmpq k5{k1}, zmm17, zmm31, 0
evex_28335:
  {evex} vpcmpq k5{k1}, zmm17, zmm31, 1
evex_28336:
  {evex} vpcmpq k5{k1}, zmm17, zmm31, 7
evex_28337:
  {evex} vpcmpq k5{k1}, zmm17, zmm31, 8
evex_28338:
  {evex} vpcmpq k5{k1}, zmm17, zmm31, 15
evex_28339:
  {evex} vpcmpq k5{k1}, zmm17, zmm31, 31
evex_28340:
  {evex} vpcmpq k5{k1}, zmm17, zmm31, 32
evex_28341:
  {evex} vpcmpq k5{k1}, zmm17, zmm31, 127
evex_28342:
  {evex} vpcmpq k5{k1}, zmm17, zmm31, 128
evex_28343:
  {evex} vpcmpq k5{k1}, zmm17, zmm31, 255
evex_28344:
  {evex} vpcmpud k5{k1}, xmm17, xmm31, 0
evex_28345:
  {evex} vpcmpud k5{k1}, xmm17, xmm31, 1
evex_28346:
  {evex} vpcmpud k5{k1}, xmm17, xmm31, 7
evex_28347:
  {evex} vpcmpud k5{k1}, xmm17, xmm31, 8
evex_28348:
  {evex} vpcmpud k5{k1}, xmm17, xmm31, 15
evex_28349:
  {evex} vpcmpud k5{k1}, xmm17, xmm31, 31
evex_28350:
  {evex} vpcmpud k5{k1}, xmm17, xmm31, 32
evex_28351:
  {evex} vpcmpud k5{k1}, xmm17, xmm31, 127
evex_28352:
  {evex} vpcmpud k5{k1}, xmm17, xmm31, 128
evex_28353:
  {evex} vpcmpud k5{k1}, xmm17, xmm31, 255
evex_28354:
  {evex} vpcmpud k5{k1}, ymm17, ymm31, 0
evex_28355:
  {evex} vpcmpud k5{k1}, ymm17, ymm31, 1
evex_28356:
  {evex} vpcmpud k5{k1}, ymm17, ymm31, 7
evex_28357:
  {evex} vpcmpud k5{k1}, ymm17, ymm31, 8
evex_28358:
  {evex} vpcmpud k5{k1}, ymm17, ymm31, 15
evex_28359:
  {evex} vpcmpud k5{k1}, ymm17, ymm31, 31
evex_28360:
  {evex} vpcmpud k5{k1}, ymm17, ymm31, 32
evex_28361:
  {evex} vpcmpud k5{k1}, ymm17, ymm31, 127
evex_28362:
  {evex} vpcmpud k5{k1}, ymm17, ymm31, 128
evex_28363:
  {evex} vpcmpud k5{k1}, ymm17, ymm31, 255
evex_28364:
  {evex} vpcmpud k5{k1}, zmm17, zmm31, 0
evex_28365:
  {evex} vpcmpud k5{k1}, zmm17, zmm31, 1
evex_28366:
  {evex} vpcmpud k5{k1}, zmm17, zmm31, 7
evex_28367:
  {evex} vpcmpud k5{k1}, zmm17, zmm31, 8
evex_28368:
  {evex} vpcmpud k5{k1}, zmm17, zmm31, 15
evex_28369:
  {evex} vpcmpud k5{k1}, zmm17, zmm31, 31
evex_28370:
  {evex} vpcmpud k5{k1}, zmm17, zmm31, 32
evex_28371:
  {evex} vpcmpud k5{k1}, zmm17, zmm31, 127
evex_28372:
  {evex} vpcmpud k5{k1}, zmm17, zmm31, 128
evex_28373:
  {evex} vpcmpud k5{k1}, zmm17, zmm31, 255
evex_28374:
  {evex} vpcmpuq k5{k1}, xmm17, xmm31, 0
evex_28375:
  {evex} vpcmpuq k5{k1}, xmm17, xmm31, 1
evex_28376:
  {evex} vpcmpuq k5{k1}, xmm17, xmm31, 7
evex_28377:
  {evex} vpcmpuq k5{k1}, xmm17, xmm31, 8
evex_28378:
  {evex} vpcmpuq k5{k1}, xmm17, xmm31, 15
evex_28379:
  {evex} vpcmpuq k5{k1}, xmm17, xmm31, 31
evex_28380:
  {evex} vpcmpuq k5{k1}, xmm17, xmm31, 32
evex_28381:
  {evex} vpcmpuq k5{k1}, xmm17, xmm31, 127
evex_28382:
  {evex} vpcmpuq k5{k1}, xmm17, xmm31, 128
evex_28383:
  {evex} vpcmpuq k5{k1}, xmm17, xmm31, 255
evex_28384:
  {evex} vpcmpuq k5{k1}, ymm17, ymm31, 0
evex_28385:
  {evex} vpcmpuq k5{k1}, ymm17, ymm31, 1
evex_28386:
  {evex} vpcmpuq k5{k1}, ymm17, ymm31, 7
evex_28387:
  {evex} vpcmpuq k5{k1}, ymm17, ymm31, 8
evex_28388:
  {evex} vpcmpuq k5{k1}, ymm17, ymm31, 15
evex_28389:
  {evex} vpcmpuq k5{k1}, ymm17, ymm31, 31
evex_28390:
  {evex} vpcmpuq k5{k1}, ymm17, ymm31, 32
evex_28391:
  {evex} vpcmpuq k5{k1}, ymm17, ymm31, 127
evex_28392:
  {evex} vpcmpuq k5{k1}, ymm17, ymm31, 128
evex_28393:
  {evex} vpcmpuq k5{k1}, ymm17, ymm31, 255
evex_28394:
  {evex} vpcmpuq k5{k1}, zmm17, zmm31, 0
evex_28395:
  {evex} vpcmpuq k5{k1}, zmm17, zmm31, 1
evex_28396:
  {evex} vpcmpuq k5{k1}, zmm17, zmm31, 7
evex_28397:
  {evex} vpcmpuq k5{k1}, zmm17, zmm31, 8
evex_28398:
  {evex} vpcmpuq k5{k1}, zmm17, zmm31, 15
evex_28399:
  {evex} vpcmpuq k5{k1}, zmm17, zmm31, 31
evex_28400:
  {evex} vpcmpuq k5{k1}, zmm17, zmm31, 32
evex_28401:
  {evex} vpcmpuq k5{k1}, zmm17, zmm31, 127
evex_28402:
  {evex} vpcmpuq k5{k1}, zmm17, zmm31, 128
evex_28403:
  {evex} vpcmpuq k5{k1}, zmm17, zmm31, 255
evex_28404:
  {evex} vcmpps k5{k1}, xmm17, xmm17, 6
evex_28405:
  {evex} vcmpps k5{k1}, ymm17, ymm17, 6
evex_28406:
  {evex} vcmpps k5{k1}, zmm17, zmm17, 6
evex_28407:
  {evex} vcmppd k5{k1}, xmm17, xmm17, 6
evex_28408:
  {evex} vcmppd k5{k1}, ymm17, ymm17, 6
evex_28409:
  {evex} vcmppd k5{k1}, zmm17, zmm17, 6
evex_28410:
  {evex} vpcmpd k5{k1}, xmm17, xmm17, 6
evex_28411:
  {evex} vpcmpd k5{k1}, ymm17, ymm17, 6
evex_28412:
  {evex} vpcmpd k5{k1}, zmm17, zmm17, 6
evex_28413:
  {evex} vpcmpq k5{k1}, xmm17, xmm17, 6
evex_28414:
  {evex} vpcmpq k5{k1}, ymm17, ymm17, 6
evex_28415:
  {evex} vpcmpq k5{k1}, zmm17, zmm17, 6
evex_28416:
  {evex} vpcmpud k5{k1}, xmm17, xmm17, 6
evex_28417:
  {evex} vpcmpud k5{k1}, ymm17, ymm17, 6
evex_28418:
  {evex} vpcmpud k5{k1}, zmm17, zmm17, 6
evex_28419:
  {evex} vpcmpuq k5{k1}, xmm17, xmm17, 6
evex_28420:
  {evex} vpcmpuq k5{k1}, ymm17, ymm17, 6
evex_28421:
  {evex} vpcmpuq k5{k1}, zmm17, zmm17, 6
evex_28422:
  {evex} vpcmpeqd k5{k1}, xmm17, xmm17
evex_28423:
  {evex} vpcmpeqd k5{k1}, ymm17, ymm17
evex_28424:
  {evex} vpcmpeqd k5{k1}, zmm17, zmm17
evex_28425:
  {evex} vpcmpeqq k5{k1}, xmm17, xmm17
evex_28426:
  {evex} vpcmpeqq k5{k1}, ymm17, ymm17
evex_28427:
  {evex} vpcmpeqq k5{k1}, zmm17, zmm17
evex_28428:
  {evex} vpcmpgtd k5{k1}, xmm17, xmm17
evex_28429:
  {evex} vpcmpgtd k5{k1}, ymm17, ymm17
evex_28430:
  {evex} vpcmpgtd k5{k1}, zmm17, zmm17
evex_28431:
  {evex} vpcmpgtq k5{k1}, xmm17, xmm17
evex_28432:
  {evex} vpcmpgtq k5{k1}, ymm17, ymm17
evex_28433:
  {evex} vpcmpgtq k5{k1}, zmm17, zmm17
evex_28434:
  {evex} vptestmd k5{k1}, xmm17, xmm17
evex_28435:
  {evex} vptestmd k5{k1}, ymm17, ymm17
evex_28436:
  {evex} vptestmd k5{k1}, zmm17, zmm17
evex_28437:
  {evex} vptestmq k5{k1}, xmm17, xmm17
evex_28438:
  {evex} vptestmq k5{k1}, ymm17, ymm17
evex_28439:
  {evex} vptestmq k5{k1}, zmm17, zmm17
evex_28440:
  {evex} vptestnmd k5{k1}, xmm17, xmm17
evex_28441:
  {evex} vptestnmd k5{k1}, ymm17, ymm17
evex_28442:
  {evex} vptestnmd k5{k1}, zmm17, zmm17
evex_28443:
  {evex} vptestnmq k5{k1}, xmm17, xmm17
evex_28444:
  {evex} vptestnmq k5{k1}, ymm17, ymm17
evex_28445:
  {evex} vptestnmq k5{k1}, zmm17, zmm17
evex_28446:
  {evex} vcmpps k0, zmm17, zmm31, {sae}, 7
evex_28447:
  {evex} vcmpps k1, zmm17, zmm31, {sae}, 7
evex_28448:
  {evex} vcmpps k5{k1}, zmm17, zmm31, {sae}, 7
evex_28449:
  {evex} vcmpps k7{k7}, zmm17, zmm31, {sae}, 7
evex_28450:
  {evex} vcmppd k0, zmm17, zmm31, {sae}, 7
evex_28451:
  {evex} vcmppd k1, zmm17, zmm31, {sae}, 7
evex_28452:
  {evex} vcmppd k5{k1}, zmm17, zmm31, {sae}, 7
evex_28453:
  {evex} vcmppd k7{k7}, zmm17, zmm31, {sae}, 7
