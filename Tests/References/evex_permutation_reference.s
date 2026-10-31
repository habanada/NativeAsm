.intel_syntax noprefix
.text
evex_18912:
  {evex} vpermi2d xmm17, xmm18, xmm31
evex_18913:
  {evex} vpermi2d xmm17{k1}, xmm18, xmm31
evex_18914:
  {evex} vpermi2d xmm17{k7}{z}, xmm18, xmm31
evex_18915:
  {evex} vpermi2d xmm17, xmm18, xmmword ptr [r13+r12*4+64]
evex_18916:
  {evex} vpermi2d xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
evex_18917:
  {evex} vpermi2d xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_18918:
  {evex} vpermi2d xmm17, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_18919:
  {evex} vpermi2d xmm17{k1}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_18920:
  {evex} vpermi2d xmm17{k7}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_18921:
  {evex} vpermi2d ymm17, ymm18, ymm31
evex_18922:
  {evex} vpermi2d ymm17{k1}, ymm18, ymm31
evex_18923:
  {evex} vpermi2d ymm17{k7}{z}, ymm18, ymm31
evex_18924:
  {evex} vpermi2d ymm17, ymm18, ymmword ptr [r13+r12*4+64]
evex_18925:
  {evex} vpermi2d ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
evex_18926:
  {evex} vpermi2d ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_18927:
  {evex} vpermi2d ymm17, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_18928:
  {evex} vpermi2d ymm17{k1}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_18929:
  {evex} vpermi2d ymm17{k7}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_18930:
  {evex} vpermi2d zmm17, zmm18, zmm31
evex_18931:
  {evex} vpermi2d zmm17{k1}, zmm18, zmm31
evex_18932:
  {evex} vpermi2d zmm17{k7}{z}, zmm18, zmm31
evex_18933:
  {evex} vpermi2d zmm17, zmm18, zmmword ptr [r13+r12*4+64]
evex_18934:
  {evex} vpermi2d zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
evex_18935:
  {evex} vpermi2d zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_18936:
  {evex} vpermi2d zmm17, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_18937:
  {evex} vpermi2d zmm17{k1}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_18938:
  {evex} vpermi2d zmm17{k7}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_18939:
  {evex} vpermi2q xmm17, xmm18, xmm31
evex_18940:
  {evex} vpermi2q xmm17{k1}, xmm18, xmm31
evex_18941:
  {evex} vpermi2q xmm17{k7}{z}, xmm18, xmm31
evex_18942:
  {evex} vpermi2q xmm17, xmm18, xmmword ptr [r13+r12*4+64]
evex_18943:
  {evex} vpermi2q xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
evex_18944:
  {evex} vpermi2q xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_18945:
  {evex} vpermi2q xmm17, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_18946:
  {evex} vpermi2q xmm17{k1}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_18947:
  {evex} vpermi2q xmm17{k7}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_18948:
  {evex} vpermi2q ymm17, ymm18, ymm31
evex_18949:
  {evex} vpermi2q ymm17{k1}, ymm18, ymm31
evex_18950:
  {evex} vpermi2q ymm17{k7}{z}, ymm18, ymm31
evex_18951:
  {evex} vpermi2q ymm17, ymm18, ymmword ptr [r13+r12*4+64]
evex_18952:
  {evex} vpermi2q ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
evex_18953:
  {evex} vpermi2q ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_18954:
  {evex} vpermi2q ymm17, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_18955:
  {evex} vpermi2q ymm17{k1}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_18956:
  {evex} vpermi2q ymm17{k7}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_18957:
  {evex} vpermi2q zmm17, zmm18, zmm31
evex_18958:
  {evex} vpermi2q zmm17{k1}, zmm18, zmm31
evex_18959:
  {evex} vpermi2q zmm17{k7}{z}, zmm18, zmm31
evex_18960:
  {evex} vpermi2q zmm17, zmm18, zmmword ptr [r13+r12*4+64]
evex_18961:
  {evex} vpermi2q zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
evex_18962:
  {evex} vpermi2q zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_18963:
  {evex} vpermi2q zmm17, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_18964:
  {evex} vpermi2q zmm17{k1}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_18965:
  {evex} vpermi2q zmm17{k7}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_18966:
  {evex} vpermi2ps xmm17, xmm18, xmm31
evex_18967:
  {evex} vpermi2ps xmm17{k1}, xmm18, xmm31
evex_18968:
  {evex} vpermi2ps xmm17{k7}{z}, xmm18, xmm31
evex_18969:
  {evex} vpermi2ps xmm17, xmm18, xmmword ptr [r13+r12*4+64]
evex_18970:
  {evex} vpermi2ps xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
evex_18971:
  {evex} vpermi2ps xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_18972:
  {evex} vpermi2ps xmm17, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_18973:
  {evex} vpermi2ps xmm17{k1}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_18974:
  {evex} vpermi2ps xmm17{k7}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_18975:
  {evex} vpermi2ps ymm17, ymm18, ymm31
evex_18976:
  {evex} vpermi2ps ymm17{k1}, ymm18, ymm31
evex_18977:
  {evex} vpermi2ps ymm17{k7}{z}, ymm18, ymm31
evex_18978:
  {evex} vpermi2ps ymm17, ymm18, ymmword ptr [r13+r12*4+64]
evex_18979:
  {evex} vpermi2ps ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
evex_18980:
  {evex} vpermi2ps ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_18981:
  {evex} vpermi2ps ymm17, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_18982:
  {evex} vpermi2ps ymm17{k1}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_18983:
  {evex} vpermi2ps ymm17{k7}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_18984:
  {evex} vpermi2ps zmm17, zmm18, zmm31
evex_18985:
  {evex} vpermi2ps zmm17{k1}, zmm18, zmm31
evex_18986:
  {evex} vpermi2ps zmm17{k7}{z}, zmm18, zmm31
evex_18987:
  {evex} vpermi2ps zmm17, zmm18, zmmword ptr [r13+r12*4+64]
evex_18988:
  {evex} vpermi2ps zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
evex_18989:
  {evex} vpermi2ps zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_18990:
  {evex} vpermi2ps zmm17, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_18991:
  {evex} vpermi2ps zmm17{k1}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_18992:
  {evex} vpermi2ps zmm17{k7}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_18993:
  {evex} vpermi2pd xmm17, xmm18, xmm31
evex_18994:
  {evex} vpermi2pd xmm17{k1}, xmm18, xmm31
evex_18995:
  {evex} vpermi2pd xmm17{k7}{z}, xmm18, xmm31
evex_18996:
  {evex} vpermi2pd xmm17, xmm18, xmmword ptr [r13+r12*4+64]
evex_18997:
  {evex} vpermi2pd xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
evex_18998:
  {evex} vpermi2pd xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_18999:
  {evex} vpermi2pd xmm17, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_19000:
  {evex} vpermi2pd xmm17{k1}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_19001:
  {evex} vpermi2pd xmm17{k7}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_19002:
  {evex} vpermi2pd ymm17, ymm18, ymm31
evex_19003:
  {evex} vpermi2pd ymm17{k1}, ymm18, ymm31
evex_19004:
  {evex} vpermi2pd ymm17{k7}{z}, ymm18, ymm31
evex_19005:
  {evex} vpermi2pd ymm17, ymm18, ymmword ptr [r13+r12*4+64]
evex_19006:
  {evex} vpermi2pd ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
evex_19007:
  {evex} vpermi2pd ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_19008:
  {evex} vpermi2pd ymm17, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_19009:
  {evex} vpermi2pd ymm17{k1}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_19010:
  {evex} vpermi2pd ymm17{k7}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_19011:
  {evex} vpermi2pd zmm17, zmm18, zmm31
evex_19012:
  {evex} vpermi2pd zmm17{k1}, zmm18, zmm31
evex_19013:
  {evex} vpermi2pd zmm17{k7}{z}, zmm18, zmm31
evex_19014:
  {evex} vpermi2pd zmm17, zmm18, zmmword ptr [r13+r12*4+64]
evex_19015:
  {evex} vpermi2pd zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
evex_19016:
  {evex} vpermi2pd zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_19017:
  {evex} vpermi2pd zmm17, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_19018:
  {evex} vpermi2pd zmm17{k1}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_19019:
  {evex} vpermi2pd zmm17{k7}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_19020:
  {evex} vpermt2d xmm17, xmm18, xmm31
evex_19021:
  {evex} vpermt2d xmm17{k1}, xmm18, xmm31
evex_19022:
  {evex} vpermt2d xmm17{k7}{z}, xmm18, xmm31
evex_19023:
  {evex} vpermt2d xmm17, xmm18, xmmword ptr [r13+r12*4+64]
evex_19024:
  {evex} vpermt2d xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
evex_19025:
  {evex} vpermt2d xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_19026:
  {evex} vpermt2d xmm17, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_19027:
  {evex} vpermt2d xmm17{k1}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_19028:
  {evex} vpermt2d xmm17{k7}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_19029:
  {evex} vpermt2d ymm17, ymm18, ymm31
evex_19030:
  {evex} vpermt2d ymm17{k1}, ymm18, ymm31
evex_19031:
  {evex} vpermt2d ymm17{k7}{z}, ymm18, ymm31
evex_19032:
  {evex} vpermt2d ymm17, ymm18, ymmword ptr [r13+r12*4+64]
evex_19033:
  {evex} vpermt2d ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
evex_19034:
  {evex} vpermt2d ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_19035:
  {evex} vpermt2d ymm17, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_19036:
  {evex} vpermt2d ymm17{k1}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_19037:
  {evex} vpermt2d ymm17{k7}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_19038:
  {evex} vpermt2d zmm17, zmm18, zmm31
evex_19039:
  {evex} vpermt2d zmm17{k1}, zmm18, zmm31
evex_19040:
  {evex} vpermt2d zmm17{k7}{z}, zmm18, zmm31
evex_19041:
  {evex} vpermt2d zmm17, zmm18, zmmword ptr [r13+r12*4+64]
evex_19042:
  {evex} vpermt2d zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
evex_19043:
  {evex} vpermt2d zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_19044:
  {evex} vpermt2d zmm17, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_19045:
  {evex} vpermt2d zmm17{k1}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_19046:
  {evex} vpermt2d zmm17{k7}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_19047:
  {evex} vpermt2q xmm17, xmm18, xmm31
evex_19048:
  {evex} vpermt2q xmm17{k1}, xmm18, xmm31
evex_19049:
  {evex} vpermt2q xmm17{k7}{z}, xmm18, xmm31
evex_19050:
  {evex} vpermt2q xmm17, xmm18, xmmword ptr [r13+r12*4+64]
evex_19051:
  {evex} vpermt2q xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
evex_19052:
  {evex} vpermt2q xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_19053:
  {evex} vpermt2q xmm17, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_19054:
  {evex} vpermt2q xmm17{k1}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_19055:
  {evex} vpermt2q xmm17{k7}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_19056:
  {evex} vpermt2q ymm17, ymm18, ymm31
evex_19057:
  {evex} vpermt2q ymm17{k1}, ymm18, ymm31
evex_19058:
  {evex} vpermt2q ymm17{k7}{z}, ymm18, ymm31
evex_19059:
  {evex} vpermt2q ymm17, ymm18, ymmword ptr [r13+r12*4+64]
evex_19060:
  {evex} vpermt2q ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
evex_19061:
  {evex} vpermt2q ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_19062:
  {evex} vpermt2q ymm17, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_19063:
  {evex} vpermt2q ymm17{k1}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_19064:
  {evex} vpermt2q ymm17{k7}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_19065:
  {evex} vpermt2q zmm17, zmm18, zmm31
evex_19066:
  {evex} vpermt2q zmm17{k1}, zmm18, zmm31
evex_19067:
  {evex} vpermt2q zmm17{k7}{z}, zmm18, zmm31
evex_19068:
  {evex} vpermt2q zmm17, zmm18, zmmword ptr [r13+r12*4+64]
evex_19069:
  {evex} vpermt2q zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
evex_19070:
  {evex} vpermt2q zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_19071:
  {evex} vpermt2q zmm17, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_19072:
  {evex} vpermt2q zmm17{k1}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_19073:
  {evex} vpermt2q zmm17{k7}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_19074:
  {evex} vpermt2ps xmm17, xmm18, xmm31
evex_19075:
  {evex} vpermt2ps xmm17{k1}, xmm18, xmm31
evex_19076:
  {evex} vpermt2ps xmm17{k7}{z}, xmm18, xmm31
evex_19077:
  {evex} vpermt2ps xmm17, xmm18, xmmword ptr [r13+r12*4+64]
evex_19078:
  {evex} vpermt2ps xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
evex_19079:
  {evex} vpermt2ps xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_19080:
  {evex} vpermt2ps xmm17, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_19081:
  {evex} vpermt2ps xmm17{k1}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_19082:
  {evex} vpermt2ps xmm17{k7}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_19083:
  {evex} vpermt2ps ymm17, ymm18, ymm31
evex_19084:
  {evex} vpermt2ps ymm17{k1}, ymm18, ymm31
evex_19085:
  {evex} vpermt2ps ymm17{k7}{z}, ymm18, ymm31
evex_19086:
  {evex} vpermt2ps ymm17, ymm18, ymmword ptr [r13+r12*4+64]
evex_19087:
  {evex} vpermt2ps ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
evex_19088:
  {evex} vpermt2ps ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_19089:
  {evex} vpermt2ps ymm17, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_19090:
  {evex} vpermt2ps ymm17{k1}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_19091:
  {evex} vpermt2ps ymm17{k7}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_19092:
  {evex} vpermt2ps zmm17, zmm18, zmm31
evex_19093:
  {evex} vpermt2ps zmm17{k1}, zmm18, zmm31
evex_19094:
  {evex} vpermt2ps zmm17{k7}{z}, zmm18, zmm31
evex_19095:
  {evex} vpermt2ps zmm17, zmm18, zmmword ptr [r13+r12*4+64]
evex_19096:
  {evex} vpermt2ps zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
evex_19097:
  {evex} vpermt2ps zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_19098:
  {evex} vpermt2ps zmm17, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_19099:
  {evex} vpermt2ps zmm17{k1}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_19100:
  {evex} vpermt2ps zmm17{k7}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_19101:
  {evex} vpermt2pd xmm17, xmm18, xmm31
evex_19102:
  {evex} vpermt2pd xmm17{k1}, xmm18, xmm31
evex_19103:
  {evex} vpermt2pd xmm17{k7}{z}, xmm18, xmm31
evex_19104:
  {evex} vpermt2pd xmm17, xmm18, xmmword ptr [r13+r12*4+64]
evex_19105:
  {evex} vpermt2pd xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
evex_19106:
  {evex} vpermt2pd xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_19107:
  {evex} vpermt2pd xmm17, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_19108:
  {evex} vpermt2pd xmm17{k1}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_19109:
  {evex} vpermt2pd xmm17{k7}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_19110:
  {evex} vpermt2pd ymm17, ymm18, ymm31
evex_19111:
  {evex} vpermt2pd ymm17{k1}, ymm18, ymm31
evex_19112:
  {evex} vpermt2pd ymm17{k7}{z}, ymm18, ymm31
evex_19113:
  {evex} vpermt2pd ymm17, ymm18, ymmword ptr [r13+r12*4+64]
evex_19114:
  {evex} vpermt2pd ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
evex_19115:
  {evex} vpermt2pd ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_19116:
  {evex} vpermt2pd ymm17, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_19117:
  {evex} vpermt2pd ymm17{k1}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_19118:
  {evex} vpermt2pd ymm17{k7}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_19119:
  {evex} vpermt2pd zmm17, zmm18, zmm31
evex_19120:
  {evex} vpermt2pd zmm17{k1}, zmm18, zmm31
evex_19121:
  {evex} vpermt2pd zmm17{k7}{z}, zmm18, zmm31
evex_19122:
  {evex} vpermt2pd zmm17, zmm18, zmmword ptr [r13+r12*4+64]
evex_19123:
  {evex} vpermt2pd zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
evex_19124:
  {evex} vpermt2pd zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_19125:
  {evex} vpermt2pd zmm17, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_19126:
  {evex} vpermt2pd zmm17{k1}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_19127:
  {evex} vpermt2pd zmm17{k7}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_19128:
  {evex} vpermd ymm17, ymm18, ymm31
evex_19129:
  {evex} vpermd ymm17{k1}, ymm18, ymm31
evex_19130:
  {evex} vpermd ymm17{k7}{z}, ymm18, ymm31
evex_19131:
  {evex} vpermd ymm17, ymm18, ymmword ptr [r13+r12*4+64]
evex_19132:
  {evex} vpermd ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
evex_19133:
  {evex} vpermd ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_19134:
  {evex} vpermd ymm17, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_19135:
  {evex} vpermd ymm17{k1}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_19136:
  {evex} vpermd ymm17{k7}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_19137:
  {evex} vpermd zmm17, zmm18, zmm31
evex_19138:
  {evex} vpermd zmm17{k1}, zmm18, zmm31
evex_19139:
  {evex} vpermd zmm17{k7}{z}, zmm18, zmm31
evex_19140:
  {evex} vpermd zmm17, zmm18, zmmword ptr [r13+r12*4+64]
evex_19141:
  {evex} vpermd zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
evex_19142:
  {evex} vpermd zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_19143:
  {evex} vpermd zmm17, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_19144:
  {evex} vpermd zmm17{k1}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_19145:
  {evex} vpermd zmm17{k7}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_19146:
  {evex} vpermq ymm17, ymm18, ymm31
evex_19147:
  {evex} vpermq ymm17{k1}, ymm18, ymm31
evex_19148:
  {evex} vpermq ymm17{k7}{z}, ymm18, ymm31
evex_19149:
  {evex} vpermq ymm17, ymm18, ymmword ptr [r13+r12*4+64]
evex_19150:
  {evex} vpermq ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
evex_19151:
  {evex} vpermq ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_19152:
  {evex} vpermq ymm17, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_19153:
  {evex} vpermq ymm17{k1}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_19154:
  {evex} vpermq ymm17{k7}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_19155:
  {evex} vpermq zmm17, zmm18, zmm31
evex_19156:
  {evex} vpermq zmm17{k1}, zmm18, zmm31
evex_19157:
  {evex} vpermq zmm17{k7}{z}, zmm18, zmm31
evex_19158:
  {evex} vpermq zmm17, zmm18, zmmword ptr [r13+r12*4+64]
evex_19159:
  {evex} vpermq zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
evex_19160:
  {evex} vpermq zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_19161:
  {evex} vpermq zmm17, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_19162:
  {evex} vpermq zmm17{k1}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_19163:
  {evex} vpermq zmm17{k7}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_19164:
  {evex} vpermps ymm17, ymm18, ymm31
evex_19165:
  {evex} vpermps ymm17{k1}, ymm18, ymm31
evex_19166:
  {evex} vpermps ymm17{k7}{z}, ymm18, ymm31
evex_19167:
  {evex} vpermps ymm17, ymm18, ymmword ptr [r13+r12*4+64]
evex_19168:
  {evex} vpermps ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
evex_19169:
  {evex} vpermps ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_19170:
  {evex} vpermps ymm17, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_19171:
  {evex} vpermps ymm17{k1}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_19172:
  {evex} vpermps ymm17{k7}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_19173:
  {evex} vpermps zmm17, zmm18, zmm31
evex_19174:
  {evex} vpermps zmm17{k1}, zmm18, zmm31
evex_19175:
  {evex} vpermps zmm17{k7}{z}, zmm18, zmm31
evex_19176:
  {evex} vpermps zmm17, zmm18, zmmword ptr [r13+r12*4+64]
evex_19177:
  {evex} vpermps zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
evex_19178:
  {evex} vpermps zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_19179:
  {evex} vpermps zmm17, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_19180:
  {evex} vpermps zmm17{k1}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_19181:
  {evex} vpermps zmm17{k7}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_19182:
  {evex} vpermpd ymm17, ymm18, ymm31
evex_19183:
  {evex} vpermpd ymm17{k1}, ymm18, ymm31
evex_19184:
  {evex} vpermpd ymm17{k7}{z}, ymm18, ymm31
evex_19185:
  {evex} vpermpd ymm17, ymm18, ymmword ptr [r13+r12*4+64]
evex_19186:
  {evex} vpermpd ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
evex_19187:
  {evex} vpermpd ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_19188:
  {evex} vpermpd ymm17, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_19189:
  {evex} vpermpd ymm17{k1}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_19190:
  {evex} vpermpd ymm17{k7}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_19191:
  {evex} vpermpd zmm17, zmm18, zmm31
evex_19192:
  {evex} vpermpd zmm17{k1}, zmm18, zmm31
evex_19193:
  {evex} vpermpd zmm17{k7}{z}, zmm18, zmm31
evex_19194:
  {evex} vpermpd zmm17, zmm18, zmmword ptr [r13+r12*4+64]
evex_19195:
  {evex} vpermpd zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
evex_19196:
  {evex} vpermpd zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_19197:
  {evex} vpermpd zmm17, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_19198:
  {evex} vpermpd zmm17{k1}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_19199:
  {evex} vpermpd zmm17{k7}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_19200:
  {evex} vpermilps xmm17, xmm18, xmm31
evex_19201:
  {evex} vpermilps xmm17{k1}, xmm18, xmm31
evex_19202:
  {evex} vpermilps xmm17{k7}{z}, xmm18, xmm31
evex_19203:
  {evex} vpermilps xmm17, xmm18, xmmword ptr [r13+r12*4+64]
evex_19204:
  {evex} vpermilps xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
evex_19205:
  {evex} vpermilps xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_19206:
  {evex} vpermilps xmm17, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_19207:
  {evex} vpermilps xmm17{k1}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_19208:
  {evex} vpermilps xmm17{k7}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_19209:
  {evex} vpermilps ymm17, ymm18, ymm31
evex_19210:
  {evex} vpermilps ymm17{k1}, ymm18, ymm31
evex_19211:
  {evex} vpermilps ymm17{k7}{z}, ymm18, ymm31
evex_19212:
  {evex} vpermilps ymm17, ymm18, ymmword ptr [r13+r12*4+64]
evex_19213:
  {evex} vpermilps ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
evex_19214:
  {evex} vpermilps ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_19215:
  {evex} vpermilps ymm17, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_19216:
  {evex} vpermilps ymm17{k1}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_19217:
  {evex} vpermilps ymm17{k7}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_19218:
  {evex} vpermilps zmm17, zmm18, zmm31
evex_19219:
  {evex} vpermilps zmm17{k1}, zmm18, zmm31
evex_19220:
  {evex} vpermilps zmm17{k7}{z}, zmm18, zmm31
evex_19221:
  {evex} vpermilps zmm17, zmm18, zmmword ptr [r13+r12*4+64]
evex_19222:
  {evex} vpermilps zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
evex_19223:
  {evex} vpermilps zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_19224:
  {evex} vpermilps zmm17, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_19225:
  {evex} vpermilps zmm17{k1}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_19226:
  {evex} vpermilps zmm17{k7}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_19227:
  {evex} vpermilpd xmm17, xmm18, xmm31
evex_19228:
  {evex} vpermilpd xmm17{k1}, xmm18, xmm31
evex_19229:
  {evex} vpermilpd xmm17{k7}{z}, xmm18, xmm31
evex_19230:
  {evex} vpermilpd xmm17, xmm18, xmmword ptr [r13+r12*4+64]
evex_19231:
  {evex} vpermilpd xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
evex_19232:
  {evex} vpermilpd xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_19233:
  {evex} vpermilpd xmm17, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_19234:
  {evex} vpermilpd xmm17{k1}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_19235:
  {evex} vpermilpd xmm17{k7}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_19236:
  {evex} vpermilpd ymm17, ymm18, ymm31
evex_19237:
  {evex} vpermilpd ymm17{k1}, ymm18, ymm31
evex_19238:
  {evex} vpermilpd ymm17{k7}{z}, ymm18, ymm31
evex_19239:
  {evex} vpermilpd ymm17, ymm18, ymmword ptr [r13+r12*4+64]
evex_19240:
  {evex} vpermilpd ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
evex_19241:
  {evex} vpermilpd ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_19242:
  {evex} vpermilpd ymm17, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_19243:
  {evex} vpermilpd ymm17{k1}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_19244:
  {evex} vpermilpd ymm17{k7}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_19245:
  {evex} vpermilpd zmm17, zmm18, zmm31
evex_19246:
  {evex} vpermilpd zmm17{k1}, zmm18, zmm31
evex_19247:
  {evex} vpermilpd zmm17{k7}{z}, zmm18, zmm31
evex_19248:
  {evex} vpermilpd zmm17, zmm18, zmmword ptr [r13+r12*4+64]
evex_19249:
  {evex} vpermilpd zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
evex_19250:
  {evex} vpermilpd zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_19251:
  {evex} vpermilpd zmm17, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_19252:
  {evex} vpermilpd zmm17{k1}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_19253:
  {evex} vpermilpd zmm17{k7}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_19254:
  {evex} vunpcklps xmm17, xmm18, xmm31
evex_19255:
  {evex} vunpcklps xmm17{k1}, xmm18, xmm31
evex_19256:
  {evex} vunpcklps xmm17{k7}{z}, xmm18, xmm31
evex_19257:
  {evex} vunpcklps xmm17, xmm18, xmmword ptr [r13+r12*4+64]
evex_19258:
  {evex} vunpcklps xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
evex_19259:
  {evex} vunpcklps xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_19260:
  {evex} vunpcklps xmm17, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_19261:
  {evex} vunpcklps xmm17{k1}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_19262:
  {evex} vunpcklps xmm17{k7}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_19263:
  {evex} vunpcklps ymm17, ymm18, ymm31
evex_19264:
  {evex} vunpcklps ymm17{k1}, ymm18, ymm31
evex_19265:
  {evex} vunpcklps ymm17{k7}{z}, ymm18, ymm31
evex_19266:
  {evex} vunpcklps ymm17, ymm18, ymmword ptr [r13+r12*4+64]
evex_19267:
  {evex} vunpcklps ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
evex_19268:
  {evex} vunpcklps ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_19269:
  {evex} vunpcklps ymm17, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_19270:
  {evex} vunpcklps ymm17{k1}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_19271:
  {evex} vunpcklps ymm17{k7}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_19272:
  {evex} vunpcklps zmm17, zmm18, zmm31
evex_19273:
  {evex} vunpcklps zmm17{k1}, zmm18, zmm31
evex_19274:
  {evex} vunpcklps zmm17{k7}{z}, zmm18, zmm31
evex_19275:
  {evex} vunpcklps zmm17, zmm18, zmmword ptr [r13+r12*4+64]
evex_19276:
  {evex} vunpcklps zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
evex_19277:
  {evex} vunpcklps zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_19278:
  {evex} vunpcklps zmm17, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_19279:
  {evex} vunpcklps zmm17{k1}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_19280:
  {evex} vunpcklps zmm17{k7}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_19281:
  {evex} vunpcklpd xmm17, xmm18, xmm31
evex_19282:
  {evex} vunpcklpd xmm17{k1}, xmm18, xmm31
evex_19283:
  {evex} vunpcklpd xmm17{k7}{z}, xmm18, xmm31
evex_19284:
  {evex} vunpcklpd xmm17, xmm18, xmmword ptr [r13+r12*4+64]
evex_19285:
  {evex} vunpcklpd xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
evex_19286:
  {evex} vunpcklpd xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_19287:
  {evex} vunpcklpd xmm17, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_19288:
  {evex} vunpcklpd xmm17{k1}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_19289:
  {evex} vunpcklpd xmm17{k7}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_19290:
  {evex} vunpcklpd ymm17, ymm18, ymm31
evex_19291:
  {evex} vunpcklpd ymm17{k1}, ymm18, ymm31
evex_19292:
  {evex} vunpcklpd ymm17{k7}{z}, ymm18, ymm31
evex_19293:
  {evex} vunpcklpd ymm17, ymm18, ymmword ptr [r13+r12*4+64]
evex_19294:
  {evex} vunpcklpd ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
evex_19295:
  {evex} vunpcklpd ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_19296:
  {evex} vunpcklpd ymm17, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_19297:
  {evex} vunpcklpd ymm17{k1}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_19298:
  {evex} vunpcklpd ymm17{k7}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_19299:
  {evex} vunpcklpd zmm17, zmm18, zmm31
evex_19300:
  {evex} vunpcklpd zmm17{k1}, zmm18, zmm31
evex_19301:
  {evex} vunpcklpd zmm17{k7}{z}, zmm18, zmm31
evex_19302:
  {evex} vunpcklpd zmm17, zmm18, zmmword ptr [r13+r12*4+64]
evex_19303:
  {evex} vunpcklpd zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
evex_19304:
  {evex} vunpcklpd zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_19305:
  {evex} vunpcklpd zmm17, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_19306:
  {evex} vunpcklpd zmm17{k1}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_19307:
  {evex} vunpcklpd zmm17{k7}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_19308:
  {evex} vunpckhps xmm17, xmm18, xmm31
evex_19309:
  {evex} vunpckhps xmm17{k1}, xmm18, xmm31
evex_19310:
  {evex} vunpckhps xmm17{k7}{z}, xmm18, xmm31
evex_19311:
  {evex} vunpckhps xmm17, xmm18, xmmword ptr [r13+r12*4+64]
evex_19312:
  {evex} vunpckhps xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
evex_19313:
  {evex} vunpckhps xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_19314:
  {evex} vunpckhps xmm17, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_19315:
  {evex} vunpckhps xmm17{k1}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_19316:
  {evex} vunpckhps xmm17{k7}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_19317:
  {evex} vunpckhps ymm17, ymm18, ymm31
evex_19318:
  {evex} vunpckhps ymm17{k1}, ymm18, ymm31
evex_19319:
  {evex} vunpckhps ymm17{k7}{z}, ymm18, ymm31
evex_19320:
  {evex} vunpckhps ymm17, ymm18, ymmword ptr [r13+r12*4+64]
evex_19321:
  {evex} vunpckhps ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
evex_19322:
  {evex} vunpckhps ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_19323:
  {evex} vunpckhps ymm17, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_19324:
  {evex} vunpckhps ymm17{k1}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_19325:
  {evex} vunpckhps ymm17{k7}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_19326:
  {evex} vunpckhps zmm17, zmm18, zmm31
evex_19327:
  {evex} vunpckhps zmm17{k1}, zmm18, zmm31
evex_19328:
  {evex} vunpckhps zmm17{k7}{z}, zmm18, zmm31
evex_19329:
  {evex} vunpckhps zmm17, zmm18, zmmword ptr [r13+r12*4+64]
evex_19330:
  {evex} vunpckhps zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
evex_19331:
  {evex} vunpckhps zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_19332:
  {evex} vunpckhps zmm17, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_19333:
  {evex} vunpckhps zmm17{k1}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_19334:
  {evex} vunpckhps zmm17{k7}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_19335:
  {evex} vunpckhpd xmm17, xmm18, xmm31
evex_19336:
  {evex} vunpckhpd xmm17{k1}, xmm18, xmm31
evex_19337:
  {evex} vunpckhpd xmm17{k7}{z}, xmm18, xmm31
evex_19338:
  {evex} vunpckhpd xmm17, xmm18, xmmword ptr [r13+r12*4+64]
evex_19339:
  {evex} vunpckhpd xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
evex_19340:
  {evex} vunpckhpd xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_19341:
  {evex} vunpckhpd xmm17, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_19342:
  {evex} vunpckhpd xmm17{k1}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_19343:
  {evex} vunpckhpd xmm17{k7}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_19344:
  {evex} vunpckhpd ymm17, ymm18, ymm31
evex_19345:
  {evex} vunpckhpd ymm17{k1}, ymm18, ymm31
evex_19346:
  {evex} vunpckhpd ymm17{k7}{z}, ymm18, ymm31
evex_19347:
  {evex} vunpckhpd ymm17, ymm18, ymmword ptr [r13+r12*4+64]
evex_19348:
  {evex} vunpckhpd ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
evex_19349:
  {evex} vunpckhpd ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_19350:
  {evex} vunpckhpd ymm17, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_19351:
  {evex} vunpckhpd ymm17{k1}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_19352:
  {evex} vunpckhpd ymm17{k7}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_19353:
  {evex} vunpckhpd zmm17, zmm18, zmm31
evex_19354:
  {evex} vunpckhpd zmm17{k1}, zmm18, zmm31
evex_19355:
  {evex} vunpckhpd zmm17{k7}{z}, zmm18, zmm31
evex_19356:
  {evex} vunpckhpd zmm17, zmm18, zmmword ptr [r13+r12*4+64]
evex_19357:
  {evex} vunpckhpd zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
evex_19358:
  {evex} vunpckhpd zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_19359:
  {evex} vunpckhpd zmm17, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_19360:
  {evex} vunpckhpd zmm17{k1}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_19361:
  {evex} vunpckhpd zmm17{k7}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_19362:
  {evex} vpunpckldq xmm17, xmm18, xmm31
evex_19363:
  {evex} vpunpckldq xmm17{k1}, xmm18, xmm31
evex_19364:
  {evex} vpunpckldq xmm17{k7}{z}, xmm18, xmm31
evex_19365:
  {evex} vpunpckldq xmm17, xmm18, xmmword ptr [r13+r12*4+64]
evex_19366:
  {evex} vpunpckldq xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
evex_19367:
  {evex} vpunpckldq xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_19368:
  {evex} vpunpckldq xmm17, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_19369:
  {evex} vpunpckldq xmm17{k1}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_19370:
  {evex} vpunpckldq xmm17{k7}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_19371:
  {evex} vpunpckldq ymm17, ymm18, ymm31
evex_19372:
  {evex} vpunpckldq ymm17{k1}, ymm18, ymm31
evex_19373:
  {evex} vpunpckldq ymm17{k7}{z}, ymm18, ymm31
evex_19374:
  {evex} vpunpckldq ymm17, ymm18, ymmword ptr [r13+r12*4+64]
evex_19375:
  {evex} vpunpckldq ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
evex_19376:
  {evex} vpunpckldq ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_19377:
  {evex} vpunpckldq ymm17, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_19378:
  {evex} vpunpckldq ymm17{k1}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_19379:
  {evex} vpunpckldq ymm17{k7}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_19380:
  {evex} vpunpckldq zmm17, zmm18, zmm31
evex_19381:
  {evex} vpunpckldq zmm17{k1}, zmm18, zmm31
evex_19382:
  {evex} vpunpckldq zmm17{k7}{z}, zmm18, zmm31
evex_19383:
  {evex} vpunpckldq zmm17, zmm18, zmmword ptr [r13+r12*4+64]
evex_19384:
  {evex} vpunpckldq zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
evex_19385:
  {evex} vpunpckldq zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_19386:
  {evex} vpunpckldq zmm17, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_19387:
  {evex} vpunpckldq zmm17{k1}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_19388:
  {evex} vpunpckldq zmm17{k7}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_19389:
  {evex} vpunpcklqdq xmm17, xmm18, xmm31
evex_19390:
  {evex} vpunpcklqdq xmm17{k1}, xmm18, xmm31
evex_19391:
  {evex} vpunpcklqdq xmm17{k7}{z}, xmm18, xmm31
evex_19392:
  {evex} vpunpcklqdq xmm17, xmm18, xmmword ptr [r13+r12*4+64]
evex_19393:
  {evex} vpunpcklqdq xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
evex_19394:
  {evex} vpunpcklqdq xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_19395:
  {evex} vpunpcklqdq xmm17, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_19396:
  {evex} vpunpcklqdq xmm17{k1}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_19397:
  {evex} vpunpcklqdq xmm17{k7}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_19398:
  {evex} vpunpcklqdq ymm17, ymm18, ymm31
evex_19399:
  {evex} vpunpcklqdq ymm17{k1}, ymm18, ymm31
evex_19400:
  {evex} vpunpcklqdq ymm17{k7}{z}, ymm18, ymm31
evex_19401:
  {evex} vpunpcklqdq ymm17, ymm18, ymmword ptr [r13+r12*4+64]
evex_19402:
  {evex} vpunpcklqdq ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
evex_19403:
  {evex} vpunpcklqdq ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_19404:
  {evex} vpunpcklqdq ymm17, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_19405:
  {evex} vpunpcklqdq ymm17{k1}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_19406:
  {evex} vpunpcklqdq ymm17{k7}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_19407:
  {evex} vpunpcklqdq zmm17, zmm18, zmm31
evex_19408:
  {evex} vpunpcklqdq zmm17{k1}, zmm18, zmm31
evex_19409:
  {evex} vpunpcklqdq zmm17{k7}{z}, zmm18, zmm31
evex_19410:
  {evex} vpunpcklqdq zmm17, zmm18, zmmword ptr [r13+r12*4+64]
evex_19411:
  {evex} vpunpcklqdq zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
evex_19412:
  {evex} vpunpcklqdq zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_19413:
  {evex} vpunpcklqdq zmm17, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_19414:
  {evex} vpunpcklqdq zmm17{k1}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_19415:
  {evex} vpunpcklqdq zmm17{k7}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_19416:
  {evex} vpunpckhdq xmm17, xmm18, xmm31
evex_19417:
  {evex} vpunpckhdq xmm17{k1}, xmm18, xmm31
evex_19418:
  {evex} vpunpckhdq xmm17{k7}{z}, xmm18, xmm31
evex_19419:
  {evex} vpunpckhdq xmm17, xmm18, xmmword ptr [r13+r12*4+64]
evex_19420:
  {evex} vpunpckhdq xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
evex_19421:
  {evex} vpunpckhdq xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_19422:
  {evex} vpunpckhdq xmm17, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_19423:
  {evex} vpunpckhdq xmm17{k1}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_19424:
  {evex} vpunpckhdq xmm17{k7}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_19425:
  {evex} vpunpckhdq ymm17, ymm18, ymm31
evex_19426:
  {evex} vpunpckhdq ymm17{k1}, ymm18, ymm31
evex_19427:
  {evex} vpunpckhdq ymm17{k7}{z}, ymm18, ymm31
evex_19428:
  {evex} vpunpckhdq ymm17, ymm18, ymmword ptr [r13+r12*4+64]
evex_19429:
  {evex} vpunpckhdq ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
evex_19430:
  {evex} vpunpckhdq ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_19431:
  {evex} vpunpckhdq ymm17, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_19432:
  {evex} vpunpckhdq ymm17{k1}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_19433:
  {evex} vpunpckhdq ymm17{k7}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_19434:
  {evex} vpunpckhdq zmm17, zmm18, zmm31
evex_19435:
  {evex} vpunpckhdq zmm17{k1}, zmm18, zmm31
evex_19436:
  {evex} vpunpckhdq zmm17{k7}{z}, zmm18, zmm31
evex_19437:
  {evex} vpunpckhdq zmm17, zmm18, zmmword ptr [r13+r12*4+64]
evex_19438:
  {evex} vpunpckhdq zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
evex_19439:
  {evex} vpunpckhdq zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_19440:
  {evex} vpunpckhdq zmm17, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_19441:
  {evex} vpunpckhdq zmm17{k1}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_19442:
  {evex} vpunpckhdq zmm17{k7}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_19443:
  {evex} vpunpckhqdq xmm17, xmm18, xmm31
evex_19444:
  {evex} vpunpckhqdq xmm17{k1}, xmm18, xmm31
evex_19445:
  {evex} vpunpckhqdq xmm17{k7}{z}, xmm18, xmm31
evex_19446:
  {evex} vpunpckhqdq xmm17, xmm18, xmmword ptr [r13+r12*4+64]
evex_19447:
  {evex} vpunpckhqdq xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
evex_19448:
  {evex} vpunpckhqdq xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_19449:
  {evex} vpunpckhqdq xmm17, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_19450:
  {evex} vpunpckhqdq xmm17{k1}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_19451:
  {evex} vpunpckhqdq xmm17{k7}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_19452:
  {evex} vpunpckhqdq ymm17, ymm18, ymm31
evex_19453:
  {evex} vpunpckhqdq ymm17{k1}, ymm18, ymm31
evex_19454:
  {evex} vpunpckhqdq ymm17{k7}{z}, ymm18, ymm31
evex_19455:
  {evex} vpunpckhqdq ymm17, ymm18, ymmword ptr [r13+r12*4+64]
evex_19456:
  {evex} vpunpckhqdq ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
evex_19457:
  {evex} vpunpckhqdq ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_19458:
  {evex} vpunpckhqdq ymm17, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_19459:
  {evex} vpunpckhqdq ymm17{k1}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_19460:
  {evex} vpunpckhqdq ymm17{k7}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_19461:
  {evex} vpunpckhqdq zmm17, zmm18, zmm31
evex_19462:
  {evex} vpunpckhqdq zmm17{k1}, zmm18, zmm31
evex_19463:
  {evex} vpunpckhqdq zmm17{k7}{z}, zmm18, zmm31
evex_19464:
  {evex} vpunpckhqdq zmm17, zmm18, zmmword ptr [r13+r12*4+64]
evex_19465:
  {evex} vpunpckhqdq zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
evex_19466:
  {evex} vpunpckhqdq zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_19467:
  {evex} vpunpckhqdq zmm17, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_19468:
  {evex} vpunpckhqdq zmm17{k1}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_19469:
  {evex} vpunpckhqdq zmm17{k7}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_19470:
  {evex} vpermi2d xmm0{k1}, xmm11, xmm3
evex_19471:
  {evex} vpermi2d xmm7{k1}, xmm18, xmm20
evex_19472:
  {evex} vpermi2d xmm8{k1}, xmm19, xmm27
evex_19473:
  {evex} vpermi2d xmm15{k1}, xmm26, xmm12
evex_19474:
  {evex} vpermi2d xmm16{k1}, xmm27, xmm19
evex_19475:
  {evex} vpermi2d xmm23{k1}, xmm2, xmm4
evex_19476:
  {evex} vpermi2d xmm24{k1}, xmm3, xmm11
evex_19477:
  {evex} vpermi2d xmm31{k1}, xmm10, xmm28
evex_19478:
  {evex} vpermi2d ymm0{k1}, ymm11, ymm3
evex_19479:
  {evex} vpermi2d ymm7{k1}, ymm18, ymm20
evex_19480:
  {evex} vpermi2d ymm8{k1}, ymm19, ymm27
evex_19481:
  {evex} vpermi2d ymm15{k1}, ymm26, ymm12
evex_19482:
  {evex} vpermi2d ymm16{k1}, ymm27, ymm19
evex_19483:
  {evex} vpermi2d ymm23{k1}, ymm2, ymm4
evex_19484:
  {evex} vpermi2d ymm24{k1}, ymm3, ymm11
evex_19485:
  {evex} vpermi2d ymm31{k1}, ymm10, ymm28
evex_19486:
  {evex} vpermi2d zmm0{k1}, zmm11, zmm3
evex_19487:
  {evex} vpermi2d zmm1{k1}, zmm12, zmm10
evex_19488:
  {evex} vpermi2d zmm2{k1}, zmm13, zmm17
evex_19489:
  {evex} vpermi2d zmm3{k1}, zmm14, zmm24
evex_19490:
  {evex} vpermi2d zmm4{k1}, zmm15, zmm31
evex_19491:
  {evex} vpermi2d zmm5{k1}, zmm16, zmm6
evex_19492:
  {evex} vpermi2d zmm6{k1}, zmm17, zmm13
evex_19493:
  {evex} vpermi2d zmm7{k1}, zmm18, zmm20
evex_19494:
  {evex} vpermi2d zmm8{k1}, zmm19, zmm27
evex_19495:
  {evex} vpermi2d zmm9{k1}, zmm20, zmm2
evex_19496:
  {evex} vpermi2d zmm10{k1}, zmm21, zmm9
evex_19497:
  {evex} vpermi2d zmm11{k1}, zmm22, zmm16
evex_19498:
  {evex} vpermi2d zmm12{k1}, zmm23, zmm23
evex_19499:
  {evex} vpermi2d zmm13{k1}, zmm24, zmm30
evex_19500:
  {evex} vpermi2d zmm14{k1}, zmm25, zmm5
evex_19501:
  {evex} vpermi2d zmm15{k1}, zmm26, zmm12
evex_19502:
  {evex} vpermi2d zmm16{k1}, zmm27, zmm19
evex_19503:
  {evex} vpermi2d zmm17{k1}, zmm28, zmm26
evex_19504:
  {evex} vpermi2d zmm18{k1}, zmm29, zmm1
evex_19505:
  {evex} vpermi2d zmm19{k1}, zmm30, zmm8
evex_19506:
  {evex} vpermi2d zmm20{k1}, zmm31, zmm15
evex_19507:
  {evex} vpermi2d zmm21{k1}, zmm0, zmm22
evex_19508:
  {evex} vpermi2d zmm22{k1}, zmm1, zmm29
evex_19509:
  {evex} vpermi2d zmm23{k1}, zmm2, zmm4
evex_19510:
  {evex} vpermi2d zmm24{k1}, zmm3, zmm11
evex_19511:
  {evex} vpermi2d zmm25{k1}, zmm4, zmm18
evex_19512:
  {evex} vpermi2d zmm26{k1}, zmm5, zmm25
evex_19513:
  {evex} vpermi2d zmm27{k1}, zmm6, zmm0
evex_19514:
  {evex} vpermi2d zmm28{k1}, zmm7, zmm7
evex_19515:
  {evex} vpermi2d zmm29{k1}, zmm8, zmm14
evex_19516:
  {evex} vpermi2d zmm30{k1}, zmm9, zmm21
evex_19517:
  {evex} vpermi2d zmm31{k1}, zmm10, zmm28
evex_19518:
  {evex} vpermi2q xmm0{k1}, xmm11, xmm3
evex_19519:
  {evex} vpermi2q xmm7{k1}, xmm18, xmm20
evex_19520:
  {evex} vpermi2q xmm8{k1}, xmm19, xmm27
evex_19521:
  {evex} vpermi2q xmm15{k1}, xmm26, xmm12
evex_19522:
  {evex} vpermi2q xmm16{k1}, xmm27, xmm19
evex_19523:
  {evex} vpermi2q xmm23{k1}, xmm2, xmm4
evex_19524:
  {evex} vpermi2q xmm24{k1}, xmm3, xmm11
evex_19525:
  {evex} vpermi2q xmm31{k1}, xmm10, xmm28
evex_19526:
  {evex} vpermi2q ymm0{k1}, ymm11, ymm3
evex_19527:
  {evex} vpermi2q ymm7{k1}, ymm18, ymm20
evex_19528:
  {evex} vpermi2q ymm8{k1}, ymm19, ymm27
evex_19529:
  {evex} vpermi2q ymm15{k1}, ymm26, ymm12
evex_19530:
  {evex} vpermi2q ymm16{k1}, ymm27, ymm19
evex_19531:
  {evex} vpermi2q ymm23{k1}, ymm2, ymm4
evex_19532:
  {evex} vpermi2q ymm24{k1}, ymm3, ymm11
evex_19533:
  {evex} vpermi2q ymm31{k1}, ymm10, ymm28
evex_19534:
  {evex} vpermi2q zmm0{k1}, zmm11, zmm3
evex_19535:
  {evex} vpermi2q zmm1{k1}, zmm12, zmm10
evex_19536:
  {evex} vpermi2q zmm2{k1}, zmm13, zmm17
evex_19537:
  {evex} vpermi2q zmm3{k1}, zmm14, zmm24
evex_19538:
  {evex} vpermi2q zmm4{k1}, zmm15, zmm31
evex_19539:
  {evex} vpermi2q zmm5{k1}, zmm16, zmm6
evex_19540:
  {evex} vpermi2q zmm6{k1}, zmm17, zmm13
evex_19541:
  {evex} vpermi2q zmm7{k1}, zmm18, zmm20
evex_19542:
  {evex} vpermi2q zmm8{k1}, zmm19, zmm27
evex_19543:
  {evex} vpermi2q zmm9{k1}, zmm20, zmm2
evex_19544:
  {evex} vpermi2q zmm10{k1}, zmm21, zmm9
evex_19545:
  {evex} vpermi2q zmm11{k1}, zmm22, zmm16
evex_19546:
  {evex} vpermi2q zmm12{k1}, zmm23, zmm23
evex_19547:
  {evex} vpermi2q zmm13{k1}, zmm24, zmm30
evex_19548:
  {evex} vpermi2q zmm14{k1}, zmm25, zmm5
evex_19549:
  {evex} vpermi2q zmm15{k1}, zmm26, zmm12
evex_19550:
  {evex} vpermi2q zmm16{k1}, zmm27, zmm19
evex_19551:
  {evex} vpermi2q zmm17{k1}, zmm28, zmm26
evex_19552:
  {evex} vpermi2q zmm18{k1}, zmm29, zmm1
evex_19553:
  {evex} vpermi2q zmm19{k1}, zmm30, zmm8
evex_19554:
  {evex} vpermi2q zmm20{k1}, zmm31, zmm15
evex_19555:
  {evex} vpermi2q zmm21{k1}, zmm0, zmm22
evex_19556:
  {evex} vpermi2q zmm22{k1}, zmm1, zmm29
evex_19557:
  {evex} vpermi2q zmm23{k1}, zmm2, zmm4
evex_19558:
  {evex} vpermi2q zmm24{k1}, zmm3, zmm11
evex_19559:
  {evex} vpermi2q zmm25{k1}, zmm4, zmm18
evex_19560:
  {evex} vpermi2q zmm26{k1}, zmm5, zmm25
evex_19561:
  {evex} vpermi2q zmm27{k1}, zmm6, zmm0
evex_19562:
  {evex} vpermi2q zmm28{k1}, zmm7, zmm7
evex_19563:
  {evex} vpermi2q zmm29{k1}, zmm8, zmm14
evex_19564:
  {evex} vpermi2q zmm30{k1}, zmm9, zmm21
evex_19565:
  {evex} vpermi2q zmm31{k1}, zmm10, zmm28
evex_19566:
  {evex} vpermi2ps xmm0{k1}, xmm11, xmm3
evex_19567:
  {evex} vpermi2ps xmm7{k1}, xmm18, xmm20
evex_19568:
  {evex} vpermi2ps xmm8{k1}, xmm19, xmm27
evex_19569:
  {evex} vpermi2ps xmm15{k1}, xmm26, xmm12
evex_19570:
  {evex} vpermi2ps xmm16{k1}, xmm27, xmm19
evex_19571:
  {evex} vpermi2ps xmm23{k1}, xmm2, xmm4
evex_19572:
  {evex} vpermi2ps xmm24{k1}, xmm3, xmm11
evex_19573:
  {evex} vpermi2ps xmm31{k1}, xmm10, xmm28
evex_19574:
  {evex} vpermi2ps ymm0{k1}, ymm11, ymm3
evex_19575:
  {evex} vpermi2ps ymm7{k1}, ymm18, ymm20
evex_19576:
  {evex} vpermi2ps ymm8{k1}, ymm19, ymm27
evex_19577:
  {evex} vpermi2ps ymm15{k1}, ymm26, ymm12
evex_19578:
  {evex} vpermi2ps ymm16{k1}, ymm27, ymm19
evex_19579:
  {evex} vpermi2ps ymm23{k1}, ymm2, ymm4
evex_19580:
  {evex} vpermi2ps ymm24{k1}, ymm3, ymm11
evex_19581:
  {evex} vpermi2ps ymm31{k1}, ymm10, ymm28
evex_19582:
  {evex} vpermi2ps zmm0{k1}, zmm11, zmm3
evex_19583:
  {evex} vpermi2ps zmm1{k1}, zmm12, zmm10
evex_19584:
  {evex} vpermi2ps zmm2{k1}, zmm13, zmm17
evex_19585:
  {evex} vpermi2ps zmm3{k1}, zmm14, zmm24
evex_19586:
  {evex} vpermi2ps zmm4{k1}, zmm15, zmm31
evex_19587:
  {evex} vpermi2ps zmm5{k1}, zmm16, zmm6
evex_19588:
  {evex} vpermi2ps zmm6{k1}, zmm17, zmm13
evex_19589:
  {evex} vpermi2ps zmm7{k1}, zmm18, zmm20
evex_19590:
  {evex} vpermi2ps zmm8{k1}, zmm19, zmm27
evex_19591:
  {evex} vpermi2ps zmm9{k1}, zmm20, zmm2
evex_19592:
  {evex} vpermi2ps zmm10{k1}, zmm21, zmm9
evex_19593:
  {evex} vpermi2ps zmm11{k1}, zmm22, zmm16
evex_19594:
  {evex} vpermi2ps zmm12{k1}, zmm23, zmm23
evex_19595:
  {evex} vpermi2ps zmm13{k1}, zmm24, zmm30
evex_19596:
  {evex} vpermi2ps zmm14{k1}, zmm25, zmm5
evex_19597:
  {evex} vpermi2ps zmm15{k1}, zmm26, zmm12
evex_19598:
  {evex} vpermi2ps zmm16{k1}, zmm27, zmm19
evex_19599:
  {evex} vpermi2ps zmm17{k1}, zmm28, zmm26
evex_19600:
  {evex} vpermi2ps zmm18{k1}, zmm29, zmm1
evex_19601:
  {evex} vpermi2ps zmm19{k1}, zmm30, zmm8
evex_19602:
  {evex} vpermi2ps zmm20{k1}, zmm31, zmm15
evex_19603:
  {evex} vpermi2ps zmm21{k1}, zmm0, zmm22
evex_19604:
  {evex} vpermi2ps zmm22{k1}, zmm1, zmm29
evex_19605:
  {evex} vpermi2ps zmm23{k1}, zmm2, zmm4
evex_19606:
  {evex} vpermi2ps zmm24{k1}, zmm3, zmm11
evex_19607:
  {evex} vpermi2ps zmm25{k1}, zmm4, zmm18
evex_19608:
  {evex} vpermi2ps zmm26{k1}, zmm5, zmm25
evex_19609:
  {evex} vpermi2ps zmm27{k1}, zmm6, zmm0
evex_19610:
  {evex} vpermi2ps zmm28{k1}, zmm7, zmm7
evex_19611:
  {evex} vpermi2ps zmm29{k1}, zmm8, zmm14
evex_19612:
  {evex} vpermi2ps zmm30{k1}, zmm9, zmm21
evex_19613:
  {evex} vpermi2ps zmm31{k1}, zmm10, zmm28
evex_19614:
  {evex} vpermi2pd xmm0{k1}, xmm11, xmm3
evex_19615:
  {evex} vpermi2pd xmm7{k1}, xmm18, xmm20
evex_19616:
  {evex} vpermi2pd xmm8{k1}, xmm19, xmm27
evex_19617:
  {evex} vpermi2pd xmm15{k1}, xmm26, xmm12
evex_19618:
  {evex} vpermi2pd xmm16{k1}, xmm27, xmm19
evex_19619:
  {evex} vpermi2pd xmm23{k1}, xmm2, xmm4
evex_19620:
  {evex} vpermi2pd xmm24{k1}, xmm3, xmm11
evex_19621:
  {evex} vpermi2pd xmm31{k1}, xmm10, xmm28
evex_19622:
  {evex} vpermi2pd ymm0{k1}, ymm11, ymm3
evex_19623:
  {evex} vpermi2pd ymm7{k1}, ymm18, ymm20
evex_19624:
  {evex} vpermi2pd ymm8{k1}, ymm19, ymm27
evex_19625:
  {evex} vpermi2pd ymm15{k1}, ymm26, ymm12
evex_19626:
  {evex} vpermi2pd ymm16{k1}, ymm27, ymm19
evex_19627:
  {evex} vpermi2pd ymm23{k1}, ymm2, ymm4
evex_19628:
  {evex} vpermi2pd ymm24{k1}, ymm3, ymm11
evex_19629:
  {evex} vpermi2pd ymm31{k1}, ymm10, ymm28
evex_19630:
  {evex} vpermi2pd zmm0{k1}, zmm11, zmm3
evex_19631:
  {evex} vpermi2pd zmm1{k1}, zmm12, zmm10
evex_19632:
  {evex} vpermi2pd zmm2{k1}, zmm13, zmm17
evex_19633:
  {evex} vpermi2pd zmm3{k1}, zmm14, zmm24
evex_19634:
  {evex} vpermi2pd zmm4{k1}, zmm15, zmm31
evex_19635:
  {evex} vpermi2pd zmm5{k1}, zmm16, zmm6
evex_19636:
  {evex} vpermi2pd zmm6{k1}, zmm17, zmm13
evex_19637:
  {evex} vpermi2pd zmm7{k1}, zmm18, zmm20
evex_19638:
  {evex} vpermi2pd zmm8{k1}, zmm19, zmm27
evex_19639:
  {evex} vpermi2pd zmm9{k1}, zmm20, zmm2
evex_19640:
  {evex} vpermi2pd zmm10{k1}, zmm21, zmm9
evex_19641:
  {evex} vpermi2pd zmm11{k1}, zmm22, zmm16
evex_19642:
  {evex} vpermi2pd zmm12{k1}, zmm23, zmm23
evex_19643:
  {evex} vpermi2pd zmm13{k1}, zmm24, zmm30
evex_19644:
  {evex} vpermi2pd zmm14{k1}, zmm25, zmm5
evex_19645:
  {evex} vpermi2pd zmm15{k1}, zmm26, zmm12
evex_19646:
  {evex} vpermi2pd zmm16{k1}, zmm27, zmm19
evex_19647:
  {evex} vpermi2pd zmm17{k1}, zmm28, zmm26
evex_19648:
  {evex} vpermi2pd zmm18{k1}, zmm29, zmm1
evex_19649:
  {evex} vpermi2pd zmm19{k1}, zmm30, zmm8
evex_19650:
  {evex} vpermi2pd zmm20{k1}, zmm31, zmm15
evex_19651:
  {evex} vpermi2pd zmm21{k1}, zmm0, zmm22
evex_19652:
  {evex} vpermi2pd zmm22{k1}, zmm1, zmm29
evex_19653:
  {evex} vpermi2pd zmm23{k1}, zmm2, zmm4
evex_19654:
  {evex} vpermi2pd zmm24{k1}, zmm3, zmm11
evex_19655:
  {evex} vpermi2pd zmm25{k1}, zmm4, zmm18
evex_19656:
  {evex} vpermi2pd zmm26{k1}, zmm5, zmm25
evex_19657:
  {evex} vpermi2pd zmm27{k1}, zmm6, zmm0
evex_19658:
  {evex} vpermi2pd zmm28{k1}, zmm7, zmm7
evex_19659:
  {evex} vpermi2pd zmm29{k1}, zmm8, zmm14
evex_19660:
  {evex} vpermi2pd zmm30{k1}, zmm9, zmm21
evex_19661:
  {evex} vpermi2pd zmm31{k1}, zmm10, zmm28
evex_19662:
  {evex} vpermt2d xmm0{k1}, xmm11, xmm3
evex_19663:
  {evex} vpermt2d xmm7{k1}, xmm18, xmm20
evex_19664:
  {evex} vpermt2d xmm8{k1}, xmm19, xmm27
evex_19665:
  {evex} vpermt2d xmm15{k1}, xmm26, xmm12
evex_19666:
  {evex} vpermt2d xmm16{k1}, xmm27, xmm19
evex_19667:
  {evex} vpermt2d xmm23{k1}, xmm2, xmm4
evex_19668:
  {evex} vpermt2d xmm24{k1}, xmm3, xmm11
evex_19669:
  {evex} vpermt2d xmm31{k1}, xmm10, xmm28
evex_19670:
  {evex} vpermt2d ymm0{k1}, ymm11, ymm3
evex_19671:
  {evex} vpermt2d ymm7{k1}, ymm18, ymm20
evex_19672:
  {evex} vpermt2d ymm8{k1}, ymm19, ymm27
evex_19673:
  {evex} vpermt2d ymm15{k1}, ymm26, ymm12
evex_19674:
  {evex} vpermt2d ymm16{k1}, ymm27, ymm19
evex_19675:
  {evex} vpermt2d ymm23{k1}, ymm2, ymm4
evex_19676:
  {evex} vpermt2d ymm24{k1}, ymm3, ymm11
evex_19677:
  {evex} vpermt2d ymm31{k1}, ymm10, ymm28
evex_19678:
  {evex} vpermt2d zmm0{k1}, zmm11, zmm3
evex_19679:
  {evex} vpermt2d zmm1{k1}, zmm12, zmm10
evex_19680:
  {evex} vpermt2d zmm2{k1}, zmm13, zmm17
evex_19681:
  {evex} vpermt2d zmm3{k1}, zmm14, zmm24
evex_19682:
  {evex} vpermt2d zmm4{k1}, zmm15, zmm31
evex_19683:
  {evex} vpermt2d zmm5{k1}, zmm16, zmm6
evex_19684:
  {evex} vpermt2d zmm6{k1}, zmm17, zmm13
evex_19685:
  {evex} vpermt2d zmm7{k1}, zmm18, zmm20
evex_19686:
  {evex} vpermt2d zmm8{k1}, zmm19, zmm27
evex_19687:
  {evex} vpermt2d zmm9{k1}, zmm20, zmm2
evex_19688:
  {evex} vpermt2d zmm10{k1}, zmm21, zmm9
evex_19689:
  {evex} vpermt2d zmm11{k1}, zmm22, zmm16
evex_19690:
  {evex} vpermt2d zmm12{k1}, zmm23, zmm23
evex_19691:
  {evex} vpermt2d zmm13{k1}, zmm24, zmm30
evex_19692:
  {evex} vpermt2d zmm14{k1}, zmm25, zmm5
evex_19693:
  {evex} vpermt2d zmm15{k1}, zmm26, zmm12
evex_19694:
  {evex} vpermt2d zmm16{k1}, zmm27, zmm19
evex_19695:
  {evex} vpermt2d zmm17{k1}, zmm28, zmm26
evex_19696:
  {evex} vpermt2d zmm18{k1}, zmm29, zmm1
evex_19697:
  {evex} vpermt2d zmm19{k1}, zmm30, zmm8
evex_19698:
  {evex} vpermt2d zmm20{k1}, zmm31, zmm15
evex_19699:
  {evex} vpermt2d zmm21{k1}, zmm0, zmm22
evex_19700:
  {evex} vpermt2d zmm22{k1}, zmm1, zmm29
evex_19701:
  {evex} vpermt2d zmm23{k1}, zmm2, zmm4
evex_19702:
  {evex} vpermt2d zmm24{k1}, zmm3, zmm11
evex_19703:
  {evex} vpermt2d zmm25{k1}, zmm4, zmm18
evex_19704:
  {evex} vpermt2d zmm26{k1}, zmm5, zmm25
evex_19705:
  {evex} vpermt2d zmm27{k1}, zmm6, zmm0
evex_19706:
  {evex} vpermt2d zmm28{k1}, zmm7, zmm7
evex_19707:
  {evex} vpermt2d zmm29{k1}, zmm8, zmm14
evex_19708:
  {evex} vpermt2d zmm30{k1}, zmm9, zmm21
evex_19709:
  {evex} vpermt2d zmm31{k1}, zmm10, zmm28
evex_19710:
  {evex} vpermt2q xmm0{k1}, xmm11, xmm3
evex_19711:
  {evex} vpermt2q xmm7{k1}, xmm18, xmm20
evex_19712:
  {evex} vpermt2q xmm8{k1}, xmm19, xmm27
evex_19713:
  {evex} vpermt2q xmm15{k1}, xmm26, xmm12
evex_19714:
  {evex} vpermt2q xmm16{k1}, xmm27, xmm19
evex_19715:
  {evex} vpermt2q xmm23{k1}, xmm2, xmm4
evex_19716:
  {evex} vpermt2q xmm24{k1}, xmm3, xmm11
evex_19717:
  {evex} vpermt2q xmm31{k1}, xmm10, xmm28
evex_19718:
  {evex} vpermt2q ymm0{k1}, ymm11, ymm3
evex_19719:
  {evex} vpermt2q ymm7{k1}, ymm18, ymm20
evex_19720:
  {evex} vpermt2q ymm8{k1}, ymm19, ymm27
evex_19721:
  {evex} vpermt2q ymm15{k1}, ymm26, ymm12
evex_19722:
  {evex} vpermt2q ymm16{k1}, ymm27, ymm19
evex_19723:
  {evex} vpermt2q ymm23{k1}, ymm2, ymm4
evex_19724:
  {evex} vpermt2q ymm24{k1}, ymm3, ymm11
evex_19725:
  {evex} vpermt2q ymm31{k1}, ymm10, ymm28
evex_19726:
  {evex} vpermt2q zmm0{k1}, zmm11, zmm3
evex_19727:
  {evex} vpermt2q zmm1{k1}, zmm12, zmm10
evex_19728:
  {evex} vpermt2q zmm2{k1}, zmm13, zmm17
evex_19729:
  {evex} vpermt2q zmm3{k1}, zmm14, zmm24
evex_19730:
  {evex} vpermt2q zmm4{k1}, zmm15, zmm31
evex_19731:
  {evex} vpermt2q zmm5{k1}, zmm16, zmm6
evex_19732:
  {evex} vpermt2q zmm6{k1}, zmm17, zmm13
evex_19733:
  {evex} vpermt2q zmm7{k1}, zmm18, zmm20
evex_19734:
  {evex} vpermt2q zmm8{k1}, zmm19, zmm27
evex_19735:
  {evex} vpermt2q zmm9{k1}, zmm20, zmm2
evex_19736:
  {evex} vpermt2q zmm10{k1}, zmm21, zmm9
evex_19737:
  {evex} vpermt2q zmm11{k1}, zmm22, zmm16
evex_19738:
  {evex} vpermt2q zmm12{k1}, zmm23, zmm23
evex_19739:
  {evex} vpermt2q zmm13{k1}, zmm24, zmm30
evex_19740:
  {evex} vpermt2q zmm14{k1}, zmm25, zmm5
evex_19741:
  {evex} vpermt2q zmm15{k1}, zmm26, zmm12
evex_19742:
  {evex} vpermt2q zmm16{k1}, zmm27, zmm19
evex_19743:
  {evex} vpermt2q zmm17{k1}, zmm28, zmm26
evex_19744:
  {evex} vpermt2q zmm18{k1}, zmm29, zmm1
evex_19745:
  {evex} vpermt2q zmm19{k1}, zmm30, zmm8
evex_19746:
  {evex} vpermt2q zmm20{k1}, zmm31, zmm15
evex_19747:
  {evex} vpermt2q zmm21{k1}, zmm0, zmm22
evex_19748:
  {evex} vpermt2q zmm22{k1}, zmm1, zmm29
evex_19749:
  {evex} vpermt2q zmm23{k1}, zmm2, zmm4
evex_19750:
  {evex} vpermt2q zmm24{k1}, zmm3, zmm11
evex_19751:
  {evex} vpermt2q zmm25{k1}, zmm4, zmm18
evex_19752:
  {evex} vpermt2q zmm26{k1}, zmm5, zmm25
evex_19753:
  {evex} vpermt2q zmm27{k1}, zmm6, zmm0
evex_19754:
  {evex} vpermt2q zmm28{k1}, zmm7, zmm7
evex_19755:
  {evex} vpermt2q zmm29{k1}, zmm8, zmm14
evex_19756:
  {evex} vpermt2q zmm30{k1}, zmm9, zmm21
evex_19757:
  {evex} vpermt2q zmm31{k1}, zmm10, zmm28
evex_19758:
  {evex} vpermt2ps xmm0{k1}, xmm11, xmm3
evex_19759:
  {evex} vpermt2ps xmm7{k1}, xmm18, xmm20
evex_19760:
  {evex} vpermt2ps xmm8{k1}, xmm19, xmm27
evex_19761:
  {evex} vpermt2ps xmm15{k1}, xmm26, xmm12
evex_19762:
  {evex} vpermt2ps xmm16{k1}, xmm27, xmm19
evex_19763:
  {evex} vpermt2ps xmm23{k1}, xmm2, xmm4
evex_19764:
  {evex} vpermt2ps xmm24{k1}, xmm3, xmm11
evex_19765:
  {evex} vpermt2ps xmm31{k1}, xmm10, xmm28
evex_19766:
  {evex} vpermt2ps ymm0{k1}, ymm11, ymm3
evex_19767:
  {evex} vpermt2ps ymm7{k1}, ymm18, ymm20
evex_19768:
  {evex} vpermt2ps ymm8{k1}, ymm19, ymm27
evex_19769:
  {evex} vpermt2ps ymm15{k1}, ymm26, ymm12
evex_19770:
  {evex} vpermt2ps ymm16{k1}, ymm27, ymm19
evex_19771:
  {evex} vpermt2ps ymm23{k1}, ymm2, ymm4
evex_19772:
  {evex} vpermt2ps ymm24{k1}, ymm3, ymm11
evex_19773:
  {evex} vpermt2ps ymm31{k1}, ymm10, ymm28
evex_19774:
  {evex} vpermt2ps zmm0{k1}, zmm11, zmm3
evex_19775:
  {evex} vpermt2ps zmm1{k1}, zmm12, zmm10
evex_19776:
  {evex} vpermt2ps zmm2{k1}, zmm13, zmm17
evex_19777:
  {evex} vpermt2ps zmm3{k1}, zmm14, zmm24
evex_19778:
  {evex} vpermt2ps zmm4{k1}, zmm15, zmm31
evex_19779:
  {evex} vpermt2ps zmm5{k1}, zmm16, zmm6
evex_19780:
  {evex} vpermt2ps zmm6{k1}, zmm17, zmm13
evex_19781:
  {evex} vpermt2ps zmm7{k1}, zmm18, zmm20
evex_19782:
  {evex} vpermt2ps zmm8{k1}, zmm19, zmm27
evex_19783:
  {evex} vpermt2ps zmm9{k1}, zmm20, zmm2
evex_19784:
  {evex} vpermt2ps zmm10{k1}, zmm21, zmm9
evex_19785:
  {evex} vpermt2ps zmm11{k1}, zmm22, zmm16
evex_19786:
  {evex} vpermt2ps zmm12{k1}, zmm23, zmm23
evex_19787:
  {evex} vpermt2ps zmm13{k1}, zmm24, zmm30
evex_19788:
  {evex} vpermt2ps zmm14{k1}, zmm25, zmm5
evex_19789:
  {evex} vpermt2ps zmm15{k1}, zmm26, zmm12
evex_19790:
  {evex} vpermt2ps zmm16{k1}, zmm27, zmm19
evex_19791:
  {evex} vpermt2ps zmm17{k1}, zmm28, zmm26
evex_19792:
  {evex} vpermt2ps zmm18{k1}, zmm29, zmm1
evex_19793:
  {evex} vpermt2ps zmm19{k1}, zmm30, zmm8
evex_19794:
  {evex} vpermt2ps zmm20{k1}, zmm31, zmm15
evex_19795:
  {evex} vpermt2ps zmm21{k1}, zmm0, zmm22
evex_19796:
  {evex} vpermt2ps zmm22{k1}, zmm1, zmm29
evex_19797:
  {evex} vpermt2ps zmm23{k1}, zmm2, zmm4
evex_19798:
  {evex} vpermt2ps zmm24{k1}, zmm3, zmm11
evex_19799:
  {evex} vpermt2ps zmm25{k1}, zmm4, zmm18
evex_19800:
  {evex} vpermt2ps zmm26{k1}, zmm5, zmm25
evex_19801:
  {evex} vpermt2ps zmm27{k1}, zmm6, zmm0
evex_19802:
  {evex} vpermt2ps zmm28{k1}, zmm7, zmm7
evex_19803:
  {evex} vpermt2ps zmm29{k1}, zmm8, zmm14
evex_19804:
  {evex} vpermt2ps zmm30{k1}, zmm9, zmm21
evex_19805:
  {evex} vpermt2ps zmm31{k1}, zmm10, zmm28
evex_19806:
  {evex} vpermt2pd xmm0{k1}, xmm11, xmm3
evex_19807:
  {evex} vpermt2pd xmm7{k1}, xmm18, xmm20
evex_19808:
  {evex} vpermt2pd xmm8{k1}, xmm19, xmm27
evex_19809:
  {evex} vpermt2pd xmm15{k1}, xmm26, xmm12
evex_19810:
  {evex} vpermt2pd xmm16{k1}, xmm27, xmm19
evex_19811:
  {evex} vpermt2pd xmm23{k1}, xmm2, xmm4
evex_19812:
  {evex} vpermt2pd xmm24{k1}, xmm3, xmm11
evex_19813:
  {evex} vpermt2pd xmm31{k1}, xmm10, xmm28
evex_19814:
  {evex} vpermt2pd ymm0{k1}, ymm11, ymm3
evex_19815:
  {evex} vpermt2pd ymm7{k1}, ymm18, ymm20
evex_19816:
  {evex} vpermt2pd ymm8{k1}, ymm19, ymm27
evex_19817:
  {evex} vpermt2pd ymm15{k1}, ymm26, ymm12
evex_19818:
  {evex} vpermt2pd ymm16{k1}, ymm27, ymm19
evex_19819:
  {evex} vpermt2pd ymm23{k1}, ymm2, ymm4
evex_19820:
  {evex} vpermt2pd ymm24{k1}, ymm3, ymm11
evex_19821:
  {evex} vpermt2pd ymm31{k1}, ymm10, ymm28
evex_19822:
  {evex} vpermt2pd zmm0{k1}, zmm11, zmm3
evex_19823:
  {evex} vpermt2pd zmm1{k1}, zmm12, zmm10
evex_19824:
  {evex} vpermt2pd zmm2{k1}, zmm13, zmm17
evex_19825:
  {evex} vpermt2pd zmm3{k1}, zmm14, zmm24
evex_19826:
  {evex} vpermt2pd zmm4{k1}, zmm15, zmm31
evex_19827:
  {evex} vpermt2pd zmm5{k1}, zmm16, zmm6
evex_19828:
  {evex} vpermt2pd zmm6{k1}, zmm17, zmm13
evex_19829:
  {evex} vpermt2pd zmm7{k1}, zmm18, zmm20
evex_19830:
  {evex} vpermt2pd zmm8{k1}, zmm19, zmm27
evex_19831:
  {evex} vpermt2pd zmm9{k1}, zmm20, zmm2
evex_19832:
  {evex} vpermt2pd zmm10{k1}, zmm21, zmm9
evex_19833:
  {evex} vpermt2pd zmm11{k1}, zmm22, zmm16
evex_19834:
  {evex} vpermt2pd zmm12{k1}, zmm23, zmm23
evex_19835:
  {evex} vpermt2pd zmm13{k1}, zmm24, zmm30
evex_19836:
  {evex} vpermt2pd zmm14{k1}, zmm25, zmm5
evex_19837:
  {evex} vpermt2pd zmm15{k1}, zmm26, zmm12
evex_19838:
  {evex} vpermt2pd zmm16{k1}, zmm27, zmm19
evex_19839:
  {evex} vpermt2pd zmm17{k1}, zmm28, zmm26
evex_19840:
  {evex} vpermt2pd zmm18{k1}, zmm29, zmm1
evex_19841:
  {evex} vpermt2pd zmm19{k1}, zmm30, zmm8
evex_19842:
  {evex} vpermt2pd zmm20{k1}, zmm31, zmm15
evex_19843:
  {evex} vpermt2pd zmm21{k1}, zmm0, zmm22
evex_19844:
  {evex} vpermt2pd zmm22{k1}, zmm1, zmm29
evex_19845:
  {evex} vpermt2pd zmm23{k1}, zmm2, zmm4
evex_19846:
  {evex} vpermt2pd zmm24{k1}, zmm3, zmm11
evex_19847:
  {evex} vpermt2pd zmm25{k1}, zmm4, zmm18
evex_19848:
  {evex} vpermt2pd zmm26{k1}, zmm5, zmm25
evex_19849:
  {evex} vpermt2pd zmm27{k1}, zmm6, zmm0
evex_19850:
  {evex} vpermt2pd zmm28{k1}, zmm7, zmm7
evex_19851:
  {evex} vpermt2pd zmm29{k1}, zmm8, zmm14
evex_19852:
  {evex} vpermt2pd zmm30{k1}, zmm9, zmm21
evex_19853:
  {evex} vpermt2pd zmm31{k1}, zmm10, zmm28
evex_19854:
  {evex} vpermd ymm0{k1}, ymm11, ymm3
evex_19855:
  {evex} vpermd ymm7{k1}, ymm18, ymm20
evex_19856:
  {evex} vpermd ymm8{k1}, ymm19, ymm27
evex_19857:
  {evex} vpermd ymm15{k1}, ymm26, ymm12
evex_19858:
  {evex} vpermd ymm16{k1}, ymm27, ymm19
evex_19859:
  {evex} vpermd ymm23{k1}, ymm2, ymm4
evex_19860:
  {evex} vpermd ymm24{k1}, ymm3, ymm11
evex_19861:
  {evex} vpermd ymm31{k1}, ymm10, ymm28
evex_19862:
  {evex} vpermd zmm0{k1}, zmm11, zmm3
evex_19863:
  {evex} vpermd zmm1{k1}, zmm12, zmm10
evex_19864:
  {evex} vpermd zmm2{k1}, zmm13, zmm17
evex_19865:
  {evex} vpermd zmm3{k1}, zmm14, zmm24
evex_19866:
  {evex} vpermd zmm4{k1}, zmm15, zmm31
evex_19867:
  {evex} vpermd zmm5{k1}, zmm16, zmm6
evex_19868:
  {evex} vpermd zmm6{k1}, zmm17, zmm13
evex_19869:
  {evex} vpermd zmm7{k1}, zmm18, zmm20
evex_19870:
  {evex} vpermd zmm8{k1}, zmm19, zmm27
evex_19871:
  {evex} vpermd zmm9{k1}, zmm20, zmm2
evex_19872:
  {evex} vpermd zmm10{k1}, zmm21, zmm9
evex_19873:
  {evex} vpermd zmm11{k1}, zmm22, zmm16
evex_19874:
  {evex} vpermd zmm12{k1}, zmm23, zmm23
evex_19875:
  {evex} vpermd zmm13{k1}, zmm24, zmm30
evex_19876:
  {evex} vpermd zmm14{k1}, zmm25, zmm5
evex_19877:
  {evex} vpermd zmm15{k1}, zmm26, zmm12
evex_19878:
  {evex} vpermd zmm16{k1}, zmm27, zmm19
evex_19879:
  {evex} vpermd zmm17{k1}, zmm28, zmm26
evex_19880:
  {evex} vpermd zmm18{k1}, zmm29, zmm1
evex_19881:
  {evex} vpermd zmm19{k1}, zmm30, zmm8
evex_19882:
  {evex} vpermd zmm20{k1}, zmm31, zmm15
evex_19883:
  {evex} vpermd zmm21{k1}, zmm0, zmm22
evex_19884:
  {evex} vpermd zmm22{k1}, zmm1, zmm29
evex_19885:
  {evex} vpermd zmm23{k1}, zmm2, zmm4
evex_19886:
  {evex} vpermd zmm24{k1}, zmm3, zmm11
evex_19887:
  {evex} vpermd zmm25{k1}, zmm4, zmm18
evex_19888:
  {evex} vpermd zmm26{k1}, zmm5, zmm25
evex_19889:
  {evex} vpermd zmm27{k1}, zmm6, zmm0
evex_19890:
  {evex} vpermd zmm28{k1}, zmm7, zmm7
evex_19891:
  {evex} vpermd zmm29{k1}, zmm8, zmm14
evex_19892:
  {evex} vpermd zmm30{k1}, zmm9, zmm21
evex_19893:
  {evex} vpermd zmm31{k1}, zmm10, zmm28
evex_19894:
  {evex} vpermq ymm0{k1}, ymm11, ymm3
evex_19895:
  {evex} vpermq ymm7{k1}, ymm18, ymm20
evex_19896:
  {evex} vpermq ymm8{k1}, ymm19, ymm27
evex_19897:
  {evex} vpermq ymm15{k1}, ymm26, ymm12
evex_19898:
  {evex} vpermq ymm16{k1}, ymm27, ymm19
evex_19899:
  {evex} vpermq ymm23{k1}, ymm2, ymm4
evex_19900:
  {evex} vpermq ymm24{k1}, ymm3, ymm11
evex_19901:
  {evex} vpermq ymm31{k1}, ymm10, ymm28
evex_19902:
  {evex} vpermq zmm0{k1}, zmm11, zmm3
evex_19903:
  {evex} vpermq zmm1{k1}, zmm12, zmm10
evex_19904:
  {evex} vpermq zmm2{k1}, zmm13, zmm17
evex_19905:
  {evex} vpermq zmm3{k1}, zmm14, zmm24
evex_19906:
  {evex} vpermq zmm4{k1}, zmm15, zmm31
evex_19907:
  {evex} vpermq zmm5{k1}, zmm16, zmm6
evex_19908:
  {evex} vpermq zmm6{k1}, zmm17, zmm13
evex_19909:
  {evex} vpermq zmm7{k1}, zmm18, zmm20
evex_19910:
  {evex} vpermq zmm8{k1}, zmm19, zmm27
evex_19911:
  {evex} vpermq zmm9{k1}, zmm20, zmm2
evex_19912:
  {evex} vpermq zmm10{k1}, zmm21, zmm9
evex_19913:
  {evex} vpermq zmm11{k1}, zmm22, zmm16
evex_19914:
  {evex} vpermq zmm12{k1}, zmm23, zmm23
evex_19915:
  {evex} vpermq zmm13{k1}, zmm24, zmm30
evex_19916:
  {evex} vpermq zmm14{k1}, zmm25, zmm5
evex_19917:
  {evex} vpermq zmm15{k1}, zmm26, zmm12
evex_19918:
  {evex} vpermq zmm16{k1}, zmm27, zmm19
evex_19919:
  {evex} vpermq zmm17{k1}, zmm28, zmm26
evex_19920:
  {evex} vpermq zmm18{k1}, zmm29, zmm1
evex_19921:
  {evex} vpermq zmm19{k1}, zmm30, zmm8
evex_19922:
  {evex} vpermq zmm20{k1}, zmm31, zmm15
evex_19923:
  {evex} vpermq zmm21{k1}, zmm0, zmm22
evex_19924:
  {evex} vpermq zmm22{k1}, zmm1, zmm29
evex_19925:
  {evex} vpermq zmm23{k1}, zmm2, zmm4
evex_19926:
  {evex} vpermq zmm24{k1}, zmm3, zmm11
evex_19927:
  {evex} vpermq zmm25{k1}, zmm4, zmm18
evex_19928:
  {evex} vpermq zmm26{k1}, zmm5, zmm25
evex_19929:
  {evex} vpermq zmm27{k1}, zmm6, zmm0
evex_19930:
  {evex} vpermq zmm28{k1}, zmm7, zmm7
evex_19931:
  {evex} vpermq zmm29{k1}, zmm8, zmm14
evex_19932:
  {evex} vpermq zmm30{k1}, zmm9, zmm21
evex_19933:
  {evex} vpermq zmm31{k1}, zmm10, zmm28
evex_19934:
  {evex} vpermps ymm0{k1}, ymm11, ymm3
evex_19935:
  {evex} vpermps ymm7{k1}, ymm18, ymm20
evex_19936:
  {evex} vpermps ymm8{k1}, ymm19, ymm27
evex_19937:
  {evex} vpermps ymm15{k1}, ymm26, ymm12
evex_19938:
  {evex} vpermps ymm16{k1}, ymm27, ymm19
evex_19939:
  {evex} vpermps ymm23{k1}, ymm2, ymm4
evex_19940:
  {evex} vpermps ymm24{k1}, ymm3, ymm11
evex_19941:
  {evex} vpermps ymm31{k1}, ymm10, ymm28
evex_19942:
  {evex} vpermps zmm0{k1}, zmm11, zmm3
evex_19943:
  {evex} vpermps zmm1{k1}, zmm12, zmm10
evex_19944:
  {evex} vpermps zmm2{k1}, zmm13, zmm17
evex_19945:
  {evex} vpermps zmm3{k1}, zmm14, zmm24
evex_19946:
  {evex} vpermps zmm4{k1}, zmm15, zmm31
evex_19947:
  {evex} vpermps zmm5{k1}, zmm16, zmm6
evex_19948:
  {evex} vpermps zmm6{k1}, zmm17, zmm13
evex_19949:
  {evex} vpermps zmm7{k1}, zmm18, zmm20
evex_19950:
  {evex} vpermps zmm8{k1}, zmm19, zmm27
evex_19951:
  {evex} vpermps zmm9{k1}, zmm20, zmm2
evex_19952:
  {evex} vpermps zmm10{k1}, zmm21, zmm9
evex_19953:
  {evex} vpermps zmm11{k1}, zmm22, zmm16
evex_19954:
  {evex} vpermps zmm12{k1}, zmm23, zmm23
evex_19955:
  {evex} vpermps zmm13{k1}, zmm24, zmm30
evex_19956:
  {evex} vpermps zmm14{k1}, zmm25, zmm5
evex_19957:
  {evex} vpermps zmm15{k1}, zmm26, zmm12
evex_19958:
  {evex} vpermps zmm16{k1}, zmm27, zmm19
evex_19959:
  {evex} vpermps zmm17{k1}, zmm28, zmm26
evex_19960:
  {evex} vpermps zmm18{k1}, zmm29, zmm1
evex_19961:
  {evex} vpermps zmm19{k1}, zmm30, zmm8
evex_19962:
  {evex} vpermps zmm20{k1}, zmm31, zmm15
evex_19963:
  {evex} vpermps zmm21{k1}, zmm0, zmm22
evex_19964:
  {evex} vpermps zmm22{k1}, zmm1, zmm29
evex_19965:
  {evex} vpermps zmm23{k1}, zmm2, zmm4
evex_19966:
  {evex} vpermps zmm24{k1}, zmm3, zmm11
evex_19967:
  {evex} vpermps zmm25{k1}, zmm4, zmm18
evex_19968:
  {evex} vpermps zmm26{k1}, zmm5, zmm25
evex_19969:
  {evex} vpermps zmm27{k1}, zmm6, zmm0
evex_19970:
  {evex} vpermps zmm28{k1}, zmm7, zmm7
evex_19971:
  {evex} vpermps zmm29{k1}, zmm8, zmm14
evex_19972:
  {evex} vpermps zmm30{k1}, zmm9, zmm21
evex_19973:
  {evex} vpermps zmm31{k1}, zmm10, zmm28
evex_19974:
  {evex} vpermpd ymm0{k1}, ymm11, ymm3
evex_19975:
  {evex} vpermpd ymm7{k1}, ymm18, ymm20
evex_19976:
  {evex} vpermpd ymm8{k1}, ymm19, ymm27
evex_19977:
  {evex} vpermpd ymm15{k1}, ymm26, ymm12
evex_19978:
  {evex} vpermpd ymm16{k1}, ymm27, ymm19
evex_19979:
  {evex} vpermpd ymm23{k1}, ymm2, ymm4
evex_19980:
  {evex} vpermpd ymm24{k1}, ymm3, ymm11
evex_19981:
  {evex} vpermpd ymm31{k1}, ymm10, ymm28
evex_19982:
  {evex} vpermpd zmm0{k1}, zmm11, zmm3
evex_19983:
  {evex} vpermpd zmm1{k1}, zmm12, zmm10
evex_19984:
  {evex} vpermpd zmm2{k1}, zmm13, zmm17
evex_19985:
  {evex} vpermpd zmm3{k1}, zmm14, zmm24
evex_19986:
  {evex} vpermpd zmm4{k1}, zmm15, zmm31
evex_19987:
  {evex} vpermpd zmm5{k1}, zmm16, zmm6
evex_19988:
  {evex} vpermpd zmm6{k1}, zmm17, zmm13
evex_19989:
  {evex} vpermpd zmm7{k1}, zmm18, zmm20
evex_19990:
  {evex} vpermpd zmm8{k1}, zmm19, zmm27
evex_19991:
  {evex} vpermpd zmm9{k1}, zmm20, zmm2
evex_19992:
  {evex} vpermpd zmm10{k1}, zmm21, zmm9
evex_19993:
  {evex} vpermpd zmm11{k1}, zmm22, zmm16
evex_19994:
  {evex} vpermpd zmm12{k1}, zmm23, zmm23
evex_19995:
  {evex} vpermpd zmm13{k1}, zmm24, zmm30
evex_19996:
  {evex} vpermpd zmm14{k1}, zmm25, zmm5
evex_19997:
  {evex} vpermpd zmm15{k1}, zmm26, zmm12
evex_19998:
  {evex} vpermpd zmm16{k1}, zmm27, zmm19
evex_19999:
  {evex} vpermpd zmm17{k1}, zmm28, zmm26
evex_20000:
  {evex} vpermpd zmm18{k1}, zmm29, zmm1
evex_20001:
  {evex} vpermpd zmm19{k1}, zmm30, zmm8
evex_20002:
  {evex} vpermpd zmm20{k1}, zmm31, zmm15
evex_20003:
  {evex} vpermpd zmm21{k1}, zmm0, zmm22
evex_20004:
  {evex} vpermpd zmm22{k1}, zmm1, zmm29
evex_20005:
  {evex} vpermpd zmm23{k1}, zmm2, zmm4
evex_20006:
  {evex} vpermpd zmm24{k1}, zmm3, zmm11
evex_20007:
  {evex} vpermpd zmm25{k1}, zmm4, zmm18
evex_20008:
  {evex} vpermpd zmm26{k1}, zmm5, zmm25
evex_20009:
  {evex} vpermpd zmm27{k1}, zmm6, zmm0
evex_20010:
  {evex} vpermpd zmm28{k1}, zmm7, zmm7
evex_20011:
  {evex} vpermpd zmm29{k1}, zmm8, zmm14
evex_20012:
  {evex} vpermpd zmm30{k1}, zmm9, zmm21
evex_20013:
  {evex} vpermpd zmm31{k1}, zmm10, zmm28
evex_20014:
  {evex} vpermilps xmm0{k1}, xmm11, xmm3
evex_20015:
  {evex} vpermilps xmm7{k1}, xmm18, xmm20
evex_20016:
  {evex} vpermilps xmm8{k1}, xmm19, xmm27
evex_20017:
  {evex} vpermilps xmm15{k1}, xmm26, xmm12
evex_20018:
  {evex} vpermilps xmm16{k1}, xmm27, xmm19
evex_20019:
  {evex} vpermilps xmm23{k1}, xmm2, xmm4
evex_20020:
  {evex} vpermilps xmm24{k1}, xmm3, xmm11
evex_20021:
  {evex} vpermilps xmm31{k1}, xmm10, xmm28
evex_20022:
  {evex} vpermilps ymm0{k1}, ymm11, ymm3
evex_20023:
  {evex} vpermilps ymm7{k1}, ymm18, ymm20
evex_20024:
  {evex} vpermilps ymm8{k1}, ymm19, ymm27
evex_20025:
  {evex} vpermilps ymm15{k1}, ymm26, ymm12
evex_20026:
  {evex} vpermilps ymm16{k1}, ymm27, ymm19
evex_20027:
  {evex} vpermilps ymm23{k1}, ymm2, ymm4
evex_20028:
  {evex} vpermilps ymm24{k1}, ymm3, ymm11
evex_20029:
  {evex} vpermilps ymm31{k1}, ymm10, ymm28
evex_20030:
  {evex} vpermilps zmm0{k1}, zmm11, zmm3
evex_20031:
  {evex} vpermilps zmm1{k1}, zmm12, zmm10
evex_20032:
  {evex} vpermilps zmm2{k1}, zmm13, zmm17
evex_20033:
  {evex} vpermilps zmm3{k1}, zmm14, zmm24
evex_20034:
  {evex} vpermilps zmm4{k1}, zmm15, zmm31
evex_20035:
  {evex} vpermilps zmm5{k1}, zmm16, zmm6
evex_20036:
  {evex} vpermilps zmm6{k1}, zmm17, zmm13
evex_20037:
  {evex} vpermilps zmm7{k1}, zmm18, zmm20
evex_20038:
  {evex} vpermilps zmm8{k1}, zmm19, zmm27
evex_20039:
  {evex} vpermilps zmm9{k1}, zmm20, zmm2
evex_20040:
  {evex} vpermilps zmm10{k1}, zmm21, zmm9
evex_20041:
  {evex} vpermilps zmm11{k1}, zmm22, zmm16
evex_20042:
  {evex} vpermilps zmm12{k1}, zmm23, zmm23
evex_20043:
  {evex} vpermilps zmm13{k1}, zmm24, zmm30
evex_20044:
  {evex} vpermilps zmm14{k1}, zmm25, zmm5
evex_20045:
  {evex} vpermilps zmm15{k1}, zmm26, zmm12
evex_20046:
  {evex} vpermilps zmm16{k1}, zmm27, zmm19
evex_20047:
  {evex} vpermilps zmm17{k1}, zmm28, zmm26
evex_20048:
  {evex} vpermilps zmm18{k1}, zmm29, zmm1
evex_20049:
  {evex} vpermilps zmm19{k1}, zmm30, zmm8
evex_20050:
  {evex} vpermilps zmm20{k1}, zmm31, zmm15
evex_20051:
  {evex} vpermilps zmm21{k1}, zmm0, zmm22
evex_20052:
  {evex} vpermilps zmm22{k1}, zmm1, zmm29
evex_20053:
  {evex} vpermilps zmm23{k1}, zmm2, zmm4
evex_20054:
  {evex} vpermilps zmm24{k1}, zmm3, zmm11
evex_20055:
  {evex} vpermilps zmm25{k1}, zmm4, zmm18
evex_20056:
  {evex} vpermilps zmm26{k1}, zmm5, zmm25
evex_20057:
  {evex} vpermilps zmm27{k1}, zmm6, zmm0
evex_20058:
  {evex} vpermilps zmm28{k1}, zmm7, zmm7
evex_20059:
  {evex} vpermilps zmm29{k1}, zmm8, zmm14
evex_20060:
  {evex} vpermilps zmm30{k1}, zmm9, zmm21
evex_20061:
  {evex} vpermilps zmm31{k1}, zmm10, zmm28
evex_20062:
  {evex} vpermilpd xmm0{k1}, xmm11, xmm3
evex_20063:
  {evex} vpermilpd xmm7{k1}, xmm18, xmm20
evex_20064:
  {evex} vpermilpd xmm8{k1}, xmm19, xmm27
evex_20065:
  {evex} vpermilpd xmm15{k1}, xmm26, xmm12
evex_20066:
  {evex} vpermilpd xmm16{k1}, xmm27, xmm19
evex_20067:
  {evex} vpermilpd xmm23{k1}, xmm2, xmm4
evex_20068:
  {evex} vpermilpd xmm24{k1}, xmm3, xmm11
evex_20069:
  {evex} vpermilpd xmm31{k1}, xmm10, xmm28
evex_20070:
  {evex} vpermilpd ymm0{k1}, ymm11, ymm3
evex_20071:
  {evex} vpermilpd ymm7{k1}, ymm18, ymm20
evex_20072:
  {evex} vpermilpd ymm8{k1}, ymm19, ymm27
evex_20073:
  {evex} vpermilpd ymm15{k1}, ymm26, ymm12
evex_20074:
  {evex} vpermilpd ymm16{k1}, ymm27, ymm19
evex_20075:
  {evex} vpermilpd ymm23{k1}, ymm2, ymm4
evex_20076:
  {evex} vpermilpd ymm24{k1}, ymm3, ymm11
evex_20077:
  {evex} vpermilpd ymm31{k1}, ymm10, ymm28
evex_20078:
  {evex} vpermilpd zmm0{k1}, zmm11, zmm3
evex_20079:
  {evex} vpermilpd zmm1{k1}, zmm12, zmm10
evex_20080:
  {evex} vpermilpd zmm2{k1}, zmm13, zmm17
evex_20081:
  {evex} vpermilpd zmm3{k1}, zmm14, zmm24
evex_20082:
  {evex} vpermilpd zmm4{k1}, zmm15, zmm31
evex_20083:
  {evex} vpermilpd zmm5{k1}, zmm16, zmm6
evex_20084:
  {evex} vpermilpd zmm6{k1}, zmm17, zmm13
evex_20085:
  {evex} vpermilpd zmm7{k1}, zmm18, zmm20
evex_20086:
  {evex} vpermilpd zmm8{k1}, zmm19, zmm27
evex_20087:
  {evex} vpermilpd zmm9{k1}, zmm20, zmm2
evex_20088:
  {evex} vpermilpd zmm10{k1}, zmm21, zmm9
evex_20089:
  {evex} vpermilpd zmm11{k1}, zmm22, zmm16
evex_20090:
  {evex} vpermilpd zmm12{k1}, zmm23, zmm23
evex_20091:
  {evex} vpermilpd zmm13{k1}, zmm24, zmm30
evex_20092:
  {evex} vpermilpd zmm14{k1}, zmm25, zmm5
evex_20093:
  {evex} vpermilpd zmm15{k1}, zmm26, zmm12
evex_20094:
  {evex} vpermilpd zmm16{k1}, zmm27, zmm19
evex_20095:
  {evex} vpermilpd zmm17{k1}, zmm28, zmm26
evex_20096:
  {evex} vpermilpd zmm18{k1}, zmm29, zmm1
evex_20097:
  {evex} vpermilpd zmm19{k1}, zmm30, zmm8
evex_20098:
  {evex} vpermilpd zmm20{k1}, zmm31, zmm15
evex_20099:
  {evex} vpermilpd zmm21{k1}, zmm0, zmm22
evex_20100:
  {evex} vpermilpd zmm22{k1}, zmm1, zmm29
evex_20101:
  {evex} vpermilpd zmm23{k1}, zmm2, zmm4
evex_20102:
  {evex} vpermilpd zmm24{k1}, zmm3, zmm11
evex_20103:
  {evex} vpermilpd zmm25{k1}, zmm4, zmm18
evex_20104:
  {evex} vpermilpd zmm26{k1}, zmm5, zmm25
evex_20105:
  {evex} vpermilpd zmm27{k1}, zmm6, zmm0
evex_20106:
  {evex} vpermilpd zmm28{k1}, zmm7, zmm7
evex_20107:
  {evex} vpermilpd zmm29{k1}, zmm8, zmm14
evex_20108:
  {evex} vpermilpd zmm30{k1}, zmm9, zmm21
evex_20109:
  {evex} vpermilpd zmm31{k1}, zmm10, zmm28
evex_20110:
  {evex} vunpcklps xmm0{k1}, xmm11, xmm3
evex_20111:
  {evex} vunpcklps xmm7{k1}, xmm18, xmm20
evex_20112:
  {evex} vunpcklps xmm8{k1}, xmm19, xmm27
evex_20113:
  {evex} vunpcklps xmm15{k1}, xmm26, xmm12
evex_20114:
  {evex} vunpcklps xmm16{k1}, xmm27, xmm19
evex_20115:
  {evex} vunpcklps xmm23{k1}, xmm2, xmm4
evex_20116:
  {evex} vunpcklps xmm24{k1}, xmm3, xmm11
evex_20117:
  {evex} vunpcklps xmm31{k1}, xmm10, xmm28
evex_20118:
  {evex} vunpcklps ymm0{k1}, ymm11, ymm3
evex_20119:
  {evex} vunpcklps ymm7{k1}, ymm18, ymm20
evex_20120:
  {evex} vunpcklps ymm8{k1}, ymm19, ymm27
evex_20121:
  {evex} vunpcklps ymm15{k1}, ymm26, ymm12
evex_20122:
  {evex} vunpcklps ymm16{k1}, ymm27, ymm19
evex_20123:
  {evex} vunpcklps ymm23{k1}, ymm2, ymm4
evex_20124:
  {evex} vunpcklps ymm24{k1}, ymm3, ymm11
evex_20125:
  {evex} vunpcklps ymm31{k1}, ymm10, ymm28
evex_20126:
  {evex} vunpcklps zmm0{k1}, zmm11, zmm3
evex_20127:
  {evex} vunpcklps zmm1{k1}, zmm12, zmm10
evex_20128:
  {evex} vunpcklps zmm2{k1}, zmm13, zmm17
evex_20129:
  {evex} vunpcklps zmm3{k1}, zmm14, zmm24
evex_20130:
  {evex} vunpcklps zmm4{k1}, zmm15, zmm31
evex_20131:
  {evex} vunpcklps zmm5{k1}, zmm16, zmm6
evex_20132:
  {evex} vunpcklps zmm6{k1}, zmm17, zmm13
evex_20133:
  {evex} vunpcklps zmm7{k1}, zmm18, zmm20
evex_20134:
  {evex} vunpcklps zmm8{k1}, zmm19, zmm27
evex_20135:
  {evex} vunpcklps zmm9{k1}, zmm20, zmm2
evex_20136:
  {evex} vunpcklps zmm10{k1}, zmm21, zmm9
evex_20137:
  {evex} vunpcklps zmm11{k1}, zmm22, zmm16
evex_20138:
  {evex} vunpcklps zmm12{k1}, zmm23, zmm23
evex_20139:
  {evex} vunpcklps zmm13{k1}, zmm24, zmm30
evex_20140:
  {evex} vunpcklps zmm14{k1}, zmm25, zmm5
evex_20141:
  {evex} vunpcklps zmm15{k1}, zmm26, zmm12
evex_20142:
  {evex} vunpcklps zmm16{k1}, zmm27, zmm19
evex_20143:
  {evex} vunpcklps zmm17{k1}, zmm28, zmm26
evex_20144:
  {evex} vunpcklps zmm18{k1}, zmm29, zmm1
evex_20145:
  {evex} vunpcklps zmm19{k1}, zmm30, zmm8
evex_20146:
  {evex} vunpcklps zmm20{k1}, zmm31, zmm15
evex_20147:
  {evex} vunpcklps zmm21{k1}, zmm0, zmm22
evex_20148:
  {evex} vunpcklps zmm22{k1}, zmm1, zmm29
evex_20149:
  {evex} vunpcklps zmm23{k1}, zmm2, zmm4
evex_20150:
  {evex} vunpcklps zmm24{k1}, zmm3, zmm11
evex_20151:
  {evex} vunpcklps zmm25{k1}, zmm4, zmm18
evex_20152:
  {evex} vunpcklps zmm26{k1}, zmm5, zmm25
evex_20153:
  {evex} vunpcklps zmm27{k1}, zmm6, zmm0
evex_20154:
  {evex} vunpcklps zmm28{k1}, zmm7, zmm7
evex_20155:
  {evex} vunpcklps zmm29{k1}, zmm8, zmm14
evex_20156:
  {evex} vunpcklps zmm30{k1}, zmm9, zmm21
evex_20157:
  {evex} vunpcklps zmm31{k1}, zmm10, zmm28
evex_20158:
  {evex} vunpcklpd xmm0{k1}, xmm11, xmm3
evex_20159:
  {evex} vunpcklpd xmm7{k1}, xmm18, xmm20
evex_20160:
  {evex} vunpcklpd xmm8{k1}, xmm19, xmm27
evex_20161:
  {evex} vunpcklpd xmm15{k1}, xmm26, xmm12
evex_20162:
  {evex} vunpcklpd xmm16{k1}, xmm27, xmm19
evex_20163:
  {evex} vunpcklpd xmm23{k1}, xmm2, xmm4
evex_20164:
  {evex} vunpcklpd xmm24{k1}, xmm3, xmm11
evex_20165:
  {evex} vunpcklpd xmm31{k1}, xmm10, xmm28
evex_20166:
  {evex} vunpcklpd ymm0{k1}, ymm11, ymm3
evex_20167:
  {evex} vunpcklpd ymm7{k1}, ymm18, ymm20
evex_20168:
  {evex} vunpcklpd ymm8{k1}, ymm19, ymm27
evex_20169:
  {evex} vunpcklpd ymm15{k1}, ymm26, ymm12
evex_20170:
  {evex} vunpcklpd ymm16{k1}, ymm27, ymm19
evex_20171:
  {evex} vunpcklpd ymm23{k1}, ymm2, ymm4
evex_20172:
  {evex} vunpcklpd ymm24{k1}, ymm3, ymm11
evex_20173:
  {evex} vunpcklpd ymm31{k1}, ymm10, ymm28
evex_20174:
  {evex} vunpcklpd zmm0{k1}, zmm11, zmm3
evex_20175:
  {evex} vunpcklpd zmm1{k1}, zmm12, zmm10
evex_20176:
  {evex} vunpcklpd zmm2{k1}, zmm13, zmm17
evex_20177:
  {evex} vunpcklpd zmm3{k1}, zmm14, zmm24
evex_20178:
  {evex} vunpcklpd zmm4{k1}, zmm15, zmm31
evex_20179:
  {evex} vunpcklpd zmm5{k1}, zmm16, zmm6
evex_20180:
  {evex} vunpcklpd zmm6{k1}, zmm17, zmm13
evex_20181:
  {evex} vunpcklpd zmm7{k1}, zmm18, zmm20
evex_20182:
  {evex} vunpcklpd zmm8{k1}, zmm19, zmm27
evex_20183:
  {evex} vunpcklpd zmm9{k1}, zmm20, zmm2
evex_20184:
  {evex} vunpcklpd zmm10{k1}, zmm21, zmm9
evex_20185:
  {evex} vunpcklpd zmm11{k1}, zmm22, zmm16
evex_20186:
  {evex} vunpcklpd zmm12{k1}, zmm23, zmm23
evex_20187:
  {evex} vunpcklpd zmm13{k1}, zmm24, zmm30
evex_20188:
  {evex} vunpcklpd zmm14{k1}, zmm25, zmm5
evex_20189:
  {evex} vunpcklpd zmm15{k1}, zmm26, zmm12
evex_20190:
  {evex} vunpcklpd zmm16{k1}, zmm27, zmm19
evex_20191:
  {evex} vunpcklpd zmm17{k1}, zmm28, zmm26
evex_20192:
  {evex} vunpcklpd zmm18{k1}, zmm29, zmm1
evex_20193:
  {evex} vunpcklpd zmm19{k1}, zmm30, zmm8
evex_20194:
  {evex} vunpcklpd zmm20{k1}, zmm31, zmm15
evex_20195:
  {evex} vunpcklpd zmm21{k1}, zmm0, zmm22
evex_20196:
  {evex} vunpcklpd zmm22{k1}, zmm1, zmm29
evex_20197:
  {evex} vunpcklpd zmm23{k1}, zmm2, zmm4
evex_20198:
  {evex} vunpcklpd zmm24{k1}, zmm3, zmm11
evex_20199:
  {evex} vunpcklpd zmm25{k1}, zmm4, zmm18
evex_20200:
  {evex} vunpcklpd zmm26{k1}, zmm5, zmm25
evex_20201:
  {evex} vunpcklpd zmm27{k1}, zmm6, zmm0
evex_20202:
  {evex} vunpcklpd zmm28{k1}, zmm7, zmm7
evex_20203:
  {evex} vunpcklpd zmm29{k1}, zmm8, zmm14
evex_20204:
  {evex} vunpcklpd zmm30{k1}, zmm9, zmm21
evex_20205:
  {evex} vunpcklpd zmm31{k1}, zmm10, zmm28
evex_20206:
  {evex} vunpckhps xmm0{k1}, xmm11, xmm3
evex_20207:
  {evex} vunpckhps xmm7{k1}, xmm18, xmm20
evex_20208:
  {evex} vunpckhps xmm8{k1}, xmm19, xmm27
evex_20209:
  {evex} vunpckhps xmm15{k1}, xmm26, xmm12
evex_20210:
  {evex} vunpckhps xmm16{k1}, xmm27, xmm19
evex_20211:
  {evex} vunpckhps xmm23{k1}, xmm2, xmm4
evex_20212:
  {evex} vunpckhps xmm24{k1}, xmm3, xmm11
evex_20213:
  {evex} vunpckhps xmm31{k1}, xmm10, xmm28
evex_20214:
  {evex} vunpckhps ymm0{k1}, ymm11, ymm3
evex_20215:
  {evex} vunpckhps ymm7{k1}, ymm18, ymm20
evex_20216:
  {evex} vunpckhps ymm8{k1}, ymm19, ymm27
evex_20217:
  {evex} vunpckhps ymm15{k1}, ymm26, ymm12
evex_20218:
  {evex} vunpckhps ymm16{k1}, ymm27, ymm19
evex_20219:
  {evex} vunpckhps ymm23{k1}, ymm2, ymm4
evex_20220:
  {evex} vunpckhps ymm24{k1}, ymm3, ymm11
evex_20221:
  {evex} vunpckhps ymm31{k1}, ymm10, ymm28
evex_20222:
  {evex} vunpckhps zmm0{k1}, zmm11, zmm3
evex_20223:
  {evex} vunpckhps zmm1{k1}, zmm12, zmm10
evex_20224:
  {evex} vunpckhps zmm2{k1}, zmm13, zmm17
evex_20225:
  {evex} vunpckhps zmm3{k1}, zmm14, zmm24
evex_20226:
  {evex} vunpckhps zmm4{k1}, zmm15, zmm31
evex_20227:
  {evex} vunpckhps zmm5{k1}, zmm16, zmm6
evex_20228:
  {evex} vunpckhps zmm6{k1}, zmm17, zmm13
evex_20229:
  {evex} vunpckhps zmm7{k1}, zmm18, zmm20
evex_20230:
  {evex} vunpckhps zmm8{k1}, zmm19, zmm27
evex_20231:
  {evex} vunpckhps zmm9{k1}, zmm20, zmm2
evex_20232:
  {evex} vunpckhps zmm10{k1}, zmm21, zmm9
evex_20233:
  {evex} vunpckhps zmm11{k1}, zmm22, zmm16
evex_20234:
  {evex} vunpckhps zmm12{k1}, zmm23, zmm23
evex_20235:
  {evex} vunpckhps zmm13{k1}, zmm24, zmm30
evex_20236:
  {evex} vunpckhps zmm14{k1}, zmm25, zmm5
evex_20237:
  {evex} vunpckhps zmm15{k1}, zmm26, zmm12
evex_20238:
  {evex} vunpckhps zmm16{k1}, zmm27, zmm19
evex_20239:
  {evex} vunpckhps zmm17{k1}, zmm28, zmm26
evex_20240:
  {evex} vunpckhps zmm18{k1}, zmm29, zmm1
evex_20241:
  {evex} vunpckhps zmm19{k1}, zmm30, zmm8
evex_20242:
  {evex} vunpckhps zmm20{k1}, zmm31, zmm15
evex_20243:
  {evex} vunpckhps zmm21{k1}, zmm0, zmm22
evex_20244:
  {evex} vunpckhps zmm22{k1}, zmm1, zmm29
evex_20245:
  {evex} vunpckhps zmm23{k1}, zmm2, zmm4
evex_20246:
  {evex} vunpckhps zmm24{k1}, zmm3, zmm11
evex_20247:
  {evex} vunpckhps zmm25{k1}, zmm4, zmm18
evex_20248:
  {evex} vunpckhps zmm26{k1}, zmm5, zmm25
evex_20249:
  {evex} vunpckhps zmm27{k1}, zmm6, zmm0
evex_20250:
  {evex} vunpckhps zmm28{k1}, zmm7, zmm7
evex_20251:
  {evex} vunpckhps zmm29{k1}, zmm8, zmm14
evex_20252:
  {evex} vunpckhps zmm30{k1}, zmm9, zmm21
evex_20253:
  {evex} vunpckhps zmm31{k1}, zmm10, zmm28
evex_20254:
  {evex} vunpckhpd xmm0{k1}, xmm11, xmm3
evex_20255:
  {evex} vunpckhpd xmm7{k1}, xmm18, xmm20
evex_20256:
  {evex} vunpckhpd xmm8{k1}, xmm19, xmm27
evex_20257:
  {evex} vunpckhpd xmm15{k1}, xmm26, xmm12
evex_20258:
  {evex} vunpckhpd xmm16{k1}, xmm27, xmm19
evex_20259:
  {evex} vunpckhpd xmm23{k1}, xmm2, xmm4
evex_20260:
  {evex} vunpckhpd xmm24{k1}, xmm3, xmm11
evex_20261:
  {evex} vunpckhpd xmm31{k1}, xmm10, xmm28
evex_20262:
  {evex} vunpckhpd ymm0{k1}, ymm11, ymm3
evex_20263:
  {evex} vunpckhpd ymm7{k1}, ymm18, ymm20
evex_20264:
  {evex} vunpckhpd ymm8{k1}, ymm19, ymm27
evex_20265:
  {evex} vunpckhpd ymm15{k1}, ymm26, ymm12
evex_20266:
  {evex} vunpckhpd ymm16{k1}, ymm27, ymm19
evex_20267:
  {evex} vunpckhpd ymm23{k1}, ymm2, ymm4
evex_20268:
  {evex} vunpckhpd ymm24{k1}, ymm3, ymm11
evex_20269:
  {evex} vunpckhpd ymm31{k1}, ymm10, ymm28
evex_20270:
  {evex} vunpckhpd zmm0{k1}, zmm11, zmm3
evex_20271:
  {evex} vunpckhpd zmm1{k1}, zmm12, zmm10
evex_20272:
  {evex} vunpckhpd zmm2{k1}, zmm13, zmm17
evex_20273:
  {evex} vunpckhpd zmm3{k1}, zmm14, zmm24
evex_20274:
  {evex} vunpckhpd zmm4{k1}, zmm15, zmm31
evex_20275:
  {evex} vunpckhpd zmm5{k1}, zmm16, zmm6
evex_20276:
  {evex} vunpckhpd zmm6{k1}, zmm17, zmm13
evex_20277:
  {evex} vunpckhpd zmm7{k1}, zmm18, zmm20
evex_20278:
  {evex} vunpckhpd zmm8{k1}, zmm19, zmm27
evex_20279:
  {evex} vunpckhpd zmm9{k1}, zmm20, zmm2
evex_20280:
  {evex} vunpckhpd zmm10{k1}, zmm21, zmm9
evex_20281:
  {evex} vunpckhpd zmm11{k1}, zmm22, zmm16
evex_20282:
  {evex} vunpckhpd zmm12{k1}, zmm23, zmm23
evex_20283:
  {evex} vunpckhpd zmm13{k1}, zmm24, zmm30
evex_20284:
  {evex} vunpckhpd zmm14{k1}, zmm25, zmm5
evex_20285:
  {evex} vunpckhpd zmm15{k1}, zmm26, zmm12
evex_20286:
  {evex} vunpckhpd zmm16{k1}, zmm27, zmm19
evex_20287:
  {evex} vunpckhpd zmm17{k1}, zmm28, zmm26
evex_20288:
  {evex} vunpckhpd zmm18{k1}, zmm29, zmm1
evex_20289:
  {evex} vunpckhpd zmm19{k1}, zmm30, zmm8
evex_20290:
  {evex} vunpckhpd zmm20{k1}, zmm31, zmm15
evex_20291:
  {evex} vunpckhpd zmm21{k1}, zmm0, zmm22
evex_20292:
  {evex} vunpckhpd zmm22{k1}, zmm1, zmm29
evex_20293:
  {evex} vunpckhpd zmm23{k1}, zmm2, zmm4
evex_20294:
  {evex} vunpckhpd zmm24{k1}, zmm3, zmm11
evex_20295:
  {evex} vunpckhpd zmm25{k1}, zmm4, zmm18
evex_20296:
  {evex} vunpckhpd zmm26{k1}, zmm5, zmm25
evex_20297:
  {evex} vunpckhpd zmm27{k1}, zmm6, zmm0
evex_20298:
  {evex} vunpckhpd zmm28{k1}, zmm7, zmm7
evex_20299:
  {evex} vunpckhpd zmm29{k1}, zmm8, zmm14
evex_20300:
  {evex} vunpckhpd zmm30{k1}, zmm9, zmm21
evex_20301:
  {evex} vunpckhpd zmm31{k1}, zmm10, zmm28
evex_20302:
  {evex} vpunpckldq xmm0{k1}, xmm11, xmm3
evex_20303:
  {evex} vpunpckldq xmm7{k1}, xmm18, xmm20
evex_20304:
  {evex} vpunpckldq xmm8{k1}, xmm19, xmm27
evex_20305:
  {evex} vpunpckldq xmm15{k1}, xmm26, xmm12
evex_20306:
  {evex} vpunpckldq xmm16{k1}, xmm27, xmm19
evex_20307:
  {evex} vpunpckldq xmm23{k1}, xmm2, xmm4
evex_20308:
  {evex} vpunpckldq xmm24{k1}, xmm3, xmm11
evex_20309:
  {evex} vpunpckldq xmm31{k1}, xmm10, xmm28
evex_20310:
  {evex} vpunpckldq ymm0{k1}, ymm11, ymm3
evex_20311:
  {evex} vpunpckldq ymm7{k1}, ymm18, ymm20
evex_20312:
  {evex} vpunpckldq ymm8{k1}, ymm19, ymm27
evex_20313:
  {evex} vpunpckldq ymm15{k1}, ymm26, ymm12
evex_20314:
  {evex} vpunpckldq ymm16{k1}, ymm27, ymm19
evex_20315:
  {evex} vpunpckldq ymm23{k1}, ymm2, ymm4
evex_20316:
  {evex} vpunpckldq ymm24{k1}, ymm3, ymm11
evex_20317:
  {evex} vpunpckldq ymm31{k1}, ymm10, ymm28
evex_20318:
  {evex} vpunpckldq zmm0{k1}, zmm11, zmm3
evex_20319:
  {evex} vpunpckldq zmm1{k1}, zmm12, zmm10
evex_20320:
  {evex} vpunpckldq zmm2{k1}, zmm13, zmm17
evex_20321:
  {evex} vpunpckldq zmm3{k1}, zmm14, zmm24
evex_20322:
  {evex} vpunpckldq zmm4{k1}, zmm15, zmm31
evex_20323:
  {evex} vpunpckldq zmm5{k1}, zmm16, zmm6
evex_20324:
  {evex} vpunpckldq zmm6{k1}, zmm17, zmm13
evex_20325:
  {evex} vpunpckldq zmm7{k1}, zmm18, zmm20
evex_20326:
  {evex} vpunpckldq zmm8{k1}, zmm19, zmm27
evex_20327:
  {evex} vpunpckldq zmm9{k1}, zmm20, zmm2
evex_20328:
  {evex} vpunpckldq zmm10{k1}, zmm21, zmm9
evex_20329:
  {evex} vpunpckldq zmm11{k1}, zmm22, zmm16
evex_20330:
  {evex} vpunpckldq zmm12{k1}, zmm23, zmm23
evex_20331:
  {evex} vpunpckldq zmm13{k1}, zmm24, zmm30
evex_20332:
  {evex} vpunpckldq zmm14{k1}, zmm25, zmm5
evex_20333:
  {evex} vpunpckldq zmm15{k1}, zmm26, zmm12
evex_20334:
  {evex} vpunpckldq zmm16{k1}, zmm27, zmm19
evex_20335:
  {evex} vpunpckldq zmm17{k1}, zmm28, zmm26
evex_20336:
  {evex} vpunpckldq zmm18{k1}, zmm29, zmm1
evex_20337:
  {evex} vpunpckldq zmm19{k1}, zmm30, zmm8
evex_20338:
  {evex} vpunpckldq zmm20{k1}, zmm31, zmm15
evex_20339:
  {evex} vpunpckldq zmm21{k1}, zmm0, zmm22
evex_20340:
  {evex} vpunpckldq zmm22{k1}, zmm1, zmm29
evex_20341:
  {evex} vpunpckldq zmm23{k1}, zmm2, zmm4
evex_20342:
  {evex} vpunpckldq zmm24{k1}, zmm3, zmm11
evex_20343:
  {evex} vpunpckldq zmm25{k1}, zmm4, zmm18
evex_20344:
  {evex} vpunpckldq zmm26{k1}, zmm5, zmm25
evex_20345:
  {evex} vpunpckldq zmm27{k1}, zmm6, zmm0
evex_20346:
  {evex} vpunpckldq zmm28{k1}, zmm7, zmm7
evex_20347:
  {evex} vpunpckldq zmm29{k1}, zmm8, zmm14
evex_20348:
  {evex} vpunpckldq zmm30{k1}, zmm9, zmm21
evex_20349:
  {evex} vpunpckldq zmm31{k1}, zmm10, zmm28
evex_20350:
  {evex} vpunpcklqdq xmm0{k1}, xmm11, xmm3
evex_20351:
  {evex} vpunpcklqdq xmm7{k1}, xmm18, xmm20
evex_20352:
  {evex} vpunpcklqdq xmm8{k1}, xmm19, xmm27
evex_20353:
  {evex} vpunpcklqdq xmm15{k1}, xmm26, xmm12
evex_20354:
  {evex} vpunpcklqdq xmm16{k1}, xmm27, xmm19
evex_20355:
  {evex} vpunpcklqdq xmm23{k1}, xmm2, xmm4
evex_20356:
  {evex} vpunpcklqdq xmm24{k1}, xmm3, xmm11
evex_20357:
  {evex} vpunpcklqdq xmm31{k1}, xmm10, xmm28
evex_20358:
  {evex} vpunpcklqdq ymm0{k1}, ymm11, ymm3
evex_20359:
  {evex} vpunpcklqdq ymm7{k1}, ymm18, ymm20
evex_20360:
  {evex} vpunpcklqdq ymm8{k1}, ymm19, ymm27
evex_20361:
  {evex} vpunpcklqdq ymm15{k1}, ymm26, ymm12
evex_20362:
  {evex} vpunpcklqdq ymm16{k1}, ymm27, ymm19
evex_20363:
  {evex} vpunpcklqdq ymm23{k1}, ymm2, ymm4
evex_20364:
  {evex} vpunpcklqdq ymm24{k1}, ymm3, ymm11
evex_20365:
  {evex} vpunpcklqdq ymm31{k1}, ymm10, ymm28
evex_20366:
  {evex} vpunpcklqdq zmm0{k1}, zmm11, zmm3
evex_20367:
  {evex} vpunpcklqdq zmm1{k1}, zmm12, zmm10
evex_20368:
  {evex} vpunpcklqdq zmm2{k1}, zmm13, zmm17
evex_20369:
  {evex} vpunpcklqdq zmm3{k1}, zmm14, zmm24
evex_20370:
  {evex} vpunpcklqdq zmm4{k1}, zmm15, zmm31
evex_20371:
  {evex} vpunpcklqdq zmm5{k1}, zmm16, zmm6
evex_20372:
  {evex} vpunpcklqdq zmm6{k1}, zmm17, zmm13
evex_20373:
  {evex} vpunpcklqdq zmm7{k1}, zmm18, zmm20
evex_20374:
  {evex} vpunpcklqdq zmm8{k1}, zmm19, zmm27
evex_20375:
  {evex} vpunpcklqdq zmm9{k1}, zmm20, zmm2
evex_20376:
  {evex} vpunpcklqdq zmm10{k1}, zmm21, zmm9
evex_20377:
  {evex} vpunpcklqdq zmm11{k1}, zmm22, zmm16
evex_20378:
  {evex} vpunpcklqdq zmm12{k1}, zmm23, zmm23
evex_20379:
  {evex} vpunpcklqdq zmm13{k1}, zmm24, zmm30
evex_20380:
  {evex} vpunpcklqdq zmm14{k1}, zmm25, zmm5
evex_20381:
  {evex} vpunpcklqdq zmm15{k1}, zmm26, zmm12
evex_20382:
  {evex} vpunpcklqdq zmm16{k1}, zmm27, zmm19
evex_20383:
  {evex} vpunpcklqdq zmm17{k1}, zmm28, zmm26
evex_20384:
  {evex} vpunpcklqdq zmm18{k1}, zmm29, zmm1
evex_20385:
  {evex} vpunpcklqdq zmm19{k1}, zmm30, zmm8
evex_20386:
  {evex} vpunpcklqdq zmm20{k1}, zmm31, zmm15
evex_20387:
  {evex} vpunpcklqdq zmm21{k1}, zmm0, zmm22
evex_20388:
  {evex} vpunpcklqdq zmm22{k1}, zmm1, zmm29
evex_20389:
  {evex} vpunpcklqdq zmm23{k1}, zmm2, zmm4
evex_20390:
  {evex} vpunpcklqdq zmm24{k1}, zmm3, zmm11
evex_20391:
  {evex} vpunpcklqdq zmm25{k1}, zmm4, zmm18
evex_20392:
  {evex} vpunpcklqdq zmm26{k1}, zmm5, zmm25
evex_20393:
  {evex} vpunpcklqdq zmm27{k1}, zmm6, zmm0
evex_20394:
  {evex} vpunpcklqdq zmm28{k1}, zmm7, zmm7
evex_20395:
  {evex} vpunpcklqdq zmm29{k1}, zmm8, zmm14
evex_20396:
  {evex} vpunpcklqdq zmm30{k1}, zmm9, zmm21
evex_20397:
  {evex} vpunpcklqdq zmm31{k1}, zmm10, zmm28
evex_20398:
  {evex} vpunpckhdq xmm0{k1}, xmm11, xmm3
evex_20399:
  {evex} vpunpckhdq xmm7{k1}, xmm18, xmm20
evex_20400:
  {evex} vpunpckhdq xmm8{k1}, xmm19, xmm27
evex_20401:
  {evex} vpunpckhdq xmm15{k1}, xmm26, xmm12
evex_20402:
  {evex} vpunpckhdq xmm16{k1}, xmm27, xmm19
evex_20403:
  {evex} vpunpckhdq xmm23{k1}, xmm2, xmm4
evex_20404:
  {evex} vpunpckhdq xmm24{k1}, xmm3, xmm11
evex_20405:
  {evex} vpunpckhdq xmm31{k1}, xmm10, xmm28
evex_20406:
  {evex} vpunpckhdq ymm0{k1}, ymm11, ymm3
evex_20407:
  {evex} vpunpckhdq ymm7{k1}, ymm18, ymm20
evex_20408:
  {evex} vpunpckhdq ymm8{k1}, ymm19, ymm27
evex_20409:
  {evex} vpunpckhdq ymm15{k1}, ymm26, ymm12
evex_20410:
  {evex} vpunpckhdq ymm16{k1}, ymm27, ymm19
evex_20411:
  {evex} vpunpckhdq ymm23{k1}, ymm2, ymm4
evex_20412:
  {evex} vpunpckhdq ymm24{k1}, ymm3, ymm11
evex_20413:
  {evex} vpunpckhdq ymm31{k1}, ymm10, ymm28
evex_20414:
  {evex} vpunpckhdq zmm0{k1}, zmm11, zmm3
evex_20415:
  {evex} vpunpckhdq zmm1{k1}, zmm12, zmm10
evex_20416:
  {evex} vpunpckhdq zmm2{k1}, zmm13, zmm17
evex_20417:
  {evex} vpunpckhdq zmm3{k1}, zmm14, zmm24
evex_20418:
  {evex} vpunpckhdq zmm4{k1}, zmm15, zmm31
evex_20419:
  {evex} vpunpckhdq zmm5{k1}, zmm16, zmm6
evex_20420:
  {evex} vpunpckhdq zmm6{k1}, zmm17, zmm13
evex_20421:
  {evex} vpunpckhdq zmm7{k1}, zmm18, zmm20
evex_20422:
  {evex} vpunpckhdq zmm8{k1}, zmm19, zmm27
evex_20423:
  {evex} vpunpckhdq zmm9{k1}, zmm20, zmm2
evex_20424:
  {evex} vpunpckhdq zmm10{k1}, zmm21, zmm9
evex_20425:
  {evex} vpunpckhdq zmm11{k1}, zmm22, zmm16
evex_20426:
  {evex} vpunpckhdq zmm12{k1}, zmm23, zmm23
evex_20427:
  {evex} vpunpckhdq zmm13{k1}, zmm24, zmm30
evex_20428:
  {evex} vpunpckhdq zmm14{k1}, zmm25, zmm5
evex_20429:
  {evex} vpunpckhdq zmm15{k1}, zmm26, zmm12
evex_20430:
  {evex} vpunpckhdq zmm16{k1}, zmm27, zmm19
evex_20431:
  {evex} vpunpckhdq zmm17{k1}, zmm28, zmm26
evex_20432:
  {evex} vpunpckhdq zmm18{k1}, zmm29, zmm1
evex_20433:
  {evex} vpunpckhdq zmm19{k1}, zmm30, zmm8
evex_20434:
  {evex} vpunpckhdq zmm20{k1}, zmm31, zmm15
evex_20435:
  {evex} vpunpckhdq zmm21{k1}, zmm0, zmm22
evex_20436:
  {evex} vpunpckhdq zmm22{k1}, zmm1, zmm29
evex_20437:
  {evex} vpunpckhdq zmm23{k1}, zmm2, zmm4
evex_20438:
  {evex} vpunpckhdq zmm24{k1}, zmm3, zmm11
evex_20439:
  {evex} vpunpckhdq zmm25{k1}, zmm4, zmm18
evex_20440:
  {evex} vpunpckhdq zmm26{k1}, zmm5, zmm25
evex_20441:
  {evex} vpunpckhdq zmm27{k1}, zmm6, zmm0
evex_20442:
  {evex} vpunpckhdq zmm28{k1}, zmm7, zmm7
evex_20443:
  {evex} vpunpckhdq zmm29{k1}, zmm8, zmm14
evex_20444:
  {evex} vpunpckhdq zmm30{k1}, zmm9, zmm21
evex_20445:
  {evex} vpunpckhdq zmm31{k1}, zmm10, zmm28
evex_20446:
  {evex} vpunpckhqdq xmm0{k1}, xmm11, xmm3
evex_20447:
  {evex} vpunpckhqdq xmm7{k1}, xmm18, xmm20
evex_20448:
  {evex} vpunpckhqdq xmm8{k1}, xmm19, xmm27
evex_20449:
  {evex} vpunpckhqdq xmm15{k1}, xmm26, xmm12
evex_20450:
  {evex} vpunpckhqdq xmm16{k1}, xmm27, xmm19
evex_20451:
  {evex} vpunpckhqdq xmm23{k1}, xmm2, xmm4
evex_20452:
  {evex} vpunpckhqdq xmm24{k1}, xmm3, xmm11
evex_20453:
  {evex} vpunpckhqdq xmm31{k1}, xmm10, xmm28
evex_20454:
  {evex} vpunpckhqdq ymm0{k1}, ymm11, ymm3
evex_20455:
  {evex} vpunpckhqdq ymm7{k1}, ymm18, ymm20
evex_20456:
  {evex} vpunpckhqdq ymm8{k1}, ymm19, ymm27
evex_20457:
  {evex} vpunpckhqdq ymm15{k1}, ymm26, ymm12
evex_20458:
  {evex} vpunpckhqdq ymm16{k1}, ymm27, ymm19
evex_20459:
  {evex} vpunpckhqdq ymm23{k1}, ymm2, ymm4
evex_20460:
  {evex} vpunpckhqdq ymm24{k1}, ymm3, ymm11
evex_20461:
  {evex} vpunpckhqdq ymm31{k1}, ymm10, ymm28
evex_20462:
  {evex} vpunpckhqdq zmm0{k1}, zmm11, zmm3
evex_20463:
  {evex} vpunpckhqdq zmm1{k1}, zmm12, zmm10
evex_20464:
  {evex} vpunpckhqdq zmm2{k1}, zmm13, zmm17
evex_20465:
  {evex} vpunpckhqdq zmm3{k1}, zmm14, zmm24
evex_20466:
  {evex} vpunpckhqdq zmm4{k1}, zmm15, zmm31
evex_20467:
  {evex} vpunpckhqdq zmm5{k1}, zmm16, zmm6
evex_20468:
  {evex} vpunpckhqdq zmm6{k1}, zmm17, zmm13
evex_20469:
  {evex} vpunpckhqdq zmm7{k1}, zmm18, zmm20
evex_20470:
  {evex} vpunpckhqdq zmm8{k1}, zmm19, zmm27
evex_20471:
  {evex} vpunpckhqdq zmm9{k1}, zmm20, zmm2
evex_20472:
  {evex} vpunpckhqdq zmm10{k1}, zmm21, zmm9
evex_20473:
  {evex} vpunpckhqdq zmm11{k1}, zmm22, zmm16
evex_20474:
  {evex} vpunpckhqdq zmm12{k1}, zmm23, zmm23
evex_20475:
  {evex} vpunpckhqdq zmm13{k1}, zmm24, zmm30
evex_20476:
  {evex} vpunpckhqdq zmm14{k1}, zmm25, zmm5
evex_20477:
  {evex} vpunpckhqdq zmm15{k1}, zmm26, zmm12
evex_20478:
  {evex} vpunpckhqdq zmm16{k1}, zmm27, zmm19
evex_20479:
  {evex} vpunpckhqdq zmm17{k1}, zmm28, zmm26
evex_20480:
  {evex} vpunpckhqdq zmm18{k1}, zmm29, zmm1
evex_20481:
  {evex} vpunpckhqdq zmm19{k1}, zmm30, zmm8
evex_20482:
  {evex} vpunpckhqdq zmm20{k1}, zmm31, zmm15
evex_20483:
  {evex} vpunpckhqdq zmm21{k1}, zmm0, zmm22
evex_20484:
  {evex} vpunpckhqdq zmm22{k1}, zmm1, zmm29
evex_20485:
  {evex} vpunpckhqdq zmm23{k1}, zmm2, zmm4
evex_20486:
  {evex} vpunpckhqdq zmm24{k1}, zmm3, zmm11
evex_20487:
  {evex} vpunpckhqdq zmm25{k1}, zmm4, zmm18
evex_20488:
  {evex} vpunpckhqdq zmm26{k1}, zmm5, zmm25
evex_20489:
  {evex} vpunpckhqdq zmm27{k1}, zmm6, zmm0
evex_20490:
  {evex} vpunpckhqdq zmm28{k1}, zmm7, zmm7
evex_20491:
  {evex} vpunpckhqdq zmm29{k1}, zmm8, zmm14
evex_20492:
  {evex} vpunpckhqdq zmm30{k1}, zmm9, zmm21
evex_20493:
  {evex} vpunpckhqdq zmm31{k1}, zmm10, zmm28
evex_20494:
  {evex} vpermi2d xmm17{k1}, xmm18, xmm31
evex_20495:
  {evex} vpermi2d xmm17{k1}{z}, xmm18, xmm31
evex_20496:
  {evex} vpermi2d xmm17{k2}, xmm18, xmm31
evex_20497:
  {evex} vpermi2d xmm17{k2}{z}, xmm18, xmm31
evex_20498:
  {evex} vpermi2d xmm17{k3}, xmm18, xmm31
evex_20499:
  {evex} vpermi2d xmm17{k3}{z}, xmm18, xmm31
evex_20500:
  {evex} vpermi2d xmm17{k4}, xmm18, xmm31
evex_20501:
  {evex} vpermi2d xmm17{k4}{z}, xmm18, xmm31
evex_20502:
  {evex} vpermi2d xmm17{k5}, xmm18, xmm31
evex_20503:
  {evex} vpermi2d xmm17{k5}{z}, xmm18, xmm31
evex_20504:
  {evex} vpermi2d xmm17{k6}, xmm18, xmm31
evex_20505:
  {evex} vpermi2d xmm17{k6}{z}, xmm18, xmm31
evex_20506:
  {evex} vpermi2d xmm17{k7}, xmm18, xmm31
evex_20507:
  {evex} vpermi2d xmm17{k7}{z}, xmm18, xmm31
evex_20508:
  {evex} vpermi2d xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
evex_20509:
  {evex} vpermi2d xmm17{k1}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_20510:
  {evex} vpermi2d xmm17{k2}, xmm18, xmmword ptr [r13+r12*4+64]
evex_20511:
  {evex} vpermi2d xmm17{k2}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_20512:
  {evex} vpermi2d xmm17{k3}, xmm18, xmmword ptr [r13+r12*4+64]
evex_20513:
  {evex} vpermi2d xmm17{k3}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_20514:
  {evex} vpermi2d xmm17{k4}, xmm18, xmmword ptr [r13+r12*4+64]
evex_20515:
  {evex} vpermi2d xmm17{k4}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_20516:
  {evex} vpermi2d xmm17{k5}, xmm18, xmmword ptr [r13+r12*4+64]
evex_20517:
  {evex} vpermi2d xmm17{k5}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_20518:
  {evex} vpermi2d xmm17{k6}, xmm18, xmmword ptr [r13+r12*4+64]
evex_20519:
  {evex} vpermi2d xmm17{k6}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_20520:
  {evex} vpermi2d xmm17{k7}, xmm18, xmmword ptr [r13+r12*4+64]
evex_20521:
  {evex} vpermi2d xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_20522:
  {evex} vpermi2d xmm17{k1}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_20523:
  {evex} vpermi2d xmm17{k1}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_20524:
  {evex} vpermi2d xmm17{k2}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_20525:
  {evex} vpermi2d xmm17{k2}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_20526:
  {evex} vpermi2d xmm17{k3}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_20527:
  {evex} vpermi2d xmm17{k3}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_20528:
  {evex} vpermi2d xmm17{k4}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_20529:
  {evex} vpermi2d xmm17{k4}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_20530:
  {evex} vpermi2d xmm17{k5}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_20531:
  {evex} vpermi2d xmm17{k5}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_20532:
  {evex} vpermi2d xmm17{k6}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_20533:
  {evex} vpermi2d xmm17{k6}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_20534:
  {evex} vpermi2d xmm17{k7}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_20535:
  {evex} vpermi2d xmm17{k7}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_20536:
  {evex} vpermi2d ymm17{k1}, ymm18, ymm31
evex_20537:
  {evex} vpermi2d ymm17{k1}{z}, ymm18, ymm31
evex_20538:
  {evex} vpermi2d ymm17{k2}, ymm18, ymm31
evex_20539:
  {evex} vpermi2d ymm17{k2}{z}, ymm18, ymm31
evex_20540:
  {evex} vpermi2d ymm17{k3}, ymm18, ymm31
evex_20541:
  {evex} vpermi2d ymm17{k3}{z}, ymm18, ymm31
evex_20542:
  {evex} vpermi2d ymm17{k4}, ymm18, ymm31
evex_20543:
  {evex} vpermi2d ymm17{k4}{z}, ymm18, ymm31
evex_20544:
  {evex} vpermi2d ymm17{k5}, ymm18, ymm31
evex_20545:
  {evex} vpermi2d ymm17{k5}{z}, ymm18, ymm31
evex_20546:
  {evex} vpermi2d ymm17{k6}, ymm18, ymm31
evex_20547:
  {evex} vpermi2d ymm17{k6}{z}, ymm18, ymm31
evex_20548:
  {evex} vpermi2d ymm17{k7}, ymm18, ymm31
evex_20549:
  {evex} vpermi2d ymm17{k7}{z}, ymm18, ymm31
evex_20550:
  {evex} vpermi2d ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
evex_20551:
  {evex} vpermi2d ymm17{k1}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_20552:
  {evex} vpermi2d ymm17{k2}, ymm18, ymmword ptr [r13+r12*4+64]
evex_20553:
  {evex} vpermi2d ymm17{k2}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_20554:
  {evex} vpermi2d ymm17{k3}, ymm18, ymmword ptr [r13+r12*4+64]
evex_20555:
  {evex} vpermi2d ymm17{k3}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_20556:
  {evex} vpermi2d ymm17{k4}, ymm18, ymmword ptr [r13+r12*4+64]
evex_20557:
  {evex} vpermi2d ymm17{k4}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_20558:
  {evex} vpermi2d ymm17{k5}, ymm18, ymmword ptr [r13+r12*4+64]
evex_20559:
  {evex} vpermi2d ymm17{k5}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_20560:
  {evex} vpermi2d ymm17{k6}, ymm18, ymmword ptr [r13+r12*4+64]
evex_20561:
  {evex} vpermi2d ymm17{k6}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_20562:
  {evex} vpermi2d ymm17{k7}, ymm18, ymmword ptr [r13+r12*4+64]
evex_20563:
  {evex} vpermi2d ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_20564:
  {evex} vpermi2d ymm17{k1}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_20565:
  {evex} vpermi2d ymm17{k1}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_20566:
  {evex} vpermi2d ymm17{k2}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_20567:
  {evex} vpermi2d ymm17{k2}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_20568:
  {evex} vpermi2d ymm17{k3}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_20569:
  {evex} vpermi2d ymm17{k3}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_20570:
  {evex} vpermi2d ymm17{k4}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_20571:
  {evex} vpermi2d ymm17{k4}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_20572:
  {evex} vpermi2d ymm17{k5}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_20573:
  {evex} vpermi2d ymm17{k5}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_20574:
  {evex} vpermi2d ymm17{k6}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_20575:
  {evex} vpermi2d ymm17{k6}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_20576:
  {evex} vpermi2d ymm17{k7}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_20577:
  {evex} vpermi2d ymm17{k7}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_20578:
  {evex} vpermi2d zmm17{k1}, zmm18, zmm31
evex_20579:
  {evex} vpermi2d zmm17{k1}{z}, zmm18, zmm31
evex_20580:
  {evex} vpermi2d zmm17{k2}, zmm18, zmm31
evex_20581:
  {evex} vpermi2d zmm17{k2}{z}, zmm18, zmm31
evex_20582:
  {evex} vpermi2d zmm17{k3}, zmm18, zmm31
evex_20583:
  {evex} vpermi2d zmm17{k3}{z}, zmm18, zmm31
evex_20584:
  {evex} vpermi2d zmm17{k4}, zmm18, zmm31
evex_20585:
  {evex} vpermi2d zmm17{k4}{z}, zmm18, zmm31
evex_20586:
  {evex} vpermi2d zmm17{k5}, zmm18, zmm31
evex_20587:
  {evex} vpermi2d zmm17{k5}{z}, zmm18, zmm31
evex_20588:
  {evex} vpermi2d zmm17{k6}, zmm18, zmm31
evex_20589:
  {evex} vpermi2d zmm17{k6}{z}, zmm18, zmm31
evex_20590:
  {evex} vpermi2d zmm17{k7}, zmm18, zmm31
evex_20591:
  {evex} vpermi2d zmm17{k7}{z}, zmm18, zmm31
evex_20592:
  {evex} vpermi2d zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
evex_20593:
  {evex} vpermi2d zmm17{k1}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_20594:
  {evex} vpermi2d zmm17{k2}, zmm18, zmmword ptr [r13+r12*4+64]
evex_20595:
  {evex} vpermi2d zmm17{k2}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_20596:
  {evex} vpermi2d zmm17{k3}, zmm18, zmmword ptr [r13+r12*4+64]
evex_20597:
  {evex} vpermi2d zmm17{k3}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_20598:
  {evex} vpermi2d zmm17{k4}, zmm18, zmmword ptr [r13+r12*4+64]
evex_20599:
  {evex} vpermi2d zmm17{k4}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_20600:
  {evex} vpermi2d zmm17{k5}, zmm18, zmmword ptr [r13+r12*4+64]
evex_20601:
  {evex} vpermi2d zmm17{k5}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_20602:
  {evex} vpermi2d zmm17{k6}, zmm18, zmmword ptr [r13+r12*4+64]
evex_20603:
  {evex} vpermi2d zmm17{k6}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_20604:
  {evex} vpermi2d zmm17{k7}, zmm18, zmmword ptr [r13+r12*4+64]
evex_20605:
  {evex} vpermi2d zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_20606:
  {evex} vpermi2d zmm17{k1}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_20607:
  {evex} vpermi2d zmm17{k1}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_20608:
  {evex} vpermi2d zmm17{k2}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_20609:
  {evex} vpermi2d zmm17{k2}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_20610:
  {evex} vpermi2d zmm17{k3}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_20611:
  {evex} vpermi2d zmm17{k3}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_20612:
  {evex} vpermi2d zmm17{k4}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_20613:
  {evex} vpermi2d zmm17{k4}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_20614:
  {evex} vpermi2d zmm17{k5}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_20615:
  {evex} vpermi2d zmm17{k5}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_20616:
  {evex} vpermi2d zmm17{k6}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_20617:
  {evex} vpermi2d zmm17{k6}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_20618:
  {evex} vpermi2d zmm17{k7}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_20619:
  {evex} vpermi2d zmm17{k7}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_20620:
  {evex} vpermi2q xmm17{k1}, xmm18, xmm31
evex_20621:
  {evex} vpermi2q xmm17{k1}{z}, xmm18, xmm31
evex_20622:
  {evex} vpermi2q xmm17{k2}, xmm18, xmm31
evex_20623:
  {evex} vpermi2q xmm17{k2}{z}, xmm18, xmm31
evex_20624:
  {evex} vpermi2q xmm17{k3}, xmm18, xmm31
evex_20625:
  {evex} vpermi2q xmm17{k3}{z}, xmm18, xmm31
evex_20626:
  {evex} vpermi2q xmm17{k4}, xmm18, xmm31
evex_20627:
  {evex} vpermi2q xmm17{k4}{z}, xmm18, xmm31
evex_20628:
  {evex} vpermi2q xmm17{k5}, xmm18, xmm31
evex_20629:
  {evex} vpermi2q xmm17{k5}{z}, xmm18, xmm31
evex_20630:
  {evex} vpermi2q xmm17{k6}, xmm18, xmm31
evex_20631:
  {evex} vpermi2q xmm17{k6}{z}, xmm18, xmm31
evex_20632:
  {evex} vpermi2q xmm17{k7}, xmm18, xmm31
evex_20633:
  {evex} vpermi2q xmm17{k7}{z}, xmm18, xmm31
evex_20634:
  {evex} vpermi2q xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
evex_20635:
  {evex} vpermi2q xmm17{k1}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_20636:
  {evex} vpermi2q xmm17{k2}, xmm18, xmmword ptr [r13+r12*4+64]
evex_20637:
  {evex} vpermi2q xmm17{k2}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_20638:
  {evex} vpermi2q xmm17{k3}, xmm18, xmmword ptr [r13+r12*4+64]
evex_20639:
  {evex} vpermi2q xmm17{k3}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_20640:
  {evex} vpermi2q xmm17{k4}, xmm18, xmmword ptr [r13+r12*4+64]
evex_20641:
  {evex} vpermi2q xmm17{k4}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_20642:
  {evex} vpermi2q xmm17{k5}, xmm18, xmmword ptr [r13+r12*4+64]
evex_20643:
  {evex} vpermi2q xmm17{k5}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_20644:
  {evex} vpermi2q xmm17{k6}, xmm18, xmmword ptr [r13+r12*4+64]
evex_20645:
  {evex} vpermi2q xmm17{k6}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_20646:
  {evex} vpermi2q xmm17{k7}, xmm18, xmmword ptr [r13+r12*4+64]
evex_20647:
  {evex} vpermi2q xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_20648:
  {evex} vpermi2q xmm17{k1}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_20649:
  {evex} vpermi2q xmm17{k1}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_20650:
  {evex} vpermi2q xmm17{k2}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_20651:
  {evex} vpermi2q xmm17{k2}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_20652:
  {evex} vpermi2q xmm17{k3}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_20653:
  {evex} vpermi2q xmm17{k3}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_20654:
  {evex} vpermi2q xmm17{k4}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_20655:
  {evex} vpermi2q xmm17{k4}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_20656:
  {evex} vpermi2q xmm17{k5}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_20657:
  {evex} vpermi2q xmm17{k5}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_20658:
  {evex} vpermi2q xmm17{k6}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_20659:
  {evex} vpermi2q xmm17{k6}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_20660:
  {evex} vpermi2q xmm17{k7}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_20661:
  {evex} vpermi2q xmm17{k7}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_20662:
  {evex} vpermi2q ymm17{k1}, ymm18, ymm31
evex_20663:
  {evex} vpermi2q ymm17{k1}{z}, ymm18, ymm31
evex_20664:
  {evex} vpermi2q ymm17{k2}, ymm18, ymm31
evex_20665:
  {evex} vpermi2q ymm17{k2}{z}, ymm18, ymm31
evex_20666:
  {evex} vpermi2q ymm17{k3}, ymm18, ymm31
evex_20667:
  {evex} vpermi2q ymm17{k3}{z}, ymm18, ymm31
evex_20668:
  {evex} vpermi2q ymm17{k4}, ymm18, ymm31
evex_20669:
  {evex} vpermi2q ymm17{k4}{z}, ymm18, ymm31
evex_20670:
  {evex} vpermi2q ymm17{k5}, ymm18, ymm31
evex_20671:
  {evex} vpermi2q ymm17{k5}{z}, ymm18, ymm31
evex_20672:
  {evex} vpermi2q ymm17{k6}, ymm18, ymm31
evex_20673:
  {evex} vpermi2q ymm17{k6}{z}, ymm18, ymm31
evex_20674:
  {evex} vpermi2q ymm17{k7}, ymm18, ymm31
evex_20675:
  {evex} vpermi2q ymm17{k7}{z}, ymm18, ymm31
evex_20676:
  {evex} vpermi2q ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
evex_20677:
  {evex} vpermi2q ymm17{k1}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_20678:
  {evex} vpermi2q ymm17{k2}, ymm18, ymmword ptr [r13+r12*4+64]
evex_20679:
  {evex} vpermi2q ymm17{k2}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_20680:
  {evex} vpermi2q ymm17{k3}, ymm18, ymmword ptr [r13+r12*4+64]
evex_20681:
  {evex} vpermi2q ymm17{k3}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_20682:
  {evex} vpermi2q ymm17{k4}, ymm18, ymmword ptr [r13+r12*4+64]
evex_20683:
  {evex} vpermi2q ymm17{k4}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_20684:
  {evex} vpermi2q ymm17{k5}, ymm18, ymmword ptr [r13+r12*4+64]
evex_20685:
  {evex} vpermi2q ymm17{k5}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_20686:
  {evex} vpermi2q ymm17{k6}, ymm18, ymmword ptr [r13+r12*4+64]
evex_20687:
  {evex} vpermi2q ymm17{k6}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_20688:
  {evex} vpermi2q ymm17{k7}, ymm18, ymmword ptr [r13+r12*4+64]
evex_20689:
  {evex} vpermi2q ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_20690:
  {evex} vpermi2q ymm17{k1}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_20691:
  {evex} vpermi2q ymm17{k1}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_20692:
  {evex} vpermi2q ymm17{k2}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_20693:
  {evex} vpermi2q ymm17{k2}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_20694:
  {evex} vpermi2q ymm17{k3}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_20695:
  {evex} vpermi2q ymm17{k3}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_20696:
  {evex} vpermi2q ymm17{k4}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_20697:
  {evex} vpermi2q ymm17{k4}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_20698:
  {evex} vpermi2q ymm17{k5}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_20699:
  {evex} vpermi2q ymm17{k5}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_20700:
  {evex} vpermi2q ymm17{k6}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_20701:
  {evex} vpermi2q ymm17{k6}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_20702:
  {evex} vpermi2q ymm17{k7}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_20703:
  {evex} vpermi2q ymm17{k7}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_20704:
  {evex} vpermi2q zmm17{k1}, zmm18, zmm31
evex_20705:
  {evex} vpermi2q zmm17{k1}{z}, zmm18, zmm31
evex_20706:
  {evex} vpermi2q zmm17{k2}, zmm18, zmm31
evex_20707:
  {evex} vpermi2q zmm17{k2}{z}, zmm18, zmm31
evex_20708:
  {evex} vpermi2q zmm17{k3}, zmm18, zmm31
evex_20709:
  {evex} vpermi2q zmm17{k3}{z}, zmm18, zmm31
evex_20710:
  {evex} vpermi2q zmm17{k4}, zmm18, zmm31
evex_20711:
  {evex} vpermi2q zmm17{k4}{z}, zmm18, zmm31
evex_20712:
  {evex} vpermi2q zmm17{k5}, zmm18, zmm31
evex_20713:
  {evex} vpermi2q zmm17{k5}{z}, zmm18, zmm31
evex_20714:
  {evex} vpermi2q zmm17{k6}, zmm18, zmm31
evex_20715:
  {evex} vpermi2q zmm17{k6}{z}, zmm18, zmm31
evex_20716:
  {evex} vpermi2q zmm17{k7}, zmm18, zmm31
evex_20717:
  {evex} vpermi2q zmm17{k7}{z}, zmm18, zmm31
evex_20718:
  {evex} vpermi2q zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
evex_20719:
  {evex} vpermi2q zmm17{k1}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_20720:
  {evex} vpermi2q zmm17{k2}, zmm18, zmmword ptr [r13+r12*4+64]
evex_20721:
  {evex} vpermi2q zmm17{k2}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_20722:
  {evex} vpermi2q zmm17{k3}, zmm18, zmmword ptr [r13+r12*4+64]
evex_20723:
  {evex} vpermi2q zmm17{k3}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_20724:
  {evex} vpermi2q zmm17{k4}, zmm18, zmmword ptr [r13+r12*4+64]
evex_20725:
  {evex} vpermi2q zmm17{k4}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_20726:
  {evex} vpermi2q zmm17{k5}, zmm18, zmmword ptr [r13+r12*4+64]
evex_20727:
  {evex} vpermi2q zmm17{k5}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_20728:
  {evex} vpermi2q zmm17{k6}, zmm18, zmmword ptr [r13+r12*4+64]
evex_20729:
  {evex} vpermi2q zmm17{k6}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_20730:
  {evex} vpermi2q zmm17{k7}, zmm18, zmmword ptr [r13+r12*4+64]
evex_20731:
  {evex} vpermi2q zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_20732:
  {evex} vpermi2q zmm17{k1}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_20733:
  {evex} vpermi2q zmm17{k1}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_20734:
  {evex} vpermi2q zmm17{k2}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_20735:
  {evex} vpermi2q zmm17{k2}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_20736:
  {evex} vpermi2q zmm17{k3}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_20737:
  {evex} vpermi2q zmm17{k3}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_20738:
  {evex} vpermi2q zmm17{k4}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_20739:
  {evex} vpermi2q zmm17{k4}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_20740:
  {evex} vpermi2q zmm17{k5}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_20741:
  {evex} vpermi2q zmm17{k5}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_20742:
  {evex} vpermi2q zmm17{k6}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_20743:
  {evex} vpermi2q zmm17{k6}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_20744:
  {evex} vpermi2q zmm17{k7}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_20745:
  {evex} vpermi2q zmm17{k7}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_20746:
  {evex} vpermi2ps xmm17{k1}, xmm18, xmm31
evex_20747:
  {evex} vpermi2ps xmm17{k1}{z}, xmm18, xmm31
evex_20748:
  {evex} vpermi2ps xmm17{k2}, xmm18, xmm31
evex_20749:
  {evex} vpermi2ps xmm17{k2}{z}, xmm18, xmm31
evex_20750:
  {evex} vpermi2ps xmm17{k3}, xmm18, xmm31
evex_20751:
  {evex} vpermi2ps xmm17{k3}{z}, xmm18, xmm31
evex_20752:
  {evex} vpermi2ps xmm17{k4}, xmm18, xmm31
evex_20753:
  {evex} vpermi2ps xmm17{k4}{z}, xmm18, xmm31
evex_20754:
  {evex} vpermi2ps xmm17{k5}, xmm18, xmm31
evex_20755:
  {evex} vpermi2ps xmm17{k5}{z}, xmm18, xmm31
evex_20756:
  {evex} vpermi2ps xmm17{k6}, xmm18, xmm31
evex_20757:
  {evex} vpermi2ps xmm17{k6}{z}, xmm18, xmm31
evex_20758:
  {evex} vpermi2ps xmm17{k7}, xmm18, xmm31
evex_20759:
  {evex} vpermi2ps xmm17{k7}{z}, xmm18, xmm31
evex_20760:
  {evex} vpermi2ps xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
evex_20761:
  {evex} vpermi2ps xmm17{k1}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_20762:
  {evex} vpermi2ps xmm17{k2}, xmm18, xmmword ptr [r13+r12*4+64]
evex_20763:
  {evex} vpermi2ps xmm17{k2}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_20764:
  {evex} vpermi2ps xmm17{k3}, xmm18, xmmword ptr [r13+r12*4+64]
evex_20765:
  {evex} vpermi2ps xmm17{k3}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_20766:
  {evex} vpermi2ps xmm17{k4}, xmm18, xmmword ptr [r13+r12*4+64]
evex_20767:
  {evex} vpermi2ps xmm17{k4}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_20768:
  {evex} vpermi2ps xmm17{k5}, xmm18, xmmword ptr [r13+r12*4+64]
evex_20769:
  {evex} vpermi2ps xmm17{k5}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_20770:
  {evex} vpermi2ps xmm17{k6}, xmm18, xmmword ptr [r13+r12*4+64]
evex_20771:
  {evex} vpermi2ps xmm17{k6}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_20772:
  {evex} vpermi2ps xmm17{k7}, xmm18, xmmword ptr [r13+r12*4+64]
evex_20773:
  {evex} vpermi2ps xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_20774:
  {evex} vpermi2ps xmm17{k1}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_20775:
  {evex} vpermi2ps xmm17{k1}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_20776:
  {evex} vpermi2ps xmm17{k2}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_20777:
  {evex} vpermi2ps xmm17{k2}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_20778:
  {evex} vpermi2ps xmm17{k3}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_20779:
  {evex} vpermi2ps xmm17{k3}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_20780:
  {evex} vpermi2ps xmm17{k4}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_20781:
  {evex} vpermi2ps xmm17{k4}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_20782:
  {evex} vpermi2ps xmm17{k5}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_20783:
  {evex} vpermi2ps xmm17{k5}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_20784:
  {evex} vpermi2ps xmm17{k6}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_20785:
  {evex} vpermi2ps xmm17{k6}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_20786:
  {evex} vpermi2ps xmm17{k7}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_20787:
  {evex} vpermi2ps xmm17{k7}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_20788:
  {evex} vpermi2ps ymm17{k1}, ymm18, ymm31
evex_20789:
  {evex} vpermi2ps ymm17{k1}{z}, ymm18, ymm31
evex_20790:
  {evex} vpermi2ps ymm17{k2}, ymm18, ymm31
evex_20791:
  {evex} vpermi2ps ymm17{k2}{z}, ymm18, ymm31
evex_20792:
  {evex} vpermi2ps ymm17{k3}, ymm18, ymm31
evex_20793:
  {evex} vpermi2ps ymm17{k3}{z}, ymm18, ymm31
evex_20794:
  {evex} vpermi2ps ymm17{k4}, ymm18, ymm31
evex_20795:
  {evex} vpermi2ps ymm17{k4}{z}, ymm18, ymm31
evex_20796:
  {evex} vpermi2ps ymm17{k5}, ymm18, ymm31
evex_20797:
  {evex} vpermi2ps ymm17{k5}{z}, ymm18, ymm31
evex_20798:
  {evex} vpermi2ps ymm17{k6}, ymm18, ymm31
evex_20799:
  {evex} vpermi2ps ymm17{k6}{z}, ymm18, ymm31
evex_20800:
  {evex} vpermi2ps ymm17{k7}, ymm18, ymm31
evex_20801:
  {evex} vpermi2ps ymm17{k7}{z}, ymm18, ymm31
evex_20802:
  {evex} vpermi2ps ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
evex_20803:
  {evex} vpermi2ps ymm17{k1}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_20804:
  {evex} vpermi2ps ymm17{k2}, ymm18, ymmword ptr [r13+r12*4+64]
evex_20805:
  {evex} vpermi2ps ymm17{k2}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_20806:
  {evex} vpermi2ps ymm17{k3}, ymm18, ymmword ptr [r13+r12*4+64]
evex_20807:
  {evex} vpermi2ps ymm17{k3}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_20808:
  {evex} vpermi2ps ymm17{k4}, ymm18, ymmword ptr [r13+r12*4+64]
evex_20809:
  {evex} vpermi2ps ymm17{k4}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_20810:
  {evex} vpermi2ps ymm17{k5}, ymm18, ymmword ptr [r13+r12*4+64]
evex_20811:
  {evex} vpermi2ps ymm17{k5}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_20812:
  {evex} vpermi2ps ymm17{k6}, ymm18, ymmword ptr [r13+r12*4+64]
evex_20813:
  {evex} vpermi2ps ymm17{k6}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_20814:
  {evex} vpermi2ps ymm17{k7}, ymm18, ymmword ptr [r13+r12*4+64]
evex_20815:
  {evex} vpermi2ps ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_20816:
  {evex} vpermi2ps ymm17{k1}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_20817:
  {evex} vpermi2ps ymm17{k1}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_20818:
  {evex} vpermi2ps ymm17{k2}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_20819:
  {evex} vpermi2ps ymm17{k2}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_20820:
  {evex} vpermi2ps ymm17{k3}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_20821:
  {evex} vpermi2ps ymm17{k3}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_20822:
  {evex} vpermi2ps ymm17{k4}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_20823:
  {evex} vpermi2ps ymm17{k4}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_20824:
  {evex} vpermi2ps ymm17{k5}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_20825:
  {evex} vpermi2ps ymm17{k5}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_20826:
  {evex} vpermi2ps ymm17{k6}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_20827:
  {evex} vpermi2ps ymm17{k6}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_20828:
  {evex} vpermi2ps ymm17{k7}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_20829:
  {evex} vpermi2ps ymm17{k7}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_20830:
  {evex} vpermi2ps zmm17{k1}, zmm18, zmm31
evex_20831:
  {evex} vpermi2ps zmm17{k1}{z}, zmm18, zmm31
evex_20832:
  {evex} vpermi2ps zmm17{k2}, zmm18, zmm31
evex_20833:
  {evex} vpermi2ps zmm17{k2}{z}, zmm18, zmm31
evex_20834:
  {evex} vpermi2ps zmm17{k3}, zmm18, zmm31
evex_20835:
  {evex} vpermi2ps zmm17{k3}{z}, zmm18, zmm31
evex_20836:
  {evex} vpermi2ps zmm17{k4}, zmm18, zmm31
evex_20837:
  {evex} vpermi2ps zmm17{k4}{z}, zmm18, zmm31
evex_20838:
  {evex} vpermi2ps zmm17{k5}, zmm18, zmm31
evex_20839:
  {evex} vpermi2ps zmm17{k5}{z}, zmm18, zmm31
evex_20840:
  {evex} vpermi2ps zmm17{k6}, zmm18, zmm31
evex_20841:
  {evex} vpermi2ps zmm17{k6}{z}, zmm18, zmm31
evex_20842:
  {evex} vpermi2ps zmm17{k7}, zmm18, zmm31
evex_20843:
  {evex} vpermi2ps zmm17{k7}{z}, zmm18, zmm31
evex_20844:
  {evex} vpermi2ps zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
evex_20845:
  {evex} vpermi2ps zmm17{k1}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_20846:
  {evex} vpermi2ps zmm17{k2}, zmm18, zmmword ptr [r13+r12*4+64]
evex_20847:
  {evex} vpermi2ps zmm17{k2}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_20848:
  {evex} vpermi2ps zmm17{k3}, zmm18, zmmword ptr [r13+r12*4+64]
evex_20849:
  {evex} vpermi2ps zmm17{k3}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_20850:
  {evex} vpermi2ps zmm17{k4}, zmm18, zmmword ptr [r13+r12*4+64]
evex_20851:
  {evex} vpermi2ps zmm17{k4}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_20852:
  {evex} vpermi2ps zmm17{k5}, zmm18, zmmword ptr [r13+r12*4+64]
evex_20853:
  {evex} vpermi2ps zmm17{k5}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_20854:
  {evex} vpermi2ps zmm17{k6}, zmm18, zmmword ptr [r13+r12*4+64]
evex_20855:
  {evex} vpermi2ps zmm17{k6}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_20856:
  {evex} vpermi2ps zmm17{k7}, zmm18, zmmword ptr [r13+r12*4+64]
evex_20857:
  {evex} vpermi2ps zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_20858:
  {evex} vpermi2ps zmm17{k1}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_20859:
  {evex} vpermi2ps zmm17{k1}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_20860:
  {evex} vpermi2ps zmm17{k2}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_20861:
  {evex} vpermi2ps zmm17{k2}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_20862:
  {evex} vpermi2ps zmm17{k3}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_20863:
  {evex} vpermi2ps zmm17{k3}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_20864:
  {evex} vpermi2ps zmm17{k4}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_20865:
  {evex} vpermi2ps zmm17{k4}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_20866:
  {evex} vpermi2ps zmm17{k5}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_20867:
  {evex} vpermi2ps zmm17{k5}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_20868:
  {evex} vpermi2ps zmm17{k6}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_20869:
  {evex} vpermi2ps zmm17{k6}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_20870:
  {evex} vpermi2ps zmm17{k7}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_20871:
  {evex} vpermi2ps zmm17{k7}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_20872:
  {evex} vpermi2pd xmm17{k1}, xmm18, xmm31
evex_20873:
  {evex} vpermi2pd xmm17{k1}{z}, xmm18, xmm31
evex_20874:
  {evex} vpermi2pd xmm17{k2}, xmm18, xmm31
evex_20875:
  {evex} vpermi2pd xmm17{k2}{z}, xmm18, xmm31
evex_20876:
  {evex} vpermi2pd xmm17{k3}, xmm18, xmm31
evex_20877:
  {evex} vpermi2pd xmm17{k3}{z}, xmm18, xmm31
evex_20878:
  {evex} vpermi2pd xmm17{k4}, xmm18, xmm31
evex_20879:
  {evex} vpermi2pd xmm17{k4}{z}, xmm18, xmm31
evex_20880:
  {evex} vpermi2pd xmm17{k5}, xmm18, xmm31
evex_20881:
  {evex} vpermi2pd xmm17{k5}{z}, xmm18, xmm31
evex_20882:
  {evex} vpermi2pd xmm17{k6}, xmm18, xmm31
evex_20883:
  {evex} vpermi2pd xmm17{k6}{z}, xmm18, xmm31
evex_20884:
  {evex} vpermi2pd xmm17{k7}, xmm18, xmm31
evex_20885:
  {evex} vpermi2pd xmm17{k7}{z}, xmm18, xmm31
evex_20886:
  {evex} vpermi2pd xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
evex_20887:
  {evex} vpermi2pd xmm17{k1}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_20888:
  {evex} vpermi2pd xmm17{k2}, xmm18, xmmword ptr [r13+r12*4+64]
evex_20889:
  {evex} vpermi2pd xmm17{k2}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_20890:
  {evex} vpermi2pd xmm17{k3}, xmm18, xmmword ptr [r13+r12*4+64]
evex_20891:
  {evex} vpermi2pd xmm17{k3}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_20892:
  {evex} vpermi2pd xmm17{k4}, xmm18, xmmword ptr [r13+r12*4+64]
evex_20893:
  {evex} vpermi2pd xmm17{k4}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_20894:
  {evex} vpermi2pd xmm17{k5}, xmm18, xmmword ptr [r13+r12*4+64]
evex_20895:
  {evex} vpermi2pd xmm17{k5}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_20896:
  {evex} vpermi2pd xmm17{k6}, xmm18, xmmword ptr [r13+r12*4+64]
evex_20897:
  {evex} vpermi2pd xmm17{k6}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_20898:
  {evex} vpermi2pd xmm17{k7}, xmm18, xmmword ptr [r13+r12*4+64]
evex_20899:
  {evex} vpermi2pd xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_20900:
  {evex} vpermi2pd xmm17{k1}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_20901:
  {evex} vpermi2pd xmm17{k1}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_20902:
  {evex} vpermi2pd xmm17{k2}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_20903:
  {evex} vpermi2pd xmm17{k2}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_20904:
  {evex} vpermi2pd xmm17{k3}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_20905:
  {evex} vpermi2pd xmm17{k3}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_20906:
  {evex} vpermi2pd xmm17{k4}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_20907:
  {evex} vpermi2pd xmm17{k4}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_20908:
  {evex} vpermi2pd xmm17{k5}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_20909:
  {evex} vpermi2pd xmm17{k5}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_20910:
  {evex} vpermi2pd xmm17{k6}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_20911:
  {evex} vpermi2pd xmm17{k6}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_20912:
  {evex} vpermi2pd xmm17{k7}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_20913:
  {evex} vpermi2pd xmm17{k7}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_20914:
  {evex} vpermi2pd ymm17{k1}, ymm18, ymm31
evex_20915:
  {evex} vpermi2pd ymm17{k1}{z}, ymm18, ymm31
evex_20916:
  {evex} vpermi2pd ymm17{k2}, ymm18, ymm31
evex_20917:
  {evex} vpermi2pd ymm17{k2}{z}, ymm18, ymm31
evex_20918:
  {evex} vpermi2pd ymm17{k3}, ymm18, ymm31
evex_20919:
  {evex} vpermi2pd ymm17{k3}{z}, ymm18, ymm31
evex_20920:
  {evex} vpermi2pd ymm17{k4}, ymm18, ymm31
evex_20921:
  {evex} vpermi2pd ymm17{k4}{z}, ymm18, ymm31
evex_20922:
  {evex} vpermi2pd ymm17{k5}, ymm18, ymm31
evex_20923:
  {evex} vpermi2pd ymm17{k5}{z}, ymm18, ymm31
evex_20924:
  {evex} vpermi2pd ymm17{k6}, ymm18, ymm31
evex_20925:
  {evex} vpermi2pd ymm17{k6}{z}, ymm18, ymm31
evex_20926:
  {evex} vpermi2pd ymm17{k7}, ymm18, ymm31
evex_20927:
  {evex} vpermi2pd ymm17{k7}{z}, ymm18, ymm31
evex_20928:
  {evex} vpermi2pd ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
evex_20929:
  {evex} vpermi2pd ymm17{k1}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_20930:
  {evex} vpermi2pd ymm17{k2}, ymm18, ymmword ptr [r13+r12*4+64]
evex_20931:
  {evex} vpermi2pd ymm17{k2}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_20932:
  {evex} vpermi2pd ymm17{k3}, ymm18, ymmword ptr [r13+r12*4+64]
evex_20933:
  {evex} vpermi2pd ymm17{k3}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_20934:
  {evex} vpermi2pd ymm17{k4}, ymm18, ymmword ptr [r13+r12*4+64]
evex_20935:
  {evex} vpermi2pd ymm17{k4}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_20936:
  {evex} vpermi2pd ymm17{k5}, ymm18, ymmword ptr [r13+r12*4+64]
evex_20937:
  {evex} vpermi2pd ymm17{k5}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_20938:
  {evex} vpermi2pd ymm17{k6}, ymm18, ymmword ptr [r13+r12*4+64]
evex_20939:
  {evex} vpermi2pd ymm17{k6}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_20940:
  {evex} vpermi2pd ymm17{k7}, ymm18, ymmword ptr [r13+r12*4+64]
evex_20941:
  {evex} vpermi2pd ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_20942:
  {evex} vpermi2pd ymm17{k1}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_20943:
  {evex} vpermi2pd ymm17{k1}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_20944:
  {evex} vpermi2pd ymm17{k2}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_20945:
  {evex} vpermi2pd ymm17{k2}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_20946:
  {evex} vpermi2pd ymm17{k3}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_20947:
  {evex} vpermi2pd ymm17{k3}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_20948:
  {evex} vpermi2pd ymm17{k4}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_20949:
  {evex} vpermi2pd ymm17{k4}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_20950:
  {evex} vpermi2pd ymm17{k5}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_20951:
  {evex} vpermi2pd ymm17{k5}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_20952:
  {evex} vpermi2pd ymm17{k6}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_20953:
  {evex} vpermi2pd ymm17{k6}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_20954:
  {evex} vpermi2pd ymm17{k7}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_20955:
  {evex} vpermi2pd ymm17{k7}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_20956:
  {evex} vpermi2pd zmm17{k1}, zmm18, zmm31
evex_20957:
  {evex} vpermi2pd zmm17{k1}{z}, zmm18, zmm31
evex_20958:
  {evex} vpermi2pd zmm17{k2}, zmm18, zmm31
evex_20959:
  {evex} vpermi2pd zmm17{k2}{z}, zmm18, zmm31
evex_20960:
  {evex} vpermi2pd zmm17{k3}, zmm18, zmm31
evex_20961:
  {evex} vpermi2pd zmm17{k3}{z}, zmm18, zmm31
evex_20962:
  {evex} vpermi2pd zmm17{k4}, zmm18, zmm31
evex_20963:
  {evex} vpermi2pd zmm17{k4}{z}, zmm18, zmm31
evex_20964:
  {evex} vpermi2pd zmm17{k5}, zmm18, zmm31
evex_20965:
  {evex} vpermi2pd zmm17{k5}{z}, zmm18, zmm31
evex_20966:
  {evex} vpermi2pd zmm17{k6}, zmm18, zmm31
evex_20967:
  {evex} vpermi2pd zmm17{k6}{z}, zmm18, zmm31
evex_20968:
  {evex} vpermi2pd zmm17{k7}, zmm18, zmm31
evex_20969:
  {evex} vpermi2pd zmm17{k7}{z}, zmm18, zmm31
evex_20970:
  {evex} vpermi2pd zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
evex_20971:
  {evex} vpermi2pd zmm17{k1}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_20972:
  {evex} vpermi2pd zmm17{k2}, zmm18, zmmword ptr [r13+r12*4+64]
evex_20973:
  {evex} vpermi2pd zmm17{k2}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_20974:
  {evex} vpermi2pd zmm17{k3}, zmm18, zmmword ptr [r13+r12*4+64]
evex_20975:
  {evex} vpermi2pd zmm17{k3}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_20976:
  {evex} vpermi2pd zmm17{k4}, zmm18, zmmword ptr [r13+r12*4+64]
evex_20977:
  {evex} vpermi2pd zmm17{k4}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_20978:
  {evex} vpermi2pd zmm17{k5}, zmm18, zmmword ptr [r13+r12*4+64]
evex_20979:
  {evex} vpermi2pd zmm17{k5}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_20980:
  {evex} vpermi2pd zmm17{k6}, zmm18, zmmword ptr [r13+r12*4+64]
evex_20981:
  {evex} vpermi2pd zmm17{k6}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_20982:
  {evex} vpermi2pd zmm17{k7}, zmm18, zmmword ptr [r13+r12*4+64]
evex_20983:
  {evex} vpermi2pd zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_20984:
  {evex} vpermi2pd zmm17{k1}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_20985:
  {evex} vpermi2pd zmm17{k1}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_20986:
  {evex} vpermi2pd zmm17{k2}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_20987:
  {evex} vpermi2pd zmm17{k2}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_20988:
  {evex} vpermi2pd zmm17{k3}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_20989:
  {evex} vpermi2pd zmm17{k3}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_20990:
  {evex} vpermi2pd zmm17{k4}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_20991:
  {evex} vpermi2pd zmm17{k4}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_20992:
  {evex} vpermi2pd zmm17{k5}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_20993:
  {evex} vpermi2pd zmm17{k5}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_20994:
  {evex} vpermi2pd zmm17{k6}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_20995:
  {evex} vpermi2pd zmm17{k6}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_20996:
  {evex} vpermi2pd zmm17{k7}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_20997:
  {evex} vpermi2pd zmm17{k7}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_20998:
  {evex} vpermt2d xmm17{k1}, xmm18, xmm31
evex_20999:
  {evex} vpermt2d xmm17{k1}{z}, xmm18, xmm31
evex_21000:
  {evex} vpermt2d xmm17{k2}, xmm18, xmm31
evex_21001:
  {evex} vpermt2d xmm17{k2}{z}, xmm18, xmm31
evex_21002:
  {evex} vpermt2d xmm17{k3}, xmm18, xmm31
evex_21003:
  {evex} vpermt2d xmm17{k3}{z}, xmm18, xmm31
evex_21004:
  {evex} vpermt2d xmm17{k4}, xmm18, xmm31
evex_21005:
  {evex} vpermt2d xmm17{k4}{z}, xmm18, xmm31
evex_21006:
  {evex} vpermt2d xmm17{k5}, xmm18, xmm31
evex_21007:
  {evex} vpermt2d xmm17{k5}{z}, xmm18, xmm31
evex_21008:
  {evex} vpermt2d xmm17{k6}, xmm18, xmm31
evex_21009:
  {evex} vpermt2d xmm17{k6}{z}, xmm18, xmm31
evex_21010:
  {evex} vpermt2d xmm17{k7}, xmm18, xmm31
evex_21011:
  {evex} vpermt2d xmm17{k7}{z}, xmm18, xmm31
evex_21012:
  {evex} vpermt2d xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
evex_21013:
  {evex} vpermt2d xmm17{k1}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_21014:
  {evex} vpermt2d xmm17{k2}, xmm18, xmmword ptr [r13+r12*4+64]
evex_21015:
  {evex} vpermt2d xmm17{k2}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_21016:
  {evex} vpermt2d xmm17{k3}, xmm18, xmmword ptr [r13+r12*4+64]
evex_21017:
  {evex} vpermt2d xmm17{k3}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_21018:
  {evex} vpermt2d xmm17{k4}, xmm18, xmmword ptr [r13+r12*4+64]
evex_21019:
  {evex} vpermt2d xmm17{k4}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_21020:
  {evex} vpermt2d xmm17{k5}, xmm18, xmmword ptr [r13+r12*4+64]
evex_21021:
  {evex} vpermt2d xmm17{k5}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_21022:
  {evex} vpermt2d xmm17{k6}, xmm18, xmmword ptr [r13+r12*4+64]
evex_21023:
  {evex} vpermt2d xmm17{k6}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_21024:
  {evex} vpermt2d xmm17{k7}, xmm18, xmmword ptr [r13+r12*4+64]
evex_21025:
  {evex} vpermt2d xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_21026:
  {evex} vpermt2d xmm17{k1}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_21027:
  {evex} vpermt2d xmm17{k1}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_21028:
  {evex} vpermt2d xmm17{k2}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_21029:
  {evex} vpermt2d xmm17{k2}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_21030:
  {evex} vpermt2d xmm17{k3}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_21031:
  {evex} vpermt2d xmm17{k3}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_21032:
  {evex} vpermt2d xmm17{k4}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_21033:
  {evex} vpermt2d xmm17{k4}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_21034:
  {evex} vpermt2d xmm17{k5}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_21035:
  {evex} vpermt2d xmm17{k5}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_21036:
  {evex} vpermt2d xmm17{k6}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_21037:
  {evex} vpermt2d xmm17{k6}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_21038:
  {evex} vpermt2d xmm17{k7}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_21039:
  {evex} vpermt2d xmm17{k7}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_21040:
  {evex} vpermt2d ymm17{k1}, ymm18, ymm31
evex_21041:
  {evex} vpermt2d ymm17{k1}{z}, ymm18, ymm31
evex_21042:
  {evex} vpermt2d ymm17{k2}, ymm18, ymm31
evex_21043:
  {evex} vpermt2d ymm17{k2}{z}, ymm18, ymm31
evex_21044:
  {evex} vpermt2d ymm17{k3}, ymm18, ymm31
evex_21045:
  {evex} vpermt2d ymm17{k3}{z}, ymm18, ymm31
evex_21046:
  {evex} vpermt2d ymm17{k4}, ymm18, ymm31
evex_21047:
  {evex} vpermt2d ymm17{k4}{z}, ymm18, ymm31
evex_21048:
  {evex} vpermt2d ymm17{k5}, ymm18, ymm31
evex_21049:
  {evex} vpermt2d ymm17{k5}{z}, ymm18, ymm31
evex_21050:
  {evex} vpermt2d ymm17{k6}, ymm18, ymm31
evex_21051:
  {evex} vpermt2d ymm17{k6}{z}, ymm18, ymm31
evex_21052:
  {evex} vpermt2d ymm17{k7}, ymm18, ymm31
evex_21053:
  {evex} vpermt2d ymm17{k7}{z}, ymm18, ymm31
evex_21054:
  {evex} vpermt2d ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
evex_21055:
  {evex} vpermt2d ymm17{k1}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_21056:
  {evex} vpermt2d ymm17{k2}, ymm18, ymmword ptr [r13+r12*4+64]
evex_21057:
  {evex} vpermt2d ymm17{k2}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_21058:
  {evex} vpermt2d ymm17{k3}, ymm18, ymmword ptr [r13+r12*4+64]
evex_21059:
  {evex} vpermt2d ymm17{k3}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_21060:
  {evex} vpermt2d ymm17{k4}, ymm18, ymmword ptr [r13+r12*4+64]
evex_21061:
  {evex} vpermt2d ymm17{k4}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_21062:
  {evex} vpermt2d ymm17{k5}, ymm18, ymmword ptr [r13+r12*4+64]
evex_21063:
  {evex} vpermt2d ymm17{k5}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_21064:
  {evex} vpermt2d ymm17{k6}, ymm18, ymmword ptr [r13+r12*4+64]
evex_21065:
  {evex} vpermt2d ymm17{k6}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_21066:
  {evex} vpermt2d ymm17{k7}, ymm18, ymmword ptr [r13+r12*4+64]
evex_21067:
  {evex} vpermt2d ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_21068:
  {evex} vpermt2d ymm17{k1}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_21069:
  {evex} vpermt2d ymm17{k1}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_21070:
  {evex} vpermt2d ymm17{k2}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_21071:
  {evex} vpermt2d ymm17{k2}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_21072:
  {evex} vpermt2d ymm17{k3}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_21073:
  {evex} vpermt2d ymm17{k3}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_21074:
  {evex} vpermt2d ymm17{k4}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_21075:
  {evex} vpermt2d ymm17{k4}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_21076:
  {evex} vpermt2d ymm17{k5}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_21077:
  {evex} vpermt2d ymm17{k5}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_21078:
  {evex} vpermt2d ymm17{k6}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_21079:
  {evex} vpermt2d ymm17{k6}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_21080:
  {evex} vpermt2d ymm17{k7}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_21081:
  {evex} vpermt2d ymm17{k7}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_21082:
  {evex} vpermt2d zmm17{k1}, zmm18, zmm31
evex_21083:
  {evex} vpermt2d zmm17{k1}{z}, zmm18, zmm31
evex_21084:
  {evex} vpermt2d zmm17{k2}, zmm18, zmm31
evex_21085:
  {evex} vpermt2d zmm17{k2}{z}, zmm18, zmm31
evex_21086:
  {evex} vpermt2d zmm17{k3}, zmm18, zmm31
evex_21087:
  {evex} vpermt2d zmm17{k3}{z}, zmm18, zmm31
evex_21088:
  {evex} vpermt2d zmm17{k4}, zmm18, zmm31
evex_21089:
  {evex} vpermt2d zmm17{k4}{z}, zmm18, zmm31
evex_21090:
  {evex} vpermt2d zmm17{k5}, zmm18, zmm31
evex_21091:
  {evex} vpermt2d zmm17{k5}{z}, zmm18, zmm31
evex_21092:
  {evex} vpermt2d zmm17{k6}, zmm18, zmm31
evex_21093:
  {evex} vpermt2d zmm17{k6}{z}, zmm18, zmm31
evex_21094:
  {evex} vpermt2d zmm17{k7}, zmm18, zmm31
evex_21095:
  {evex} vpermt2d zmm17{k7}{z}, zmm18, zmm31
evex_21096:
  {evex} vpermt2d zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
evex_21097:
  {evex} vpermt2d zmm17{k1}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_21098:
  {evex} vpermt2d zmm17{k2}, zmm18, zmmword ptr [r13+r12*4+64]
evex_21099:
  {evex} vpermt2d zmm17{k2}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_21100:
  {evex} vpermt2d zmm17{k3}, zmm18, zmmword ptr [r13+r12*4+64]
evex_21101:
  {evex} vpermt2d zmm17{k3}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_21102:
  {evex} vpermt2d zmm17{k4}, zmm18, zmmword ptr [r13+r12*4+64]
evex_21103:
  {evex} vpermt2d zmm17{k4}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_21104:
  {evex} vpermt2d zmm17{k5}, zmm18, zmmword ptr [r13+r12*4+64]
evex_21105:
  {evex} vpermt2d zmm17{k5}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_21106:
  {evex} vpermt2d zmm17{k6}, zmm18, zmmword ptr [r13+r12*4+64]
evex_21107:
  {evex} vpermt2d zmm17{k6}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_21108:
  {evex} vpermt2d zmm17{k7}, zmm18, zmmword ptr [r13+r12*4+64]
evex_21109:
  {evex} vpermt2d zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_21110:
  {evex} vpermt2d zmm17{k1}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_21111:
  {evex} vpermt2d zmm17{k1}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_21112:
  {evex} vpermt2d zmm17{k2}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_21113:
  {evex} vpermt2d zmm17{k2}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_21114:
  {evex} vpermt2d zmm17{k3}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_21115:
  {evex} vpermt2d zmm17{k3}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_21116:
  {evex} vpermt2d zmm17{k4}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_21117:
  {evex} vpermt2d zmm17{k4}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_21118:
  {evex} vpermt2d zmm17{k5}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_21119:
  {evex} vpermt2d zmm17{k5}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_21120:
  {evex} vpermt2d zmm17{k6}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_21121:
  {evex} vpermt2d zmm17{k6}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_21122:
  {evex} vpermt2d zmm17{k7}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_21123:
  {evex} vpermt2d zmm17{k7}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_21124:
  {evex} vpermt2q xmm17{k1}, xmm18, xmm31
evex_21125:
  {evex} vpermt2q xmm17{k1}{z}, xmm18, xmm31
evex_21126:
  {evex} vpermt2q xmm17{k2}, xmm18, xmm31
evex_21127:
  {evex} vpermt2q xmm17{k2}{z}, xmm18, xmm31
evex_21128:
  {evex} vpermt2q xmm17{k3}, xmm18, xmm31
evex_21129:
  {evex} vpermt2q xmm17{k3}{z}, xmm18, xmm31
evex_21130:
  {evex} vpermt2q xmm17{k4}, xmm18, xmm31
evex_21131:
  {evex} vpermt2q xmm17{k4}{z}, xmm18, xmm31
evex_21132:
  {evex} vpermt2q xmm17{k5}, xmm18, xmm31
evex_21133:
  {evex} vpermt2q xmm17{k5}{z}, xmm18, xmm31
evex_21134:
  {evex} vpermt2q xmm17{k6}, xmm18, xmm31
evex_21135:
  {evex} vpermt2q xmm17{k6}{z}, xmm18, xmm31
evex_21136:
  {evex} vpermt2q xmm17{k7}, xmm18, xmm31
evex_21137:
  {evex} vpermt2q xmm17{k7}{z}, xmm18, xmm31
evex_21138:
  {evex} vpermt2q xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
evex_21139:
  {evex} vpermt2q xmm17{k1}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_21140:
  {evex} vpermt2q xmm17{k2}, xmm18, xmmword ptr [r13+r12*4+64]
evex_21141:
  {evex} vpermt2q xmm17{k2}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_21142:
  {evex} vpermt2q xmm17{k3}, xmm18, xmmword ptr [r13+r12*4+64]
evex_21143:
  {evex} vpermt2q xmm17{k3}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_21144:
  {evex} vpermt2q xmm17{k4}, xmm18, xmmword ptr [r13+r12*4+64]
evex_21145:
  {evex} vpermt2q xmm17{k4}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_21146:
  {evex} vpermt2q xmm17{k5}, xmm18, xmmword ptr [r13+r12*4+64]
evex_21147:
  {evex} vpermt2q xmm17{k5}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_21148:
  {evex} vpermt2q xmm17{k6}, xmm18, xmmword ptr [r13+r12*4+64]
evex_21149:
  {evex} vpermt2q xmm17{k6}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_21150:
  {evex} vpermt2q xmm17{k7}, xmm18, xmmword ptr [r13+r12*4+64]
evex_21151:
  {evex} vpermt2q xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_21152:
  {evex} vpermt2q xmm17{k1}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_21153:
  {evex} vpermt2q xmm17{k1}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_21154:
  {evex} vpermt2q xmm17{k2}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_21155:
  {evex} vpermt2q xmm17{k2}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_21156:
  {evex} vpermt2q xmm17{k3}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_21157:
  {evex} vpermt2q xmm17{k3}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_21158:
  {evex} vpermt2q xmm17{k4}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_21159:
  {evex} vpermt2q xmm17{k4}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_21160:
  {evex} vpermt2q xmm17{k5}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_21161:
  {evex} vpermt2q xmm17{k5}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_21162:
  {evex} vpermt2q xmm17{k6}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_21163:
  {evex} vpermt2q xmm17{k6}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_21164:
  {evex} vpermt2q xmm17{k7}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_21165:
  {evex} vpermt2q xmm17{k7}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_21166:
  {evex} vpermt2q ymm17{k1}, ymm18, ymm31
evex_21167:
  {evex} vpermt2q ymm17{k1}{z}, ymm18, ymm31
evex_21168:
  {evex} vpermt2q ymm17{k2}, ymm18, ymm31
evex_21169:
  {evex} vpermt2q ymm17{k2}{z}, ymm18, ymm31
evex_21170:
  {evex} vpermt2q ymm17{k3}, ymm18, ymm31
evex_21171:
  {evex} vpermt2q ymm17{k3}{z}, ymm18, ymm31
evex_21172:
  {evex} vpermt2q ymm17{k4}, ymm18, ymm31
evex_21173:
  {evex} vpermt2q ymm17{k4}{z}, ymm18, ymm31
evex_21174:
  {evex} vpermt2q ymm17{k5}, ymm18, ymm31
evex_21175:
  {evex} vpermt2q ymm17{k5}{z}, ymm18, ymm31
evex_21176:
  {evex} vpermt2q ymm17{k6}, ymm18, ymm31
evex_21177:
  {evex} vpermt2q ymm17{k6}{z}, ymm18, ymm31
evex_21178:
  {evex} vpermt2q ymm17{k7}, ymm18, ymm31
evex_21179:
  {evex} vpermt2q ymm17{k7}{z}, ymm18, ymm31
evex_21180:
  {evex} vpermt2q ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
evex_21181:
  {evex} vpermt2q ymm17{k1}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_21182:
  {evex} vpermt2q ymm17{k2}, ymm18, ymmword ptr [r13+r12*4+64]
evex_21183:
  {evex} vpermt2q ymm17{k2}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_21184:
  {evex} vpermt2q ymm17{k3}, ymm18, ymmword ptr [r13+r12*4+64]
evex_21185:
  {evex} vpermt2q ymm17{k3}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_21186:
  {evex} vpermt2q ymm17{k4}, ymm18, ymmword ptr [r13+r12*4+64]
evex_21187:
  {evex} vpermt2q ymm17{k4}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_21188:
  {evex} vpermt2q ymm17{k5}, ymm18, ymmword ptr [r13+r12*4+64]
evex_21189:
  {evex} vpermt2q ymm17{k5}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_21190:
  {evex} vpermt2q ymm17{k6}, ymm18, ymmword ptr [r13+r12*4+64]
evex_21191:
  {evex} vpermt2q ymm17{k6}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_21192:
  {evex} vpermt2q ymm17{k7}, ymm18, ymmword ptr [r13+r12*4+64]
evex_21193:
  {evex} vpermt2q ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_21194:
  {evex} vpermt2q ymm17{k1}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_21195:
  {evex} vpermt2q ymm17{k1}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_21196:
  {evex} vpermt2q ymm17{k2}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_21197:
  {evex} vpermt2q ymm17{k2}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_21198:
  {evex} vpermt2q ymm17{k3}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_21199:
  {evex} vpermt2q ymm17{k3}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_21200:
  {evex} vpermt2q ymm17{k4}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_21201:
  {evex} vpermt2q ymm17{k4}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_21202:
  {evex} vpermt2q ymm17{k5}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_21203:
  {evex} vpermt2q ymm17{k5}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_21204:
  {evex} vpermt2q ymm17{k6}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_21205:
  {evex} vpermt2q ymm17{k6}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_21206:
  {evex} vpermt2q ymm17{k7}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_21207:
  {evex} vpermt2q ymm17{k7}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_21208:
  {evex} vpermt2q zmm17{k1}, zmm18, zmm31
evex_21209:
  {evex} vpermt2q zmm17{k1}{z}, zmm18, zmm31
evex_21210:
  {evex} vpermt2q zmm17{k2}, zmm18, zmm31
evex_21211:
  {evex} vpermt2q zmm17{k2}{z}, zmm18, zmm31
evex_21212:
  {evex} vpermt2q zmm17{k3}, zmm18, zmm31
evex_21213:
  {evex} vpermt2q zmm17{k3}{z}, zmm18, zmm31
evex_21214:
  {evex} vpermt2q zmm17{k4}, zmm18, zmm31
evex_21215:
  {evex} vpermt2q zmm17{k4}{z}, zmm18, zmm31
evex_21216:
  {evex} vpermt2q zmm17{k5}, zmm18, zmm31
evex_21217:
  {evex} vpermt2q zmm17{k5}{z}, zmm18, zmm31
evex_21218:
  {evex} vpermt2q zmm17{k6}, zmm18, zmm31
evex_21219:
  {evex} vpermt2q zmm17{k6}{z}, zmm18, zmm31
evex_21220:
  {evex} vpermt2q zmm17{k7}, zmm18, zmm31
evex_21221:
  {evex} vpermt2q zmm17{k7}{z}, zmm18, zmm31
evex_21222:
  {evex} vpermt2q zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
evex_21223:
  {evex} vpermt2q zmm17{k1}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_21224:
  {evex} vpermt2q zmm17{k2}, zmm18, zmmword ptr [r13+r12*4+64]
evex_21225:
  {evex} vpermt2q zmm17{k2}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_21226:
  {evex} vpermt2q zmm17{k3}, zmm18, zmmword ptr [r13+r12*4+64]
evex_21227:
  {evex} vpermt2q zmm17{k3}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_21228:
  {evex} vpermt2q zmm17{k4}, zmm18, zmmword ptr [r13+r12*4+64]
evex_21229:
  {evex} vpermt2q zmm17{k4}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_21230:
  {evex} vpermt2q zmm17{k5}, zmm18, zmmword ptr [r13+r12*4+64]
evex_21231:
  {evex} vpermt2q zmm17{k5}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_21232:
  {evex} vpermt2q zmm17{k6}, zmm18, zmmword ptr [r13+r12*4+64]
evex_21233:
  {evex} vpermt2q zmm17{k6}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_21234:
  {evex} vpermt2q zmm17{k7}, zmm18, zmmword ptr [r13+r12*4+64]
evex_21235:
  {evex} vpermt2q zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_21236:
  {evex} vpermt2q zmm17{k1}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_21237:
  {evex} vpermt2q zmm17{k1}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_21238:
  {evex} vpermt2q zmm17{k2}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_21239:
  {evex} vpermt2q zmm17{k2}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_21240:
  {evex} vpermt2q zmm17{k3}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_21241:
  {evex} vpermt2q zmm17{k3}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_21242:
  {evex} vpermt2q zmm17{k4}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_21243:
  {evex} vpermt2q zmm17{k4}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_21244:
  {evex} vpermt2q zmm17{k5}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_21245:
  {evex} vpermt2q zmm17{k5}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_21246:
  {evex} vpermt2q zmm17{k6}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_21247:
  {evex} vpermt2q zmm17{k6}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_21248:
  {evex} vpermt2q zmm17{k7}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_21249:
  {evex} vpermt2q zmm17{k7}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_21250:
  {evex} vpermt2ps xmm17{k1}, xmm18, xmm31
evex_21251:
  {evex} vpermt2ps xmm17{k1}{z}, xmm18, xmm31
evex_21252:
  {evex} vpermt2ps xmm17{k2}, xmm18, xmm31
evex_21253:
  {evex} vpermt2ps xmm17{k2}{z}, xmm18, xmm31
evex_21254:
  {evex} vpermt2ps xmm17{k3}, xmm18, xmm31
evex_21255:
  {evex} vpermt2ps xmm17{k3}{z}, xmm18, xmm31
evex_21256:
  {evex} vpermt2ps xmm17{k4}, xmm18, xmm31
evex_21257:
  {evex} vpermt2ps xmm17{k4}{z}, xmm18, xmm31
evex_21258:
  {evex} vpermt2ps xmm17{k5}, xmm18, xmm31
evex_21259:
  {evex} vpermt2ps xmm17{k5}{z}, xmm18, xmm31
evex_21260:
  {evex} vpermt2ps xmm17{k6}, xmm18, xmm31
evex_21261:
  {evex} vpermt2ps xmm17{k6}{z}, xmm18, xmm31
evex_21262:
  {evex} vpermt2ps xmm17{k7}, xmm18, xmm31
evex_21263:
  {evex} vpermt2ps xmm17{k7}{z}, xmm18, xmm31
evex_21264:
  {evex} vpermt2ps xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
evex_21265:
  {evex} vpermt2ps xmm17{k1}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_21266:
  {evex} vpermt2ps xmm17{k2}, xmm18, xmmword ptr [r13+r12*4+64]
evex_21267:
  {evex} vpermt2ps xmm17{k2}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_21268:
  {evex} vpermt2ps xmm17{k3}, xmm18, xmmword ptr [r13+r12*4+64]
evex_21269:
  {evex} vpermt2ps xmm17{k3}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_21270:
  {evex} vpermt2ps xmm17{k4}, xmm18, xmmword ptr [r13+r12*4+64]
evex_21271:
  {evex} vpermt2ps xmm17{k4}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_21272:
  {evex} vpermt2ps xmm17{k5}, xmm18, xmmword ptr [r13+r12*4+64]
evex_21273:
  {evex} vpermt2ps xmm17{k5}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_21274:
  {evex} vpermt2ps xmm17{k6}, xmm18, xmmword ptr [r13+r12*4+64]
evex_21275:
  {evex} vpermt2ps xmm17{k6}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_21276:
  {evex} vpermt2ps xmm17{k7}, xmm18, xmmword ptr [r13+r12*4+64]
evex_21277:
  {evex} vpermt2ps xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_21278:
  {evex} vpermt2ps xmm17{k1}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_21279:
  {evex} vpermt2ps xmm17{k1}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_21280:
  {evex} vpermt2ps xmm17{k2}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_21281:
  {evex} vpermt2ps xmm17{k2}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_21282:
  {evex} vpermt2ps xmm17{k3}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_21283:
  {evex} vpermt2ps xmm17{k3}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_21284:
  {evex} vpermt2ps xmm17{k4}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_21285:
  {evex} vpermt2ps xmm17{k4}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_21286:
  {evex} vpermt2ps xmm17{k5}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_21287:
  {evex} vpermt2ps xmm17{k5}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_21288:
  {evex} vpermt2ps xmm17{k6}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_21289:
  {evex} vpermt2ps xmm17{k6}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_21290:
  {evex} vpermt2ps xmm17{k7}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_21291:
  {evex} vpermt2ps xmm17{k7}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_21292:
  {evex} vpermt2ps ymm17{k1}, ymm18, ymm31
evex_21293:
  {evex} vpermt2ps ymm17{k1}{z}, ymm18, ymm31
evex_21294:
  {evex} vpermt2ps ymm17{k2}, ymm18, ymm31
evex_21295:
  {evex} vpermt2ps ymm17{k2}{z}, ymm18, ymm31
evex_21296:
  {evex} vpermt2ps ymm17{k3}, ymm18, ymm31
evex_21297:
  {evex} vpermt2ps ymm17{k3}{z}, ymm18, ymm31
evex_21298:
  {evex} vpermt2ps ymm17{k4}, ymm18, ymm31
evex_21299:
  {evex} vpermt2ps ymm17{k4}{z}, ymm18, ymm31
evex_21300:
  {evex} vpermt2ps ymm17{k5}, ymm18, ymm31
evex_21301:
  {evex} vpermt2ps ymm17{k5}{z}, ymm18, ymm31
evex_21302:
  {evex} vpermt2ps ymm17{k6}, ymm18, ymm31
evex_21303:
  {evex} vpermt2ps ymm17{k6}{z}, ymm18, ymm31
evex_21304:
  {evex} vpermt2ps ymm17{k7}, ymm18, ymm31
evex_21305:
  {evex} vpermt2ps ymm17{k7}{z}, ymm18, ymm31
evex_21306:
  {evex} vpermt2ps ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
evex_21307:
  {evex} vpermt2ps ymm17{k1}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_21308:
  {evex} vpermt2ps ymm17{k2}, ymm18, ymmword ptr [r13+r12*4+64]
evex_21309:
  {evex} vpermt2ps ymm17{k2}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_21310:
  {evex} vpermt2ps ymm17{k3}, ymm18, ymmword ptr [r13+r12*4+64]
evex_21311:
  {evex} vpermt2ps ymm17{k3}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_21312:
  {evex} vpermt2ps ymm17{k4}, ymm18, ymmword ptr [r13+r12*4+64]
evex_21313:
  {evex} vpermt2ps ymm17{k4}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_21314:
  {evex} vpermt2ps ymm17{k5}, ymm18, ymmword ptr [r13+r12*4+64]
evex_21315:
  {evex} vpermt2ps ymm17{k5}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_21316:
  {evex} vpermt2ps ymm17{k6}, ymm18, ymmword ptr [r13+r12*4+64]
evex_21317:
  {evex} vpermt2ps ymm17{k6}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_21318:
  {evex} vpermt2ps ymm17{k7}, ymm18, ymmword ptr [r13+r12*4+64]
evex_21319:
  {evex} vpermt2ps ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_21320:
  {evex} vpermt2ps ymm17{k1}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_21321:
  {evex} vpermt2ps ymm17{k1}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_21322:
  {evex} vpermt2ps ymm17{k2}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_21323:
  {evex} vpermt2ps ymm17{k2}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_21324:
  {evex} vpermt2ps ymm17{k3}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_21325:
  {evex} vpermt2ps ymm17{k3}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_21326:
  {evex} vpermt2ps ymm17{k4}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_21327:
  {evex} vpermt2ps ymm17{k4}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_21328:
  {evex} vpermt2ps ymm17{k5}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_21329:
  {evex} vpermt2ps ymm17{k5}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_21330:
  {evex} vpermt2ps ymm17{k6}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_21331:
  {evex} vpermt2ps ymm17{k6}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_21332:
  {evex} vpermt2ps ymm17{k7}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_21333:
  {evex} vpermt2ps ymm17{k7}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_21334:
  {evex} vpermt2ps zmm17{k1}, zmm18, zmm31
evex_21335:
  {evex} vpermt2ps zmm17{k1}{z}, zmm18, zmm31
evex_21336:
  {evex} vpermt2ps zmm17{k2}, zmm18, zmm31
evex_21337:
  {evex} vpermt2ps zmm17{k2}{z}, zmm18, zmm31
evex_21338:
  {evex} vpermt2ps zmm17{k3}, zmm18, zmm31
evex_21339:
  {evex} vpermt2ps zmm17{k3}{z}, zmm18, zmm31
evex_21340:
  {evex} vpermt2ps zmm17{k4}, zmm18, zmm31
evex_21341:
  {evex} vpermt2ps zmm17{k4}{z}, zmm18, zmm31
evex_21342:
  {evex} vpermt2ps zmm17{k5}, zmm18, zmm31
evex_21343:
  {evex} vpermt2ps zmm17{k5}{z}, zmm18, zmm31
evex_21344:
  {evex} vpermt2ps zmm17{k6}, zmm18, zmm31
evex_21345:
  {evex} vpermt2ps zmm17{k6}{z}, zmm18, zmm31
evex_21346:
  {evex} vpermt2ps zmm17{k7}, zmm18, zmm31
evex_21347:
  {evex} vpermt2ps zmm17{k7}{z}, zmm18, zmm31
evex_21348:
  {evex} vpermt2ps zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
evex_21349:
  {evex} vpermt2ps zmm17{k1}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_21350:
  {evex} vpermt2ps zmm17{k2}, zmm18, zmmword ptr [r13+r12*4+64]
evex_21351:
  {evex} vpermt2ps zmm17{k2}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_21352:
  {evex} vpermt2ps zmm17{k3}, zmm18, zmmword ptr [r13+r12*4+64]
evex_21353:
  {evex} vpermt2ps zmm17{k3}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_21354:
  {evex} vpermt2ps zmm17{k4}, zmm18, zmmword ptr [r13+r12*4+64]
evex_21355:
  {evex} vpermt2ps zmm17{k4}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_21356:
  {evex} vpermt2ps zmm17{k5}, zmm18, zmmword ptr [r13+r12*4+64]
evex_21357:
  {evex} vpermt2ps zmm17{k5}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_21358:
  {evex} vpermt2ps zmm17{k6}, zmm18, zmmword ptr [r13+r12*4+64]
evex_21359:
  {evex} vpermt2ps zmm17{k6}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_21360:
  {evex} vpermt2ps zmm17{k7}, zmm18, zmmword ptr [r13+r12*4+64]
evex_21361:
  {evex} vpermt2ps zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_21362:
  {evex} vpermt2ps zmm17{k1}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_21363:
  {evex} vpermt2ps zmm17{k1}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_21364:
  {evex} vpermt2ps zmm17{k2}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_21365:
  {evex} vpermt2ps zmm17{k2}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_21366:
  {evex} vpermt2ps zmm17{k3}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_21367:
  {evex} vpermt2ps zmm17{k3}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_21368:
  {evex} vpermt2ps zmm17{k4}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_21369:
  {evex} vpermt2ps zmm17{k4}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_21370:
  {evex} vpermt2ps zmm17{k5}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_21371:
  {evex} vpermt2ps zmm17{k5}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_21372:
  {evex} vpermt2ps zmm17{k6}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_21373:
  {evex} vpermt2ps zmm17{k6}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_21374:
  {evex} vpermt2ps zmm17{k7}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_21375:
  {evex} vpermt2ps zmm17{k7}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_21376:
  {evex} vpermt2pd xmm17{k1}, xmm18, xmm31
evex_21377:
  {evex} vpermt2pd xmm17{k1}{z}, xmm18, xmm31
evex_21378:
  {evex} vpermt2pd xmm17{k2}, xmm18, xmm31
evex_21379:
  {evex} vpermt2pd xmm17{k2}{z}, xmm18, xmm31
evex_21380:
  {evex} vpermt2pd xmm17{k3}, xmm18, xmm31
evex_21381:
  {evex} vpermt2pd xmm17{k3}{z}, xmm18, xmm31
evex_21382:
  {evex} vpermt2pd xmm17{k4}, xmm18, xmm31
evex_21383:
  {evex} vpermt2pd xmm17{k4}{z}, xmm18, xmm31
evex_21384:
  {evex} vpermt2pd xmm17{k5}, xmm18, xmm31
evex_21385:
  {evex} vpermt2pd xmm17{k5}{z}, xmm18, xmm31
evex_21386:
  {evex} vpermt2pd xmm17{k6}, xmm18, xmm31
evex_21387:
  {evex} vpermt2pd xmm17{k6}{z}, xmm18, xmm31
evex_21388:
  {evex} vpermt2pd xmm17{k7}, xmm18, xmm31
evex_21389:
  {evex} vpermt2pd xmm17{k7}{z}, xmm18, xmm31
evex_21390:
  {evex} vpermt2pd xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
evex_21391:
  {evex} vpermt2pd xmm17{k1}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_21392:
  {evex} vpermt2pd xmm17{k2}, xmm18, xmmword ptr [r13+r12*4+64]
evex_21393:
  {evex} vpermt2pd xmm17{k2}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_21394:
  {evex} vpermt2pd xmm17{k3}, xmm18, xmmword ptr [r13+r12*4+64]
evex_21395:
  {evex} vpermt2pd xmm17{k3}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_21396:
  {evex} vpermt2pd xmm17{k4}, xmm18, xmmword ptr [r13+r12*4+64]
evex_21397:
  {evex} vpermt2pd xmm17{k4}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_21398:
  {evex} vpermt2pd xmm17{k5}, xmm18, xmmword ptr [r13+r12*4+64]
evex_21399:
  {evex} vpermt2pd xmm17{k5}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_21400:
  {evex} vpermt2pd xmm17{k6}, xmm18, xmmword ptr [r13+r12*4+64]
evex_21401:
  {evex} vpermt2pd xmm17{k6}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_21402:
  {evex} vpermt2pd xmm17{k7}, xmm18, xmmword ptr [r13+r12*4+64]
evex_21403:
  {evex} vpermt2pd xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_21404:
  {evex} vpermt2pd xmm17{k1}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_21405:
  {evex} vpermt2pd xmm17{k1}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_21406:
  {evex} vpermt2pd xmm17{k2}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_21407:
  {evex} vpermt2pd xmm17{k2}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_21408:
  {evex} vpermt2pd xmm17{k3}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_21409:
  {evex} vpermt2pd xmm17{k3}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_21410:
  {evex} vpermt2pd xmm17{k4}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_21411:
  {evex} vpermt2pd xmm17{k4}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_21412:
  {evex} vpermt2pd xmm17{k5}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_21413:
  {evex} vpermt2pd xmm17{k5}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_21414:
  {evex} vpermt2pd xmm17{k6}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_21415:
  {evex} vpermt2pd xmm17{k6}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_21416:
  {evex} vpermt2pd xmm17{k7}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_21417:
  {evex} vpermt2pd xmm17{k7}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_21418:
  {evex} vpermt2pd ymm17{k1}, ymm18, ymm31
evex_21419:
  {evex} vpermt2pd ymm17{k1}{z}, ymm18, ymm31
evex_21420:
  {evex} vpermt2pd ymm17{k2}, ymm18, ymm31
evex_21421:
  {evex} vpermt2pd ymm17{k2}{z}, ymm18, ymm31
evex_21422:
  {evex} vpermt2pd ymm17{k3}, ymm18, ymm31
evex_21423:
  {evex} vpermt2pd ymm17{k3}{z}, ymm18, ymm31
evex_21424:
  {evex} vpermt2pd ymm17{k4}, ymm18, ymm31
evex_21425:
  {evex} vpermt2pd ymm17{k4}{z}, ymm18, ymm31
evex_21426:
  {evex} vpermt2pd ymm17{k5}, ymm18, ymm31
evex_21427:
  {evex} vpermt2pd ymm17{k5}{z}, ymm18, ymm31
evex_21428:
  {evex} vpermt2pd ymm17{k6}, ymm18, ymm31
evex_21429:
  {evex} vpermt2pd ymm17{k6}{z}, ymm18, ymm31
evex_21430:
  {evex} vpermt2pd ymm17{k7}, ymm18, ymm31
evex_21431:
  {evex} vpermt2pd ymm17{k7}{z}, ymm18, ymm31
evex_21432:
  {evex} vpermt2pd ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
evex_21433:
  {evex} vpermt2pd ymm17{k1}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_21434:
  {evex} vpermt2pd ymm17{k2}, ymm18, ymmword ptr [r13+r12*4+64]
evex_21435:
  {evex} vpermt2pd ymm17{k2}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_21436:
  {evex} vpermt2pd ymm17{k3}, ymm18, ymmword ptr [r13+r12*4+64]
evex_21437:
  {evex} vpermt2pd ymm17{k3}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_21438:
  {evex} vpermt2pd ymm17{k4}, ymm18, ymmword ptr [r13+r12*4+64]
evex_21439:
  {evex} vpermt2pd ymm17{k4}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_21440:
  {evex} vpermt2pd ymm17{k5}, ymm18, ymmword ptr [r13+r12*4+64]
evex_21441:
  {evex} vpermt2pd ymm17{k5}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_21442:
  {evex} vpermt2pd ymm17{k6}, ymm18, ymmword ptr [r13+r12*4+64]
evex_21443:
  {evex} vpermt2pd ymm17{k6}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_21444:
  {evex} vpermt2pd ymm17{k7}, ymm18, ymmword ptr [r13+r12*4+64]
evex_21445:
  {evex} vpermt2pd ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_21446:
  {evex} vpermt2pd ymm17{k1}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_21447:
  {evex} vpermt2pd ymm17{k1}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_21448:
  {evex} vpermt2pd ymm17{k2}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_21449:
  {evex} vpermt2pd ymm17{k2}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_21450:
  {evex} vpermt2pd ymm17{k3}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_21451:
  {evex} vpermt2pd ymm17{k3}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_21452:
  {evex} vpermt2pd ymm17{k4}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_21453:
  {evex} vpermt2pd ymm17{k4}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_21454:
  {evex} vpermt2pd ymm17{k5}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_21455:
  {evex} vpermt2pd ymm17{k5}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_21456:
  {evex} vpermt2pd ymm17{k6}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_21457:
  {evex} vpermt2pd ymm17{k6}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_21458:
  {evex} vpermt2pd ymm17{k7}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_21459:
  {evex} vpermt2pd ymm17{k7}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_21460:
  {evex} vpermt2pd zmm17{k1}, zmm18, zmm31
evex_21461:
  {evex} vpermt2pd zmm17{k1}{z}, zmm18, zmm31
evex_21462:
  {evex} vpermt2pd zmm17{k2}, zmm18, zmm31
evex_21463:
  {evex} vpermt2pd zmm17{k2}{z}, zmm18, zmm31
evex_21464:
  {evex} vpermt2pd zmm17{k3}, zmm18, zmm31
evex_21465:
  {evex} vpermt2pd zmm17{k3}{z}, zmm18, zmm31
evex_21466:
  {evex} vpermt2pd zmm17{k4}, zmm18, zmm31
evex_21467:
  {evex} vpermt2pd zmm17{k4}{z}, zmm18, zmm31
evex_21468:
  {evex} vpermt2pd zmm17{k5}, zmm18, zmm31
evex_21469:
  {evex} vpermt2pd zmm17{k5}{z}, zmm18, zmm31
evex_21470:
  {evex} vpermt2pd zmm17{k6}, zmm18, zmm31
evex_21471:
  {evex} vpermt2pd zmm17{k6}{z}, zmm18, zmm31
evex_21472:
  {evex} vpermt2pd zmm17{k7}, zmm18, zmm31
evex_21473:
  {evex} vpermt2pd zmm17{k7}{z}, zmm18, zmm31
evex_21474:
  {evex} vpermt2pd zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
evex_21475:
  {evex} vpermt2pd zmm17{k1}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_21476:
  {evex} vpermt2pd zmm17{k2}, zmm18, zmmword ptr [r13+r12*4+64]
evex_21477:
  {evex} vpermt2pd zmm17{k2}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_21478:
  {evex} vpermt2pd zmm17{k3}, zmm18, zmmword ptr [r13+r12*4+64]
evex_21479:
  {evex} vpermt2pd zmm17{k3}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_21480:
  {evex} vpermt2pd zmm17{k4}, zmm18, zmmword ptr [r13+r12*4+64]
evex_21481:
  {evex} vpermt2pd zmm17{k4}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_21482:
  {evex} vpermt2pd zmm17{k5}, zmm18, zmmword ptr [r13+r12*4+64]
evex_21483:
  {evex} vpermt2pd zmm17{k5}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_21484:
  {evex} vpermt2pd zmm17{k6}, zmm18, zmmword ptr [r13+r12*4+64]
evex_21485:
  {evex} vpermt2pd zmm17{k6}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_21486:
  {evex} vpermt2pd zmm17{k7}, zmm18, zmmword ptr [r13+r12*4+64]
evex_21487:
  {evex} vpermt2pd zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_21488:
  {evex} vpermt2pd zmm17{k1}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_21489:
  {evex} vpermt2pd zmm17{k1}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_21490:
  {evex} vpermt2pd zmm17{k2}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_21491:
  {evex} vpermt2pd zmm17{k2}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_21492:
  {evex} vpermt2pd zmm17{k3}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_21493:
  {evex} vpermt2pd zmm17{k3}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_21494:
  {evex} vpermt2pd zmm17{k4}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_21495:
  {evex} vpermt2pd zmm17{k4}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_21496:
  {evex} vpermt2pd zmm17{k5}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_21497:
  {evex} vpermt2pd zmm17{k5}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_21498:
  {evex} vpermt2pd zmm17{k6}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_21499:
  {evex} vpermt2pd zmm17{k6}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_21500:
  {evex} vpermt2pd zmm17{k7}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_21501:
  {evex} vpermt2pd zmm17{k7}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_21502:
  {evex} vpermd ymm17{k1}, ymm18, ymm31
evex_21503:
  {evex} vpermd ymm17{k1}{z}, ymm18, ymm31
evex_21504:
  {evex} vpermd ymm17{k2}, ymm18, ymm31
evex_21505:
  {evex} vpermd ymm17{k2}{z}, ymm18, ymm31
evex_21506:
  {evex} vpermd ymm17{k3}, ymm18, ymm31
evex_21507:
  {evex} vpermd ymm17{k3}{z}, ymm18, ymm31
evex_21508:
  {evex} vpermd ymm17{k4}, ymm18, ymm31
evex_21509:
  {evex} vpermd ymm17{k4}{z}, ymm18, ymm31
evex_21510:
  {evex} vpermd ymm17{k5}, ymm18, ymm31
evex_21511:
  {evex} vpermd ymm17{k5}{z}, ymm18, ymm31
evex_21512:
  {evex} vpermd ymm17{k6}, ymm18, ymm31
evex_21513:
  {evex} vpermd ymm17{k6}{z}, ymm18, ymm31
evex_21514:
  {evex} vpermd ymm17{k7}, ymm18, ymm31
evex_21515:
  {evex} vpermd ymm17{k7}{z}, ymm18, ymm31
evex_21516:
  {evex} vpermd ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
evex_21517:
  {evex} vpermd ymm17{k1}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_21518:
  {evex} vpermd ymm17{k2}, ymm18, ymmword ptr [r13+r12*4+64]
evex_21519:
  {evex} vpermd ymm17{k2}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_21520:
  {evex} vpermd ymm17{k3}, ymm18, ymmword ptr [r13+r12*4+64]
evex_21521:
  {evex} vpermd ymm17{k3}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_21522:
  {evex} vpermd ymm17{k4}, ymm18, ymmword ptr [r13+r12*4+64]
evex_21523:
  {evex} vpermd ymm17{k4}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_21524:
  {evex} vpermd ymm17{k5}, ymm18, ymmword ptr [r13+r12*4+64]
evex_21525:
  {evex} vpermd ymm17{k5}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_21526:
  {evex} vpermd ymm17{k6}, ymm18, ymmword ptr [r13+r12*4+64]
evex_21527:
  {evex} vpermd ymm17{k6}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_21528:
  {evex} vpermd ymm17{k7}, ymm18, ymmword ptr [r13+r12*4+64]
evex_21529:
  {evex} vpermd ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_21530:
  {evex} vpermd ymm17{k1}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_21531:
  {evex} vpermd ymm17{k1}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_21532:
  {evex} vpermd ymm17{k2}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_21533:
  {evex} vpermd ymm17{k2}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_21534:
  {evex} vpermd ymm17{k3}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_21535:
  {evex} vpermd ymm17{k3}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_21536:
  {evex} vpermd ymm17{k4}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_21537:
  {evex} vpermd ymm17{k4}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_21538:
  {evex} vpermd ymm17{k5}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_21539:
  {evex} vpermd ymm17{k5}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_21540:
  {evex} vpermd ymm17{k6}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_21541:
  {evex} vpermd ymm17{k6}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_21542:
  {evex} vpermd ymm17{k7}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_21543:
  {evex} vpermd ymm17{k7}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_21544:
  {evex} vpermd zmm17{k1}, zmm18, zmm31
evex_21545:
  {evex} vpermd zmm17{k1}{z}, zmm18, zmm31
evex_21546:
  {evex} vpermd zmm17{k2}, zmm18, zmm31
evex_21547:
  {evex} vpermd zmm17{k2}{z}, zmm18, zmm31
evex_21548:
  {evex} vpermd zmm17{k3}, zmm18, zmm31
evex_21549:
  {evex} vpermd zmm17{k3}{z}, zmm18, zmm31
evex_21550:
  {evex} vpermd zmm17{k4}, zmm18, zmm31
evex_21551:
  {evex} vpermd zmm17{k4}{z}, zmm18, zmm31
evex_21552:
  {evex} vpermd zmm17{k5}, zmm18, zmm31
evex_21553:
  {evex} vpermd zmm17{k5}{z}, zmm18, zmm31
evex_21554:
  {evex} vpermd zmm17{k6}, zmm18, zmm31
evex_21555:
  {evex} vpermd zmm17{k6}{z}, zmm18, zmm31
evex_21556:
  {evex} vpermd zmm17{k7}, zmm18, zmm31
evex_21557:
  {evex} vpermd zmm17{k7}{z}, zmm18, zmm31
evex_21558:
  {evex} vpermd zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
evex_21559:
  {evex} vpermd zmm17{k1}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_21560:
  {evex} vpermd zmm17{k2}, zmm18, zmmword ptr [r13+r12*4+64]
evex_21561:
  {evex} vpermd zmm17{k2}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_21562:
  {evex} vpermd zmm17{k3}, zmm18, zmmword ptr [r13+r12*4+64]
evex_21563:
  {evex} vpermd zmm17{k3}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_21564:
  {evex} vpermd zmm17{k4}, zmm18, zmmword ptr [r13+r12*4+64]
evex_21565:
  {evex} vpermd zmm17{k4}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_21566:
  {evex} vpermd zmm17{k5}, zmm18, zmmword ptr [r13+r12*4+64]
evex_21567:
  {evex} vpermd zmm17{k5}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_21568:
  {evex} vpermd zmm17{k6}, zmm18, zmmword ptr [r13+r12*4+64]
evex_21569:
  {evex} vpermd zmm17{k6}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_21570:
  {evex} vpermd zmm17{k7}, zmm18, zmmword ptr [r13+r12*4+64]
evex_21571:
  {evex} vpermd zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_21572:
  {evex} vpermd zmm17{k1}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_21573:
  {evex} vpermd zmm17{k1}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_21574:
  {evex} vpermd zmm17{k2}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_21575:
  {evex} vpermd zmm17{k2}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_21576:
  {evex} vpermd zmm17{k3}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_21577:
  {evex} vpermd zmm17{k3}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_21578:
  {evex} vpermd zmm17{k4}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_21579:
  {evex} vpermd zmm17{k4}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_21580:
  {evex} vpermd zmm17{k5}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_21581:
  {evex} vpermd zmm17{k5}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_21582:
  {evex} vpermd zmm17{k6}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_21583:
  {evex} vpermd zmm17{k6}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_21584:
  {evex} vpermd zmm17{k7}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_21585:
  {evex} vpermd zmm17{k7}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_21586:
  {evex} vpermq ymm17{k1}, ymm18, ymm31
evex_21587:
  {evex} vpermq ymm17{k1}{z}, ymm18, ymm31
evex_21588:
  {evex} vpermq ymm17{k2}, ymm18, ymm31
evex_21589:
  {evex} vpermq ymm17{k2}{z}, ymm18, ymm31
evex_21590:
  {evex} vpermq ymm17{k3}, ymm18, ymm31
evex_21591:
  {evex} vpermq ymm17{k3}{z}, ymm18, ymm31
evex_21592:
  {evex} vpermq ymm17{k4}, ymm18, ymm31
evex_21593:
  {evex} vpermq ymm17{k4}{z}, ymm18, ymm31
evex_21594:
  {evex} vpermq ymm17{k5}, ymm18, ymm31
evex_21595:
  {evex} vpermq ymm17{k5}{z}, ymm18, ymm31
evex_21596:
  {evex} vpermq ymm17{k6}, ymm18, ymm31
evex_21597:
  {evex} vpermq ymm17{k6}{z}, ymm18, ymm31
evex_21598:
  {evex} vpermq ymm17{k7}, ymm18, ymm31
evex_21599:
  {evex} vpermq ymm17{k7}{z}, ymm18, ymm31
evex_21600:
  {evex} vpermq ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
evex_21601:
  {evex} vpermq ymm17{k1}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_21602:
  {evex} vpermq ymm17{k2}, ymm18, ymmword ptr [r13+r12*4+64]
evex_21603:
  {evex} vpermq ymm17{k2}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_21604:
  {evex} vpermq ymm17{k3}, ymm18, ymmword ptr [r13+r12*4+64]
evex_21605:
  {evex} vpermq ymm17{k3}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_21606:
  {evex} vpermq ymm17{k4}, ymm18, ymmword ptr [r13+r12*4+64]
evex_21607:
  {evex} vpermq ymm17{k4}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_21608:
  {evex} vpermq ymm17{k5}, ymm18, ymmword ptr [r13+r12*4+64]
evex_21609:
  {evex} vpermq ymm17{k5}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_21610:
  {evex} vpermq ymm17{k6}, ymm18, ymmword ptr [r13+r12*4+64]
evex_21611:
  {evex} vpermq ymm17{k6}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_21612:
  {evex} vpermq ymm17{k7}, ymm18, ymmword ptr [r13+r12*4+64]
evex_21613:
  {evex} vpermq ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_21614:
  {evex} vpermq ymm17{k1}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_21615:
  {evex} vpermq ymm17{k1}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_21616:
  {evex} vpermq ymm17{k2}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_21617:
  {evex} vpermq ymm17{k2}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_21618:
  {evex} vpermq ymm17{k3}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_21619:
  {evex} vpermq ymm17{k3}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_21620:
  {evex} vpermq ymm17{k4}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_21621:
  {evex} vpermq ymm17{k4}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_21622:
  {evex} vpermq ymm17{k5}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_21623:
  {evex} vpermq ymm17{k5}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_21624:
  {evex} vpermq ymm17{k6}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_21625:
  {evex} vpermq ymm17{k6}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_21626:
  {evex} vpermq ymm17{k7}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_21627:
  {evex} vpermq ymm17{k7}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_21628:
  {evex} vpermq zmm17{k1}, zmm18, zmm31
evex_21629:
  {evex} vpermq zmm17{k1}{z}, zmm18, zmm31
evex_21630:
  {evex} vpermq zmm17{k2}, zmm18, zmm31
evex_21631:
  {evex} vpermq zmm17{k2}{z}, zmm18, zmm31
evex_21632:
  {evex} vpermq zmm17{k3}, zmm18, zmm31
evex_21633:
  {evex} vpermq zmm17{k3}{z}, zmm18, zmm31
evex_21634:
  {evex} vpermq zmm17{k4}, zmm18, zmm31
evex_21635:
  {evex} vpermq zmm17{k4}{z}, zmm18, zmm31
evex_21636:
  {evex} vpermq zmm17{k5}, zmm18, zmm31
evex_21637:
  {evex} vpermq zmm17{k5}{z}, zmm18, zmm31
evex_21638:
  {evex} vpermq zmm17{k6}, zmm18, zmm31
evex_21639:
  {evex} vpermq zmm17{k6}{z}, zmm18, zmm31
evex_21640:
  {evex} vpermq zmm17{k7}, zmm18, zmm31
evex_21641:
  {evex} vpermq zmm17{k7}{z}, zmm18, zmm31
evex_21642:
  {evex} vpermq zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
evex_21643:
  {evex} vpermq zmm17{k1}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_21644:
  {evex} vpermq zmm17{k2}, zmm18, zmmword ptr [r13+r12*4+64]
evex_21645:
  {evex} vpermq zmm17{k2}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_21646:
  {evex} vpermq zmm17{k3}, zmm18, zmmword ptr [r13+r12*4+64]
evex_21647:
  {evex} vpermq zmm17{k3}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_21648:
  {evex} vpermq zmm17{k4}, zmm18, zmmword ptr [r13+r12*4+64]
evex_21649:
  {evex} vpermq zmm17{k4}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_21650:
  {evex} vpermq zmm17{k5}, zmm18, zmmword ptr [r13+r12*4+64]
evex_21651:
  {evex} vpermq zmm17{k5}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_21652:
  {evex} vpermq zmm17{k6}, zmm18, zmmword ptr [r13+r12*4+64]
evex_21653:
  {evex} vpermq zmm17{k6}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_21654:
  {evex} vpermq zmm17{k7}, zmm18, zmmword ptr [r13+r12*4+64]
evex_21655:
  {evex} vpermq zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_21656:
  {evex} vpermq zmm17{k1}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_21657:
  {evex} vpermq zmm17{k1}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_21658:
  {evex} vpermq zmm17{k2}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_21659:
  {evex} vpermq zmm17{k2}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_21660:
  {evex} vpermq zmm17{k3}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_21661:
  {evex} vpermq zmm17{k3}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_21662:
  {evex} vpermq zmm17{k4}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_21663:
  {evex} vpermq zmm17{k4}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_21664:
  {evex} vpermq zmm17{k5}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_21665:
  {evex} vpermq zmm17{k5}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_21666:
  {evex} vpermq zmm17{k6}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_21667:
  {evex} vpermq zmm17{k6}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_21668:
  {evex} vpermq zmm17{k7}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_21669:
  {evex} vpermq zmm17{k7}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_21670:
  {evex} vpermps ymm17{k1}, ymm18, ymm31
evex_21671:
  {evex} vpermps ymm17{k1}{z}, ymm18, ymm31
evex_21672:
  {evex} vpermps ymm17{k2}, ymm18, ymm31
evex_21673:
  {evex} vpermps ymm17{k2}{z}, ymm18, ymm31
evex_21674:
  {evex} vpermps ymm17{k3}, ymm18, ymm31
evex_21675:
  {evex} vpermps ymm17{k3}{z}, ymm18, ymm31
evex_21676:
  {evex} vpermps ymm17{k4}, ymm18, ymm31
evex_21677:
  {evex} vpermps ymm17{k4}{z}, ymm18, ymm31
evex_21678:
  {evex} vpermps ymm17{k5}, ymm18, ymm31
evex_21679:
  {evex} vpermps ymm17{k5}{z}, ymm18, ymm31
evex_21680:
  {evex} vpermps ymm17{k6}, ymm18, ymm31
evex_21681:
  {evex} vpermps ymm17{k6}{z}, ymm18, ymm31
evex_21682:
  {evex} vpermps ymm17{k7}, ymm18, ymm31
evex_21683:
  {evex} vpermps ymm17{k7}{z}, ymm18, ymm31
evex_21684:
  {evex} vpermps ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
evex_21685:
  {evex} vpermps ymm17{k1}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_21686:
  {evex} vpermps ymm17{k2}, ymm18, ymmword ptr [r13+r12*4+64]
evex_21687:
  {evex} vpermps ymm17{k2}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_21688:
  {evex} vpermps ymm17{k3}, ymm18, ymmword ptr [r13+r12*4+64]
evex_21689:
  {evex} vpermps ymm17{k3}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_21690:
  {evex} vpermps ymm17{k4}, ymm18, ymmword ptr [r13+r12*4+64]
evex_21691:
  {evex} vpermps ymm17{k4}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_21692:
  {evex} vpermps ymm17{k5}, ymm18, ymmword ptr [r13+r12*4+64]
evex_21693:
  {evex} vpermps ymm17{k5}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_21694:
  {evex} vpermps ymm17{k6}, ymm18, ymmword ptr [r13+r12*4+64]
evex_21695:
  {evex} vpermps ymm17{k6}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_21696:
  {evex} vpermps ymm17{k7}, ymm18, ymmword ptr [r13+r12*4+64]
evex_21697:
  {evex} vpermps ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_21698:
  {evex} vpermps ymm17{k1}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_21699:
  {evex} vpermps ymm17{k1}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_21700:
  {evex} vpermps ymm17{k2}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_21701:
  {evex} vpermps ymm17{k2}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_21702:
  {evex} vpermps ymm17{k3}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_21703:
  {evex} vpermps ymm17{k3}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_21704:
  {evex} vpermps ymm17{k4}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_21705:
  {evex} vpermps ymm17{k4}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_21706:
  {evex} vpermps ymm17{k5}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_21707:
  {evex} vpermps ymm17{k5}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_21708:
  {evex} vpermps ymm17{k6}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_21709:
  {evex} vpermps ymm17{k6}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_21710:
  {evex} vpermps ymm17{k7}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_21711:
  {evex} vpermps ymm17{k7}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_21712:
  {evex} vpermps zmm17{k1}, zmm18, zmm31
evex_21713:
  {evex} vpermps zmm17{k1}{z}, zmm18, zmm31
evex_21714:
  {evex} vpermps zmm17{k2}, zmm18, zmm31
evex_21715:
  {evex} vpermps zmm17{k2}{z}, zmm18, zmm31
evex_21716:
  {evex} vpermps zmm17{k3}, zmm18, zmm31
evex_21717:
  {evex} vpermps zmm17{k3}{z}, zmm18, zmm31
evex_21718:
  {evex} vpermps zmm17{k4}, zmm18, zmm31
evex_21719:
  {evex} vpermps zmm17{k4}{z}, zmm18, zmm31
evex_21720:
  {evex} vpermps zmm17{k5}, zmm18, zmm31
evex_21721:
  {evex} vpermps zmm17{k5}{z}, zmm18, zmm31
evex_21722:
  {evex} vpermps zmm17{k6}, zmm18, zmm31
evex_21723:
  {evex} vpermps zmm17{k6}{z}, zmm18, zmm31
evex_21724:
  {evex} vpermps zmm17{k7}, zmm18, zmm31
evex_21725:
  {evex} vpermps zmm17{k7}{z}, zmm18, zmm31
evex_21726:
  {evex} vpermps zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
evex_21727:
  {evex} vpermps zmm17{k1}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_21728:
  {evex} vpermps zmm17{k2}, zmm18, zmmword ptr [r13+r12*4+64]
evex_21729:
  {evex} vpermps zmm17{k2}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_21730:
  {evex} vpermps zmm17{k3}, zmm18, zmmword ptr [r13+r12*4+64]
evex_21731:
  {evex} vpermps zmm17{k3}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_21732:
  {evex} vpermps zmm17{k4}, zmm18, zmmword ptr [r13+r12*4+64]
evex_21733:
  {evex} vpermps zmm17{k4}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_21734:
  {evex} vpermps zmm17{k5}, zmm18, zmmword ptr [r13+r12*4+64]
evex_21735:
  {evex} vpermps zmm17{k5}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_21736:
  {evex} vpermps zmm17{k6}, zmm18, zmmword ptr [r13+r12*4+64]
evex_21737:
  {evex} vpermps zmm17{k6}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_21738:
  {evex} vpermps zmm17{k7}, zmm18, zmmword ptr [r13+r12*4+64]
evex_21739:
  {evex} vpermps zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_21740:
  {evex} vpermps zmm17{k1}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_21741:
  {evex} vpermps zmm17{k1}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_21742:
  {evex} vpermps zmm17{k2}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_21743:
  {evex} vpermps zmm17{k2}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_21744:
  {evex} vpermps zmm17{k3}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_21745:
  {evex} vpermps zmm17{k3}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_21746:
  {evex} vpermps zmm17{k4}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_21747:
  {evex} vpermps zmm17{k4}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_21748:
  {evex} vpermps zmm17{k5}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_21749:
  {evex} vpermps zmm17{k5}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_21750:
  {evex} vpermps zmm17{k6}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_21751:
  {evex} vpermps zmm17{k6}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_21752:
  {evex} vpermps zmm17{k7}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_21753:
  {evex} vpermps zmm17{k7}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_21754:
  {evex} vpermpd ymm17{k1}, ymm18, ymm31
evex_21755:
  {evex} vpermpd ymm17{k1}{z}, ymm18, ymm31
evex_21756:
  {evex} vpermpd ymm17{k2}, ymm18, ymm31
evex_21757:
  {evex} vpermpd ymm17{k2}{z}, ymm18, ymm31
evex_21758:
  {evex} vpermpd ymm17{k3}, ymm18, ymm31
evex_21759:
  {evex} vpermpd ymm17{k3}{z}, ymm18, ymm31
evex_21760:
  {evex} vpermpd ymm17{k4}, ymm18, ymm31
evex_21761:
  {evex} vpermpd ymm17{k4}{z}, ymm18, ymm31
evex_21762:
  {evex} vpermpd ymm17{k5}, ymm18, ymm31
evex_21763:
  {evex} vpermpd ymm17{k5}{z}, ymm18, ymm31
evex_21764:
  {evex} vpermpd ymm17{k6}, ymm18, ymm31
evex_21765:
  {evex} vpermpd ymm17{k6}{z}, ymm18, ymm31
evex_21766:
  {evex} vpermpd ymm17{k7}, ymm18, ymm31
evex_21767:
  {evex} vpermpd ymm17{k7}{z}, ymm18, ymm31
evex_21768:
  {evex} vpermpd ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
evex_21769:
  {evex} vpermpd ymm17{k1}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_21770:
  {evex} vpermpd ymm17{k2}, ymm18, ymmword ptr [r13+r12*4+64]
evex_21771:
  {evex} vpermpd ymm17{k2}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_21772:
  {evex} vpermpd ymm17{k3}, ymm18, ymmword ptr [r13+r12*4+64]
evex_21773:
  {evex} vpermpd ymm17{k3}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_21774:
  {evex} vpermpd ymm17{k4}, ymm18, ymmword ptr [r13+r12*4+64]
evex_21775:
  {evex} vpermpd ymm17{k4}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_21776:
  {evex} vpermpd ymm17{k5}, ymm18, ymmword ptr [r13+r12*4+64]
evex_21777:
  {evex} vpermpd ymm17{k5}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_21778:
  {evex} vpermpd ymm17{k6}, ymm18, ymmword ptr [r13+r12*4+64]
evex_21779:
  {evex} vpermpd ymm17{k6}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_21780:
  {evex} vpermpd ymm17{k7}, ymm18, ymmword ptr [r13+r12*4+64]
evex_21781:
  {evex} vpermpd ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_21782:
  {evex} vpermpd ymm17{k1}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_21783:
  {evex} vpermpd ymm17{k1}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_21784:
  {evex} vpermpd ymm17{k2}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_21785:
  {evex} vpermpd ymm17{k2}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_21786:
  {evex} vpermpd ymm17{k3}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_21787:
  {evex} vpermpd ymm17{k3}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_21788:
  {evex} vpermpd ymm17{k4}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_21789:
  {evex} vpermpd ymm17{k4}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_21790:
  {evex} vpermpd ymm17{k5}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_21791:
  {evex} vpermpd ymm17{k5}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_21792:
  {evex} vpermpd ymm17{k6}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_21793:
  {evex} vpermpd ymm17{k6}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_21794:
  {evex} vpermpd ymm17{k7}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_21795:
  {evex} vpermpd ymm17{k7}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_21796:
  {evex} vpermpd zmm17{k1}, zmm18, zmm31
evex_21797:
  {evex} vpermpd zmm17{k1}{z}, zmm18, zmm31
evex_21798:
  {evex} vpermpd zmm17{k2}, zmm18, zmm31
evex_21799:
  {evex} vpermpd zmm17{k2}{z}, zmm18, zmm31
evex_21800:
  {evex} vpermpd zmm17{k3}, zmm18, zmm31
evex_21801:
  {evex} vpermpd zmm17{k3}{z}, zmm18, zmm31
evex_21802:
  {evex} vpermpd zmm17{k4}, zmm18, zmm31
evex_21803:
  {evex} vpermpd zmm17{k4}{z}, zmm18, zmm31
evex_21804:
  {evex} vpermpd zmm17{k5}, zmm18, zmm31
evex_21805:
  {evex} vpermpd zmm17{k5}{z}, zmm18, zmm31
evex_21806:
  {evex} vpermpd zmm17{k6}, zmm18, zmm31
evex_21807:
  {evex} vpermpd zmm17{k6}{z}, zmm18, zmm31
evex_21808:
  {evex} vpermpd zmm17{k7}, zmm18, zmm31
evex_21809:
  {evex} vpermpd zmm17{k7}{z}, zmm18, zmm31
evex_21810:
  {evex} vpermpd zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
evex_21811:
  {evex} vpermpd zmm17{k1}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_21812:
  {evex} vpermpd zmm17{k2}, zmm18, zmmword ptr [r13+r12*4+64]
evex_21813:
  {evex} vpermpd zmm17{k2}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_21814:
  {evex} vpermpd zmm17{k3}, zmm18, zmmword ptr [r13+r12*4+64]
evex_21815:
  {evex} vpermpd zmm17{k3}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_21816:
  {evex} vpermpd zmm17{k4}, zmm18, zmmword ptr [r13+r12*4+64]
evex_21817:
  {evex} vpermpd zmm17{k4}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_21818:
  {evex} vpermpd zmm17{k5}, zmm18, zmmword ptr [r13+r12*4+64]
evex_21819:
  {evex} vpermpd zmm17{k5}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_21820:
  {evex} vpermpd zmm17{k6}, zmm18, zmmword ptr [r13+r12*4+64]
evex_21821:
  {evex} vpermpd zmm17{k6}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_21822:
  {evex} vpermpd zmm17{k7}, zmm18, zmmword ptr [r13+r12*4+64]
evex_21823:
  {evex} vpermpd zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_21824:
  {evex} vpermpd zmm17{k1}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_21825:
  {evex} vpermpd zmm17{k1}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_21826:
  {evex} vpermpd zmm17{k2}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_21827:
  {evex} vpermpd zmm17{k2}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_21828:
  {evex} vpermpd zmm17{k3}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_21829:
  {evex} vpermpd zmm17{k3}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_21830:
  {evex} vpermpd zmm17{k4}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_21831:
  {evex} vpermpd zmm17{k4}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_21832:
  {evex} vpermpd zmm17{k5}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_21833:
  {evex} vpermpd zmm17{k5}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_21834:
  {evex} vpermpd zmm17{k6}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_21835:
  {evex} vpermpd zmm17{k6}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_21836:
  {evex} vpermpd zmm17{k7}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_21837:
  {evex} vpermpd zmm17{k7}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_21838:
  {evex} vpermilps xmm17{k1}, xmm18, xmm31
evex_21839:
  {evex} vpermilps xmm17{k1}{z}, xmm18, xmm31
evex_21840:
  {evex} vpermilps xmm17{k2}, xmm18, xmm31
evex_21841:
  {evex} vpermilps xmm17{k2}{z}, xmm18, xmm31
evex_21842:
  {evex} vpermilps xmm17{k3}, xmm18, xmm31
evex_21843:
  {evex} vpermilps xmm17{k3}{z}, xmm18, xmm31
evex_21844:
  {evex} vpermilps xmm17{k4}, xmm18, xmm31
evex_21845:
  {evex} vpermilps xmm17{k4}{z}, xmm18, xmm31
evex_21846:
  {evex} vpermilps xmm17{k5}, xmm18, xmm31
evex_21847:
  {evex} vpermilps xmm17{k5}{z}, xmm18, xmm31
evex_21848:
  {evex} vpermilps xmm17{k6}, xmm18, xmm31
evex_21849:
  {evex} vpermilps xmm17{k6}{z}, xmm18, xmm31
evex_21850:
  {evex} vpermilps xmm17{k7}, xmm18, xmm31
evex_21851:
  {evex} vpermilps xmm17{k7}{z}, xmm18, xmm31
evex_21852:
  {evex} vpermilps xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
evex_21853:
  {evex} vpermilps xmm17{k1}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_21854:
  {evex} vpermilps xmm17{k2}, xmm18, xmmword ptr [r13+r12*4+64]
evex_21855:
  {evex} vpermilps xmm17{k2}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_21856:
  {evex} vpermilps xmm17{k3}, xmm18, xmmword ptr [r13+r12*4+64]
evex_21857:
  {evex} vpermilps xmm17{k3}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_21858:
  {evex} vpermilps xmm17{k4}, xmm18, xmmword ptr [r13+r12*4+64]
evex_21859:
  {evex} vpermilps xmm17{k4}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_21860:
  {evex} vpermilps xmm17{k5}, xmm18, xmmword ptr [r13+r12*4+64]
evex_21861:
  {evex} vpermilps xmm17{k5}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_21862:
  {evex} vpermilps xmm17{k6}, xmm18, xmmword ptr [r13+r12*4+64]
evex_21863:
  {evex} vpermilps xmm17{k6}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_21864:
  {evex} vpermilps xmm17{k7}, xmm18, xmmword ptr [r13+r12*4+64]
evex_21865:
  {evex} vpermilps xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_21866:
  {evex} vpermilps xmm17{k1}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_21867:
  {evex} vpermilps xmm17{k1}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_21868:
  {evex} vpermilps xmm17{k2}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_21869:
  {evex} vpermilps xmm17{k2}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_21870:
  {evex} vpermilps xmm17{k3}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_21871:
  {evex} vpermilps xmm17{k3}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_21872:
  {evex} vpermilps xmm17{k4}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_21873:
  {evex} vpermilps xmm17{k4}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_21874:
  {evex} vpermilps xmm17{k5}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_21875:
  {evex} vpermilps xmm17{k5}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_21876:
  {evex} vpermilps xmm17{k6}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_21877:
  {evex} vpermilps xmm17{k6}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_21878:
  {evex} vpermilps xmm17{k7}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_21879:
  {evex} vpermilps xmm17{k7}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_21880:
  {evex} vpermilps ymm17{k1}, ymm18, ymm31
evex_21881:
  {evex} vpermilps ymm17{k1}{z}, ymm18, ymm31
evex_21882:
  {evex} vpermilps ymm17{k2}, ymm18, ymm31
evex_21883:
  {evex} vpermilps ymm17{k2}{z}, ymm18, ymm31
evex_21884:
  {evex} vpermilps ymm17{k3}, ymm18, ymm31
evex_21885:
  {evex} vpermilps ymm17{k3}{z}, ymm18, ymm31
evex_21886:
  {evex} vpermilps ymm17{k4}, ymm18, ymm31
evex_21887:
  {evex} vpermilps ymm17{k4}{z}, ymm18, ymm31
evex_21888:
  {evex} vpermilps ymm17{k5}, ymm18, ymm31
evex_21889:
  {evex} vpermilps ymm17{k5}{z}, ymm18, ymm31
evex_21890:
  {evex} vpermilps ymm17{k6}, ymm18, ymm31
evex_21891:
  {evex} vpermilps ymm17{k6}{z}, ymm18, ymm31
evex_21892:
  {evex} vpermilps ymm17{k7}, ymm18, ymm31
evex_21893:
  {evex} vpermilps ymm17{k7}{z}, ymm18, ymm31
evex_21894:
  {evex} vpermilps ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
evex_21895:
  {evex} vpermilps ymm17{k1}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_21896:
  {evex} vpermilps ymm17{k2}, ymm18, ymmword ptr [r13+r12*4+64]
evex_21897:
  {evex} vpermilps ymm17{k2}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_21898:
  {evex} vpermilps ymm17{k3}, ymm18, ymmword ptr [r13+r12*4+64]
evex_21899:
  {evex} vpermilps ymm17{k3}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_21900:
  {evex} vpermilps ymm17{k4}, ymm18, ymmword ptr [r13+r12*4+64]
evex_21901:
  {evex} vpermilps ymm17{k4}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_21902:
  {evex} vpermilps ymm17{k5}, ymm18, ymmword ptr [r13+r12*4+64]
evex_21903:
  {evex} vpermilps ymm17{k5}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_21904:
  {evex} vpermilps ymm17{k6}, ymm18, ymmword ptr [r13+r12*4+64]
evex_21905:
  {evex} vpermilps ymm17{k6}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_21906:
  {evex} vpermilps ymm17{k7}, ymm18, ymmword ptr [r13+r12*4+64]
evex_21907:
  {evex} vpermilps ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_21908:
  {evex} vpermilps ymm17{k1}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_21909:
  {evex} vpermilps ymm17{k1}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_21910:
  {evex} vpermilps ymm17{k2}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_21911:
  {evex} vpermilps ymm17{k2}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_21912:
  {evex} vpermilps ymm17{k3}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_21913:
  {evex} vpermilps ymm17{k3}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_21914:
  {evex} vpermilps ymm17{k4}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_21915:
  {evex} vpermilps ymm17{k4}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_21916:
  {evex} vpermilps ymm17{k5}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_21917:
  {evex} vpermilps ymm17{k5}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_21918:
  {evex} vpermilps ymm17{k6}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_21919:
  {evex} vpermilps ymm17{k6}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_21920:
  {evex} vpermilps ymm17{k7}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_21921:
  {evex} vpermilps ymm17{k7}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_21922:
  {evex} vpermilps zmm17{k1}, zmm18, zmm31
evex_21923:
  {evex} vpermilps zmm17{k1}{z}, zmm18, zmm31
evex_21924:
  {evex} vpermilps zmm17{k2}, zmm18, zmm31
evex_21925:
  {evex} vpermilps zmm17{k2}{z}, zmm18, zmm31
evex_21926:
  {evex} vpermilps zmm17{k3}, zmm18, zmm31
evex_21927:
  {evex} vpermilps zmm17{k3}{z}, zmm18, zmm31
evex_21928:
  {evex} vpermilps zmm17{k4}, zmm18, zmm31
evex_21929:
  {evex} vpermilps zmm17{k4}{z}, zmm18, zmm31
evex_21930:
  {evex} vpermilps zmm17{k5}, zmm18, zmm31
evex_21931:
  {evex} vpermilps zmm17{k5}{z}, zmm18, zmm31
evex_21932:
  {evex} vpermilps zmm17{k6}, zmm18, zmm31
evex_21933:
  {evex} vpermilps zmm17{k6}{z}, zmm18, zmm31
evex_21934:
  {evex} vpermilps zmm17{k7}, zmm18, zmm31
evex_21935:
  {evex} vpermilps zmm17{k7}{z}, zmm18, zmm31
evex_21936:
  {evex} vpermilps zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
evex_21937:
  {evex} vpermilps zmm17{k1}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_21938:
  {evex} vpermilps zmm17{k2}, zmm18, zmmword ptr [r13+r12*4+64]
evex_21939:
  {evex} vpermilps zmm17{k2}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_21940:
  {evex} vpermilps zmm17{k3}, zmm18, zmmword ptr [r13+r12*4+64]
evex_21941:
  {evex} vpermilps zmm17{k3}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_21942:
  {evex} vpermilps zmm17{k4}, zmm18, zmmword ptr [r13+r12*4+64]
evex_21943:
  {evex} vpermilps zmm17{k4}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_21944:
  {evex} vpermilps zmm17{k5}, zmm18, zmmword ptr [r13+r12*4+64]
evex_21945:
  {evex} vpermilps zmm17{k5}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_21946:
  {evex} vpermilps zmm17{k6}, zmm18, zmmword ptr [r13+r12*4+64]
evex_21947:
  {evex} vpermilps zmm17{k6}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_21948:
  {evex} vpermilps zmm17{k7}, zmm18, zmmword ptr [r13+r12*4+64]
evex_21949:
  {evex} vpermilps zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_21950:
  {evex} vpermilps zmm17{k1}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_21951:
  {evex} vpermilps zmm17{k1}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_21952:
  {evex} vpermilps zmm17{k2}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_21953:
  {evex} vpermilps zmm17{k2}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_21954:
  {evex} vpermilps zmm17{k3}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_21955:
  {evex} vpermilps zmm17{k3}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_21956:
  {evex} vpermilps zmm17{k4}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_21957:
  {evex} vpermilps zmm17{k4}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_21958:
  {evex} vpermilps zmm17{k5}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_21959:
  {evex} vpermilps zmm17{k5}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_21960:
  {evex} vpermilps zmm17{k6}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_21961:
  {evex} vpermilps zmm17{k6}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_21962:
  {evex} vpermilps zmm17{k7}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_21963:
  {evex} vpermilps zmm17{k7}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_21964:
  {evex} vpermilpd xmm17{k1}, xmm18, xmm31
evex_21965:
  {evex} vpermilpd xmm17{k1}{z}, xmm18, xmm31
evex_21966:
  {evex} vpermilpd xmm17{k2}, xmm18, xmm31
evex_21967:
  {evex} vpermilpd xmm17{k2}{z}, xmm18, xmm31
evex_21968:
  {evex} vpermilpd xmm17{k3}, xmm18, xmm31
evex_21969:
  {evex} vpermilpd xmm17{k3}{z}, xmm18, xmm31
evex_21970:
  {evex} vpermilpd xmm17{k4}, xmm18, xmm31
evex_21971:
  {evex} vpermilpd xmm17{k4}{z}, xmm18, xmm31
evex_21972:
  {evex} vpermilpd xmm17{k5}, xmm18, xmm31
evex_21973:
  {evex} vpermilpd xmm17{k5}{z}, xmm18, xmm31
evex_21974:
  {evex} vpermilpd xmm17{k6}, xmm18, xmm31
evex_21975:
  {evex} vpermilpd xmm17{k6}{z}, xmm18, xmm31
evex_21976:
  {evex} vpermilpd xmm17{k7}, xmm18, xmm31
evex_21977:
  {evex} vpermilpd xmm17{k7}{z}, xmm18, xmm31
evex_21978:
  {evex} vpermilpd xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
evex_21979:
  {evex} vpermilpd xmm17{k1}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_21980:
  {evex} vpermilpd xmm17{k2}, xmm18, xmmword ptr [r13+r12*4+64]
evex_21981:
  {evex} vpermilpd xmm17{k2}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_21982:
  {evex} vpermilpd xmm17{k3}, xmm18, xmmword ptr [r13+r12*4+64]
evex_21983:
  {evex} vpermilpd xmm17{k3}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_21984:
  {evex} vpermilpd xmm17{k4}, xmm18, xmmword ptr [r13+r12*4+64]
evex_21985:
  {evex} vpermilpd xmm17{k4}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_21986:
  {evex} vpermilpd xmm17{k5}, xmm18, xmmword ptr [r13+r12*4+64]
evex_21987:
  {evex} vpermilpd xmm17{k5}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_21988:
  {evex} vpermilpd xmm17{k6}, xmm18, xmmword ptr [r13+r12*4+64]
evex_21989:
  {evex} vpermilpd xmm17{k6}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_21990:
  {evex} vpermilpd xmm17{k7}, xmm18, xmmword ptr [r13+r12*4+64]
evex_21991:
  {evex} vpermilpd xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_21992:
  {evex} vpermilpd xmm17{k1}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_21993:
  {evex} vpermilpd xmm17{k1}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_21994:
  {evex} vpermilpd xmm17{k2}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_21995:
  {evex} vpermilpd xmm17{k2}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_21996:
  {evex} vpermilpd xmm17{k3}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_21997:
  {evex} vpermilpd xmm17{k3}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_21998:
  {evex} vpermilpd xmm17{k4}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_21999:
  {evex} vpermilpd xmm17{k4}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_22000:
  {evex} vpermilpd xmm17{k5}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_22001:
  {evex} vpermilpd xmm17{k5}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_22002:
  {evex} vpermilpd xmm17{k6}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_22003:
  {evex} vpermilpd xmm17{k6}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_22004:
  {evex} vpermilpd xmm17{k7}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_22005:
  {evex} vpermilpd xmm17{k7}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_22006:
  {evex} vpermilpd ymm17{k1}, ymm18, ymm31
evex_22007:
  {evex} vpermilpd ymm17{k1}{z}, ymm18, ymm31
evex_22008:
  {evex} vpermilpd ymm17{k2}, ymm18, ymm31
evex_22009:
  {evex} vpermilpd ymm17{k2}{z}, ymm18, ymm31
evex_22010:
  {evex} vpermilpd ymm17{k3}, ymm18, ymm31
evex_22011:
  {evex} vpermilpd ymm17{k3}{z}, ymm18, ymm31
evex_22012:
  {evex} vpermilpd ymm17{k4}, ymm18, ymm31
evex_22013:
  {evex} vpermilpd ymm17{k4}{z}, ymm18, ymm31
evex_22014:
  {evex} vpermilpd ymm17{k5}, ymm18, ymm31
evex_22015:
  {evex} vpermilpd ymm17{k5}{z}, ymm18, ymm31
evex_22016:
  {evex} vpermilpd ymm17{k6}, ymm18, ymm31
evex_22017:
  {evex} vpermilpd ymm17{k6}{z}, ymm18, ymm31
evex_22018:
  {evex} vpermilpd ymm17{k7}, ymm18, ymm31
evex_22019:
  {evex} vpermilpd ymm17{k7}{z}, ymm18, ymm31
evex_22020:
  {evex} vpermilpd ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
evex_22021:
  {evex} vpermilpd ymm17{k1}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_22022:
  {evex} vpermilpd ymm17{k2}, ymm18, ymmword ptr [r13+r12*4+64]
evex_22023:
  {evex} vpermilpd ymm17{k2}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_22024:
  {evex} vpermilpd ymm17{k3}, ymm18, ymmword ptr [r13+r12*4+64]
evex_22025:
  {evex} vpermilpd ymm17{k3}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_22026:
  {evex} vpermilpd ymm17{k4}, ymm18, ymmword ptr [r13+r12*4+64]
evex_22027:
  {evex} vpermilpd ymm17{k4}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_22028:
  {evex} vpermilpd ymm17{k5}, ymm18, ymmword ptr [r13+r12*4+64]
evex_22029:
  {evex} vpermilpd ymm17{k5}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_22030:
  {evex} vpermilpd ymm17{k6}, ymm18, ymmword ptr [r13+r12*4+64]
evex_22031:
  {evex} vpermilpd ymm17{k6}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_22032:
  {evex} vpermilpd ymm17{k7}, ymm18, ymmword ptr [r13+r12*4+64]
evex_22033:
  {evex} vpermilpd ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_22034:
  {evex} vpermilpd ymm17{k1}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_22035:
  {evex} vpermilpd ymm17{k1}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_22036:
  {evex} vpermilpd ymm17{k2}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_22037:
  {evex} vpermilpd ymm17{k2}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_22038:
  {evex} vpermilpd ymm17{k3}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_22039:
  {evex} vpermilpd ymm17{k3}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_22040:
  {evex} vpermilpd ymm17{k4}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_22041:
  {evex} vpermilpd ymm17{k4}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_22042:
  {evex} vpermilpd ymm17{k5}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_22043:
  {evex} vpermilpd ymm17{k5}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_22044:
  {evex} vpermilpd ymm17{k6}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_22045:
  {evex} vpermilpd ymm17{k6}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_22046:
  {evex} vpermilpd ymm17{k7}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_22047:
  {evex} vpermilpd ymm17{k7}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_22048:
  {evex} vpermilpd zmm17{k1}, zmm18, zmm31
evex_22049:
  {evex} vpermilpd zmm17{k1}{z}, zmm18, zmm31
evex_22050:
  {evex} vpermilpd zmm17{k2}, zmm18, zmm31
evex_22051:
  {evex} vpermilpd zmm17{k2}{z}, zmm18, zmm31
evex_22052:
  {evex} vpermilpd zmm17{k3}, zmm18, zmm31
evex_22053:
  {evex} vpermilpd zmm17{k3}{z}, zmm18, zmm31
evex_22054:
  {evex} vpermilpd zmm17{k4}, zmm18, zmm31
evex_22055:
  {evex} vpermilpd zmm17{k4}{z}, zmm18, zmm31
evex_22056:
  {evex} vpermilpd zmm17{k5}, zmm18, zmm31
evex_22057:
  {evex} vpermilpd zmm17{k5}{z}, zmm18, zmm31
evex_22058:
  {evex} vpermilpd zmm17{k6}, zmm18, zmm31
evex_22059:
  {evex} vpermilpd zmm17{k6}{z}, zmm18, zmm31
evex_22060:
  {evex} vpermilpd zmm17{k7}, zmm18, zmm31
evex_22061:
  {evex} vpermilpd zmm17{k7}{z}, zmm18, zmm31
evex_22062:
  {evex} vpermilpd zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
evex_22063:
  {evex} vpermilpd zmm17{k1}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_22064:
  {evex} vpermilpd zmm17{k2}, zmm18, zmmword ptr [r13+r12*4+64]
evex_22065:
  {evex} vpermilpd zmm17{k2}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_22066:
  {evex} vpermilpd zmm17{k3}, zmm18, zmmword ptr [r13+r12*4+64]
evex_22067:
  {evex} vpermilpd zmm17{k3}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_22068:
  {evex} vpermilpd zmm17{k4}, zmm18, zmmword ptr [r13+r12*4+64]
evex_22069:
  {evex} vpermilpd zmm17{k4}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_22070:
  {evex} vpermilpd zmm17{k5}, zmm18, zmmword ptr [r13+r12*4+64]
evex_22071:
  {evex} vpermilpd zmm17{k5}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_22072:
  {evex} vpermilpd zmm17{k6}, zmm18, zmmword ptr [r13+r12*4+64]
evex_22073:
  {evex} vpermilpd zmm17{k6}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_22074:
  {evex} vpermilpd zmm17{k7}, zmm18, zmmword ptr [r13+r12*4+64]
evex_22075:
  {evex} vpermilpd zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_22076:
  {evex} vpermilpd zmm17{k1}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_22077:
  {evex} vpermilpd zmm17{k1}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_22078:
  {evex} vpermilpd zmm17{k2}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_22079:
  {evex} vpermilpd zmm17{k2}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_22080:
  {evex} vpermilpd zmm17{k3}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_22081:
  {evex} vpermilpd zmm17{k3}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_22082:
  {evex} vpermilpd zmm17{k4}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_22083:
  {evex} vpermilpd zmm17{k4}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_22084:
  {evex} vpermilpd zmm17{k5}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_22085:
  {evex} vpermilpd zmm17{k5}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_22086:
  {evex} vpermilpd zmm17{k6}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_22087:
  {evex} vpermilpd zmm17{k6}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_22088:
  {evex} vpermilpd zmm17{k7}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_22089:
  {evex} vpermilpd zmm17{k7}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_22090:
  {evex} vunpcklps xmm17{k1}, xmm18, xmm31
evex_22091:
  {evex} vunpcklps xmm17{k1}{z}, xmm18, xmm31
evex_22092:
  {evex} vunpcklps xmm17{k2}, xmm18, xmm31
evex_22093:
  {evex} vunpcklps xmm17{k2}{z}, xmm18, xmm31
evex_22094:
  {evex} vunpcklps xmm17{k3}, xmm18, xmm31
evex_22095:
  {evex} vunpcklps xmm17{k3}{z}, xmm18, xmm31
evex_22096:
  {evex} vunpcklps xmm17{k4}, xmm18, xmm31
evex_22097:
  {evex} vunpcklps xmm17{k4}{z}, xmm18, xmm31
evex_22098:
  {evex} vunpcklps xmm17{k5}, xmm18, xmm31
evex_22099:
  {evex} vunpcklps xmm17{k5}{z}, xmm18, xmm31
evex_22100:
  {evex} vunpcklps xmm17{k6}, xmm18, xmm31
evex_22101:
  {evex} vunpcklps xmm17{k6}{z}, xmm18, xmm31
evex_22102:
  {evex} vunpcklps xmm17{k7}, xmm18, xmm31
evex_22103:
  {evex} vunpcklps xmm17{k7}{z}, xmm18, xmm31
evex_22104:
  {evex} vunpcklps xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
evex_22105:
  {evex} vunpcklps xmm17{k1}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_22106:
  {evex} vunpcklps xmm17{k2}, xmm18, xmmword ptr [r13+r12*4+64]
evex_22107:
  {evex} vunpcklps xmm17{k2}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_22108:
  {evex} vunpcklps xmm17{k3}, xmm18, xmmword ptr [r13+r12*4+64]
evex_22109:
  {evex} vunpcklps xmm17{k3}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_22110:
  {evex} vunpcklps xmm17{k4}, xmm18, xmmword ptr [r13+r12*4+64]
evex_22111:
  {evex} vunpcklps xmm17{k4}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_22112:
  {evex} vunpcklps xmm17{k5}, xmm18, xmmword ptr [r13+r12*4+64]
evex_22113:
  {evex} vunpcklps xmm17{k5}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_22114:
  {evex} vunpcklps xmm17{k6}, xmm18, xmmword ptr [r13+r12*4+64]
evex_22115:
  {evex} vunpcklps xmm17{k6}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_22116:
  {evex} vunpcklps xmm17{k7}, xmm18, xmmword ptr [r13+r12*4+64]
evex_22117:
  {evex} vunpcklps xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_22118:
  {evex} vunpcklps xmm17{k1}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_22119:
  {evex} vunpcklps xmm17{k1}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_22120:
  {evex} vunpcklps xmm17{k2}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_22121:
  {evex} vunpcklps xmm17{k2}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_22122:
  {evex} vunpcklps xmm17{k3}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_22123:
  {evex} vunpcklps xmm17{k3}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_22124:
  {evex} vunpcklps xmm17{k4}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_22125:
  {evex} vunpcklps xmm17{k4}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_22126:
  {evex} vunpcklps xmm17{k5}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_22127:
  {evex} vunpcklps xmm17{k5}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_22128:
  {evex} vunpcklps xmm17{k6}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_22129:
  {evex} vunpcklps xmm17{k6}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_22130:
  {evex} vunpcklps xmm17{k7}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_22131:
  {evex} vunpcklps xmm17{k7}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_22132:
  {evex} vunpcklps ymm17{k1}, ymm18, ymm31
evex_22133:
  {evex} vunpcklps ymm17{k1}{z}, ymm18, ymm31
evex_22134:
  {evex} vunpcklps ymm17{k2}, ymm18, ymm31
evex_22135:
  {evex} vunpcklps ymm17{k2}{z}, ymm18, ymm31
evex_22136:
  {evex} vunpcklps ymm17{k3}, ymm18, ymm31
evex_22137:
  {evex} vunpcklps ymm17{k3}{z}, ymm18, ymm31
evex_22138:
  {evex} vunpcklps ymm17{k4}, ymm18, ymm31
evex_22139:
  {evex} vunpcklps ymm17{k4}{z}, ymm18, ymm31
evex_22140:
  {evex} vunpcklps ymm17{k5}, ymm18, ymm31
evex_22141:
  {evex} vunpcklps ymm17{k5}{z}, ymm18, ymm31
evex_22142:
  {evex} vunpcklps ymm17{k6}, ymm18, ymm31
evex_22143:
  {evex} vunpcklps ymm17{k6}{z}, ymm18, ymm31
evex_22144:
  {evex} vunpcklps ymm17{k7}, ymm18, ymm31
evex_22145:
  {evex} vunpcklps ymm17{k7}{z}, ymm18, ymm31
evex_22146:
  {evex} vunpcklps ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
evex_22147:
  {evex} vunpcklps ymm17{k1}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_22148:
  {evex} vunpcklps ymm17{k2}, ymm18, ymmword ptr [r13+r12*4+64]
evex_22149:
  {evex} vunpcklps ymm17{k2}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_22150:
  {evex} vunpcklps ymm17{k3}, ymm18, ymmword ptr [r13+r12*4+64]
evex_22151:
  {evex} vunpcklps ymm17{k3}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_22152:
  {evex} vunpcklps ymm17{k4}, ymm18, ymmword ptr [r13+r12*4+64]
evex_22153:
  {evex} vunpcklps ymm17{k4}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_22154:
  {evex} vunpcklps ymm17{k5}, ymm18, ymmword ptr [r13+r12*4+64]
evex_22155:
  {evex} vunpcklps ymm17{k5}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_22156:
  {evex} vunpcklps ymm17{k6}, ymm18, ymmword ptr [r13+r12*4+64]
evex_22157:
  {evex} vunpcklps ymm17{k6}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_22158:
  {evex} vunpcklps ymm17{k7}, ymm18, ymmword ptr [r13+r12*4+64]
evex_22159:
  {evex} vunpcklps ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_22160:
  {evex} vunpcklps ymm17{k1}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_22161:
  {evex} vunpcklps ymm17{k1}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_22162:
  {evex} vunpcklps ymm17{k2}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_22163:
  {evex} vunpcklps ymm17{k2}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_22164:
  {evex} vunpcklps ymm17{k3}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_22165:
  {evex} vunpcklps ymm17{k3}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_22166:
  {evex} vunpcklps ymm17{k4}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_22167:
  {evex} vunpcklps ymm17{k4}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_22168:
  {evex} vunpcklps ymm17{k5}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_22169:
  {evex} vunpcklps ymm17{k5}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_22170:
  {evex} vunpcklps ymm17{k6}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_22171:
  {evex} vunpcklps ymm17{k6}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_22172:
  {evex} vunpcklps ymm17{k7}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_22173:
  {evex} vunpcklps ymm17{k7}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_22174:
  {evex} vunpcklps zmm17{k1}, zmm18, zmm31
evex_22175:
  {evex} vunpcklps zmm17{k1}{z}, zmm18, zmm31
evex_22176:
  {evex} vunpcklps zmm17{k2}, zmm18, zmm31
evex_22177:
  {evex} vunpcklps zmm17{k2}{z}, zmm18, zmm31
evex_22178:
  {evex} vunpcklps zmm17{k3}, zmm18, zmm31
evex_22179:
  {evex} vunpcklps zmm17{k3}{z}, zmm18, zmm31
evex_22180:
  {evex} vunpcklps zmm17{k4}, zmm18, zmm31
evex_22181:
  {evex} vunpcklps zmm17{k4}{z}, zmm18, zmm31
evex_22182:
  {evex} vunpcklps zmm17{k5}, zmm18, zmm31
evex_22183:
  {evex} vunpcklps zmm17{k5}{z}, zmm18, zmm31
evex_22184:
  {evex} vunpcklps zmm17{k6}, zmm18, zmm31
evex_22185:
  {evex} vunpcklps zmm17{k6}{z}, zmm18, zmm31
evex_22186:
  {evex} vunpcklps zmm17{k7}, zmm18, zmm31
evex_22187:
  {evex} vunpcklps zmm17{k7}{z}, zmm18, zmm31
evex_22188:
  {evex} vunpcklps zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
evex_22189:
  {evex} vunpcklps zmm17{k1}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_22190:
  {evex} vunpcklps zmm17{k2}, zmm18, zmmword ptr [r13+r12*4+64]
evex_22191:
  {evex} vunpcklps zmm17{k2}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_22192:
  {evex} vunpcklps zmm17{k3}, zmm18, zmmword ptr [r13+r12*4+64]
evex_22193:
  {evex} vunpcklps zmm17{k3}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_22194:
  {evex} vunpcklps zmm17{k4}, zmm18, zmmword ptr [r13+r12*4+64]
evex_22195:
  {evex} vunpcklps zmm17{k4}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_22196:
  {evex} vunpcklps zmm17{k5}, zmm18, zmmword ptr [r13+r12*4+64]
evex_22197:
  {evex} vunpcklps zmm17{k5}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_22198:
  {evex} vunpcklps zmm17{k6}, zmm18, zmmword ptr [r13+r12*4+64]
evex_22199:
  {evex} vunpcklps zmm17{k6}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_22200:
  {evex} vunpcklps zmm17{k7}, zmm18, zmmword ptr [r13+r12*4+64]
evex_22201:
  {evex} vunpcklps zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_22202:
  {evex} vunpcklps zmm17{k1}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_22203:
  {evex} vunpcklps zmm17{k1}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_22204:
  {evex} vunpcklps zmm17{k2}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_22205:
  {evex} vunpcklps zmm17{k2}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_22206:
  {evex} vunpcklps zmm17{k3}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_22207:
  {evex} vunpcklps zmm17{k3}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_22208:
  {evex} vunpcklps zmm17{k4}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_22209:
  {evex} vunpcklps zmm17{k4}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_22210:
  {evex} vunpcklps zmm17{k5}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_22211:
  {evex} vunpcklps zmm17{k5}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_22212:
  {evex} vunpcklps zmm17{k6}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_22213:
  {evex} vunpcklps zmm17{k6}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_22214:
  {evex} vunpcklps zmm17{k7}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_22215:
  {evex} vunpcklps zmm17{k7}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_22216:
  {evex} vunpcklpd xmm17{k1}, xmm18, xmm31
evex_22217:
  {evex} vunpcklpd xmm17{k1}{z}, xmm18, xmm31
evex_22218:
  {evex} vunpcklpd xmm17{k2}, xmm18, xmm31
evex_22219:
  {evex} vunpcklpd xmm17{k2}{z}, xmm18, xmm31
evex_22220:
  {evex} vunpcklpd xmm17{k3}, xmm18, xmm31
evex_22221:
  {evex} vunpcklpd xmm17{k3}{z}, xmm18, xmm31
evex_22222:
  {evex} vunpcklpd xmm17{k4}, xmm18, xmm31
evex_22223:
  {evex} vunpcklpd xmm17{k4}{z}, xmm18, xmm31
evex_22224:
  {evex} vunpcklpd xmm17{k5}, xmm18, xmm31
evex_22225:
  {evex} vunpcklpd xmm17{k5}{z}, xmm18, xmm31
evex_22226:
  {evex} vunpcklpd xmm17{k6}, xmm18, xmm31
evex_22227:
  {evex} vunpcklpd xmm17{k6}{z}, xmm18, xmm31
evex_22228:
  {evex} vunpcklpd xmm17{k7}, xmm18, xmm31
evex_22229:
  {evex} vunpcklpd xmm17{k7}{z}, xmm18, xmm31
evex_22230:
  {evex} vunpcklpd xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
evex_22231:
  {evex} vunpcklpd xmm17{k1}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_22232:
  {evex} vunpcklpd xmm17{k2}, xmm18, xmmword ptr [r13+r12*4+64]
evex_22233:
  {evex} vunpcklpd xmm17{k2}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_22234:
  {evex} vunpcklpd xmm17{k3}, xmm18, xmmword ptr [r13+r12*4+64]
evex_22235:
  {evex} vunpcklpd xmm17{k3}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_22236:
  {evex} vunpcklpd xmm17{k4}, xmm18, xmmword ptr [r13+r12*4+64]
evex_22237:
  {evex} vunpcklpd xmm17{k4}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_22238:
  {evex} vunpcklpd xmm17{k5}, xmm18, xmmword ptr [r13+r12*4+64]
evex_22239:
  {evex} vunpcklpd xmm17{k5}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_22240:
  {evex} vunpcklpd xmm17{k6}, xmm18, xmmword ptr [r13+r12*4+64]
evex_22241:
  {evex} vunpcklpd xmm17{k6}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_22242:
  {evex} vunpcklpd xmm17{k7}, xmm18, xmmword ptr [r13+r12*4+64]
evex_22243:
  {evex} vunpcklpd xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_22244:
  {evex} vunpcklpd xmm17{k1}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_22245:
  {evex} vunpcklpd xmm17{k1}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_22246:
  {evex} vunpcklpd xmm17{k2}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_22247:
  {evex} vunpcklpd xmm17{k2}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_22248:
  {evex} vunpcklpd xmm17{k3}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_22249:
  {evex} vunpcklpd xmm17{k3}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_22250:
  {evex} vunpcklpd xmm17{k4}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_22251:
  {evex} vunpcklpd xmm17{k4}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_22252:
  {evex} vunpcklpd xmm17{k5}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_22253:
  {evex} vunpcklpd xmm17{k5}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_22254:
  {evex} vunpcklpd xmm17{k6}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_22255:
  {evex} vunpcklpd xmm17{k6}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_22256:
  {evex} vunpcklpd xmm17{k7}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_22257:
  {evex} vunpcklpd xmm17{k7}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_22258:
  {evex} vunpcklpd ymm17{k1}, ymm18, ymm31
evex_22259:
  {evex} vunpcklpd ymm17{k1}{z}, ymm18, ymm31
evex_22260:
  {evex} vunpcklpd ymm17{k2}, ymm18, ymm31
evex_22261:
  {evex} vunpcklpd ymm17{k2}{z}, ymm18, ymm31
evex_22262:
  {evex} vunpcklpd ymm17{k3}, ymm18, ymm31
evex_22263:
  {evex} vunpcklpd ymm17{k3}{z}, ymm18, ymm31
evex_22264:
  {evex} vunpcklpd ymm17{k4}, ymm18, ymm31
evex_22265:
  {evex} vunpcklpd ymm17{k4}{z}, ymm18, ymm31
evex_22266:
  {evex} vunpcklpd ymm17{k5}, ymm18, ymm31
evex_22267:
  {evex} vunpcklpd ymm17{k5}{z}, ymm18, ymm31
evex_22268:
  {evex} vunpcklpd ymm17{k6}, ymm18, ymm31
evex_22269:
  {evex} vunpcklpd ymm17{k6}{z}, ymm18, ymm31
evex_22270:
  {evex} vunpcklpd ymm17{k7}, ymm18, ymm31
evex_22271:
  {evex} vunpcklpd ymm17{k7}{z}, ymm18, ymm31
evex_22272:
  {evex} vunpcklpd ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
evex_22273:
  {evex} vunpcklpd ymm17{k1}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_22274:
  {evex} vunpcklpd ymm17{k2}, ymm18, ymmword ptr [r13+r12*4+64]
evex_22275:
  {evex} vunpcklpd ymm17{k2}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_22276:
  {evex} vunpcklpd ymm17{k3}, ymm18, ymmword ptr [r13+r12*4+64]
evex_22277:
  {evex} vunpcklpd ymm17{k3}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_22278:
  {evex} vunpcklpd ymm17{k4}, ymm18, ymmword ptr [r13+r12*4+64]
evex_22279:
  {evex} vunpcklpd ymm17{k4}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_22280:
  {evex} vunpcklpd ymm17{k5}, ymm18, ymmword ptr [r13+r12*4+64]
evex_22281:
  {evex} vunpcklpd ymm17{k5}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_22282:
  {evex} vunpcklpd ymm17{k6}, ymm18, ymmword ptr [r13+r12*4+64]
evex_22283:
  {evex} vunpcklpd ymm17{k6}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_22284:
  {evex} vunpcklpd ymm17{k7}, ymm18, ymmword ptr [r13+r12*4+64]
evex_22285:
  {evex} vunpcklpd ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_22286:
  {evex} vunpcklpd ymm17{k1}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_22287:
  {evex} vunpcklpd ymm17{k1}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_22288:
  {evex} vunpcklpd ymm17{k2}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_22289:
  {evex} vunpcklpd ymm17{k2}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_22290:
  {evex} vunpcklpd ymm17{k3}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_22291:
  {evex} vunpcklpd ymm17{k3}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_22292:
  {evex} vunpcklpd ymm17{k4}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_22293:
  {evex} vunpcklpd ymm17{k4}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_22294:
  {evex} vunpcklpd ymm17{k5}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_22295:
  {evex} vunpcklpd ymm17{k5}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_22296:
  {evex} vunpcklpd ymm17{k6}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_22297:
  {evex} vunpcklpd ymm17{k6}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_22298:
  {evex} vunpcklpd ymm17{k7}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_22299:
  {evex} vunpcklpd ymm17{k7}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_22300:
  {evex} vunpcklpd zmm17{k1}, zmm18, zmm31
evex_22301:
  {evex} vunpcklpd zmm17{k1}{z}, zmm18, zmm31
evex_22302:
  {evex} vunpcklpd zmm17{k2}, zmm18, zmm31
evex_22303:
  {evex} vunpcklpd zmm17{k2}{z}, zmm18, zmm31
evex_22304:
  {evex} vunpcklpd zmm17{k3}, zmm18, zmm31
evex_22305:
  {evex} vunpcklpd zmm17{k3}{z}, zmm18, zmm31
evex_22306:
  {evex} vunpcklpd zmm17{k4}, zmm18, zmm31
evex_22307:
  {evex} vunpcklpd zmm17{k4}{z}, zmm18, zmm31
evex_22308:
  {evex} vunpcklpd zmm17{k5}, zmm18, zmm31
evex_22309:
  {evex} vunpcklpd zmm17{k5}{z}, zmm18, zmm31
evex_22310:
  {evex} vunpcklpd zmm17{k6}, zmm18, zmm31
evex_22311:
  {evex} vunpcklpd zmm17{k6}{z}, zmm18, zmm31
evex_22312:
  {evex} vunpcklpd zmm17{k7}, zmm18, zmm31
evex_22313:
  {evex} vunpcklpd zmm17{k7}{z}, zmm18, zmm31
evex_22314:
  {evex} vunpcklpd zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
evex_22315:
  {evex} vunpcklpd zmm17{k1}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_22316:
  {evex} vunpcklpd zmm17{k2}, zmm18, zmmword ptr [r13+r12*4+64]
evex_22317:
  {evex} vunpcklpd zmm17{k2}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_22318:
  {evex} vunpcklpd zmm17{k3}, zmm18, zmmword ptr [r13+r12*4+64]
evex_22319:
  {evex} vunpcklpd zmm17{k3}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_22320:
  {evex} vunpcklpd zmm17{k4}, zmm18, zmmword ptr [r13+r12*4+64]
evex_22321:
  {evex} vunpcklpd zmm17{k4}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_22322:
  {evex} vunpcklpd zmm17{k5}, zmm18, zmmword ptr [r13+r12*4+64]
evex_22323:
  {evex} vunpcklpd zmm17{k5}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_22324:
  {evex} vunpcklpd zmm17{k6}, zmm18, zmmword ptr [r13+r12*4+64]
evex_22325:
  {evex} vunpcklpd zmm17{k6}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_22326:
  {evex} vunpcklpd zmm17{k7}, zmm18, zmmword ptr [r13+r12*4+64]
evex_22327:
  {evex} vunpcklpd zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_22328:
  {evex} vunpcklpd zmm17{k1}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_22329:
  {evex} vunpcklpd zmm17{k1}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_22330:
  {evex} vunpcklpd zmm17{k2}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_22331:
  {evex} vunpcklpd zmm17{k2}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_22332:
  {evex} vunpcklpd zmm17{k3}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_22333:
  {evex} vunpcklpd zmm17{k3}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_22334:
  {evex} vunpcklpd zmm17{k4}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_22335:
  {evex} vunpcklpd zmm17{k4}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_22336:
  {evex} vunpcklpd zmm17{k5}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_22337:
  {evex} vunpcklpd zmm17{k5}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_22338:
  {evex} vunpcklpd zmm17{k6}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_22339:
  {evex} vunpcklpd zmm17{k6}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_22340:
  {evex} vunpcklpd zmm17{k7}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_22341:
  {evex} vunpcklpd zmm17{k7}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_22342:
  {evex} vunpckhps xmm17{k1}, xmm18, xmm31
evex_22343:
  {evex} vunpckhps xmm17{k1}{z}, xmm18, xmm31
evex_22344:
  {evex} vunpckhps xmm17{k2}, xmm18, xmm31
evex_22345:
  {evex} vunpckhps xmm17{k2}{z}, xmm18, xmm31
evex_22346:
  {evex} vunpckhps xmm17{k3}, xmm18, xmm31
evex_22347:
  {evex} vunpckhps xmm17{k3}{z}, xmm18, xmm31
evex_22348:
  {evex} vunpckhps xmm17{k4}, xmm18, xmm31
evex_22349:
  {evex} vunpckhps xmm17{k4}{z}, xmm18, xmm31
evex_22350:
  {evex} vunpckhps xmm17{k5}, xmm18, xmm31
evex_22351:
  {evex} vunpckhps xmm17{k5}{z}, xmm18, xmm31
evex_22352:
  {evex} vunpckhps xmm17{k6}, xmm18, xmm31
evex_22353:
  {evex} vunpckhps xmm17{k6}{z}, xmm18, xmm31
evex_22354:
  {evex} vunpckhps xmm17{k7}, xmm18, xmm31
evex_22355:
  {evex} vunpckhps xmm17{k7}{z}, xmm18, xmm31
evex_22356:
  {evex} vunpckhps xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
evex_22357:
  {evex} vunpckhps xmm17{k1}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_22358:
  {evex} vunpckhps xmm17{k2}, xmm18, xmmword ptr [r13+r12*4+64]
evex_22359:
  {evex} vunpckhps xmm17{k2}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_22360:
  {evex} vunpckhps xmm17{k3}, xmm18, xmmword ptr [r13+r12*4+64]
evex_22361:
  {evex} vunpckhps xmm17{k3}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_22362:
  {evex} vunpckhps xmm17{k4}, xmm18, xmmword ptr [r13+r12*4+64]
evex_22363:
  {evex} vunpckhps xmm17{k4}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_22364:
  {evex} vunpckhps xmm17{k5}, xmm18, xmmword ptr [r13+r12*4+64]
evex_22365:
  {evex} vunpckhps xmm17{k5}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_22366:
  {evex} vunpckhps xmm17{k6}, xmm18, xmmword ptr [r13+r12*4+64]
evex_22367:
  {evex} vunpckhps xmm17{k6}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_22368:
  {evex} vunpckhps xmm17{k7}, xmm18, xmmword ptr [r13+r12*4+64]
evex_22369:
  {evex} vunpckhps xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_22370:
  {evex} vunpckhps xmm17{k1}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_22371:
  {evex} vunpckhps xmm17{k1}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_22372:
  {evex} vunpckhps xmm17{k2}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_22373:
  {evex} vunpckhps xmm17{k2}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_22374:
  {evex} vunpckhps xmm17{k3}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_22375:
  {evex} vunpckhps xmm17{k3}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_22376:
  {evex} vunpckhps xmm17{k4}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_22377:
  {evex} vunpckhps xmm17{k4}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_22378:
  {evex} vunpckhps xmm17{k5}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_22379:
  {evex} vunpckhps xmm17{k5}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_22380:
  {evex} vunpckhps xmm17{k6}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_22381:
  {evex} vunpckhps xmm17{k6}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_22382:
  {evex} vunpckhps xmm17{k7}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_22383:
  {evex} vunpckhps xmm17{k7}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_22384:
  {evex} vunpckhps ymm17{k1}, ymm18, ymm31
evex_22385:
  {evex} vunpckhps ymm17{k1}{z}, ymm18, ymm31
evex_22386:
  {evex} vunpckhps ymm17{k2}, ymm18, ymm31
evex_22387:
  {evex} vunpckhps ymm17{k2}{z}, ymm18, ymm31
evex_22388:
  {evex} vunpckhps ymm17{k3}, ymm18, ymm31
evex_22389:
  {evex} vunpckhps ymm17{k3}{z}, ymm18, ymm31
evex_22390:
  {evex} vunpckhps ymm17{k4}, ymm18, ymm31
evex_22391:
  {evex} vunpckhps ymm17{k4}{z}, ymm18, ymm31
evex_22392:
  {evex} vunpckhps ymm17{k5}, ymm18, ymm31
evex_22393:
  {evex} vunpckhps ymm17{k5}{z}, ymm18, ymm31
evex_22394:
  {evex} vunpckhps ymm17{k6}, ymm18, ymm31
evex_22395:
  {evex} vunpckhps ymm17{k6}{z}, ymm18, ymm31
evex_22396:
  {evex} vunpckhps ymm17{k7}, ymm18, ymm31
evex_22397:
  {evex} vunpckhps ymm17{k7}{z}, ymm18, ymm31
evex_22398:
  {evex} vunpckhps ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
evex_22399:
  {evex} vunpckhps ymm17{k1}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_22400:
  {evex} vunpckhps ymm17{k2}, ymm18, ymmword ptr [r13+r12*4+64]
evex_22401:
  {evex} vunpckhps ymm17{k2}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_22402:
  {evex} vunpckhps ymm17{k3}, ymm18, ymmword ptr [r13+r12*4+64]
evex_22403:
  {evex} vunpckhps ymm17{k3}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_22404:
  {evex} vunpckhps ymm17{k4}, ymm18, ymmword ptr [r13+r12*4+64]
evex_22405:
  {evex} vunpckhps ymm17{k4}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_22406:
  {evex} vunpckhps ymm17{k5}, ymm18, ymmword ptr [r13+r12*4+64]
evex_22407:
  {evex} vunpckhps ymm17{k5}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_22408:
  {evex} vunpckhps ymm17{k6}, ymm18, ymmword ptr [r13+r12*4+64]
evex_22409:
  {evex} vunpckhps ymm17{k6}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_22410:
  {evex} vunpckhps ymm17{k7}, ymm18, ymmword ptr [r13+r12*4+64]
evex_22411:
  {evex} vunpckhps ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_22412:
  {evex} vunpckhps ymm17{k1}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_22413:
  {evex} vunpckhps ymm17{k1}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_22414:
  {evex} vunpckhps ymm17{k2}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_22415:
  {evex} vunpckhps ymm17{k2}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_22416:
  {evex} vunpckhps ymm17{k3}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_22417:
  {evex} vunpckhps ymm17{k3}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_22418:
  {evex} vunpckhps ymm17{k4}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_22419:
  {evex} vunpckhps ymm17{k4}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_22420:
  {evex} vunpckhps ymm17{k5}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_22421:
  {evex} vunpckhps ymm17{k5}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_22422:
  {evex} vunpckhps ymm17{k6}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_22423:
  {evex} vunpckhps ymm17{k6}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_22424:
  {evex} vunpckhps ymm17{k7}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_22425:
  {evex} vunpckhps ymm17{k7}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_22426:
  {evex} vunpckhps zmm17{k1}, zmm18, zmm31
evex_22427:
  {evex} vunpckhps zmm17{k1}{z}, zmm18, zmm31
evex_22428:
  {evex} vunpckhps zmm17{k2}, zmm18, zmm31
evex_22429:
  {evex} vunpckhps zmm17{k2}{z}, zmm18, zmm31
evex_22430:
  {evex} vunpckhps zmm17{k3}, zmm18, zmm31
evex_22431:
  {evex} vunpckhps zmm17{k3}{z}, zmm18, zmm31
evex_22432:
  {evex} vunpckhps zmm17{k4}, zmm18, zmm31
evex_22433:
  {evex} vunpckhps zmm17{k4}{z}, zmm18, zmm31
evex_22434:
  {evex} vunpckhps zmm17{k5}, zmm18, zmm31
evex_22435:
  {evex} vunpckhps zmm17{k5}{z}, zmm18, zmm31
evex_22436:
  {evex} vunpckhps zmm17{k6}, zmm18, zmm31
evex_22437:
  {evex} vunpckhps zmm17{k6}{z}, zmm18, zmm31
evex_22438:
  {evex} vunpckhps zmm17{k7}, zmm18, zmm31
evex_22439:
  {evex} vunpckhps zmm17{k7}{z}, zmm18, zmm31
evex_22440:
  {evex} vunpckhps zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
evex_22441:
  {evex} vunpckhps zmm17{k1}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_22442:
  {evex} vunpckhps zmm17{k2}, zmm18, zmmword ptr [r13+r12*4+64]
evex_22443:
  {evex} vunpckhps zmm17{k2}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_22444:
  {evex} vunpckhps zmm17{k3}, zmm18, zmmword ptr [r13+r12*4+64]
evex_22445:
  {evex} vunpckhps zmm17{k3}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_22446:
  {evex} vunpckhps zmm17{k4}, zmm18, zmmword ptr [r13+r12*4+64]
evex_22447:
  {evex} vunpckhps zmm17{k4}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_22448:
  {evex} vunpckhps zmm17{k5}, zmm18, zmmword ptr [r13+r12*4+64]
evex_22449:
  {evex} vunpckhps zmm17{k5}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_22450:
  {evex} vunpckhps zmm17{k6}, zmm18, zmmword ptr [r13+r12*4+64]
evex_22451:
  {evex} vunpckhps zmm17{k6}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_22452:
  {evex} vunpckhps zmm17{k7}, zmm18, zmmword ptr [r13+r12*4+64]
evex_22453:
  {evex} vunpckhps zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_22454:
  {evex} vunpckhps zmm17{k1}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_22455:
  {evex} vunpckhps zmm17{k1}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_22456:
  {evex} vunpckhps zmm17{k2}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_22457:
  {evex} vunpckhps zmm17{k2}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_22458:
  {evex} vunpckhps zmm17{k3}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_22459:
  {evex} vunpckhps zmm17{k3}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_22460:
  {evex} vunpckhps zmm17{k4}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_22461:
  {evex} vunpckhps zmm17{k4}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_22462:
  {evex} vunpckhps zmm17{k5}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_22463:
  {evex} vunpckhps zmm17{k5}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_22464:
  {evex} vunpckhps zmm17{k6}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_22465:
  {evex} vunpckhps zmm17{k6}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_22466:
  {evex} vunpckhps zmm17{k7}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_22467:
  {evex} vunpckhps zmm17{k7}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_22468:
  {evex} vunpckhpd xmm17{k1}, xmm18, xmm31
evex_22469:
  {evex} vunpckhpd xmm17{k1}{z}, xmm18, xmm31
evex_22470:
  {evex} vunpckhpd xmm17{k2}, xmm18, xmm31
evex_22471:
  {evex} vunpckhpd xmm17{k2}{z}, xmm18, xmm31
evex_22472:
  {evex} vunpckhpd xmm17{k3}, xmm18, xmm31
evex_22473:
  {evex} vunpckhpd xmm17{k3}{z}, xmm18, xmm31
evex_22474:
  {evex} vunpckhpd xmm17{k4}, xmm18, xmm31
evex_22475:
  {evex} vunpckhpd xmm17{k4}{z}, xmm18, xmm31
evex_22476:
  {evex} vunpckhpd xmm17{k5}, xmm18, xmm31
evex_22477:
  {evex} vunpckhpd xmm17{k5}{z}, xmm18, xmm31
evex_22478:
  {evex} vunpckhpd xmm17{k6}, xmm18, xmm31
evex_22479:
  {evex} vunpckhpd xmm17{k6}{z}, xmm18, xmm31
evex_22480:
  {evex} vunpckhpd xmm17{k7}, xmm18, xmm31
evex_22481:
  {evex} vunpckhpd xmm17{k7}{z}, xmm18, xmm31
evex_22482:
  {evex} vunpckhpd xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
evex_22483:
  {evex} vunpckhpd xmm17{k1}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_22484:
  {evex} vunpckhpd xmm17{k2}, xmm18, xmmword ptr [r13+r12*4+64]
evex_22485:
  {evex} vunpckhpd xmm17{k2}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_22486:
  {evex} vunpckhpd xmm17{k3}, xmm18, xmmword ptr [r13+r12*4+64]
evex_22487:
  {evex} vunpckhpd xmm17{k3}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_22488:
  {evex} vunpckhpd xmm17{k4}, xmm18, xmmword ptr [r13+r12*4+64]
evex_22489:
  {evex} vunpckhpd xmm17{k4}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_22490:
  {evex} vunpckhpd xmm17{k5}, xmm18, xmmword ptr [r13+r12*4+64]
evex_22491:
  {evex} vunpckhpd xmm17{k5}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_22492:
  {evex} vunpckhpd xmm17{k6}, xmm18, xmmword ptr [r13+r12*4+64]
evex_22493:
  {evex} vunpckhpd xmm17{k6}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_22494:
  {evex} vunpckhpd xmm17{k7}, xmm18, xmmword ptr [r13+r12*4+64]
evex_22495:
  {evex} vunpckhpd xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_22496:
  {evex} vunpckhpd xmm17{k1}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_22497:
  {evex} vunpckhpd xmm17{k1}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_22498:
  {evex} vunpckhpd xmm17{k2}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_22499:
  {evex} vunpckhpd xmm17{k2}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_22500:
  {evex} vunpckhpd xmm17{k3}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_22501:
  {evex} vunpckhpd xmm17{k3}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_22502:
  {evex} vunpckhpd xmm17{k4}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_22503:
  {evex} vunpckhpd xmm17{k4}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_22504:
  {evex} vunpckhpd xmm17{k5}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_22505:
  {evex} vunpckhpd xmm17{k5}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_22506:
  {evex} vunpckhpd xmm17{k6}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_22507:
  {evex} vunpckhpd xmm17{k6}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_22508:
  {evex} vunpckhpd xmm17{k7}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_22509:
  {evex} vunpckhpd xmm17{k7}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_22510:
  {evex} vunpckhpd ymm17{k1}, ymm18, ymm31
evex_22511:
  {evex} vunpckhpd ymm17{k1}{z}, ymm18, ymm31
evex_22512:
  {evex} vunpckhpd ymm17{k2}, ymm18, ymm31
evex_22513:
  {evex} vunpckhpd ymm17{k2}{z}, ymm18, ymm31
evex_22514:
  {evex} vunpckhpd ymm17{k3}, ymm18, ymm31
evex_22515:
  {evex} vunpckhpd ymm17{k3}{z}, ymm18, ymm31
evex_22516:
  {evex} vunpckhpd ymm17{k4}, ymm18, ymm31
evex_22517:
  {evex} vunpckhpd ymm17{k4}{z}, ymm18, ymm31
evex_22518:
  {evex} vunpckhpd ymm17{k5}, ymm18, ymm31
evex_22519:
  {evex} vunpckhpd ymm17{k5}{z}, ymm18, ymm31
evex_22520:
  {evex} vunpckhpd ymm17{k6}, ymm18, ymm31
evex_22521:
  {evex} vunpckhpd ymm17{k6}{z}, ymm18, ymm31
evex_22522:
  {evex} vunpckhpd ymm17{k7}, ymm18, ymm31
evex_22523:
  {evex} vunpckhpd ymm17{k7}{z}, ymm18, ymm31
evex_22524:
  {evex} vunpckhpd ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
evex_22525:
  {evex} vunpckhpd ymm17{k1}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_22526:
  {evex} vunpckhpd ymm17{k2}, ymm18, ymmword ptr [r13+r12*4+64]
evex_22527:
  {evex} vunpckhpd ymm17{k2}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_22528:
  {evex} vunpckhpd ymm17{k3}, ymm18, ymmword ptr [r13+r12*4+64]
evex_22529:
  {evex} vunpckhpd ymm17{k3}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_22530:
  {evex} vunpckhpd ymm17{k4}, ymm18, ymmword ptr [r13+r12*4+64]
evex_22531:
  {evex} vunpckhpd ymm17{k4}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_22532:
  {evex} vunpckhpd ymm17{k5}, ymm18, ymmword ptr [r13+r12*4+64]
evex_22533:
  {evex} vunpckhpd ymm17{k5}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_22534:
  {evex} vunpckhpd ymm17{k6}, ymm18, ymmword ptr [r13+r12*4+64]
evex_22535:
  {evex} vunpckhpd ymm17{k6}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_22536:
  {evex} vunpckhpd ymm17{k7}, ymm18, ymmword ptr [r13+r12*4+64]
evex_22537:
  {evex} vunpckhpd ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_22538:
  {evex} vunpckhpd ymm17{k1}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_22539:
  {evex} vunpckhpd ymm17{k1}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_22540:
  {evex} vunpckhpd ymm17{k2}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_22541:
  {evex} vunpckhpd ymm17{k2}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_22542:
  {evex} vunpckhpd ymm17{k3}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_22543:
  {evex} vunpckhpd ymm17{k3}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_22544:
  {evex} vunpckhpd ymm17{k4}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_22545:
  {evex} vunpckhpd ymm17{k4}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_22546:
  {evex} vunpckhpd ymm17{k5}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_22547:
  {evex} vunpckhpd ymm17{k5}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_22548:
  {evex} vunpckhpd ymm17{k6}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_22549:
  {evex} vunpckhpd ymm17{k6}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_22550:
  {evex} vunpckhpd ymm17{k7}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_22551:
  {evex} vunpckhpd ymm17{k7}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_22552:
  {evex} vunpckhpd zmm17{k1}, zmm18, zmm31
evex_22553:
  {evex} vunpckhpd zmm17{k1}{z}, zmm18, zmm31
evex_22554:
  {evex} vunpckhpd zmm17{k2}, zmm18, zmm31
evex_22555:
  {evex} vunpckhpd zmm17{k2}{z}, zmm18, zmm31
evex_22556:
  {evex} vunpckhpd zmm17{k3}, zmm18, zmm31
evex_22557:
  {evex} vunpckhpd zmm17{k3}{z}, zmm18, zmm31
evex_22558:
  {evex} vunpckhpd zmm17{k4}, zmm18, zmm31
evex_22559:
  {evex} vunpckhpd zmm17{k4}{z}, zmm18, zmm31
evex_22560:
  {evex} vunpckhpd zmm17{k5}, zmm18, zmm31
evex_22561:
  {evex} vunpckhpd zmm17{k5}{z}, zmm18, zmm31
evex_22562:
  {evex} vunpckhpd zmm17{k6}, zmm18, zmm31
evex_22563:
  {evex} vunpckhpd zmm17{k6}{z}, zmm18, zmm31
evex_22564:
  {evex} vunpckhpd zmm17{k7}, zmm18, zmm31
evex_22565:
  {evex} vunpckhpd zmm17{k7}{z}, zmm18, zmm31
evex_22566:
  {evex} vunpckhpd zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
evex_22567:
  {evex} vunpckhpd zmm17{k1}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_22568:
  {evex} vunpckhpd zmm17{k2}, zmm18, zmmword ptr [r13+r12*4+64]
evex_22569:
  {evex} vunpckhpd zmm17{k2}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_22570:
  {evex} vunpckhpd zmm17{k3}, zmm18, zmmword ptr [r13+r12*4+64]
evex_22571:
  {evex} vunpckhpd zmm17{k3}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_22572:
  {evex} vunpckhpd zmm17{k4}, zmm18, zmmword ptr [r13+r12*4+64]
evex_22573:
  {evex} vunpckhpd zmm17{k4}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_22574:
  {evex} vunpckhpd zmm17{k5}, zmm18, zmmword ptr [r13+r12*4+64]
evex_22575:
  {evex} vunpckhpd zmm17{k5}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_22576:
  {evex} vunpckhpd zmm17{k6}, zmm18, zmmword ptr [r13+r12*4+64]
evex_22577:
  {evex} vunpckhpd zmm17{k6}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_22578:
  {evex} vunpckhpd zmm17{k7}, zmm18, zmmword ptr [r13+r12*4+64]
evex_22579:
  {evex} vunpckhpd zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_22580:
  {evex} vunpckhpd zmm17{k1}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_22581:
  {evex} vunpckhpd zmm17{k1}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_22582:
  {evex} vunpckhpd zmm17{k2}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_22583:
  {evex} vunpckhpd zmm17{k2}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_22584:
  {evex} vunpckhpd zmm17{k3}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_22585:
  {evex} vunpckhpd zmm17{k3}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_22586:
  {evex} vunpckhpd zmm17{k4}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_22587:
  {evex} vunpckhpd zmm17{k4}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_22588:
  {evex} vunpckhpd zmm17{k5}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_22589:
  {evex} vunpckhpd zmm17{k5}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_22590:
  {evex} vunpckhpd zmm17{k6}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_22591:
  {evex} vunpckhpd zmm17{k6}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_22592:
  {evex} vunpckhpd zmm17{k7}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_22593:
  {evex} vunpckhpd zmm17{k7}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_22594:
  {evex} vpunpckldq xmm17{k1}, xmm18, xmm31
evex_22595:
  {evex} vpunpckldq xmm17{k1}{z}, xmm18, xmm31
evex_22596:
  {evex} vpunpckldq xmm17{k2}, xmm18, xmm31
evex_22597:
  {evex} vpunpckldq xmm17{k2}{z}, xmm18, xmm31
evex_22598:
  {evex} vpunpckldq xmm17{k3}, xmm18, xmm31
evex_22599:
  {evex} vpunpckldq xmm17{k3}{z}, xmm18, xmm31
evex_22600:
  {evex} vpunpckldq xmm17{k4}, xmm18, xmm31
evex_22601:
  {evex} vpunpckldq xmm17{k4}{z}, xmm18, xmm31
evex_22602:
  {evex} vpunpckldq xmm17{k5}, xmm18, xmm31
evex_22603:
  {evex} vpunpckldq xmm17{k5}{z}, xmm18, xmm31
evex_22604:
  {evex} vpunpckldq xmm17{k6}, xmm18, xmm31
evex_22605:
  {evex} vpunpckldq xmm17{k6}{z}, xmm18, xmm31
evex_22606:
  {evex} vpunpckldq xmm17{k7}, xmm18, xmm31
evex_22607:
  {evex} vpunpckldq xmm17{k7}{z}, xmm18, xmm31
evex_22608:
  {evex} vpunpckldq xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
evex_22609:
  {evex} vpunpckldq xmm17{k1}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_22610:
  {evex} vpunpckldq xmm17{k2}, xmm18, xmmword ptr [r13+r12*4+64]
evex_22611:
  {evex} vpunpckldq xmm17{k2}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_22612:
  {evex} vpunpckldq xmm17{k3}, xmm18, xmmword ptr [r13+r12*4+64]
evex_22613:
  {evex} vpunpckldq xmm17{k3}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_22614:
  {evex} vpunpckldq xmm17{k4}, xmm18, xmmword ptr [r13+r12*4+64]
evex_22615:
  {evex} vpunpckldq xmm17{k4}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_22616:
  {evex} vpunpckldq xmm17{k5}, xmm18, xmmword ptr [r13+r12*4+64]
evex_22617:
  {evex} vpunpckldq xmm17{k5}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_22618:
  {evex} vpunpckldq xmm17{k6}, xmm18, xmmword ptr [r13+r12*4+64]
evex_22619:
  {evex} vpunpckldq xmm17{k6}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_22620:
  {evex} vpunpckldq xmm17{k7}, xmm18, xmmword ptr [r13+r12*4+64]
evex_22621:
  {evex} vpunpckldq xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_22622:
  {evex} vpunpckldq xmm17{k1}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_22623:
  {evex} vpunpckldq xmm17{k1}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_22624:
  {evex} vpunpckldq xmm17{k2}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_22625:
  {evex} vpunpckldq xmm17{k2}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_22626:
  {evex} vpunpckldq xmm17{k3}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_22627:
  {evex} vpunpckldq xmm17{k3}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_22628:
  {evex} vpunpckldq xmm17{k4}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_22629:
  {evex} vpunpckldq xmm17{k4}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_22630:
  {evex} vpunpckldq xmm17{k5}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_22631:
  {evex} vpunpckldq xmm17{k5}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_22632:
  {evex} vpunpckldq xmm17{k6}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_22633:
  {evex} vpunpckldq xmm17{k6}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_22634:
  {evex} vpunpckldq xmm17{k7}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_22635:
  {evex} vpunpckldq xmm17{k7}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_22636:
  {evex} vpunpckldq ymm17{k1}, ymm18, ymm31
evex_22637:
  {evex} vpunpckldq ymm17{k1}{z}, ymm18, ymm31
evex_22638:
  {evex} vpunpckldq ymm17{k2}, ymm18, ymm31
evex_22639:
  {evex} vpunpckldq ymm17{k2}{z}, ymm18, ymm31
evex_22640:
  {evex} vpunpckldq ymm17{k3}, ymm18, ymm31
evex_22641:
  {evex} vpunpckldq ymm17{k3}{z}, ymm18, ymm31
evex_22642:
  {evex} vpunpckldq ymm17{k4}, ymm18, ymm31
evex_22643:
  {evex} vpunpckldq ymm17{k4}{z}, ymm18, ymm31
evex_22644:
  {evex} vpunpckldq ymm17{k5}, ymm18, ymm31
evex_22645:
  {evex} vpunpckldq ymm17{k5}{z}, ymm18, ymm31
evex_22646:
  {evex} vpunpckldq ymm17{k6}, ymm18, ymm31
evex_22647:
  {evex} vpunpckldq ymm17{k6}{z}, ymm18, ymm31
evex_22648:
  {evex} vpunpckldq ymm17{k7}, ymm18, ymm31
evex_22649:
  {evex} vpunpckldq ymm17{k7}{z}, ymm18, ymm31
evex_22650:
  {evex} vpunpckldq ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
evex_22651:
  {evex} vpunpckldq ymm17{k1}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_22652:
  {evex} vpunpckldq ymm17{k2}, ymm18, ymmword ptr [r13+r12*4+64]
evex_22653:
  {evex} vpunpckldq ymm17{k2}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_22654:
  {evex} vpunpckldq ymm17{k3}, ymm18, ymmword ptr [r13+r12*4+64]
evex_22655:
  {evex} vpunpckldq ymm17{k3}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_22656:
  {evex} vpunpckldq ymm17{k4}, ymm18, ymmword ptr [r13+r12*4+64]
evex_22657:
  {evex} vpunpckldq ymm17{k4}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_22658:
  {evex} vpunpckldq ymm17{k5}, ymm18, ymmword ptr [r13+r12*4+64]
evex_22659:
  {evex} vpunpckldq ymm17{k5}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_22660:
  {evex} vpunpckldq ymm17{k6}, ymm18, ymmword ptr [r13+r12*4+64]
evex_22661:
  {evex} vpunpckldq ymm17{k6}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_22662:
  {evex} vpunpckldq ymm17{k7}, ymm18, ymmword ptr [r13+r12*4+64]
evex_22663:
  {evex} vpunpckldq ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_22664:
  {evex} vpunpckldq ymm17{k1}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_22665:
  {evex} vpunpckldq ymm17{k1}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_22666:
  {evex} vpunpckldq ymm17{k2}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_22667:
  {evex} vpunpckldq ymm17{k2}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_22668:
  {evex} vpunpckldq ymm17{k3}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_22669:
  {evex} vpunpckldq ymm17{k3}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_22670:
  {evex} vpunpckldq ymm17{k4}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_22671:
  {evex} vpunpckldq ymm17{k4}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_22672:
  {evex} vpunpckldq ymm17{k5}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_22673:
  {evex} vpunpckldq ymm17{k5}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_22674:
  {evex} vpunpckldq ymm17{k6}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_22675:
  {evex} vpunpckldq ymm17{k6}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_22676:
  {evex} vpunpckldq ymm17{k7}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_22677:
  {evex} vpunpckldq ymm17{k7}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_22678:
  {evex} vpunpckldq zmm17{k1}, zmm18, zmm31
evex_22679:
  {evex} vpunpckldq zmm17{k1}{z}, zmm18, zmm31
evex_22680:
  {evex} vpunpckldq zmm17{k2}, zmm18, zmm31
evex_22681:
  {evex} vpunpckldq zmm17{k2}{z}, zmm18, zmm31
evex_22682:
  {evex} vpunpckldq zmm17{k3}, zmm18, zmm31
evex_22683:
  {evex} vpunpckldq zmm17{k3}{z}, zmm18, zmm31
evex_22684:
  {evex} vpunpckldq zmm17{k4}, zmm18, zmm31
evex_22685:
  {evex} vpunpckldq zmm17{k4}{z}, zmm18, zmm31
evex_22686:
  {evex} vpunpckldq zmm17{k5}, zmm18, zmm31
evex_22687:
  {evex} vpunpckldq zmm17{k5}{z}, zmm18, zmm31
evex_22688:
  {evex} vpunpckldq zmm17{k6}, zmm18, zmm31
evex_22689:
  {evex} vpunpckldq zmm17{k6}{z}, zmm18, zmm31
evex_22690:
  {evex} vpunpckldq zmm17{k7}, zmm18, zmm31
evex_22691:
  {evex} vpunpckldq zmm17{k7}{z}, zmm18, zmm31
evex_22692:
  {evex} vpunpckldq zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
evex_22693:
  {evex} vpunpckldq zmm17{k1}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_22694:
  {evex} vpunpckldq zmm17{k2}, zmm18, zmmword ptr [r13+r12*4+64]
evex_22695:
  {evex} vpunpckldq zmm17{k2}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_22696:
  {evex} vpunpckldq zmm17{k3}, zmm18, zmmword ptr [r13+r12*4+64]
evex_22697:
  {evex} vpunpckldq zmm17{k3}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_22698:
  {evex} vpunpckldq zmm17{k4}, zmm18, zmmword ptr [r13+r12*4+64]
evex_22699:
  {evex} vpunpckldq zmm17{k4}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_22700:
  {evex} vpunpckldq zmm17{k5}, zmm18, zmmword ptr [r13+r12*4+64]
evex_22701:
  {evex} vpunpckldq zmm17{k5}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_22702:
  {evex} vpunpckldq zmm17{k6}, zmm18, zmmword ptr [r13+r12*4+64]
evex_22703:
  {evex} vpunpckldq zmm17{k6}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_22704:
  {evex} vpunpckldq zmm17{k7}, zmm18, zmmword ptr [r13+r12*4+64]
evex_22705:
  {evex} vpunpckldq zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_22706:
  {evex} vpunpckldq zmm17{k1}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_22707:
  {evex} vpunpckldq zmm17{k1}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_22708:
  {evex} vpunpckldq zmm17{k2}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_22709:
  {evex} vpunpckldq zmm17{k2}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_22710:
  {evex} vpunpckldq zmm17{k3}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_22711:
  {evex} vpunpckldq zmm17{k3}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_22712:
  {evex} vpunpckldq zmm17{k4}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_22713:
  {evex} vpunpckldq zmm17{k4}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_22714:
  {evex} vpunpckldq zmm17{k5}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_22715:
  {evex} vpunpckldq zmm17{k5}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_22716:
  {evex} vpunpckldq zmm17{k6}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_22717:
  {evex} vpunpckldq zmm17{k6}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_22718:
  {evex} vpunpckldq zmm17{k7}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_22719:
  {evex} vpunpckldq zmm17{k7}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_22720:
  {evex} vpunpcklqdq xmm17{k1}, xmm18, xmm31
evex_22721:
  {evex} vpunpcklqdq xmm17{k1}{z}, xmm18, xmm31
evex_22722:
  {evex} vpunpcklqdq xmm17{k2}, xmm18, xmm31
evex_22723:
  {evex} vpunpcklqdq xmm17{k2}{z}, xmm18, xmm31
evex_22724:
  {evex} vpunpcklqdq xmm17{k3}, xmm18, xmm31
evex_22725:
  {evex} vpunpcklqdq xmm17{k3}{z}, xmm18, xmm31
evex_22726:
  {evex} vpunpcklqdq xmm17{k4}, xmm18, xmm31
evex_22727:
  {evex} vpunpcklqdq xmm17{k4}{z}, xmm18, xmm31
evex_22728:
  {evex} vpunpcklqdq xmm17{k5}, xmm18, xmm31
evex_22729:
  {evex} vpunpcklqdq xmm17{k5}{z}, xmm18, xmm31
evex_22730:
  {evex} vpunpcklqdq xmm17{k6}, xmm18, xmm31
evex_22731:
  {evex} vpunpcklqdq xmm17{k6}{z}, xmm18, xmm31
evex_22732:
  {evex} vpunpcklqdq xmm17{k7}, xmm18, xmm31
evex_22733:
  {evex} vpunpcklqdq xmm17{k7}{z}, xmm18, xmm31
evex_22734:
  {evex} vpunpcklqdq xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
evex_22735:
  {evex} vpunpcklqdq xmm17{k1}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_22736:
  {evex} vpunpcklqdq xmm17{k2}, xmm18, xmmword ptr [r13+r12*4+64]
evex_22737:
  {evex} vpunpcklqdq xmm17{k2}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_22738:
  {evex} vpunpcklqdq xmm17{k3}, xmm18, xmmword ptr [r13+r12*4+64]
evex_22739:
  {evex} vpunpcklqdq xmm17{k3}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_22740:
  {evex} vpunpcklqdq xmm17{k4}, xmm18, xmmword ptr [r13+r12*4+64]
evex_22741:
  {evex} vpunpcklqdq xmm17{k4}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_22742:
  {evex} vpunpcklqdq xmm17{k5}, xmm18, xmmword ptr [r13+r12*4+64]
evex_22743:
  {evex} vpunpcklqdq xmm17{k5}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_22744:
  {evex} vpunpcklqdq xmm17{k6}, xmm18, xmmword ptr [r13+r12*4+64]
evex_22745:
  {evex} vpunpcklqdq xmm17{k6}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_22746:
  {evex} vpunpcklqdq xmm17{k7}, xmm18, xmmword ptr [r13+r12*4+64]
evex_22747:
  {evex} vpunpcklqdq xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_22748:
  {evex} vpunpcklqdq xmm17{k1}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_22749:
  {evex} vpunpcklqdq xmm17{k1}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_22750:
  {evex} vpunpcklqdq xmm17{k2}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_22751:
  {evex} vpunpcklqdq xmm17{k2}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_22752:
  {evex} vpunpcklqdq xmm17{k3}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_22753:
  {evex} vpunpcklqdq xmm17{k3}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_22754:
  {evex} vpunpcklqdq xmm17{k4}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_22755:
  {evex} vpunpcklqdq xmm17{k4}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_22756:
  {evex} vpunpcklqdq xmm17{k5}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_22757:
  {evex} vpunpcklqdq xmm17{k5}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_22758:
  {evex} vpunpcklqdq xmm17{k6}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_22759:
  {evex} vpunpcklqdq xmm17{k6}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_22760:
  {evex} vpunpcklqdq xmm17{k7}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_22761:
  {evex} vpunpcklqdq xmm17{k7}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_22762:
  {evex} vpunpcklqdq ymm17{k1}, ymm18, ymm31
evex_22763:
  {evex} vpunpcklqdq ymm17{k1}{z}, ymm18, ymm31
evex_22764:
  {evex} vpunpcklqdq ymm17{k2}, ymm18, ymm31
evex_22765:
  {evex} vpunpcklqdq ymm17{k2}{z}, ymm18, ymm31
evex_22766:
  {evex} vpunpcklqdq ymm17{k3}, ymm18, ymm31
evex_22767:
  {evex} vpunpcklqdq ymm17{k3}{z}, ymm18, ymm31
evex_22768:
  {evex} vpunpcklqdq ymm17{k4}, ymm18, ymm31
evex_22769:
  {evex} vpunpcklqdq ymm17{k4}{z}, ymm18, ymm31
evex_22770:
  {evex} vpunpcklqdq ymm17{k5}, ymm18, ymm31
evex_22771:
  {evex} vpunpcklqdq ymm17{k5}{z}, ymm18, ymm31
evex_22772:
  {evex} vpunpcklqdq ymm17{k6}, ymm18, ymm31
evex_22773:
  {evex} vpunpcklqdq ymm17{k6}{z}, ymm18, ymm31
evex_22774:
  {evex} vpunpcklqdq ymm17{k7}, ymm18, ymm31
evex_22775:
  {evex} vpunpcklqdq ymm17{k7}{z}, ymm18, ymm31
evex_22776:
  {evex} vpunpcklqdq ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
evex_22777:
  {evex} vpunpcklqdq ymm17{k1}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_22778:
  {evex} vpunpcklqdq ymm17{k2}, ymm18, ymmword ptr [r13+r12*4+64]
evex_22779:
  {evex} vpunpcklqdq ymm17{k2}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_22780:
  {evex} vpunpcklqdq ymm17{k3}, ymm18, ymmword ptr [r13+r12*4+64]
evex_22781:
  {evex} vpunpcklqdq ymm17{k3}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_22782:
  {evex} vpunpcklqdq ymm17{k4}, ymm18, ymmword ptr [r13+r12*4+64]
evex_22783:
  {evex} vpunpcklqdq ymm17{k4}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_22784:
  {evex} vpunpcklqdq ymm17{k5}, ymm18, ymmword ptr [r13+r12*4+64]
evex_22785:
  {evex} vpunpcklqdq ymm17{k5}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_22786:
  {evex} vpunpcklqdq ymm17{k6}, ymm18, ymmword ptr [r13+r12*4+64]
evex_22787:
  {evex} vpunpcklqdq ymm17{k6}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_22788:
  {evex} vpunpcklqdq ymm17{k7}, ymm18, ymmword ptr [r13+r12*4+64]
evex_22789:
  {evex} vpunpcklqdq ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_22790:
  {evex} vpunpcklqdq ymm17{k1}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_22791:
  {evex} vpunpcklqdq ymm17{k1}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_22792:
  {evex} vpunpcklqdq ymm17{k2}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_22793:
  {evex} vpunpcklqdq ymm17{k2}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_22794:
  {evex} vpunpcklqdq ymm17{k3}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_22795:
  {evex} vpunpcklqdq ymm17{k3}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_22796:
  {evex} vpunpcklqdq ymm17{k4}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_22797:
  {evex} vpunpcklqdq ymm17{k4}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_22798:
  {evex} vpunpcklqdq ymm17{k5}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_22799:
  {evex} vpunpcklqdq ymm17{k5}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_22800:
  {evex} vpunpcklqdq ymm17{k6}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_22801:
  {evex} vpunpcklqdq ymm17{k6}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_22802:
  {evex} vpunpcklqdq ymm17{k7}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_22803:
  {evex} vpunpcklqdq ymm17{k7}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_22804:
  {evex} vpunpcklqdq zmm17{k1}, zmm18, zmm31
evex_22805:
  {evex} vpunpcklqdq zmm17{k1}{z}, zmm18, zmm31
evex_22806:
  {evex} vpunpcklqdq zmm17{k2}, zmm18, zmm31
evex_22807:
  {evex} vpunpcklqdq zmm17{k2}{z}, zmm18, zmm31
evex_22808:
  {evex} vpunpcklqdq zmm17{k3}, zmm18, zmm31
evex_22809:
  {evex} vpunpcklqdq zmm17{k3}{z}, zmm18, zmm31
evex_22810:
  {evex} vpunpcklqdq zmm17{k4}, zmm18, zmm31
evex_22811:
  {evex} vpunpcklqdq zmm17{k4}{z}, zmm18, zmm31
evex_22812:
  {evex} vpunpcklqdq zmm17{k5}, zmm18, zmm31
evex_22813:
  {evex} vpunpcklqdq zmm17{k5}{z}, zmm18, zmm31
evex_22814:
  {evex} vpunpcklqdq zmm17{k6}, zmm18, zmm31
evex_22815:
  {evex} vpunpcklqdq zmm17{k6}{z}, zmm18, zmm31
evex_22816:
  {evex} vpunpcklqdq zmm17{k7}, zmm18, zmm31
evex_22817:
  {evex} vpunpcklqdq zmm17{k7}{z}, zmm18, zmm31
evex_22818:
  {evex} vpunpcklqdq zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
evex_22819:
  {evex} vpunpcklqdq zmm17{k1}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_22820:
  {evex} vpunpcklqdq zmm17{k2}, zmm18, zmmword ptr [r13+r12*4+64]
evex_22821:
  {evex} vpunpcklqdq zmm17{k2}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_22822:
  {evex} vpunpcklqdq zmm17{k3}, zmm18, zmmword ptr [r13+r12*4+64]
evex_22823:
  {evex} vpunpcklqdq zmm17{k3}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_22824:
  {evex} vpunpcklqdq zmm17{k4}, zmm18, zmmword ptr [r13+r12*4+64]
evex_22825:
  {evex} vpunpcklqdq zmm17{k4}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_22826:
  {evex} vpunpcklqdq zmm17{k5}, zmm18, zmmword ptr [r13+r12*4+64]
evex_22827:
  {evex} vpunpcklqdq zmm17{k5}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_22828:
  {evex} vpunpcklqdq zmm17{k6}, zmm18, zmmword ptr [r13+r12*4+64]
evex_22829:
  {evex} vpunpcklqdq zmm17{k6}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_22830:
  {evex} vpunpcklqdq zmm17{k7}, zmm18, zmmword ptr [r13+r12*4+64]
evex_22831:
  {evex} vpunpcklqdq zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_22832:
  {evex} vpunpcklqdq zmm17{k1}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_22833:
  {evex} vpunpcklqdq zmm17{k1}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_22834:
  {evex} vpunpcklqdq zmm17{k2}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_22835:
  {evex} vpunpcklqdq zmm17{k2}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_22836:
  {evex} vpunpcklqdq zmm17{k3}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_22837:
  {evex} vpunpcklqdq zmm17{k3}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_22838:
  {evex} vpunpcklqdq zmm17{k4}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_22839:
  {evex} vpunpcklqdq zmm17{k4}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_22840:
  {evex} vpunpcklqdq zmm17{k5}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_22841:
  {evex} vpunpcklqdq zmm17{k5}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_22842:
  {evex} vpunpcklqdq zmm17{k6}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_22843:
  {evex} vpunpcklqdq zmm17{k6}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_22844:
  {evex} vpunpcklqdq zmm17{k7}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_22845:
  {evex} vpunpcklqdq zmm17{k7}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_22846:
  {evex} vpunpckhdq xmm17{k1}, xmm18, xmm31
evex_22847:
  {evex} vpunpckhdq xmm17{k1}{z}, xmm18, xmm31
evex_22848:
  {evex} vpunpckhdq xmm17{k2}, xmm18, xmm31
evex_22849:
  {evex} vpunpckhdq xmm17{k2}{z}, xmm18, xmm31
evex_22850:
  {evex} vpunpckhdq xmm17{k3}, xmm18, xmm31
evex_22851:
  {evex} vpunpckhdq xmm17{k3}{z}, xmm18, xmm31
evex_22852:
  {evex} vpunpckhdq xmm17{k4}, xmm18, xmm31
evex_22853:
  {evex} vpunpckhdq xmm17{k4}{z}, xmm18, xmm31
evex_22854:
  {evex} vpunpckhdq xmm17{k5}, xmm18, xmm31
evex_22855:
  {evex} vpunpckhdq xmm17{k5}{z}, xmm18, xmm31
evex_22856:
  {evex} vpunpckhdq xmm17{k6}, xmm18, xmm31
evex_22857:
  {evex} vpunpckhdq xmm17{k6}{z}, xmm18, xmm31
evex_22858:
  {evex} vpunpckhdq xmm17{k7}, xmm18, xmm31
evex_22859:
  {evex} vpunpckhdq xmm17{k7}{z}, xmm18, xmm31
evex_22860:
  {evex} vpunpckhdq xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
evex_22861:
  {evex} vpunpckhdq xmm17{k1}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_22862:
  {evex} vpunpckhdq xmm17{k2}, xmm18, xmmword ptr [r13+r12*4+64]
evex_22863:
  {evex} vpunpckhdq xmm17{k2}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_22864:
  {evex} vpunpckhdq xmm17{k3}, xmm18, xmmword ptr [r13+r12*4+64]
evex_22865:
  {evex} vpunpckhdq xmm17{k3}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_22866:
  {evex} vpunpckhdq xmm17{k4}, xmm18, xmmword ptr [r13+r12*4+64]
evex_22867:
  {evex} vpunpckhdq xmm17{k4}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_22868:
  {evex} vpunpckhdq xmm17{k5}, xmm18, xmmword ptr [r13+r12*4+64]
evex_22869:
  {evex} vpunpckhdq xmm17{k5}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_22870:
  {evex} vpunpckhdq xmm17{k6}, xmm18, xmmword ptr [r13+r12*4+64]
evex_22871:
  {evex} vpunpckhdq xmm17{k6}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_22872:
  {evex} vpunpckhdq xmm17{k7}, xmm18, xmmword ptr [r13+r12*4+64]
evex_22873:
  {evex} vpunpckhdq xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_22874:
  {evex} vpunpckhdq xmm17{k1}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_22875:
  {evex} vpunpckhdq xmm17{k1}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_22876:
  {evex} vpunpckhdq xmm17{k2}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_22877:
  {evex} vpunpckhdq xmm17{k2}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_22878:
  {evex} vpunpckhdq xmm17{k3}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_22879:
  {evex} vpunpckhdq xmm17{k3}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_22880:
  {evex} vpunpckhdq xmm17{k4}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_22881:
  {evex} vpunpckhdq xmm17{k4}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_22882:
  {evex} vpunpckhdq xmm17{k5}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_22883:
  {evex} vpunpckhdq xmm17{k5}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_22884:
  {evex} vpunpckhdq xmm17{k6}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_22885:
  {evex} vpunpckhdq xmm17{k6}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_22886:
  {evex} vpunpckhdq xmm17{k7}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_22887:
  {evex} vpunpckhdq xmm17{k7}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_22888:
  {evex} vpunpckhdq ymm17{k1}, ymm18, ymm31
evex_22889:
  {evex} vpunpckhdq ymm17{k1}{z}, ymm18, ymm31
evex_22890:
  {evex} vpunpckhdq ymm17{k2}, ymm18, ymm31
evex_22891:
  {evex} vpunpckhdq ymm17{k2}{z}, ymm18, ymm31
evex_22892:
  {evex} vpunpckhdq ymm17{k3}, ymm18, ymm31
evex_22893:
  {evex} vpunpckhdq ymm17{k3}{z}, ymm18, ymm31
evex_22894:
  {evex} vpunpckhdq ymm17{k4}, ymm18, ymm31
evex_22895:
  {evex} vpunpckhdq ymm17{k4}{z}, ymm18, ymm31
evex_22896:
  {evex} vpunpckhdq ymm17{k5}, ymm18, ymm31
evex_22897:
  {evex} vpunpckhdq ymm17{k5}{z}, ymm18, ymm31
evex_22898:
  {evex} vpunpckhdq ymm17{k6}, ymm18, ymm31
evex_22899:
  {evex} vpunpckhdq ymm17{k6}{z}, ymm18, ymm31
evex_22900:
  {evex} vpunpckhdq ymm17{k7}, ymm18, ymm31
evex_22901:
  {evex} vpunpckhdq ymm17{k7}{z}, ymm18, ymm31
evex_22902:
  {evex} vpunpckhdq ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
evex_22903:
  {evex} vpunpckhdq ymm17{k1}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_22904:
  {evex} vpunpckhdq ymm17{k2}, ymm18, ymmword ptr [r13+r12*4+64]
evex_22905:
  {evex} vpunpckhdq ymm17{k2}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_22906:
  {evex} vpunpckhdq ymm17{k3}, ymm18, ymmword ptr [r13+r12*4+64]
evex_22907:
  {evex} vpunpckhdq ymm17{k3}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_22908:
  {evex} vpunpckhdq ymm17{k4}, ymm18, ymmword ptr [r13+r12*4+64]
evex_22909:
  {evex} vpunpckhdq ymm17{k4}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_22910:
  {evex} vpunpckhdq ymm17{k5}, ymm18, ymmword ptr [r13+r12*4+64]
evex_22911:
  {evex} vpunpckhdq ymm17{k5}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_22912:
  {evex} vpunpckhdq ymm17{k6}, ymm18, ymmword ptr [r13+r12*4+64]
evex_22913:
  {evex} vpunpckhdq ymm17{k6}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_22914:
  {evex} vpunpckhdq ymm17{k7}, ymm18, ymmword ptr [r13+r12*4+64]
evex_22915:
  {evex} vpunpckhdq ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_22916:
  {evex} vpunpckhdq ymm17{k1}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_22917:
  {evex} vpunpckhdq ymm17{k1}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_22918:
  {evex} vpunpckhdq ymm17{k2}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_22919:
  {evex} vpunpckhdq ymm17{k2}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_22920:
  {evex} vpunpckhdq ymm17{k3}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_22921:
  {evex} vpunpckhdq ymm17{k3}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_22922:
  {evex} vpunpckhdq ymm17{k4}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_22923:
  {evex} vpunpckhdq ymm17{k4}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_22924:
  {evex} vpunpckhdq ymm17{k5}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_22925:
  {evex} vpunpckhdq ymm17{k5}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_22926:
  {evex} vpunpckhdq ymm17{k6}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_22927:
  {evex} vpunpckhdq ymm17{k6}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_22928:
  {evex} vpunpckhdq ymm17{k7}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_22929:
  {evex} vpunpckhdq ymm17{k7}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_22930:
  {evex} vpunpckhdq zmm17{k1}, zmm18, zmm31
evex_22931:
  {evex} vpunpckhdq zmm17{k1}{z}, zmm18, zmm31
evex_22932:
  {evex} vpunpckhdq zmm17{k2}, zmm18, zmm31
evex_22933:
  {evex} vpunpckhdq zmm17{k2}{z}, zmm18, zmm31
evex_22934:
  {evex} vpunpckhdq zmm17{k3}, zmm18, zmm31
evex_22935:
  {evex} vpunpckhdq zmm17{k3}{z}, zmm18, zmm31
evex_22936:
  {evex} vpunpckhdq zmm17{k4}, zmm18, zmm31
evex_22937:
  {evex} vpunpckhdq zmm17{k4}{z}, zmm18, zmm31
evex_22938:
  {evex} vpunpckhdq zmm17{k5}, zmm18, zmm31
evex_22939:
  {evex} vpunpckhdq zmm17{k5}{z}, zmm18, zmm31
evex_22940:
  {evex} vpunpckhdq zmm17{k6}, zmm18, zmm31
evex_22941:
  {evex} vpunpckhdq zmm17{k6}{z}, zmm18, zmm31
evex_22942:
  {evex} vpunpckhdq zmm17{k7}, zmm18, zmm31
evex_22943:
  {evex} vpunpckhdq zmm17{k7}{z}, zmm18, zmm31
evex_22944:
  {evex} vpunpckhdq zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
evex_22945:
  {evex} vpunpckhdq zmm17{k1}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_22946:
  {evex} vpunpckhdq zmm17{k2}, zmm18, zmmword ptr [r13+r12*4+64]
evex_22947:
  {evex} vpunpckhdq zmm17{k2}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_22948:
  {evex} vpunpckhdq zmm17{k3}, zmm18, zmmword ptr [r13+r12*4+64]
evex_22949:
  {evex} vpunpckhdq zmm17{k3}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_22950:
  {evex} vpunpckhdq zmm17{k4}, zmm18, zmmword ptr [r13+r12*4+64]
evex_22951:
  {evex} vpunpckhdq zmm17{k4}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_22952:
  {evex} vpunpckhdq zmm17{k5}, zmm18, zmmword ptr [r13+r12*4+64]
evex_22953:
  {evex} vpunpckhdq zmm17{k5}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_22954:
  {evex} vpunpckhdq zmm17{k6}, zmm18, zmmword ptr [r13+r12*4+64]
evex_22955:
  {evex} vpunpckhdq zmm17{k6}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_22956:
  {evex} vpunpckhdq zmm17{k7}, zmm18, zmmword ptr [r13+r12*4+64]
evex_22957:
  {evex} vpunpckhdq zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_22958:
  {evex} vpunpckhdq zmm17{k1}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_22959:
  {evex} vpunpckhdq zmm17{k1}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_22960:
  {evex} vpunpckhdq zmm17{k2}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_22961:
  {evex} vpunpckhdq zmm17{k2}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_22962:
  {evex} vpunpckhdq zmm17{k3}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_22963:
  {evex} vpunpckhdq zmm17{k3}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_22964:
  {evex} vpunpckhdq zmm17{k4}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_22965:
  {evex} vpunpckhdq zmm17{k4}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_22966:
  {evex} vpunpckhdq zmm17{k5}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_22967:
  {evex} vpunpckhdq zmm17{k5}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_22968:
  {evex} vpunpckhdq zmm17{k6}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_22969:
  {evex} vpunpckhdq zmm17{k6}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_22970:
  {evex} vpunpckhdq zmm17{k7}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_22971:
  {evex} vpunpckhdq zmm17{k7}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_22972:
  {evex} vpunpckhqdq xmm17{k1}, xmm18, xmm31
evex_22973:
  {evex} vpunpckhqdq xmm17{k1}{z}, xmm18, xmm31
evex_22974:
  {evex} vpunpckhqdq xmm17{k2}, xmm18, xmm31
evex_22975:
  {evex} vpunpckhqdq xmm17{k2}{z}, xmm18, xmm31
evex_22976:
  {evex} vpunpckhqdq xmm17{k3}, xmm18, xmm31
evex_22977:
  {evex} vpunpckhqdq xmm17{k3}{z}, xmm18, xmm31
evex_22978:
  {evex} vpunpckhqdq xmm17{k4}, xmm18, xmm31
evex_22979:
  {evex} vpunpckhqdq xmm17{k4}{z}, xmm18, xmm31
evex_22980:
  {evex} vpunpckhqdq xmm17{k5}, xmm18, xmm31
evex_22981:
  {evex} vpunpckhqdq xmm17{k5}{z}, xmm18, xmm31
evex_22982:
  {evex} vpunpckhqdq xmm17{k6}, xmm18, xmm31
evex_22983:
  {evex} vpunpckhqdq xmm17{k6}{z}, xmm18, xmm31
evex_22984:
  {evex} vpunpckhqdq xmm17{k7}, xmm18, xmm31
evex_22985:
  {evex} vpunpckhqdq xmm17{k7}{z}, xmm18, xmm31
evex_22986:
  {evex} vpunpckhqdq xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
evex_22987:
  {evex} vpunpckhqdq xmm17{k1}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_22988:
  {evex} vpunpckhqdq xmm17{k2}, xmm18, xmmword ptr [r13+r12*4+64]
evex_22989:
  {evex} vpunpckhqdq xmm17{k2}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_22990:
  {evex} vpunpckhqdq xmm17{k3}, xmm18, xmmword ptr [r13+r12*4+64]
evex_22991:
  {evex} vpunpckhqdq xmm17{k3}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_22992:
  {evex} vpunpckhqdq xmm17{k4}, xmm18, xmmword ptr [r13+r12*4+64]
evex_22993:
  {evex} vpunpckhqdq xmm17{k4}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_22994:
  {evex} vpunpckhqdq xmm17{k5}, xmm18, xmmword ptr [r13+r12*4+64]
evex_22995:
  {evex} vpunpckhqdq xmm17{k5}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_22996:
  {evex} vpunpckhqdq xmm17{k6}, xmm18, xmmword ptr [r13+r12*4+64]
evex_22997:
  {evex} vpunpckhqdq xmm17{k6}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_22998:
  {evex} vpunpckhqdq xmm17{k7}, xmm18, xmmword ptr [r13+r12*4+64]
evex_22999:
  {evex} vpunpckhqdq xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_23000:
  {evex} vpunpckhqdq xmm17{k1}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_23001:
  {evex} vpunpckhqdq xmm17{k1}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_23002:
  {evex} vpunpckhqdq xmm17{k2}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_23003:
  {evex} vpunpckhqdq xmm17{k2}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_23004:
  {evex} vpunpckhqdq xmm17{k3}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_23005:
  {evex} vpunpckhqdq xmm17{k3}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_23006:
  {evex} vpunpckhqdq xmm17{k4}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_23007:
  {evex} vpunpckhqdq xmm17{k4}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_23008:
  {evex} vpunpckhqdq xmm17{k5}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_23009:
  {evex} vpunpckhqdq xmm17{k5}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_23010:
  {evex} vpunpckhqdq xmm17{k6}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_23011:
  {evex} vpunpckhqdq xmm17{k6}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_23012:
  {evex} vpunpckhqdq xmm17{k7}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_23013:
  {evex} vpunpckhqdq xmm17{k7}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_23014:
  {evex} vpunpckhqdq ymm17{k1}, ymm18, ymm31
evex_23015:
  {evex} vpunpckhqdq ymm17{k1}{z}, ymm18, ymm31
evex_23016:
  {evex} vpunpckhqdq ymm17{k2}, ymm18, ymm31
evex_23017:
  {evex} vpunpckhqdq ymm17{k2}{z}, ymm18, ymm31
evex_23018:
  {evex} vpunpckhqdq ymm17{k3}, ymm18, ymm31
evex_23019:
  {evex} vpunpckhqdq ymm17{k3}{z}, ymm18, ymm31
evex_23020:
  {evex} vpunpckhqdq ymm17{k4}, ymm18, ymm31
evex_23021:
  {evex} vpunpckhqdq ymm17{k4}{z}, ymm18, ymm31
evex_23022:
  {evex} vpunpckhqdq ymm17{k5}, ymm18, ymm31
evex_23023:
  {evex} vpunpckhqdq ymm17{k5}{z}, ymm18, ymm31
evex_23024:
  {evex} vpunpckhqdq ymm17{k6}, ymm18, ymm31
evex_23025:
  {evex} vpunpckhqdq ymm17{k6}{z}, ymm18, ymm31
evex_23026:
  {evex} vpunpckhqdq ymm17{k7}, ymm18, ymm31
evex_23027:
  {evex} vpunpckhqdq ymm17{k7}{z}, ymm18, ymm31
evex_23028:
  {evex} vpunpckhqdq ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
evex_23029:
  {evex} vpunpckhqdq ymm17{k1}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_23030:
  {evex} vpunpckhqdq ymm17{k2}, ymm18, ymmword ptr [r13+r12*4+64]
evex_23031:
  {evex} vpunpckhqdq ymm17{k2}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_23032:
  {evex} vpunpckhqdq ymm17{k3}, ymm18, ymmword ptr [r13+r12*4+64]
evex_23033:
  {evex} vpunpckhqdq ymm17{k3}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_23034:
  {evex} vpunpckhqdq ymm17{k4}, ymm18, ymmword ptr [r13+r12*4+64]
evex_23035:
  {evex} vpunpckhqdq ymm17{k4}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_23036:
  {evex} vpunpckhqdq ymm17{k5}, ymm18, ymmword ptr [r13+r12*4+64]
evex_23037:
  {evex} vpunpckhqdq ymm17{k5}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_23038:
  {evex} vpunpckhqdq ymm17{k6}, ymm18, ymmword ptr [r13+r12*4+64]
evex_23039:
  {evex} vpunpckhqdq ymm17{k6}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_23040:
  {evex} vpunpckhqdq ymm17{k7}, ymm18, ymmword ptr [r13+r12*4+64]
evex_23041:
  {evex} vpunpckhqdq ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_23042:
  {evex} vpunpckhqdq ymm17{k1}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_23043:
  {evex} vpunpckhqdq ymm17{k1}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_23044:
  {evex} vpunpckhqdq ymm17{k2}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_23045:
  {evex} vpunpckhqdq ymm17{k2}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_23046:
  {evex} vpunpckhqdq ymm17{k3}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_23047:
  {evex} vpunpckhqdq ymm17{k3}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_23048:
  {evex} vpunpckhqdq ymm17{k4}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_23049:
  {evex} vpunpckhqdq ymm17{k4}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_23050:
  {evex} vpunpckhqdq ymm17{k5}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_23051:
  {evex} vpunpckhqdq ymm17{k5}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_23052:
  {evex} vpunpckhqdq ymm17{k6}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_23053:
  {evex} vpunpckhqdq ymm17{k6}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_23054:
  {evex} vpunpckhqdq ymm17{k7}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_23055:
  {evex} vpunpckhqdq ymm17{k7}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_23056:
  {evex} vpunpckhqdq zmm17{k1}, zmm18, zmm31
evex_23057:
  {evex} vpunpckhqdq zmm17{k1}{z}, zmm18, zmm31
evex_23058:
  {evex} vpunpckhqdq zmm17{k2}, zmm18, zmm31
evex_23059:
  {evex} vpunpckhqdq zmm17{k2}{z}, zmm18, zmm31
evex_23060:
  {evex} vpunpckhqdq zmm17{k3}, zmm18, zmm31
evex_23061:
  {evex} vpunpckhqdq zmm17{k3}{z}, zmm18, zmm31
evex_23062:
  {evex} vpunpckhqdq zmm17{k4}, zmm18, zmm31
evex_23063:
  {evex} vpunpckhqdq zmm17{k4}{z}, zmm18, zmm31
evex_23064:
  {evex} vpunpckhqdq zmm17{k5}, zmm18, zmm31
evex_23065:
  {evex} vpunpckhqdq zmm17{k5}{z}, zmm18, zmm31
evex_23066:
  {evex} vpunpckhqdq zmm17{k6}, zmm18, zmm31
evex_23067:
  {evex} vpunpckhqdq zmm17{k6}{z}, zmm18, zmm31
evex_23068:
  {evex} vpunpckhqdq zmm17{k7}, zmm18, zmm31
evex_23069:
  {evex} vpunpckhqdq zmm17{k7}{z}, zmm18, zmm31
evex_23070:
  {evex} vpunpckhqdq zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
evex_23071:
  {evex} vpunpckhqdq zmm17{k1}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_23072:
  {evex} vpunpckhqdq zmm17{k2}, zmm18, zmmword ptr [r13+r12*4+64]
evex_23073:
  {evex} vpunpckhqdq zmm17{k2}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_23074:
  {evex} vpunpckhqdq zmm17{k3}, zmm18, zmmword ptr [r13+r12*4+64]
evex_23075:
  {evex} vpunpckhqdq zmm17{k3}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_23076:
  {evex} vpunpckhqdq zmm17{k4}, zmm18, zmmword ptr [r13+r12*4+64]
evex_23077:
  {evex} vpunpckhqdq zmm17{k4}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_23078:
  {evex} vpunpckhqdq zmm17{k5}, zmm18, zmmword ptr [r13+r12*4+64]
evex_23079:
  {evex} vpunpckhqdq zmm17{k5}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_23080:
  {evex} vpunpckhqdq zmm17{k6}, zmm18, zmmword ptr [r13+r12*4+64]
evex_23081:
  {evex} vpunpckhqdq zmm17{k6}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_23082:
  {evex} vpunpckhqdq zmm17{k7}, zmm18, zmmword ptr [r13+r12*4+64]
evex_23083:
  {evex} vpunpckhqdq zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_23084:
  {evex} vpunpckhqdq zmm17{k1}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_23085:
  {evex} vpunpckhqdq zmm17{k1}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_23086:
  {evex} vpunpckhqdq zmm17{k2}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_23087:
  {evex} vpunpckhqdq zmm17{k2}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_23088:
  {evex} vpunpckhqdq zmm17{k3}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_23089:
  {evex} vpunpckhqdq zmm17{k3}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_23090:
  {evex} vpunpckhqdq zmm17{k4}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_23091:
  {evex} vpunpckhqdq zmm17{k4}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_23092:
  {evex} vpunpckhqdq zmm17{k5}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_23093:
  {evex} vpunpckhqdq zmm17{k5}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_23094:
  {evex} vpunpckhqdq zmm17{k6}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_23095:
  {evex} vpunpckhqdq zmm17{k6}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_23096:
  {evex} vpunpckhqdq zmm17{k7}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_23097:
  {evex} vpunpckhqdq zmm17{k7}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_23098:
  {evex} vpermi2d xmm17{k3}{z}, xmm18, xmmword ptr [r13-2048]
evex_23099:
  {evex} vpermi2d xmm17{k3}{z}, xmm18, xmmword ptr [r13+2032]
evex_23100:
  {evex} vpermi2d xmm17{k3}{z}, xmm18, xmmword ptr [r13-2064]
evex_23101:
  {evex} vpermi2d xmm17{k3}{z}, xmm18, xmmword ptr [r13+2048]
evex_23102:
  {evex} vpermi2d xmm17{k3}{z}, xmm18, xmmword ptr [r13+17]
evex_23103:
  {evex} vpermi2d xmm17{k3}{z}, xmm18, xmmword ptr [r13-17]
evex_23104:
  {evex} vpermi2d xmm17{k3}{z}, xmm18, xmmword ptr [r13+0]
evex_23105:
  {evex} vpermi2d xmm17{k3}{z}, xmm18, dword ptr [r13-512]{1to4}
evex_23106:
  {evex} vpermi2d xmm17{k3}{z}, xmm18, dword ptr [r13+508]{1to4}
evex_23107:
  {evex} vpermi2d xmm17{k3}{z}, xmm18, dword ptr [r13-516]{1to4}
evex_23108:
  {evex} vpermi2d xmm17{k3}{z}, xmm18, dword ptr [r13+512]{1to4}
evex_23109:
  {evex} vpermi2d xmm17{k3}{z}, xmm18, dword ptr [r13+5]{1to4}
evex_23110:
  {evex} vpermi2d xmm17{k3}{z}, xmm18, dword ptr [r13-5]{1to4}
evex_23111:
  {evex} vpermi2d xmm17{k3}{z}, xmm18, dword ptr [r13+0]{1to4}
evex_23112:
  {evex} vpermi2d ymm17{k3}{z}, ymm18, ymmword ptr [r13-4096]
evex_23113:
  {evex} vpermi2d ymm17{k3}{z}, ymm18, ymmword ptr [r13+4064]
evex_23114:
  {evex} vpermi2d ymm17{k3}{z}, ymm18, ymmword ptr [r13-4128]
evex_23115:
  {evex} vpermi2d ymm17{k3}{z}, ymm18, ymmword ptr [r13+4096]
evex_23116:
  {evex} vpermi2d ymm17{k3}{z}, ymm18, ymmword ptr [r13+33]
evex_23117:
  {evex} vpermi2d ymm17{k3}{z}, ymm18, ymmword ptr [r13-33]
evex_23118:
  {evex} vpermi2d ymm17{k3}{z}, ymm18, ymmword ptr [r13+0]
evex_23119:
  {evex} vpermi2d ymm17{k3}{z}, ymm18, dword ptr [r13-512]{1to8}
evex_23120:
  {evex} vpermi2d ymm17{k3}{z}, ymm18, dword ptr [r13+508]{1to8}
evex_23121:
  {evex} vpermi2d ymm17{k3}{z}, ymm18, dword ptr [r13-516]{1to8}
evex_23122:
  {evex} vpermi2d ymm17{k3}{z}, ymm18, dword ptr [r13+512]{1to8}
evex_23123:
  {evex} vpermi2d ymm17{k3}{z}, ymm18, dword ptr [r13+5]{1to8}
evex_23124:
  {evex} vpermi2d ymm17{k3}{z}, ymm18, dword ptr [r13-5]{1to8}
evex_23125:
  {evex} vpermi2d ymm17{k3}{z}, ymm18, dword ptr [r13+0]{1to8}
evex_23126:
  {evex} vpermi2d zmm17{k3}{z}, zmm18, zmmword ptr [r13-8192]
evex_23127:
  {evex} vpermi2d zmm17{k3}{z}, zmm18, zmmword ptr [r13+8128]
evex_23128:
  {evex} vpermi2d zmm17{k3}{z}, zmm18, zmmword ptr [r13-8256]
evex_23129:
  {evex} vpermi2d zmm17{k3}{z}, zmm18, zmmword ptr [r13+8192]
evex_23130:
  {evex} vpermi2d zmm17{k3}{z}, zmm18, zmmword ptr [r13+65]
evex_23131:
  {evex} vpermi2d zmm17{k3}{z}, zmm18, zmmword ptr [r13-65]
evex_23132:
  {evex} vpermi2d zmm17{k3}{z}, zmm18, zmmword ptr [r13+0]
evex_23133:
  {evex} vpermi2d zmm17{k3}{z}, zmm18, dword ptr [r13-512]{1to16}
evex_23134:
  {evex} vpermi2d zmm17{k3}{z}, zmm18, dword ptr [r13+508]{1to16}
evex_23135:
  {evex} vpermi2d zmm17{k3}{z}, zmm18, dword ptr [r13-516]{1to16}
evex_23136:
  {evex} vpermi2d zmm17{k3}{z}, zmm18, dword ptr [r13+512]{1to16}
evex_23137:
  {evex} vpermi2d zmm17{k3}{z}, zmm18, dword ptr [r13+5]{1to16}
evex_23138:
  {evex} vpermi2d zmm17{k3}{z}, zmm18, dword ptr [r13-5]{1to16}
evex_23139:
  {evex} vpermi2d zmm17{k3}{z}, zmm18, dword ptr [r13+0]{1to16}
evex_23140:
  {evex} vpermi2q xmm17{k3}{z}, xmm18, xmmword ptr [r13-2048]
evex_23141:
  {evex} vpermi2q xmm17{k3}{z}, xmm18, xmmword ptr [r13+2032]
evex_23142:
  {evex} vpermi2q xmm17{k3}{z}, xmm18, xmmword ptr [r13-2064]
evex_23143:
  {evex} vpermi2q xmm17{k3}{z}, xmm18, xmmword ptr [r13+2048]
evex_23144:
  {evex} vpermi2q xmm17{k3}{z}, xmm18, xmmword ptr [r13+17]
evex_23145:
  {evex} vpermi2q xmm17{k3}{z}, xmm18, xmmword ptr [r13-17]
evex_23146:
  {evex} vpermi2q xmm17{k3}{z}, xmm18, xmmword ptr [r13+0]
evex_23147:
  {evex} vpermi2q xmm17{k3}{z}, xmm18, qword ptr [r13-1024]{1to2}
evex_23148:
  {evex} vpermi2q xmm17{k3}{z}, xmm18, qword ptr [r13+1016]{1to2}
evex_23149:
  {evex} vpermi2q xmm17{k3}{z}, xmm18, qword ptr [r13-1032]{1to2}
evex_23150:
  {evex} vpermi2q xmm17{k3}{z}, xmm18, qword ptr [r13+1024]{1to2}
evex_23151:
  {evex} vpermi2q xmm17{k3}{z}, xmm18, qword ptr [r13+9]{1to2}
evex_23152:
  {evex} vpermi2q xmm17{k3}{z}, xmm18, qword ptr [r13-9]{1to2}
evex_23153:
  {evex} vpermi2q xmm17{k3}{z}, xmm18, qword ptr [r13+0]{1to2}
evex_23154:
  {evex} vpermi2q ymm17{k3}{z}, ymm18, ymmword ptr [r13-4096]
evex_23155:
  {evex} vpermi2q ymm17{k3}{z}, ymm18, ymmword ptr [r13+4064]
evex_23156:
  {evex} vpermi2q ymm17{k3}{z}, ymm18, ymmword ptr [r13-4128]
evex_23157:
  {evex} vpermi2q ymm17{k3}{z}, ymm18, ymmword ptr [r13+4096]
evex_23158:
  {evex} vpermi2q ymm17{k3}{z}, ymm18, ymmword ptr [r13+33]
evex_23159:
  {evex} vpermi2q ymm17{k3}{z}, ymm18, ymmword ptr [r13-33]
evex_23160:
  {evex} vpermi2q ymm17{k3}{z}, ymm18, ymmword ptr [r13+0]
evex_23161:
  {evex} vpermi2q ymm17{k3}{z}, ymm18, qword ptr [r13-1024]{1to4}
evex_23162:
  {evex} vpermi2q ymm17{k3}{z}, ymm18, qword ptr [r13+1016]{1to4}
evex_23163:
  {evex} vpermi2q ymm17{k3}{z}, ymm18, qword ptr [r13-1032]{1to4}
evex_23164:
  {evex} vpermi2q ymm17{k3}{z}, ymm18, qword ptr [r13+1024]{1to4}
evex_23165:
  {evex} vpermi2q ymm17{k3}{z}, ymm18, qword ptr [r13+9]{1to4}
evex_23166:
  {evex} vpermi2q ymm17{k3}{z}, ymm18, qword ptr [r13-9]{1to4}
evex_23167:
  {evex} vpermi2q ymm17{k3}{z}, ymm18, qword ptr [r13+0]{1to4}
evex_23168:
  {evex} vpermi2q zmm17{k3}{z}, zmm18, zmmword ptr [r13-8192]
evex_23169:
  {evex} vpermi2q zmm17{k3}{z}, zmm18, zmmword ptr [r13+8128]
evex_23170:
  {evex} vpermi2q zmm17{k3}{z}, zmm18, zmmword ptr [r13-8256]
evex_23171:
  {evex} vpermi2q zmm17{k3}{z}, zmm18, zmmword ptr [r13+8192]
evex_23172:
  {evex} vpermi2q zmm17{k3}{z}, zmm18, zmmword ptr [r13+65]
evex_23173:
  {evex} vpermi2q zmm17{k3}{z}, zmm18, zmmword ptr [r13-65]
evex_23174:
  {evex} vpermi2q zmm17{k3}{z}, zmm18, zmmword ptr [r13+0]
evex_23175:
  {evex} vpermi2q zmm17{k3}{z}, zmm18, qword ptr [r13-1024]{1to8}
evex_23176:
  {evex} vpermi2q zmm17{k3}{z}, zmm18, qword ptr [r13+1016]{1to8}
evex_23177:
  {evex} vpermi2q zmm17{k3}{z}, zmm18, qword ptr [r13-1032]{1to8}
evex_23178:
  {evex} vpermi2q zmm17{k3}{z}, zmm18, qword ptr [r13+1024]{1to8}
evex_23179:
  {evex} vpermi2q zmm17{k3}{z}, zmm18, qword ptr [r13+9]{1to8}
evex_23180:
  {evex} vpermi2q zmm17{k3}{z}, zmm18, qword ptr [r13-9]{1to8}
evex_23181:
  {evex} vpermi2q zmm17{k3}{z}, zmm18, qword ptr [r13+0]{1to8}
evex_23182:
  {evex} vpermi2ps xmm17{k3}{z}, xmm18, xmmword ptr [r13-2048]
evex_23183:
  {evex} vpermi2ps xmm17{k3}{z}, xmm18, xmmword ptr [r13+2032]
evex_23184:
  {evex} vpermi2ps xmm17{k3}{z}, xmm18, xmmword ptr [r13-2064]
evex_23185:
  {evex} vpermi2ps xmm17{k3}{z}, xmm18, xmmword ptr [r13+2048]
evex_23186:
  {evex} vpermi2ps xmm17{k3}{z}, xmm18, xmmword ptr [r13+17]
evex_23187:
  {evex} vpermi2ps xmm17{k3}{z}, xmm18, xmmword ptr [r13-17]
evex_23188:
  {evex} vpermi2ps xmm17{k3}{z}, xmm18, xmmword ptr [r13+0]
evex_23189:
  {evex} vpermi2ps xmm17{k3}{z}, xmm18, dword ptr [r13-512]{1to4}
evex_23190:
  {evex} vpermi2ps xmm17{k3}{z}, xmm18, dword ptr [r13+508]{1to4}
evex_23191:
  {evex} vpermi2ps xmm17{k3}{z}, xmm18, dword ptr [r13-516]{1to4}
evex_23192:
  {evex} vpermi2ps xmm17{k3}{z}, xmm18, dword ptr [r13+512]{1to4}
evex_23193:
  {evex} vpermi2ps xmm17{k3}{z}, xmm18, dword ptr [r13+5]{1to4}
evex_23194:
  {evex} vpermi2ps xmm17{k3}{z}, xmm18, dword ptr [r13-5]{1to4}
evex_23195:
  {evex} vpermi2ps xmm17{k3}{z}, xmm18, dword ptr [r13+0]{1to4}
evex_23196:
  {evex} vpermi2ps ymm17{k3}{z}, ymm18, ymmword ptr [r13-4096]
evex_23197:
  {evex} vpermi2ps ymm17{k3}{z}, ymm18, ymmword ptr [r13+4064]
evex_23198:
  {evex} vpermi2ps ymm17{k3}{z}, ymm18, ymmword ptr [r13-4128]
evex_23199:
  {evex} vpermi2ps ymm17{k3}{z}, ymm18, ymmword ptr [r13+4096]
evex_23200:
  {evex} vpermi2ps ymm17{k3}{z}, ymm18, ymmword ptr [r13+33]
evex_23201:
  {evex} vpermi2ps ymm17{k3}{z}, ymm18, ymmword ptr [r13-33]
evex_23202:
  {evex} vpermi2ps ymm17{k3}{z}, ymm18, ymmword ptr [r13+0]
evex_23203:
  {evex} vpermi2ps ymm17{k3}{z}, ymm18, dword ptr [r13-512]{1to8}
evex_23204:
  {evex} vpermi2ps ymm17{k3}{z}, ymm18, dword ptr [r13+508]{1to8}
evex_23205:
  {evex} vpermi2ps ymm17{k3}{z}, ymm18, dword ptr [r13-516]{1to8}
evex_23206:
  {evex} vpermi2ps ymm17{k3}{z}, ymm18, dword ptr [r13+512]{1to8}
evex_23207:
  {evex} vpermi2ps ymm17{k3}{z}, ymm18, dword ptr [r13+5]{1to8}
evex_23208:
  {evex} vpermi2ps ymm17{k3}{z}, ymm18, dword ptr [r13-5]{1to8}
evex_23209:
  {evex} vpermi2ps ymm17{k3}{z}, ymm18, dword ptr [r13+0]{1to8}
evex_23210:
  {evex} vpermi2ps zmm17{k3}{z}, zmm18, zmmword ptr [r13-8192]
evex_23211:
  {evex} vpermi2ps zmm17{k3}{z}, zmm18, zmmword ptr [r13+8128]
evex_23212:
  {evex} vpermi2ps zmm17{k3}{z}, zmm18, zmmword ptr [r13-8256]
evex_23213:
  {evex} vpermi2ps zmm17{k3}{z}, zmm18, zmmword ptr [r13+8192]
evex_23214:
  {evex} vpermi2ps zmm17{k3}{z}, zmm18, zmmword ptr [r13+65]
evex_23215:
  {evex} vpermi2ps zmm17{k3}{z}, zmm18, zmmword ptr [r13-65]
evex_23216:
  {evex} vpermi2ps zmm17{k3}{z}, zmm18, zmmword ptr [r13+0]
evex_23217:
  {evex} vpermi2ps zmm17{k3}{z}, zmm18, dword ptr [r13-512]{1to16}
evex_23218:
  {evex} vpermi2ps zmm17{k3}{z}, zmm18, dword ptr [r13+508]{1to16}
evex_23219:
  {evex} vpermi2ps zmm17{k3}{z}, zmm18, dword ptr [r13-516]{1to16}
evex_23220:
  {evex} vpermi2ps zmm17{k3}{z}, zmm18, dword ptr [r13+512]{1to16}
evex_23221:
  {evex} vpermi2ps zmm17{k3}{z}, zmm18, dword ptr [r13+5]{1to16}
evex_23222:
  {evex} vpermi2ps zmm17{k3}{z}, zmm18, dword ptr [r13-5]{1to16}
evex_23223:
  {evex} vpermi2ps zmm17{k3}{z}, zmm18, dword ptr [r13+0]{1to16}
evex_23224:
  {evex} vpermi2pd xmm17{k3}{z}, xmm18, xmmword ptr [r13-2048]
evex_23225:
  {evex} vpermi2pd xmm17{k3}{z}, xmm18, xmmword ptr [r13+2032]
evex_23226:
  {evex} vpermi2pd xmm17{k3}{z}, xmm18, xmmword ptr [r13-2064]
evex_23227:
  {evex} vpermi2pd xmm17{k3}{z}, xmm18, xmmword ptr [r13+2048]
evex_23228:
  {evex} vpermi2pd xmm17{k3}{z}, xmm18, xmmword ptr [r13+17]
evex_23229:
  {evex} vpermi2pd xmm17{k3}{z}, xmm18, xmmword ptr [r13-17]
evex_23230:
  {evex} vpermi2pd xmm17{k3}{z}, xmm18, xmmword ptr [r13+0]
evex_23231:
  {evex} vpermi2pd xmm17{k3}{z}, xmm18, qword ptr [r13-1024]{1to2}
evex_23232:
  {evex} vpermi2pd xmm17{k3}{z}, xmm18, qword ptr [r13+1016]{1to2}
evex_23233:
  {evex} vpermi2pd xmm17{k3}{z}, xmm18, qword ptr [r13-1032]{1to2}
evex_23234:
  {evex} vpermi2pd xmm17{k3}{z}, xmm18, qword ptr [r13+1024]{1to2}
evex_23235:
  {evex} vpermi2pd xmm17{k3}{z}, xmm18, qword ptr [r13+9]{1to2}
evex_23236:
  {evex} vpermi2pd xmm17{k3}{z}, xmm18, qword ptr [r13-9]{1to2}
evex_23237:
  {evex} vpermi2pd xmm17{k3}{z}, xmm18, qword ptr [r13+0]{1to2}
evex_23238:
  {evex} vpermi2pd ymm17{k3}{z}, ymm18, ymmword ptr [r13-4096]
evex_23239:
  {evex} vpermi2pd ymm17{k3}{z}, ymm18, ymmword ptr [r13+4064]
evex_23240:
  {evex} vpermi2pd ymm17{k3}{z}, ymm18, ymmword ptr [r13-4128]
evex_23241:
  {evex} vpermi2pd ymm17{k3}{z}, ymm18, ymmword ptr [r13+4096]
evex_23242:
  {evex} vpermi2pd ymm17{k3}{z}, ymm18, ymmword ptr [r13+33]
evex_23243:
  {evex} vpermi2pd ymm17{k3}{z}, ymm18, ymmword ptr [r13-33]
evex_23244:
  {evex} vpermi2pd ymm17{k3}{z}, ymm18, ymmword ptr [r13+0]
evex_23245:
  {evex} vpermi2pd ymm17{k3}{z}, ymm18, qword ptr [r13-1024]{1to4}
evex_23246:
  {evex} vpermi2pd ymm17{k3}{z}, ymm18, qword ptr [r13+1016]{1to4}
evex_23247:
  {evex} vpermi2pd ymm17{k3}{z}, ymm18, qword ptr [r13-1032]{1to4}
evex_23248:
  {evex} vpermi2pd ymm17{k3}{z}, ymm18, qword ptr [r13+1024]{1to4}
evex_23249:
  {evex} vpermi2pd ymm17{k3}{z}, ymm18, qword ptr [r13+9]{1to4}
evex_23250:
  {evex} vpermi2pd ymm17{k3}{z}, ymm18, qword ptr [r13-9]{1to4}
evex_23251:
  {evex} vpermi2pd ymm17{k3}{z}, ymm18, qword ptr [r13+0]{1to4}
evex_23252:
  {evex} vpermi2pd zmm17{k3}{z}, zmm18, zmmword ptr [r13-8192]
evex_23253:
  {evex} vpermi2pd zmm17{k3}{z}, zmm18, zmmword ptr [r13+8128]
evex_23254:
  {evex} vpermi2pd zmm17{k3}{z}, zmm18, zmmword ptr [r13-8256]
evex_23255:
  {evex} vpermi2pd zmm17{k3}{z}, zmm18, zmmword ptr [r13+8192]
evex_23256:
  {evex} vpermi2pd zmm17{k3}{z}, zmm18, zmmword ptr [r13+65]
evex_23257:
  {evex} vpermi2pd zmm17{k3}{z}, zmm18, zmmword ptr [r13-65]
evex_23258:
  {evex} vpermi2pd zmm17{k3}{z}, zmm18, zmmword ptr [r13+0]
evex_23259:
  {evex} vpermi2pd zmm17{k3}{z}, zmm18, qword ptr [r13-1024]{1to8}
evex_23260:
  {evex} vpermi2pd zmm17{k3}{z}, zmm18, qword ptr [r13+1016]{1to8}
evex_23261:
  {evex} vpermi2pd zmm17{k3}{z}, zmm18, qword ptr [r13-1032]{1to8}
evex_23262:
  {evex} vpermi2pd zmm17{k3}{z}, zmm18, qword ptr [r13+1024]{1to8}
evex_23263:
  {evex} vpermi2pd zmm17{k3}{z}, zmm18, qword ptr [r13+9]{1to8}
evex_23264:
  {evex} vpermi2pd zmm17{k3}{z}, zmm18, qword ptr [r13-9]{1to8}
evex_23265:
  {evex} vpermi2pd zmm17{k3}{z}, zmm18, qword ptr [r13+0]{1to8}
evex_23266:
  {evex} vpermt2d xmm17{k3}{z}, xmm18, xmmword ptr [r13-2048]
evex_23267:
  {evex} vpermt2d xmm17{k3}{z}, xmm18, xmmword ptr [r13+2032]
evex_23268:
  {evex} vpermt2d xmm17{k3}{z}, xmm18, xmmword ptr [r13-2064]
evex_23269:
  {evex} vpermt2d xmm17{k3}{z}, xmm18, xmmword ptr [r13+2048]
evex_23270:
  {evex} vpermt2d xmm17{k3}{z}, xmm18, xmmword ptr [r13+17]
evex_23271:
  {evex} vpermt2d xmm17{k3}{z}, xmm18, xmmword ptr [r13-17]
evex_23272:
  {evex} vpermt2d xmm17{k3}{z}, xmm18, xmmword ptr [r13+0]
evex_23273:
  {evex} vpermt2d xmm17{k3}{z}, xmm18, dword ptr [r13-512]{1to4}
evex_23274:
  {evex} vpermt2d xmm17{k3}{z}, xmm18, dword ptr [r13+508]{1to4}
evex_23275:
  {evex} vpermt2d xmm17{k3}{z}, xmm18, dword ptr [r13-516]{1to4}
evex_23276:
  {evex} vpermt2d xmm17{k3}{z}, xmm18, dword ptr [r13+512]{1to4}
evex_23277:
  {evex} vpermt2d xmm17{k3}{z}, xmm18, dword ptr [r13+5]{1to4}
evex_23278:
  {evex} vpermt2d xmm17{k3}{z}, xmm18, dword ptr [r13-5]{1to4}
evex_23279:
  {evex} vpermt2d xmm17{k3}{z}, xmm18, dword ptr [r13+0]{1to4}
evex_23280:
  {evex} vpermt2d ymm17{k3}{z}, ymm18, ymmword ptr [r13-4096]
evex_23281:
  {evex} vpermt2d ymm17{k3}{z}, ymm18, ymmword ptr [r13+4064]
evex_23282:
  {evex} vpermt2d ymm17{k3}{z}, ymm18, ymmword ptr [r13-4128]
evex_23283:
  {evex} vpermt2d ymm17{k3}{z}, ymm18, ymmword ptr [r13+4096]
evex_23284:
  {evex} vpermt2d ymm17{k3}{z}, ymm18, ymmword ptr [r13+33]
evex_23285:
  {evex} vpermt2d ymm17{k3}{z}, ymm18, ymmword ptr [r13-33]
evex_23286:
  {evex} vpermt2d ymm17{k3}{z}, ymm18, ymmword ptr [r13+0]
evex_23287:
  {evex} vpermt2d ymm17{k3}{z}, ymm18, dword ptr [r13-512]{1to8}
evex_23288:
  {evex} vpermt2d ymm17{k3}{z}, ymm18, dword ptr [r13+508]{1to8}
evex_23289:
  {evex} vpermt2d ymm17{k3}{z}, ymm18, dword ptr [r13-516]{1to8}
evex_23290:
  {evex} vpermt2d ymm17{k3}{z}, ymm18, dword ptr [r13+512]{1to8}
evex_23291:
  {evex} vpermt2d ymm17{k3}{z}, ymm18, dword ptr [r13+5]{1to8}
evex_23292:
  {evex} vpermt2d ymm17{k3}{z}, ymm18, dword ptr [r13-5]{1to8}
evex_23293:
  {evex} vpermt2d ymm17{k3}{z}, ymm18, dword ptr [r13+0]{1to8}
evex_23294:
  {evex} vpermt2d zmm17{k3}{z}, zmm18, zmmword ptr [r13-8192]
evex_23295:
  {evex} vpermt2d zmm17{k3}{z}, zmm18, zmmword ptr [r13+8128]
evex_23296:
  {evex} vpermt2d zmm17{k3}{z}, zmm18, zmmword ptr [r13-8256]
evex_23297:
  {evex} vpermt2d zmm17{k3}{z}, zmm18, zmmword ptr [r13+8192]
evex_23298:
  {evex} vpermt2d zmm17{k3}{z}, zmm18, zmmword ptr [r13+65]
evex_23299:
  {evex} vpermt2d zmm17{k3}{z}, zmm18, zmmword ptr [r13-65]
evex_23300:
  {evex} vpermt2d zmm17{k3}{z}, zmm18, zmmword ptr [r13+0]
evex_23301:
  {evex} vpermt2d zmm17{k3}{z}, zmm18, dword ptr [r13-512]{1to16}
evex_23302:
  {evex} vpermt2d zmm17{k3}{z}, zmm18, dword ptr [r13+508]{1to16}
evex_23303:
  {evex} vpermt2d zmm17{k3}{z}, zmm18, dword ptr [r13-516]{1to16}
evex_23304:
  {evex} vpermt2d zmm17{k3}{z}, zmm18, dword ptr [r13+512]{1to16}
evex_23305:
  {evex} vpermt2d zmm17{k3}{z}, zmm18, dword ptr [r13+5]{1to16}
evex_23306:
  {evex} vpermt2d zmm17{k3}{z}, zmm18, dword ptr [r13-5]{1to16}
evex_23307:
  {evex} vpermt2d zmm17{k3}{z}, zmm18, dword ptr [r13+0]{1to16}
evex_23308:
  {evex} vpermt2q xmm17{k3}{z}, xmm18, xmmword ptr [r13-2048]
evex_23309:
  {evex} vpermt2q xmm17{k3}{z}, xmm18, xmmword ptr [r13+2032]
evex_23310:
  {evex} vpermt2q xmm17{k3}{z}, xmm18, xmmword ptr [r13-2064]
evex_23311:
  {evex} vpermt2q xmm17{k3}{z}, xmm18, xmmword ptr [r13+2048]
evex_23312:
  {evex} vpermt2q xmm17{k3}{z}, xmm18, xmmword ptr [r13+17]
evex_23313:
  {evex} vpermt2q xmm17{k3}{z}, xmm18, xmmword ptr [r13-17]
evex_23314:
  {evex} vpermt2q xmm17{k3}{z}, xmm18, xmmword ptr [r13+0]
evex_23315:
  {evex} vpermt2q xmm17{k3}{z}, xmm18, qword ptr [r13-1024]{1to2}
evex_23316:
  {evex} vpermt2q xmm17{k3}{z}, xmm18, qword ptr [r13+1016]{1to2}
evex_23317:
  {evex} vpermt2q xmm17{k3}{z}, xmm18, qword ptr [r13-1032]{1to2}
evex_23318:
  {evex} vpermt2q xmm17{k3}{z}, xmm18, qword ptr [r13+1024]{1to2}
evex_23319:
  {evex} vpermt2q xmm17{k3}{z}, xmm18, qword ptr [r13+9]{1to2}
evex_23320:
  {evex} vpermt2q xmm17{k3}{z}, xmm18, qword ptr [r13-9]{1to2}
evex_23321:
  {evex} vpermt2q xmm17{k3}{z}, xmm18, qword ptr [r13+0]{1to2}
evex_23322:
  {evex} vpermt2q ymm17{k3}{z}, ymm18, ymmword ptr [r13-4096]
evex_23323:
  {evex} vpermt2q ymm17{k3}{z}, ymm18, ymmword ptr [r13+4064]
evex_23324:
  {evex} vpermt2q ymm17{k3}{z}, ymm18, ymmword ptr [r13-4128]
evex_23325:
  {evex} vpermt2q ymm17{k3}{z}, ymm18, ymmword ptr [r13+4096]
evex_23326:
  {evex} vpermt2q ymm17{k3}{z}, ymm18, ymmword ptr [r13+33]
evex_23327:
  {evex} vpermt2q ymm17{k3}{z}, ymm18, ymmword ptr [r13-33]
evex_23328:
  {evex} vpermt2q ymm17{k3}{z}, ymm18, ymmword ptr [r13+0]
evex_23329:
  {evex} vpermt2q ymm17{k3}{z}, ymm18, qword ptr [r13-1024]{1to4}
evex_23330:
  {evex} vpermt2q ymm17{k3}{z}, ymm18, qword ptr [r13+1016]{1to4}
evex_23331:
  {evex} vpermt2q ymm17{k3}{z}, ymm18, qword ptr [r13-1032]{1to4}
evex_23332:
  {evex} vpermt2q ymm17{k3}{z}, ymm18, qword ptr [r13+1024]{1to4}
evex_23333:
  {evex} vpermt2q ymm17{k3}{z}, ymm18, qword ptr [r13+9]{1to4}
evex_23334:
  {evex} vpermt2q ymm17{k3}{z}, ymm18, qword ptr [r13-9]{1to4}
evex_23335:
  {evex} vpermt2q ymm17{k3}{z}, ymm18, qword ptr [r13+0]{1to4}
evex_23336:
  {evex} vpermt2q zmm17{k3}{z}, zmm18, zmmword ptr [r13-8192]
evex_23337:
  {evex} vpermt2q zmm17{k3}{z}, zmm18, zmmword ptr [r13+8128]
evex_23338:
  {evex} vpermt2q zmm17{k3}{z}, zmm18, zmmword ptr [r13-8256]
evex_23339:
  {evex} vpermt2q zmm17{k3}{z}, zmm18, zmmword ptr [r13+8192]
evex_23340:
  {evex} vpermt2q zmm17{k3}{z}, zmm18, zmmword ptr [r13+65]
evex_23341:
  {evex} vpermt2q zmm17{k3}{z}, zmm18, zmmword ptr [r13-65]
evex_23342:
  {evex} vpermt2q zmm17{k3}{z}, zmm18, zmmword ptr [r13+0]
evex_23343:
  {evex} vpermt2q zmm17{k3}{z}, zmm18, qword ptr [r13-1024]{1to8}
evex_23344:
  {evex} vpermt2q zmm17{k3}{z}, zmm18, qword ptr [r13+1016]{1to8}
evex_23345:
  {evex} vpermt2q zmm17{k3}{z}, zmm18, qword ptr [r13-1032]{1to8}
evex_23346:
  {evex} vpermt2q zmm17{k3}{z}, zmm18, qword ptr [r13+1024]{1to8}
evex_23347:
  {evex} vpermt2q zmm17{k3}{z}, zmm18, qword ptr [r13+9]{1to8}
evex_23348:
  {evex} vpermt2q zmm17{k3}{z}, zmm18, qword ptr [r13-9]{1to8}
evex_23349:
  {evex} vpermt2q zmm17{k3}{z}, zmm18, qword ptr [r13+0]{1to8}
evex_23350:
  {evex} vpermt2ps xmm17{k3}{z}, xmm18, xmmword ptr [r13-2048]
evex_23351:
  {evex} vpermt2ps xmm17{k3}{z}, xmm18, xmmword ptr [r13+2032]
evex_23352:
  {evex} vpermt2ps xmm17{k3}{z}, xmm18, xmmword ptr [r13-2064]
evex_23353:
  {evex} vpermt2ps xmm17{k3}{z}, xmm18, xmmword ptr [r13+2048]
evex_23354:
  {evex} vpermt2ps xmm17{k3}{z}, xmm18, xmmword ptr [r13+17]
evex_23355:
  {evex} vpermt2ps xmm17{k3}{z}, xmm18, xmmword ptr [r13-17]
evex_23356:
  {evex} vpermt2ps xmm17{k3}{z}, xmm18, xmmword ptr [r13+0]
evex_23357:
  {evex} vpermt2ps xmm17{k3}{z}, xmm18, dword ptr [r13-512]{1to4}
evex_23358:
  {evex} vpermt2ps xmm17{k3}{z}, xmm18, dword ptr [r13+508]{1to4}
evex_23359:
  {evex} vpermt2ps xmm17{k3}{z}, xmm18, dword ptr [r13-516]{1to4}
evex_23360:
  {evex} vpermt2ps xmm17{k3}{z}, xmm18, dword ptr [r13+512]{1to4}
evex_23361:
  {evex} vpermt2ps xmm17{k3}{z}, xmm18, dword ptr [r13+5]{1to4}
evex_23362:
  {evex} vpermt2ps xmm17{k3}{z}, xmm18, dword ptr [r13-5]{1to4}
evex_23363:
  {evex} vpermt2ps xmm17{k3}{z}, xmm18, dword ptr [r13+0]{1to4}
evex_23364:
  {evex} vpermt2ps ymm17{k3}{z}, ymm18, ymmword ptr [r13-4096]
evex_23365:
  {evex} vpermt2ps ymm17{k3}{z}, ymm18, ymmword ptr [r13+4064]
evex_23366:
  {evex} vpermt2ps ymm17{k3}{z}, ymm18, ymmword ptr [r13-4128]
evex_23367:
  {evex} vpermt2ps ymm17{k3}{z}, ymm18, ymmword ptr [r13+4096]
evex_23368:
  {evex} vpermt2ps ymm17{k3}{z}, ymm18, ymmword ptr [r13+33]
evex_23369:
  {evex} vpermt2ps ymm17{k3}{z}, ymm18, ymmword ptr [r13-33]
evex_23370:
  {evex} vpermt2ps ymm17{k3}{z}, ymm18, ymmword ptr [r13+0]
evex_23371:
  {evex} vpermt2ps ymm17{k3}{z}, ymm18, dword ptr [r13-512]{1to8}
evex_23372:
  {evex} vpermt2ps ymm17{k3}{z}, ymm18, dword ptr [r13+508]{1to8}
evex_23373:
  {evex} vpermt2ps ymm17{k3}{z}, ymm18, dword ptr [r13-516]{1to8}
evex_23374:
  {evex} vpermt2ps ymm17{k3}{z}, ymm18, dword ptr [r13+512]{1to8}
evex_23375:
  {evex} vpermt2ps ymm17{k3}{z}, ymm18, dword ptr [r13+5]{1to8}
evex_23376:
  {evex} vpermt2ps ymm17{k3}{z}, ymm18, dword ptr [r13-5]{1to8}
evex_23377:
  {evex} vpermt2ps ymm17{k3}{z}, ymm18, dword ptr [r13+0]{1to8}
evex_23378:
  {evex} vpermt2ps zmm17{k3}{z}, zmm18, zmmword ptr [r13-8192]
evex_23379:
  {evex} vpermt2ps zmm17{k3}{z}, zmm18, zmmword ptr [r13+8128]
evex_23380:
  {evex} vpermt2ps zmm17{k3}{z}, zmm18, zmmword ptr [r13-8256]
evex_23381:
  {evex} vpermt2ps zmm17{k3}{z}, zmm18, zmmword ptr [r13+8192]
evex_23382:
  {evex} vpermt2ps zmm17{k3}{z}, zmm18, zmmword ptr [r13+65]
evex_23383:
  {evex} vpermt2ps zmm17{k3}{z}, zmm18, zmmword ptr [r13-65]
evex_23384:
  {evex} vpermt2ps zmm17{k3}{z}, zmm18, zmmword ptr [r13+0]
evex_23385:
  {evex} vpermt2ps zmm17{k3}{z}, zmm18, dword ptr [r13-512]{1to16}
evex_23386:
  {evex} vpermt2ps zmm17{k3}{z}, zmm18, dword ptr [r13+508]{1to16}
evex_23387:
  {evex} vpermt2ps zmm17{k3}{z}, zmm18, dword ptr [r13-516]{1to16}
evex_23388:
  {evex} vpermt2ps zmm17{k3}{z}, zmm18, dword ptr [r13+512]{1to16}
evex_23389:
  {evex} vpermt2ps zmm17{k3}{z}, zmm18, dword ptr [r13+5]{1to16}
evex_23390:
  {evex} vpermt2ps zmm17{k3}{z}, zmm18, dword ptr [r13-5]{1to16}
evex_23391:
  {evex} vpermt2ps zmm17{k3}{z}, zmm18, dword ptr [r13+0]{1to16}
evex_23392:
  {evex} vpermt2pd xmm17{k3}{z}, xmm18, xmmword ptr [r13-2048]
evex_23393:
  {evex} vpermt2pd xmm17{k3}{z}, xmm18, xmmword ptr [r13+2032]
evex_23394:
  {evex} vpermt2pd xmm17{k3}{z}, xmm18, xmmword ptr [r13-2064]
evex_23395:
  {evex} vpermt2pd xmm17{k3}{z}, xmm18, xmmword ptr [r13+2048]
evex_23396:
  {evex} vpermt2pd xmm17{k3}{z}, xmm18, xmmword ptr [r13+17]
evex_23397:
  {evex} vpermt2pd xmm17{k3}{z}, xmm18, xmmword ptr [r13-17]
evex_23398:
  {evex} vpermt2pd xmm17{k3}{z}, xmm18, xmmword ptr [r13+0]
evex_23399:
  {evex} vpermt2pd xmm17{k3}{z}, xmm18, qword ptr [r13-1024]{1to2}
evex_23400:
  {evex} vpermt2pd xmm17{k3}{z}, xmm18, qword ptr [r13+1016]{1to2}
evex_23401:
  {evex} vpermt2pd xmm17{k3}{z}, xmm18, qword ptr [r13-1032]{1to2}
evex_23402:
  {evex} vpermt2pd xmm17{k3}{z}, xmm18, qword ptr [r13+1024]{1to2}
evex_23403:
  {evex} vpermt2pd xmm17{k3}{z}, xmm18, qword ptr [r13+9]{1to2}
evex_23404:
  {evex} vpermt2pd xmm17{k3}{z}, xmm18, qword ptr [r13-9]{1to2}
evex_23405:
  {evex} vpermt2pd xmm17{k3}{z}, xmm18, qword ptr [r13+0]{1to2}
evex_23406:
  {evex} vpermt2pd ymm17{k3}{z}, ymm18, ymmword ptr [r13-4096]
evex_23407:
  {evex} vpermt2pd ymm17{k3}{z}, ymm18, ymmword ptr [r13+4064]
evex_23408:
  {evex} vpermt2pd ymm17{k3}{z}, ymm18, ymmword ptr [r13-4128]
evex_23409:
  {evex} vpermt2pd ymm17{k3}{z}, ymm18, ymmword ptr [r13+4096]
evex_23410:
  {evex} vpermt2pd ymm17{k3}{z}, ymm18, ymmword ptr [r13+33]
evex_23411:
  {evex} vpermt2pd ymm17{k3}{z}, ymm18, ymmword ptr [r13-33]
evex_23412:
  {evex} vpermt2pd ymm17{k3}{z}, ymm18, ymmword ptr [r13+0]
evex_23413:
  {evex} vpermt2pd ymm17{k3}{z}, ymm18, qword ptr [r13-1024]{1to4}
evex_23414:
  {evex} vpermt2pd ymm17{k3}{z}, ymm18, qword ptr [r13+1016]{1to4}
evex_23415:
  {evex} vpermt2pd ymm17{k3}{z}, ymm18, qword ptr [r13-1032]{1to4}
evex_23416:
  {evex} vpermt2pd ymm17{k3}{z}, ymm18, qword ptr [r13+1024]{1to4}
evex_23417:
  {evex} vpermt2pd ymm17{k3}{z}, ymm18, qword ptr [r13+9]{1to4}
evex_23418:
  {evex} vpermt2pd ymm17{k3}{z}, ymm18, qword ptr [r13-9]{1to4}
evex_23419:
  {evex} vpermt2pd ymm17{k3}{z}, ymm18, qword ptr [r13+0]{1to4}
evex_23420:
  {evex} vpermt2pd zmm17{k3}{z}, zmm18, zmmword ptr [r13-8192]
evex_23421:
  {evex} vpermt2pd zmm17{k3}{z}, zmm18, zmmword ptr [r13+8128]
evex_23422:
  {evex} vpermt2pd zmm17{k3}{z}, zmm18, zmmword ptr [r13-8256]
evex_23423:
  {evex} vpermt2pd zmm17{k3}{z}, zmm18, zmmword ptr [r13+8192]
evex_23424:
  {evex} vpermt2pd zmm17{k3}{z}, zmm18, zmmword ptr [r13+65]
evex_23425:
  {evex} vpermt2pd zmm17{k3}{z}, zmm18, zmmword ptr [r13-65]
evex_23426:
  {evex} vpermt2pd zmm17{k3}{z}, zmm18, zmmword ptr [r13+0]
evex_23427:
  {evex} vpermt2pd zmm17{k3}{z}, zmm18, qword ptr [r13-1024]{1to8}
evex_23428:
  {evex} vpermt2pd zmm17{k3}{z}, zmm18, qword ptr [r13+1016]{1to8}
evex_23429:
  {evex} vpermt2pd zmm17{k3}{z}, zmm18, qword ptr [r13-1032]{1to8}
evex_23430:
  {evex} vpermt2pd zmm17{k3}{z}, zmm18, qword ptr [r13+1024]{1to8}
evex_23431:
  {evex} vpermt2pd zmm17{k3}{z}, zmm18, qword ptr [r13+9]{1to8}
evex_23432:
  {evex} vpermt2pd zmm17{k3}{z}, zmm18, qword ptr [r13-9]{1to8}
evex_23433:
  {evex} vpermt2pd zmm17{k3}{z}, zmm18, qword ptr [r13+0]{1to8}
evex_23434:
  {evex} vpermd ymm17{k3}{z}, ymm18, ymmword ptr [r13-4096]
evex_23435:
  {evex} vpermd ymm17{k3}{z}, ymm18, ymmword ptr [r13+4064]
evex_23436:
  {evex} vpermd ymm17{k3}{z}, ymm18, ymmword ptr [r13-4128]
evex_23437:
  {evex} vpermd ymm17{k3}{z}, ymm18, ymmword ptr [r13+4096]
evex_23438:
  {evex} vpermd ymm17{k3}{z}, ymm18, ymmword ptr [r13+33]
evex_23439:
  {evex} vpermd ymm17{k3}{z}, ymm18, ymmword ptr [r13-33]
evex_23440:
  {evex} vpermd ymm17{k3}{z}, ymm18, ymmword ptr [r13+0]
evex_23441:
  {evex} vpermd ymm17{k3}{z}, ymm18, dword ptr [r13-512]{1to8}
evex_23442:
  {evex} vpermd ymm17{k3}{z}, ymm18, dword ptr [r13+508]{1to8}
evex_23443:
  {evex} vpermd ymm17{k3}{z}, ymm18, dword ptr [r13-516]{1to8}
evex_23444:
  {evex} vpermd ymm17{k3}{z}, ymm18, dword ptr [r13+512]{1to8}
evex_23445:
  {evex} vpermd ymm17{k3}{z}, ymm18, dword ptr [r13+5]{1to8}
evex_23446:
  {evex} vpermd ymm17{k3}{z}, ymm18, dword ptr [r13-5]{1to8}
evex_23447:
  {evex} vpermd ymm17{k3}{z}, ymm18, dword ptr [r13+0]{1to8}
evex_23448:
  {evex} vpermd zmm17{k3}{z}, zmm18, zmmword ptr [r13-8192]
evex_23449:
  {evex} vpermd zmm17{k3}{z}, zmm18, zmmword ptr [r13+8128]
evex_23450:
  {evex} vpermd zmm17{k3}{z}, zmm18, zmmword ptr [r13-8256]
evex_23451:
  {evex} vpermd zmm17{k3}{z}, zmm18, zmmword ptr [r13+8192]
evex_23452:
  {evex} vpermd zmm17{k3}{z}, zmm18, zmmword ptr [r13+65]
evex_23453:
  {evex} vpermd zmm17{k3}{z}, zmm18, zmmword ptr [r13-65]
evex_23454:
  {evex} vpermd zmm17{k3}{z}, zmm18, zmmword ptr [r13+0]
evex_23455:
  {evex} vpermd zmm17{k3}{z}, zmm18, dword ptr [r13-512]{1to16}
evex_23456:
  {evex} vpermd zmm17{k3}{z}, zmm18, dword ptr [r13+508]{1to16}
evex_23457:
  {evex} vpermd zmm17{k3}{z}, zmm18, dword ptr [r13-516]{1to16}
evex_23458:
  {evex} vpermd zmm17{k3}{z}, zmm18, dword ptr [r13+512]{1to16}
evex_23459:
  {evex} vpermd zmm17{k3}{z}, zmm18, dword ptr [r13+5]{1to16}
evex_23460:
  {evex} vpermd zmm17{k3}{z}, zmm18, dword ptr [r13-5]{1to16}
evex_23461:
  {evex} vpermd zmm17{k3}{z}, zmm18, dword ptr [r13+0]{1to16}
evex_23462:
  {evex} vpermq ymm17{k3}{z}, ymm18, ymmword ptr [r13-4096]
evex_23463:
  {evex} vpermq ymm17{k3}{z}, ymm18, ymmword ptr [r13+4064]
evex_23464:
  {evex} vpermq ymm17{k3}{z}, ymm18, ymmword ptr [r13-4128]
evex_23465:
  {evex} vpermq ymm17{k3}{z}, ymm18, ymmword ptr [r13+4096]
evex_23466:
  {evex} vpermq ymm17{k3}{z}, ymm18, ymmword ptr [r13+33]
evex_23467:
  {evex} vpermq ymm17{k3}{z}, ymm18, ymmword ptr [r13-33]
evex_23468:
  {evex} vpermq ymm17{k3}{z}, ymm18, ymmword ptr [r13+0]
evex_23469:
  {evex} vpermq ymm17{k3}{z}, ymm18, qword ptr [r13-1024]{1to4}
evex_23470:
  {evex} vpermq ymm17{k3}{z}, ymm18, qword ptr [r13+1016]{1to4}
evex_23471:
  {evex} vpermq ymm17{k3}{z}, ymm18, qword ptr [r13-1032]{1to4}
evex_23472:
  {evex} vpermq ymm17{k3}{z}, ymm18, qword ptr [r13+1024]{1to4}
evex_23473:
  {evex} vpermq ymm17{k3}{z}, ymm18, qword ptr [r13+9]{1to4}
evex_23474:
  {evex} vpermq ymm17{k3}{z}, ymm18, qword ptr [r13-9]{1to4}
evex_23475:
  {evex} vpermq ymm17{k3}{z}, ymm18, qword ptr [r13+0]{1to4}
evex_23476:
  {evex} vpermq zmm17{k3}{z}, zmm18, zmmword ptr [r13-8192]
evex_23477:
  {evex} vpermq zmm17{k3}{z}, zmm18, zmmword ptr [r13+8128]
evex_23478:
  {evex} vpermq zmm17{k3}{z}, zmm18, zmmword ptr [r13-8256]
evex_23479:
  {evex} vpermq zmm17{k3}{z}, zmm18, zmmword ptr [r13+8192]
evex_23480:
  {evex} vpermq zmm17{k3}{z}, zmm18, zmmword ptr [r13+65]
evex_23481:
  {evex} vpermq zmm17{k3}{z}, zmm18, zmmword ptr [r13-65]
evex_23482:
  {evex} vpermq zmm17{k3}{z}, zmm18, zmmword ptr [r13+0]
evex_23483:
  {evex} vpermq zmm17{k3}{z}, zmm18, qword ptr [r13-1024]{1to8}
evex_23484:
  {evex} vpermq zmm17{k3}{z}, zmm18, qword ptr [r13+1016]{1to8}
evex_23485:
  {evex} vpermq zmm17{k3}{z}, zmm18, qword ptr [r13-1032]{1to8}
evex_23486:
  {evex} vpermq zmm17{k3}{z}, zmm18, qword ptr [r13+1024]{1to8}
evex_23487:
  {evex} vpermq zmm17{k3}{z}, zmm18, qword ptr [r13+9]{1to8}
evex_23488:
  {evex} vpermq zmm17{k3}{z}, zmm18, qword ptr [r13-9]{1to8}
evex_23489:
  {evex} vpermq zmm17{k3}{z}, zmm18, qword ptr [r13+0]{1to8}
evex_23490:
  {evex} vpermps ymm17{k3}{z}, ymm18, ymmword ptr [r13-4096]
evex_23491:
  {evex} vpermps ymm17{k3}{z}, ymm18, ymmword ptr [r13+4064]
evex_23492:
  {evex} vpermps ymm17{k3}{z}, ymm18, ymmword ptr [r13-4128]
evex_23493:
  {evex} vpermps ymm17{k3}{z}, ymm18, ymmword ptr [r13+4096]
evex_23494:
  {evex} vpermps ymm17{k3}{z}, ymm18, ymmword ptr [r13+33]
evex_23495:
  {evex} vpermps ymm17{k3}{z}, ymm18, ymmword ptr [r13-33]
evex_23496:
  {evex} vpermps ymm17{k3}{z}, ymm18, ymmword ptr [r13+0]
evex_23497:
  {evex} vpermps ymm17{k3}{z}, ymm18, dword ptr [r13-512]{1to8}
evex_23498:
  {evex} vpermps ymm17{k3}{z}, ymm18, dword ptr [r13+508]{1to8}
evex_23499:
  {evex} vpermps ymm17{k3}{z}, ymm18, dword ptr [r13-516]{1to8}
evex_23500:
  {evex} vpermps ymm17{k3}{z}, ymm18, dword ptr [r13+512]{1to8}
evex_23501:
  {evex} vpermps ymm17{k3}{z}, ymm18, dword ptr [r13+5]{1to8}
evex_23502:
  {evex} vpermps ymm17{k3}{z}, ymm18, dword ptr [r13-5]{1to8}
evex_23503:
  {evex} vpermps ymm17{k3}{z}, ymm18, dword ptr [r13+0]{1to8}
evex_23504:
  {evex} vpermps zmm17{k3}{z}, zmm18, zmmword ptr [r13-8192]
evex_23505:
  {evex} vpermps zmm17{k3}{z}, zmm18, zmmword ptr [r13+8128]
evex_23506:
  {evex} vpermps zmm17{k3}{z}, zmm18, zmmword ptr [r13-8256]
evex_23507:
  {evex} vpermps zmm17{k3}{z}, zmm18, zmmword ptr [r13+8192]
evex_23508:
  {evex} vpermps zmm17{k3}{z}, zmm18, zmmword ptr [r13+65]
evex_23509:
  {evex} vpermps zmm17{k3}{z}, zmm18, zmmword ptr [r13-65]
evex_23510:
  {evex} vpermps zmm17{k3}{z}, zmm18, zmmword ptr [r13+0]
evex_23511:
  {evex} vpermps zmm17{k3}{z}, zmm18, dword ptr [r13-512]{1to16}
evex_23512:
  {evex} vpermps zmm17{k3}{z}, zmm18, dword ptr [r13+508]{1to16}
evex_23513:
  {evex} vpermps zmm17{k3}{z}, zmm18, dword ptr [r13-516]{1to16}
evex_23514:
  {evex} vpermps zmm17{k3}{z}, zmm18, dword ptr [r13+512]{1to16}
evex_23515:
  {evex} vpermps zmm17{k3}{z}, zmm18, dword ptr [r13+5]{1to16}
evex_23516:
  {evex} vpermps zmm17{k3}{z}, zmm18, dword ptr [r13-5]{1to16}
evex_23517:
  {evex} vpermps zmm17{k3}{z}, zmm18, dword ptr [r13+0]{1to16}
evex_23518:
  {evex} vpermpd ymm17{k3}{z}, ymm18, ymmword ptr [r13-4096]
evex_23519:
  {evex} vpermpd ymm17{k3}{z}, ymm18, ymmword ptr [r13+4064]
evex_23520:
  {evex} vpermpd ymm17{k3}{z}, ymm18, ymmword ptr [r13-4128]
evex_23521:
  {evex} vpermpd ymm17{k3}{z}, ymm18, ymmword ptr [r13+4096]
evex_23522:
  {evex} vpermpd ymm17{k3}{z}, ymm18, ymmword ptr [r13+33]
evex_23523:
  {evex} vpermpd ymm17{k3}{z}, ymm18, ymmword ptr [r13-33]
evex_23524:
  {evex} vpermpd ymm17{k3}{z}, ymm18, ymmword ptr [r13+0]
evex_23525:
  {evex} vpermpd ymm17{k3}{z}, ymm18, qword ptr [r13-1024]{1to4}
evex_23526:
  {evex} vpermpd ymm17{k3}{z}, ymm18, qword ptr [r13+1016]{1to4}
evex_23527:
  {evex} vpermpd ymm17{k3}{z}, ymm18, qword ptr [r13-1032]{1to4}
evex_23528:
  {evex} vpermpd ymm17{k3}{z}, ymm18, qword ptr [r13+1024]{1to4}
evex_23529:
  {evex} vpermpd ymm17{k3}{z}, ymm18, qword ptr [r13+9]{1to4}
evex_23530:
  {evex} vpermpd ymm17{k3}{z}, ymm18, qword ptr [r13-9]{1to4}
evex_23531:
  {evex} vpermpd ymm17{k3}{z}, ymm18, qword ptr [r13+0]{1to4}
evex_23532:
  {evex} vpermpd zmm17{k3}{z}, zmm18, zmmword ptr [r13-8192]
evex_23533:
  {evex} vpermpd zmm17{k3}{z}, zmm18, zmmword ptr [r13+8128]
evex_23534:
  {evex} vpermpd zmm17{k3}{z}, zmm18, zmmword ptr [r13-8256]
evex_23535:
  {evex} vpermpd zmm17{k3}{z}, zmm18, zmmword ptr [r13+8192]
evex_23536:
  {evex} vpermpd zmm17{k3}{z}, zmm18, zmmword ptr [r13+65]
evex_23537:
  {evex} vpermpd zmm17{k3}{z}, zmm18, zmmword ptr [r13-65]
evex_23538:
  {evex} vpermpd zmm17{k3}{z}, zmm18, zmmword ptr [r13+0]
evex_23539:
  {evex} vpermpd zmm17{k3}{z}, zmm18, qword ptr [r13-1024]{1to8}
evex_23540:
  {evex} vpermpd zmm17{k3}{z}, zmm18, qword ptr [r13+1016]{1to8}
evex_23541:
  {evex} vpermpd zmm17{k3}{z}, zmm18, qword ptr [r13-1032]{1to8}
evex_23542:
  {evex} vpermpd zmm17{k3}{z}, zmm18, qword ptr [r13+1024]{1to8}
evex_23543:
  {evex} vpermpd zmm17{k3}{z}, zmm18, qword ptr [r13+9]{1to8}
evex_23544:
  {evex} vpermpd zmm17{k3}{z}, zmm18, qword ptr [r13-9]{1to8}
evex_23545:
  {evex} vpermpd zmm17{k3}{z}, zmm18, qword ptr [r13+0]{1to8}
evex_23546:
  {evex} vpermilps xmm17{k3}{z}, xmm18, xmmword ptr [r13-2048]
evex_23547:
  {evex} vpermilps xmm17{k3}{z}, xmm18, xmmword ptr [r13+2032]
evex_23548:
  {evex} vpermilps xmm17{k3}{z}, xmm18, xmmword ptr [r13-2064]
evex_23549:
  {evex} vpermilps xmm17{k3}{z}, xmm18, xmmword ptr [r13+2048]
evex_23550:
  {evex} vpermilps xmm17{k3}{z}, xmm18, xmmword ptr [r13+17]
evex_23551:
  {evex} vpermilps xmm17{k3}{z}, xmm18, xmmword ptr [r13-17]
evex_23552:
  {evex} vpermilps xmm17{k3}{z}, xmm18, xmmword ptr [r13+0]
evex_23553:
  {evex} vpermilps xmm17{k3}{z}, xmm18, dword ptr [r13-512]{1to4}
evex_23554:
  {evex} vpermilps xmm17{k3}{z}, xmm18, dword ptr [r13+508]{1to4}
evex_23555:
  {evex} vpermilps xmm17{k3}{z}, xmm18, dword ptr [r13-516]{1to4}
evex_23556:
  {evex} vpermilps xmm17{k3}{z}, xmm18, dword ptr [r13+512]{1to4}
evex_23557:
  {evex} vpermilps xmm17{k3}{z}, xmm18, dword ptr [r13+5]{1to4}
evex_23558:
  {evex} vpermilps xmm17{k3}{z}, xmm18, dword ptr [r13-5]{1to4}
evex_23559:
  {evex} vpermilps xmm17{k3}{z}, xmm18, dword ptr [r13+0]{1to4}
evex_23560:
  {evex} vpermilps ymm17{k3}{z}, ymm18, ymmword ptr [r13-4096]
evex_23561:
  {evex} vpermilps ymm17{k3}{z}, ymm18, ymmword ptr [r13+4064]
evex_23562:
  {evex} vpermilps ymm17{k3}{z}, ymm18, ymmword ptr [r13-4128]
evex_23563:
  {evex} vpermilps ymm17{k3}{z}, ymm18, ymmword ptr [r13+4096]
evex_23564:
  {evex} vpermilps ymm17{k3}{z}, ymm18, ymmword ptr [r13+33]
evex_23565:
  {evex} vpermilps ymm17{k3}{z}, ymm18, ymmword ptr [r13-33]
evex_23566:
  {evex} vpermilps ymm17{k3}{z}, ymm18, ymmword ptr [r13+0]
evex_23567:
  {evex} vpermilps ymm17{k3}{z}, ymm18, dword ptr [r13-512]{1to8}
evex_23568:
  {evex} vpermilps ymm17{k3}{z}, ymm18, dword ptr [r13+508]{1to8}
evex_23569:
  {evex} vpermilps ymm17{k3}{z}, ymm18, dword ptr [r13-516]{1to8}
evex_23570:
  {evex} vpermilps ymm17{k3}{z}, ymm18, dword ptr [r13+512]{1to8}
evex_23571:
  {evex} vpermilps ymm17{k3}{z}, ymm18, dword ptr [r13+5]{1to8}
evex_23572:
  {evex} vpermilps ymm17{k3}{z}, ymm18, dword ptr [r13-5]{1to8}
evex_23573:
  {evex} vpermilps ymm17{k3}{z}, ymm18, dword ptr [r13+0]{1to8}
evex_23574:
  {evex} vpermilps zmm17{k3}{z}, zmm18, zmmword ptr [r13-8192]
evex_23575:
  {evex} vpermilps zmm17{k3}{z}, zmm18, zmmword ptr [r13+8128]
evex_23576:
  {evex} vpermilps zmm17{k3}{z}, zmm18, zmmword ptr [r13-8256]
evex_23577:
  {evex} vpermilps zmm17{k3}{z}, zmm18, zmmword ptr [r13+8192]
evex_23578:
  {evex} vpermilps zmm17{k3}{z}, zmm18, zmmword ptr [r13+65]
evex_23579:
  {evex} vpermilps zmm17{k3}{z}, zmm18, zmmword ptr [r13-65]
evex_23580:
  {evex} vpermilps zmm17{k3}{z}, zmm18, zmmword ptr [r13+0]
evex_23581:
  {evex} vpermilps zmm17{k3}{z}, zmm18, dword ptr [r13-512]{1to16}
evex_23582:
  {evex} vpermilps zmm17{k3}{z}, zmm18, dword ptr [r13+508]{1to16}
evex_23583:
  {evex} vpermilps zmm17{k3}{z}, zmm18, dword ptr [r13-516]{1to16}
evex_23584:
  {evex} vpermilps zmm17{k3}{z}, zmm18, dword ptr [r13+512]{1to16}
evex_23585:
  {evex} vpermilps zmm17{k3}{z}, zmm18, dword ptr [r13+5]{1to16}
evex_23586:
  {evex} vpermilps zmm17{k3}{z}, zmm18, dword ptr [r13-5]{1to16}
evex_23587:
  {evex} vpermilps zmm17{k3}{z}, zmm18, dword ptr [r13+0]{1to16}
evex_23588:
  {evex} vpermilpd xmm17{k3}{z}, xmm18, xmmword ptr [r13-2048]
evex_23589:
  {evex} vpermilpd xmm17{k3}{z}, xmm18, xmmword ptr [r13+2032]
evex_23590:
  {evex} vpermilpd xmm17{k3}{z}, xmm18, xmmword ptr [r13-2064]
evex_23591:
  {evex} vpermilpd xmm17{k3}{z}, xmm18, xmmword ptr [r13+2048]
evex_23592:
  {evex} vpermilpd xmm17{k3}{z}, xmm18, xmmword ptr [r13+17]
evex_23593:
  {evex} vpermilpd xmm17{k3}{z}, xmm18, xmmword ptr [r13-17]
evex_23594:
  {evex} vpermilpd xmm17{k3}{z}, xmm18, xmmword ptr [r13+0]
evex_23595:
  {evex} vpermilpd xmm17{k3}{z}, xmm18, qword ptr [r13-1024]{1to2}
evex_23596:
  {evex} vpermilpd xmm17{k3}{z}, xmm18, qword ptr [r13+1016]{1to2}
evex_23597:
  {evex} vpermilpd xmm17{k3}{z}, xmm18, qword ptr [r13-1032]{1to2}
evex_23598:
  {evex} vpermilpd xmm17{k3}{z}, xmm18, qword ptr [r13+1024]{1to2}
evex_23599:
  {evex} vpermilpd xmm17{k3}{z}, xmm18, qword ptr [r13+9]{1to2}
evex_23600:
  {evex} vpermilpd xmm17{k3}{z}, xmm18, qword ptr [r13-9]{1to2}
evex_23601:
  {evex} vpermilpd xmm17{k3}{z}, xmm18, qword ptr [r13+0]{1to2}
evex_23602:
  {evex} vpermilpd ymm17{k3}{z}, ymm18, ymmword ptr [r13-4096]
evex_23603:
  {evex} vpermilpd ymm17{k3}{z}, ymm18, ymmword ptr [r13+4064]
evex_23604:
  {evex} vpermilpd ymm17{k3}{z}, ymm18, ymmword ptr [r13-4128]
evex_23605:
  {evex} vpermilpd ymm17{k3}{z}, ymm18, ymmword ptr [r13+4096]
evex_23606:
  {evex} vpermilpd ymm17{k3}{z}, ymm18, ymmword ptr [r13+33]
evex_23607:
  {evex} vpermilpd ymm17{k3}{z}, ymm18, ymmword ptr [r13-33]
evex_23608:
  {evex} vpermilpd ymm17{k3}{z}, ymm18, ymmword ptr [r13+0]
evex_23609:
  {evex} vpermilpd ymm17{k3}{z}, ymm18, qword ptr [r13-1024]{1to4}
evex_23610:
  {evex} vpermilpd ymm17{k3}{z}, ymm18, qword ptr [r13+1016]{1to4}
evex_23611:
  {evex} vpermilpd ymm17{k3}{z}, ymm18, qword ptr [r13-1032]{1to4}
evex_23612:
  {evex} vpermilpd ymm17{k3}{z}, ymm18, qword ptr [r13+1024]{1to4}
evex_23613:
  {evex} vpermilpd ymm17{k3}{z}, ymm18, qword ptr [r13+9]{1to4}
evex_23614:
  {evex} vpermilpd ymm17{k3}{z}, ymm18, qword ptr [r13-9]{1to4}
evex_23615:
  {evex} vpermilpd ymm17{k3}{z}, ymm18, qword ptr [r13+0]{1to4}
evex_23616:
  {evex} vpermilpd zmm17{k3}{z}, zmm18, zmmword ptr [r13-8192]
evex_23617:
  {evex} vpermilpd zmm17{k3}{z}, zmm18, zmmword ptr [r13+8128]
evex_23618:
  {evex} vpermilpd zmm17{k3}{z}, zmm18, zmmword ptr [r13-8256]
evex_23619:
  {evex} vpermilpd zmm17{k3}{z}, zmm18, zmmword ptr [r13+8192]
evex_23620:
  {evex} vpermilpd zmm17{k3}{z}, zmm18, zmmword ptr [r13+65]
evex_23621:
  {evex} vpermilpd zmm17{k3}{z}, zmm18, zmmword ptr [r13-65]
evex_23622:
  {evex} vpermilpd zmm17{k3}{z}, zmm18, zmmword ptr [r13+0]
evex_23623:
  {evex} vpermilpd zmm17{k3}{z}, zmm18, qword ptr [r13-1024]{1to8}
evex_23624:
  {evex} vpermilpd zmm17{k3}{z}, zmm18, qword ptr [r13+1016]{1to8}
evex_23625:
  {evex} vpermilpd zmm17{k3}{z}, zmm18, qword ptr [r13-1032]{1to8}
evex_23626:
  {evex} vpermilpd zmm17{k3}{z}, zmm18, qword ptr [r13+1024]{1to8}
evex_23627:
  {evex} vpermilpd zmm17{k3}{z}, zmm18, qword ptr [r13+9]{1to8}
evex_23628:
  {evex} vpermilpd zmm17{k3}{z}, zmm18, qword ptr [r13-9]{1to8}
evex_23629:
  {evex} vpermilpd zmm17{k3}{z}, zmm18, qword ptr [r13+0]{1to8}
evex_23630:
  {evex} vunpcklps xmm17{k3}{z}, xmm18, xmmword ptr [r13-2048]
evex_23631:
  {evex} vunpcklps xmm17{k3}{z}, xmm18, xmmword ptr [r13+2032]
evex_23632:
  {evex} vunpcklps xmm17{k3}{z}, xmm18, xmmword ptr [r13-2064]
evex_23633:
  {evex} vunpcklps xmm17{k3}{z}, xmm18, xmmword ptr [r13+2048]
evex_23634:
  {evex} vunpcklps xmm17{k3}{z}, xmm18, xmmword ptr [r13+17]
evex_23635:
  {evex} vunpcklps xmm17{k3}{z}, xmm18, xmmword ptr [r13-17]
evex_23636:
  {evex} vunpcklps xmm17{k3}{z}, xmm18, xmmword ptr [r13+0]
evex_23637:
  {evex} vunpcklps xmm17{k3}{z}, xmm18, dword ptr [r13-512]{1to4}
evex_23638:
  {evex} vunpcklps xmm17{k3}{z}, xmm18, dword ptr [r13+508]{1to4}
evex_23639:
  {evex} vunpcklps xmm17{k3}{z}, xmm18, dword ptr [r13-516]{1to4}
evex_23640:
  {evex} vunpcklps xmm17{k3}{z}, xmm18, dword ptr [r13+512]{1to4}
evex_23641:
  {evex} vunpcklps xmm17{k3}{z}, xmm18, dword ptr [r13+5]{1to4}
evex_23642:
  {evex} vunpcklps xmm17{k3}{z}, xmm18, dword ptr [r13-5]{1to4}
evex_23643:
  {evex} vunpcklps xmm17{k3}{z}, xmm18, dword ptr [r13+0]{1to4}
evex_23644:
  {evex} vunpcklps ymm17{k3}{z}, ymm18, ymmword ptr [r13-4096]
evex_23645:
  {evex} vunpcklps ymm17{k3}{z}, ymm18, ymmword ptr [r13+4064]
evex_23646:
  {evex} vunpcklps ymm17{k3}{z}, ymm18, ymmword ptr [r13-4128]
evex_23647:
  {evex} vunpcklps ymm17{k3}{z}, ymm18, ymmword ptr [r13+4096]
evex_23648:
  {evex} vunpcklps ymm17{k3}{z}, ymm18, ymmword ptr [r13+33]
evex_23649:
  {evex} vunpcklps ymm17{k3}{z}, ymm18, ymmword ptr [r13-33]
evex_23650:
  {evex} vunpcklps ymm17{k3}{z}, ymm18, ymmword ptr [r13+0]
evex_23651:
  {evex} vunpcklps ymm17{k3}{z}, ymm18, dword ptr [r13-512]{1to8}
evex_23652:
  {evex} vunpcklps ymm17{k3}{z}, ymm18, dword ptr [r13+508]{1to8}
evex_23653:
  {evex} vunpcklps ymm17{k3}{z}, ymm18, dword ptr [r13-516]{1to8}
evex_23654:
  {evex} vunpcklps ymm17{k3}{z}, ymm18, dword ptr [r13+512]{1to8}
evex_23655:
  {evex} vunpcklps ymm17{k3}{z}, ymm18, dword ptr [r13+5]{1to8}
evex_23656:
  {evex} vunpcklps ymm17{k3}{z}, ymm18, dword ptr [r13-5]{1to8}
evex_23657:
  {evex} vunpcklps ymm17{k3}{z}, ymm18, dword ptr [r13+0]{1to8}
evex_23658:
  {evex} vunpcklps zmm17{k3}{z}, zmm18, zmmword ptr [r13-8192]
evex_23659:
  {evex} vunpcklps zmm17{k3}{z}, zmm18, zmmword ptr [r13+8128]
evex_23660:
  {evex} vunpcklps zmm17{k3}{z}, zmm18, zmmword ptr [r13-8256]
evex_23661:
  {evex} vunpcklps zmm17{k3}{z}, zmm18, zmmword ptr [r13+8192]
evex_23662:
  {evex} vunpcklps zmm17{k3}{z}, zmm18, zmmword ptr [r13+65]
evex_23663:
  {evex} vunpcklps zmm17{k3}{z}, zmm18, zmmword ptr [r13-65]
evex_23664:
  {evex} vunpcklps zmm17{k3}{z}, zmm18, zmmword ptr [r13+0]
evex_23665:
  {evex} vunpcklps zmm17{k3}{z}, zmm18, dword ptr [r13-512]{1to16}
evex_23666:
  {evex} vunpcklps zmm17{k3}{z}, zmm18, dword ptr [r13+508]{1to16}
evex_23667:
  {evex} vunpcklps zmm17{k3}{z}, zmm18, dword ptr [r13-516]{1to16}
evex_23668:
  {evex} vunpcklps zmm17{k3}{z}, zmm18, dword ptr [r13+512]{1to16}
evex_23669:
  {evex} vunpcklps zmm17{k3}{z}, zmm18, dword ptr [r13+5]{1to16}
evex_23670:
  {evex} vunpcklps zmm17{k3}{z}, zmm18, dword ptr [r13-5]{1to16}
evex_23671:
  {evex} vunpcklps zmm17{k3}{z}, zmm18, dword ptr [r13+0]{1to16}
evex_23672:
  {evex} vunpcklpd xmm17{k3}{z}, xmm18, xmmword ptr [r13-2048]
evex_23673:
  {evex} vunpcklpd xmm17{k3}{z}, xmm18, xmmword ptr [r13+2032]
evex_23674:
  {evex} vunpcklpd xmm17{k3}{z}, xmm18, xmmword ptr [r13-2064]
evex_23675:
  {evex} vunpcklpd xmm17{k3}{z}, xmm18, xmmword ptr [r13+2048]
evex_23676:
  {evex} vunpcklpd xmm17{k3}{z}, xmm18, xmmword ptr [r13+17]
evex_23677:
  {evex} vunpcklpd xmm17{k3}{z}, xmm18, xmmword ptr [r13-17]
evex_23678:
  {evex} vunpcklpd xmm17{k3}{z}, xmm18, xmmword ptr [r13+0]
evex_23679:
  {evex} vunpcklpd xmm17{k3}{z}, xmm18, qword ptr [r13-1024]{1to2}
evex_23680:
  {evex} vunpcklpd xmm17{k3}{z}, xmm18, qword ptr [r13+1016]{1to2}
evex_23681:
  {evex} vunpcklpd xmm17{k3}{z}, xmm18, qword ptr [r13-1032]{1to2}
evex_23682:
  {evex} vunpcklpd xmm17{k3}{z}, xmm18, qword ptr [r13+1024]{1to2}
evex_23683:
  {evex} vunpcklpd xmm17{k3}{z}, xmm18, qword ptr [r13+9]{1to2}
evex_23684:
  {evex} vunpcklpd xmm17{k3}{z}, xmm18, qword ptr [r13-9]{1to2}
evex_23685:
  {evex} vunpcklpd xmm17{k3}{z}, xmm18, qword ptr [r13+0]{1to2}
evex_23686:
  {evex} vunpcklpd ymm17{k3}{z}, ymm18, ymmword ptr [r13-4096]
evex_23687:
  {evex} vunpcklpd ymm17{k3}{z}, ymm18, ymmword ptr [r13+4064]
evex_23688:
  {evex} vunpcklpd ymm17{k3}{z}, ymm18, ymmword ptr [r13-4128]
evex_23689:
  {evex} vunpcklpd ymm17{k3}{z}, ymm18, ymmword ptr [r13+4096]
evex_23690:
  {evex} vunpcklpd ymm17{k3}{z}, ymm18, ymmword ptr [r13+33]
evex_23691:
  {evex} vunpcklpd ymm17{k3}{z}, ymm18, ymmword ptr [r13-33]
evex_23692:
  {evex} vunpcklpd ymm17{k3}{z}, ymm18, ymmword ptr [r13+0]
evex_23693:
  {evex} vunpcklpd ymm17{k3}{z}, ymm18, qword ptr [r13-1024]{1to4}
evex_23694:
  {evex} vunpcklpd ymm17{k3}{z}, ymm18, qword ptr [r13+1016]{1to4}
evex_23695:
  {evex} vunpcklpd ymm17{k3}{z}, ymm18, qword ptr [r13-1032]{1to4}
evex_23696:
  {evex} vunpcklpd ymm17{k3}{z}, ymm18, qword ptr [r13+1024]{1to4}
evex_23697:
  {evex} vunpcklpd ymm17{k3}{z}, ymm18, qword ptr [r13+9]{1to4}
evex_23698:
  {evex} vunpcklpd ymm17{k3}{z}, ymm18, qword ptr [r13-9]{1to4}
evex_23699:
  {evex} vunpcklpd ymm17{k3}{z}, ymm18, qword ptr [r13+0]{1to4}
evex_23700:
  {evex} vunpcklpd zmm17{k3}{z}, zmm18, zmmword ptr [r13-8192]
evex_23701:
  {evex} vunpcklpd zmm17{k3}{z}, zmm18, zmmword ptr [r13+8128]
evex_23702:
  {evex} vunpcklpd zmm17{k3}{z}, zmm18, zmmword ptr [r13-8256]
evex_23703:
  {evex} vunpcklpd zmm17{k3}{z}, zmm18, zmmword ptr [r13+8192]
evex_23704:
  {evex} vunpcklpd zmm17{k3}{z}, zmm18, zmmword ptr [r13+65]
evex_23705:
  {evex} vunpcklpd zmm17{k3}{z}, zmm18, zmmword ptr [r13-65]
evex_23706:
  {evex} vunpcklpd zmm17{k3}{z}, zmm18, zmmword ptr [r13+0]
evex_23707:
  {evex} vunpcklpd zmm17{k3}{z}, zmm18, qword ptr [r13-1024]{1to8}
evex_23708:
  {evex} vunpcklpd zmm17{k3}{z}, zmm18, qword ptr [r13+1016]{1to8}
evex_23709:
  {evex} vunpcklpd zmm17{k3}{z}, zmm18, qword ptr [r13-1032]{1to8}
evex_23710:
  {evex} vunpcklpd zmm17{k3}{z}, zmm18, qword ptr [r13+1024]{1to8}
evex_23711:
  {evex} vunpcklpd zmm17{k3}{z}, zmm18, qword ptr [r13+9]{1to8}
evex_23712:
  {evex} vunpcklpd zmm17{k3}{z}, zmm18, qword ptr [r13-9]{1to8}
evex_23713:
  {evex} vunpcklpd zmm17{k3}{z}, zmm18, qword ptr [r13+0]{1to8}
evex_23714:
  {evex} vunpckhps xmm17{k3}{z}, xmm18, xmmword ptr [r13-2048]
evex_23715:
  {evex} vunpckhps xmm17{k3}{z}, xmm18, xmmword ptr [r13+2032]
evex_23716:
  {evex} vunpckhps xmm17{k3}{z}, xmm18, xmmword ptr [r13-2064]
evex_23717:
  {evex} vunpckhps xmm17{k3}{z}, xmm18, xmmword ptr [r13+2048]
evex_23718:
  {evex} vunpckhps xmm17{k3}{z}, xmm18, xmmword ptr [r13+17]
evex_23719:
  {evex} vunpckhps xmm17{k3}{z}, xmm18, xmmword ptr [r13-17]
evex_23720:
  {evex} vunpckhps xmm17{k3}{z}, xmm18, xmmword ptr [r13+0]
evex_23721:
  {evex} vunpckhps xmm17{k3}{z}, xmm18, dword ptr [r13-512]{1to4}
evex_23722:
  {evex} vunpckhps xmm17{k3}{z}, xmm18, dword ptr [r13+508]{1to4}
evex_23723:
  {evex} vunpckhps xmm17{k3}{z}, xmm18, dword ptr [r13-516]{1to4}
evex_23724:
  {evex} vunpckhps xmm17{k3}{z}, xmm18, dword ptr [r13+512]{1to4}
evex_23725:
  {evex} vunpckhps xmm17{k3}{z}, xmm18, dword ptr [r13+5]{1to4}
evex_23726:
  {evex} vunpckhps xmm17{k3}{z}, xmm18, dword ptr [r13-5]{1to4}
evex_23727:
  {evex} vunpckhps xmm17{k3}{z}, xmm18, dword ptr [r13+0]{1to4}
evex_23728:
  {evex} vunpckhps ymm17{k3}{z}, ymm18, ymmword ptr [r13-4096]
evex_23729:
  {evex} vunpckhps ymm17{k3}{z}, ymm18, ymmword ptr [r13+4064]
evex_23730:
  {evex} vunpckhps ymm17{k3}{z}, ymm18, ymmword ptr [r13-4128]
evex_23731:
  {evex} vunpckhps ymm17{k3}{z}, ymm18, ymmword ptr [r13+4096]
evex_23732:
  {evex} vunpckhps ymm17{k3}{z}, ymm18, ymmword ptr [r13+33]
evex_23733:
  {evex} vunpckhps ymm17{k3}{z}, ymm18, ymmword ptr [r13-33]
evex_23734:
  {evex} vunpckhps ymm17{k3}{z}, ymm18, ymmword ptr [r13+0]
evex_23735:
  {evex} vunpckhps ymm17{k3}{z}, ymm18, dword ptr [r13-512]{1to8}
evex_23736:
  {evex} vunpckhps ymm17{k3}{z}, ymm18, dword ptr [r13+508]{1to8}
evex_23737:
  {evex} vunpckhps ymm17{k3}{z}, ymm18, dword ptr [r13-516]{1to8}
evex_23738:
  {evex} vunpckhps ymm17{k3}{z}, ymm18, dword ptr [r13+512]{1to8}
evex_23739:
  {evex} vunpckhps ymm17{k3}{z}, ymm18, dword ptr [r13+5]{1to8}
evex_23740:
  {evex} vunpckhps ymm17{k3}{z}, ymm18, dword ptr [r13-5]{1to8}
evex_23741:
  {evex} vunpckhps ymm17{k3}{z}, ymm18, dword ptr [r13+0]{1to8}
evex_23742:
  {evex} vunpckhps zmm17{k3}{z}, zmm18, zmmword ptr [r13-8192]
evex_23743:
  {evex} vunpckhps zmm17{k3}{z}, zmm18, zmmword ptr [r13+8128]
evex_23744:
  {evex} vunpckhps zmm17{k3}{z}, zmm18, zmmword ptr [r13-8256]
evex_23745:
  {evex} vunpckhps zmm17{k3}{z}, zmm18, zmmword ptr [r13+8192]
evex_23746:
  {evex} vunpckhps zmm17{k3}{z}, zmm18, zmmword ptr [r13+65]
evex_23747:
  {evex} vunpckhps zmm17{k3}{z}, zmm18, zmmword ptr [r13-65]
evex_23748:
  {evex} vunpckhps zmm17{k3}{z}, zmm18, zmmword ptr [r13+0]
evex_23749:
  {evex} vunpckhps zmm17{k3}{z}, zmm18, dword ptr [r13-512]{1to16}
evex_23750:
  {evex} vunpckhps zmm17{k3}{z}, zmm18, dword ptr [r13+508]{1to16}
evex_23751:
  {evex} vunpckhps zmm17{k3}{z}, zmm18, dword ptr [r13-516]{1to16}
evex_23752:
  {evex} vunpckhps zmm17{k3}{z}, zmm18, dword ptr [r13+512]{1to16}
evex_23753:
  {evex} vunpckhps zmm17{k3}{z}, zmm18, dword ptr [r13+5]{1to16}
evex_23754:
  {evex} vunpckhps zmm17{k3}{z}, zmm18, dword ptr [r13-5]{1to16}
evex_23755:
  {evex} vunpckhps zmm17{k3}{z}, zmm18, dword ptr [r13+0]{1to16}
evex_23756:
  {evex} vunpckhpd xmm17{k3}{z}, xmm18, xmmword ptr [r13-2048]
evex_23757:
  {evex} vunpckhpd xmm17{k3}{z}, xmm18, xmmword ptr [r13+2032]
evex_23758:
  {evex} vunpckhpd xmm17{k3}{z}, xmm18, xmmword ptr [r13-2064]
evex_23759:
  {evex} vunpckhpd xmm17{k3}{z}, xmm18, xmmword ptr [r13+2048]
evex_23760:
  {evex} vunpckhpd xmm17{k3}{z}, xmm18, xmmword ptr [r13+17]
evex_23761:
  {evex} vunpckhpd xmm17{k3}{z}, xmm18, xmmword ptr [r13-17]
evex_23762:
  {evex} vunpckhpd xmm17{k3}{z}, xmm18, xmmword ptr [r13+0]
evex_23763:
  {evex} vunpckhpd xmm17{k3}{z}, xmm18, qword ptr [r13-1024]{1to2}
evex_23764:
  {evex} vunpckhpd xmm17{k3}{z}, xmm18, qword ptr [r13+1016]{1to2}
evex_23765:
  {evex} vunpckhpd xmm17{k3}{z}, xmm18, qword ptr [r13-1032]{1to2}
evex_23766:
  {evex} vunpckhpd xmm17{k3}{z}, xmm18, qword ptr [r13+1024]{1to2}
evex_23767:
  {evex} vunpckhpd xmm17{k3}{z}, xmm18, qword ptr [r13+9]{1to2}
evex_23768:
  {evex} vunpckhpd xmm17{k3}{z}, xmm18, qword ptr [r13-9]{1to2}
evex_23769:
  {evex} vunpckhpd xmm17{k3}{z}, xmm18, qword ptr [r13+0]{1to2}
evex_23770:
  {evex} vunpckhpd ymm17{k3}{z}, ymm18, ymmword ptr [r13-4096]
evex_23771:
  {evex} vunpckhpd ymm17{k3}{z}, ymm18, ymmword ptr [r13+4064]
evex_23772:
  {evex} vunpckhpd ymm17{k3}{z}, ymm18, ymmword ptr [r13-4128]
evex_23773:
  {evex} vunpckhpd ymm17{k3}{z}, ymm18, ymmword ptr [r13+4096]
evex_23774:
  {evex} vunpckhpd ymm17{k3}{z}, ymm18, ymmword ptr [r13+33]
evex_23775:
  {evex} vunpckhpd ymm17{k3}{z}, ymm18, ymmword ptr [r13-33]
evex_23776:
  {evex} vunpckhpd ymm17{k3}{z}, ymm18, ymmword ptr [r13+0]
evex_23777:
  {evex} vunpckhpd ymm17{k3}{z}, ymm18, qword ptr [r13-1024]{1to4}
evex_23778:
  {evex} vunpckhpd ymm17{k3}{z}, ymm18, qword ptr [r13+1016]{1to4}
evex_23779:
  {evex} vunpckhpd ymm17{k3}{z}, ymm18, qword ptr [r13-1032]{1to4}
evex_23780:
  {evex} vunpckhpd ymm17{k3}{z}, ymm18, qword ptr [r13+1024]{1to4}
evex_23781:
  {evex} vunpckhpd ymm17{k3}{z}, ymm18, qword ptr [r13+9]{1to4}
evex_23782:
  {evex} vunpckhpd ymm17{k3}{z}, ymm18, qword ptr [r13-9]{1to4}
evex_23783:
  {evex} vunpckhpd ymm17{k3}{z}, ymm18, qword ptr [r13+0]{1to4}
evex_23784:
  {evex} vunpckhpd zmm17{k3}{z}, zmm18, zmmword ptr [r13-8192]
evex_23785:
  {evex} vunpckhpd zmm17{k3}{z}, zmm18, zmmword ptr [r13+8128]
evex_23786:
  {evex} vunpckhpd zmm17{k3}{z}, zmm18, zmmword ptr [r13-8256]
evex_23787:
  {evex} vunpckhpd zmm17{k3}{z}, zmm18, zmmword ptr [r13+8192]
evex_23788:
  {evex} vunpckhpd zmm17{k3}{z}, zmm18, zmmword ptr [r13+65]
evex_23789:
  {evex} vunpckhpd zmm17{k3}{z}, zmm18, zmmword ptr [r13-65]
evex_23790:
  {evex} vunpckhpd zmm17{k3}{z}, zmm18, zmmword ptr [r13+0]
evex_23791:
  {evex} vunpckhpd zmm17{k3}{z}, zmm18, qword ptr [r13-1024]{1to8}
evex_23792:
  {evex} vunpckhpd zmm17{k3}{z}, zmm18, qword ptr [r13+1016]{1to8}
evex_23793:
  {evex} vunpckhpd zmm17{k3}{z}, zmm18, qword ptr [r13-1032]{1to8}
evex_23794:
  {evex} vunpckhpd zmm17{k3}{z}, zmm18, qword ptr [r13+1024]{1to8}
evex_23795:
  {evex} vunpckhpd zmm17{k3}{z}, zmm18, qword ptr [r13+9]{1to8}
evex_23796:
  {evex} vunpckhpd zmm17{k3}{z}, zmm18, qword ptr [r13-9]{1to8}
evex_23797:
  {evex} vunpckhpd zmm17{k3}{z}, zmm18, qword ptr [r13+0]{1to8}
evex_23798:
  {evex} vpunpckldq xmm17{k3}{z}, xmm18, xmmword ptr [r13-2048]
evex_23799:
  {evex} vpunpckldq xmm17{k3}{z}, xmm18, xmmword ptr [r13+2032]
evex_23800:
  {evex} vpunpckldq xmm17{k3}{z}, xmm18, xmmword ptr [r13-2064]
evex_23801:
  {evex} vpunpckldq xmm17{k3}{z}, xmm18, xmmword ptr [r13+2048]
evex_23802:
  {evex} vpunpckldq xmm17{k3}{z}, xmm18, xmmword ptr [r13+17]
evex_23803:
  {evex} vpunpckldq xmm17{k3}{z}, xmm18, xmmword ptr [r13-17]
evex_23804:
  {evex} vpunpckldq xmm17{k3}{z}, xmm18, xmmword ptr [r13+0]
evex_23805:
  {evex} vpunpckldq xmm17{k3}{z}, xmm18, dword ptr [r13-512]{1to4}
evex_23806:
  {evex} vpunpckldq xmm17{k3}{z}, xmm18, dword ptr [r13+508]{1to4}
evex_23807:
  {evex} vpunpckldq xmm17{k3}{z}, xmm18, dword ptr [r13-516]{1to4}
evex_23808:
  {evex} vpunpckldq xmm17{k3}{z}, xmm18, dword ptr [r13+512]{1to4}
evex_23809:
  {evex} vpunpckldq xmm17{k3}{z}, xmm18, dword ptr [r13+5]{1to4}
evex_23810:
  {evex} vpunpckldq xmm17{k3}{z}, xmm18, dword ptr [r13-5]{1to4}
evex_23811:
  {evex} vpunpckldq xmm17{k3}{z}, xmm18, dword ptr [r13+0]{1to4}
evex_23812:
  {evex} vpunpckldq ymm17{k3}{z}, ymm18, ymmword ptr [r13-4096]
evex_23813:
  {evex} vpunpckldq ymm17{k3}{z}, ymm18, ymmword ptr [r13+4064]
evex_23814:
  {evex} vpunpckldq ymm17{k3}{z}, ymm18, ymmword ptr [r13-4128]
evex_23815:
  {evex} vpunpckldq ymm17{k3}{z}, ymm18, ymmword ptr [r13+4096]
evex_23816:
  {evex} vpunpckldq ymm17{k3}{z}, ymm18, ymmword ptr [r13+33]
evex_23817:
  {evex} vpunpckldq ymm17{k3}{z}, ymm18, ymmword ptr [r13-33]
evex_23818:
  {evex} vpunpckldq ymm17{k3}{z}, ymm18, ymmword ptr [r13+0]
evex_23819:
  {evex} vpunpckldq ymm17{k3}{z}, ymm18, dword ptr [r13-512]{1to8}
evex_23820:
  {evex} vpunpckldq ymm17{k3}{z}, ymm18, dword ptr [r13+508]{1to8}
evex_23821:
  {evex} vpunpckldq ymm17{k3}{z}, ymm18, dword ptr [r13-516]{1to8}
evex_23822:
  {evex} vpunpckldq ymm17{k3}{z}, ymm18, dword ptr [r13+512]{1to8}
evex_23823:
  {evex} vpunpckldq ymm17{k3}{z}, ymm18, dword ptr [r13+5]{1to8}
evex_23824:
  {evex} vpunpckldq ymm17{k3}{z}, ymm18, dword ptr [r13-5]{1to8}
evex_23825:
  {evex} vpunpckldq ymm17{k3}{z}, ymm18, dword ptr [r13+0]{1to8}
evex_23826:
  {evex} vpunpckldq zmm17{k3}{z}, zmm18, zmmword ptr [r13-8192]
evex_23827:
  {evex} vpunpckldq zmm17{k3}{z}, zmm18, zmmword ptr [r13+8128]
evex_23828:
  {evex} vpunpckldq zmm17{k3}{z}, zmm18, zmmword ptr [r13-8256]
evex_23829:
  {evex} vpunpckldq zmm17{k3}{z}, zmm18, zmmword ptr [r13+8192]
evex_23830:
  {evex} vpunpckldq zmm17{k3}{z}, zmm18, zmmword ptr [r13+65]
evex_23831:
  {evex} vpunpckldq zmm17{k3}{z}, zmm18, zmmword ptr [r13-65]
evex_23832:
  {evex} vpunpckldq zmm17{k3}{z}, zmm18, zmmword ptr [r13+0]
evex_23833:
  {evex} vpunpckldq zmm17{k3}{z}, zmm18, dword ptr [r13-512]{1to16}
evex_23834:
  {evex} vpunpckldq zmm17{k3}{z}, zmm18, dword ptr [r13+508]{1to16}
evex_23835:
  {evex} vpunpckldq zmm17{k3}{z}, zmm18, dword ptr [r13-516]{1to16}
evex_23836:
  {evex} vpunpckldq zmm17{k3}{z}, zmm18, dword ptr [r13+512]{1to16}
evex_23837:
  {evex} vpunpckldq zmm17{k3}{z}, zmm18, dword ptr [r13+5]{1to16}
evex_23838:
  {evex} vpunpckldq zmm17{k3}{z}, zmm18, dword ptr [r13-5]{1to16}
evex_23839:
  {evex} vpunpckldq zmm17{k3}{z}, zmm18, dword ptr [r13+0]{1to16}
evex_23840:
  {evex} vpunpcklqdq xmm17{k3}{z}, xmm18, xmmword ptr [r13-2048]
evex_23841:
  {evex} vpunpcklqdq xmm17{k3}{z}, xmm18, xmmword ptr [r13+2032]
evex_23842:
  {evex} vpunpcklqdq xmm17{k3}{z}, xmm18, xmmword ptr [r13-2064]
evex_23843:
  {evex} vpunpcklqdq xmm17{k3}{z}, xmm18, xmmword ptr [r13+2048]
evex_23844:
  {evex} vpunpcklqdq xmm17{k3}{z}, xmm18, xmmword ptr [r13+17]
evex_23845:
  {evex} vpunpcklqdq xmm17{k3}{z}, xmm18, xmmword ptr [r13-17]
evex_23846:
  {evex} vpunpcklqdq xmm17{k3}{z}, xmm18, xmmword ptr [r13+0]
evex_23847:
  {evex} vpunpcklqdq xmm17{k3}{z}, xmm18, qword ptr [r13-1024]{1to2}
evex_23848:
  {evex} vpunpcklqdq xmm17{k3}{z}, xmm18, qword ptr [r13+1016]{1to2}
evex_23849:
  {evex} vpunpcklqdq xmm17{k3}{z}, xmm18, qword ptr [r13-1032]{1to2}
evex_23850:
  {evex} vpunpcklqdq xmm17{k3}{z}, xmm18, qword ptr [r13+1024]{1to2}
evex_23851:
  {evex} vpunpcklqdq xmm17{k3}{z}, xmm18, qword ptr [r13+9]{1to2}
evex_23852:
  {evex} vpunpcklqdq xmm17{k3}{z}, xmm18, qword ptr [r13-9]{1to2}
evex_23853:
  {evex} vpunpcklqdq xmm17{k3}{z}, xmm18, qword ptr [r13+0]{1to2}
evex_23854:
  {evex} vpunpcklqdq ymm17{k3}{z}, ymm18, ymmword ptr [r13-4096]
evex_23855:
  {evex} vpunpcklqdq ymm17{k3}{z}, ymm18, ymmword ptr [r13+4064]
evex_23856:
  {evex} vpunpcklqdq ymm17{k3}{z}, ymm18, ymmword ptr [r13-4128]
evex_23857:
  {evex} vpunpcklqdq ymm17{k3}{z}, ymm18, ymmword ptr [r13+4096]
evex_23858:
  {evex} vpunpcklqdq ymm17{k3}{z}, ymm18, ymmword ptr [r13+33]
evex_23859:
  {evex} vpunpcklqdq ymm17{k3}{z}, ymm18, ymmword ptr [r13-33]
evex_23860:
  {evex} vpunpcklqdq ymm17{k3}{z}, ymm18, ymmword ptr [r13+0]
evex_23861:
  {evex} vpunpcklqdq ymm17{k3}{z}, ymm18, qword ptr [r13-1024]{1to4}
evex_23862:
  {evex} vpunpcklqdq ymm17{k3}{z}, ymm18, qword ptr [r13+1016]{1to4}
evex_23863:
  {evex} vpunpcklqdq ymm17{k3}{z}, ymm18, qword ptr [r13-1032]{1to4}
evex_23864:
  {evex} vpunpcklqdq ymm17{k3}{z}, ymm18, qword ptr [r13+1024]{1to4}
evex_23865:
  {evex} vpunpcklqdq ymm17{k3}{z}, ymm18, qword ptr [r13+9]{1to4}
evex_23866:
  {evex} vpunpcklqdq ymm17{k3}{z}, ymm18, qword ptr [r13-9]{1to4}
evex_23867:
  {evex} vpunpcklqdq ymm17{k3}{z}, ymm18, qword ptr [r13+0]{1to4}
evex_23868:
  {evex} vpunpcklqdq zmm17{k3}{z}, zmm18, zmmword ptr [r13-8192]
evex_23869:
  {evex} vpunpcklqdq zmm17{k3}{z}, zmm18, zmmword ptr [r13+8128]
evex_23870:
  {evex} vpunpcklqdq zmm17{k3}{z}, zmm18, zmmword ptr [r13-8256]
evex_23871:
  {evex} vpunpcklqdq zmm17{k3}{z}, zmm18, zmmword ptr [r13+8192]
evex_23872:
  {evex} vpunpcklqdq zmm17{k3}{z}, zmm18, zmmword ptr [r13+65]
evex_23873:
  {evex} vpunpcklqdq zmm17{k3}{z}, zmm18, zmmword ptr [r13-65]
evex_23874:
  {evex} vpunpcklqdq zmm17{k3}{z}, zmm18, zmmword ptr [r13+0]
evex_23875:
  {evex} vpunpcklqdq zmm17{k3}{z}, zmm18, qword ptr [r13-1024]{1to8}
evex_23876:
  {evex} vpunpcklqdq zmm17{k3}{z}, zmm18, qword ptr [r13+1016]{1to8}
evex_23877:
  {evex} vpunpcklqdq zmm17{k3}{z}, zmm18, qword ptr [r13-1032]{1to8}
evex_23878:
  {evex} vpunpcklqdq zmm17{k3}{z}, zmm18, qword ptr [r13+1024]{1to8}
evex_23879:
  {evex} vpunpcklqdq zmm17{k3}{z}, zmm18, qword ptr [r13+9]{1to8}
evex_23880:
  {evex} vpunpcklqdq zmm17{k3}{z}, zmm18, qword ptr [r13-9]{1to8}
evex_23881:
  {evex} vpunpcklqdq zmm17{k3}{z}, zmm18, qword ptr [r13+0]{1to8}
evex_23882:
  {evex} vpunpckhdq xmm17{k3}{z}, xmm18, xmmword ptr [r13-2048]
evex_23883:
  {evex} vpunpckhdq xmm17{k3}{z}, xmm18, xmmword ptr [r13+2032]
evex_23884:
  {evex} vpunpckhdq xmm17{k3}{z}, xmm18, xmmword ptr [r13-2064]
evex_23885:
  {evex} vpunpckhdq xmm17{k3}{z}, xmm18, xmmword ptr [r13+2048]
evex_23886:
  {evex} vpunpckhdq xmm17{k3}{z}, xmm18, xmmword ptr [r13+17]
evex_23887:
  {evex} vpunpckhdq xmm17{k3}{z}, xmm18, xmmword ptr [r13-17]
evex_23888:
  {evex} vpunpckhdq xmm17{k3}{z}, xmm18, xmmword ptr [r13+0]
evex_23889:
  {evex} vpunpckhdq xmm17{k3}{z}, xmm18, dword ptr [r13-512]{1to4}
evex_23890:
  {evex} vpunpckhdq xmm17{k3}{z}, xmm18, dword ptr [r13+508]{1to4}
evex_23891:
  {evex} vpunpckhdq xmm17{k3}{z}, xmm18, dword ptr [r13-516]{1to4}
evex_23892:
  {evex} vpunpckhdq xmm17{k3}{z}, xmm18, dword ptr [r13+512]{1to4}
evex_23893:
  {evex} vpunpckhdq xmm17{k3}{z}, xmm18, dword ptr [r13+5]{1to4}
evex_23894:
  {evex} vpunpckhdq xmm17{k3}{z}, xmm18, dword ptr [r13-5]{1to4}
evex_23895:
  {evex} vpunpckhdq xmm17{k3}{z}, xmm18, dword ptr [r13+0]{1to4}
evex_23896:
  {evex} vpunpckhdq ymm17{k3}{z}, ymm18, ymmword ptr [r13-4096]
evex_23897:
  {evex} vpunpckhdq ymm17{k3}{z}, ymm18, ymmword ptr [r13+4064]
evex_23898:
  {evex} vpunpckhdq ymm17{k3}{z}, ymm18, ymmword ptr [r13-4128]
evex_23899:
  {evex} vpunpckhdq ymm17{k3}{z}, ymm18, ymmword ptr [r13+4096]
evex_23900:
  {evex} vpunpckhdq ymm17{k3}{z}, ymm18, ymmword ptr [r13+33]
evex_23901:
  {evex} vpunpckhdq ymm17{k3}{z}, ymm18, ymmword ptr [r13-33]
evex_23902:
  {evex} vpunpckhdq ymm17{k3}{z}, ymm18, ymmword ptr [r13+0]
evex_23903:
  {evex} vpunpckhdq ymm17{k3}{z}, ymm18, dword ptr [r13-512]{1to8}
evex_23904:
  {evex} vpunpckhdq ymm17{k3}{z}, ymm18, dword ptr [r13+508]{1to8}
evex_23905:
  {evex} vpunpckhdq ymm17{k3}{z}, ymm18, dword ptr [r13-516]{1to8}
evex_23906:
  {evex} vpunpckhdq ymm17{k3}{z}, ymm18, dword ptr [r13+512]{1to8}
evex_23907:
  {evex} vpunpckhdq ymm17{k3}{z}, ymm18, dword ptr [r13+5]{1to8}
evex_23908:
  {evex} vpunpckhdq ymm17{k3}{z}, ymm18, dword ptr [r13-5]{1to8}
evex_23909:
  {evex} vpunpckhdq ymm17{k3}{z}, ymm18, dword ptr [r13+0]{1to8}
evex_23910:
  {evex} vpunpckhdq zmm17{k3}{z}, zmm18, zmmword ptr [r13-8192]
evex_23911:
  {evex} vpunpckhdq zmm17{k3}{z}, zmm18, zmmword ptr [r13+8128]
evex_23912:
  {evex} vpunpckhdq zmm17{k3}{z}, zmm18, zmmword ptr [r13-8256]
evex_23913:
  {evex} vpunpckhdq zmm17{k3}{z}, zmm18, zmmword ptr [r13+8192]
evex_23914:
  {evex} vpunpckhdq zmm17{k3}{z}, zmm18, zmmword ptr [r13+65]
evex_23915:
  {evex} vpunpckhdq zmm17{k3}{z}, zmm18, zmmword ptr [r13-65]
evex_23916:
  {evex} vpunpckhdq zmm17{k3}{z}, zmm18, zmmword ptr [r13+0]
evex_23917:
  {evex} vpunpckhdq zmm17{k3}{z}, zmm18, dword ptr [r13-512]{1to16}
evex_23918:
  {evex} vpunpckhdq zmm17{k3}{z}, zmm18, dword ptr [r13+508]{1to16}
evex_23919:
  {evex} vpunpckhdq zmm17{k3}{z}, zmm18, dword ptr [r13-516]{1to16}
evex_23920:
  {evex} vpunpckhdq zmm17{k3}{z}, zmm18, dword ptr [r13+512]{1to16}
evex_23921:
  {evex} vpunpckhdq zmm17{k3}{z}, zmm18, dword ptr [r13+5]{1to16}
evex_23922:
  {evex} vpunpckhdq zmm17{k3}{z}, zmm18, dword ptr [r13-5]{1to16}
evex_23923:
  {evex} vpunpckhdq zmm17{k3}{z}, zmm18, dword ptr [r13+0]{1to16}
evex_23924:
  {evex} vpunpckhqdq xmm17{k3}{z}, xmm18, xmmword ptr [r13-2048]
evex_23925:
  {evex} vpunpckhqdq xmm17{k3}{z}, xmm18, xmmword ptr [r13+2032]
evex_23926:
  {evex} vpunpckhqdq xmm17{k3}{z}, xmm18, xmmword ptr [r13-2064]
evex_23927:
  {evex} vpunpckhqdq xmm17{k3}{z}, xmm18, xmmword ptr [r13+2048]
evex_23928:
  {evex} vpunpckhqdq xmm17{k3}{z}, xmm18, xmmword ptr [r13+17]
evex_23929:
  {evex} vpunpckhqdq xmm17{k3}{z}, xmm18, xmmword ptr [r13-17]
evex_23930:
  {evex} vpunpckhqdq xmm17{k3}{z}, xmm18, xmmword ptr [r13+0]
evex_23931:
  {evex} vpunpckhqdq xmm17{k3}{z}, xmm18, qword ptr [r13-1024]{1to2}
evex_23932:
  {evex} vpunpckhqdq xmm17{k3}{z}, xmm18, qword ptr [r13+1016]{1to2}
evex_23933:
  {evex} vpunpckhqdq xmm17{k3}{z}, xmm18, qword ptr [r13-1032]{1to2}
evex_23934:
  {evex} vpunpckhqdq xmm17{k3}{z}, xmm18, qword ptr [r13+1024]{1to2}
evex_23935:
  {evex} vpunpckhqdq xmm17{k3}{z}, xmm18, qword ptr [r13+9]{1to2}
evex_23936:
  {evex} vpunpckhqdq xmm17{k3}{z}, xmm18, qword ptr [r13-9]{1to2}
evex_23937:
  {evex} vpunpckhqdq xmm17{k3}{z}, xmm18, qword ptr [r13+0]{1to2}
evex_23938:
  {evex} vpunpckhqdq ymm17{k3}{z}, ymm18, ymmword ptr [r13-4096]
evex_23939:
  {evex} vpunpckhqdq ymm17{k3}{z}, ymm18, ymmword ptr [r13+4064]
evex_23940:
  {evex} vpunpckhqdq ymm17{k3}{z}, ymm18, ymmword ptr [r13-4128]
evex_23941:
  {evex} vpunpckhqdq ymm17{k3}{z}, ymm18, ymmword ptr [r13+4096]
evex_23942:
  {evex} vpunpckhqdq ymm17{k3}{z}, ymm18, ymmword ptr [r13+33]
evex_23943:
  {evex} vpunpckhqdq ymm17{k3}{z}, ymm18, ymmword ptr [r13-33]
evex_23944:
  {evex} vpunpckhqdq ymm17{k3}{z}, ymm18, ymmword ptr [r13+0]
evex_23945:
  {evex} vpunpckhqdq ymm17{k3}{z}, ymm18, qword ptr [r13-1024]{1to4}
evex_23946:
  {evex} vpunpckhqdq ymm17{k3}{z}, ymm18, qword ptr [r13+1016]{1to4}
evex_23947:
  {evex} vpunpckhqdq ymm17{k3}{z}, ymm18, qword ptr [r13-1032]{1to4}
evex_23948:
  {evex} vpunpckhqdq ymm17{k3}{z}, ymm18, qword ptr [r13+1024]{1to4}
evex_23949:
  {evex} vpunpckhqdq ymm17{k3}{z}, ymm18, qword ptr [r13+9]{1to4}
evex_23950:
  {evex} vpunpckhqdq ymm17{k3}{z}, ymm18, qword ptr [r13-9]{1to4}
evex_23951:
  {evex} vpunpckhqdq ymm17{k3}{z}, ymm18, qword ptr [r13+0]{1to4}
evex_23952:
  {evex} vpunpckhqdq zmm17{k3}{z}, zmm18, zmmword ptr [r13-8192]
evex_23953:
  {evex} vpunpckhqdq zmm17{k3}{z}, zmm18, zmmword ptr [r13+8128]
evex_23954:
  {evex} vpunpckhqdq zmm17{k3}{z}, zmm18, zmmword ptr [r13-8256]
evex_23955:
  {evex} vpunpckhqdq zmm17{k3}{z}, zmm18, zmmword ptr [r13+8192]
evex_23956:
  {evex} vpunpckhqdq zmm17{k3}{z}, zmm18, zmmword ptr [r13+65]
evex_23957:
  {evex} vpunpckhqdq zmm17{k3}{z}, zmm18, zmmword ptr [r13-65]
evex_23958:
  {evex} vpunpckhqdq zmm17{k3}{z}, zmm18, zmmword ptr [r13+0]
evex_23959:
  {evex} vpunpckhqdq zmm17{k3}{z}, zmm18, qword ptr [r13-1024]{1to8}
evex_23960:
  {evex} vpunpckhqdq zmm17{k3}{z}, zmm18, qword ptr [r13+1016]{1to8}
evex_23961:
  {evex} vpunpckhqdq zmm17{k3}{z}, zmm18, qword ptr [r13-1032]{1to8}
evex_23962:
  {evex} vpunpckhqdq zmm17{k3}{z}, zmm18, qword ptr [r13+1024]{1to8}
evex_23963:
  {evex} vpunpckhqdq zmm17{k3}{z}, zmm18, qword ptr [r13+9]{1to8}
evex_23964:
  {evex} vpunpckhqdq zmm17{k3}{z}, zmm18, qword ptr [r13-9]{1to8}
evex_23965:
  {evex} vpunpckhqdq zmm17{k3}{z}, zmm18, qword ptr [r13+0]{1to8}
evex_23966:
  {evex} vpermi2d zmm17{k7}, zmm18, zmmword ptr [rip+64]
evex_23967:
  {evex} vpermi2d zmm17{k7}, zmm18, zmmword ptr [rip-128]
evex_23968:
  {evex} vpermi2d zmm17{k7}, zmm18, zmmword ptr [r12*4+64]
evex_23969:
  {evex} vpermi2d zmm17{k7}, zmm18, zmmword ptr [64]
evex_23970:
  {evex} vpermi2d zmm17{k7}, zmm18, zmmword ptr [2147483647]
evex_23971:
  {evex} vpermi2d zmm17{k7}, zmm18, zmmword ptr [-2147483648]
evex_23972:
  addr32 {evex} vpermi2d zmm17{k7}, zmm18, zmmword ptr [4294967295]
evex_23973:
  {evex} vpermi2d zmm17{k7}, zmm18, zmmword ptr [r13d+r12d*8+508]
evex_23974:
  {evex} vpermi2d zmm17{k7}, zmm18, zmmword ptr [r12d*4+64]
evex_23975:
  {evex} vpermi2d zmm17{k7}, zmm18, zmmword ptr [rsp]
evex_23976:
  {evex} vpermi2d zmm17{k7}, zmm18, zmmword ptr [rbp]
evex_23977:
  {evex} vpermi2d zmm17{k7}, zmm18, zmmword ptr [r8+r9*2-123]
evex_23978:
  {evex} vpermi2q zmm17{k7}, zmm18, zmmword ptr [rip+64]
evex_23979:
  {evex} vpermi2q zmm17{k7}, zmm18, zmmword ptr [rip-128]
evex_23980:
  {evex} vpermi2q zmm17{k7}, zmm18, zmmword ptr [r12*4+64]
evex_23981:
  {evex} vpermi2q zmm17{k7}, zmm18, zmmword ptr [64]
evex_23982:
  {evex} vpermi2q zmm17{k7}, zmm18, zmmword ptr [2147483647]
evex_23983:
  {evex} vpermi2q zmm17{k7}, zmm18, zmmword ptr [-2147483648]
evex_23984:
  addr32 {evex} vpermi2q zmm17{k7}, zmm18, zmmword ptr [4294967295]
evex_23985:
  {evex} vpermi2q zmm17{k7}, zmm18, zmmword ptr [r13d+r12d*8+508]
evex_23986:
  {evex} vpermi2q zmm17{k7}, zmm18, zmmword ptr [r12d*4+64]
evex_23987:
  {evex} vpermi2q zmm17{k7}, zmm18, zmmword ptr [rsp]
evex_23988:
  {evex} vpermi2q zmm17{k7}, zmm18, zmmword ptr [rbp]
evex_23989:
  {evex} vpermi2q zmm17{k7}, zmm18, zmmword ptr [r8+r9*2-123]
evex_23990:
  {evex} vpermi2ps zmm17{k7}, zmm18, zmmword ptr [rip+64]
evex_23991:
  {evex} vpermi2ps zmm17{k7}, zmm18, zmmword ptr [rip-128]
evex_23992:
  {evex} vpermi2ps zmm17{k7}, zmm18, zmmword ptr [r12*4+64]
evex_23993:
  {evex} vpermi2ps zmm17{k7}, zmm18, zmmword ptr [64]
evex_23994:
  {evex} vpermi2ps zmm17{k7}, zmm18, zmmword ptr [2147483647]
evex_23995:
  {evex} vpermi2ps zmm17{k7}, zmm18, zmmword ptr [-2147483648]
evex_23996:
  addr32 {evex} vpermi2ps zmm17{k7}, zmm18, zmmword ptr [4294967295]
evex_23997:
  {evex} vpermi2ps zmm17{k7}, zmm18, zmmword ptr [r13d+r12d*8+508]
evex_23998:
  {evex} vpermi2ps zmm17{k7}, zmm18, zmmword ptr [r12d*4+64]
evex_23999:
  {evex} vpermi2ps zmm17{k7}, zmm18, zmmword ptr [rsp]
evex_24000:
  {evex} vpermi2ps zmm17{k7}, zmm18, zmmword ptr [rbp]
evex_24001:
  {evex} vpermi2ps zmm17{k7}, zmm18, zmmword ptr [r8+r9*2-123]
evex_24002:
  {evex} vpermi2pd zmm17{k7}, zmm18, zmmword ptr [rip+64]
evex_24003:
  {evex} vpermi2pd zmm17{k7}, zmm18, zmmword ptr [rip-128]
evex_24004:
  {evex} vpermi2pd zmm17{k7}, zmm18, zmmword ptr [r12*4+64]
evex_24005:
  {evex} vpermi2pd zmm17{k7}, zmm18, zmmword ptr [64]
evex_24006:
  {evex} vpermi2pd zmm17{k7}, zmm18, zmmword ptr [2147483647]
evex_24007:
  {evex} vpermi2pd zmm17{k7}, zmm18, zmmword ptr [-2147483648]
evex_24008:
  addr32 {evex} vpermi2pd zmm17{k7}, zmm18, zmmword ptr [4294967295]
evex_24009:
  {evex} vpermi2pd zmm17{k7}, zmm18, zmmword ptr [r13d+r12d*8+508]
evex_24010:
  {evex} vpermi2pd zmm17{k7}, zmm18, zmmword ptr [r12d*4+64]
evex_24011:
  {evex} vpermi2pd zmm17{k7}, zmm18, zmmword ptr [rsp]
evex_24012:
  {evex} vpermi2pd zmm17{k7}, zmm18, zmmword ptr [rbp]
evex_24013:
  {evex} vpermi2pd zmm17{k7}, zmm18, zmmword ptr [r8+r9*2-123]
evex_24014:
  {evex} vpermt2d zmm17{k7}, zmm18, zmmword ptr [rip+64]
evex_24015:
  {evex} vpermt2d zmm17{k7}, zmm18, zmmword ptr [rip-128]
evex_24016:
  {evex} vpermt2d zmm17{k7}, zmm18, zmmword ptr [r12*4+64]
evex_24017:
  {evex} vpermt2d zmm17{k7}, zmm18, zmmword ptr [64]
evex_24018:
  {evex} vpermt2d zmm17{k7}, zmm18, zmmword ptr [2147483647]
evex_24019:
  {evex} vpermt2d zmm17{k7}, zmm18, zmmword ptr [-2147483648]
evex_24020:
  addr32 {evex} vpermt2d zmm17{k7}, zmm18, zmmword ptr [4294967295]
evex_24021:
  {evex} vpermt2d zmm17{k7}, zmm18, zmmword ptr [r13d+r12d*8+508]
evex_24022:
  {evex} vpermt2d zmm17{k7}, zmm18, zmmword ptr [r12d*4+64]
evex_24023:
  {evex} vpermt2d zmm17{k7}, zmm18, zmmword ptr [rsp]
evex_24024:
  {evex} vpermt2d zmm17{k7}, zmm18, zmmword ptr [rbp]
evex_24025:
  {evex} vpermt2d zmm17{k7}, zmm18, zmmword ptr [r8+r9*2-123]
evex_24026:
  {evex} vpermt2q zmm17{k7}, zmm18, zmmword ptr [rip+64]
evex_24027:
  {evex} vpermt2q zmm17{k7}, zmm18, zmmword ptr [rip-128]
evex_24028:
  {evex} vpermt2q zmm17{k7}, zmm18, zmmword ptr [r12*4+64]
evex_24029:
  {evex} vpermt2q zmm17{k7}, zmm18, zmmword ptr [64]
evex_24030:
  {evex} vpermt2q zmm17{k7}, zmm18, zmmword ptr [2147483647]
evex_24031:
  {evex} vpermt2q zmm17{k7}, zmm18, zmmword ptr [-2147483648]
evex_24032:
  addr32 {evex} vpermt2q zmm17{k7}, zmm18, zmmword ptr [4294967295]
evex_24033:
  {evex} vpermt2q zmm17{k7}, zmm18, zmmword ptr [r13d+r12d*8+508]
evex_24034:
  {evex} vpermt2q zmm17{k7}, zmm18, zmmword ptr [r12d*4+64]
evex_24035:
  {evex} vpermt2q zmm17{k7}, zmm18, zmmword ptr [rsp]
evex_24036:
  {evex} vpermt2q zmm17{k7}, zmm18, zmmword ptr [rbp]
evex_24037:
  {evex} vpermt2q zmm17{k7}, zmm18, zmmword ptr [r8+r9*2-123]
evex_24038:
  {evex} vpermt2ps zmm17{k7}, zmm18, zmmword ptr [rip+64]
evex_24039:
  {evex} vpermt2ps zmm17{k7}, zmm18, zmmword ptr [rip-128]
evex_24040:
  {evex} vpermt2ps zmm17{k7}, zmm18, zmmword ptr [r12*4+64]
evex_24041:
  {evex} vpermt2ps zmm17{k7}, zmm18, zmmword ptr [64]
evex_24042:
  {evex} vpermt2ps zmm17{k7}, zmm18, zmmword ptr [2147483647]
evex_24043:
  {evex} vpermt2ps zmm17{k7}, zmm18, zmmword ptr [-2147483648]
evex_24044:
  addr32 {evex} vpermt2ps zmm17{k7}, zmm18, zmmword ptr [4294967295]
evex_24045:
  {evex} vpermt2ps zmm17{k7}, zmm18, zmmword ptr [r13d+r12d*8+508]
evex_24046:
  {evex} vpermt2ps zmm17{k7}, zmm18, zmmword ptr [r12d*4+64]
evex_24047:
  {evex} vpermt2ps zmm17{k7}, zmm18, zmmword ptr [rsp]
evex_24048:
  {evex} vpermt2ps zmm17{k7}, zmm18, zmmword ptr [rbp]
evex_24049:
  {evex} vpermt2ps zmm17{k7}, zmm18, zmmword ptr [r8+r9*2-123]
evex_24050:
  {evex} vpermt2pd zmm17{k7}, zmm18, zmmword ptr [rip+64]
evex_24051:
  {evex} vpermt2pd zmm17{k7}, zmm18, zmmword ptr [rip-128]
evex_24052:
  {evex} vpermt2pd zmm17{k7}, zmm18, zmmword ptr [r12*4+64]
evex_24053:
  {evex} vpermt2pd zmm17{k7}, zmm18, zmmword ptr [64]
evex_24054:
  {evex} vpermt2pd zmm17{k7}, zmm18, zmmword ptr [2147483647]
evex_24055:
  {evex} vpermt2pd zmm17{k7}, zmm18, zmmword ptr [-2147483648]
evex_24056:
  addr32 {evex} vpermt2pd zmm17{k7}, zmm18, zmmword ptr [4294967295]
evex_24057:
  {evex} vpermt2pd zmm17{k7}, zmm18, zmmword ptr [r13d+r12d*8+508]
evex_24058:
  {evex} vpermt2pd zmm17{k7}, zmm18, zmmword ptr [r12d*4+64]
evex_24059:
  {evex} vpermt2pd zmm17{k7}, zmm18, zmmword ptr [rsp]
evex_24060:
  {evex} vpermt2pd zmm17{k7}, zmm18, zmmword ptr [rbp]
evex_24061:
  {evex} vpermt2pd zmm17{k7}, zmm18, zmmword ptr [r8+r9*2-123]
evex_24062:
  {evex} vpermd zmm17{k7}, zmm18, zmmword ptr [rip+64]
evex_24063:
  {evex} vpermd zmm17{k7}, zmm18, zmmword ptr [rip-128]
evex_24064:
  {evex} vpermd zmm17{k7}, zmm18, zmmword ptr [r12*4+64]
evex_24065:
  {evex} vpermd zmm17{k7}, zmm18, zmmword ptr [64]
evex_24066:
  {evex} vpermd zmm17{k7}, zmm18, zmmword ptr [2147483647]
evex_24067:
  {evex} vpermd zmm17{k7}, zmm18, zmmword ptr [-2147483648]
evex_24068:
  addr32 {evex} vpermd zmm17{k7}, zmm18, zmmword ptr [4294967295]
evex_24069:
  {evex} vpermd zmm17{k7}, zmm18, zmmword ptr [r13d+r12d*8+508]
evex_24070:
  {evex} vpermd zmm17{k7}, zmm18, zmmword ptr [r12d*4+64]
evex_24071:
  {evex} vpermd zmm17{k7}, zmm18, zmmword ptr [rsp]
evex_24072:
  {evex} vpermd zmm17{k7}, zmm18, zmmword ptr [rbp]
evex_24073:
  {evex} vpermd zmm17{k7}, zmm18, zmmword ptr [r8+r9*2-123]
evex_24074:
  {evex} vpermq zmm17{k7}, zmm18, zmmword ptr [rip+64]
evex_24075:
  {evex} vpermq zmm17{k7}, zmm18, zmmword ptr [rip-128]
evex_24076:
  {evex} vpermq zmm17{k7}, zmm18, zmmword ptr [r12*4+64]
evex_24077:
  {evex} vpermq zmm17{k7}, zmm18, zmmword ptr [64]
evex_24078:
  {evex} vpermq zmm17{k7}, zmm18, zmmword ptr [2147483647]
evex_24079:
  {evex} vpermq zmm17{k7}, zmm18, zmmword ptr [-2147483648]
evex_24080:
  addr32 {evex} vpermq zmm17{k7}, zmm18, zmmword ptr [4294967295]
evex_24081:
  {evex} vpermq zmm17{k7}, zmm18, zmmword ptr [r13d+r12d*8+508]
evex_24082:
  {evex} vpermq zmm17{k7}, zmm18, zmmword ptr [r12d*4+64]
evex_24083:
  {evex} vpermq zmm17{k7}, zmm18, zmmword ptr [rsp]
evex_24084:
  {evex} vpermq zmm17{k7}, zmm18, zmmword ptr [rbp]
evex_24085:
  {evex} vpermq zmm17{k7}, zmm18, zmmword ptr [r8+r9*2-123]
evex_24086:
  {evex} vpermps zmm17{k7}, zmm18, zmmword ptr [rip+64]
evex_24087:
  {evex} vpermps zmm17{k7}, zmm18, zmmword ptr [rip-128]
evex_24088:
  {evex} vpermps zmm17{k7}, zmm18, zmmword ptr [r12*4+64]
evex_24089:
  {evex} vpermps zmm17{k7}, zmm18, zmmword ptr [64]
evex_24090:
  {evex} vpermps zmm17{k7}, zmm18, zmmword ptr [2147483647]
evex_24091:
  {evex} vpermps zmm17{k7}, zmm18, zmmword ptr [-2147483648]
evex_24092:
  addr32 {evex} vpermps zmm17{k7}, zmm18, zmmword ptr [4294967295]
evex_24093:
  {evex} vpermps zmm17{k7}, zmm18, zmmword ptr [r13d+r12d*8+508]
evex_24094:
  {evex} vpermps zmm17{k7}, zmm18, zmmword ptr [r12d*4+64]
evex_24095:
  {evex} vpermps zmm17{k7}, zmm18, zmmword ptr [rsp]
evex_24096:
  {evex} vpermps zmm17{k7}, zmm18, zmmword ptr [rbp]
evex_24097:
  {evex} vpermps zmm17{k7}, zmm18, zmmword ptr [r8+r9*2-123]
evex_24098:
  {evex} vpermpd zmm17{k7}, zmm18, zmmword ptr [rip+64]
evex_24099:
  {evex} vpermpd zmm17{k7}, zmm18, zmmword ptr [rip-128]
evex_24100:
  {evex} vpermpd zmm17{k7}, zmm18, zmmword ptr [r12*4+64]
evex_24101:
  {evex} vpermpd zmm17{k7}, zmm18, zmmword ptr [64]
evex_24102:
  {evex} vpermpd zmm17{k7}, zmm18, zmmword ptr [2147483647]
evex_24103:
  {evex} vpermpd zmm17{k7}, zmm18, zmmword ptr [-2147483648]
evex_24104:
  addr32 {evex} vpermpd zmm17{k7}, zmm18, zmmword ptr [4294967295]
evex_24105:
  {evex} vpermpd zmm17{k7}, zmm18, zmmword ptr [r13d+r12d*8+508]
evex_24106:
  {evex} vpermpd zmm17{k7}, zmm18, zmmword ptr [r12d*4+64]
evex_24107:
  {evex} vpermpd zmm17{k7}, zmm18, zmmword ptr [rsp]
evex_24108:
  {evex} vpermpd zmm17{k7}, zmm18, zmmword ptr [rbp]
evex_24109:
  {evex} vpermpd zmm17{k7}, zmm18, zmmword ptr [r8+r9*2-123]
evex_24110:
  {evex} vpermilps zmm17{k7}, zmm18, zmmword ptr [rip+64]
evex_24111:
  {evex} vpermilps zmm17{k7}, zmm18, zmmword ptr [rip-128]
evex_24112:
  {evex} vpermilps zmm17{k7}, zmm18, zmmword ptr [r12*4+64]
evex_24113:
  {evex} vpermilps zmm17{k7}, zmm18, zmmword ptr [64]
evex_24114:
  {evex} vpermilps zmm17{k7}, zmm18, zmmword ptr [2147483647]
evex_24115:
  {evex} vpermilps zmm17{k7}, zmm18, zmmword ptr [-2147483648]
evex_24116:
  addr32 {evex} vpermilps zmm17{k7}, zmm18, zmmword ptr [4294967295]
evex_24117:
  {evex} vpermilps zmm17{k7}, zmm18, zmmword ptr [r13d+r12d*8+508]
evex_24118:
  {evex} vpermilps zmm17{k7}, zmm18, zmmword ptr [r12d*4+64]
evex_24119:
  {evex} vpermilps zmm17{k7}, zmm18, zmmword ptr [rsp]
evex_24120:
  {evex} vpermilps zmm17{k7}, zmm18, zmmword ptr [rbp]
evex_24121:
  {evex} vpermilps zmm17{k7}, zmm18, zmmword ptr [r8+r9*2-123]
evex_24122:
  {evex} vpermilpd zmm17{k7}, zmm18, zmmword ptr [rip+64]
evex_24123:
  {evex} vpermilpd zmm17{k7}, zmm18, zmmword ptr [rip-128]
evex_24124:
  {evex} vpermilpd zmm17{k7}, zmm18, zmmword ptr [r12*4+64]
evex_24125:
  {evex} vpermilpd zmm17{k7}, zmm18, zmmword ptr [64]
evex_24126:
  {evex} vpermilpd zmm17{k7}, zmm18, zmmword ptr [2147483647]
evex_24127:
  {evex} vpermilpd zmm17{k7}, zmm18, zmmword ptr [-2147483648]
evex_24128:
  addr32 {evex} vpermilpd zmm17{k7}, zmm18, zmmword ptr [4294967295]
evex_24129:
  {evex} vpermilpd zmm17{k7}, zmm18, zmmword ptr [r13d+r12d*8+508]
evex_24130:
  {evex} vpermilpd zmm17{k7}, zmm18, zmmword ptr [r12d*4+64]
evex_24131:
  {evex} vpermilpd zmm17{k7}, zmm18, zmmword ptr [rsp]
evex_24132:
  {evex} vpermilpd zmm17{k7}, zmm18, zmmword ptr [rbp]
evex_24133:
  {evex} vpermilpd zmm17{k7}, zmm18, zmmword ptr [r8+r9*2-123]
evex_24134:
  {evex} vunpcklps zmm17{k7}, zmm18, zmmword ptr [rip+64]
evex_24135:
  {evex} vunpcklps zmm17{k7}, zmm18, zmmword ptr [rip-128]
evex_24136:
  {evex} vunpcklps zmm17{k7}, zmm18, zmmword ptr [r12*4+64]
evex_24137:
  {evex} vunpcklps zmm17{k7}, zmm18, zmmword ptr [64]
evex_24138:
  {evex} vunpcklps zmm17{k7}, zmm18, zmmword ptr [2147483647]
evex_24139:
  {evex} vunpcklps zmm17{k7}, zmm18, zmmword ptr [-2147483648]
evex_24140:
  addr32 {evex} vunpcklps zmm17{k7}, zmm18, zmmword ptr [4294967295]
evex_24141:
  {evex} vunpcklps zmm17{k7}, zmm18, zmmword ptr [r13d+r12d*8+508]
evex_24142:
  {evex} vunpcklps zmm17{k7}, zmm18, zmmword ptr [r12d*4+64]
evex_24143:
  {evex} vunpcklps zmm17{k7}, zmm18, zmmword ptr [rsp]
evex_24144:
  {evex} vunpcklps zmm17{k7}, zmm18, zmmword ptr [rbp]
evex_24145:
  {evex} vunpcklps zmm17{k7}, zmm18, zmmword ptr [r8+r9*2-123]
evex_24146:
  {evex} vunpcklpd zmm17{k7}, zmm18, zmmword ptr [rip+64]
evex_24147:
  {evex} vunpcklpd zmm17{k7}, zmm18, zmmword ptr [rip-128]
evex_24148:
  {evex} vunpcklpd zmm17{k7}, zmm18, zmmword ptr [r12*4+64]
evex_24149:
  {evex} vunpcklpd zmm17{k7}, zmm18, zmmword ptr [64]
evex_24150:
  {evex} vunpcklpd zmm17{k7}, zmm18, zmmword ptr [2147483647]
evex_24151:
  {evex} vunpcklpd zmm17{k7}, zmm18, zmmword ptr [-2147483648]
evex_24152:
  addr32 {evex} vunpcklpd zmm17{k7}, zmm18, zmmword ptr [4294967295]
evex_24153:
  {evex} vunpcklpd zmm17{k7}, zmm18, zmmword ptr [r13d+r12d*8+508]
evex_24154:
  {evex} vunpcklpd zmm17{k7}, zmm18, zmmword ptr [r12d*4+64]
evex_24155:
  {evex} vunpcklpd zmm17{k7}, zmm18, zmmword ptr [rsp]
evex_24156:
  {evex} vunpcklpd zmm17{k7}, zmm18, zmmword ptr [rbp]
evex_24157:
  {evex} vunpcklpd zmm17{k7}, zmm18, zmmword ptr [r8+r9*2-123]
evex_24158:
  {evex} vunpckhps zmm17{k7}, zmm18, zmmword ptr [rip+64]
evex_24159:
  {evex} vunpckhps zmm17{k7}, zmm18, zmmword ptr [rip-128]
evex_24160:
  {evex} vunpckhps zmm17{k7}, zmm18, zmmword ptr [r12*4+64]
evex_24161:
  {evex} vunpckhps zmm17{k7}, zmm18, zmmword ptr [64]
evex_24162:
  {evex} vunpckhps zmm17{k7}, zmm18, zmmword ptr [2147483647]
evex_24163:
  {evex} vunpckhps zmm17{k7}, zmm18, zmmword ptr [-2147483648]
evex_24164:
  addr32 {evex} vunpckhps zmm17{k7}, zmm18, zmmword ptr [4294967295]
evex_24165:
  {evex} vunpckhps zmm17{k7}, zmm18, zmmword ptr [r13d+r12d*8+508]
evex_24166:
  {evex} vunpckhps zmm17{k7}, zmm18, zmmword ptr [r12d*4+64]
evex_24167:
  {evex} vunpckhps zmm17{k7}, zmm18, zmmword ptr [rsp]
evex_24168:
  {evex} vunpckhps zmm17{k7}, zmm18, zmmword ptr [rbp]
evex_24169:
  {evex} vunpckhps zmm17{k7}, zmm18, zmmword ptr [r8+r9*2-123]
evex_24170:
  {evex} vunpckhpd zmm17{k7}, zmm18, zmmword ptr [rip+64]
evex_24171:
  {evex} vunpckhpd zmm17{k7}, zmm18, zmmword ptr [rip-128]
evex_24172:
  {evex} vunpckhpd zmm17{k7}, zmm18, zmmword ptr [r12*4+64]
evex_24173:
  {evex} vunpckhpd zmm17{k7}, zmm18, zmmword ptr [64]
evex_24174:
  {evex} vunpckhpd zmm17{k7}, zmm18, zmmword ptr [2147483647]
evex_24175:
  {evex} vunpckhpd zmm17{k7}, zmm18, zmmword ptr [-2147483648]
evex_24176:
  addr32 {evex} vunpckhpd zmm17{k7}, zmm18, zmmword ptr [4294967295]
evex_24177:
  {evex} vunpckhpd zmm17{k7}, zmm18, zmmword ptr [r13d+r12d*8+508]
evex_24178:
  {evex} vunpckhpd zmm17{k7}, zmm18, zmmword ptr [r12d*4+64]
evex_24179:
  {evex} vunpckhpd zmm17{k7}, zmm18, zmmword ptr [rsp]
evex_24180:
  {evex} vunpckhpd zmm17{k7}, zmm18, zmmword ptr [rbp]
evex_24181:
  {evex} vunpckhpd zmm17{k7}, zmm18, zmmword ptr [r8+r9*2-123]
evex_24182:
  {evex} vpunpckldq zmm17{k7}, zmm18, zmmword ptr [rip+64]
evex_24183:
  {evex} vpunpckldq zmm17{k7}, zmm18, zmmword ptr [rip-128]
evex_24184:
  {evex} vpunpckldq zmm17{k7}, zmm18, zmmword ptr [r12*4+64]
evex_24185:
  {evex} vpunpckldq zmm17{k7}, zmm18, zmmword ptr [64]
evex_24186:
  {evex} vpunpckldq zmm17{k7}, zmm18, zmmword ptr [2147483647]
evex_24187:
  {evex} vpunpckldq zmm17{k7}, zmm18, zmmword ptr [-2147483648]
evex_24188:
  addr32 {evex} vpunpckldq zmm17{k7}, zmm18, zmmword ptr [4294967295]
evex_24189:
  {evex} vpunpckldq zmm17{k7}, zmm18, zmmword ptr [r13d+r12d*8+508]
evex_24190:
  {evex} vpunpckldq zmm17{k7}, zmm18, zmmword ptr [r12d*4+64]
evex_24191:
  {evex} vpunpckldq zmm17{k7}, zmm18, zmmword ptr [rsp]
evex_24192:
  {evex} vpunpckldq zmm17{k7}, zmm18, zmmword ptr [rbp]
evex_24193:
  {evex} vpunpckldq zmm17{k7}, zmm18, zmmword ptr [r8+r9*2-123]
evex_24194:
  {evex} vpunpcklqdq zmm17{k7}, zmm18, zmmword ptr [rip+64]
evex_24195:
  {evex} vpunpcklqdq zmm17{k7}, zmm18, zmmword ptr [rip-128]
evex_24196:
  {evex} vpunpcklqdq zmm17{k7}, zmm18, zmmword ptr [r12*4+64]
evex_24197:
  {evex} vpunpcklqdq zmm17{k7}, zmm18, zmmword ptr [64]
evex_24198:
  {evex} vpunpcklqdq zmm17{k7}, zmm18, zmmword ptr [2147483647]
evex_24199:
  {evex} vpunpcklqdq zmm17{k7}, zmm18, zmmword ptr [-2147483648]
evex_24200:
  addr32 {evex} vpunpcklqdq zmm17{k7}, zmm18, zmmword ptr [4294967295]
evex_24201:
  {evex} vpunpcklqdq zmm17{k7}, zmm18, zmmword ptr [r13d+r12d*8+508]
evex_24202:
  {evex} vpunpcklqdq zmm17{k7}, zmm18, zmmword ptr [r12d*4+64]
evex_24203:
  {evex} vpunpcklqdq zmm17{k7}, zmm18, zmmword ptr [rsp]
evex_24204:
  {evex} vpunpcklqdq zmm17{k7}, zmm18, zmmword ptr [rbp]
evex_24205:
  {evex} vpunpcklqdq zmm17{k7}, zmm18, zmmword ptr [r8+r9*2-123]
evex_24206:
  {evex} vpunpckhdq zmm17{k7}, zmm18, zmmword ptr [rip+64]
evex_24207:
  {evex} vpunpckhdq zmm17{k7}, zmm18, zmmword ptr [rip-128]
evex_24208:
  {evex} vpunpckhdq zmm17{k7}, zmm18, zmmword ptr [r12*4+64]
evex_24209:
  {evex} vpunpckhdq zmm17{k7}, zmm18, zmmword ptr [64]
evex_24210:
  {evex} vpunpckhdq zmm17{k7}, zmm18, zmmword ptr [2147483647]
evex_24211:
  {evex} vpunpckhdq zmm17{k7}, zmm18, zmmword ptr [-2147483648]
evex_24212:
  addr32 {evex} vpunpckhdq zmm17{k7}, zmm18, zmmword ptr [4294967295]
evex_24213:
  {evex} vpunpckhdq zmm17{k7}, zmm18, zmmword ptr [r13d+r12d*8+508]
evex_24214:
  {evex} vpunpckhdq zmm17{k7}, zmm18, zmmword ptr [r12d*4+64]
evex_24215:
  {evex} vpunpckhdq zmm17{k7}, zmm18, zmmword ptr [rsp]
evex_24216:
  {evex} vpunpckhdq zmm17{k7}, zmm18, zmmword ptr [rbp]
evex_24217:
  {evex} vpunpckhdq zmm17{k7}, zmm18, zmmword ptr [r8+r9*2-123]
evex_24218:
  {evex} vpunpckhqdq zmm17{k7}, zmm18, zmmword ptr [rip+64]
evex_24219:
  {evex} vpunpckhqdq zmm17{k7}, zmm18, zmmword ptr [rip-128]
evex_24220:
  {evex} vpunpckhqdq zmm17{k7}, zmm18, zmmword ptr [r12*4+64]
evex_24221:
  {evex} vpunpckhqdq zmm17{k7}, zmm18, zmmword ptr [64]
evex_24222:
  {evex} vpunpckhqdq zmm17{k7}, zmm18, zmmword ptr [2147483647]
evex_24223:
  {evex} vpunpckhqdq zmm17{k7}, zmm18, zmmword ptr [-2147483648]
evex_24224:
  addr32 {evex} vpunpckhqdq zmm17{k7}, zmm18, zmmword ptr [4294967295]
evex_24225:
  {evex} vpunpckhqdq zmm17{k7}, zmm18, zmmword ptr [r13d+r12d*8+508]
evex_24226:
  {evex} vpunpckhqdq zmm17{k7}, zmm18, zmmword ptr [r12d*4+64]
evex_24227:
  {evex} vpunpckhqdq zmm17{k7}, zmm18, zmmword ptr [rsp]
evex_24228:
  {evex} vpunpckhqdq zmm17{k7}, zmm18, zmmword ptr [rbp]
evex_24229:
  {evex} vpunpckhqdq zmm17{k7}, zmm18, zmmword ptr [r8+r9*2-123]
evex_24230:
  {evex} vpermi2d xmm0{k1}, xmm0, xmm0
evex_24231:
  {evex} vpermi2d xmm31{k1}, xmm31, xmm31
evex_24232:
  {evex} vpermi2d xmm17{k1}, xmm17, xmm2
evex_24233:
  {evex} vpermi2d xmm17{k1}, xmm2, xmm17
evex_24234:
  {evex} vpermi2d xmm2{k1}, xmm17, xmm17
evex_24235:
  {evex} vpermi2d ymm0{k1}, ymm0, ymm0
evex_24236:
  {evex} vpermi2d ymm31{k1}, ymm31, ymm31
evex_24237:
  {evex} vpermi2d ymm17{k1}, ymm17, ymm2
evex_24238:
  {evex} vpermi2d ymm17{k1}, ymm2, ymm17
evex_24239:
  {evex} vpermi2d ymm2{k1}, ymm17, ymm17
evex_24240:
  {evex} vpermi2d zmm0{k1}, zmm0, zmm0
evex_24241:
  {evex} vpermi2d zmm31{k1}, zmm31, zmm31
evex_24242:
  {evex} vpermi2d zmm17{k1}, zmm17, zmm2
evex_24243:
  {evex} vpermi2d zmm17{k1}, zmm2, zmm17
evex_24244:
  {evex} vpermi2d zmm2{k1}, zmm17, zmm17
evex_24245:
  {evex} vpermi2q xmm0{k1}, xmm0, xmm0
evex_24246:
  {evex} vpermi2q xmm31{k1}, xmm31, xmm31
evex_24247:
  {evex} vpermi2q xmm17{k1}, xmm17, xmm2
evex_24248:
  {evex} vpermi2q xmm17{k1}, xmm2, xmm17
evex_24249:
  {evex} vpermi2q xmm2{k1}, xmm17, xmm17
evex_24250:
  {evex} vpermi2q ymm0{k1}, ymm0, ymm0
evex_24251:
  {evex} vpermi2q ymm31{k1}, ymm31, ymm31
evex_24252:
  {evex} vpermi2q ymm17{k1}, ymm17, ymm2
evex_24253:
  {evex} vpermi2q ymm17{k1}, ymm2, ymm17
evex_24254:
  {evex} vpermi2q ymm2{k1}, ymm17, ymm17
evex_24255:
  {evex} vpermi2q zmm0{k1}, zmm0, zmm0
evex_24256:
  {evex} vpermi2q zmm31{k1}, zmm31, zmm31
evex_24257:
  {evex} vpermi2q zmm17{k1}, zmm17, zmm2
evex_24258:
  {evex} vpermi2q zmm17{k1}, zmm2, zmm17
evex_24259:
  {evex} vpermi2q zmm2{k1}, zmm17, zmm17
evex_24260:
  {evex} vpermi2ps xmm0{k1}, xmm0, xmm0
evex_24261:
  {evex} vpermi2ps xmm31{k1}, xmm31, xmm31
evex_24262:
  {evex} vpermi2ps xmm17{k1}, xmm17, xmm2
evex_24263:
  {evex} vpermi2ps xmm17{k1}, xmm2, xmm17
evex_24264:
  {evex} vpermi2ps xmm2{k1}, xmm17, xmm17
evex_24265:
  {evex} vpermi2ps ymm0{k1}, ymm0, ymm0
evex_24266:
  {evex} vpermi2ps ymm31{k1}, ymm31, ymm31
evex_24267:
  {evex} vpermi2ps ymm17{k1}, ymm17, ymm2
evex_24268:
  {evex} vpermi2ps ymm17{k1}, ymm2, ymm17
evex_24269:
  {evex} vpermi2ps ymm2{k1}, ymm17, ymm17
evex_24270:
  {evex} vpermi2ps zmm0{k1}, zmm0, zmm0
evex_24271:
  {evex} vpermi2ps zmm31{k1}, zmm31, zmm31
evex_24272:
  {evex} vpermi2ps zmm17{k1}, zmm17, zmm2
evex_24273:
  {evex} vpermi2ps zmm17{k1}, zmm2, zmm17
evex_24274:
  {evex} vpermi2ps zmm2{k1}, zmm17, zmm17
evex_24275:
  {evex} vpermi2pd xmm0{k1}, xmm0, xmm0
evex_24276:
  {evex} vpermi2pd xmm31{k1}, xmm31, xmm31
evex_24277:
  {evex} vpermi2pd xmm17{k1}, xmm17, xmm2
evex_24278:
  {evex} vpermi2pd xmm17{k1}, xmm2, xmm17
evex_24279:
  {evex} vpermi2pd xmm2{k1}, xmm17, xmm17
evex_24280:
  {evex} vpermi2pd ymm0{k1}, ymm0, ymm0
evex_24281:
  {evex} vpermi2pd ymm31{k1}, ymm31, ymm31
evex_24282:
  {evex} vpermi2pd ymm17{k1}, ymm17, ymm2
evex_24283:
  {evex} vpermi2pd ymm17{k1}, ymm2, ymm17
evex_24284:
  {evex} vpermi2pd ymm2{k1}, ymm17, ymm17
evex_24285:
  {evex} vpermi2pd zmm0{k1}, zmm0, zmm0
evex_24286:
  {evex} vpermi2pd zmm31{k1}, zmm31, zmm31
evex_24287:
  {evex} vpermi2pd zmm17{k1}, zmm17, zmm2
evex_24288:
  {evex} vpermi2pd zmm17{k1}, zmm2, zmm17
evex_24289:
  {evex} vpermi2pd zmm2{k1}, zmm17, zmm17
evex_24290:
  {evex} vpermt2d xmm0{k1}, xmm0, xmm0
evex_24291:
  {evex} vpermt2d xmm31{k1}, xmm31, xmm31
evex_24292:
  {evex} vpermt2d xmm17{k1}, xmm17, xmm2
evex_24293:
  {evex} vpermt2d xmm17{k1}, xmm2, xmm17
evex_24294:
  {evex} vpermt2d xmm2{k1}, xmm17, xmm17
evex_24295:
  {evex} vpermt2d ymm0{k1}, ymm0, ymm0
evex_24296:
  {evex} vpermt2d ymm31{k1}, ymm31, ymm31
evex_24297:
  {evex} vpermt2d ymm17{k1}, ymm17, ymm2
evex_24298:
  {evex} vpermt2d ymm17{k1}, ymm2, ymm17
evex_24299:
  {evex} vpermt2d ymm2{k1}, ymm17, ymm17
evex_24300:
  {evex} vpermt2d zmm0{k1}, zmm0, zmm0
evex_24301:
  {evex} vpermt2d zmm31{k1}, zmm31, zmm31
evex_24302:
  {evex} vpermt2d zmm17{k1}, zmm17, zmm2
evex_24303:
  {evex} vpermt2d zmm17{k1}, zmm2, zmm17
evex_24304:
  {evex} vpermt2d zmm2{k1}, zmm17, zmm17
evex_24305:
  {evex} vpermt2q xmm0{k1}, xmm0, xmm0
evex_24306:
  {evex} vpermt2q xmm31{k1}, xmm31, xmm31
evex_24307:
  {evex} vpermt2q xmm17{k1}, xmm17, xmm2
evex_24308:
  {evex} vpermt2q xmm17{k1}, xmm2, xmm17
evex_24309:
  {evex} vpermt2q xmm2{k1}, xmm17, xmm17
evex_24310:
  {evex} vpermt2q ymm0{k1}, ymm0, ymm0
evex_24311:
  {evex} vpermt2q ymm31{k1}, ymm31, ymm31
evex_24312:
  {evex} vpermt2q ymm17{k1}, ymm17, ymm2
evex_24313:
  {evex} vpermt2q ymm17{k1}, ymm2, ymm17
evex_24314:
  {evex} vpermt2q ymm2{k1}, ymm17, ymm17
evex_24315:
  {evex} vpermt2q zmm0{k1}, zmm0, zmm0
evex_24316:
  {evex} vpermt2q zmm31{k1}, zmm31, zmm31
evex_24317:
  {evex} vpermt2q zmm17{k1}, zmm17, zmm2
evex_24318:
  {evex} vpermt2q zmm17{k1}, zmm2, zmm17
evex_24319:
  {evex} vpermt2q zmm2{k1}, zmm17, zmm17
evex_24320:
  {evex} vpermt2ps xmm0{k1}, xmm0, xmm0
evex_24321:
  {evex} vpermt2ps xmm31{k1}, xmm31, xmm31
evex_24322:
  {evex} vpermt2ps xmm17{k1}, xmm17, xmm2
evex_24323:
  {evex} vpermt2ps xmm17{k1}, xmm2, xmm17
evex_24324:
  {evex} vpermt2ps xmm2{k1}, xmm17, xmm17
evex_24325:
  {evex} vpermt2ps ymm0{k1}, ymm0, ymm0
evex_24326:
  {evex} vpermt2ps ymm31{k1}, ymm31, ymm31
evex_24327:
  {evex} vpermt2ps ymm17{k1}, ymm17, ymm2
evex_24328:
  {evex} vpermt2ps ymm17{k1}, ymm2, ymm17
evex_24329:
  {evex} vpermt2ps ymm2{k1}, ymm17, ymm17
evex_24330:
  {evex} vpermt2ps zmm0{k1}, zmm0, zmm0
evex_24331:
  {evex} vpermt2ps zmm31{k1}, zmm31, zmm31
evex_24332:
  {evex} vpermt2ps zmm17{k1}, zmm17, zmm2
evex_24333:
  {evex} vpermt2ps zmm17{k1}, zmm2, zmm17
evex_24334:
  {evex} vpermt2ps zmm2{k1}, zmm17, zmm17
evex_24335:
  {evex} vpermt2pd xmm0{k1}, xmm0, xmm0
evex_24336:
  {evex} vpermt2pd xmm31{k1}, xmm31, xmm31
evex_24337:
  {evex} vpermt2pd xmm17{k1}, xmm17, xmm2
evex_24338:
  {evex} vpermt2pd xmm17{k1}, xmm2, xmm17
evex_24339:
  {evex} vpermt2pd xmm2{k1}, xmm17, xmm17
evex_24340:
  {evex} vpermt2pd ymm0{k1}, ymm0, ymm0
evex_24341:
  {evex} vpermt2pd ymm31{k1}, ymm31, ymm31
evex_24342:
  {evex} vpermt2pd ymm17{k1}, ymm17, ymm2
evex_24343:
  {evex} vpermt2pd ymm17{k1}, ymm2, ymm17
evex_24344:
  {evex} vpermt2pd ymm2{k1}, ymm17, ymm17
evex_24345:
  {evex} vpermt2pd zmm0{k1}, zmm0, zmm0
evex_24346:
  {evex} vpermt2pd zmm31{k1}, zmm31, zmm31
evex_24347:
  {evex} vpermt2pd zmm17{k1}, zmm17, zmm2
evex_24348:
  {evex} vpermt2pd zmm17{k1}, zmm2, zmm17
evex_24349:
  {evex} vpermt2pd zmm2{k1}, zmm17, zmm17
evex_24350:
  {evex} vpermd ymm0{k1}, ymm0, ymm0
evex_24351:
  {evex} vpermd ymm31{k1}, ymm31, ymm31
evex_24352:
  {evex} vpermd ymm17{k1}, ymm17, ymm2
evex_24353:
  {evex} vpermd ymm17{k1}, ymm2, ymm17
evex_24354:
  {evex} vpermd ymm2{k1}, ymm17, ymm17
evex_24355:
  {evex} vpermd zmm0{k1}, zmm0, zmm0
evex_24356:
  {evex} vpermd zmm31{k1}, zmm31, zmm31
evex_24357:
  {evex} vpermd zmm17{k1}, zmm17, zmm2
evex_24358:
  {evex} vpermd zmm17{k1}, zmm2, zmm17
evex_24359:
  {evex} vpermd zmm2{k1}, zmm17, zmm17
evex_24360:
  {evex} vpermq ymm0{k1}, ymm0, ymm0
evex_24361:
  {evex} vpermq ymm31{k1}, ymm31, ymm31
evex_24362:
  {evex} vpermq ymm17{k1}, ymm17, ymm2
evex_24363:
  {evex} vpermq ymm17{k1}, ymm2, ymm17
evex_24364:
  {evex} vpermq ymm2{k1}, ymm17, ymm17
evex_24365:
  {evex} vpermq zmm0{k1}, zmm0, zmm0
evex_24366:
  {evex} vpermq zmm31{k1}, zmm31, zmm31
evex_24367:
  {evex} vpermq zmm17{k1}, zmm17, zmm2
evex_24368:
  {evex} vpermq zmm17{k1}, zmm2, zmm17
evex_24369:
  {evex} vpermq zmm2{k1}, zmm17, zmm17
evex_24370:
  {evex} vpermps ymm0{k1}, ymm0, ymm0
evex_24371:
  {evex} vpermps ymm31{k1}, ymm31, ymm31
evex_24372:
  {evex} vpermps ymm17{k1}, ymm17, ymm2
evex_24373:
  {evex} vpermps ymm17{k1}, ymm2, ymm17
evex_24374:
  {evex} vpermps ymm2{k1}, ymm17, ymm17
evex_24375:
  {evex} vpermps zmm0{k1}, zmm0, zmm0
evex_24376:
  {evex} vpermps zmm31{k1}, zmm31, zmm31
evex_24377:
  {evex} vpermps zmm17{k1}, zmm17, zmm2
evex_24378:
  {evex} vpermps zmm17{k1}, zmm2, zmm17
evex_24379:
  {evex} vpermps zmm2{k1}, zmm17, zmm17
evex_24380:
  {evex} vpermpd ymm0{k1}, ymm0, ymm0
evex_24381:
  {evex} vpermpd ymm31{k1}, ymm31, ymm31
evex_24382:
  {evex} vpermpd ymm17{k1}, ymm17, ymm2
evex_24383:
  {evex} vpermpd ymm17{k1}, ymm2, ymm17
evex_24384:
  {evex} vpermpd ymm2{k1}, ymm17, ymm17
evex_24385:
  {evex} vpermpd zmm0{k1}, zmm0, zmm0
evex_24386:
  {evex} vpermpd zmm31{k1}, zmm31, zmm31
evex_24387:
  {evex} vpermpd zmm17{k1}, zmm17, zmm2
evex_24388:
  {evex} vpermpd zmm17{k1}, zmm2, zmm17
evex_24389:
  {evex} vpermpd zmm2{k1}, zmm17, zmm17
evex_24390:
  {evex} vpermilps xmm0{k1}, xmm0, xmm0
evex_24391:
  {evex} vpermilps xmm31{k1}, xmm31, xmm31
evex_24392:
  {evex} vpermilps xmm17{k1}, xmm17, xmm2
evex_24393:
  {evex} vpermilps xmm17{k1}, xmm2, xmm17
evex_24394:
  {evex} vpermilps xmm2{k1}, xmm17, xmm17
evex_24395:
  {evex} vpermilps ymm0{k1}, ymm0, ymm0
evex_24396:
  {evex} vpermilps ymm31{k1}, ymm31, ymm31
evex_24397:
  {evex} vpermilps ymm17{k1}, ymm17, ymm2
evex_24398:
  {evex} vpermilps ymm17{k1}, ymm2, ymm17
evex_24399:
  {evex} vpermilps ymm2{k1}, ymm17, ymm17
evex_24400:
  {evex} vpermilps zmm0{k1}, zmm0, zmm0
evex_24401:
  {evex} vpermilps zmm31{k1}, zmm31, zmm31
evex_24402:
  {evex} vpermilps zmm17{k1}, zmm17, zmm2
evex_24403:
  {evex} vpermilps zmm17{k1}, zmm2, zmm17
evex_24404:
  {evex} vpermilps zmm2{k1}, zmm17, zmm17
evex_24405:
  {evex} vpermilpd xmm0{k1}, xmm0, xmm0
evex_24406:
  {evex} vpermilpd xmm31{k1}, xmm31, xmm31
evex_24407:
  {evex} vpermilpd xmm17{k1}, xmm17, xmm2
evex_24408:
  {evex} vpermilpd xmm17{k1}, xmm2, xmm17
evex_24409:
  {evex} vpermilpd xmm2{k1}, xmm17, xmm17
evex_24410:
  {evex} vpermilpd ymm0{k1}, ymm0, ymm0
evex_24411:
  {evex} vpermilpd ymm31{k1}, ymm31, ymm31
evex_24412:
  {evex} vpermilpd ymm17{k1}, ymm17, ymm2
evex_24413:
  {evex} vpermilpd ymm17{k1}, ymm2, ymm17
evex_24414:
  {evex} vpermilpd ymm2{k1}, ymm17, ymm17
evex_24415:
  {evex} vpermilpd zmm0{k1}, zmm0, zmm0
evex_24416:
  {evex} vpermilpd zmm31{k1}, zmm31, zmm31
evex_24417:
  {evex} vpermilpd zmm17{k1}, zmm17, zmm2
evex_24418:
  {evex} vpermilpd zmm17{k1}, zmm2, zmm17
evex_24419:
  {evex} vpermilpd zmm2{k1}, zmm17, zmm17
evex_24420:
  {evex} vunpcklps xmm0{k1}, xmm0, xmm0
evex_24421:
  {evex} vunpcklps xmm31{k1}, xmm31, xmm31
evex_24422:
  {evex} vunpcklps xmm17{k1}, xmm17, xmm2
evex_24423:
  {evex} vunpcklps xmm17{k1}, xmm2, xmm17
evex_24424:
  {evex} vunpcklps xmm2{k1}, xmm17, xmm17
evex_24425:
  {evex} vunpcklps ymm0{k1}, ymm0, ymm0
evex_24426:
  {evex} vunpcklps ymm31{k1}, ymm31, ymm31
evex_24427:
  {evex} vunpcklps ymm17{k1}, ymm17, ymm2
evex_24428:
  {evex} vunpcklps ymm17{k1}, ymm2, ymm17
evex_24429:
  {evex} vunpcklps ymm2{k1}, ymm17, ymm17
evex_24430:
  {evex} vunpcklps zmm0{k1}, zmm0, zmm0
evex_24431:
  {evex} vunpcklps zmm31{k1}, zmm31, zmm31
evex_24432:
  {evex} vunpcklps zmm17{k1}, zmm17, zmm2
evex_24433:
  {evex} vunpcklps zmm17{k1}, zmm2, zmm17
evex_24434:
  {evex} vunpcklps zmm2{k1}, zmm17, zmm17
evex_24435:
  {evex} vunpcklpd xmm0{k1}, xmm0, xmm0
evex_24436:
  {evex} vunpcklpd xmm31{k1}, xmm31, xmm31
evex_24437:
  {evex} vunpcklpd xmm17{k1}, xmm17, xmm2
evex_24438:
  {evex} vunpcklpd xmm17{k1}, xmm2, xmm17
evex_24439:
  {evex} vunpcklpd xmm2{k1}, xmm17, xmm17
evex_24440:
  {evex} vunpcklpd ymm0{k1}, ymm0, ymm0
evex_24441:
  {evex} vunpcklpd ymm31{k1}, ymm31, ymm31
evex_24442:
  {evex} vunpcklpd ymm17{k1}, ymm17, ymm2
evex_24443:
  {evex} vunpcklpd ymm17{k1}, ymm2, ymm17
evex_24444:
  {evex} vunpcklpd ymm2{k1}, ymm17, ymm17
evex_24445:
  {evex} vunpcklpd zmm0{k1}, zmm0, zmm0
evex_24446:
  {evex} vunpcklpd zmm31{k1}, zmm31, zmm31
evex_24447:
  {evex} vunpcklpd zmm17{k1}, zmm17, zmm2
evex_24448:
  {evex} vunpcklpd zmm17{k1}, zmm2, zmm17
evex_24449:
  {evex} vunpcklpd zmm2{k1}, zmm17, zmm17
evex_24450:
  {evex} vunpckhps xmm0{k1}, xmm0, xmm0
evex_24451:
  {evex} vunpckhps xmm31{k1}, xmm31, xmm31
evex_24452:
  {evex} vunpckhps xmm17{k1}, xmm17, xmm2
evex_24453:
  {evex} vunpckhps xmm17{k1}, xmm2, xmm17
evex_24454:
  {evex} vunpckhps xmm2{k1}, xmm17, xmm17
evex_24455:
  {evex} vunpckhps ymm0{k1}, ymm0, ymm0
evex_24456:
  {evex} vunpckhps ymm31{k1}, ymm31, ymm31
evex_24457:
  {evex} vunpckhps ymm17{k1}, ymm17, ymm2
evex_24458:
  {evex} vunpckhps ymm17{k1}, ymm2, ymm17
evex_24459:
  {evex} vunpckhps ymm2{k1}, ymm17, ymm17
evex_24460:
  {evex} vunpckhps zmm0{k1}, zmm0, zmm0
evex_24461:
  {evex} vunpckhps zmm31{k1}, zmm31, zmm31
evex_24462:
  {evex} vunpckhps zmm17{k1}, zmm17, zmm2
evex_24463:
  {evex} vunpckhps zmm17{k1}, zmm2, zmm17
evex_24464:
  {evex} vunpckhps zmm2{k1}, zmm17, zmm17
evex_24465:
  {evex} vunpckhpd xmm0{k1}, xmm0, xmm0
evex_24466:
  {evex} vunpckhpd xmm31{k1}, xmm31, xmm31
evex_24467:
  {evex} vunpckhpd xmm17{k1}, xmm17, xmm2
evex_24468:
  {evex} vunpckhpd xmm17{k1}, xmm2, xmm17
evex_24469:
  {evex} vunpckhpd xmm2{k1}, xmm17, xmm17
evex_24470:
  {evex} vunpckhpd ymm0{k1}, ymm0, ymm0
evex_24471:
  {evex} vunpckhpd ymm31{k1}, ymm31, ymm31
evex_24472:
  {evex} vunpckhpd ymm17{k1}, ymm17, ymm2
evex_24473:
  {evex} vunpckhpd ymm17{k1}, ymm2, ymm17
evex_24474:
  {evex} vunpckhpd ymm2{k1}, ymm17, ymm17
evex_24475:
  {evex} vunpckhpd zmm0{k1}, zmm0, zmm0
evex_24476:
  {evex} vunpckhpd zmm31{k1}, zmm31, zmm31
evex_24477:
  {evex} vunpckhpd zmm17{k1}, zmm17, zmm2
evex_24478:
  {evex} vunpckhpd zmm17{k1}, zmm2, zmm17
evex_24479:
  {evex} vunpckhpd zmm2{k1}, zmm17, zmm17
evex_24480:
  {evex} vpunpckldq xmm0{k1}, xmm0, xmm0
evex_24481:
  {evex} vpunpckldq xmm31{k1}, xmm31, xmm31
evex_24482:
  {evex} vpunpckldq xmm17{k1}, xmm17, xmm2
evex_24483:
  {evex} vpunpckldq xmm17{k1}, xmm2, xmm17
evex_24484:
  {evex} vpunpckldq xmm2{k1}, xmm17, xmm17
evex_24485:
  {evex} vpunpckldq ymm0{k1}, ymm0, ymm0
evex_24486:
  {evex} vpunpckldq ymm31{k1}, ymm31, ymm31
evex_24487:
  {evex} vpunpckldq ymm17{k1}, ymm17, ymm2
evex_24488:
  {evex} vpunpckldq ymm17{k1}, ymm2, ymm17
evex_24489:
  {evex} vpunpckldq ymm2{k1}, ymm17, ymm17
evex_24490:
  {evex} vpunpckldq zmm0{k1}, zmm0, zmm0
evex_24491:
  {evex} vpunpckldq zmm31{k1}, zmm31, zmm31
evex_24492:
  {evex} vpunpckldq zmm17{k1}, zmm17, zmm2
evex_24493:
  {evex} vpunpckldq zmm17{k1}, zmm2, zmm17
evex_24494:
  {evex} vpunpckldq zmm2{k1}, zmm17, zmm17
evex_24495:
  {evex} vpunpcklqdq xmm0{k1}, xmm0, xmm0
evex_24496:
  {evex} vpunpcklqdq xmm31{k1}, xmm31, xmm31
evex_24497:
  {evex} vpunpcklqdq xmm17{k1}, xmm17, xmm2
evex_24498:
  {evex} vpunpcklqdq xmm17{k1}, xmm2, xmm17
evex_24499:
  {evex} vpunpcklqdq xmm2{k1}, xmm17, xmm17
evex_24500:
  {evex} vpunpcklqdq ymm0{k1}, ymm0, ymm0
evex_24501:
  {evex} vpunpcklqdq ymm31{k1}, ymm31, ymm31
evex_24502:
  {evex} vpunpcklqdq ymm17{k1}, ymm17, ymm2
evex_24503:
  {evex} vpunpcklqdq ymm17{k1}, ymm2, ymm17
evex_24504:
  {evex} vpunpcklqdq ymm2{k1}, ymm17, ymm17
evex_24505:
  {evex} vpunpcklqdq zmm0{k1}, zmm0, zmm0
evex_24506:
  {evex} vpunpcklqdq zmm31{k1}, zmm31, zmm31
evex_24507:
  {evex} vpunpcklqdq zmm17{k1}, zmm17, zmm2
evex_24508:
  {evex} vpunpcklqdq zmm17{k1}, zmm2, zmm17
evex_24509:
  {evex} vpunpcklqdq zmm2{k1}, zmm17, zmm17
evex_24510:
  {evex} vpunpckhdq xmm0{k1}, xmm0, xmm0
evex_24511:
  {evex} vpunpckhdq xmm31{k1}, xmm31, xmm31
evex_24512:
  {evex} vpunpckhdq xmm17{k1}, xmm17, xmm2
evex_24513:
  {evex} vpunpckhdq xmm17{k1}, xmm2, xmm17
evex_24514:
  {evex} vpunpckhdq xmm2{k1}, xmm17, xmm17
evex_24515:
  {evex} vpunpckhdq ymm0{k1}, ymm0, ymm0
evex_24516:
  {evex} vpunpckhdq ymm31{k1}, ymm31, ymm31
evex_24517:
  {evex} vpunpckhdq ymm17{k1}, ymm17, ymm2
evex_24518:
  {evex} vpunpckhdq ymm17{k1}, ymm2, ymm17
evex_24519:
  {evex} vpunpckhdq ymm2{k1}, ymm17, ymm17
evex_24520:
  {evex} vpunpckhdq zmm0{k1}, zmm0, zmm0
evex_24521:
  {evex} vpunpckhdq zmm31{k1}, zmm31, zmm31
evex_24522:
  {evex} vpunpckhdq zmm17{k1}, zmm17, zmm2
evex_24523:
  {evex} vpunpckhdq zmm17{k1}, zmm2, zmm17
evex_24524:
  {evex} vpunpckhdq zmm2{k1}, zmm17, zmm17
evex_24525:
  {evex} vpunpckhqdq xmm0{k1}, xmm0, xmm0
evex_24526:
  {evex} vpunpckhqdq xmm31{k1}, xmm31, xmm31
evex_24527:
  {evex} vpunpckhqdq xmm17{k1}, xmm17, xmm2
evex_24528:
  {evex} vpunpckhqdq xmm17{k1}, xmm2, xmm17
evex_24529:
  {evex} vpunpckhqdq xmm2{k1}, xmm17, xmm17
evex_24530:
  {evex} vpunpckhqdq ymm0{k1}, ymm0, ymm0
evex_24531:
  {evex} vpunpckhqdq ymm31{k1}, ymm31, ymm31
evex_24532:
  {evex} vpunpckhqdq ymm17{k1}, ymm17, ymm2
evex_24533:
  {evex} vpunpckhqdq ymm17{k1}, ymm2, ymm17
evex_24534:
  {evex} vpunpckhqdq ymm2{k1}, ymm17, ymm17
evex_24535:
  {evex} vpunpckhqdq zmm0{k1}, zmm0, zmm0
evex_24536:
  {evex} vpunpckhqdq zmm31{k1}, zmm31, zmm31
evex_24537:
  {evex} vpunpckhqdq zmm17{k1}, zmm17, zmm2
evex_24538:
  {evex} vpunpckhqdq zmm17{k1}, zmm2, zmm17
evex_24539:
  {evex} vpunpckhqdq zmm2{k1}, zmm17, zmm17
