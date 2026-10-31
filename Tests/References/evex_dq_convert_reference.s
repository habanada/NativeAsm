.intel_syntax noprefix
.text
evex_30842:
  {evex} vcvtqq2pd xmm17, xmm31
evex_30843:
  {evex} vcvtqq2pd xmm17{k1}, xmm31
evex_30844:
  {evex} vcvtqq2pd xmm17{k7}{z}, xmm31
evex_30845:
  {evex} vcvtqq2pd xmm17, xmmword ptr [r13+r12*4+64]
evex_30846:
  {evex} vcvtqq2pd xmm17{k1}, xmmword ptr [r13+r12*4+64]
evex_30847:
  {evex} vcvtqq2pd xmm17{k7}{z}, xmmword ptr [r13+r12*4+64]
evex_30848:
  {evex} vcvtqq2pd xmm17, qword ptr [r13+r12*4+64]{1to2}
evex_30849:
  {evex} vcvtqq2pd xmm17{k1}, qword ptr [r13+r12*4+64]{1to2}
evex_30850:
  {evex} vcvtqq2pd xmm17{k7}{z}, qword ptr [r13+r12*4+64]{1to2}
evex_30851:
  {evex} vcvtqq2pd ymm17, ymm31
evex_30852:
  {evex} vcvtqq2pd ymm17{k1}, ymm31
evex_30853:
  {evex} vcvtqq2pd ymm17{k7}{z}, ymm31
evex_30854:
  {evex} vcvtqq2pd ymm17, ymmword ptr [r13+r12*4+64]
evex_30855:
  {evex} vcvtqq2pd ymm17{k1}, ymmword ptr [r13+r12*4+64]
evex_30856:
  {evex} vcvtqq2pd ymm17{k7}{z}, ymmword ptr [r13+r12*4+64]
evex_30857:
  {evex} vcvtqq2pd ymm17, qword ptr [r13+r12*4+64]{1to4}
evex_30858:
  {evex} vcvtqq2pd ymm17{k1}, qword ptr [r13+r12*4+64]{1to4}
evex_30859:
  {evex} vcvtqq2pd ymm17{k7}{z}, qword ptr [r13+r12*4+64]{1to4}
evex_30860:
  {evex} vcvtqq2pd zmm17, zmm31
evex_30861:
  {evex} vcvtqq2pd zmm17{k1}, zmm31
evex_30862:
  {evex} vcvtqq2pd zmm17{k7}{z}, zmm31
evex_30863:
  {evex} vcvtqq2pd zmm17, zmmword ptr [r13+r12*4+64]
evex_30864:
  {evex} vcvtqq2pd zmm17{k1}, zmmword ptr [r13+r12*4+64]
evex_30865:
  {evex} vcvtqq2pd zmm17{k7}{z}, zmmword ptr [r13+r12*4+64]
evex_30866:
  {evex} vcvtqq2pd zmm17, qword ptr [r13+r12*4+64]{1to8}
evex_30867:
  {evex} vcvtqq2pd zmm17{k1}, qword ptr [r13+r12*4+64]{1to8}
evex_30868:
  {evex} vcvtqq2pd zmm17{k7}{z}, qword ptr [r13+r12*4+64]{1to8}
evex_30869:
  {evex} vcvtqq2ps xmm17, xmm31
evex_30870:
  {evex} vcvtqq2ps xmm17{k1}, xmm31
evex_30871:
  {evex} vcvtqq2ps xmm17{k7}{z}, xmm31
evex_30872:
  {evex} vcvtqq2ps xmm17, xmmword ptr [r13+r12*4+64]
evex_30873:
  {evex} vcvtqq2ps xmm17{k1}, xmmword ptr [r13+r12*4+64]
evex_30874:
  {evex} vcvtqq2ps xmm17{k7}{z}, xmmword ptr [r13+r12*4+64]
evex_30875:
  {evex} vcvtqq2ps xmm17, qword ptr [r13+r12*4+64]{1to2}
evex_30876:
  {evex} vcvtqq2ps xmm17{k1}, qword ptr [r13+r12*4+64]{1to2}
evex_30877:
  {evex} vcvtqq2ps xmm17{k7}{z}, qword ptr [r13+r12*4+64]{1to2}
evex_30878:
  {evex} vcvtqq2ps xmm17, ymm31
evex_30879:
  {evex} vcvtqq2ps xmm17{k1}, ymm31
evex_30880:
  {evex} vcvtqq2ps xmm17{k7}{z}, ymm31
evex_30881:
  {evex} vcvtqq2ps xmm17, ymmword ptr [r13+r12*4+64]
evex_30882:
  {evex} vcvtqq2ps xmm17{k1}, ymmword ptr [r13+r12*4+64]
evex_30883:
  {evex} vcvtqq2ps xmm17{k7}{z}, ymmword ptr [r13+r12*4+64]
evex_30884:
  {evex} vcvtqq2ps xmm17, qword ptr [r13+r12*4+64]{1to4}
evex_30885:
  {evex} vcvtqq2ps xmm17{k1}, qword ptr [r13+r12*4+64]{1to4}
evex_30886:
  {evex} vcvtqq2ps xmm17{k7}{z}, qword ptr [r13+r12*4+64]{1to4}
evex_30887:
  {evex} vcvtqq2ps ymm17, zmm31
evex_30888:
  {evex} vcvtqq2ps ymm17{k1}, zmm31
evex_30889:
  {evex} vcvtqq2ps ymm17{k7}{z}, zmm31
evex_30890:
  {evex} vcvtqq2ps ymm17, zmmword ptr [r13+r12*4+64]
evex_30891:
  {evex} vcvtqq2ps ymm17{k1}, zmmword ptr [r13+r12*4+64]
evex_30892:
  {evex} vcvtqq2ps ymm17{k7}{z}, zmmword ptr [r13+r12*4+64]
evex_30893:
  {evex} vcvtqq2ps ymm17, qword ptr [r13+r12*4+64]{1to8}
evex_30894:
  {evex} vcvtqq2ps ymm17{k1}, qword ptr [r13+r12*4+64]{1to8}
evex_30895:
  {evex} vcvtqq2ps ymm17{k7}{z}, qword ptr [r13+r12*4+64]{1to8}
evex_30896:
  {evex} vcvtuqq2pd xmm17, xmm31
evex_30897:
  {evex} vcvtuqq2pd xmm17{k1}, xmm31
evex_30898:
  {evex} vcvtuqq2pd xmm17{k7}{z}, xmm31
evex_30899:
  {evex} vcvtuqq2pd xmm17, xmmword ptr [r13+r12*4+64]
evex_30900:
  {evex} vcvtuqq2pd xmm17{k1}, xmmword ptr [r13+r12*4+64]
evex_30901:
  {evex} vcvtuqq2pd xmm17{k7}{z}, xmmword ptr [r13+r12*4+64]
evex_30902:
  {evex} vcvtuqq2pd xmm17, qword ptr [r13+r12*4+64]{1to2}
evex_30903:
  {evex} vcvtuqq2pd xmm17{k1}, qword ptr [r13+r12*4+64]{1to2}
evex_30904:
  {evex} vcvtuqq2pd xmm17{k7}{z}, qword ptr [r13+r12*4+64]{1to2}
evex_30905:
  {evex} vcvtuqq2pd ymm17, ymm31
evex_30906:
  {evex} vcvtuqq2pd ymm17{k1}, ymm31
evex_30907:
  {evex} vcvtuqq2pd ymm17{k7}{z}, ymm31
evex_30908:
  {evex} vcvtuqq2pd ymm17, ymmword ptr [r13+r12*4+64]
evex_30909:
  {evex} vcvtuqq2pd ymm17{k1}, ymmword ptr [r13+r12*4+64]
evex_30910:
  {evex} vcvtuqq2pd ymm17{k7}{z}, ymmword ptr [r13+r12*4+64]
evex_30911:
  {evex} vcvtuqq2pd ymm17, qword ptr [r13+r12*4+64]{1to4}
evex_30912:
  {evex} vcvtuqq2pd ymm17{k1}, qword ptr [r13+r12*4+64]{1to4}
evex_30913:
  {evex} vcvtuqq2pd ymm17{k7}{z}, qword ptr [r13+r12*4+64]{1to4}
evex_30914:
  {evex} vcvtuqq2pd zmm17, zmm31
evex_30915:
  {evex} vcvtuqq2pd zmm17{k1}, zmm31
evex_30916:
  {evex} vcvtuqq2pd zmm17{k7}{z}, zmm31
evex_30917:
  {evex} vcvtuqq2pd zmm17, zmmword ptr [r13+r12*4+64]
evex_30918:
  {evex} vcvtuqq2pd zmm17{k1}, zmmword ptr [r13+r12*4+64]
evex_30919:
  {evex} vcvtuqq2pd zmm17{k7}{z}, zmmword ptr [r13+r12*4+64]
evex_30920:
  {evex} vcvtuqq2pd zmm17, qword ptr [r13+r12*4+64]{1to8}
evex_30921:
  {evex} vcvtuqq2pd zmm17{k1}, qword ptr [r13+r12*4+64]{1to8}
evex_30922:
  {evex} vcvtuqq2pd zmm17{k7}{z}, qword ptr [r13+r12*4+64]{1to8}
evex_30923:
  {evex} vcvtuqq2ps xmm17, xmm31
evex_30924:
  {evex} vcvtuqq2ps xmm17{k1}, xmm31
evex_30925:
  {evex} vcvtuqq2ps xmm17{k7}{z}, xmm31
evex_30926:
  {evex} vcvtuqq2ps xmm17, xmmword ptr [r13+r12*4+64]
evex_30927:
  {evex} vcvtuqq2ps xmm17{k1}, xmmword ptr [r13+r12*4+64]
evex_30928:
  {evex} vcvtuqq2ps xmm17{k7}{z}, xmmword ptr [r13+r12*4+64]
evex_30929:
  {evex} vcvtuqq2ps xmm17, qword ptr [r13+r12*4+64]{1to2}
evex_30930:
  {evex} vcvtuqq2ps xmm17{k1}, qword ptr [r13+r12*4+64]{1to2}
evex_30931:
  {evex} vcvtuqq2ps xmm17{k7}{z}, qword ptr [r13+r12*4+64]{1to2}
evex_30932:
  {evex} vcvtuqq2ps xmm17, ymm31
evex_30933:
  {evex} vcvtuqq2ps xmm17{k1}, ymm31
evex_30934:
  {evex} vcvtuqq2ps xmm17{k7}{z}, ymm31
evex_30935:
  {evex} vcvtuqq2ps xmm17, ymmword ptr [r13+r12*4+64]
evex_30936:
  {evex} vcvtuqq2ps xmm17{k1}, ymmword ptr [r13+r12*4+64]
evex_30937:
  {evex} vcvtuqq2ps xmm17{k7}{z}, ymmword ptr [r13+r12*4+64]
evex_30938:
  {evex} vcvtuqq2ps xmm17, qword ptr [r13+r12*4+64]{1to4}
evex_30939:
  {evex} vcvtuqq2ps xmm17{k1}, qword ptr [r13+r12*4+64]{1to4}
evex_30940:
  {evex} vcvtuqq2ps xmm17{k7}{z}, qword ptr [r13+r12*4+64]{1to4}
evex_30941:
  {evex} vcvtuqq2ps ymm17, zmm31
evex_30942:
  {evex} vcvtuqq2ps ymm17{k1}, zmm31
evex_30943:
  {evex} vcvtuqq2ps ymm17{k7}{z}, zmm31
evex_30944:
  {evex} vcvtuqq2ps ymm17, zmmword ptr [r13+r12*4+64]
evex_30945:
  {evex} vcvtuqq2ps ymm17{k1}, zmmword ptr [r13+r12*4+64]
evex_30946:
  {evex} vcvtuqq2ps ymm17{k7}{z}, zmmword ptr [r13+r12*4+64]
evex_30947:
  {evex} vcvtuqq2ps ymm17, qword ptr [r13+r12*4+64]{1to8}
evex_30948:
  {evex} vcvtuqq2ps ymm17{k1}, qword ptr [r13+r12*4+64]{1to8}
evex_30949:
  {evex} vcvtuqq2ps ymm17{k7}{z}, qword ptr [r13+r12*4+64]{1to8}
evex_30950:
  {evex} vcvtpd2qq xmm17, xmm31
evex_30951:
  {evex} vcvtpd2qq xmm17{k1}, xmm31
evex_30952:
  {evex} vcvtpd2qq xmm17{k7}{z}, xmm31
evex_30953:
  {evex} vcvtpd2qq xmm17, xmmword ptr [r13+r12*4+64]
evex_30954:
  {evex} vcvtpd2qq xmm17{k1}, xmmword ptr [r13+r12*4+64]
evex_30955:
  {evex} vcvtpd2qq xmm17{k7}{z}, xmmword ptr [r13+r12*4+64]
evex_30956:
  {evex} vcvtpd2qq xmm17, qword ptr [r13+r12*4+64]{1to2}
evex_30957:
  {evex} vcvtpd2qq xmm17{k1}, qword ptr [r13+r12*4+64]{1to2}
evex_30958:
  {evex} vcvtpd2qq xmm17{k7}{z}, qword ptr [r13+r12*4+64]{1to2}
evex_30959:
  {evex} vcvtpd2qq ymm17, ymm31
evex_30960:
  {evex} vcvtpd2qq ymm17{k1}, ymm31
evex_30961:
  {evex} vcvtpd2qq ymm17{k7}{z}, ymm31
evex_30962:
  {evex} vcvtpd2qq ymm17, ymmword ptr [r13+r12*4+64]
evex_30963:
  {evex} vcvtpd2qq ymm17{k1}, ymmword ptr [r13+r12*4+64]
evex_30964:
  {evex} vcvtpd2qq ymm17{k7}{z}, ymmword ptr [r13+r12*4+64]
evex_30965:
  {evex} vcvtpd2qq ymm17, qword ptr [r13+r12*4+64]{1to4}
evex_30966:
  {evex} vcvtpd2qq ymm17{k1}, qword ptr [r13+r12*4+64]{1to4}
evex_30967:
  {evex} vcvtpd2qq ymm17{k7}{z}, qword ptr [r13+r12*4+64]{1to4}
evex_30968:
  {evex} vcvtpd2qq zmm17, zmm31
evex_30969:
  {evex} vcvtpd2qq zmm17{k1}, zmm31
evex_30970:
  {evex} vcvtpd2qq zmm17{k7}{z}, zmm31
evex_30971:
  {evex} vcvtpd2qq zmm17, zmmword ptr [r13+r12*4+64]
evex_30972:
  {evex} vcvtpd2qq zmm17{k1}, zmmword ptr [r13+r12*4+64]
evex_30973:
  {evex} vcvtpd2qq zmm17{k7}{z}, zmmword ptr [r13+r12*4+64]
evex_30974:
  {evex} vcvtpd2qq zmm17, qword ptr [r13+r12*4+64]{1to8}
evex_30975:
  {evex} vcvtpd2qq zmm17{k1}, qword ptr [r13+r12*4+64]{1to8}
evex_30976:
  {evex} vcvtpd2qq zmm17{k7}{z}, qword ptr [r13+r12*4+64]{1to8}
evex_30977:
  {evex} vcvtpd2uqq xmm17, xmm31
evex_30978:
  {evex} vcvtpd2uqq xmm17{k1}, xmm31
evex_30979:
  {evex} vcvtpd2uqq xmm17{k7}{z}, xmm31
evex_30980:
  {evex} vcvtpd2uqq xmm17, xmmword ptr [r13+r12*4+64]
evex_30981:
  {evex} vcvtpd2uqq xmm17{k1}, xmmword ptr [r13+r12*4+64]
evex_30982:
  {evex} vcvtpd2uqq xmm17{k7}{z}, xmmword ptr [r13+r12*4+64]
evex_30983:
  {evex} vcvtpd2uqq xmm17, qword ptr [r13+r12*4+64]{1to2}
evex_30984:
  {evex} vcvtpd2uqq xmm17{k1}, qword ptr [r13+r12*4+64]{1to2}
evex_30985:
  {evex} vcvtpd2uqq xmm17{k7}{z}, qword ptr [r13+r12*4+64]{1to2}
evex_30986:
  {evex} vcvtpd2uqq ymm17, ymm31
evex_30987:
  {evex} vcvtpd2uqq ymm17{k1}, ymm31
evex_30988:
  {evex} vcvtpd2uqq ymm17{k7}{z}, ymm31
evex_30989:
  {evex} vcvtpd2uqq ymm17, ymmword ptr [r13+r12*4+64]
evex_30990:
  {evex} vcvtpd2uqq ymm17{k1}, ymmword ptr [r13+r12*4+64]
evex_30991:
  {evex} vcvtpd2uqq ymm17{k7}{z}, ymmword ptr [r13+r12*4+64]
evex_30992:
  {evex} vcvtpd2uqq ymm17, qword ptr [r13+r12*4+64]{1to4}
evex_30993:
  {evex} vcvtpd2uqq ymm17{k1}, qword ptr [r13+r12*4+64]{1to4}
evex_30994:
  {evex} vcvtpd2uqq ymm17{k7}{z}, qword ptr [r13+r12*4+64]{1to4}
evex_30995:
  {evex} vcvtpd2uqq zmm17, zmm31
evex_30996:
  {evex} vcvtpd2uqq zmm17{k1}, zmm31
evex_30997:
  {evex} vcvtpd2uqq zmm17{k7}{z}, zmm31
evex_30998:
  {evex} vcvtpd2uqq zmm17, zmmword ptr [r13+r12*4+64]
evex_30999:
  {evex} vcvtpd2uqq zmm17{k1}, zmmword ptr [r13+r12*4+64]
evex_31000:
  {evex} vcvtpd2uqq zmm17{k7}{z}, zmmword ptr [r13+r12*4+64]
evex_31001:
  {evex} vcvtpd2uqq zmm17, qword ptr [r13+r12*4+64]{1to8}
evex_31002:
  {evex} vcvtpd2uqq zmm17{k1}, qword ptr [r13+r12*4+64]{1to8}
evex_31003:
  {evex} vcvtpd2uqq zmm17{k7}{z}, qword ptr [r13+r12*4+64]{1to8}
evex_31004:
  {evex} vcvttpd2qq xmm17, xmm31
evex_31005:
  {evex} vcvttpd2qq xmm17{k1}, xmm31
evex_31006:
  {evex} vcvttpd2qq xmm17{k7}{z}, xmm31
evex_31007:
  {evex} vcvttpd2qq xmm17, xmmword ptr [r13+r12*4+64]
evex_31008:
  {evex} vcvttpd2qq xmm17{k1}, xmmword ptr [r13+r12*4+64]
evex_31009:
  {evex} vcvttpd2qq xmm17{k7}{z}, xmmword ptr [r13+r12*4+64]
evex_31010:
  {evex} vcvttpd2qq xmm17, qword ptr [r13+r12*4+64]{1to2}
evex_31011:
  {evex} vcvttpd2qq xmm17{k1}, qword ptr [r13+r12*4+64]{1to2}
evex_31012:
  {evex} vcvttpd2qq xmm17{k7}{z}, qword ptr [r13+r12*4+64]{1to2}
evex_31013:
  {evex} vcvttpd2qq ymm17, ymm31
evex_31014:
  {evex} vcvttpd2qq ymm17{k1}, ymm31
evex_31015:
  {evex} vcvttpd2qq ymm17{k7}{z}, ymm31
evex_31016:
  {evex} vcvttpd2qq ymm17, ymmword ptr [r13+r12*4+64]
evex_31017:
  {evex} vcvttpd2qq ymm17{k1}, ymmword ptr [r13+r12*4+64]
evex_31018:
  {evex} vcvttpd2qq ymm17{k7}{z}, ymmword ptr [r13+r12*4+64]
evex_31019:
  {evex} vcvttpd2qq ymm17, qword ptr [r13+r12*4+64]{1to4}
evex_31020:
  {evex} vcvttpd2qq ymm17{k1}, qword ptr [r13+r12*4+64]{1to4}
evex_31021:
  {evex} vcvttpd2qq ymm17{k7}{z}, qword ptr [r13+r12*4+64]{1to4}
evex_31022:
  {evex} vcvttpd2qq zmm17, zmm31
evex_31023:
  {evex} vcvttpd2qq zmm17{k1}, zmm31
evex_31024:
  {evex} vcvttpd2qq zmm17{k7}{z}, zmm31
evex_31025:
  {evex} vcvttpd2qq zmm17, zmmword ptr [r13+r12*4+64]
evex_31026:
  {evex} vcvttpd2qq zmm17{k1}, zmmword ptr [r13+r12*4+64]
evex_31027:
  {evex} vcvttpd2qq zmm17{k7}{z}, zmmword ptr [r13+r12*4+64]
evex_31028:
  {evex} vcvttpd2qq zmm17, qword ptr [r13+r12*4+64]{1to8}
evex_31029:
  {evex} vcvttpd2qq zmm17{k1}, qword ptr [r13+r12*4+64]{1to8}
evex_31030:
  {evex} vcvttpd2qq zmm17{k7}{z}, qword ptr [r13+r12*4+64]{1to8}
evex_31031:
  {evex} vcvttpd2uqq xmm17, xmm31
evex_31032:
  {evex} vcvttpd2uqq xmm17{k1}, xmm31
evex_31033:
  {evex} vcvttpd2uqq xmm17{k7}{z}, xmm31
evex_31034:
  {evex} vcvttpd2uqq xmm17, xmmword ptr [r13+r12*4+64]
evex_31035:
  {evex} vcvttpd2uqq xmm17{k1}, xmmword ptr [r13+r12*4+64]
evex_31036:
  {evex} vcvttpd2uqq xmm17{k7}{z}, xmmword ptr [r13+r12*4+64]
evex_31037:
  {evex} vcvttpd2uqq xmm17, qword ptr [r13+r12*4+64]{1to2}
evex_31038:
  {evex} vcvttpd2uqq xmm17{k1}, qword ptr [r13+r12*4+64]{1to2}
evex_31039:
  {evex} vcvttpd2uqq xmm17{k7}{z}, qword ptr [r13+r12*4+64]{1to2}
evex_31040:
  {evex} vcvttpd2uqq ymm17, ymm31
evex_31041:
  {evex} vcvttpd2uqq ymm17{k1}, ymm31
evex_31042:
  {evex} vcvttpd2uqq ymm17{k7}{z}, ymm31
evex_31043:
  {evex} vcvttpd2uqq ymm17, ymmword ptr [r13+r12*4+64]
evex_31044:
  {evex} vcvttpd2uqq ymm17{k1}, ymmword ptr [r13+r12*4+64]
evex_31045:
  {evex} vcvttpd2uqq ymm17{k7}{z}, ymmword ptr [r13+r12*4+64]
evex_31046:
  {evex} vcvttpd2uqq ymm17, qword ptr [r13+r12*4+64]{1to4}
evex_31047:
  {evex} vcvttpd2uqq ymm17{k1}, qword ptr [r13+r12*4+64]{1to4}
evex_31048:
  {evex} vcvttpd2uqq ymm17{k7}{z}, qword ptr [r13+r12*4+64]{1to4}
evex_31049:
  {evex} vcvttpd2uqq zmm17, zmm31
evex_31050:
  {evex} vcvttpd2uqq zmm17{k1}, zmm31
evex_31051:
  {evex} vcvttpd2uqq zmm17{k7}{z}, zmm31
evex_31052:
  {evex} vcvttpd2uqq zmm17, zmmword ptr [r13+r12*4+64]
evex_31053:
  {evex} vcvttpd2uqq zmm17{k1}, zmmword ptr [r13+r12*4+64]
evex_31054:
  {evex} vcvttpd2uqq zmm17{k7}{z}, zmmword ptr [r13+r12*4+64]
evex_31055:
  {evex} vcvttpd2uqq zmm17, qword ptr [r13+r12*4+64]{1to8}
evex_31056:
  {evex} vcvttpd2uqq zmm17{k1}, qword ptr [r13+r12*4+64]{1to8}
evex_31057:
  {evex} vcvttpd2uqq zmm17{k7}{z}, qword ptr [r13+r12*4+64]{1to8}
evex_31058:
  {evex} vcvtps2qq xmm17, xmm31
evex_31059:
  {evex} vcvtps2qq xmm17{k1}, xmm31
evex_31060:
  {evex} vcvtps2qq xmm17{k7}{z}, xmm31
evex_31061:
  {evex} vcvtps2qq xmm17, qword ptr [r13+r12*4+64]
evex_31062:
  {evex} vcvtps2qq xmm17{k1}, qword ptr [r13+r12*4+64]
evex_31063:
  {evex} vcvtps2qq xmm17{k7}{z}, qword ptr [r13+r12*4+64]
evex_31064:
  {evex} vcvtps2qq xmm17, dword ptr [r13+r12*4+64]{1to2}
evex_31065:
  {evex} vcvtps2qq xmm17{k1}, dword ptr [r13+r12*4+64]{1to2}
evex_31066:
  {evex} vcvtps2qq xmm17{k7}{z}, dword ptr [r13+r12*4+64]{1to2}
evex_31067:
  {evex} vcvtps2qq ymm17, xmm31
evex_31068:
  {evex} vcvtps2qq ymm17{k1}, xmm31
evex_31069:
  {evex} vcvtps2qq ymm17{k7}{z}, xmm31
evex_31070:
  {evex} vcvtps2qq ymm17, xmmword ptr [r13+r12*4+64]
evex_31071:
  {evex} vcvtps2qq ymm17{k1}, xmmword ptr [r13+r12*4+64]
evex_31072:
  {evex} vcvtps2qq ymm17{k7}{z}, xmmword ptr [r13+r12*4+64]
evex_31073:
  {evex} vcvtps2qq ymm17, dword ptr [r13+r12*4+64]{1to4}
evex_31074:
  {evex} vcvtps2qq ymm17{k1}, dword ptr [r13+r12*4+64]{1to4}
evex_31075:
  {evex} vcvtps2qq ymm17{k7}{z}, dword ptr [r13+r12*4+64]{1to4}
evex_31076:
  {evex} vcvtps2qq zmm17, ymm31
evex_31077:
  {evex} vcvtps2qq zmm17{k1}, ymm31
evex_31078:
  {evex} vcvtps2qq zmm17{k7}{z}, ymm31
evex_31079:
  {evex} vcvtps2qq zmm17, ymmword ptr [r13+r12*4+64]
evex_31080:
  {evex} vcvtps2qq zmm17{k1}, ymmword ptr [r13+r12*4+64]
evex_31081:
  {evex} vcvtps2qq zmm17{k7}{z}, ymmword ptr [r13+r12*4+64]
evex_31082:
  {evex} vcvtps2qq zmm17, dword ptr [r13+r12*4+64]{1to8}
evex_31083:
  {evex} vcvtps2qq zmm17{k1}, dword ptr [r13+r12*4+64]{1to8}
evex_31084:
  {evex} vcvtps2qq zmm17{k7}{z}, dword ptr [r13+r12*4+64]{1to8}
evex_31085:
  {evex} vcvtps2uqq xmm17, xmm31
evex_31086:
  {evex} vcvtps2uqq xmm17{k1}, xmm31
evex_31087:
  {evex} vcvtps2uqq xmm17{k7}{z}, xmm31
evex_31088:
  {evex} vcvtps2uqq xmm17, qword ptr [r13+r12*4+64]
evex_31089:
  {evex} vcvtps2uqq xmm17{k1}, qword ptr [r13+r12*4+64]
evex_31090:
  {evex} vcvtps2uqq xmm17{k7}{z}, qword ptr [r13+r12*4+64]
evex_31091:
  {evex} vcvtps2uqq xmm17, dword ptr [r13+r12*4+64]{1to2}
evex_31092:
  {evex} vcvtps2uqq xmm17{k1}, dword ptr [r13+r12*4+64]{1to2}
evex_31093:
  {evex} vcvtps2uqq xmm17{k7}{z}, dword ptr [r13+r12*4+64]{1to2}
evex_31094:
  {evex} vcvtps2uqq ymm17, xmm31
evex_31095:
  {evex} vcvtps2uqq ymm17{k1}, xmm31
evex_31096:
  {evex} vcvtps2uqq ymm17{k7}{z}, xmm31
evex_31097:
  {evex} vcvtps2uqq ymm17, xmmword ptr [r13+r12*4+64]
evex_31098:
  {evex} vcvtps2uqq ymm17{k1}, xmmword ptr [r13+r12*4+64]
evex_31099:
  {evex} vcvtps2uqq ymm17{k7}{z}, xmmword ptr [r13+r12*4+64]
evex_31100:
  {evex} vcvtps2uqq ymm17, dword ptr [r13+r12*4+64]{1to4}
evex_31101:
  {evex} vcvtps2uqq ymm17{k1}, dword ptr [r13+r12*4+64]{1to4}
evex_31102:
  {evex} vcvtps2uqq ymm17{k7}{z}, dword ptr [r13+r12*4+64]{1to4}
evex_31103:
  {evex} vcvtps2uqq zmm17, ymm31
evex_31104:
  {evex} vcvtps2uqq zmm17{k1}, ymm31
evex_31105:
  {evex} vcvtps2uqq zmm17{k7}{z}, ymm31
evex_31106:
  {evex} vcvtps2uqq zmm17, ymmword ptr [r13+r12*4+64]
evex_31107:
  {evex} vcvtps2uqq zmm17{k1}, ymmword ptr [r13+r12*4+64]
evex_31108:
  {evex} vcvtps2uqq zmm17{k7}{z}, ymmword ptr [r13+r12*4+64]
evex_31109:
  {evex} vcvtps2uqq zmm17, dword ptr [r13+r12*4+64]{1to8}
evex_31110:
  {evex} vcvtps2uqq zmm17{k1}, dword ptr [r13+r12*4+64]{1to8}
evex_31111:
  {evex} vcvtps2uqq zmm17{k7}{z}, dword ptr [r13+r12*4+64]{1to8}
evex_31112:
  {evex} vcvttps2qq xmm17, xmm31
evex_31113:
  {evex} vcvttps2qq xmm17{k1}, xmm31
evex_31114:
  {evex} vcvttps2qq xmm17{k7}{z}, xmm31
evex_31115:
  {evex} vcvttps2qq xmm17, qword ptr [r13+r12*4+64]
evex_31116:
  {evex} vcvttps2qq xmm17{k1}, qword ptr [r13+r12*4+64]
evex_31117:
  {evex} vcvttps2qq xmm17{k7}{z}, qword ptr [r13+r12*4+64]
evex_31118:
  {evex} vcvttps2qq xmm17, dword ptr [r13+r12*4+64]{1to2}
evex_31119:
  {evex} vcvttps2qq xmm17{k1}, dword ptr [r13+r12*4+64]{1to2}
evex_31120:
  {evex} vcvttps2qq xmm17{k7}{z}, dword ptr [r13+r12*4+64]{1to2}
evex_31121:
  {evex} vcvttps2qq ymm17, xmm31
evex_31122:
  {evex} vcvttps2qq ymm17{k1}, xmm31
evex_31123:
  {evex} vcvttps2qq ymm17{k7}{z}, xmm31
evex_31124:
  {evex} vcvttps2qq ymm17, xmmword ptr [r13+r12*4+64]
evex_31125:
  {evex} vcvttps2qq ymm17{k1}, xmmword ptr [r13+r12*4+64]
evex_31126:
  {evex} vcvttps2qq ymm17{k7}{z}, xmmword ptr [r13+r12*4+64]
evex_31127:
  {evex} vcvttps2qq ymm17, dword ptr [r13+r12*4+64]{1to4}
evex_31128:
  {evex} vcvttps2qq ymm17{k1}, dword ptr [r13+r12*4+64]{1to4}
evex_31129:
  {evex} vcvttps2qq ymm17{k7}{z}, dword ptr [r13+r12*4+64]{1to4}
evex_31130:
  {evex} vcvttps2qq zmm17, ymm31
evex_31131:
  {evex} vcvttps2qq zmm17{k1}, ymm31
evex_31132:
  {evex} vcvttps2qq zmm17{k7}{z}, ymm31
evex_31133:
  {evex} vcvttps2qq zmm17, ymmword ptr [r13+r12*4+64]
evex_31134:
  {evex} vcvttps2qq zmm17{k1}, ymmword ptr [r13+r12*4+64]
evex_31135:
  {evex} vcvttps2qq zmm17{k7}{z}, ymmword ptr [r13+r12*4+64]
evex_31136:
  {evex} vcvttps2qq zmm17, dword ptr [r13+r12*4+64]{1to8}
evex_31137:
  {evex} vcvttps2qq zmm17{k1}, dword ptr [r13+r12*4+64]{1to8}
evex_31138:
  {evex} vcvttps2qq zmm17{k7}{z}, dword ptr [r13+r12*4+64]{1to8}
evex_31139:
  {evex} vcvttps2uqq xmm17, xmm31
evex_31140:
  {evex} vcvttps2uqq xmm17{k1}, xmm31
evex_31141:
  {evex} vcvttps2uqq xmm17{k7}{z}, xmm31
evex_31142:
  {evex} vcvttps2uqq xmm17, qword ptr [r13+r12*4+64]
evex_31143:
  {evex} vcvttps2uqq xmm17{k1}, qword ptr [r13+r12*4+64]
evex_31144:
  {evex} vcvttps2uqq xmm17{k7}{z}, qword ptr [r13+r12*4+64]
evex_31145:
  {evex} vcvttps2uqq xmm17, dword ptr [r13+r12*4+64]{1to2}
evex_31146:
  {evex} vcvttps2uqq xmm17{k1}, dword ptr [r13+r12*4+64]{1to2}
evex_31147:
  {evex} vcvttps2uqq xmm17{k7}{z}, dword ptr [r13+r12*4+64]{1to2}
evex_31148:
  {evex} vcvttps2uqq ymm17, xmm31
evex_31149:
  {evex} vcvttps2uqq ymm17{k1}, xmm31
evex_31150:
  {evex} vcvttps2uqq ymm17{k7}{z}, xmm31
evex_31151:
  {evex} vcvttps2uqq ymm17, xmmword ptr [r13+r12*4+64]
evex_31152:
  {evex} vcvttps2uqq ymm17{k1}, xmmword ptr [r13+r12*4+64]
evex_31153:
  {evex} vcvttps2uqq ymm17{k7}{z}, xmmword ptr [r13+r12*4+64]
evex_31154:
  {evex} vcvttps2uqq ymm17, dword ptr [r13+r12*4+64]{1to4}
evex_31155:
  {evex} vcvttps2uqq ymm17{k1}, dword ptr [r13+r12*4+64]{1to4}
evex_31156:
  {evex} vcvttps2uqq ymm17{k7}{z}, dword ptr [r13+r12*4+64]{1to4}
evex_31157:
  {evex} vcvttps2uqq zmm17, ymm31
evex_31158:
  {evex} vcvttps2uqq zmm17{k1}, ymm31
evex_31159:
  {evex} vcvttps2uqq zmm17{k7}{z}, ymm31
evex_31160:
  {evex} vcvttps2uqq zmm17, ymmword ptr [r13+r12*4+64]
evex_31161:
  {evex} vcvttps2uqq zmm17{k1}, ymmword ptr [r13+r12*4+64]
evex_31162:
  {evex} vcvttps2uqq zmm17{k7}{z}, ymmword ptr [r13+r12*4+64]
evex_31163:
  {evex} vcvttps2uqq zmm17, dword ptr [r13+r12*4+64]{1to8}
evex_31164:
  {evex} vcvttps2uqq zmm17{k1}, dword ptr [r13+r12*4+64]{1to8}
evex_31165:
  {evex} vcvttps2uqq zmm17{k7}{z}, dword ptr [r13+r12*4+64]{1to8}
evex_31166:
  {evex} vcvtqq2pd xmm0{k3}{z}, xmm5
evex_31167:
  {evex} vcvtqq2pd xmm7{k3}{z}, xmm22
evex_31168:
  {evex} vcvtqq2pd xmm8{k3}{z}, xmm29
evex_31169:
  {evex} vcvtqq2pd xmm15{k3}{z}, xmm14
evex_31170:
  {evex} vcvtqq2pd xmm16{k3}{z}, xmm21
evex_31171:
  {evex} vcvtqq2pd xmm23{k3}{z}, xmm6
evex_31172:
  {evex} vcvtqq2pd xmm24{k3}{z}, xmm13
evex_31173:
  {evex} vcvtqq2pd xmm31{k3}{z}, xmm30
evex_31174:
  {evex} vcvtqq2pd ymm0{k3}{z}, ymm5
evex_31175:
  {evex} vcvtqq2pd ymm7{k3}{z}, ymm22
evex_31176:
  {evex} vcvtqq2pd ymm8{k3}{z}, ymm29
evex_31177:
  {evex} vcvtqq2pd ymm15{k3}{z}, ymm14
evex_31178:
  {evex} vcvtqq2pd ymm16{k3}{z}, ymm21
evex_31179:
  {evex} vcvtqq2pd ymm23{k3}{z}, ymm6
evex_31180:
  {evex} vcvtqq2pd ymm24{k3}{z}, ymm13
evex_31181:
  {evex} vcvtqq2pd ymm31{k3}{z}, ymm30
evex_31182:
  {evex} vcvtqq2pd zmm0{k3}{z}, zmm5
evex_31183:
  {evex} vcvtqq2pd zmm1{k3}{z}, zmm12
evex_31184:
  {evex} vcvtqq2pd zmm2{k3}{z}, zmm19
evex_31185:
  {evex} vcvtqq2pd zmm3{k3}{z}, zmm26
evex_31186:
  {evex} vcvtqq2pd zmm4{k3}{z}, zmm1
evex_31187:
  {evex} vcvtqq2pd zmm5{k3}{z}, zmm8
evex_31188:
  {evex} vcvtqq2pd zmm6{k3}{z}, zmm15
evex_31189:
  {evex} vcvtqq2pd zmm7{k3}{z}, zmm22
evex_31190:
  {evex} vcvtqq2pd zmm8{k3}{z}, zmm29
evex_31191:
  {evex} vcvtqq2pd zmm9{k3}{z}, zmm4
evex_31192:
  {evex} vcvtqq2pd zmm10{k3}{z}, zmm11
evex_31193:
  {evex} vcvtqq2pd zmm11{k3}{z}, zmm18
evex_31194:
  {evex} vcvtqq2pd zmm12{k3}{z}, zmm25
evex_31195:
  {evex} vcvtqq2pd zmm13{k3}{z}, zmm0
evex_31196:
  {evex} vcvtqq2pd zmm14{k3}{z}, zmm7
evex_31197:
  {evex} vcvtqq2pd zmm15{k3}{z}, zmm14
evex_31198:
  {evex} vcvtqq2pd zmm16{k3}{z}, zmm21
evex_31199:
  {evex} vcvtqq2pd zmm17{k3}{z}, zmm28
evex_31200:
  {evex} vcvtqq2pd zmm18{k3}{z}, zmm3
evex_31201:
  {evex} vcvtqq2pd zmm19{k3}{z}, zmm10
evex_31202:
  {evex} vcvtqq2pd zmm20{k3}{z}, zmm17
evex_31203:
  {evex} vcvtqq2pd zmm21{k3}{z}, zmm24
evex_31204:
  {evex} vcvtqq2pd zmm22{k3}{z}, zmm31
evex_31205:
  {evex} vcvtqq2pd zmm23{k3}{z}, zmm6
evex_31206:
  {evex} vcvtqq2pd zmm24{k3}{z}, zmm13
evex_31207:
  {evex} vcvtqq2pd zmm25{k3}{z}, zmm20
evex_31208:
  {evex} vcvtqq2pd zmm26{k3}{z}, zmm27
evex_31209:
  {evex} vcvtqq2pd zmm27{k3}{z}, zmm2
evex_31210:
  {evex} vcvtqq2pd zmm28{k3}{z}, zmm9
evex_31211:
  {evex} vcvtqq2pd zmm29{k3}{z}, zmm16
evex_31212:
  {evex} vcvtqq2pd zmm30{k3}{z}, zmm23
evex_31213:
  {evex} vcvtqq2pd zmm31{k3}{z}, zmm30
evex_31214:
  {evex} vcvtqq2ps xmm0{k3}{z}, xmm5
evex_31215:
  {evex} vcvtqq2ps xmm7{k3}{z}, xmm22
evex_31216:
  {evex} vcvtqq2ps xmm8{k3}{z}, xmm29
evex_31217:
  {evex} vcvtqq2ps xmm15{k3}{z}, xmm14
evex_31218:
  {evex} vcvtqq2ps xmm16{k3}{z}, xmm21
evex_31219:
  {evex} vcvtqq2ps xmm23{k3}{z}, xmm6
evex_31220:
  {evex} vcvtqq2ps xmm24{k3}{z}, xmm13
evex_31221:
  {evex} vcvtqq2ps xmm31{k3}{z}, xmm30
evex_31222:
  {evex} vcvtqq2ps xmm0{k3}{z}, ymm5
evex_31223:
  {evex} vcvtqq2ps xmm7{k3}{z}, ymm22
evex_31224:
  {evex} vcvtqq2ps xmm8{k3}{z}, ymm29
evex_31225:
  {evex} vcvtqq2ps xmm15{k3}{z}, ymm14
evex_31226:
  {evex} vcvtqq2ps xmm16{k3}{z}, ymm21
evex_31227:
  {evex} vcvtqq2ps xmm23{k3}{z}, ymm6
evex_31228:
  {evex} vcvtqq2ps xmm24{k3}{z}, ymm13
evex_31229:
  {evex} vcvtqq2ps xmm31{k3}{z}, ymm30
evex_31230:
  {evex} vcvtqq2ps ymm0{k3}{z}, zmm5
evex_31231:
  {evex} vcvtqq2ps ymm1{k3}{z}, zmm12
evex_31232:
  {evex} vcvtqq2ps ymm2{k3}{z}, zmm19
evex_31233:
  {evex} vcvtqq2ps ymm3{k3}{z}, zmm26
evex_31234:
  {evex} vcvtqq2ps ymm4{k3}{z}, zmm1
evex_31235:
  {evex} vcvtqq2ps ymm5{k3}{z}, zmm8
evex_31236:
  {evex} vcvtqq2ps ymm6{k3}{z}, zmm15
evex_31237:
  {evex} vcvtqq2ps ymm7{k3}{z}, zmm22
evex_31238:
  {evex} vcvtqq2ps ymm8{k3}{z}, zmm29
evex_31239:
  {evex} vcvtqq2ps ymm9{k3}{z}, zmm4
evex_31240:
  {evex} vcvtqq2ps ymm10{k3}{z}, zmm11
evex_31241:
  {evex} vcvtqq2ps ymm11{k3}{z}, zmm18
evex_31242:
  {evex} vcvtqq2ps ymm12{k3}{z}, zmm25
evex_31243:
  {evex} vcvtqq2ps ymm13{k3}{z}, zmm0
evex_31244:
  {evex} vcvtqq2ps ymm14{k3}{z}, zmm7
evex_31245:
  {evex} vcvtqq2ps ymm15{k3}{z}, zmm14
evex_31246:
  {evex} vcvtqq2ps ymm16{k3}{z}, zmm21
evex_31247:
  {evex} vcvtqq2ps ymm17{k3}{z}, zmm28
evex_31248:
  {evex} vcvtqq2ps ymm18{k3}{z}, zmm3
evex_31249:
  {evex} vcvtqq2ps ymm19{k3}{z}, zmm10
evex_31250:
  {evex} vcvtqq2ps ymm20{k3}{z}, zmm17
evex_31251:
  {evex} vcvtqq2ps ymm21{k3}{z}, zmm24
evex_31252:
  {evex} vcvtqq2ps ymm22{k3}{z}, zmm31
evex_31253:
  {evex} vcvtqq2ps ymm23{k3}{z}, zmm6
evex_31254:
  {evex} vcvtqq2ps ymm24{k3}{z}, zmm13
evex_31255:
  {evex} vcvtqq2ps ymm25{k3}{z}, zmm20
evex_31256:
  {evex} vcvtqq2ps ymm26{k3}{z}, zmm27
evex_31257:
  {evex} vcvtqq2ps ymm27{k3}{z}, zmm2
evex_31258:
  {evex} vcvtqq2ps ymm28{k3}{z}, zmm9
evex_31259:
  {evex} vcvtqq2ps ymm29{k3}{z}, zmm16
evex_31260:
  {evex} vcvtqq2ps ymm30{k3}{z}, zmm23
evex_31261:
  {evex} vcvtqq2ps ymm31{k3}{z}, zmm30
evex_31262:
  {evex} vcvtuqq2pd xmm0{k3}{z}, xmm5
evex_31263:
  {evex} vcvtuqq2pd xmm7{k3}{z}, xmm22
evex_31264:
  {evex} vcvtuqq2pd xmm8{k3}{z}, xmm29
evex_31265:
  {evex} vcvtuqq2pd xmm15{k3}{z}, xmm14
evex_31266:
  {evex} vcvtuqq2pd xmm16{k3}{z}, xmm21
evex_31267:
  {evex} vcvtuqq2pd xmm23{k3}{z}, xmm6
evex_31268:
  {evex} vcvtuqq2pd xmm24{k3}{z}, xmm13
evex_31269:
  {evex} vcvtuqq2pd xmm31{k3}{z}, xmm30
evex_31270:
  {evex} vcvtuqq2pd ymm0{k3}{z}, ymm5
evex_31271:
  {evex} vcvtuqq2pd ymm7{k3}{z}, ymm22
evex_31272:
  {evex} vcvtuqq2pd ymm8{k3}{z}, ymm29
evex_31273:
  {evex} vcvtuqq2pd ymm15{k3}{z}, ymm14
evex_31274:
  {evex} vcvtuqq2pd ymm16{k3}{z}, ymm21
evex_31275:
  {evex} vcvtuqq2pd ymm23{k3}{z}, ymm6
evex_31276:
  {evex} vcvtuqq2pd ymm24{k3}{z}, ymm13
evex_31277:
  {evex} vcvtuqq2pd ymm31{k3}{z}, ymm30
evex_31278:
  {evex} vcvtuqq2pd zmm0{k3}{z}, zmm5
evex_31279:
  {evex} vcvtuqq2pd zmm1{k3}{z}, zmm12
evex_31280:
  {evex} vcvtuqq2pd zmm2{k3}{z}, zmm19
evex_31281:
  {evex} vcvtuqq2pd zmm3{k3}{z}, zmm26
evex_31282:
  {evex} vcvtuqq2pd zmm4{k3}{z}, zmm1
evex_31283:
  {evex} vcvtuqq2pd zmm5{k3}{z}, zmm8
evex_31284:
  {evex} vcvtuqq2pd zmm6{k3}{z}, zmm15
evex_31285:
  {evex} vcvtuqq2pd zmm7{k3}{z}, zmm22
evex_31286:
  {evex} vcvtuqq2pd zmm8{k3}{z}, zmm29
evex_31287:
  {evex} vcvtuqq2pd zmm9{k3}{z}, zmm4
evex_31288:
  {evex} vcvtuqq2pd zmm10{k3}{z}, zmm11
evex_31289:
  {evex} vcvtuqq2pd zmm11{k3}{z}, zmm18
evex_31290:
  {evex} vcvtuqq2pd zmm12{k3}{z}, zmm25
evex_31291:
  {evex} vcvtuqq2pd zmm13{k3}{z}, zmm0
evex_31292:
  {evex} vcvtuqq2pd zmm14{k3}{z}, zmm7
evex_31293:
  {evex} vcvtuqq2pd zmm15{k3}{z}, zmm14
evex_31294:
  {evex} vcvtuqq2pd zmm16{k3}{z}, zmm21
evex_31295:
  {evex} vcvtuqq2pd zmm17{k3}{z}, zmm28
evex_31296:
  {evex} vcvtuqq2pd zmm18{k3}{z}, zmm3
evex_31297:
  {evex} vcvtuqq2pd zmm19{k3}{z}, zmm10
evex_31298:
  {evex} vcvtuqq2pd zmm20{k3}{z}, zmm17
evex_31299:
  {evex} vcvtuqq2pd zmm21{k3}{z}, zmm24
evex_31300:
  {evex} vcvtuqq2pd zmm22{k3}{z}, zmm31
evex_31301:
  {evex} vcvtuqq2pd zmm23{k3}{z}, zmm6
evex_31302:
  {evex} vcvtuqq2pd zmm24{k3}{z}, zmm13
evex_31303:
  {evex} vcvtuqq2pd zmm25{k3}{z}, zmm20
evex_31304:
  {evex} vcvtuqq2pd zmm26{k3}{z}, zmm27
evex_31305:
  {evex} vcvtuqq2pd zmm27{k3}{z}, zmm2
evex_31306:
  {evex} vcvtuqq2pd zmm28{k3}{z}, zmm9
evex_31307:
  {evex} vcvtuqq2pd zmm29{k3}{z}, zmm16
evex_31308:
  {evex} vcvtuqq2pd zmm30{k3}{z}, zmm23
evex_31309:
  {evex} vcvtuqq2pd zmm31{k3}{z}, zmm30
evex_31310:
  {evex} vcvtuqq2ps xmm0{k3}{z}, xmm5
evex_31311:
  {evex} vcvtuqq2ps xmm7{k3}{z}, xmm22
evex_31312:
  {evex} vcvtuqq2ps xmm8{k3}{z}, xmm29
evex_31313:
  {evex} vcvtuqq2ps xmm15{k3}{z}, xmm14
evex_31314:
  {evex} vcvtuqq2ps xmm16{k3}{z}, xmm21
evex_31315:
  {evex} vcvtuqq2ps xmm23{k3}{z}, xmm6
evex_31316:
  {evex} vcvtuqq2ps xmm24{k3}{z}, xmm13
evex_31317:
  {evex} vcvtuqq2ps xmm31{k3}{z}, xmm30
evex_31318:
  {evex} vcvtuqq2ps xmm0{k3}{z}, ymm5
evex_31319:
  {evex} vcvtuqq2ps xmm7{k3}{z}, ymm22
evex_31320:
  {evex} vcvtuqq2ps xmm8{k3}{z}, ymm29
evex_31321:
  {evex} vcvtuqq2ps xmm15{k3}{z}, ymm14
evex_31322:
  {evex} vcvtuqq2ps xmm16{k3}{z}, ymm21
evex_31323:
  {evex} vcvtuqq2ps xmm23{k3}{z}, ymm6
evex_31324:
  {evex} vcvtuqq2ps xmm24{k3}{z}, ymm13
evex_31325:
  {evex} vcvtuqq2ps xmm31{k3}{z}, ymm30
evex_31326:
  {evex} vcvtuqq2ps ymm0{k3}{z}, zmm5
evex_31327:
  {evex} vcvtuqq2ps ymm1{k3}{z}, zmm12
evex_31328:
  {evex} vcvtuqq2ps ymm2{k3}{z}, zmm19
evex_31329:
  {evex} vcvtuqq2ps ymm3{k3}{z}, zmm26
evex_31330:
  {evex} vcvtuqq2ps ymm4{k3}{z}, zmm1
evex_31331:
  {evex} vcvtuqq2ps ymm5{k3}{z}, zmm8
evex_31332:
  {evex} vcvtuqq2ps ymm6{k3}{z}, zmm15
evex_31333:
  {evex} vcvtuqq2ps ymm7{k3}{z}, zmm22
evex_31334:
  {evex} vcvtuqq2ps ymm8{k3}{z}, zmm29
evex_31335:
  {evex} vcvtuqq2ps ymm9{k3}{z}, zmm4
evex_31336:
  {evex} vcvtuqq2ps ymm10{k3}{z}, zmm11
evex_31337:
  {evex} vcvtuqq2ps ymm11{k3}{z}, zmm18
evex_31338:
  {evex} vcvtuqq2ps ymm12{k3}{z}, zmm25
evex_31339:
  {evex} vcvtuqq2ps ymm13{k3}{z}, zmm0
evex_31340:
  {evex} vcvtuqq2ps ymm14{k3}{z}, zmm7
evex_31341:
  {evex} vcvtuqq2ps ymm15{k3}{z}, zmm14
evex_31342:
  {evex} vcvtuqq2ps ymm16{k3}{z}, zmm21
evex_31343:
  {evex} vcvtuqq2ps ymm17{k3}{z}, zmm28
evex_31344:
  {evex} vcvtuqq2ps ymm18{k3}{z}, zmm3
evex_31345:
  {evex} vcvtuqq2ps ymm19{k3}{z}, zmm10
evex_31346:
  {evex} vcvtuqq2ps ymm20{k3}{z}, zmm17
evex_31347:
  {evex} vcvtuqq2ps ymm21{k3}{z}, zmm24
evex_31348:
  {evex} vcvtuqq2ps ymm22{k3}{z}, zmm31
evex_31349:
  {evex} vcvtuqq2ps ymm23{k3}{z}, zmm6
evex_31350:
  {evex} vcvtuqq2ps ymm24{k3}{z}, zmm13
evex_31351:
  {evex} vcvtuqq2ps ymm25{k3}{z}, zmm20
evex_31352:
  {evex} vcvtuqq2ps ymm26{k3}{z}, zmm27
evex_31353:
  {evex} vcvtuqq2ps ymm27{k3}{z}, zmm2
evex_31354:
  {evex} vcvtuqq2ps ymm28{k3}{z}, zmm9
evex_31355:
  {evex} vcvtuqq2ps ymm29{k3}{z}, zmm16
evex_31356:
  {evex} vcvtuqq2ps ymm30{k3}{z}, zmm23
evex_31357:
  {evex} vcvtuqq2ps ymm31{k3}{z}, zmm30
evex_31358:
  {evex} vcvtpd2qq xmm0{k3}{z}, xmm5
evex_31359:
  {evex} vcvtpd2qq xmm7{k3}{z}, xmm22
evex_31360:
  {evex} vcvtpd2qq xmm8{k3}{z}, xmm29
evex_31361:
  {evex} vcvtpd2qq xmm15{k3}{z}, xmm14
evex_31362:
  {evex} vcvtpd2qq xmm16{k3}{z}, xmm21
evex_31363:
  {evex} vcvtpd2qq xmm23{k3}{z}, xmm6
evex_31364:
  {evex} vcvtpd2qq xmm24{k3}{z}, xmm13
evex_31365:
  {evex} vcvtpd2qq xmm31{k3}{z}, xmm30
evex_31366:
  {evex} vcvtpd2qq ymm0{k3}{z}, ymm5
evex_31367:
  {evex} vcvtpd2qq ymm7{k3}{z}, ymm22
evex_31368:
  {evex} vcvtpd2qq ymm8{k3}{z}, ymm29
evex_31369:
  {evex} vcvtpd2qq ymm15{k3}{z}, ymm14
evex_31370:
  {evex} vcvtpd2qq ymm16{k3}{z}, ymm21
evex_31371:
  {evex} vcvtpd2qq ymm23{k3}{z}, ymm6
evex_31372:
  {evex} vcvtpd2qq ymm24{k3}{z}, ymm13
evex_31373:
  {evex} vcvtpd2qq ymm31{k3}{z}, ymm30
evex_31374:
  {evex} vcvtpd2qq zmm0{k3}{z}, zmm5
evex_31375:
  {evex} vcvtpd2qq zmm1{k3}{z}, zmm12
evex_31376:
  {evex} vcvtpd2qq zmm2{k3}{z}, zmm19
evex_31377:
  {evex} vcvtpd2qq zmm3{k3}{z}, zmm26
evex_31378:
  {evex} vcvtpd2qq zmm4{k3}{z}, zmm1
evex_31379:
  {evex} vcvtpd2qq zmm5{k3}{z}, zmm8
evex_31380:
  {evex} vcvtpd2qq zmm6{k3}{z}, zmm15
evex_31381:
  {evex} vcvtpd2qq zmm7{k3}{z}, zmm22
evex_31382:
  {evex} vcvtpd2qq zmm8{k3}{z}, zmm29
evex_31383:
  {evex} vcvtpd2qq zmm9{k3}{z}, zmm4
evex_31384:
  {evex} vcvtpd2qq zmm10{k3}{z}, zmm11
evex_31385:
  {evex} vcvtpd2qq zmm11{k3}{z}, zmm18
evex_31386:
  {evex} vcvtpd2qq zmm12{k3}{z}, zmm25
evex_31387:
  {evex} vcvtpd2qq zmm13{k3}{z}, zmm0
evex_31388:
  {evex} vcvtpd2qq zmm14{k3}{z}, zmm7
evex_31389:
  {evex} vcvtpd2qq zmm15{k3}{z}, zmm14
evex_31390:
  {evex} vcvtpd2qq zmm16{k3}{z}, zmm21
evex_31391:
  {evex} vcvtpd2qq zmm17{k3}{z}, zmm28
evex_31392:
  {evex} vcvtpd2qq zmm18{k3}{z}, zmm3
evex_31393:
  {evex} vcvtpd2qq zmm19{k3}{z}, zmm10
evex_31394:
  {evex} vcvtpd2qq zmm20{k3}{z}, zmm17
evex_31395:
  {evex} vcvtpd2qq zmm21{k3}{z}, zmm24
evex_31396:
  {evex} vcvtpd2qq zmm22{k3}{z}, zmm31
evex_31397:
  {evex} vcvtpd2qq zmm23{k3}{z}, zmm6
evex_31398:
  {evex} vcvtpd2qq zmm24{k3}{z}, zmm13
evex_31399:
  {evex} vcvtpd2qq zmm25{k3}{z}, zmm20
evex_31400:
  {evex} vcvtpd2qq zmm26{k3}{z}, zmm27
evex_31401:
  {evex} vcvtpd2qq zmm27{k3}{z}, zmm2
evex_31402:
  {evex} vcvtpd2qq zmm28{k3}{z}, zmm9
evex_31403:
  {evex} vcvtpd2qq zmm29{k3}{z}, zmm16
evex_31404:
  {evex} vcvtpd2qq zmm30{k3}{z}, zmm23
evex_31405:
  {evex} vcvtpd2qq zmm31{k3}{z}, zmm30
evex_31406:
  {evex} vcvtpd2uqq xmm0{k3}{z}, xmm5
evex_31407:
  {evex} vcvtpd2uqq xmm7{k3}{z}, xmm22
evex_31408:
  {evex} vcvtpd2uqq xmm8{k3}{z}, xmm29
evex_31409:
  {evex} vcvtpd2uqq xmm15{k3}{z}, xmm14
evex_31410:
  {evex} vcvtpd2uqq xmm16{k3}{z}, xmm21
evex_31411:
  {evex} vcvtpd2uqq xmm23{k3}{z}, xmm6
evex_31412:
  {evex} vcvtpd2uqq xmm24{k3}{z}, xmm13
evex_31413:
  {evex} vcvtpd2uqq xmm31{k3}{z}, xmm30
evex_31414:
  {evex} vcvtpd2uqq ymm0{k3}{z}, ymm5
evex_31415:
  {evex} vcvtpd2uqq ymm7{k3}{z}, ymm22
evex_31416:
  {evex} vcvtpd2uqq ymm8{k3}{z}, ymm29
evex_31417:
  {evex} vcvtpd2uqq ymm15{k3}{z}, ymm14
evex_31418:
  {evex} vcvtpd2uqq ymm16{k3}{z}, ymm21
evex_31419:
  {evex} vcvtpd2uqq ymm23{k3}{z}, ymm6
evex_31420:
  {evex} vcvtpd2uqq ymm24{k3}{z}, ymm13
evex_31421:
  {evex} vcvtpd2uqq ymm31{k3}{z}, ymm30
evex_31422:
  {evex} vcvtpd2uqq zmm0{k3}{z}, zmm5
evex_31423:
  {evex} vcvtpd2uqq zmm1{k3}{z}, zmm12
evex_31424:
  {evex} vcvtpd2uqq zmm2{k3}{z}, zmm19
evex_31425:
  {evex} vcvtpd2uqq zmm3{k3}{z}, zmm26
evex_31426:
  {evex} vcvtpd2uqq zmm4{k3}{z}, zmm1
evex_31427:
  {evex} vcvtpd2uqq zmm5{k3}{z}, zmm8
evex_31428:
  {evex} vcvtpd2uqq zmm6{k3}{z}, zmm15
evex_31429:
  {evex} vcvtpd2uqq zmm7{k3}{z}, zmm22
evex_31430:
  {evex} vcvtpd2uqq zmm8{k3}{z}, zmm29
evex_31431:
  {evex} vcvtpd2uqq zmm9{k3}{z}, zmm4
evex_31432:
  {evex} vcvtpd2uqq zmm10{k3}{z}, zmm11
evex_31433:
  {evex} vcvtpd2uqq zmm11{k3}{z}, zmm18
evex_31434:
  {evex} vcvtpd2uqq zmm12{k3}{z}, zmm25
evex_31435:
  {evex} vcvtpd2uqq zmm13{k3}{z}, zmm0
evex_31436:
  {evex} vcvtpd2uqq zmm14{k3}{z}, zmm7
evex_31437:
  {evex} vcvtpd2uqq zmm15{k3}{z}, zmm14
evex_31438:
  {evex} vcvtpd2uqq zmm16{k3}{z}, zmm21
evex_31439:
  {evex} vcvtpd2uqq zmm17{k3}{z}, zmm28
evex_31440:
  {evex} vcvtpd2uqq zmm18{k3}{z}, zmm3
evex_31441:
  {evex} vcvtpd2uqq zmm19{k3}{z}, zmm10
evex_31442:
  {evex} vcvtpd2uqq zmm20{k3}{z}, zmm17
evex_31443:
  {evex} vcvtpd2uqq zmm21{k3}{z}, zmm24
evex_31444:
  {evex} vcvtpd2uqq zmm22{k3}{z}, zmm31
evex_31445:
  {evex} vcvtpd2uqq zmm23{k3}{z}, zmm6
evex_31446:
  {evex} vcvtpd2uqq zmm24{k3}{z}, zmm13
evex_31447:
  {evex} vcvtpd2uqq zmm25{k3}{z}, zmm20
evex_31448:
  {evex} vcvtpd2uqq zmm26{k3}{z}, zmm27
evex_31449:
  {evex} vcvtpd2uqq zmm27{k3}{z}, zmm2
evex_31450:
  {evex} vcvtpd2uqq zmm28{k3}{z}, zmm9
evex_31451:
  {evex} vcvtpd2uqq zmm29{k3}{z}, zmm16
evex_31452:
  {evex} vcvtpd2uqq zmm30{k3}{z}, zmm23
evex_31453:
  {evex} vcvtpd2uqq zmm31{k3}{z}, zmm30
evex_31454:
  {evex} vcvttpd2qq xmm0{k3}{z}, xmm5
evex_31455:
  {evex} vcvttpd2qq xmm7{k3}{z}, xmm22
evex_31456:
  {evex} vcvttpd2qq xmm8{k3}{z}, xmm29
evex_31457:
  {evex} vcvttpd2qq xmm15{k3}{z}, xmm14
evex_31458:
  {evex} vcvttpd2qq xmm16{k3}{z}, xmm21
evex_31459:
  {evex} vcvttpd2qq xmm23{k3}{z}, xmm6
evex_31460:
  {evex} vcvttpd2qq xmm24{k3}{z}, xmm13
evex_31461:
  {evex} vcvttpd2qq xmm31{k3}{z}, xmm30
evex_31462:
  {evex} vcvttpd2qq ymm0{k3}{z}, ymm5
evex_31463:
  {evex} vcvttpd2qq ymm7{k3}{z}, ymm22
evex_31464:
  {evex} vcvttpd2qq ymm8{k3}{z}, ymm29
evex_31465:
  {evex} vcvttpd2qq ymm15{k3}{z}, ymm14
evex_31466:
  {evex} vcvttpd2qq ymm16{k3}{z}, ymm21
evex_31467:
  {evex} vcvttpd2qq ymm23{k3}{z}, ymm6
evex_31468:
  {evex} vcvttpd2qq ymm24{k3}{z}, ymm13
evex_31469:
  {evex} vcvttpd2qq ymm31{k3}{z}, ymm30
evex_31470:
  {evex} vcvttpd2qq zmm0{k3}{z}, zmm5
evex_31471:
  {evex} vcvttpd2qq zmm1{k3}{z}, zmm12
evex_31472:
  {evex} vcvttpd2qq zmm2{k3}{z}, zmm19
evex_31473:
  {evex} vcvttpd2qq zmm3{k3}{z}, zmm26
evex_31474:
  {evex} vcvttpd2qq zmm4{k3}{z}, zmm1
evex_31475:
  {evex} vcvttpd2qq zmm5{k3}{z}, zmm8
evex_31476:
  {evex} vcvttpd2qq zmm6{k3}{z}, zmm15
evex_31477:
  {evex} vcvttpd2qq zmm7{k3}{z}, zmm22
evex_31478:
  {evex} vcvttpd2qq zmm8{k3}{z}, zmm29
evex_31479:
  {evex} vcvttpd2qq zmm9{k3}{z}, zmm4
evex_31480:
  {evex} vcvttpd2qq zmm10{k3}{z}, zmm11
evex_31481:
  {evex} vcvttpd2qq zmm11{k3}{z}, zmm18
evex_31482:
  {evex} vcvttpd2qq zmm12{k3}{z}, zmm25
evex_31483:
  {evex} vcvttpd2qq zmm13{k3}{z}, zmm0
evex_31484:
  {evex} vcvttpd2qq zmm14{k3}{z}, zmm7
evex_31485:
  {evex} vcvttpd2qq zmm15{k3}{z}, zmm14
evex_31486:
  {evex} vcvttpd2qq zmm16{k3}{z}, zmm21
evex_31487:
  {evex} vcvttpd2qq zmm17{k3}{z}, zmm28
evex_31488:
  {evex} vcvttpd2qq zmm18{k3}{z}, zmm3
evex_31489:
  {evex} vcvttpd2qq zmm19{k3}{z}, zmm10
evex_31490:
  {evex} vcvttpd2qq zmm20{k3}{z}, zmm17
evex_31491:
  {evex} vcvttpd2qq zmm21{k3}{z}, zmm24
evex_31492:
  {evex} vcvttpd2qq zmm22{k3}{z}, zmm31
evex_31493:
  {evex} vcvttpd2qq zmm23{k3}{z}, zmm6
evex_31494:
  {evex} vcvttpd2qq zmm24{k3}{z}, zmm13
evex_31495:
  {evex} vcvttpd2qq zmm25{k3}{z}, zmm20
evex_31496:
  {evex} vcvttpd2qq zmm26{k3}{z}, zmm27
evex_31497:
  {evex} vcvttpd2qq zmm27{k3}{z}, zmm2
evex_31498:
  {evex} vcvttpd2qq zmm28{k3}{z}, zmm9
evex_31499:
  {evex} vcvttpd2qq zmm29{k3}{z}, zmm16
evex_31500:
  {evex} vcvttpd2qq zmm30{k3}{z}, zmm23
evex_31501:
  {evex} vcvttpd2qq zmm31{k3}{z}, zmm30
evex_31502:
  {evex} vcvttpd2uqq xmm0{k3}{z}, xmm5
evex_31503:
  {evex} vcvttpd2uqq xmm7{k3}{z}, xmm22
evex_31504:
  {evex} vcvttpd2uqq xmm8{k3}{z}, xmm29
evex_31505:
  {evex} vcvttpd2uqq xmm15{k3}{z}, xmm14
evex_31506:
  {evex} vcvttpd2uqq xmm16{k3}{z}, xmm21
evex_31507:
  {evex} vcvttpd2uqq xmm23{k3}{z}, xmm6
evex_31508:
  {evex} vcvttpd2uqq xmm24{k3}{z}, xmm13
evex_31509:
  {evex} vcvttpd2uqq xmm31{k3}{z}, xmm30
evex_31510:
  {evex} vcvttpd2uqq ymm0{k3}{z}, ymm5
evex_31511:
  {evex} vcvttpd2uqq ymm7{k3}{z}, ymm22
evex_31512:
  {evex} vcvttpd2uqq ymm8{k3}{z}, ymm29
evex_31513:
  {evex} vcvttpd2uqq ymm15{k3}{z}, ymm14
evex_31514:
  {evex} vcvttpd2uqq ymm16{k3}{z}, ymm21
evex_31515:
  {evex} vcvttpd2uqq ymm23{k3}{z}, ymm6
evex_31516:
  {evex} vcvttpd2uqq ymm24{k3}{z}, ymm13
evex_31517:
  {evex} vcvttpd2uqq ymm31{k3}{z}, ymm30
evex_31518:
  {evex} vcvttpd2uqq zmm0{k3}{z}, zmm5
evex_31519:
  {evex} vcvttpd2uqq zmm1{k3}{z}, zmm12
evex_31520:
  {evex} vcvttpd2uqq zmm2{k3}{z}, zmm19
evex_31521:
  {evex} vcvttpd2uqq zmm3{k3}{z}, zmm26
evex_31522:
  {evex} vcvttpd2uqq zmm4{k3}{z}, zmm1
evex_31523:
  {evex} vcvttpd2uqq zmm5{k3}{z}, zmm8
evex_31524:
  {evex} vcvttpd2uqq zmm6{k3}{z}, zmm15
evex_31525:
  {evex} vcvttpd2uqq zmm7{k3}{z}, zmm22
evex_31526:
  {evex} vcvttpd2uqq zmm8{k3}{z}, zmm29
evex_31527:
  {evex} vcvttpd2uqq zmm9{k3}{z}, zmm4
evex_31528:
  {evex} vcvttpd2uqq zmm10{k3}{z}, zmm11
evex_31529:
  {evex} vcvttpd2uqq zmm11{k3}{z}, zmm18
evex_31530:
  {evex} vcvttpd2uqq zmm12{k3}{z}, zmm25
evex_31531:
  {evex} vcvttpd2uqq zmm13{k3}{z}, zmm0
evex_31532:
  {evex} vcvttpd2uqq zmm14{k3}{z}, zmm7
evex_31533:
  {evex} vcvttpd2uqq zmm15{k3}{z}, zmm14
evex_31534:
  {evex} vcvttpd2uqq zmm16{k3}{z}, zmm21
evex_31535:
  {evex} vcvttpd2uqq zmm17{k3}{z}, zmm28
evex_31536:
  {evex} vcvttpd2uqq zmm18{k3}{z}, zmm3
evex_31537:
  {evex} vcvttpd2uqq zmm19{k3}{z}, zmm10
evex_31538:
  {evex} vcvttpd2uqq zmm20{k3}{z}, zmm17
evex_31539:
  {evex} vcvttpd2uqq zmm21{k3}{z}, zmm24
evex_31540:
  {evex} vcvttpd2uqq zmm22{k3}{z}, zmm31
evex_31541:
  {evex} vcvttpd2uqq zmm23{k3}{z}, zmm6
evex_31542:
  {evex} vcvttpd2uqq zmm24{k3}{z}, zmm13
evex_31543:
  {evex} vcvttpd2uqq zmm25{k3}{z}, zmm20
evex_31544:
  {evex} vcvttpd2uqq zmm26{k3}{z}, zmm27
evex_31545:
  {evex} vcvttpd2uqq zmm27{k3}{z}, zmm2
evex_31546:
  {evex} vcvttpd2uqq zmm28{k3}{z}, zmm9
evex_31547:
  {evex} vcvttpd2uqq zmm29{k3}{z}, zmm16
evex_31548:
  {evex} vcvttpd2uqq zmm30{k3}{z}, zmm23
evex_31549:
  {evex} vcvttpd2uqq zmm31{k3}{z}, zmm30
evex_31550:
  {evex} vcvtps2qq xmm0{k3}{z}, xmm5
evex_31551:
  {evex} vcvtps2qq xmm7{k3}{z}, xmm22
evex_31552:
  {evex} vcvtps2qq xmm8{k3}{z}, xmm29
evex_31553:
  {evex} vcvtps2qq xmm15{k3}{z}, xmm14
evex_31554:
  {evex} vcvtps2qq xmm16{k3}{z}, xmm21
evex_31555:
  {evex} vcvtps2qq xmm23{k3}{z}, xmm6
evex_31556:
  {evex} vcvtps2qq xmm24{k3}{z}, xmm13
evex_31557:
  {evex} vcvtps2qq xmm31{k3}{z}, xmm30
evex_31558:
  {evex} vcvtps2qq ymm0{k3}{z}, xmm5
evex_31559:
  {evex} vcvtps2qq ymm7{k3}{z}, xmm22
evex_31560:
  {evex} vcvtps2qq ymm8{k3}{z}, xmm29
evex_31561:
  {evex} vcvtps2qq ymm15{k3}{z}, xmm14
evex_31562:
  {evex} vcvtps2qq ymm16{k3}{z}, xmm21
evex_31563:
  {evex} vcvtps2qq ymm23{k3}{z}, xmm6
evex_31564:
  {evex} vcvtps2qq ymm24{k3}{z}, xmm13
evex_31565:
  {evex} vcvtps2qq ymm31{k3}{z}, xmm30
evex_31566:
  {evex} vcvtps2qq zmm0{k3}{z}, ymm5
evex_31567:
  {evex} vcvtps2qq zmm1{k3}{z}, ymm12
evex_31568:
  {evex} vcvtps2qq zmm2{k3}{z}, ymm19
evex_31569:
  {evex} vcvtps2qq zmm3{k3}{z}, ymm26
evex_31570:
  {evex} vcvtps2qq zmm4{k3}{z}, ymm1
evex_31571:
  {evex} vcvtps2qq zmm5{k3}{z}, ymm8
evex_31572:
  {evex} vcvtps2qq zmm6{k3}{z}, ymm15
evex_31573:
  {evex} vcvtps2qq zmm7{k3}{z}, ymm22
evex_31574:
  {evex} vcvtps2qq zmm8{k3}{z}, ymm29
evex_31575:
  {evex} vcvtps2qq zmm9{k3}{z}, ymm4
evex_31576:
  {evex} vcvtps2qq zmm10{k3}{z}, ymm11
evex_31577:
  {evex} vcvtps2qq zmm11{k3}{z}, ymm18
evex_31578:
  {evex} vcvtps2qq zmm12{k3}{z}, ymm25
evex_31579:
  {evex} vcvtps2qq zmm13{k3}{z}, ymm0
evex_31580:
  {evex} vcvtps2qq zmm14{k3}{z}, ymm7
evex_31581:
  {evex} vcvtps2qq zmm15{k3}{z}, ymm14
evex_31582:
  {evex} vcvtps2qq zmm16{k3}{z}, ymm21
evex_31583:
  {evex} vcvtps2qq zmm17{k3}{z}, ymm28
evex_31584:
  {evex} vcvtps2qq zmm18{k3}{z}, ymm3
evex_31585:
  {evex} vcvtps2qq zmm19{k3}{z}, ymm10
evex_31586:
  {evex} vcvtps2qq zmm20{k3}{z}, ymm17
evex_31587:
  {evex} vcvtps2qq zmm21{k3}{z}, ymm24
evex_31588:
  {evex} vcvtps2qq zmm22{k3}{z}, ymm31
evex_31589:
  {evex} vcvtps2qq zmm23{k3}{z}, ymm6
evex_31590:
  {evex} vcvtps2qq zmm24{k3}{z}, ymm13
evex_31591:
  {evex} vcvtps2qq zmm25{k3}{z}, ymm20
evex_31592:
  {evex} vcvtps2qq zmm26{k3}{z}, ymm27
evex_31593:
  {evex} vcvtps2qq zmm27{k3}{z}, ymm2
evex_31594:
  {evex} vcvtps2qq zmm28{k3}{z}, ymm9
evex_31595:
  {evex} vcvtps2qq zmm29{k3}{z}, ymm16
evex_31596:
  {evex} vcvtps2qq zmm30{k3}{z}, ymm23
evex_31597:
  {evex} vcvtps2qq zmm31{k3}{z}, ymm30
evex_31598:
  {evex} vcvtps2uqq xmm0{k3}{z}, xmm5
evex_31599:
  {evex} vcvtps2uqq xmm7{k3}{z}, xmm22
evex_31600:
  {evex} vcvtps2uqq xmm8{k3}{z}, xmm29
evex_31601:
  {evex} vcvtps2uqq xmm15{k3}{z}, xmm14
evex_31602:
  {evex} vcvtps2uqq xmm16{k3}{z}, xmm21
evex_31603:
  {evex} vcvtps2uqq xmm23{k3}{z}, xmm6
evex_31604:
  {evex} vcvtps2uqq xmm24{k3}{z}, xmm13
evex_31605:
  {evex} vcvtps2uqq xmm31{k3}{z}, xmm30
evex_31606:
  {evex} vcvtps2uqq ymm0{k3}{z}, xmm5
evex_31607:
  {evex} vcvtps2uqq ymm7{k3}{z}, xmm22
evex_31608:
  {evex} vcvtps2uqq ymm8{k3}{z}, xmm29
evex_31609:
  {evex} vcvtps2uqq ymm15{k3}{z}, xmm14
evex_31610:
  {evex} vcvtps2uqq ymm16{k3}{z}, xmm21
evex_31611:
  {evex} vcvtps2uqq ymm23{k3}{z}, xmm6
evex_31612:
  {evex} vcvtps2uqq ymm24{k3}{z}, xmm13
evex_31613:
  {evex} vcvtps2uqq ymm31{k3}{z}, xmm30
evex_31614:
  {evex} vcvtps2uqq zmm0{k3}{z}, ymm5
evex_31615:
  {evex} vcvtps2uqq zmm1{k3}{z}, ymm12
evex_31616:
  {evex} vcvtps2uqq zmm2{k3}{z}, ymm19
evex_31617:
  {evex} vcvtps2uqq zmm3{k3}{z}, ymm26
evex_31618:
  {evex} vcvtps2uqq zmm4{k3}{z}, ymm1
evex_31619:
  {evex} vcvtps2uqq zmm5{k3}{z}, ymm8
evex_31620:
  {evex} vcvtps2uqq zmm6{k3}{z}, ymm15
evex_31621:
  {evex} vcvtps2uqq zmm7{k3}{z}, ymm22
evex_31622:
  {evex} vcvtps2uqq zmm8{k3}{z}, ymm29
evex_31623:
  {evex} vcvtps2uqq zmm9{k3}{z}, ymm4
evex_31624:
  {evex} vcvtps2uqq zmm10{k3}{z}, ymm11
evex_31625:
  {evex} vcvtps2uqq zmm11{k3}{z}, ymm18
evex_31626:
  {evex} vcvtps2uqq zmm12{k3}{z}, ymm25
evex_31627:
  {evex} vcvtps2uqq zmm13{k3}{z}, ymm0
evex_31628:
  {evex} vcvtps2uqq zmm14{k3}{z}, ymm7
evex_31629:
  {evex} vcvtps2uqq zmm15{k3}{z}, ymm14
evex_31630:
  {evex} vcvtps2uqq zmm16{k3}{z}, ymm21
evex_31631:
  {evex} vcvtps2uqq zmm17{k3}{z}, ymm28
evex_31632:
  {evex} vcvtps2uqq zmm18{k3}{z}, ymm3
evex_31633:
  {evex} vcvtps2uqq zmm19{k3}{z}, ymm10
evex_31634:
  {evex} vcvtps2uqq zmm20{k3}{z}, ymm17
evex_31635:
  {evex} vcvtps2uqq zmm21{k3}{z}, ymm24
evex_31636:
  {evex} vcvtps2uqq zmm22{k3}{z}, ymm31
evex_31637:
  {evex} vcvtps2uqq zmm23{k3}{z}, ymm6
evex_31638:
  {evex} vcvtps2uqq zmm24{k3}{z}, ymm13
evex_31639:
  {evex} vcvtps2uqq zmm25{k3}{z}, ymm20
evex_31640:
  {evex} vcvtps2uqq zmm26{k3}{z}, ymm27
evex_31641:
  {evex} vcvtps2uqq zmm27{k3}{z}, ymm2
evex_31642:
  {evex} vcvtps2uqq zmm28{k3}{z}, ymm9
evex_31643:
  {evex} vcvtps2uqq zmm29{k3}{z}, ymm16
evex_31644:
  {evex} vcvtps2uqq zmm30{k3}{z}, ymm23
evex_31645:
  {evex} vcvtps2uqq zmm31{k3}{z}, ymm30
evex_31646:
  {evex} vcvttps2qq xmm0{k3}{z}, xmm5
evex_31647:
  {evex} vcvttps2qq xmm7{k3}{z}, xmm22
evex_31648:
  {evex} vcvttps2qq xmm8{k3}{z}, xmm29
evex_31649:
  {evex} vcvttps2qq xmm15{k3}{z}, xmm14
evex_31650:
  {evex} vcvttps2qq xmm16{k3}{z}, xmm21
evex_31651:
  {evex} vcvttps2qq xmm23{k3}{z}, xmm6
evex_31652:
  {evex} vcvttps2qq xmm24{k3}{z}, xmm13
evex_31653:
  {evex} vcvttps2qq xmm31{k3}{z}, xmm30
evex_31654:
  {evex} vcvttps2qq ymm0{k3}{z}, xmm5
evex_31655:
  {evex} vcvttps2qq ymm7{k3}{z}, xmm22
evex_31656:
  {evex} vcvttps2qq ymm8{k3}{z}, xmm29
evex_31657:
  {evex} vcvttps2qq ymm15{k3}{z}, xmm14
evex_31658:
  {evex} vcvttps2qq ymm16{k3}{z}, xmm21
evex_31659:
  {evex} vcvttps2qq ymm23{k3}{z}, xmm6
evex_31660:
  {evex} vcvttps2qq ymm24{k3}{z}, xmm13
evex_31661:
  {evex} vcvttps2qq ymm31{k3}{z}, xmm30
evex_31662:
  {evex} vcvttps2qq zmm0{k3}{z}, ymm5
evex_31663:
  {evex} vcvttps2qq zmm1{k3}{z}, ymm12
evex_31664:
  {evex} vcvttps2qq zmm2{k3}{z}, ymm19
evex_31665:
  {evex} vcvttps2qq zmm3{k3}{z}, ymm26
evex_31666:
  {evex} vcvttps2qq zmm4{k3}{z}, ymm1
evex_31667:
  {evex} vcvttps2qq zmm5{k3}{z}, ymm8
evex_31668:
  {evex} vcvttps2qq zmm6{k3}{z}, ymm15
evex_31669:
  {evex} vcvttps2qq zmm7{k3}{z}, ymm22
evex_31670:
  {evex} vcvttps2qq zmm8{k3}{z}, ymm29
evex_31671:
  {evex} vcvttps2qq zmm9{k3}{z}, ymm4
evex_31672:
  {evex} vcvttps2qq zmm10{k3}{z}, ymm11
evex_31673:
  {evex} vcvttps2qq zmm11{k3}{z}, ymm18
evex_31674:
  {evex} vcvttps2qq zmm12{k3}{z}, ymm25
evex_31675:
  {evex} vcvttps2qq zmm13{k3}{z}, ymm0
evex_31676:
  {evex} vcvttps2qq zmm14{k3}{z}, ymm7
evex_31677:
  {evex} vcvttps2qq zmm15{k3}{z}, ymm14
evex_31678:
  {evex} vcvttps2qq zmm16{k3}{z}, ymm21
evex_31679:
  {evex} vcvttps2qq zmm17{k3}{z}, ymm28
evex_31680:
  {evex} vcvttps2qq zmm18{k3}{z}, ymm3
evex_31681:
  {evex} vcvttps2qq zmm19{k3}{z}, ymm10
evex_31682:
  {evex} vcvttps2qq zmm20{k3}{z}, ymm17
evex_31683:
  {evex} vcvttps2qq zmm21{k3}{z}, ymm24
evex_31684:
  {evex} vcvttps2qq zmm22{k3}{z}, ymm31
evex_31685:
  {evex} vcvttps2qq zmm23{k3}{z}, ymm6
evex_31686:
  {evex} vcvttps2qq zmm24{k3}{z}, ymm13
evex_31687:
  {evex} vcvttps2qq zmm25{k3}{z}, ymm20
evex_31688:
  {evex} vcvttps2qq zmm26{k3}{z}, ymm27
evex_31689:
  {evex} vcvttps2qq zmm27{k3}{z}, ymm2
evex_31690:
  {evex} vcvttps2qq zmm28{k3}{z}, ymm9
evex_31691:
  {evex} vcvttps2qq zmm29{k3}{z}, ymm16
evex_31692:
  {evex} vcvttps2qq zmm30{k3}{z}, ymm23
evex_31693:
  {evex} vcvttps2qq zmm31{k3}{z}, ymm30
evex_31694:
  {evex} vcvttps2uqq xmm0{k3}{z}, xmm5
evex_31695:
  {evex} vcvttps2uqq xmm7{k3}{z}, xmm22
evex_31696:
  {evex} vcvttps2uqq xmm8{k3}{z}, xmm29
evex_31697:
  {evex} vcvttps2uqq xmm15{k3}{z}, xmm14
evex_31698:
  {evex} vcvttps2uqq xmm16{k3}{z}, xmm21
evex_31699:
  {evex} vcvttps2uqq xmm23{k3}{z}, xmm6
evex_31700:
  {evex} vcvttps2uqq xmm24{k3}{z}, xmm13
evex_31701:
  {evex} vcvttps2uqq xmm31{k3}{z}, xmm30
evex_31702:
  {evex} vcvttps2uqq ymm0{k3}{z}, xmm5
evex_31703:
  {evex} vcvttps2uqq ymm7{k3}{z}, xmm22
evex_31704:
  {evex} vcvttps2uqq ymm8{k3}{z}, xmm29
evex_31705:
  {evex} vcvttps2uqq ymm15{k3}{z}, xmm14
evex_31706:
  {evex} vcvttps2uqq ymm16{k3}{z}, xmm21
evex_31707:
  {evex} vcvttps2uqq ymm23{k3}{z}, xmm6
evex_31708:
  {evex} vcvttps2uqq ymm24{k3}{z}, xmm13
evex_31709:
  {evex} vcvttps2uqq ymm31{k3}{z}, xmm30
evex_31710:
  {evex} vcvttps2uqq zmm0{k3}{z}, ymm5
evex_31711:
  {evex} vcvttps2uqq zmm1{k3}{z}, ymm12
evex_31712:
  {evex} vcvttps2uqq zmm2{k3}{z}, ymm19
evex_31713:
  {evex} vcvttps2uqq zmm3{k3}{z}, ymm26
evex_31714:
  {evex} vcvttps2uqq zmm4{k3}{z}, ymm1
evex_31715:
  {evex} vcvttps2uqq zmm5{k3}{z}, ymm8
evex_31716:
  {evex} vcvttps2uqq zmm6{k3}{z}, ymm15
evex_31717:
  {evex} vcvttps2uqq zmm7{k3}{z}, ymm22
evex_31718:
  {evex} vcvttps2uqq zmm8{k3}{z}, ymm29
evex_31719:
  {evex} vcvttps2uqq zmm9{k3}{z}, ymm4
evex_31720:
  {evex} vcvttps2uqq zmm10{k3}{z}, ymm11
evex_31721:
  {evex} vcvttps2uqq zmm11{k3}{z}, ymm18
evex_31722:
  {evex} vcvttps2uqq zmm12{k3}{z}, ymm25
evex_31723:
  {evex} vcvttps2uqq zmm13{k3}{z}, ymm0
evex_31724:
  {evex} vcvttps2uqq zmm14{k3}{z}, ymm7
evex_31725:
  {evex} vcvttps2uqq zmm15{k3}{z}, ymm14
evex_31726:
  {evex} vcvttps2uqq zmm16{k3}{z}, ymm21
evex_31727:
  {evex} vcvttps2uqq zmm17{k3}{z}, ymm28
evex_31728:
  {evex} vcvttps2uqq zmm18{k3}{z}, ymm3
evex_31729:
  {evex} vcvttps2uqq zmm19{k3}{z}, ymm10
evex_31730:
  {evex} vcvttps2uqq zmm20{k3}{z}, ymm17
evex_31731:
  {evex} vcvttps2uqq zmm21{k3}{z}, ymm24
evex_31732:
  {evex} vcvttps2uqq zmm22{k3}{z}, ymm31
evex_31733:
  {evex} vcvttps2uqq zmm23{k3}{z}, ymm6
evex_31734:
  {evex} vcvttps2uqq zmm24{k3}{z}, ymm13
evex_31735:
  {evex} vcvttps2uqq zmm25{k3}{z}, ymm20
evex_31736:
  {evex} vcvttps2uqq zmm26{k3}{z}, ymm27
evex_31737:
  {evex} vcvttps2uqq zmm27{k3}{z}, ymm2
evex_31738:
  {evex} vcvttps2uqq zmm28{k3}{z}, ymm9
evex_31739:
  {evex} vcvttps2uqq zmm29{k3}{z}, ymm16
evex_31740:
  {evex} vcvttps2uqq zmm30{k3}{z}, ymm23
evex_31741:
  {evex} vcvttps2uqq zmm31{k3}{z}, ymm30
evex_31742:
  {evex} vcvtqq2pd xmm17{k1}, xmm31
evex_31743:
  {evex} vcvtqq2pd xmm17{k7}, xmm31
evex_31744:
  {evex} vcvtqq2pd xmm17{k1}{z}, xmm31
evex_31745:
  {evex} vcvtqq2pd xmm17{k7}{z}, xmm31
evex_31746:
  {evex} vcvtqq2pd xmm17{k1}, xmmword ptr [r13+r12*4+64]
evex_31747:
  {evex} vcvtqq2pd xmm17{k7}, xmmword ptr [r13+r12*4+64]
evex_31748:
  {evex} vcvtqq2pd xmm17{k1}{z}, xmmword ptr [r13+r12*4+64]
evex_31749:
  {evex} vcvtqq2pd xmm17{k7}{z}, xmmword ptr [r13+r12*4+64]
evex_31750:
  {evex} vcvtqq2pd xmm17{k1}, qword ptr [r13+r12*4+64]{1to2}
evex_31751:
  {evex} vcvtqq2pd xmm17{k7}, qword ptr [r13+r12*4+64]{1to2}
evex_31752:
  {evex} vcvtqq2pd xmm17{k1}{z}, qword ptr [r13+r12*4+64]{1to2}
evex_31753:
  {evex} vcvtqq2pd xmm17{k7}{z}, qword ptr [r13+r12*4+64]{1to2}
evex_31754:
  {evex} vcvtqq2pd ymm17{k1}, ymm31
evex_31755:
  {evex} vcvtqq2pd ymm17{k7}, ymm31
evex_31756:
  {evex} vcvtqq2pd ymm17{k1}{z}, ymm31
evex_31757:
  {evex} vcvtqq2pd ymm17{k7}{z}, ymm31
evex_31758:
  {evex} vcvtqq2pd ymm17{k1}, ymmword ptr [r13+r12*4+64]
evex_31759:
  {evex} vcvtqq2pd ymm17{k7}, ymmword ptr [r13+r12*4+64]
evex_31760:
  {evex} vcvtqq2pd ymm17{k1}{z}, ymmword ptr [r13+r12*4+64]
evex_31761:
  {evex} vcvtqq2pd ymm17{k7}{z}, ymmword ptr [r13+r12*4+64]
evex_31762:
  {evex} vcvtqq2pd ymm17{k1}, qword ptr [r13+r12*4+64]{1to4}
evex_31763:
  {evex} vcvtqq2pd ymm17{k7}, qword ptr [r13+r12*4+64]{1to4}
evex_31764:
  {evex} vcvtqq2pd ymm17{k1}{z}, qword ptr [r13+r12*4+64]{1to4}
evex_31765:
  {evex} vcvtqq2pd ymm17{k7}{z}, qword ptr [r13+r12*4+64]{1to4}
evex_31766:
  {evex} vcvtqq2pd zmm17{k1}, zmm31
evex_31767:
  {evex} vcvtqq2pd zmm17{k7}, zmm31
evex_31768:
  {evex} vcvtqq2pd zmm17{k1}{z}, zmm31
evex_31769:
  {evex} vcvtqq2pd zmm17{k7}{z}, zmm31
evex_31770:
  {evex} vcvtqq2pd zmm17{k1}, zmmword ptr [r13+r12*4+64]
evex_31771:
  {evex} vcvtqq2pd zmm17{k7}, zmmword ptr [r13+r12*4+64]
evex_31772:
  {evex} vcvtqq2pd zmm17{k1}{z}, zmmword ptr [r13+r12*4+64]
evex_31773:
  {evex} vcvtqq2pd zmm17{k7}{z}, zmmword ptr [r13+r12*4+64]
evex_31774:
  {evex} vcvtqq2pd zmm17{k1}, qword ptr [r13+r12*4+64]{1to8}
evex_31775:
  {evex} vcvtqq2pd zmm17{k7}, qword ptr [r13+r12*4+64]{1to8}
evex_31776:
  {evex} vcvtqq2pd zmm17{k1}{z}, qword ptr [r13+r12*4+64]{1to8}
evex_31777:
  {evex} vcvtqq2pd zmm17{k7}{z}, qword ptr [r13+r12*4+64]{1to8}
evex_31778:
  {evex} vcvtqq2ps xmm17{k1}, xmm31
evex_31779:
  {evex} vcvtqq2ps xmm17{k7}, xmm31
evex_31780:
  {evex} vcvtqq2ps xmm17{k1}{z}, xmm31
evex_31781:
  {evex} vcvtqq2ps xmm17{k7}{z}, xmm31
evex_31782:
  {evex} vcvtqq2ps xmm17{k1}, xmmword ptr [r13+r12*4+64]
evex_31783:
  {evex} vcvtqq2ps xmm17{k7}, xmmword ptr [r13+r12*4+64]
evex_31784:
  {evex} vcvtqq2ps xmm17{k1}{z}, xmmword ptr [r13+r12*4+64]
evex_31785:
  {evex} vcvtqq2ps xmm17{k7}{z}, xmmword ptr [r13+r12*4+64]
evex_31786:
  {evex} vcvtqq2ps xmm17{k1}, qword ptr [r13+r12*4+64]{1to2}
evex_31787:
  {evex} vcvtqq2ps xmm17{k7}, qword ptr [r13+r12*4+64]{1to2}
evex_31788:
  {evex} vcvtqq2ps xmm17{k1}{z}, qword ptr [r13+r12*4+64]{1to2}
evex_31789:
  {evex} vcvtqq2ps xmm17{k7}{z}, qword ptr [r13+r12*4+64]{1to2}
evex_31790:
  {evex} vcvtqq2ps xmm17{k1}, ymm31
evex_31791:
  {evex} vcvtqq2ps xmm17{k7}, ymm31
evex_31792:
  {evex} vcvtqq2ps xmm17{k1}{z}, ymm31
evex_31793:
  {evex} vcvtqq2ps xmm17{k7}{z}, ymm31
evex_31794:
  {evex} vcvtqq2ps xmm17{k1}, ymmword ptr [r13+r12*4+64]
evex_31795:
  {evex} vcvtqq2ps xmm17{k7}, ymmword ptr [r13+r12*4+64]
evex_31796:
  {evex} vcvtqq2ps xmm17{k1}{z}, ymmword ptr [r13+r12*4+64]
evex_31797:
  {evex} vcvtqq2ps xmm17{k7}{z}, ymmword ptr [r13+r12*4+64]
evex_31798:
  {evex} vcvtqq2ps xmm17{k1}, qword ptr [r13+r12*4+64]{1to4}
evex_31799:
  {evex} vcvtqq2ps xmm17{k7}, qword ptr [r13+r12*4+64]{1to4}
evex_31800:
  {evex} vcvtqq2ps xmm17{k1}{z}, qword ptr [r13+r12*4+64]{1to4}
evex_31801:
  {evex} vcvtqq2ps xmm17{k7}{z}, qword ptr [r13+r12*4+64]{1to4}
evex_31802:
  {evex} vcvtqq2ps ymm17{k1}, zmm31
evex_31803:
  {evex} vcvtqq2ps ymm17{k7}, zmm31
evex_31804:
  {evex} vcvtqq2ps ymm17{k1}{z}, zmm31
evex_31805:
  {evex} vcvtqq2ps ymm17{k7}{z}, zmm31
evex_31806:
  {evex} vcvtqq2ps ymm17{k1}, zmmword ptr [r13+r12*4+64]
evex_31807:
  {evex} vcvtqq2ps ymm17{k7}, zmmword ptr [r13+r12*4+64]
evex_31808:
  {evex} vcvtqq2ps ymm17{k1}{z}, zmmword ptr [r13+r12*4+64]
evex_31809:
  {evex} vcvtqq2ps ymm17{k7}{z}, zmmword ptr [r13+r12*4+64]
evex_31810:
  {evex} vcvtqq2ps ymm17{k1}, qword ptr [r13+r12*4+64]{1to8}
evex_31811:
  {evex} vcvtqq2ps ymm17{k7}, qword ptr [r13+r12*4+64]{1to8}
evex_31812:
  {evex} vcvtqq2ps ymm17{k1}{z}, qword ptr [r13+r12*4+64]{1to8}
evex_31813:
  {evex} vcvtqq2ps ymm17{k7}{z}, qword ptr [r13+r12*4+64]{1to8}
evex_31814:
  {evex} vcvtuqq2pd xmm17{k1}, xmm31
evex_31815:
  {evex} vcvtuqq2pd xmm17{k7}, xmm31
evex_31816:
  {evex} vcvtuqq2pd xmm17{k1}{z}, xmm31
evex_31817:
  {evex} vcvtuqq2pd xmm17{k7}{z}, xmm31
evex_31818:
  {evex} vcvtuqq2pd xmm17{k1}, xmmword ptr [r13+r12*4+64]
evex_31819:
  {evex} vcvtuqq2pd xmm17{k7}, xmmword ptr [r13+r12*4+64]
evex_31820:
  {evex} vcvtuqq2pd xmm17{k1}{z}, xmmword ptr [r13+r12*4+64]
evex_31821:
  {evex} vcvtuqq2pd xmm17{k7}{z}, xmmword ptr [r13+r12*4+64]
evex_31822:
  {evex} vcvtuqq2pd xmm17{k1}, qword ptr [r13+r12*4+64]{1to2}
evex_31823:
  {evex} vcvtuqq2pd xmm17{k7}, qword ptr [r13+r12*4+64]{1to2}
evex_31824:
  {evex} vcvtuqq2pd xmm17{k1}{z}, qword ptr [r13+r12*4+64]{1to2}
evex_31825:
  {evex} vcvtuqq2pd xmm17{k7}{z}, qword ptr [r13+r12*4+64]{1to2}
evex_31826:
  {evex} vcvtuqq2pd ymm17{k1}, ymm31
evex_31827:
  {evex} vcvtuqq2pd ymm17{k7}, ymm31
evex_31828:
  {evex} vcvtuqq2pd ymm17{k1}{z}, ymm31
evex_31829:
  {evex} vcvtuqq2pd ymm17{k7}{z}, ymm31
evex_31830:
  {evex} vcvtuqq2pd ymm17{k1}, ymmword ptr [r13+r12*4+64]
evex_31831:
  {evex} vcvtuqq2pd ymm17{k7}, ymmword ptr [r13+r12*4+64]
evex_31832:
  {evex} vcvtuqq2pd ymm17{k1}{z}, ymmword ptr [r13+r12*4+64]
evex_31833:
  {evex} vcvtuqq2pd ymm17{k7}{z}, ymmword ptr [r13+r12*4+64]
evex_31834:
  {evex} vcvtuqq2pd ymm17{k1}, qword ptr [r13+r12*4+64]{1to4}
evex_31835:
  {evex} vcvtuqq2pd ymm17{k7}, qword ptr [r13+r12*4+64]{1to4}
evex_31836:
  {evex} vcvtuqq2pd ymm17{k1}{z}, qword ptr [r13+r12*4+64]{1to4}
evex_31837:
  {evex} vcvtuqq2pd ymm17{k7}{z}, qword ptr [r13+r12*4+64]{1to4}
evex_31838:
  {evex} vcvtuqq2pd zmm17{k1}, zmm31
evex_31839:
  {evex} vcvtuqq2pd zmm17{k7}, zmm31
evex_31840:
  {evex} vcvtuqq2pd zmm17{k1}{z}, zmm31
evex_31841:
  {evex} vcvtuqq2pd zmm17{k7}{z}, zmm31
evex_31842:
  {evex} vcvtuqq2pd zmm17{k1}, zmmword ptr [r13+r12*4+64]
evex_31843:
  {evex} vcvtuqq2pd zmm17{k7}, zmmword ptr [r13+r12*4+64]
evex_31844:
  {evex} vcvtuqq2pd zmm17{k1}{z}, zmmword ptr [r13+r12*4+64]
evex_31845:
  {evex} vcvtuqq2pd zmm17{k7}{z}, zmmword ptr [r13+r12*4+64]
evex_31846:
  {evex} vcvtuqq2pd zmm17{k1}, qword ptr [r13+r12*4+64]{1to8}
evex_31847:
  {evex} vcvtuqq2pd zmm17{k7}, qword ptr [r13+r12*4+64]{1to8}
evex_31848:
  {evex} vcvtuqq2pd zmm17{k1}{z}, qword ptr [r13+r12*4+64]{1to8}
evex_31849:
  {evex} vcvtuqq2pd zmm17{k7}{z}, qword ptr [r13+r12*4+64]{1to8}
evex_31850:
  {evex} vcvtuqq2ps xmm17{k1}, xmm31
evex_31851:
  {evex} vcvtuqq2ps xmm17{k7}, xmm31
evex_31852:
  {evex} vcvtuqq2ps xmm17{k1}{z}, xmm31
evex_31853:
  {evex} vcvtuqq2ps xmm17{k7}{z}, xmm31
evex_31854:
  {evex} vcvtuqq2ps xmm17{k1}, xmmword ptr [r13+r12*4+64]
evex_31855:
  {evex} vcvtuqq2ps xmm17{k7}, xmmword ptr [r13+r12*4+64]
evex_31856:
  {evex} vcvtuqq2ps xmm17{k1}{z}, xmmword ptr [r13+r12*4+64]
evex_31857:
  {evex} vcvtuqq2ps xmm17{k7}{z}, xmmword ptr [r13+r12*4+64]
evex_31858:
  {evex} vcvtuqq2ps xmm17{k1}, qword ptr [r13+r12*4+64]{1to2}
evex_31859:
  {evex} vcvtuqq2ps xmm17{k7}, qword ptr [r13+r12*4+64]{1to2}
evex_31860:
  {evex} vcvtuqq2ps xmm17{k1}{z}, qword ptr [r13+r12*4+64]{1to2}
evex_31861:
  {evex} vcvtuqq2ps xmm17{k7}{z}, qword ptr [r13+r12*4+64]{1to2}
evex_31862:
  {evex} vcvtuqq2ps xmm17{k1}, ymm31
evex_31863:
  {evex} vcvtuqq2ps xmm17{k7}, ymm31
evex_31864:
  {evex} vcvtuqq2ps xmm17{k1}{z}, ymm31
evex_31865:
  {evex} vcvtuqq2ps xmm17{k7}{z}, ymm31
evex_31866:
  {evex} vcvtuqq2ps xmm17{k1}, ymmword ptr [r13+r12*4+64]
evex_31867:
  {evex} vcvtuqq2ps xmm17{k7}, ymmword ptr [r13+r12*4+64]
evex_31868:
  {evex} vcvtuqq2ps xmm17{k1}{z}, ymmword ptr [r13+r12*4+64]
evex_31869:
  {evex} vcvtuqq2ps xmm17{k7}{z}, ymmword ptr [r13+r12*4+64]
evex_31870:
  {evex} vcvtuqq2ps xmm17{k1}, qword ptr [r13+r12*4+64]{1to4}
evex_31871:
  {evex} vcvtuqq2ps xmm17{k7}, qword ptr [r13+r12*4+64]{1to4}
evex_31872:
  {evex} vcvtuqq2ps xmm17{k1}{z}, qword ptr [r13+r12*4+64]{1to4}
evex_31873:
  {evex} vcvtuqq2ps xmm17{k7}{z}, qword ptr [r13+r12*4+64]{1to4}
evex_31874:
  {evex} vcvtuqq2ps ymm17{k1}, zmm31
evex_31875:
  {evex} vcvtuqq2ps ymm17{k7}, zmm31
evex_31876:
  {evex} vcvtuqq2ps ymm17{k1}{z}, zmm31
evex_31877:
  {evex} vcvtuqq2ps ymm17{k7}{z}, zmm31
evex_31878:
  {evex} vcvtuqq2ps ymm17{k1}, zmmword ptr [r13+r12*4+64]
evex_31879:
  {evex} vcvtuqq2ps ymm17{k7}, zmmword ptr [r13+r12*4+64]
evex_31880:
  {evex} vcvtuqq2ps ymm17{k1}{z}, zmmword ptr [r13+r12*4+64]
evex_31881:
  {evex} vcvtuqq2ps ymm17{k7}{z}, zmmword ptr [r13+r12*4+64]
evex_31882:
  {evex} vcvtuqq2ps ymm17{k1}, qword ptr [r13+r12*4+64]{1to8}
evex_31883:
  {evex} vcvtuqq2ps ymm17{k7}, qword ptr [r13+r12*4+64]{1to8}
evex_31884:
  {evex} vcvtuqq2ps ymm17{k1}{z}, qword ptr [r13+r12*4+64]{1to8}
evex_31885:
  {evex} vcvtuqq2ps ymm17{k7}{z}, qword ptr [r13+r12*4+64]{1to8}
evex_31886:
  {evex} vcvtpd2qq xmm17{k1}, xmm31
evex_31887:
  {evex} vcvtpd2qq xmm17{k7}, xmm31
evex_31888:
  {evex} vcvtpd2qq xmm17{k1}{z}, xmm31
evex_31889:
  {evex} vcvtpd2qq xmm17{k7}{z}, xmm31
evex_31890:
  {evex} vcvtpd2qq xmm17{k1}, xmmword ptr [r13+r12*4+64]
evex_31891:
  {evex} vcvtpd2qq xmm17{k7}, xmmword ptr [r13+r12*4+64]
evex_31892:
  {evex} vcvtpd2qq xmm17{k1}{z}, xmmword ptr [r13+r12*4+64]
evex_31893:
  {evex} vcvtpd2qq xmm17{k7}{z}, xmmword ptr [r13+r12*4+64]
evex_31894:
  {evex} vcvtpd2qq xmm17{k1}, qword ptr [r13+r12*4+64]{1to2}
evex_31895:
  {evex} vcvtpd2qq xmm17{k7}, qword ptr [r13+r12*4+64]{1to2}
evex_31896:
  {evex} vcvtpd2qq xmm17{k1}{z}, qword ptr [r13+r12*4+64]{1to2}
evex_31897:
  {evex} vcvtpd2qq xmm17{k7}{z}, qword ptr [r13+r12*4+64]{1to2}
evex_31898:
  {evex} vcvtpd2qq ymm17{k1}, ymm31
evex_31899:
  {evex} vcvtpd2qq ymm17{k7}, ymm31
evex_31900:
  {evex} vcvtpd2qq ymm17{k1}{z}, ymm31
evex_31901:
  {evex} vcvtpd2qq ymm17{k7}{z}, ymm31
evex_31902:
  {evex} vcvtpd2qq ymm17{k1}, ymmword ptr [r13+r12*4+64]
evex_31903:
  {evex} vcvtpd2qq ymm17{k7}, ymmword ptr [r13+r12*4+64]
evex_31904:
  {evex} vcvtpd2qq ymm17{k1}{z}, ymmword ptr [r13+r12*4+64]
evex_31905:
  {evex} vcvtpd2qq ymm17{k7}{z}, ymmword ptr [r13+r12*4+64]
evex_31906:
  {evex} vcvtpd2qq ymm17{k1}, qword ptr [r13+r12*4+64]{1to4}
evex_31907:
  {evex} vcvtpd2qq ymm17{k7}, qword ptr [r13+r12*4+64]{1to4}
evex_31908:
  {evex} vcvtpd2qq ymm17{k1}{z}, qword ptr [r13+r12*4+64]{1to4}
evex_31909:
  {evex} vcvtpd2qq ymm17{k7}{z}, qword ptr [r13+r12*4+64]{1to4}
evex_31910:
  {evex} vcvtpd2qq zmm17{k1}, zmm31
evex_31911:
  {evex} vcvtpd2qq zmm17{k7}, zmm31
evex_31912:
  {evex} vcvtpd2qq zmm17{k1}{z}, zmm31
evex_31913:
  {evex} vcvtpd2qq zmm17{k7}{z}, zmm31
evex_31914:
  {evex} vcvtpd2qq zmm17{k1}, zmmword ptr [r13+r12*4+64]
evex_31915:
  {evex} vcvtpd2qq zmm17{k7}, zmmword ptr [r13+r12*4+64]
evex_31916:
  {evex} vcvtpd2qq zmm17{k1}{z}, zmmword ptr [r13+r12*4+64]
evex_31917:
  {evex} vcvtpd2qq zmm17{k7}{z}, zmmword ptr [r13+r12*4+64]
evex_31918:
  {evex} vcvtpd2qq zmm17{k1}, qword ptr [r13+r12*4+64]{1to8}
evex_31919:
  {evex} vcvtpd2qq zmm17{k7}, qword ptr [r13+r12*4+64]{1to8}
evex_31920:
  {evex} vcvtpd2qq zmm17{k1}{z}, qword ptr [r13+r12*4+64]{1to8}
evex_31921:
  {evex} vcvtpd2qq zmm17{k7}{z}, qword ptr [r13+r12*4+64]{1to8}
evex_31922:
  {evex} vcvtpd2uqq xmm17{k1}, xmm31
evex_31923:
  {evex} vcvtpd2uqq xmm17{k7}, xmm31
evex_31924:
  {evex} vcvtpd2uqq xmm17{k1}{z}, xmm31
evex_31925:
  {evex} vcvtpd2uqq xmm17{k7}{z}, xmm31
evex_31926:
  {evex} vcvtpd2uqq xmm17{k1}, xmmword ptr [r13+r12*4+64]
evex_31927:
  {evex} vcvtpd2uqq xmm17{k7}, xmmword ptr [r13+r12*4+64]
evex_31928:
  {evex} vcvtpd2uqq xmm17{k1}{z}, xmmword ptr [r13+r12*4+64]
evex_31929:
  {evex} vcvtpd2uqq xmm17{k7}{z}, xmmword ptr [r13+r12*4+64]
evex_31930:
  {evex} vcvtpd2uqq xmm17{k1}, qword ptr [r13+r12*4+64]{1to2}
evex_31931:
  {evex} vcvtpd2uqq xmm17{k7}, qword ptr [r13+r12*4+64]{1to2}
evex_31932:
  {evex} vcvtpd2uqq xmm17{k1}{z}, qword ptr [r13+r12*4+64]{1to2}
evex_31933:
  {evex} vcvtpd2uqq xmm17{k7}{z}, qword ptr [r13+r12*4+64]{1to2}
evex_31934:
  {evex} vcvtpd2uqq ymm17{k1}, ymm31
evex_31935:
  {evex} vcvtpd2uqq ymm17{k7}, ymm31
evex_31936:
  {evex} vcvtpd2uqq ymm17{k1}{z}, ymm31
evex_31937:
  {evex} vcvtpd2uqq ymm17{k7}{z}, ymm31
evex_31938:
  {evex} vcvtpd2uqq ymm17{k1}, ymmword ptr [r13+r12*4+64]
evex_31939:
  {evex} vcvtpd2uqq ymm17{k7}, ymmword ptr [r13+r12*4+64]
evex_31940:
  {evex} vcvtpd2uqq ymm17{k1}{z}, ymmword ptr [r13+r12*4+64]
evex_31941:
  {evex} vcvtpd2uqq ymm17{k7}{z}, ymmword ptr [r13+r12*4+64]
evex_31942:
  {evex} vcvtpd2uqq ymm17{k1}, qword ptr [r13+r12*4+64]{1to4}
evex_31943:
  {evex} vcvtpd2uqq ymm17{k7}, qword ptr [r13+r12*4+64]{1to4}
evex_31944:
  {evex} vcvtpd2uqq ymm17{k1}{z}, qword ptr [r13+r12*4+64]{1to4}
evex_31945:
  {evex} vcvtpd2uqq ymm17{k7}{z}, qword ptr [r13+r12*4+64]{1to4}
evex_31946:
  {evex} vcvtpd2uqq zmm17{k1}, zmm31
evex_31947:
  {evex} vcvtpd2uqq zmm17{k7}, zmm31
evex_31948:
  {evex} vcvtpd2uqq zmm17{k1}{z}, zmm31
evex_31949:
  {evex} vcvtpd2uqq zmm17{k7}{z}, zmm31
evex_31950:
  {evex} vcvtpd2uqq zmm17{k1}, zmmword ptr [r13+r12*4+64]
evex_31951:
  {evex} vcvtpd2uqq zmm17{k7}, zmmword ptr [r13+r12*4+64]
evex_31952:
  {evex} vcvtpd2uqq zmm17{k1}{z}, zmmword ptr [r13+r12*4+64]
evex_31953:
  {evex} vcvtpd2uqq zmm17{k7}{z}, zmmword ptr [r13+r12*4+64]
evex_31954:
  {evex} vcvtpd2uqq zmm17{k1}, qword ptr [r13+r12*4+64]{1to8}
evex_31955:
  {evex} vcvtpd2uqq zmm17{k7}, qword ptr [r13+r12*4+64]{1to8}
evex_31956:
  {evex} vcvtpd2uqq zmm17{k1}{z}, qword ptr [r13+r12*4+64]{1to8}
evex_31957:
  {evex} vcvtpd2uqq zmm17{k7}{z}, qword ptr [r13+r12*4+64]{1to8}
evex_31958:
  {evex} vcvttpd2qq xmm17{k1}, xmm31
evex_31959:
  {evex} vcvttpd2qq xmm17{k7}, xmm31
evex_31960:
  {evex} vcvttpd2qq xmm17{k1}{z}, xmm31
evex_31961:
  {evex} vcvttpd2qq xmm17{k7}{z}, xmm31
evex_31962:
  {evex} vcvttpd2qq xmm17{k1}, xmmword ptr [r13+r12*4+64]
evex_31963:
  {evex} vcvttpd2qq xmm17{k7}, xmmword ptr [r13+r12*4+64]
evex_31964:
  {evex} vcvttpd2qq xmm17{k1}{z}, xmmword ptr [r13+r12*4+64]
evex_31965:
  {evex} vcvttpd2qq xmm17{k7}{z}, xmmword ptr [r13+r12*4+64]
evex_31966:
  {evex} vcvttpd2qq xmm17{k1}, qword ptr [r13+r12*4+64]{1to2}
evex_31967:
  {evex} vcvttpd2qq xmm17{k7}, qword ptr [r13+r12*4+64]{1to2}
evex_31968:
  {evex} vcvttpd2qq xmm17{k1}{z}, qword ptr [r13+r12*4+64]{1to2}
evex_31969:
  {evex} vcvttpd2qq xmm17{k7}{z}, qword ptr [r13+r12*4+64]{1to2}
evex_31970:
  {evex} vcvttpd2qq ymm17{k1}, ymm31
evex_31971:
  {evex} vcvttpd2qq ymm17{k7}, ymm31
evex_31972:
  {evex} vcvttpd2qq ymm17{k1}{z}, ymm31
evex_31973:
  {evex} vcvttpd2qq ymm17{k7}{z}, ymm31
evex_31974:
  {evex} vcvttpd2qq ymm17{k1}, ymmword ptr [r13+r12*4+64]
evex_31975:
  {evex} vcvttpd2qq ymm17{k7}, ymmword ptr [r13+r12*4+64]
evex_31976:
  {evex} vcvttpd2qq ymm17{k1}{z}, ymmword ptr [r13+r12*4+64]
evex_31977:
  {evex} vcvttpd2qq ymm17{k7}{z}, ymmword ptr [r13+r12*4+64]
evex_31978:
  {evex} vcvttpd2qq ymm17{k1}, qword ptr [r13+r12*4+64]{1to4}
evex_31979:
  {evex} vcvttpd2qq ymm17{k7}, qword ptr [r13+r12*4+64]{1to4}
evex_31980:
  {evex} vcvttpd2qq ymm17{k1}{z}, qword ptr [r13+r12*4+64]{1to4}
evex_31981:
  {evex} vcvttpd2qq ymm17{k7}{z}, qword ptr [r13+r12*4+64]{1to4}
evex_31982:
  {evex} vcvttpd2qq zmm17{k1}, zmm31
evex_31983:
  {evex} vcvttpd2qq zmm17{k7}, zmm31
evex_31984:
  {evex} vcvttpd2qq zmm17{k1}{z}, zmm31
evex_31985:
  {evex} vcvttpd2qq zmm17{k7}{z}, zmm31
evex_31986:
  {evex} vcvttpd2qq zmm17{k1}, zmmword ptr [r13+r12*4+64]
evex_31987:
  {evex} vcvttpd2qq zmm17{k7}, zmmword ptr [r13+r12*4+64]
evex_31988:
  {evex} vcvttpd2qq zmm17{k1}{z}, zmmword ptr [r13+r12*4+64]
evex_31989:
  {evex} vcvttpd2qq zmm17{k7}{z}, zmmword ptr [r13+r12*4+64]
evex_31990:
  {evex} vcvttpd2qq zmm17{k1}, qword ptr [r13+r12*4+64]{1to8}
evex_31991:
  {evex} vcvttpd2qq zmm17{k7}, qword ptr [r13+r12*4+64]{1to8}
evex_31992:
  {evex} vcvttpd2qq zmm17{k1}{z}, qword ptr [r13+r12*4+64]{1to8}
evex_31993:
  {evex} vcvttpd2qq zmm17{k7}{z}, qword ptr [r13+r12*4+64]{1to8}
evex_31994:
  {evex} vcvttpd2uqq xmm17{k1}, xmm31
evex_31995:
  {evex} vcvttpd2uqq xmm17{k7}, xmm31
evex_31996:
  {evex} vcvttpd2uqq xmm17{k1}{z}, xmm31
evex_31997:
  {evex} vcvttpd2uqq xmm17{k7}{z}, xmm31
evex_31998:
  {evex} vcvttpd2uqq xmm17{k1}, xmmword ptr [r13+r12*4+64]
evex_31999:
  {evex} vcvttpd2uqq xmm17{k7}, xmmword ptr [r13+r12*4+64]
evex_32000:
  {evex} vcvttpd2uqq xmm17{k1}{z}, xmmword ptr [r13+r12*4+64]
evex_32001:
  {evex} vcvttpd2uqq xmm17{k7}{z}, xmmword ptr [r13+r12*4+64]
evex_32002:
  {evex} vcvttpd2uqq xmm17{k1}, qword ptr [r13+r12*4+64]{1to2}
evex_32003:
  {evex} vcvttpd2uqq xmm17{k7}, qword ptr [r13+r12*4+64]{1to2}
evex_32004:
  {evex} vcvttpd2uqq xmm17{k1}{z}, qword ptr [r13+r12*4+64]{1to2}
evex_32005:
  {evex} vcvttpd2uqq xmm17{k7}{z}, qword ptr [r13+r12*4+64]{1to2}
evex_32006:
  {evex} vcvttpd2uqq ymm17{k1}, ymm31
evex_32007:
  {evex} vcvttpd2uqq ymm17{k7}, ymm31
evex_32008:
  {evex} vcvttpd2uqq ymm17{k1}{z}, ymm31
evex_32009:
  {evex} vcvttpd2uqq ymm17{k7}{z}, ymm31
evex_32010:
  {evex} vcvttpd2uqq ymm17{k1}, ymmword ptr [r13+r12*4+64]
evex_32011:
  {evex} vcvttpd2uqq ymm17{k7}, ymmword ptr [r13+r12*4+64]
evex_32012:
  {evex} vcvttpd2uqq ymm17{k1}{z}, ymmword ptr [r13+r12*4+64]
evex_32013:
  {evex} vcvttpd2uqq ymm17{k7}{z}, ymmword ptr [r13+r12*4+64]
evex_32014:
  {evex} vcvttpd2uqq ymm17{k1}, qword ptr [r13+r12*4+64]{1to4}
evex_32015:
  {evex} vcvttpd2uqq ymm17{k7}, qword ptr [r13+r12*4+64]{1to4}
evex_32016:
  {evex} vcvttpd2uqq ymm17{k1}{z}, qword ptr [r13+r12*4+64]{1to4}
evex_32017:
  {evex} vcvttpd2uqq ymm17{k7}{z}, qword ptr [r13+r12*4+64]{1to4}
evex_32018:
  {evex} vcvttpd2uqq zmm17{k1}, zmm31
evex_32019:
  {evex} vcvttpd2uqq zmm17{k7}, zmm31
evex_32020:
  {evex} vcvttpd2uqq zmm17{k1}{z}, zmm31
evex_32021:
  {evex} vcvttpd2uqq zmm17{k7}{z}, zmm31
evex_32022:
  {evex} vcvttpd2uqq zmm17{k1}, zmmword ptr [r13+r12*4+64]
evex_32023:
  {evex} vcvttpd2uqq zmm17{k7}, zmmword ptr [r13+r12*4+64]
evex_32024:
  {evex} vcvttpd2uqq zmm17{k1}{z}, zmmword ptr [r13+r12*4+64]
evex_32025:
  {evex} vcvttpd2uqq zmm17{k7}{z}, zmmword ptr [r13+r12*4+64]
evex_32026:
  {evex} vcvttpd2uqq zmm17{k1}, qword ptr [r13+r12*4+64]{1to8}
evex_32027:
  {evex} vcvttpd2uqq zmm17{k7}, qword ptr [r13+r12*4+64]{1to8}
evex_32028:
  {evex} vcvttpd2uqq zmm17{k1}{z}, qword ptr [r13+r12*4+64]{1to8}
evex_32029:
  {evex} vcvttpd2uqq zmm17{k7}{z}, qword ptr [r13+r12*4+64]{1to8}
evex_32030:
  {evex} vcvtps2qq xmm17{k1}, xmm31
evex_32031:
  {evex} vcvtps2qq xmm17{k7}, xmm31
evex_32032:
  {evex} vcvtps2qq xmm17{k1}{z}, xmm31
evex_32033:
  {evex} vcvtps2qq xmm17{k7}{z}, xmm31
evex_32034:
  {evex} vcvtps2qq xmm17{k1}, qword ptr [r13+r12*4+64]
evex_32035:
  {evex} vcvtps2qq xmm17{k7}, qword ptr [r13+r12*4+64]
evex_32036:
  {evex} vcvtps2qq xmm17{k1}{z}, qword ptr [r13+r12*4+64]
evex_32037:
  {evex} vcvtps2qq xmm17{k7}{z}, qword ptr [r13+r12*4+64]
evex_32038:
  {evex} vcvtps2qq xmm17{k1}, dword ptr [r13+r12*4+64]{1to2}
evex_32039:
  {evex} vcvtps2qq xmm17{k7}, dword ptr [r13+r12*4+64]{1to2}
evex_32040:
  {evex} vcvtps2qq xmm17{k1}{z}, dword ptr [r13+r12*4+64]{1to2}
evex_32041:
  {evex} vcvtps2qq xmm17{k7}{z}, dword ptr [r13+r12*4+64]{1to2}
evex_32042:
  {evex} vcvtps2qq ymm17{k1}, xmm31
evex_32043:
  {evex} vcvtps2qq ymm17{k7}, xmm31
evex_32044:
  {evex} vcvtps2qq ymm17{k1}{z}, xmm31
evex_32045:
  {evex} vcvtps2qq ymm17{k7}{z}, xmm31
evex_32046:
  {evex} vcvtps2qq ymm17{k1}, xmmword ptr [r13+r12*4+64]
evex_32047:
  {evex} vcvtps2qq ymm17{k7}, xmmword ptr [r13+r12*4+64]
evex_32048:
  {evex} vcvtps2qq ymm17{k1}{z}, xmmword ptr [r13+r12*4+64]
evex_32049:
  {evex} vcvtps2qq ymm17{k7}{z}, xmmword ptr [r13+r12*4+64]
evex_32050:
  {evex} vcvtps2qq ymm17{k1}, dword ptr [r13+r12*4+64]{1to4}
evex_32051:
  {evex} vcvtps2qq ymm17{k7}, dword ptr [r13+r12*4+64]{1to4}
evex_32052:
  {evex} vcvtps2qq ymm17{k1}{z}, dword ptr [r13+r12*4+64]{1to4}
evex_32053:
  {evex} vcvtps2qq ymm17{k7}{z}, dword ptr [r13+r12*4+64]{1to4}
evex_32054:
  {evex} vcvtps2qq zmm17{k1}, ymm31
evex_32055:
  {evex} vcvtps2qq zmm17{k7}, ymm31
evex_32056:
  {evex} vcvtps2qq zmm17{k1}{z}, ymm31
evex_32057:
  {evex} vcvtps2qq zmm17{k7}{z}, ymm31
evex_32058:
  {evex} vcvtps2qq zmm17{k1}, ymmword ptr [r13+r12*4+64]
evex_32059:
  {evex} vcvtps2qq zmm17{k7}, ymmword ptr [r13+r12*4+64]
evex_32060:
  {evex} vcvtps2qq zmm17{k1}{z}, ymmword ptr [r13+r12*4+64]
evex_32061:
  {evex} vcvtps2qq zmm17{k7}{z}, ymmword ptr [r13+r12*4+64]
evex_32062:
  {evex} vcvtps2qq zmm17{k1}, dword ptr [r13+r12*4+64]{1to8}
evex_32063:
  {evex} vcvtps2qq zmm17{k7}, dword ptr [r13+r12*4+64]{1to8}
evex_32064:
  {evex} vcvtps2qq zmm17{k1}{z}, dword ptr [r13+r12*4+64]{1to8}
evex_32065:
  {evex} vcvtps2qq zmm17{k7}{z}, dword ptr [r13+r12*4+64]{1to8}
evex_32066:
  {evex} vcvtps2uqq xmm17{k1}, xmm31
evex_32067:
  {evex} vcvtps2uqq xmm17{k7}, xmm31
evex_32068:
  {evex} vcvtps2uqq xmm17{k1}{z}, xmm31
evex_32069:
  {evex} vcvtps2uqq xmm17{k7}{z}, xmm31
evex_32070:
  {evex} vcvtps2uqq xmm17{k1}, qword ptr [r13+r12*4+64]
evex_32071:
  {evex} vcvtps2uqq xmm17{k7}, qword ptr [r13+r12*4+64]
evex_32072:
  {evex} vcvtps2uqq xmm17{k1}{z}, qword ptr [r13+r12*4+64]
evex_32073:
  {evex} vcvtps2uqq xmm17{k7}{z}, qword ptr [r13+r12*4+64]
evex_32074:
  {evex} vcvtps2uqq xmm17{k1}, dword ptr [r13+r12*4+64]{1to2}
evex_32075:
  {evex} vcvtps2uqq xmm17{k7}, dword ptr [r13+r12*4+64]{1to2}
evex_32076:
  {evex} vcvtps2uqq xmm17{k1}{z}, dword ptr [r13+r12*4+64]{1to2}
evex_32077:
  {evex} vcvtps2uqq xmm17{k7}{z}, dword ptr [r13+r12*4+64]{1to2}
evex_32078:
  {evex} vcvtps2uqq ymm17{k1}, xmm31
evex_32079:
  {evex} vcvtps2uqq ymm17{k7}, xmm31
evex_32080:
  {evex} vcvtps2uqq ymm17{k1}{z}, xmm31
evex_32081:
  {evex} vcvtps2uqq ymm17{k7}{z}, xmm31
evex_32082:
  {evex} vcvtps2uqq ymm17{k1}, xmmword ptr [r13+r12*4+64]
evex_32083:
  {evex} vcvtps2uqq ymm17{k7}, xmmword ptr [r13+r12*4+64]
evex_32084:
  {evex} vcvtps2uqq ymm17{k1}{z}, xmmword ptr [r13+r12*4+64]
evex_32085:
  {evex} vcvtps2uqq ymm17{k7}{z}, xmmword ptr [r13+r12*4+64]
evex_32086:
  {evex} vcvtps2uqq ymm17{k1}, dword ptr [r13+r12*4+64]{1to4}
evex_32087:
  {evex} vcvtps2uqq ymm17{k7}, dword ptr [r13+r12*4+64]{1to4}
evex_32088:
  {evex} vcvtps2uqq ymm17{k1}{z}, dword ptr [r13+r12*4+64]{1to4}
evex_32089:
  {evex} vcvtps2uqq ymm17{k7}{z}, dword ptr [r13+r12*4+64]{1to4}
evex_32090:
  {evex} vcvtps2uqq zmm17{k1}, ymm31
evex_32091:
  {evex} vcvtps2uqq zmm17{k7}, ymm31
evex_32092:
  {evex} vcvtps2uqq zmm17{k1}{z}, ymm31
evex_32093:
  {evex} vcvtps2uqq zmm17{k7}{z}, ymm31
evex_32094:
  {evex} vcvtps2uqq zmm17{k1}, ymmword ptr [r13+r12*4+64]
evex_32095:
  {evex} vcvtps2uqq zmm17{k7}, ymmword ptr [r13+r12*4+64]
evex_32096:
  {evex} vcvtps2uqq zmm17{k1}{z}, ymmword ptr [r13+r12*4+64]
evex_32097:
  {evex} vcvtps2uqq zmm17{k7}{z}, ymmword ptr [r13+r12*4+64]
evex_32098:
  {evex} vcvtps2uqq zmm17{k1}, dword ptr [r13+r12*4+64]{1to8}
evex_32099:
  {evex} vcvtps2uqq zmm17{k7}, dword ptr [r13+r12*4+64]{1to8}
evex_32100:
  {evex} vcvtps2uqq zmm17{k1}{z}, dword ptr [r13+r12*4+64]{1to8}
evex_32101:
  {evex} vcvtps2uqq zmm17{k7}{z}, dword ptr [r13+r12*4+64]{1to8}
evex_32102:
  {evex} vcvttps2qq xmm17{k1}, xmm31
evex_32103:
  {evex} vcvttps2qq xmm17{k7}, xmm31
evex_32104:
  {evex} vcvttps2qq xmm17{k1}{z}, xmm31
evex_32105:
  {evex} vcvttps2qq xmm17{k7}{z}, xmm31
evex_32106:
  {evex} vcvttps2qq xmm17{k1}, qword ptr [r13+r12*4+64]
evex_32107:
  {evex} vcvttps2qq xmm17{k7}, qword ptr [r13+r12*4+64]
evex_32108:
  {evex} vcvttps2qq xmm17{k1}{z}, qword ptr [r13+r12*4+64]
evex_32109:
  {evex} vcvttps2qq xmm17{k7}{z}, qword ptr [r13+r12*4+64]
evex_32110:
  {evex} vcvttps2qq xmm17{k1}, dword ptr [r13+r12*4+64]{1to2}
evex_32111:
  {evex} vcvttps2qq xmm17{k7}, dword ptr [r13+r12*4+64]{1to2}
evex_32112:
  {evex} vcvttps2qq xmm17{k1}{z}, dword ptr [r13+r12*4+64]{1to2}
evex_32113:
  {evex} vcvttps2qq xmm17{k7}{z}, dword ptr [r13+r12*4+64]{1to2}
evex_32114:
  {evex} vcvttps2qq ymm17{k1}, xmm31
evex_32115:
  {evex} vcvttps2qq ymm17{k7}, xmm31
evex_32116:
  {evex} vcvttps2qq ymm17{k1}{z}, xmm31
evex_32117:
  {evex} vcvttps2qq ymm17{k7}{z}, xmm31
evex_32118:
  {evex} vcvttps2qq ymm17{k1}, xmmword ptr [r13+r12*4+64]
evex_32119:
  {evex} vcvttps2qq ymm17{k7}, xmmword ptr [r13+r12*4+64]
evex_32120:
  {evex} vcvttps2qq ymm17{k1}{z}, xmmword ptr [r13+r12*4+64]
evex_32121:
  {evex} vcvttps2qq ymm17{k7}{z}, xmmword ptr [r13+r12*4+64]
evex_32122:
  {evex} vcvttps2qq ymm17{k1}, dword ptr [r13+r12*4+64]{1to4}
evex_32123:
  {evex} vcvttps2qq ymm17{k7}, dword ptr [r13+r12*4+64]{1to4}
evex_32124:
  {evex} vcvttps2qq ymm17{k1}{z}, dword ptr [r13+r12*4+64]{1to4}
evex_32125:
  {evex} vcvttps2qq ymm17{k7}{z}, dword ptr [r13+r12*4+64]{1to4}
evex_32126:
  {evex} vcvttps2qq zmm17{k1}, ymm31
evex_32127:
  {evex} vcvttps2qq zmm17{k7}, ymm31
evex_32128:
  {evex} vcvttps2qq zmm17{k1}{z}, ymm31
evex_32129:
  {evex} vcvttps2qq zmm17{k7}{z}, ymm31
evex_32130:
  {evex} vcvttps2qq zmm17{k1}, ymmword ptr [r13+r12*4+64]
evex_32131:
  {evex} vcvttps2qq zmm17{k7}, ymmword ptr [r13+r12*4+64]
evex_32132:
  {evex} vcvttps2qq zmm17{k1}{z}, ymmword ptr [r13+r12*4+64]
evex_32133:
  {evex} vcvttps2qq zmm17{k7}{z}, ymmword ptr [r13+r12*4+64]
evex_32134:
  {evex} vcvttps2qq zmm17{k1}, dword ptr [r13+r12*4+64]{1to8}
evex_32135:
  {evex} vcvttps2qq zmm17{k7}, dword ptr [r13+r12*4+64]{1to8}
evex_32136:
  {evex} vcvttps2qq zmm17{k1}{z}, dword ptr [r13+r12*4+64]{1to8}
evex_32137:
  {evex} vcvttps2qq zmm17{k7}{z}, dword ptr [r13+r12*4+64]{1to8}
evex_32138:
  {evex} vcvttps2uqq xmm17{k1}, xmm31
evex_32139:
  {evex} vcvttps2uqq xmm17{k7}, xmm31
evex_32140:
  {evex} vcvttps2uqq xmm17{k1}{z}, xmm31
evex_32141:
  {evex} vcvttps2uqq xmm17{k7}{z}, xmm31
evex_32142:
  {evex} vcvttps2uqq xmm17{k1}, qword ptr [r13+r12*4+64]
evex_32143:
  {evex} vcvttps2uqq xmm17{k7}, qword ptr [r13+r12*4+64]
evex_32144:
  {evex} vcvttps2uqq xmm17{k1}{z}, qword ptr [r13+r12*4+64]
evex_32145:
  {evex} vcvttps2uqq xmm17{k7}{z}, qword ptr [r13+r12*4+64]
evex_32146:
  {evex} vcvttps2uqq xmm17{k1}, dword ptr [r13+r12*4+64]{1to2}
evex_32147:
  {evex} vcvttps2uqq xmm17{k7}, dword ptr [r13+r12*4+64]{1to2}
evex_32148:
  {evex} vcvttps2uqq xmm17{k1}{z}, dword ptr [r13+r12*4+64]{1to2}
evex_32149:
  {evex} vcvttps2uqq xmm17{k7}{z}, dword ptr [r13+r12*4+64]{1to2}
evex_32150:
  {evex} vcvttps2uqq ymm17{k1}, xmm31
evex_32151:
  {evex} vcvttps2uqq ymm17{k7}, xmm31
evex_32152:
  {evex} vcvttps2uqq ymm17{k1}{z}, xmm31
evex_32153:
  {evex} vcvttps2uqq ymm17{k7}{z}, xmm31
evex_32154:
  {evex} vcvttps2uqq ymm17{k1}, xmmword ptr [r13+r12*4+64]
evex_32155:
  {evex} vcvttps2uqq ymm17{k7}, xmmword ptr [r13+r12*4+64]
evex_32156:
  {evex} vcvttps2uqq ymm17{k1}{z}, xmmword ptr [r13+r12*4+64]
evex_32157:
  {evex} vcvttps2uqq ymm17{k7}{z}, xmmword ptr [r13+r12*4+64]
evex_32158:
  {evex} vcvttps2uqq ymm17{k1}, dword ptr [r13+r12*4+64]{1to4}
evex_32159:
  {evex} vcvttps2uqq ymm17{k7}, dword ptr [r13+r12*4+64]{1to4}
evex_32160:
  {evex} vcvttps2uqq ymm17{k1}{z}, dword ptr [r13+r12*4+64]{1to4}
evex_32161:
  {evex} vcvttps2uqq ymm17{k7}{z}, dword ptr [r13+r12*4+64]{1to4}
evex_32162:
  {evex} vcvttps2uqq zmm17{k1}, ymm31
evex_32163:
  {evex} vcvttps2uqq zmm17{k7}, ymm31
evex_32164:
  {evex} vcvttps2uqq zmm17{k1}{z}, ymm31
evex_32165:
  {evex} vcvttps2uqq zmm17{k7}{z}, ymm31
evex_32166:
  {evex} vcvttps2uqq zmm17{k1}, ymmword ptr [r13+r12*4+64]
evex_32167:
  {evex} vcvttps2uqq zmm17{k7}, ymmword ptr [r13+r12*4+64]
evex_32168:
  {evex} vcvttps2uqq zmm17{k1}{z}, ymmword ptr [r13+r12*4+64]
evex_32169:
  {evex} vcvttps2uqq zmm17{k7}{z}, ymmword ptr [r13+r12*4+64]
evex_32170:
  {evex} vcvttps2uqq zmm17{k1}, dword ptr [r13+r12*4+64]{1to8}
evex_32171:
  {evex} vcvttps2uqq zmm17{k7}, dword ptr [r13+r12*4+64]{1to8}
evex_32172:
  {evex} vcvttps2uqq zmm17{k1}{z}, dword ptr [r13+r12*4+64]{1to8}
evex_32173:
  {evex} vcvttps2uqq zmm17{k7}{z}, dword ptr [r13+r12*4+64]{1to8}
evex_32174:
  {evex} vcvtqq2pd xmm17{k3}{z}, xmmword ptr [r13-2048]
evex_32175:
  {evex} vcvtqq2pd xmm17{k3}{z}, xmmword ptr [r13+2032]
evex_32176:
  {evex} vcvtqq2pd xmm17{k3}{z}, xmmword ptr [r13-2064]
evex_32177:
  {evex} vcvtqq2pd xmm17{k3}{z}, xmmword ptr [r13+2048]
evex_32178:
  {evex} vcvtqq2pd xmm17{k3}{z}, xmmword ptr [r13+17]
evex_32179:
  {evex} vcvtqq2pd xmm17{k3}{z}, xmmword ptr [r13-17]
evex_32180:
  {evex} vcvtqq2pd xmm17{k3}{z}, xmmword ptr [r13+0]
evex_32181:
  {evex} vcvtqq2pd xmm17{k3}{z}, qword ptr [r13-1024]{1to2}
evex_32182:
  {evex} vcvtqq2pd xmm17{k3}{z}, qword ptr [r13+1016]{1to2}
evex_32183:
  {evex} vcvtqq2pd xmm17{k3}{z}, qword ptr [r13-1032]{1to2}
evex_32184:
  {evex} vcvtqq2pd xmm17{k3}{z}, qword ptr [r13+1024]{1to2}
evex_32185:
  {evex} vcvtqq2pd xmm17{k3}{z}, qword ptr [r13+9]{1to2}
evex_32186:
  {evex} vcvtqq2pd xmm17{k3}{z}, qword ptr [r13-9]{1to2}
evex_32187:
  {evex} vcvtqq2pd xmm17{k3}{z}, qword ptr [r13+0]{1to2}
evex_32188:
  {evex} vcvtqq2pd ymm17{k3}{z}, ymmword ptr [r13-4096]
evex_32189:
  {evex} vcvtqq2pd ymm17{k3}{z}, ymmword ptr [r13+4064]
evex_32190:
  {evex} vcvtqq2pd ymm17{k3}{z}, ymmword ptr [r13-4128]
evex_32191:
  {evex} vcvtqq2pd ymm17{k3}{z}, ymmword ptr [r13+4096]
evex_32192:
  {evex} vcvtqq2pd ymm17{k3}{z}, ymmword ptr [r13+33]
evex_32193:
  {evex} vcvtqq2pd ymm17{k3}{z}, ymmword ptr [r13-33]
evex_32194:
  {evex} vcvtqq2pd ymm17{k3}{z}, ymmword ptr [r13+0]
evex_32195:
  {evex} vcvtqq2pd ymm17{k3}{z}, qword ptr [r13-1024]{1to4}
evex_32196:
  {evex} vcvtqq2pd ymm17{k3}{z}, qword ptr [r13+1016]{1to4}
evex_32197:
  {evex} vcvtqq2pd ymm17{k3}{z}, qword ptr [r13-1032]{1to4}
evex_32198:
  {evex} vcvtqq2pd ymm17{k3}{z}, qword ptr [r13+1024]{1to4}
evex_32199:
  {evex} vcvtqq2pd ymm17{k3}{z}, qword ptr [r13+9]{1to4}
evex_32200:
  {evex} vcvtqq2pd ymm17{k3}{z}, qword ptr [r13-9]{1to4}
evex_32201:
  {evex} vcvtqq2pd ymm17{k3}{z}, qword ptr [r13+0]{1to4}
evex_32202:
  {evex} vcvtqq2pd zmm17{k3}{z}, zmmword ptr [r13-8192]
evex_32203:
  {evex} vcvtqq2pd zmm17{k3}{z}, zmmword ptr [r13+8128]
evex_32204:
  {evex} vcvtqq2pd zmm17{k3}{z}, zmmword ptr [r13-8256]
evex_32205:
  {evex} vcvtqq2pd zmm17{k3}{z}, zmmword ptr [r13+8192]
evex_32206:
  {evex} vcvtqq2pd zmm17{k3}{z}, zmmword ptr [r13+65]
evex_32207:
  {evex} vcvtqq2pd zmm17{k3}{z}, zmmword ptr [r13-65]
evex_32208:
  {evex} vcvtqq2pd zmm17{k3}{z}, zmmword ptr [r13+0]
evex_32209:
  {evex} vcvtqq2pd zmm17{k3}{z}, qword ptr [r13-1024]{1to8}
evex_32210:
  {evex} vcvtqq2pd zmm17{k3}{z}, qword ptr [r13+1016]{1to8}
evex_32211:
  {evex} vcvtqq2pd zmm17{k3}{z}, qword ptr [r13-1032]{1to8}
evex_32212:
  {evex} vcvtqq2pd zmm17{k3}{z}, qword ptr [r13+1024]{1to8}
evex_32213:
  {evex} vcvtqq2pd zmm17{k3}{z}, qword ptr [r13+9]{1to8}
evex_32214:
  {evex} vcvtqq2pd zmm17{k3}{z}, qword ptr [r13-9]{1to8}
evex_32215:
  {evex} vcvtqq2pd zmm17{k3}{z}, qword ptr [r13+0]{1to8}
evex_32216:
  {evex} vcvtqq2ps xmm17{k3}{z}, xmmword ptr [r13-2048]
evex_32217:
  {evex} vcvtqq2ps xmm17{k3}{z}, xmmword ptr [r13+2032]
evex_32218:
  {evex} vcvtqq2ps xmm17{k3}{z}, xmmword ptr [r13-2064]
evex_32219:
  {evex} vcvtqq2ps xmm17{k3}{z}, xmmword ptr [r13+2048]
evex_32220:
  {evex} vcvtqq2ps xmm17{k3}{z}, xmmword ptr [r13+17]
evex_32221:
  {evex} vcvtqq2ps xmm17{k3}{z}, xmmword ptr [r13-17]
evex_32222:
  {evex} vcvtqq2ps xmm17{k3}{z}, xmmword ptr [r13+0]
evex_32223:
  {evex} vcvtqq2ps xmm17{k3}{z}, qword ptr [r13-1024]{1to2}
evex_32224:
  {evex} vcvtqq2ps xmm17{k3}{z}, qword ptr [r13+1016]{1to2}
evex_32225:
  {evex} vcvtqq2ps xmm17{k3}{z}, qword ptr [r13-1032]{1to2}
evex_32226:
  {evex} vcvtqq2ps xmm17{k3}{z}, qword ptr [r13+1024]{1to2}
evex_32227:
  {evex} vcvtqq2ps xmm17{k3}{z}, qword ptr [r13+9]{1to2}
evex_32228:
  {evex} vcvtqq2ps xmm17{k3}{z}, qword ptr [r13-9]{1to2}
evex_32229:
  {evex} vcvtqq2ps xmm17{k3}{z}, qword ptr [r13+0]{1to2}
evex_32230:
  {evex} vcvtqq2ps xmm17{k3}{z}, ymmword ptr [r13-4096]
evex_32231:
  {evex} vcvtqq2ps xmm17{k3}{z}, ymmword ptr [r13+4064]
evex_32232:
  {evex} vcvtqq2ps xmm17{k3}{z}, ymmword ptr [r13-4128]
evex_32233:
  {evex} vcvtqq2ps xmm17{k3}{z}, ymmword ptr [r13+4096]
evex_32234:
  {evex} vcvtqq2ps xmm17{k3}{z}, ymmword ptr [r13+33]
evex_32235:
  {evex} vcvtqq2ps xmm17{k3}{z}, ymmword ptr [r13-33]
evex_32236:
  {evex} vcvtqq2ps xmm17{k3}{z}, ymmword ptr [r13+0]
evex_32237:
  {evex} vcvtqq2ps xmm17{k3}{z}, qword ptr [r13-1024]{1to4}
evex_32238:
  {evex} vcvtqq2ps xmm17{k3}{z}, qword ptr [r13+1016]{1to4}
evex_32239:
  {evex} vcvtqq2ps xmm17{k3}{z}, qword ptr [r13-1032]{1to4}
evex_32240:
  {evex} vcvtqq2ps xmm17{k3}{z}, qword ptr [r13+1024]{1to4}
evex_32241:
  {evex} vcvtqq2ps xmm17{k3}{z}, qword ptr [r13+9]{1to4}
evex_32242:
  {evex} vcvtqq2ps xmm17{k3}{z}, qword ptr [r13-9]{1to4}
evex_32243:
  {evex} vcvtqq2ps xmm17{k3}{z}, qword ptr [r13+0]{1to4}
evex_32244:
  {evex} vcvtqq2ps ymm17{k3}{z}, zmmword ptr [r13-8192]
evex_32245:
  {evex} vcvtqq2ps ymm17{k3}{z}, zmmword ptr [r13+8128]
evex_32246:
  {evex} vcvtqq2ps ymm17{k3}{z}, zmmword ptr [r13-8256]
evex_32247:
  {evex} vcvtqq2ps ymm17{k3}{z}, zmmword ptr [r13+8192]
evex_32248:
  {evex} vcvtqq2ps ymm17{k3}{z}, zmmword ptr [r13+65]
evex_32249:
  {evex} vcvtqq2ps ymm17{k3}{z}, zmmword ptr [r13-65]
evex_32250:
  {evex} vcvtqq2ps ymm17{k3}{z}, zmmword ptr [r13+0]
evex_32251:
  {evex} vcvtqq2ps ymm17{k3}{z}, qword ptr [r13-1024]{1to8}
evex_32252:
  {evex} vcvtqq2ps ymm17{k3}{z}, qword ptr [r13+1016]{1to8}
evex_32253:
  {evex} vcvtqq2ps ymm17{k3}{z}, qword ptr [r13-1032]{1to8}
evex_32254:
  {evex} vcvtqq2ps ymm17{k3}{z}, qword ptr [r13+1024]{1to8}
evex_32255:
  {evex} vcvtqq2ps ymm17{k3}{z}, qword ptr [r13+9]{1to8}
evex_32256:
  {evex} vcvtqq2ps ymm17{k3}{z}, qword ptr [r13-9]{1to8}
evex_32257:
  {evex} vcvtqq2ps ymm17{k3}{z}, qword ptr [r13+0]{1to8}
evex_32258:
  {evex} vcvtuqq2pd xmm17{k3}{z}, xmmword ptr [r13-2048]
evex_32259:
  {evex} vcvtuqq2pd xmm17{k3}{z}, xmmword ptr [r13+2032]
evex_32260:
  {evex} vcvtuqq2pd xmm17{k3}{z}, xmmword ptr [r13-2064]
evex_32261:
  {evex} vcvtuqq2pd xmm17{k3}{z}, xmmword ptr [r13+2048]
evex_32262:
  {evex} vcvtuqq2pd xmm17{k3}{z}, xmmword ptr [r13+17]
evex_32263:
  {evex} vcvtuqq2pd xmm17{k3}{z}, xmmword ptr [r13-17]
evex_32264:
  {evex} vcvtuqq2pd xmm17{k3}{z}, xmmword ptr [r13+0]
evex_32265:
  {evex} vcvtuqq2pd xmm17{k3}{z}, qword ptr [r13-1024]{1to2}
evex_32266:
  {evex} vcvtuqq2pd xmm17{k3}{z}, qword ptr [r13+1016]{1to2}
evex_32267:
  {evex} vcvtuqq2pd xmm17{k3}{z}, qword ptr [r13-1032]{1to2}
evex_32268:
  {evex} vcvtuqq2pd xmm17{k3}{z}, qword ptr [r13+1024]{1to2}
evex_32269:
  {evex} vcvtuqq2pd xmm17{k3}{z}, qword ptr [r13+9]{1to2}
evex_32270:
  {evex} vcvtuqq2pd xmm17{k3}{z}, qword ptr [r13-9]{1to2}
evex_32271:
  {evex} vcvtuqq2pd xmm17{k3}{z}, qword ptr [r13+0]{1to2}
evex_32272:
  {evex} vcvtuqq2pd ymm17{k3}{z}, ymmword ptr [r13-4096]
evex_32273:
  {evex} vcvtuqq2pd ymm17{k3}{z}, ymmword ptr [r13+4064]
evex_32274:
  {evex} vcvtuqq2pd ymm17{k3}{z}, ymmword ptr [r13-4128]
evex_32275:
  {evex} vcvtuqq2pd ymm17{k3}{z}, ymmword ptr [r13+4096]
evex_32276:
  {evex} vcvtuqq2pd ymm17{k3}{z}, ymmword ptr [r13+33]
evex_32277:
  {evex} vcvtuqq2pd ymm17{k3}{z}, ymmword ptr [r13-33]
evex_32278:
  {evex} vcvtuqq2pd ymm17{k3}{z}, ymmword ptr [r13+0]
evex_32279:
  {evex} vcvtuqq2pd ymm17{k3}{z}, qword ptr [r13-1024]{1to4}
evex_32280:
  {evex} vcvtuqq2pd ymm17{k3}{z}, qword ptr [r13+1016]{1to4}
evex_32281:
  {evex} vcvtuqq2pd ymm17{k3}{z}, qword ptr [r13-1032]{1to4}
evex_32282:
  {evex} vcvtuqq2pd ymm17{k3}{z}, qword ptr [r13+1024]{1to4}
evex_32283:
  {evex} vcvtuqq2pd ymm17{k3}{z}, qword ptr [r13+9]{1to4}
evex_32284:
  {evex} vcvtuqq2pd ymm17{k3}{z}, qword ptr [r13-9]{1to4}
evex_32285:
  {evex} vcvtuqq2pd ymm17{k3}{z}, qword ptr [r13+0]{1to4}
evex_32286:
  {evex} vcvtuqq2pd zmm17{k3}{z}, zmmword ptr [r13-8192]
evex_32287:
  {evex} vcvtuqq2pd zmm17{k3}{z}, zmmword ptr [r13+8128]
evex_32288:
  {evex} vcvtuqq2pd zmm17{k3}{z}, zmmword ptr [r13-8256]
evex_32289:
  {evex} vcvtuqq2pd zmm17{k3}{z}, zmmword ptr [r13+8192]
evex_32290:
  {evex} vcvtuqq2pd zmm17{k3}{z}, zmmword ptr [r13+65]
evex_32291:
  {evex} vcvtuqq2pd zmm17{k3}{z}, zmmword ptr [r13-65]
evex_32292:
  {evex} vcvtuqq2pd zmm17{k3}{z}, zmmword ptr [r13+0]
evex_32293:
  {evex} vcvtuqq2pd zmm17{k3}{z}, qword ptr [r13-1024]{1to8}
evex_32294:
  {evex} vcvtuqq2pd zmm17{k3}{z}, qword ptr [r13+1016]{1to8}
evex_32295:
  {evex} vcvtuqq2pd zmm17{k3}{z}, qword ptr [r13-1032]{1to8}
evex_32296:
  {evex} vcvtuqq2pd zmm17{k3}{z}, qword ptr [r13+1024]{1to8}
evex_32297:
  {evex} vcvtuqq2pd zmm17{k3}{z}, qword ptr [r13+9]{1to8}
evex_32298:
  {evex} vcvtuqq2pd zmm17{k3}{z}, qword ptr [r13-9]{1to8}
evex_32299:
  {evex} vcvtuqq2pd zmm17{k3}{z}, qword ptr [r13+0]{1to8}
evex_32300:
  {evex} vcvtuqq2ps xmm17{k3}{z}, xmmword ptr [r13-2048]
evex_32301:
  {evex} vcvtuqq2ps xmm17{k3}{z}, xmmword ptr [r13+2032]
evex_32302:
  {evex} vcvtuqq2ps xmm17{k3}{z}, xmmword ptr [r13-2064]
evex_32303:
  {evex} vcvtuqq2ps xmm17{k3}{z}, xmmword ptr [r13+2048]
evex_32304:
  {evex} vcvtuqq2ps xmm17{k3}{z}, xmmword ptr [r13+17]
evex_32305:
  {evex} vcvtuqq2ps xmm17{k3}{z}, xmmword ptr [r13-17]
evex_32306:
  {evex} vcvtuqq2ps xmm17{k3}{z}, xmmword ptr [r13+0]
evex_32307:
  {evex} vcvtuqq2ps xmm17{k3}{z}, qword ptr [r13-1024]{1to2}
evex_32308:
  {evex} vcvtuqq2ps xmm17{k3}{z}, qword ptr [r13+1016]{1to2}
evex_32309:
  {evex} vcvtuqq2ps xmm17{k3}{z}, qword ptr [r13-1032]{1to2}
evex_32310:
  {evex} vcvtuqq2ps xmm17{k3}{z}, qword ptr [r13+1024]{1to2}
evex_32311:
  {evex} vcvtuqq2ps xmm17{k3}{z}, qword ptr [r13+9]{1to2}
evex_32312:
  {evex} vcvtuqq2ps xmm17{k3}{z}, qword ptr [r13-9]{1to2}
evex_32313:
  {evex} vcvtuqq2ps xmm17{k3}{z}, qword ptr [r13+0]{1to2}
evex_32314:
  {evex} vcvtuqq2ps xmm17{k3}{z}, ymmword ptr [r13-4096]
evex_32315:
  {evex} vcvtuqq2ps xmm17{k3}{z}, ymmword ptr [r13+4064]
evex_32316:
  {evex} vcvtuqq2ps xmm17{k3}{z}, ymmword ptr [r13-4128]
evex_32317:
  {evex} vcvtuqq2ps xmm17{k3}{z}, ymmword ptr [r13+4096]
evex_32318:
  {evex} vcvtuqq2ps xmm17{k3}{z}, ymmword ptr [r13+33]
evex_32319:
  {evex} vcvtuqq2ps xmm17{k3}{z}, ymmword ptr [r13-33]
evex_32320:
  {evex} vcvtuqq2ps xmm17{k3}{z}, ymmword ptr [r13+0]
evex_32321:
  {evex} vcvtuqq2ps xmm17{k3}{z}, qword ptr [r13-1024]{1to4}
evex_32322:
  {evex} vcvtuqq2ps xmm17{k3}{z}, qword ptr [r13+1016]{1to4}
evex_32323:
  {evex} vcvtuqq2ps xmm17{k3}{z}, qword ptr [r13-1032]{1to4}
evex_32324:
  {evex} vcvtuqq2ps xmm17{k3}{z}, qword ptr [r13+1024]{1to4}
evex_32325:
  {evex} vcvtuqq2ps xmm17{k3}{z}, qword ptr [r13+9]{1to4}
evex_32326:
  {evex} vcvtuqq2ps xmm17{k3}{z}, qword ptr [r13-9]{1to4}
evex_32327:
  {evex} vcvtuqq2ps xmm17{k3}{z}, qword ptr [r13+0]{1to4}
evex_32328:
  {evex} vcvtuqq2ps ymm17{k3}{z}, zmmword ptr [r13-8192]
evex_32329:
  {evex} vcvtuqq2ps ymm17{k3}{z}, zmmword ptr [r13+8128]
evex_32330:
  {evex} vcvtuqq2ps ymm17{k3}{z}, zmmword ptr [r13-8256]
evex_32331:
  {evex} vcvtuqq2ps ymm17{k3}{z}, zmmword ptr [r13+8192]
evex_32332:
  {evex} vcvtuqq2ps ymm17{k3}{z}, zmmword ptr [r13+65]
evex_32333:
  {evex} vcvtuqq2ps ymm17{k3}{z}, zmmword ptr [r13-65]
evex_32334:
  {evex} vcvtuqq2ps ymm17{k3}{z}, zmmword ptr [r13+0]
evex_32335:
  {evex} vcvtuqq2ps ymm17{k3}{z}, qword ptr [r13-1024]{1to8}
evex_32336:
  {evex} vcvtuqq2ps ymm17{k3}{z}, qword ptr [r13+1016]{1to8}
evex_32337:
  {evex} vcvtuqq2ps ymm17{k3}{z}, qword ptr [r13-1032]{1to8}
evex_32338:
  {evex} vcvtuqq2ps ymm17{k3}{z}, qword ptr [r13+1024]{1to8}
evex_32339:
  {evex} vcvtuqq2ps ymm17{k3}{z}, qword ptr [r13+9]{1to8}
evex_32340:
  {evex} vcvtuqq2ps ymm17{k3}{z}, qword ptr [r13-9]{1to8}
evex_32341:
  {evex} vcvtuqq2ps ymm17{k3}{z}, qword ptr [r13+0]{1to8}
evex_32342:
  {evex} vcvtpd2qq xmm17{k3}{z}, xmmword ptr [r13-2048]
evex_32343:
  {evex} vcvtpd2qq xmm17{k3}{z}, xmmword ptr [r13+2032]
evex_32344:
  {evex} vcvtpd2qq xmm17{k3}{z}, xmmword ptr [r13-2064]
evex_32345:
  {evex} vcvtpd2qq xmm17{k3}{z}, xmmword ptr [r13+2048]
evex_32346:
  {evex} vcvtpd2qq xmm17{k3}{z}, xmmword ptr [r13+17]
evex_32347:
  {evex} vcvtpd2qq xmm17{k3}{z}, xmmword ptr [r13-17]
evex_32348:
  {evex} vcvtpd2qq xmm17{k3}{z}, xmmword ptr [r13+0]
evex_32349:
  {evex} vcvtpd2qq xmm17{k3}{z}, qword ptr [r13-1024]{1to2}
evex_32350:
  {evex} vcvtpd2qq xmm17{k3}{z}, qword ptr [r13+1016]{1to2}
evex_32351:
  {evex} vcvtpd2qq xmm17{k3}{z}, qword ptr [r13-1032]{1to2}
evex_32352:
  {evex} vcvtpd2qq xmm17{k3}{z}, qword ptr [r13+1024]{1to2}
evex_32353:
  {evex} vcvtpd2qq xmm17{k3}{z}, qword ptr [r13+9]{1to2}
evex_32354:
  {evex} vcvtpd2qq xmm17{k3}{z}, qword ptr [r13-9]{1to2}
evex_32355:
  {evex} vcvtpd2qq xmm17{k3}{z}, qword ptr [r13+0]{1to2}
evex_32356:
  {evex} vcvtpd2qq ymm17{k3}{z}, ymmword ptr [r13-4096]
evex_32357:
  {evex} vcvtpd2qq ymm17{k3}{z}, ymmword ptr [r13+4064]
evex_32358:
  {evex} vcvtpd2qq ymm17{k3}{z}, ymmword ptr [r13-4128]
evex_32359:
  {evex} vcvtpd2qq ymm17{k3}{z}, ymmword ptr [r13+4096]
evex_32360:
  {evex} vcvtpd2qq ymm17{k3}{z}, ymmword ptr [r13+33]
evex_32361:
  {evex} vcvtpd2qq ymm17{k3}{z}, ymmword ptr [r13-33]
evex_32362:
  {evex} vcvtpd2qq ymm17{k3}{z}, ymmword ptr [r13+0]
evex_32363:
  {evex} vcvtpd2qq ymm17{k3}{z}, qword ptr [r13-1024]{1to4}
evex_32364:
  {evex} vcvtpd2qq ymm17{k3}{z}, qword ptr [r13+1016]{1to4}
evex_32365:
  {evex} vcvtpd2qq ymm17{k3}{z}, qword ptr [r13-1032]{1to4}
evex_32366:
  {evex} vcvtpd2qq ymm17{k3}{z}, qword ptr [r13+1024]{1to4}
evex_32367:
  {evex} vcvtpd2qq ymm17{k3}{z}, qword ptr [r13+9]{1to4}
evex_32368:
  {evex} vcvtpd2qq ymm17{k3}{z}, qword ptr [r13-9]{1to4}
evex_32369:
  {evex} vcvtpd2qq ymm17{k3}{z}, qword ptr [r13+0]{1to4}
evex_32370:
  {evex} vcvtpd2qq zmm17{k3}{z}, zmmword ptr [r13-8192]
evex_32371:
  {evex} vcvtpd2qq zmm17{k3}{z}, zmmword ptr [r13+8128]
evex_32372:
  {evex} vcvtpd2qq zmm17{k3}{z}, zmmword ptr [r13-8256]
evex_32373:
  {evex} vcvtpd2qq zmm17{k3}{z}, zmmword ptr [r13+8192]
evex_32374:
  {evex} vcvtpd2qq zmm17{k3}{z}, zmmword ptr [r13+65]
evex_32375:
  {evex} vcvtpd2qq zmm17{k3}{z}, zmmword ptr [r13-65]
evex_32376:
  {evex} vcvtpd2qq zmm17{k3}{z}, zmmword ptr [r13+0]
evex_32377:
  {evex} vcvtpd2qq zmm17{k3}{z}, qword ptr [r13-1024]{1to8}
evex_32378:
  {evex} vcvtpd2qq zmm17{k3}{z}, qword ptr [r13+1016]{1to8}
evex_32379:
  {evex} vcvtpd2qq zmm17{k3}{z}, qword ptr [r13-1032]{1to8}
evex_32380:
  {evex} vcvtpd2qq zmm17{k3}{z}, qword ptr [r13+1024]{1to8}
evex_32381:
  {evex} vcvtpd2qq zmm17{k3}{z}, qword ptr [r13+9]{1to8}
evex_32382:
  {evex} vcvtpd2qq zmm17{k3}{z}, qword ptr [r13-9]{1to8}
evex_32383:
  {evex} vcvtpd2qq zmm17{k3}{z}, qword ptr [r13+0]{1to8}
evex_32384:
  {evex} vcvtpd2uqq xmm17{k3}{z}, xmmword ptr [r13-2048]
evex_32385:
  {evex} vcvtpd2uqq xmm17{k3}{z}, xmmword ptr [r13+2032]
evex_32386:
  {evex} vcvtpd2uqq xmm17{k3}{z}, xmmword ptr [r13-2064]
evex_32387:
  {evex} vcvtpd2uqq xmm17{k3}{z}, xmmword ptr [r13+2048]
evex_32388:
  {evex} vcvtpd2uqq xmm17{k3}{z}, xmmword ptr [r13+17]
evex_32389:
  {evex} vcvtpd2uqq xmm17{k3}{z}, xmmword ptr [r13-17]
evex_32390:
  {evex} vcvtpd2uqq xmm17{k3}{z}, xmmword ptr [r13+0]
evex_32391:
  {evex} vcvtpd2uqq xmm17{k3}{z}, qword ptr [r13-1024]{1to2}
evex_32392:
  {evex} vcvtpd2uqq xmm17{k3}{z}, qword ptr [r13+1016]{1to2}
evex_32393:
  {evex} vcvtpd2uqq xmm17{k3}{z}, qword ptr [r13-1032]{1to2}
evex_32394:
  {evex} vcvtpd2uqq xmm17{k3}{z}, qword ptr [r13+1024]{1to2}
evex_32395:
  {evex} vcvtpd2uqq xmm17{k3}{z}, qword ptr [r13+9]{1to2}
evex_32396:
  {evex} vcvtpd2uqq xmm17{k3}{z}, qword ptr [r13-9]{1to2}
evex_32397:
  {evex} vcvtpd2uqq xmm17{k3}{z}, qword ptr [r13+0]{1to2}
evex_32398:
  {evex} vcvtpd2uqq ymm17{k3}{z}, ymmword ptr [r13-4096]
evex_32399:
  {evex} vcvtpd2uqq ymm17{k3}{z}, ymmword ptr [r13+4064]
evex_32400:
  {evex} vcvtpd2uqq ymm17{k3}{z}, ymmword ptr [r13-4128]
evex_32401:
  {evex} vcvtpd2uqq ymm17{k3}{z}, ymmword ptr [r13+4096]
evex_32402:
  {evex} vcvtpd2uqq ymm17{k3}{z}, ymmword ptr [r13+33]
evex_32403:
  {evex} vcvtpd2uqq ymm17{k3}{z}, ymmword ptr [r13-33]
evex_32404:
  {evex} vcvtpd2uqq ymm17{k3}{z}, ymmword ptr [r13+0]
evex_32405:
  {evex} vcvtpd2uqq ymm17{k3}{z}, qword ptr [r13-1024]{1to4}
evex_32406:
  {evex} vcvtpd2uqq ymm17{k3}{z}, qword ptr [r13+1016]{1to4}
evex_32407:
  {evex} vcvtpd2uqq ymm17{k3}{z}, qword ptr [r13-1032]{1to4}
evex_32408:
  {evex} vcvtpd2uqq ymm17{k3}{z}, qword ptr [r13+1024]{1to4}
evex_32409:
  {evex} vcvtpd2uqq ymm17{k3}{z}, qword ptr [r13+9]{1to4}
evex_32410:
  {evex} vcvtpd2uqq ymm17{k3}{z}, qword ptr [r13-9]{1to4}
evex_32411:
  {evex} vcvtpd2uqq ymm17{k3}{z}, qword ptr [r13+0]{1to4}
evex_32412:
  {evex} vcvtpd2uqq zmm17{k3}{z}, zmmword ptr [r13-8192]
evex_32413:
  {evex} vcvtpd2uqq zmm17{k3}{z}, zmmword ptr [r13+8128]
evex_32414:
  {evex} vcvtpd2uqq zmm17{k3}{z}, zmmword ptr [r13-8256]
evex_32415:
  {evex} vcvtpd2uqq zmm17{k3}{z}, zmmword ptr [r13+8192]
evex_32416:
  {evex} vcvtpd2uqq zmm17{k3}{z}, zmmword ptr [r13+65]
evex_32417:
  {evex} vcvtpd2uqq zmm17{k3}{z}, zmmword ptr [r13-65]
evex_32418:
  {evex} vcvtpd2uqq zmm17{k3}{z}, zmmword ptr [r13+0]
evex_32419:
  {evex} vcvtpd2uqq zmm17{k3}{z}, qword ptr [r13-1024]{1to8}
evex_32420:
  {evex} vcvtpd2uqq zmm17{k3}{z}, qword ptr [r13+1016]{1to8}
evex_32421:
  {evex} vcvtpd2uqq zmm17{k3}{z}, qword ptr [r13-1032]{1to8}
evex_32422:
  {evex} vcvtpd2uqq zmm17{k3}{z}, qword ptr [r13+1024]{1to8}
evex_32423:
  {evex} vcvtpd2uqq zmm17{k3}{z}, qword ptr [r13+9]{1to8}
evex_32424:
  {evex} vcvtpd2uqq zmm17{k3}{z}, qword ptr [r13-9]{1to8}
evex_32425:
  {evex} vcvtpd2uqq zmm17{k3}{z}, qword ptr [r13+0]{1to8}
evex_32426:
  {evex} vcvttpd2qq xmm17{k3}{z}, xmmword ptr [r13-2048]
evex_32427:
  {evex} vcvttpd2qq xmm17{k3}{z}, xmmword ptr [r13+2032]
evex_32428:
  {evex} vcvttpd2qq xmm17{k3}{z}, xmmword ptr [r13-2064]
evex_32429:
  {evex} vcvttpd2qq xmm17{k3}{z}, xmmword ptr [r13+2048]
evex_32430:
  {evex} vcvttpd2qq xmm17{k3}{z}, xmmword ptr [r13+17]
evex_32431:
  {evex} vcvttpd2qq xmm17{k3}{z}, xmmword ptr [r13-17]
evex_32432:
  {evex} vcvttpd2qq xmm17{k3}{z}, xmmword ptr [r13+0]
evex_32433:
  {evex} vcvttpd2qq xmm17{k3}{z}, qword ptr [r13-1024]{1to2}
evex_32434:
  {evex} vcvttpd2qq xmm17{k3}{z}, qword ptr [r13+1016]{1to2}
evex_32435:
  {evex} vcvttpd2qq xmm17{k3}{z}, qword ptr [r13-1032]{1to2}
evex_32436:
  {evex} vcvttpd2qq xmm17{k3}{z}, qword ptr [r13+1024]{1to2}
evex_32437:
  {evex} vcvttpd2qq xmm17{k3}{z}, qword ptr [r13+9]{1to2}
evex_32438:
  {evex} vcvttpd2qq xmm17{k3}{z}, qword ptr [r13-9]{1to2}
evex_32439:
  {evex} vcvttpd2qq xmm17{k3}{z}, qword ptr [r13+0]{1to2}
evex_32440:
  {evex} vcvttpd2qq ymm17{k3}{z}, ymmword ptr [r13-4096]
evex_32441:
  {evex} vcvttpd2qq ymm17{k3}{z}, ymmword ptr [r13+4064]
evex_32442:
  {evex} vcvttpd2qq ymm17{k3}{z}, ymmword ptr [r13-4128]
evex_32443:
  {evex} vcvttpd2qq ymm17{k3}{z}, ymmword ptr [r13+4096]
evex_32444:
  {evex} vcvttpd2qq ymm17{k3}{z}, ymmword ptr [r13+33]
evex_32445:
  {evex} vcvttpd2qq ymm17{k3}{z}, ymmword ptr [r13-33]
evex_32446:
  {evex} vcvttpd2qq ymm17{k3}{z}, ymmword ptr [r13+0]
evex_32447:
  {evex} vcvttpd2qq ymm17{k3}{z}, qword ptr [r13-1024]{1to4}
evex_32448:
  {evex} vcvttpd2qq ymm17{k3}{z}, qword ptr [r13+1016]{1to4}
evex_32449:
  {evex} vcvttpd2qq ymm17{k3}{z}, qword ptr [r13-1032]{1to4}
evex_32450:
  {evex} vcvttpd2qq ymm17{k3}{z}, qword ptr [r13+1024]{1to4}
evex_32451:
  {evex} vcvttpd2qq ymm17{k3}{z}, qword ptr [r13+9]{1to4}
evex_32452:
  {evex} vcvttpd2qq ymm17{k3}{z}, qword ptr [r13-9]{1to4}
evex_32453:
  {evex} vcvttpd2qq ymm17{k3}{z}, qword ptr [r13+0]{1to4}
evex_32454:
  {evex} vcvttpd2qq zmm17{k3}{z}, zmmword ptr [r13-8192]
evex_32455:
  {evex} vcvttpd2qq zmm17{k3}{z}, zmmword ptr [r13+8128]
evex_32456:
  {evex} vcvttpd2qq zmm17{k3}{z}, zmmword ptr [r13-8256]
evex_32457:
  {evex} vcvttpd2qq zmm17{k3}{z}, zmmword ptr [r13+8192]
evex_32458:
  {evex} vcvttpd2qq zmm17{k3}{z}, zmmword ptr [r13+65]
evex_32459:
  {evex} vcvttpd2qq zmm17{k3}{z}, zmmword ptr [r13-65]
evex_32460:
  {evex} vcvttpd2qq zmm17{k3}{z}, zmmword ptr [r13+0]
evex_32461:
  {evex} vcvttpd2qq zmm17{k3}{z}, qword ptr [r13-1024]{1to8}
evex_32462:
  {evex} vcvttpd2qq zmm17{k3}{z}, qword ptr [r13+1016]{1to8}
evex_32463:
  {evex} vcvttpd2qq zmm17{k3}{z}, qword ptr [r13-1032]{1to8}
evex_32464:
  {evex} vcvttpd2qq zmm17{k3}{z}, qword ptr [r13+1024]{1to8}
evex_32465:
  {evex} vcvttpd2qq zmm17{k3}{z}, qword ptr [r13+9]{1to8}
evex_32466:
  {evex} vcvttpd2qq zmm17{k3}{z}, qword ptr [r13-9]{1to8}
evex_32467:
  {evex} vcvttpd2qq zmm17{k3}{z}, qword ptr [r13+0]{1to8}
evex_32468:
  {evex} vcvttpd2uqq xmm17{k3}{z}, xmmword ptr [r13-2048]
evex_32469:
  {evex} vcvttpd2uqq xmm17{k3}{z}, xmmword ptr [r13+2032]
evex_32470:
  {evex} vcvttpd2uqq xmm17{k3}{z}, xmmword ptr [r13-2064]
evex_32471:
  {evex} vcvttpd2uqq xmm17{k3}{z}, xmmword ptr [r13+2048]
evex_32472:
  {evex} vcvttpd2uqq xmm17{k3}{z}, xmmword ptr [r13+17]
evex_32473:
  {evex} vcvttpd2uqq xmm17{k3}{z}, xmmword ptr [r13-17]
evex_32474:
  {evex} vcvttpd2uqq xmm17{k3}{z}, xmmword ptr [r13+0]
evex_32475:
  {evex} vcvttpd2uqq xmm17{k3}{z}, qword ptr [r13-1024]{1to2}
evex_32476:
  {evex} vcvttpd2uqq xmm17{k3}{z}, qword ptr [r13+1016]{1to2}
evex_32477:
  {evex} vcvttpd2uqq xmm17{k3}{z}, qword ptr [r13-1032]{1to2}
evex_32478:
  {evex} vcvttpd2uqq xmm17{k3}{z}, qword ptr [r13+1024]{1to2}
evex_32479:
  {evex} vcvttpd2uqq xmm17{k3}{z}, qword ptr [r13+9]{1to2}
evex_32480:
  {evex} vcvttpd2uqq xmm17{k3}{z}, qword ptr [r13-9]{1to2}
evex_32481:
  {evex} vcvttpd2uqq xmm17{k3}{z}, qword ptr [r13+0]{1to2}
evex_32482:
  {evex} vcvttpd2uqq ymm17{k3}{z}, ymmword ptr [r13-4096]
evex_32483:
  {evex} vcvttpd2uqq ymm17{k3}{z}, ymmword ptr [r13+4064]
evex_32484:
  {evex} vcvttpd2uqq ymm17{k3}{z}, ymmword ptr [r13-4128]
evex_32485:
  {evex} vcvttpd2uqq ymm17{k3}{z}, ymmword ptr [r13+4096]
evex_32486:
  {evex} vcvttpd2uqq ymm17{k3}{z}, ymmword ptr [r13+33]
evex_32487:
  {evex} vcvttpd2uqq ymm17{k3}{z}, ymmword ptr [r13-33]
evex_32488:
  {evex} vcvttpd2uqq ymm17{k3}{z}, ymmword ptr [r13+0]
evex_32489:
  {evex} vcvttpd2uqq ymm17{k3}{z}, qword ptr [r13-1024]{1to4}
evex_32490:
  {evex} vcvttpd2uqq ymm17{k3}{z}, qword ptr [r13+1016]{1to4}
evex_32491:
  {evex} vcvttpd2uqq ymm17{k3}{z}, qword ptr [r13-1032]{1to4}
evex_32492:
  {evex} vcvttpd2uqq ymm17{k3}{z}, qword ptr [r13+1024]{1to4}
evex_32493:
  {evex} vcvttpd2uqq ymm17{k3}{z}, qword ptr [r13+9]{1to4}
evex_32494:
  {evex} vcvttpd2uqq ymm17{k3}{z}, qword ptr [r13-9]{1to4}
evex_32495:
  {evex} vcvttpd2uqq ymm17{k3}{z}, qword ptr [r13+0]{1to4}
evex_32496:
  {evex} vcvttpd2uqq zmm17{k3}{z}, zmmword ptr [r13-8192]
evex_32497:
  {evex} vcvttpd2uqq zmm17{k3}{z}, zmmword ptr [r13+8128]
evex_32498:
  {evex} vcvttpd2uqq zmm17{k3}{z}, zmmword ptr [r13-8256]
evex_32499:
  {evex} vcvttpd2uqq zmm17{k3}{z}, zmmword ptr [r13+8192]
evex_32500:
  {evex} vcvttpd2uqq zmm17{k3}{z}, zmmword ptr [r13+65]
evex_32501:
  {evex} vcvttpd2uqq zmm17{k3}{z}, zmmword ptr [r13-65]
evex_32502:
  {evex} vcvttpd2uqq zmm17{k3}{z}, zmmword ptr [r13+0]
evex_32503:
  {evex} vcvttpd2uqq zmm17{k3}{z}, qword ptr [r13-1024]{1to8}
evex_32504:
  {evex} vcvttpd2uqq zmm17{k3}{z}, qword ptr [r13+1016]{1to8}
evex_32505:
  {evex} vcvttpd2uqq zmm17{k3}{z}, qword ptr [r13-1032]{1to8}
evex_32506:
  {evex} vcvttpd2uqq zmm17{k3}{z}, qword ptr [r13+1024]{1to8}
evex_32507:
  {evex} vcvttpd2uqq zmm17{k3}{z}, qword ptr [r13+9]{1to8}
evex_32508:
  {evex} vcvttpd2uqq zmm17{k3}{z}, qword ptr [r13-9]{1to8}
evex_32509:
  {evex} vcvttpd2uqq zmm17{k3}{z}, qword ptr [r13+0]{1to8}
evex_32510:
  {evex} vcvtps2qq xmm17{k3}{z}, qword ptr [r13-1024]
evex_32511:
  {evex} vcvtps2qq xmm17{k3}{z}, qword ptr [r13+1016]
evex_32512:
  {evex} vcvtps2qq xmm17{k3}{z}, qword ptr [r13-1032]
evex_32513:
  {evex} vcvtps2qq xmm17{k3}{z}, qword ptr [r13+1024]
evex_32514:
  {evex} vcvtps2qq xmm17{k3}{z}, qword ptr [r13+9]
evex_32515:
  {evex} vcvtps2qq xmm17{k3}{z}, qword ptr [r13-9]
evex_32516:
  {evex} vcvtps2qq xmm17{k3}{z}, qword ptr [r13+0]
evex_32517:
  {evex} vcvtps2qq xmm17{k3}{z}, dword ptr [r13-512]{1to2}
evex_32518:
  {evex} vcvtps2qq xmm17{k3}{z}, dword ptr [r13+508]{1to2}
evex_32519:
  {evex} vcvtps2qq xmm17{k3}{z}, dword ptr [r13-516]{1to2}
evex_32520:
  {evex} vcvtps2qq xmm17{k3}{z}, dword ptr [r13+512]{1to2}
evex_32521:
  {evex} vcvtps2qq xmm17{k3}{z}, dword ptr [r13+5]{1to2}
evex_32522:
  {evex} vcvtps2qq xmm17{k3}{z}, dword ptr [r13-5]{1to2}
evex_32523:
  {evex} vcvtps2qq xmm17{k3}{z}, dword ptr [r13+0]{1to2}
evex_32524:
  {evex} vcvtps2qq ymm17{k3}{z}, xmmword ptr [r13-2048]
evex_32525:
  {evex} vcvtps2qq ymm17{k3}{z}, xmmword ptr [r13+2032]
evex_32526:
  {evex} vcvtps2qq ymm17{k3}{z}, xmmword ptr [r13-2064]
evex_32527:
  {evex} vcvtps2qq ymm17{k3}{z}, xmmword ptr [r13+2048]
evex_32528:
  {evex} vcvtps2qq ymm17{k3}{z}, xmmword ptr [r13+17]
evex_32529:
  {evex} vcvtps2qq ymm17{k3}{z}, xmmword ptr [r13-17]
evex_32530:
  {evex} vcvtps2qq ymm17{k3}{z}, xmmword ptr [r13+0]
evex_32531:
  {evex} vcvtps2qq ymm17{k3}{z}, dword ptr [r13-512]{1to4}
evex_32532:
  {evex} vcvtps2qq ymm17{k3}{z}, dword ptr [r13+508]{1to4}
evex_32533:
  {evex} vcvtps2qq ymm17{k3}{z}, dword ptr [r13-516]{1to4}
evex_32534:
  {evex} vcvtps2qq ymm17{k3}{z}, dword ptr [r13+512]{1to4}
evex_32535:
  {evex} vcvtps2qq ymm17{k3}{z}, dword ptr [r13+5]{1to4}
evex_32536:
  {evex} vcvtps2qq ymm17{k3}{z}, dword ptr [r13-5]{1to4}
evex_32537:
  {evex} vcvtps2qq ymm17{k3}{z}, dword ptr [r13+0]{1to4}
evex_32538:
  {evex} vcvtps2qq zmm17{k3}{z}, ymmword ptr [r13-4096]
evex_32539:
  {evex} vcvtps2qq zmm17{k3}{z}, ymmword ptr [r13+4064]
evex_32540:
  {evex} vcvtps2qq zmm17{k3}{z}, ymmword ptr [r13-4128]
evex_32541:
  {evex} vcvtps2qq zmm17{k3}{z}, ymmword ptr [r13+4096]
evex_32542:
  {evex} vcvtps2qq zmm17{k3}{z}, ymmword ptr [r13+33]
evex_32543:
  {evex} vcvtps2qq zmm17{k3}{z}, ymmword ptr [r13-33]
evex_32544:
  {evex} vcvtps2qq zmm17{k3}{z}, ymmword ptr [r13+0]
evex_32545:
  {evex} vcvtps2qq zmm17{k3}{z}, dword ptr [r13-512]{1to8}
evex_32546:
  {evex} vcvtps2qq zmm17{k3}{z}, dword ptr [r13+508]{1to8}
evex_32547:
  {evex} vcvtps2qq zmm17{k3}{z}, dword ptr [r13-516]{1to8}
evex_32548:
  {evex} vcvtps2qq zmm17{k3}{z}, dword ptr [r13+512]{1to8}
evex_32549:
  {evex} vcvtps2qq zmm17{k3}{z}, dword ptr [r13+5]{1to8}
evex_32550:
  {evex} vcvtps2qq zmm17{k3}{z}, dword ptr [r13-5]{1to8}
evex_32551:
  {evex} vcvtps2qq zmm17{k3}{z}, dword ptr [r13+0]{1to8}
evex_32552:
  {evex} vcvtps2uqq xmm17{k3}{z}, qword ptr [r13-1024]
evex_32553:
  {evex} vcvtps2uqq xmm17{k3}{z}, qword ptr [r13+1016]
evex_32554:
  {evex} vcvtps2uqq xmm17{k3}{z}, qword ptr [r13-1032]
evex_32555:
  {evex} vcvtps2uqq xmm17{k3}{z}, qword ptr [r13+1024]
evex_32556:
  {evex} vcvtps2uqq xmm17{k3}{z}, qword ptr [r13+9]
evex_32557:
  {evex} vcvtps2uqq xmm17{k3}{z}, qword ptr [r13-9]
evex_32558:
  {evex} vcvtps2uqq xmm17{k3}{z}, qword ptr [r13+0]
evex_32559:
  {evex} vcvtps2uqq xmm17{k3}{z}, dword ptr [r13-512]{1to2}
evex_32560:
  {evex} vcvtps2uqq xmm17{k3}{z}, dword ptr [r13+508]{1to2}
evex_32561:
  {evex} vcvtps2uqq xmm17{k3}{z}, dword ptr [r13-516]{1to2}
evex_32562:
  {evex} vcvtps2uqq xmm17{k3}{z}, dword ptr [r13+512]{1to2}
evex_32563:
  {evex} vcvtps2uqq xmm17{k3}{z}, dword ptr [r13+5]{1to2}
evex_32564:
  {evex} vcvtps2uqq xmm17{k3}{z}, dword ptr [r13-5]{1to2}
evex_32565:
  {evex} vcvtps2uqq xmm17{k3}{z}, dword ptr [r13+0]{1to2}
evex_32566:
  {evex} vcvtps2uqq ymm17{k3}{z}, xmmword ptr [r13-2048]
evex_32567:
  {evex} vcvtps2uqq ymm17{k3}{z}, xmmword ptr [r13+2032]
evex_32568:
  {evex} vcvtps2uqq ymm17{k3}{z}, xmmword ptr [r13-2064]
evex_32569:
  {evex} vcvtps2uqq ymm17{k3}{z}, xmmword ptr [r13+2048]
evex_32570:
  {evex} vcvtps2uqq ymm17{k3}{z}, xmmword ptr [r13+17]
evex_32571:
  {evex} vcvtps2uqq ymm17{k3}{z}, xmmword ptr [r13-17]
evex_32572:
  {evex} vcvtps2uqq ymm17{k3}{z}, xmmword ptr [r13+0]
evex_32573:
  {evex} vcvtps2uqq ymm17{k3}{z}, dword ptr [r13-512]{1to4}
evex_32574:
  {evex} vcvtps2uqq ymm17{k3}{z}, dword ptr [r13+508]{1to4}
evex_32575:
  {evex} vcvtps2uqq ymm17{k3}{z}, dword ptr [r13-516]{1to4}
evex_32576:
  {evex} vcvtps2uqq ymm17{k3}{z}, dword ptr [r13+512]{1to4}
evex_32577:
  {evex} vcvtps2uqq ymm17{k3}{z}, dword ptr [r13+5]{1to4}
evex_32578:
  {evex} vcvtps2uqq ymm17{k3}{z}, dword ptr [r13-5]{1to4}
evex_32579:
  {evex} vcvtps2uqq ymm17{k3}{z}, dword ptr [r13+0]{1to4}
evex_32580:
  {evex} vcvtps2uqq zmm17{k3}{z}, ymmword ptr [r13-4096]
evex_32581:
  {evex} vcvtps2uqq zmm17{k3}{z}, ymmword ptr [r13+4064]
evex_32582:
  {evex} vcvtps2uqq zmm17{k3}{z}, ymmword ptr [r13-4128]
evex_32583:
  {evex} vcvtps2uqq zmm17{k3}{z}, ymmword ptr [r13+4096]
evex_32584:
  {evex} vcvtps2uqq zmm17{k3}{z}, ymmword ptr [r13+33]
evex_32585:
  {evex} vcvtps2uqq zmm17{k3}{z}, ymmword ptr [r13-33]
evex_32586:
  {evex} vcvtps2uqq zmm17{k3}{z}, ymmword ptr [r13+0]
evex_32587:
  {evex} vcvtps2uqq zmm17{k3}{z}, dword ptr [r13-512]{1to8}
evex_32588:
  {evex} vcvtps2uqq zmm17{k3}{z}, dword ptr [r13+508]{1to8}
evex_32589:
  {evex} vcvtps2uqq zmm17{k3}{z}, dword ptr [r13-516]{1to8}
evex_32590:
  {evex} vcvtps2uqq zmm17{k3}{z}, dword ptr [r13+512]{1to8}
evex_32591:
  {evex} vcvtps2uqq zmm17{k3}{z}, dword ptr [r13+5]{1to8}
evex_32592:
  {evex} vcvtps2uqq zmm17{k3}{z}, dword ptr [r13-5]{1to8}
evex_32593:
  {evex} vcvtps2uqq zmm17{k3}{z}, dword ptr [r13+0]{1to8}
evex_32594:
  {evex} vcvttps2qq xmm17{k3}{z}, qword ptr [r13-1024]
evex_32595:
  {evex} vcvttps2qq xmm17{k3}{z}, qword ptr [r13+1016]
evex_32596:
  {evex} vcvttps2qq xmm17{k3}{z}, qword ptr [r13-1032]
evex_32597:
  {evex} vcvttps2qq xmm17{k3}{z}, qword ptr [r13+1024]
evex_32598:
  {evex} vcvttps2qq xmm17{k3}{z}, qword ptr [r13+9]
evex_32599:
  {evex} vcvttps2qq xmm17{k3}{z}, qword ptr [r13-9]
evex_32600:
  {evex} vcvttps2qq xmm17{k3}{z}, qword ptr [r13+0]
evex_32601:
  {evex} vcvttps2qq xmm17{k3}{z}, dword ptr [r13-512]{1to2}
evex_32602:
  {evex} vcvttps2qq xmm17{k3}{z}, dword ptr [r13+508]{1to2}
evex_32603:
  {evex} vcvttps2qq xmm17{k3}{z}, dword ptr [r13-516]{1to2}
evex_32604:
  {evex} vcvttps2qq xmm17{k3}{z}, dword ptr [r13+512]{1to2}
evex_32605:
  {evex} vcvttps2qq xmm17{k3}{z}, dword ptr [r13+5]{1to2}
evex_32606:
  {evex} vcvttps2qq xmm17{k3}{z}, dword ptr [r13-5]{1to2}
evex_32607:
  {evex} vcvttps2qq xmm17{k3}{z}, dword ptr [r13+0]{1to2}
evex_32608:
  {evex} vcvttps2qq ymm17{k3}{z}, xmmword ptr [r13-2048]
evex_32609:
  {evex} vcvttps2qq ymm17{k3}{z}, xmmword ptr [r13+2032]
evex_32610:
  {evex} vcvttps2qq ymm17{k3}{z}, xmmword ptr [r13-2064]
evex_32611:
  {evex} vcvttps2qq ymm17{k3}{z}, xmmword ptr [r13+2048]
evex_32612:
  {evex} vcvttps2qq ymm17{k3}{z}, xmmword ptr [r13+17]
evex_32613:
  {evex} vcvttps2qq ymm17{k3}{z}, xmmword ptr [r13-17]
evex_32614:
  {evex} vcvttps2qq ymm17{k3}{z}, xmmword ptr [r13+0]
evex_32615:
  {evex} vcvttps2qq ymm17{k3}{z}, dword ptr [r13-512]{1to4}
evex_32616:
  {evex} vcvttps2qq ymm17{k3}{z}, dword ptr [r13+508]{1to4}
evex_32617:
  {evex} vcvttps2qq ymm17{k3}{z}, dword ptr [r13-516]{1to4}
evex_32618:
  {evex} vcvttps2qq ymm17{k3}{z}, dword ptr [r13+512]{1to4}
evex_32619:
  {evex} vcvttps2qq ymm17{k3}{z}, dword ptr [r13+5]{1to4}
evex_32620:
  {evex} vcvttps2qq ymm17{k3}{z}, dword ptr [r13-5]{1to4}
evex_32621:
  {evex} vcvttps2qq ymm17{k3}{z}, dword ptr [r13+0]{1to4}
evex_32622:
  {evex} vcvttps2qq zmm17{k3}{z}, ymmword ptr [r13-4096]
evex_32623:
  {evex} vcvttps2qq zmm17{k3}{z}, ymmword ptr [r13+4064]
evex_32624:
  {evex} vcvttps2qq zmm17{k3}{z}, ymmword ptr [r13-4128]
evex_32625:
  {evex} vcvttps2qq zmm17{k3}{z}, ymmword ptr [r13+4096]
evex_32626:
  {evex} vcvttps2qq zmm17{k3}{z}, ymmword ptr [r13+33]
evex_32627:
  {evex} vcvttps2qq zmm17{k3}{z}, ymmword ptr [r13-33]
evex_32628:
  {evex} vcvttps2qq zmm17{k3}{z}, ymmword ptr [r13+0]
evex_32629:
  {evex} vcvttps2qq zmm17{k3}{z}, dword ptr [r13-512]{1to8}
evex_32630:
  {evex} vcvttps2qq zmm17{k3}{z}, dword ptr [r13+508]{1to8}
evex_32631:
  {evex} vcvttps2qq zmm17{k3}{z}, dword ptr [r13-516]{1to8}
evex_32632:
  {evex} vcvttps2qq zmm17{k3}{z}, dword ptr [r13+512]{1to8}
evex_32633:
  {evex} vcvttps2qq zmm17{k3}{z}, dword ptr [r13+5]{1to8}
evex_32634:
  {evex} vcvttps2qq zmm17{k3}{z}, dword ptr [r13-5]{1to8}
evex_32635:
  {evex} vcvttps2qq zmm17{k3}{z}, dword ptr [r13+0]{1to8}
evex_32636:
  {evex} vcvttps2uqq xmm17{k3}{z}, qword ptr [r13-1024]
evex_32637:
  {evex} vcvttps2uqq xmm17{k3}{z}, qword ptr [r13+1016]
evex_32638:
  {evex} vcvttps2uqq xmm17{k3}{z}, qword ptr [r13-1032]
evex_32639:
  {evex} vcvttps2uqq xmm17{k3}{z}, qword ptr [r13+1024]
evex_32640:
  {evex} vcvttps2uqq xmm17{k3}{z}, qword ptr [r13+9]
evex_32641:
  {evex} vcvttps2uqq xmm17{k3}{z}, qword ptr [r13-9]
evex_32642:
  {evex} vcvttps2uqq xmm17{k3}{z}, qword ptr [r13+0]
evex_32643:
  {evex} vcvttps2uqq xmm17{k3}{z}, dword ptr [r13-512]{1to2}
evex_32644:
  {evex} vcvttps2uqq xmm17{k3}{z}, dword ptr [r13+508]{1to2}
evex_32645:
  {evex} vcvttps2uqq xmm17{k3}{z}, dword ptr [r13-516]{1to2}
evex_32646:
  {evex} vcvttps2uqq xmm17{k3}{z}, dword ptr [r13+512]{1to2}
evex_32647:
  {evex} vcvttps2uqq xmm17{k3}{z}, dword ptr [r13+5]{1to2}
evex_32648:
  {evex} vcvttps2uqq xmm17{k3}{z}, dword ptr [r13-5]{1to2}
evex_32649:
  {evex} vcvttps2uqq xmm17{k3}{z}, dword ptr [r13+0]{1to2}
evex_32650:
  {evex} vcvttps2uqq ymm17{k3}{z}, xmmword ptr [r13-2048]
evex_32651:
  {evex} vcvttps2uqq ymm17{k3}{z}, xmmword ptr [r13+2032]
evex_32652:
  {evex} vcvttps2uqq ymm17{k3}{z}, xmmword ptr [r13-2064]
evex_32653:
  {evex} vcvttps2uqq ymm17{k3}{z}, xmmword ptr [r13+2048]
evex_32654:
  {evex} vcvttps2uqq ymm17{k3}{z}, xmmword ptr [r13+17]
evex_32655:
  {evex} vcvttps2uqq ymm17{k3}{z}, xmmword ptr [r13-17]
evex_32656:
  {evex} vcvttps2uqq ymm17{k3}{z}, xmmword ptr [r13+0]
evex_32657:
  {evex} vcvttps2uqq ymm17{k3}{z}, dword ptr [r13-512]{1to4}
evex_32658:
  {evex} vcvttps2uqq ymm17{k3}{z}, dword ptr [r13+508]{1to4}
evex_32659:
  {evex} vcvttps2uqq ymm17{k3}{z}, dword ptr [r13-516]{1to4}
evex_32660:
  {evex} vcvttps2uqq ymm17{k3}{z}, dword ptr [r13+512]{1to4}
evex_32661:
  {evex} vcvttps2uqq ymm17{k3}{z}, dword ptr [r13+5]{1to4}
evex_32662:
  {evex} vcvttps2uqq ymm17{k3}{z}, dword ptr [r13-5]{1to4}
evex_32663:
  {evex} vcvttps2uqq ymm17{k3}{z}, dword ptr [r13+0]{1to4}
evex_32664:
  {evex} vcvttps2uqq zmm17{k3}{z}, ymmword ptr [r13-4096]
evex_32665:
  {evex} vcvttps2uqq zmm17{k3}{z}, ymmword ptr [r13+4064]
evex_32666:
  {evex} vcvttps2uqq zmm17{k3}{z}, ymmword ptr [r13-4128]
evex_32667:
  {evex} vcvttps2uqq zmm17{k3}{z}, ymmword ptr [r13+4096]
evex_32668:
  {evex} vcvttps2uqq zmm17{k3}{z}, ymmword ptr [r13+33]
evex_32669:
  {evex} vcvttps2uqq zmm17{k3}{z}, ymmword ptr [r13-33]
evex_32670:
  {evex} vcvttps2uqq zmm17{k3}{z}, ymmword ptr [r13+0]
evex_32671:
  {evex} vcvttps2uqq zmm17{k3}{z}, dword ptr [r13-512]{1to8}
evex_32672:
  {evex} vcvttps2uqq zmm17{k3}{z}, dword ptr [r13+508]{1to8}
evex_32673:
  {evex} vcvttps2uqq zmm17{k3}{z}, dword ptr [r13-516]{1to8}
evex_32674:
  {evex} vcvttps2uqq zmm17{k3}{z}, dword ptr [r13+512]{1to8}
evex_32675:
  {evex} vcvttps2uqq zmm17{k3}{z}, dword ptr [r13+5]{1to8}
evex_32676:
  {evex} vcvttps2uqq zmm17{k3}{z}, dword ptr [r13-5]{1to8}
evex_32677:
  {evex} vcvttps2uqq zmm17{k3}{z}, dword ptr [r13+0]{1to8}
evex_32678:
  {evex} vcvtqq2pd zmm17{k7}, zmmword ptr [rip+64]
evex_32679:
  {evex} vcvtqq2pd zmm17{k7}, zmmword ptr [rip-128]
evex_32680:
  {evex} vcvtqq2pd zmm17{k7}, zmmword ptr [r12*4+64]
evex_32681:
  {evex} vcvtqq2pd zmm17{k7}, zmmword ptr [64]
evex_32682:
  {evex} vcvtqq2pd zmm17{k7}, zmmword ptr [2147483647]
evex_32683:
  {evex} vcvtqq2pd zmm17{k7}, zmmword ptr [-2147483648]
evex_32684:
  addr32 {evex} vcvtqq2pd zmm17{k7}, zmmword ptr [4294967295]
evex_32685:
  {evex} vcvtqq2pd zmm17{k7}, zmmword ptr [r13d+r12d*8+508]
evex_32686:
  {evex} vcvtqq2pd zmm17{k7}, zmmword ptr [r12d*4+64]
evex_32687:
  {evex} vcvtqq2pd zmm17{k7}, zmmword ptr [rsp]
evex_32688:
  {evex} vcvtqq2pd zmm17{k7}, zmmword ptr [rbp]
evex_32689:
  {evex} vcvtqq2pd zmm17{k7}, zmmword ptr [r8+r9*2-123]
evex_32690:
  {evex} vcvtqq2ps ymm17{k7}, zmmword ptr [rip+64]
evex_32691:
  {evex} vcvtqq2ps ymm17{k7}, zmmword ptr [rip-128]
evex_32692:
  {evex} vcvtqq2ps ymm17{k7}, zmmword ptr [r12*4+64]
evex_32693:
  {evex} vcvtqq2ps ymm17{k7}, zmmword ptr [64]
evex_32694:
  {evex} vcvtqq2ps ymm17{k7}, zmmword ptr [2147483647]
evex_32695:
  {evex} vcvtqq2ps ymm17{k7}, zmmword ptr [-2147483648]
evex_32696:
  addr32 {evex} vcvtqq2ps ymm17{k7}, zmmword ptr [4294967295]
evex_32697:
  {evex} vcvtqq2ps ymm17{k7}, zmmword ptr [r13d+r12d*8+508]
evex_32698:
  {evex} vcvtqq2ps ymm17{k7}, zmmword ptr [r12d*4+64]
evex_32699:
  {evex} vcvtqq2ps ymm17{k7}, zmmword ptr [rsp]
evex_32700:
  {evex} vcvtqq2ps ymm17{k7}, zmmword ptr [rbp]
evex_32701:
  {evex} vcvtqq2ps ymm17{k7}, zmmword ptr [r8+r9*2-123]
evex_32702:
  {evex} vcvtuqq2pd zmm17{k7}, zmmword ptr [rip+64]
evex_32703:
  {evex} vcvtuqq2pd zmm17{k7}, zmmword ptr [rip-128]
evex_32704:
  {evex} vcvtuqq2pd zmm17{k7}, zmmword ptr [r12*4+64]
evex_32705:
  {evex} vcvtuqq2pd zmm17{k7}, zmmword ptr [64]
evex_32706:
  {evex} vcvtuqq2pd zmm17{k7}, zmmword ptr [2147483647]
evex_32707:
  {evex} vcvtuqq2pd zmm17{k7}, zmmword ptr [-2147483648]
evex_32708:
  addr32 {evex} vcvtuqq2pd zmm17{k7}, zmmword ptr [4294967295]
evex_32709:
  {evex} vcvtuqq2pd zmm17{k7}, zmmword ptr [r13d+r12d*8+508]
evex_32710:
  {evex} vcvtuqq2pd zmm17{k7}, zmmword ptr [r12d*4+64]
evex_32711:
  {evex} vcvtuqq2pd zmm17{k7}, zmmword ptr [rsp]
evex_32712:
  {evex} vcvtuqq2pd zmm17{k7}, zmmword ptr [rbp]
evex_32713:
  {evex} vcvtuqq2pd zmm17{k7}, zmmword ptr [r8+r9*2-123]
evex_32714:
  {evex} vcvtuqq2ps ymm17{k7}, zmmword ptr [rip+64]
evex_32715:
  {evex} vcvtuqq2ps ymm17{k7}, zmmword ptr [rip-128]
evex_32716:
  {evex} vcvtuqq2ps ymm17{k7}, zmmword ptr [r12*4+64]
evex_32717:
  {evex} vcvtuqq2ps ymm17{k7}, zmmword ptr [64]
evex_32718:
  {evex} vcvtuqq2ps ymm17{k7}, zmmword ptr [2147483647]
evex_32719:
  {evex} vcvtuqq2ps ymm17{k7}, zmmword ptr [-2147483648]
evex_32720:
  addr32 {evex} vcvtuqq2ps ymm17{k7}, zmmword ptr [4294967295]
evex_32721:
  {evex} vcvtuqq2ps ymm17{k7}, zmmword ptr [r13d+r12d*8+508]
evex_32722:
  {evex} vcvtuqq2ps ymm17{k7}, zmmword ptr [r12d*4+64]
evex_32723:
  {evex} vcvtuqq2ps ymm17{k7}, zmmword ptr [rsp]
evex_32724:
  {evex} vcvtuqq2ps ymm17{k7}, zmmword ptr [rbp]
evex_32725:
  {evex} vcvtuqq2ps ymm17{k7}, zmmword ptr [r8+r9*2-123]
evex_32726:
  {evex} vcvtpd2qq zmm17{k7}, zmmword ptr [rip+64]
evex_32727:
  {evex} vcvtpd2qq zmm17{k7}, zmmword ptr [rip-128]
evex_32728:
  {evex} vcvtpd2qq zmm17{k7}, zmmword ptr [r12*4+64]
evex_32729:
  {evex} vcvtpd2qq zmm17{k7}, zmmword ptr [64]
evex_32730:
  {evex} vcvtpd2qq zmm17{k7}, zmmword ptr [2147483647]
evex_32731:
  {evex} vcvtpd2qq zmm17{k7}, zmmword ptr [-2147483648]
evex_32732:
  addr32 {evex} vcvtpd2qq zmm17{k7}, zmmword ptr [4294967295]
evex_32733:
  {evex} vcvtpd2qq zmm17{k7}, zmmword ptr [r13d+r12d*8+508]
evex_32734:
  {evex} vcvtpd2qq zmm17{k7}, zmmword ptr [r12d*4+64]
evex_32735:
  {evex} vcvtpd2qq zmm17{k7}, zmmword ptr [rsp]
evex_32736:
  {evex} vcvtpd2qq zmm17{k7}, zmmword ptr [rbp]
evex_32737:
  {evex} vcvtpd2qq zmm17{k7}, zmmword ptr [r8+r9*2-123]
evex_32738:
  {evex} vcvtpd2uqq zmm17{k7}, zmmword ptr [rip+64]
evex_32739:
  {evex} vcvtpd2uqq zmm17{k7}, zmmword ptr [rip-128]
evex_32740:
  {evex} vcvtpd2uqq zmm17{k7}, zmmword ptr [r12*4+64]
evex_32741:
  {evex} vcvtpd2uqq zmm17{k7}, zmmword ptr [64]
evex_32742:
  {evex} vcvtpd2uqq zmm17{k7}, zmmword ptr [2147483647]
evex_32743:
  {evex} vcvtpd2uqq zmm17{k7}, zmmword ptr [-2147483648]
evex_32744:
  addr32 {evex} vcvtpd2uqq zmm17{k7}, zmmword ptr [4294967295]
evex_32745:
  {evex} vcvtpd2uqq zmm17{k7}, zmmword ptr [r13d+r12d*8+508]
evex_32746:
  {evex} vcvtpd2uqq zmm17{k7}, zmmword ptr [r12d*4+64]
evex_32747:
  {evex} vcvtpd2uqq zmm17{k7}, zmmword ptr [rsp]
evex_32748:
  {evex} vcvtpd2uqq zmm17{k7}, zmmword ptr [rbp]
evex_32749:
  {evex} vcvtpd2uqq zmm17{k7}, zmmword ptr [r8+r9*2-123]
evex_32750:
  {evex} vcvttpd2qq zmm17{k7}, zmmword ptr [rip+64]
evex_32751:
  {evex} vcvttpd2qq zmm17{k7}, zmmword ptr [rip-128]
evex_32752:
  {evex} vcvttpd2qq zmm17{k7}, zmmword ptr [r12*4+64]
evex_32753:
  {evex} vcvttpd2qq zmm17{k7}, zmmword ptr [64]
evex_32754:
  {evex} vcvttpd2qq zmm17{k7}, zmmword ptr [2147483647]
evex_32755:
  {evex} vcvttpd2qq zmm17{k7}, zmmword ptr [-2147483648]
evex_32756:
  addr32 {evex} vcvttpd2qq zmm17{k7}, zmmword ptr [4294967295]
evex_32757:
  {evex} vcvttpd2qq zmm17{k7}, zmmword ptr [r13d+r12d*8+508]
evex_32758:
  {evex} vcvttpd2qq zmm17{k7}, zmmword ptr [r12d*4+64]
evex_32759:
  {evex} vcvttpd2qq zmm17{k7}, zmmword ptr [rsp]
evex_32760:
  {evex} vcvttpd2qq zmm17{k7}, zmmword ptr [rbp]
evex_32761:
  {evex} vcvttpd2qq zmm17{k7}, zmmword ptr [r8+r9*2-123]
evex_32762:
  {evex} vcvttpd2uqq zmm17{k7}, zmmword ptr [rip+64]
evex_32763:
  {evex} vcvttpd2uqq zmm17{k7}, zmmword ptr [rip-128]
evex_32764:
  {evex} vcvttpd2uqq zmm17{k7}, zmmword ptr [r12*4+64]
evex_32765:
  {evex} vcvttpd2uqq zmm17{k7}, zmmword ptr [64]
evex_32766:
  {evex} vcvttpd2uqq zmm17{k7}, zmmword ptr [2147483647]
evex_32767:
  {evex} vcvttpd2uqq zmm17{k7}, zmmword ptr [-2147483648]
evex_32768:
  addr32 {evex} vcvttpd2uqq zmm17{k7}, zmmword ptr [4294967295]
evex_32769:
  {evex} vcvttpd2uqq zmm17{k7}, zmmword ptr [r13d+r12d*8+508]
evex_32770:
  {evex} vcvttpd2uqq zmm17{k7}, zmmword ptr [r12d*4+64]
evex_32771:
  {evex} vcvttpd2uqq zmm17{k7}, zmmword ptr [rsp]
evex_32772:
  {evex} vcvttpd2uqq zmm17{k7}, zmmword ptr [rbp]
evex_32773:
  {evex} vcvttpd2uqq zmm17{k7}, zmmword ptr [r8+r9*2-123]
evex_32774:
  {evex} vcvtps2qq zmm17{k7}, ymmword ptr [rip+64]
evex_32775:
  {evex} vcvtps2qq zmm17{k7}, ymmword ptr [rip-128]
evex_32776:
  {evex} vcvtps2qq zmm17{k7}, ymmword ptr [r12*4+64]
evex_32777:
  {evex} vcvtps2qq zmm17{k7}, ymmword ptr [64]
evex_32778:
  {evex} vcvtps2qq zmm17{k7}, ymmword ptr [2147483647]
evex_32779:
  {evex} vcvtps2qq zmm17{k7}, ymmword ptr [-2147483648]
evex_32780:
  addr32 {evex} vcvtps2qq zmm17{k7}, ymmword ptr [4294967295]
evex_32781:
  {evex} vcvtps2qq zmm17{k7}, ymmword ptr [r13d+r12d*8+508]
evex_32782:
  {evex} vcvtps2qq zmm17{k7}, ymmword ptr [r12d*4+64]
evex_32783:
  {evex} vcvtps2qq zmm17{k7}, ymmword ptr [rsp]
evex_32784:
  {evex} vcvtps2qq zmm17{k7}, ymmword ptr [rbp]
evex_32785:
  {evex} vcvtps2qq zmm17{k7}, ymmword ptr [r8+r9*2-123]
evex_32786:
  {evex} vcvtps2uqq zmm17{k7}, ymmword ptr [rip+64]
evex_32787:
  {evex} vcvtps2uqq zmm17{k7}, ymmword ptr [rip-128]
evex_32788:
  {evex} vcvtps2uqq zmm17{k7}, ymmword ptr [r12*4+64]
evex_32789:
  {evex} vcvtps2uqq zmm17{k7}, ymmword ptr [64]
evex_32790:
  {evex} vcvtps2uqq zmm17{k7}, ymmword ptr [2147483647]
evex_32791:
  {evex} vcvtps2uqq zmm17{k7}, ymmword ptr [-2147483648]
evex_32792:
  addr32 {evex} vcvtps2uqq zmm17{k7}, ymmword ptr [4294967295]
evex_32793:
  {evex} vcvtps2uqq zmm17{k7}, ymmword ptr [r13d+r12d*8+508]
evex_32794:
  {evex} vcvtps2uqq zmm17{k7}, ymmword ptr [r12d*4+64]
evex_32795:
  {evex} vcvtps2uqq zmm17{k7}, ymmword ptr [rsp]
evex_32796:
  {evex} vcvtps2uqq zmm17{k7}, ymmword ptr [rbp]
evex_32797:
  {evex} vcvtps2uqq zmm17{k7}, ymmword ptr [r8+r9*2-123]
evex_32798:
  {evex} vcvttps2qq zmm17{k7}, ymmword ptr [rip+64]
evex_32799:
  {evex} vcvttps2qq zmm17{k7}, ymmword ptr [rip-128]
evex_32800:
  {evex} vcvttps2qq zmm17{k7}, ymmword ptr [r12*4+64]
evex_32801:
  {evex} vcvttps2qq zmm17{k7}, ymmword ptr [64]
evex_32802:
  {evex} vcvttps2qq zmm17{k7}, ymmword ptr [2147483647]
evex_32803:
  {evex} vcvttps2qq zmm17{k7}, ymmword ptr [-2147483648]
evex_32804:
  addr32 {evex} vcvttps2qq zmm17{k7}, ymmword ptr [4294967295]
evex_32805:
  {evex} vcvttps2qq zmm17{k7}, ymmword ptr [r13d+r12d*8+508]
evex_32806:
  {evex} vcvttps2qq zmm17{k7}, ymmword ptr [r12d*4+64]
evex_32807:
  {evex} vcvttps2qq zmm17{k7}, ymmword ptr [rsp]
evex_32808:
  {evex} vcvttps2qq zmm17{k7}, ymmword ptr [rbp]
evex_32809:
  {evex} vcvttps2qq zmm17{k7}, ymmword ptr [r8+r9*2-123]
evex_32810:
  {evex} vcvttps2uqq zmm17{k7}, ymmword ptr [rip+64]
evex_32811:
  {evex} vcvttps2uqq zmm17{k7}, ymmword ptr [rip-128]
evex_32812:
  {evex} vcvttps2uqq zmm17{k7}, ymmword ptr [r12*4+64]
evex_32813:
  {evex} vcvttps2uqq zmm17{k7}, ymmword ptr [64]
evex_32814:
  {evex} vcvttps2uqq zmm17{k7}, ymmword ptr [2147483647]
evex_32815:
  {evex} vcvttps2uqq zmm17{k7}, ymmword ptr [-2147483648]
evex_32816:
  addr32 {evex} vcvttps2uqq zmm17{k7}, ymmword ptr [4294967295]
evex_32817:
  {evex} vcvttps2uqq zmm17{k7}, ymmword ptr [r13d+r12d*8+508]
evex_32818:
  {evex} vcvttps2uqq zmm17{k7}, ymmword ptr [r12d*4+64]
evex_32819:
  {evex} vcvttps2uqq zmm17{k7}, ymmword ptr [rsp]
evex_32820:
  {evex} vcvttps2uqq zmm17{k7}, ymmword ptr [rbp]
evex_32821:
  {evex} vcvttps2uqq zmm17{k7}, ymmword ptr [r8+r9*2-123]
evex_32822:
  {evex} vcvtqq2pd xmm0{k1}, xmm0
evex_32823:
  {evex} vcvtqq2pd xmm31{k1}, xmm31
evex_32824:
  {evex} vcvtqq2pd xmm17{k1}, xmm17
evex_32825:
  {evex} vcvtqq2pd xmm2{k1}, xmm17
evex_32826:
  {evex} vcvtqq2pd xmm17{k1}, xmm2
evex_32827:
  {evex} vcvtqq2pd ymm0{k1}, ymm0
evex_32828:
  {evex} vcvtqq2pd ymm31{k1}, ymm31
evex_32829:
  {evex} vcvtqq2pd ymm17{k1}, ymm17
evex_32830:
  {evex} vcvtqq2pd ymm2{k1}, ymm17
evex_32831:
  {evex} vcvtqq2pd ymm17{k1}, ymm2
evex_32832:
  {evex} vcvtqq2pd zmm0{k1}, zmm0
evex_32833:
  {evex} vcvtqq2pd zmm31{k1}, zmm31
evex_32834:
  {evex} vcvtqq2pd zmm17{k1}, zmm17
evex_32835:
  {evex} vcvtqq2pd zmm2{k1}, zmm17
evex_32836:
  {evex} vcvtqq2pd zmm17{k1}, zmm2
evex_32837:
  {evex} vcvtqq2ps xmm0{k1}, xmm0
evex_32838:
  {evex} vcvtqq2ps xmm31{k1}, xmm31
evex_32839:
  {evex} vcvtqq2ps xmm17{k1}, xmm17
evex_32840:
  {evex} vcvtqq2ps xmm2{k1}, xmm17
evex_32841:
  {evex} vcvtqq2ps xmm17{k1}, xmm2
evex_32842:
  {evex} vcvtqq2ps xmm0{k1}, ymm0
evex_32843:
  {evex} vcvtqq2ps xmm31{k1}, ymm31
evex_32844:
  {evex} vcvtqq2ps xmm17{k1}, ymm17
evex_32845:
  {evex} vcvtqq2ps xmm2{k1}, ymm17
evex_32846:
  {evex} vcvtqq2ps xmm17{k1}, ymm2
evex_32847:
  {evex} vcvtqq2ps ymm0{k1}, zmm0
evex_32848:
  {evex} vcvtqq2ps ymm31{k1}, zmm31
evex_32849:
  {evex} vcvtqq2ps ymm17{k1}, zmm17
evex_32850:
  {evex} vcvtqq2ps ymm2{k1}, zmm17
evex_32851:
  {evex} vcvtqq2ps ymm17{k1}, zmm2
evex_32852:
  {evex} vcvtuqq2pd xmm0{k1}, xmm0
evex_32853:
  {evex} vcvtuqq2pd xmm31{k1}, xmm31
evex_32854:
  {evex} vcvtuqq2pd xmm17{k1}, xmm17
evex_32855:
  {evex} vcvtuqq2pd xmm2{k1}, xmm17
evex_32856:
  {evex} vcvtuqq2pd xmm17{k1}, xmm2
evex_32857:
  {evex} vcvtuqq2pd ymm0{k1}, ymm0
evex_32858:
  {evex} vcvtuqq2pd ymm31{k1}, ymm31
evex_32859:
  {evex} vcvtuqq2pd ymm17{k1}, ymm17
evex_32860:
  {evex} vcvtuqq2pd ymm2{k1}, ymm17
evex_32861:
  {evex} vcvtuqq2pd ymm17{k1}, ymm2
evex_32862:
  {evex} vcvtuqq2pd zmm0{k1}, zmm0
evex_32863:
  {evex} vcvtuqq2pd zmm31{k1}, zmm31
evex_32864:
  {evex} vcvtuqq2pd zmm17{k1}, zmm17
evex_32865:
  {evex} vcvtuqq2pd zmm2{k1}, zmm17
evex_32866:
  {evex} vcvtuqq2pd zmm17{k1}, zmm2
evex_32867:
  {evex} vcvtuqq2ps xmm0{k1}, xmm0
evex_32868:
  {evex} vcvtuqq2ps xmm31{k1}, xmm31
evex_32869:
  {evex} vcvtuqq2ps xmm17{k1}, xmm17
evex_32870:
  {evex} vcvtuqq2ps xmm2{k1}, xmm17
evex_32871:
  {evex} vcvtuqq2ps xmm17{k1}, xmm2
evex_32872:
  {evex} vcvtuqq2ps xmm0{k1}, ymm0
evex_32873:
  {evex} vcvtuqq2ps xmm31{k1}, ymm31
evex_32874:
  {evex} vcvtuqq2ps xmm17{k1}, ymm17
evex_32875:
  {evex} vcvtuqq2ps xmm2{k1}, ymm17
evex_32876:
  {evex} vcvtuqq2ps xmm17{k1}, ymm2
evex_32877:
  {evex} vcvtuqq2ps ymm0{k1}, zmm0
evex_32878:
  {evex} vcvtuqq2ps ymm31{k1}, zmm31
evex_32879:
  {evex} vcvtuqq2ps ymm17{k1}, zmm17
evex_32880:
  {evex} vcvtuqq2ps ymm2{k1}, zmm17
evex_32881:
  {evex} vcvtuqq2ps ymm17{k1}, zmm2
evex_32882:
  {evex} vcvtpd2qq xmm0{k1}, xmm0
evex_32883:
  {evex} vcvtpd2qq xmm31{k1}, xmm31
evex_32884:
  {evex} vcvtpd2qq xmm17{k1}, xmm17
evex_32885:
  {evex} vcvtpd2qq xmm2{k1}, xmm17
evex_32886:
  {evex} vcvtpd2qq xmm17{k1}, xmm2
evex_32887:
  {evex} vcvtpd2qq ymm0{k1}, ymm0
evex_32888:
  {evex} vcvtpd2qq ymm31{k1}, ymm31
evex_32889:
  {evex} vcvtpd2qq ymm17{k1}, ymm17
evex_32890:
  {evex} vcvtpd2qq ymm2{k1}, ymm17
evex_32891:
  {evex} vcvtpd2qq ymm17{k1}, ymm2
evex_32892:
  {evex} vcvtpd2qq zmm0{k1}, zmm0
evex_32893:
  {evex} vcvtpd2qq zmm31{k1}, zmm31
evex_32894:
  {evex} vcvtpd2qq zmm17{k1}, zmm17
evex_32895:
  {evex} vcvtpd2qq zmm2{k1}, zmm17
evex_32896:
  {evex} vcvtpd2qq zmm17{k1}, zmm2
evex_32897:
  {evex} vcvtpd2uqq xmm0{k1}, xmm0
evex_32898:
  {evex} vcvtpd2uqq xmm31{k1}, xmm31
evex_32899:
  {evex} vcvtpd2uqq xmm17{k1}, xmm17
evex_32900:
  {evex} vcvtpd2uqq xmm2{k1}, xmm17
evex_32901:
  {evex} vcvtpd2uqq xmm17{k1}, xmm2
evex_32902:
  {evex} vcvtpd2uqq ymm0{k1}, ymm0
evex_32903:
  {evex} vcvtpd2uqq ymm31{k1}, ymm31
evex_32904:
  {evex} vcvtpd2uqq ymm17{k1}, ymm17
evex_32905:
  {evex} vcvtpd2uqq ymm2{k1}, ymm17
evex_32906:
  {evex} vcvtpd2uqq ymm17{k1}, ymm2
evex_32907:
  {evex} vcvtpd2uqq zmm0{k1}, zmm0
evex_32908:
  {evex} vcvtpd2uqq zmm31{k1}, zmm31
evex_32909:
  {evex} vcvtpd2uqq zmm17{k1}, zmm17
evex_32910:
  {evex} vcvtpd2uqq zmm2{k1}, zmm17
evex_32911:
  {evex} vcvtpd2uqq zmm17{k1}, zmm2
evex_32912:
  {evex} vcvttpd2qq xmm0{k1}, xmm0
evex_32913:
  {evex} vcvttpd2qq xmm31{k1}, xmm31
evex_32914:
  {evex} vcvttpd2qq xmm17{k1}, xmm17
evex_32915:
  {evex} vcvttpd2qq xmm2{k1}, xmm17
evex_32916:
  {evex} vcvttpd2qq xmm17{k1}, xmm2
evex_32917:
  {evex} vcvttpd2qq ymm0{k1}, ymm0
evex_32918:
  {evex} vcvttpd2qq ymm31{k1}, ymm31
evex_32919:
  {evex} vcvttpd2qq ymm17{k1}, ymm17
evex_32920:
  {evex} vcvttpd2qq ymm2{k1}, ymm17
evex_32921:
  {evex} vcvttpd2qq ymm17{k1}, ymm2
evex_32922:
  {evex} vcvttpd2qq zmm0{k1}, zmm0
evex_32923:
  {evex} vcvttpd2qq zmm31{k1}, zmm31
evex_32924:
  {evex} vcvttpd2qq zmm17{k1}, zmm17
evex_32925:
  {evex} vcvttpd2qq zmm2{k1}, zmm17
evex_32926:
  {evex} vcvttpd2qq zmm17{k1}, zmm2
evex_32927:
  {evex} vcvttpd2uqq xmm0{k1}, xmm0
evex_32928:
  {evex} vcvttpd2uqq xmm31{k1}, xmm31
evex_32929:
  {evex} vcvttpd2uqq xmm17{k1}, xmm17
evex_32930:
  {evex} vcvttpd2uqq xmm2{k1}, xmm17
evex_32931:
  {evex} vcvttpd2uqq xmm17{k1}, xmm2
evex_32932:
  {evex} vcvttpd2uqq ymm0{k1}, ymm0
evex_32933:
  {evex} vcvttpd2uqq ymm31{k1}, ymm31
evex_32934:
  {evex} vcvttpd2uqq ymm17{k1}, ymm17
evex_32935:
  {evex} vcvttpd2uqq ymm2{k1}, ymm17
evex_32936:
  {evex} vcvttpd2uqq ymm17{k1}, ymm2
evex_32937:
  {evex} vcvttpd2uqq zmm0{k1}, zmm0
evex_32938:
  {evex} vcvttpd2uqq zmm31{k1}, zmm31
evex_32939:
  {evex} vcvttpd2uqq zmm17{k1}, zmm17
evex_32940:
  {evex} vcvttpd2uqq zmm2{k1}, zmm17
evex_32941:
  {evex} vcvttpd2uqq zmm17{k1}, zmm2
evex_32942:
  {evex} vcvtps2qq xmm0{k1}, xmm0
evex_32943:
  {evex} vcvtps2qq xmm31{k1}, xmm31
evex_32944:
  {evex} vcvtps2qq xmm17{k1}, xmm17
evex_32945:
  {evex} vcvtps2qq xmm2{k1}, xmm17
evex_32946:
  {evex} vcvtps2qq xmm17{k1}, xmm2
evex_32947:
  {evex} vcvtps2qq ymm0{k1}, xmm0
evex_32948:
  {evex} vcvtps2qq ymm31{k1}, xmm31
evex_32949:
  {evex} vcvtps2qq ymm17{k1}, xmm17
evex_32950:
  {evex} vcvtps2qq ymm2{k1}, xmm17
evex_32951:
  {evex} vcvtps2qq ymm17{k1}, xmm2
evex_32952:
  {evex} vcvtps2qq zmm0{k1}, ymm0
evex_32953:
  {evex} vcvtps2qq zmm31{k1}, ymm31
evex_32954:
  {evex} vcvtps2qq zmm17{k1}, ymm17
evex_32955:
  {evex} vcvtps2qq zmm2{k1}, ymm17
evex_32956:
  {evex} vcvtps2qq zmm17{k1}, ymm2
evex_32957:
  {evex} vcvtps2uqq xmm0{k1}, xmm0
evex_32958:
  {evex} vcvtps2uqq xmm31{k1}, xmm31
evex_32959:
  {evex} vcvtps2uqq xmm17{k1}, xmm17
evex_32960:
  {evex} vcvtps2uqq xmm2{k1}, xmm17
evex_32961:
  {evex} vcvtps2uqq xmm17{k1}, xmm2
evex_32962:
  {evex} vcvtps2uqq ymm0{k1}, xmm0
evex_32963:
  {evex} vcvtps2uqq ymm31{k1}, xmm31
evex_32964:
  {evex} vcvtps2uqq ymm17{k1}, xmm17
evex_32965:
  {evex} vcvtps2uqq ymm2{k1}, xmm17
evex_32966:
  {evex} vcvtps2uqq ymm17{k1}, xmm2
evex_32967:
  {evex} vcvtps2uqq zmm0{k1}, ymm0
evex_32968:
  {evex} vcvtps2uqq zmm31{k1}, ymm31
evex_32969:
  {evex} vcvtps2uqq zmm17{k1}, ymm17
evex_32970:
  {evex} vcvtps2uqq zmm2{k1}, ymm17
evex_32971:
  {evex} vcvtps2uqq zmm17{k1}, ymm2
evex_32972:
  {evex} vcvttps2qq xmm0{k1}, xmm0
evex_32973:
  {evex} vcvttps2qq xmm31{k1}, xmm31
evex_32974:
  {evex} vcvttps2qq xmm17{k1}, xmm17
evex_32975:
  {evex} vcvttps2qq xmm2{k1}, xmm17
evex_32976:
  {evex} vcvttps2qq xmm17{k1}, xmm2
evex_32977:
  {evex} vcvttps2qq ymm0{k1}, xmm0
evex_32978:
  {evex} vcvttps2qq ymm31{k1}, xmm31
evex_32979:
  {evex} vcvttps2qq ymm17{k1}, xmm17
evex_32980:
  {evex} vcvttps2qq ymm2{k1}, xmm17
evex_32981:
  {evex} vcvttps2qq ymm17{k1}, xmm2
evex_32982:
  {evex} vcvttps2qq zmm0{k1}, ymm0
evex_32983:
  {evex} vcvttps2qq zmm31{k1}, ymm31
evex_32984:
  {evex} vcvttps2qq zmm17{k1}, ymm17
evex_32985:
  {evex} vcvttps2qq zmm2{k1}, ymm17
evex_32986:
  {evex} vcvttps2qq zmm17{k1}, ymm2
evex_32987:
  {evex} vcvttps2uqq xmm0{k1}, xmm0
evex_32988:
  {evex} vcvttps2uqq xmm31{k1}, xmm31
evex_32989:
  {evex} vcvttps2uqq xmm17{k1}, xmm17
evex_32990:
  {evex} vcvttps2uqq xmm2{k1}, xmm17
evex_32991:
  {evex} vcvttps2uqq xmm17{k1}, xmm2
evex_32992:
  {evex} vcvttps2uqq ymm0{k1}, xmm0
evex_32993:
  {evex} vcvttps2uqq ymm31{k1}, xmm31
evex_32994:
  {evex} vcvttps2uqq ymm17{k1}, xmm17
evex_32995:
  {evex} vcvttps2uqq ymm2{k1}, xmm17
evex_32996:
  {evex} vcvttps2uqq ymm17{k1}, xmm2
evex_32997:
  {evex} vcvttps2uqq zmm0{k1}, ymm0
evex_32998:
  {evex} vcvttps2uqq zmm31{k1}, ymm31
evex_32999:
  {evex} vcvttps2uqq zmm17{k1}, ymm17
evex_33000:
  {evex} vcvttps2uqq zmm2{k1}, ymm17
evex_33001:
  {evex} vcvttps2uqq zmm17{k1}, ymm2
evex_33002:
  {evex} vcvtqq2pd zmm17{k7}{z}, zmm31, {rn-sae}
evex_33003:
  {evex} vcvtqq2pd zmm17{k7}{z}, zmm31, {rd-sae}
evex_33004:
  {evex} vcvtqq2pd zmm17{k7}{z}, zmm31, {ru-sae}
evex_33005:
  {evex} vcvtqq2pd zmm17{k7}{z}, zmm31, {rz-sae}
evex_33006:
  {evex} vcvtqq2ps ymm17{k7}{z}, zmm31, {rn-sae}
evex_33007:
  {evex} vcvtqq2ps ymm17{k7}{z}, zmm31, {rd-sae}
evex_33008:
  {evex} vcvtqq2ps ymm17{k7}{z}, zmm31, {ru-sae}
evex_33009:
  {evex} vcvtqq2ps ymm17{k7}{z}, zmm31, {rz-sae}
evex_33010:
  {evex} vcvtuqq2pd zmm17{k7}{z}, zmm31, {rn-sae}
evex_33011:
  {evex} vcvtuqq2pd zmm17{k7}{z}, zmm31, {rd-sae}
evex_33012:
  {evex} vcvtuqq2pd zmm17{k7}{z}, zmm31, {ru-sae}
evex_33013:
  {evex} vcvtuqq2pd zmm17{k7}{z}, zmm31, {rz-sae}
evex_33014:
  {evex} vcvtuqq2ps ymm17{k7}{z}, zmm31, {rn-sae}
evex_33015:
  {evex} vcvtuqq2ps ymm17{k7}{z}, zmm31, {rd-sae}
evex_33016:
  {evex} vcvtuqq2ps ymm17{k7}{z}, zmm31, {ru-sae}
evex_33017:
  {evex} vcvtuqq2ps ymm17{k7}{z}, zmm31, {rz-sae}
evex_33018:
  {evex} vcvtpd2qq zmm17{k7}{z}, zmm31, {rn-sae}
evex_33019:
  {evex} vcvtpd2qq zmm17{k7}{z}, zmm31, {rd-sae}
evex_33020:
  {evex} vcvtpd2qq zmm17{k7}{z}, zmm31, {ru-sae}
evex_33021:
  {evex} vcvtpd2qq zmm17{k7}{z}, zmm31, {rz-sae}
evex_33022:
  {evex} vcvtpd2uqq zmm17{k7}{z}, zmm31, {rn-sae}
evex_33023:
  {evex} vcvtpd2uqq zmm17{k7}{z}, zmm31, {rd-sae}
evex_33024:
  {evex} vcvtpd2uqq zmm17{k7}{z}, zmm31, {ru-sae}
evex_33025:
  {evex} vcvtpd2uqq zmm17{k7}{z}, zmm31, {rz-sae}
evex_33026:
  {evex} vcvttpd2qq zmm17{k7}{z}, zmm31, {sae}
evex_33027:
  {evex} vcvttpd2uqq zmm17{k7}{z}, zmm31, {sae}
evex_33028:
  {evex} vcvtps2qq zmm17{k7}{z}, ymm31, {rn-sae}
evex_33029:
  {evex} vcvtps2qq zmm17{k7}{z}, ymm31, {rd-sae}
evex_33030:
  {evex} vcvtps2qq zmm17{k7}{z}, ymm31, {ru-sae}
evex_33031:
  {evex} vcvtps2qq zmm17{k7}{z}, ymm31, {rz-sae}
evex_33032:
  {evex} vcvtps2uqq zmm17{k7}{z}, ymm31, {rn-sae}
evex_33033:
  {evex} vcvtps2uqq zmm17{k7}{z}, ymm31, {rd-sae}
evex_33034:
  {evex} vcvtps2uqq zmm17{k7}{z}, ymm31, {ru-sae}
evex_33035:
  {evex} vcvtps2uqq zmm17{k7}{z}, ymm31, {rz-sae}
evex_33036:
  {evex} vcvttps2qq zmm17{k7}{z}, ymm31, {sae}
evex_33037:
  {evex} vcvttps2uqq zmm17{k7}{z}, ymm31, {sae}
