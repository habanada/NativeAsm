.intel_syntax noprefix
.text
evex_28826:
  {evex} vandps xmm17, xmm18, xmm31
evex_28827:
  {evex} vandps xmm17{k1}, xmm18, xmm31
evex_28828:
  {evex} vandps xmm17{k7}{z}, xmm18, xmm31
evex_28829:
  {evex} vandps xmm17, xmm18, xmmword ptr [r13+r12*4+64]
evex_28830:
  {evex} vandps xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
evex_28831:
  {evex} vandps xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_28832:
  {evex} vandps xmm17, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_28833:
  {evex} vandps xmm17{k1}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_28834:
  {evex} vandps xmm17{k7}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_28835:
  {evex} vandps ymm17, ymm18, ymm31
evex_28836:
  {evex} vandps ymm17{k1}, ymm18, ymm31
evex_28837:
  {evex} vandps ymm17{k7}{z}, ymm18, ymm31
evex_28838:
  {evex} vandps ymm17, ymm18, ymmword ptr [r13+r12*4+64]
evex_28839:
  {evex} vandps ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
evex_28840:
  {evex} vandps ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_28841:
  {evex} vandps ymm17, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_28842:
  {evex} vandps ymm17{k1}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_28843:
  {evex} vandps ymm17{k7}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_28844:
  {evex} vandps zmm17, zmm18, zmm31
evex_28845:
  {evex} vandps zmm17{k1}, zmm18, zmm31
evex_28846:
  {evex} vandps zmm17{k7}{z}, zmm18, zmm31
evex_28847:
  {evex} vandps zmm17, zmm18, zmmword ptr [r13+r12*4+64]
evex_28848:
  {evex} vandps zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
evex_28849:
  {evex} vandps zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_28850:
  {evex} vandps zmm17, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_28851:
  {evex} vandps zmm17{k1}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_28852:
  {evex} vandps zmm17{k7}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_28853:
  {evex} vandpd xmm17, xmm18, xmm31
evex_28854:
  {evex} vandpd xmm17{k1}, xmm18, xmm31
evex_28855:
  {evex} vandpd xmm17{k7}{z}, xmm18, xmm31
evex_28856:
  {evex} vandpd xmm17, xmm18, xmmword ptr [r13+r12*4+64]
evex_28857:
  {evex} vandpd xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
evex_28858:
  {evex} vandpd xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_28859:
  {evex} vandpd xmm17, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_28860:
  {evex} vandpd xmm17{k1}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_28861:
  {evex} vandpd xmm17{k7}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_28862:
  {evex} vandpd ymm17, ymm18, ymm31
evex_28863:
  {evex} vandpd ymm17{k1}, ymm18, ymm31
evex_28864:
  {evex} vandpd ymm17{k7}{z}, ymm18, ymm31
evex_28865:
  {evex} vandpd ymm17, ymm18, ymmword ptr [r13+r12*4+64]
evex_28866:
  {evex} vandpd ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
evex_28867:
  {evex} vandpd ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_28868:
  {evex} vandpd ymm17, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_28869:
  {evex} vandpd ymm17{k1}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_28870:
  {evex} vandpd ymm17{k7}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_28871:
  {evex} vandpd zmm17, zmm18, zmm31
evex_28872:
  {evex} vandpd zmm17{k1}, zmm18, zmm31
evex_28873:
  {evex} vandpd zmm17{k7}{z}, zmm18, zmm31
evex_28874:
  {evex} vandpd zmm17, zmm18, zmmword ptr [r13+r12*4+64]
evex_28875:
  {evex} vandpd zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
evex_28876:
  {evex} vandpd zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_28877:
  {evex} vandpd zmm17, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_28878:
  {evex} vandpd zmm17{k1}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_28879:
  {evex} vandpd zmm17{k7}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_28880:
  {evex} vandnps xmm17, xmm18, xmm31
evex_28881:
  {evex} vandnps xmm17{k1}, xmm18, xmm31
evex_28882:
  {evex} vandnps xmm17{k7}{z}, xmm18, xmm31
evex_28883:
  {evex} vandnps xmm17, xmm18, xmmword ptr [r13+r12*4+64]
evex_28884:
  {evex} vandnps xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
evex_28885:
  {evex} vandnps xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_28886:
  {evex} vandnps xmm17, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_28887:
  {evex} vandnps xmm17{k1}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_28888:
  {evex} vandnps xmm17{k7}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_28889:
  {evex} vandnps ymm17, ymm18, ymm31
evex_28890:
  {evex} vandnps ymm17{k1}, ymm18, ymm31
evex_28891:
  {evex} vandnps ymm17{k7}{z}, ymm18, ymm31
evex_28892:
  {evex} vandnps ymm17, ymm18, ymmword ptr [r13+r12*4+64]
evex_28893:
  {evex} vandnps ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
evex_28894:
  {evex} vandnps ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_28895:
  {evex} vandnps ymm17, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_28896:
  {evex} vandnps ymm17{k1}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_28897:
  {evex} vandnps ymm17{k7}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_28898:
  {evex} vandnps zmm17, zmm18, zmm31
evex_28899:
  {evex} vandnps zmm17{k1}, zmm18, zmm31
evex_28900:
  {evex} vandnps zmm17{k7}{z}, zmm18, zmm31
evex_28901:
  {evex} vandnps zmm17, zmm18, zmmword ptr [r13+r12*4+64]
evex_28902:
  {evex} vandnps zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
evex_28903:
  {evex} vandnps zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_28904:
  {evex} vandnps zmm17, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_28905:
  {evex} vandnps zmm17{k1}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_28906:
  {evex} vandnps zmm17{k7}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_28907:
  {evex} vandnpd xmm17, xmm18, xmm31
evex_28908:
  {evex} vandnpd xmm17{k1}, xmm18, xmm31
evex_28909:
  {evex} vandnpd xmm17{k7}{z}, xmm18, xmm31
evex_28910:
  {evex} vandnpd xmm17, xmm18, xmmword ptr [r13+r12*4+64]
evex_28911:
  {evex} vandnpd xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
evex_28912:
  {evex} vandnpd xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_28913:
  {evex} vandnpd xmm17, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_28914:
  {evex} vandnpd xmm17{k1}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_28915:
  {evex} vandnpd xmm17{k7}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_28916:
  {evex} vandnpd ymm17, ymm18, ymm31
evex_28917:
  {evex} vandnpd ymm17{k1}, ymm18, ymm31
evex_28918:
  {evex} vandnpd ymm17{k7}{z}, ymm18, ymm31
evex_28919:
  {evex} vandnpd ymm17, ymm18, ymmword ptr [r13+r12*4+64]
evex_28920:
  {evex} vandnpd ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
evex_28921:
  {evex} vandnpd ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_28922:
  {evex} vandnpd ymm17, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_28923:
  {evex} vandnpd ymm17{k1}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_28924:
  {evex} vandnpd ymm17{k7}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_28925:
  {evex} vandnpd zmm17, zmm18, zmm31
evex_28926:
  {evex} vandnpd zmm17{k1}, zmm18, zmm31
evex_28927:
  {evex} vandnpd zmm17{k7}{z}, zmm18, zmm31
evex_28928:
  {evex} vandnpd zmm17, zmm18, zmmword ptr [r13+r12*4+64]
evex_28929:
  {evex} vandnpd zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
evex_28930:
  {evex} vandnpd zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_28931:
  {evex} vandnpd zmm17, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_28932:
  {evex} vandnpd zmm17{k1}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_28933:
  {evex} vandnpd zmm17{k7}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_28934:
  {evex} vorps xmm17, xmm18, xmm31
evex_28935:
  {evex} vorps xmm17{k1}, xmm18, xmm31
evex_28936:
  {evex} vorps xmm17{k7}{z}, xmm18, xmm31
evex_28937:
  {evex} vorps xmm17, xmm18, xmmword ptr [r13+r12*4+64]
evex_28938:
  {evex} vorps xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
evex_28939:
  {evex} vorps xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_28940:
  {evex} vorps xmm17, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_28941:
  {evex} vorps xmm17{k1}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_28942:
  {evex} vorps xmm17{k7}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_28943:
  {evex} vorps ymm17, ymm18, ymm31
evex_28944:
  {evex} vorps ymm17{k1}, ymm18, ymm31
evex_28945:
  {evex} vorps ymm17{k7}{z}, ymm18, ymm31
evex_28946:
  {evex} vorps ymm17, ymm18, ymmword ptr [r13+r12*4+64]
evex_28947:
  {evex} vorps ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
evex_28948:
  {evex} vorps ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_28949:
  {evex} vorps ymm17, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_28950:
  {evex} vorps ymm17{k1}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_28951:
  {evex} vorps ymm17{k7}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_28952:
  {evex} vorps zmm17, zmm18, zmm31
evex_28953:
  {evex} vorps zmm17{k1}, zmm18, zmm31
evex_28954:
  {evex} vorps zmm17{k7}{z}, zmm18, zmm31
evex_28955:
  {evex} vorps zmm17, zmm18, zmmword ptr [r13+r12*4+64]
evex_28956:
  {evex} vorps zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
evex_28957:
  {evex} vorps zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_28958:
  {evex} vorps zmm17, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_28959:
  {evex} vorps zmm17{k1}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_28960:
  {evex} vorps zmm17{k7}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_28961:
  {evex} vorpd xmm17, xmm18, xmm31
evex_28962:
  {evex} vorpd xmm17{k1}, xmm18, xmm31
evex_28963:
  {evex} vorpd xmm17{k7}{z}, xmm18, xmm31
evex_28964:
  {evex} vorpd xmm17, xmm18, xmmword ptr [r13+r12*4+64]
evex_28965:
  {evex} vorpd xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
evex_28966:
  {evex} vorpd xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_28967:
  {evex} vorpd xmm17, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_28968:
  {evex} vorpd xmm17{k1}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_28969:
  {evex} vorpd xmm17{k7}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_28970:
  {evex} vorpd ymm17, ymm18, ymm31
evex_28971:
  {evex} vorpd ymm17{k1}, ymm18, ymm31
evex_28972:
  {evex} vorpd ymm17{k7}{z}, ymm18, ymm31
evex_28973:
  {evex} vorpd ymm17, ymm18, ymmword ptr [r13+r12*4+64]
evex_28974:
  {evex} vorpd ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
evex_28975:
  {evex} vorpd ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_28976:
  {evex} vorpd ymm17, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_28977:
  {evex} vorpd ymm17{k1}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_28978:
  {evex} vorpd ymm17{k7}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_28979:
  {evex} vorpd zmm17, zmm18, zmm31
evex_28980:
  {evex} vorpd zmm17{k1}, zmm18, zmm31
evex_28981:
  {evex} vorpd zmm17{k7}{z}, zmm18, zmm31
evex_28982:
  {evex} vorpd zmm17, zmm18, zmmword ptr [r13+r12*4+64]
evex_28983:
  {evex} vorpd zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
evex_28984:
  {evex} vorpd zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_28985:
  {evex} vorpd zmm17, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_28986:
  {evex} vorpd zmm17{k1}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_28987:
  {evex} vorpd zmm17{k7}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_28988:
  {evex} vxorps xmm17, xmm18, xmm31
evex_28989:
  {evex} vxorps xmm17{k1}, xmm18, xmm31
evex_28990:
  {evex} vxorps xmm17{k7}{z}, xmm18, xmm31
evex_28991:
  {evex} vxorps xmm17, xmm18, xmmword ptr [r13+r12*4+64]
evex_28992:
  {evex} vxorps xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
evex_28993:
  {evex} vxorps xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_28994:
  {evex} vxorps xmm17, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_28995:
  {evex} vxorps xmm17{k1}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_28996:
  {evex} vxorps xmm17{k7}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_28997:
  {evex} vxorps ymm17, ymm18, ymm31
evex_28998:
  {evex} vxorps ymm17{k1}, ymm18, ymm31
evex_28999:
  {evex} vxorps ymm17{k7}{z}, ymm18, ymm31
evex_29000:
  {evex} vxorps ymm17, ymm18, ymmword ptr [r13+r12*4+64]
evex_29001:
  {evex} vxorps ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
evex_29002:
  {evex} vxorps ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_29003:
  {evex} vxorps ymm17, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_29004:
  {evex} vxorps ymm17{k1}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_29005:
  {evex} vxorps ymm17{k7}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_29006:
  {evex} vxorps zmm17, zmm18, zmm31
evex_29007:
  {evex} vxorps zmm17{k1}, zmm18, zmm31
evex_29008:
  {evex} vxorps zmm17{k7}{z}, zmm18, zmm31
evex_29009:
  {evex} vxorps zmm17, zmm18, zmmword ptr [r13+r12*4+64]
evex_29010:
  {evex} vxorps zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
evex_29011:
  {evex} vxorps zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_29012:
  {evex} vxorps zmm17, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_29013:
  {evex} vxorps zmm17{k1}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_29014:
  {evex} vxorps zmm17{k7}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_29015:
  {evex} vxorpd xmm17, xmm18, xmm31
evex_29016:
  {evex} vxorpd xmm17{k1}, xmm18, xmm31
evex_29017:
  {evex} vxorpd xmm17{k7}{z}, xmm18, xmm31
evex_29018:
  {evex} vxorpd xmm17, xmm18, xmmword ptr [r13+r12*4+64]
evex_29019:
  {evex} vxorpd xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
evex_29020:
  {evex} vxorpd xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_29021:
  {evex} vxorpd xmm17, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_29022:
  {evex} vxorpd xmm17{k1}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_29023:
  {evex} vxorpd xmm17{k7}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_29024:
  {evex} vxorpd ymm17, ymm18, ymm31
evex_29025:
  {evex} vxorpd ymm17{k1}, ymm18, ymm31
evex_29026:
  {evex} vxorpd ymm17{k7}{z}, ymm18, ymm31
evex_29027:
  {evex} vxorpd ymm17, ymm18, ymmword ptr [r13+r12*4+64]
evex_29028:
  {evex} vxorpd ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
evex_29029:
  {evex} vxorpd ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_29030:
  {evex} vxorpd ymm17, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_29031:
  {evex} vxorpd ymm17{k1}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_29032:
  {evex} vxorpd ymm17{k7}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_29033:
  {evex} vxorpd zmm17, zmm18, zmm31
evex_29034:
  {evex} vxorpd zmm17{k1}, zmm18, zmm31
evex_29035:
  {evex} vxorpd zmm17{k7}{z}, zmm18, zmm31
evex_29036:
  {evex} vxorpd zmm17, zmm18, zmmword ptr [r13+r12*4+64]
evex_29037:
  {evex} vxorpd zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
evex_29038:
  {evex} vxorpd zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_29039:
  {evex} vxorpd zmm17, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_29040:
  {evex} vxorpd zmm17{k1}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_29041:
  {evex} vxorpd zmm17{k7}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_29042:
  {evex} vpmullq xmm17, xmm18, xmm31
evex_29043:
  {evex} vpmullq xmm17{k1}, xmm18, xmm31
evex_29044:
  {evex} vpmullq xmm17{k7}{z}, xmm18, xmm31
evex_29045:
  {evex} vpmullq xmm17, xmm18, xmmword ptr [r13+r12*4+64]
evex_29046:
  {evex} vpmullq xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
evex_29047:
  {evex} vpmullq xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_29048:
  {evex} vpmullq xmm17, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_29049:
  {evex} vpmullq xmm17{k1}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_29050:
  {evex} vpmullq xmm17{k7}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_29051:
  {evex} vpmullq ymm17, ymm18, ymm31
evex_29052:
  {evex} vpmullq ymm17{k1}, ymm18, ymm31
evex_29053:
  {evex} vpmullq ymm17{k7}{z}, ymm18, ymm31
evex_29054:
  {evex} vpmullq ymm17, ymm18, ymmword ptr [r13+r12*4+64]
evex_29055:
  {evex} vpmullq ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
evex_29056:
  {evex} vpmullq ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_29057:
  {evex} vpmullq ymm17, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_29058:
  {evex} vpmullq ymm17{k1}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_29059:
  {evex} vpmullq ymm17{k7}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_29060:
  {evex} vpmullq zmm17, zmm18, zmm31
evex_29061:
  {evex} vpmullq zmm17{k1}, zmm18, zmm31
evex_29062:
  {evex} vpmullq zmm17{k7}{z}, zmm18, zmm31
evex_29063:
  {evex} vpmullq zmm17, zmm18, zmmword ptr [r13+r12*4+64]
evex_29064:
  {evex} vpmullq zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
evex_29065:
  {evex} vpmullq zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_29066:
  {evex} vpmullq zmm17, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_29067:
  {evex} vpmullq zmm17{k1}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_29068:
  {evex} vpmullq zmm17{k7}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_29069:
  {evex} vandps xmm0{k3}{z}, xmm11, xmm3
evex_29070:
  {evex} vandps xmm7{k3}{z}, xmm18, xmm20
evex_29071:
  {evex} vandps xmm8{k3}{z}, xmm19, xmm27
evex_29072:
  {evex} vandps xmm15{k3}{z}, xmm26, xmm12
evex_29073:
  {evex} vandps xmm16{k3}{z}, xmm27, xmm19
evex_29074:
  {evex} vandps xmm23{k3}{z}, xmm2, xmm4
evex_29075:
  {evex} vandps xmm24{k3}{z}, xmm3, xmm11
evex_29076:
  {evex} vandps xmm31{k3}{z}, xmm10, xmm28
evex_29077:
  {evex} vandps ymm0{k3}{z}, ymm11, ymm3
evex_29078:
  {evex} vandps ymm7{k3}{z}, ymm18, ymm20
evex_29079:
  {evex} vandps ymm8{k3}{z}, ymm19, ymm27
evex_29080:
  {evex} vandps ymm15{k3}{z}, ymm26, ymm12
evex_29081:
  {evex} vandps ymm16{k3}{z}, ymm27, ymm19
evex_29082:
  {evex} vandps ymm23{k3}{z}, ymm2, ymm4
evex_29083:
  {evex} vandps ymm24{k3}{z}, ymm3, ymm11
evex_29084:
  {evex} vandps ymm31{k3}{z}, ymm10, ymm28
evex_29085:
  {evex} vandps zmm0{k3}{z}, zmm11, zmm3
evex_29086:
  {evex} vandps zmm1{k3}{z}, zmm12, zmm10
evex_29087:
  {evex} vandps zmm2{k3}{z}, zmm13, zmm17
evex_29088:
  {evex} vandps zmm3{k3}{z}, zmm14, zmm24
evex_29089:
  {evex} vandps zmm4{k3}{z}, zmm15, zmm31
evex_29090:
  {evex} vandps zmm5{k3}{z}, zmm16, zmm6
evex_29091:
  {evex} vandps zmm6{k3}{z}, zmm17, zmm13
evex_29092:
  {evex} vandps zmm7{k3}{z}, zmm18, zmm20
evex_29093:
  {evex} vandps zmm8{k3}{z}, zmm19, zmm27
evex_29094:
  {evex} vandps zmm9{k3}{z}, zmm20, zmm2
evex_29095:
  {evex} vandps zmm10{k3}{z}, zmm21, zmm9
evex_29096:
  {evex} vandps zmm11{k3}{z}, zmm22, zmm16
evex_29097:
  {evex} vandps zmm12{k3}{z}, zmm23, zmm23
evex_29098:
  {evex} vandps zmm13{k3}{z}, zmm24, zmm30
evex_29099:
  {evex} vandps zmm14{k3}{z}, zmm25, zmm5
evex_29100:
  {evex} vandps zmm15{k3}{z}, zmm26, zmm12
evex_29101:
  {evex} vandps zmm16{k3}{z}, zmm27, zmm19
evex_29102:
  {evex} vandps zmm17{k3}{z}, zmm28, zmm26
evex_29103:
  {evex} vandps zmm18{k3}{z}, zmm29, zmm1
evex_29104:
  {evex} vandps zmm19{k3}{z}, zmm30, zmm8
evex_29105:
  {evex} vandps zmm20{k3}{z}, zmm31, zmm15
evex_29106:
  {evex} vandps zmm21{k3}{z}, zmm0, zmm22
evex_29107:
  {evex} vandps zmm22{k3}{z}, zmm1, zmm29
evex_29108:
  {evex} vandps zmm23{k3}{z}, zmm2, zmm4
evex_29109:
  {evex} vandps zmm24{k3}{z}, zmm3, zmm11
evex_29110:
  {evex} vandps zmm25{k3}{z}, zmm4, zmm18
evex_29111:
  {evex} vandps zmm26{k3}{z}, zmm5, zmm25
evex_29112:
  {evex} vandps zmm27{k3}{z}, zmm6, zmm0
evex_29113:
  {evex} vandps zmm28{k3}{z}, zmm7, zmm7
evex_29114:
  {evex} vandps zmm29{k3}{z}, zmm8, zmm14
evex_29115:
  {evex} vandps zmm30{k3}{z}, zmm9, zmm21
evex_29116:
  {evex} vandps zmm31{k3}{z}, zmm10, zmm28
evex_29117:
  {evex} vandpd xmm0{k3}{z}, xmm11, xmm3
evex_29118:
  {evex} vandpd xmm7{k3}{z}, xmm18, xmm20
evex_29119:
  {evex} vandpd xmm8{k3}{z}, xmm19, xmm27
evex_29120:
  {evex} vandpd xmm15{k3}{z}, xmm26, xmm12
evex_29121:
  {evex} vandpd xmm16{k3}{z}, xmm27, xmm19
evex_29122:
  {evex} vandpd xmm23{k3}{z}, xmm2, xmm4
evex_29123:
  {evex} vandpd xmm24{k3}{z}, xmm3, xmm11
evex_29124:
  {evex} vandpd xmm31{k3}{z}, xmm10, xmm28
evex_29125:
  {evex} vandpd ymm0{k3}{z}, ymm11, ymm3
evex_29126:
  {evex} vandpd ymm7{k3}{z}, ymm18, ymm20
evex_29127:
  {evex} vandpd ymm8{k3}{z}, ymm19, ymm27
evex_29128:
  {evex} vandpd ymm15{k3}{z}, ymm26, ymm12
evex_29129:
  {evex} vandpd ymm16{k3}{z}, ymm27, ymm19
evex_29130:
  {evex} vandpd ymm23{k3}{z}, ymm2, ymm4
evex_29131:
  {evex} vandpd ymm24{k3}{z}, ymm3, ymm11
evex_29132:
  {evex} vandpd ymm31{k3}{z}, ymm10, ymm28
evex_29133:
  {evex} vandpd zmm0{k3}{z}, zmm11, zmm3
evex_29134:
  {evex} vandpd zmm1{k3}{z}, zmm12, zmm10
evex_29135:
  {evex} vandpd zmm2{k3}{z}, zmm13, zmm17
evex_29136:
  {evex} vandpd zmm3{k3}{z}, zmm14, zmm24
evex_29137:
  {evex} vandpd zmm4{k3}{z}, zmm15, zmm31
evex_29138:
  {evex} vandpd zmm5{k3}{z}, zmm16, zmm6
evex_29139:
  {evex} vandpd zmm6{k3}{z}, zmm17, zmm13
evex_29140:
  {evex} vandpd zmm7{k3}{z}, zmm18, zmm20
evex_29141:
  {evex} vandpd zmm8{k3}{z}, zmm19, zmm27
evex_29142:
  {evex} vandpd zmm9{k3}{z}, zmm20, zmm2
evex_29143:
  {evex} vandpd zmm10{k3}{z}, zmm21, zmm9
evex_29144:
  {evex} vandpd zmm11{k3}{z}, zmm22, zmm16
evex_29145:
  {evex} vandpd zmm12{k3}{z}, zmm23, zmm23
evex_29146:
  {evex} vandpd zmm13{k3}{z}, zmm24, zmm30
evex_29147:
  {evex} vandpd zmm14{k3}{z}, zmm25, zmm5
evex_29148:
  {evex} vandpd zmm15{k3}{z}, zmm26, zmm12
evex_29149:
  {evex} vandpd zmm16{k3}{z}, zmm27, zmm19
evex_29150:
  {evex} vandpd zmm17{k3}{z}, zmm28, zmm26
evex_29151:
  {evex} vandpd zmm18{k3}{z}, zmm29, zmm1
evex_29152:
  {evex} vandpd zmm19{k3}{z}, zmm30, zmm8
evex_29153:
  {evex} vandpd zmm20{k3}{z}, zmm31, zmm15
evex_29154:
  {evex} vandpd zmm21{k3}{z}, zmm0, zmm22
evex_29155:
  {evex} vandpd zmm22{k3}{z}, zmm1, zmm29
evex_29156:
  {evex} vandpd zmm23{k3}{z}, zmm2, zmm4
evex_29157:
  {evex} vandpd zmm24{k3}{z}, zmm3, zmm11
evex_29158:
  {evex} vandpd zmm25{k3}{z}, zmm4, zmm18
evex_29159:
  {evex} vandpd zmm26{k3}{z}, zmm5, zmm25
evex_29160:
  {evex} vandpd zmm27{k3}{z}, zmm6, zmm0
evex_29161:
  {evex} vandpd zmm28{k3}{z}, zmm7, zmm7
evex_29162:
  {evex} vandpd zmm29{k3}{z}, zmm8, zmm14
evex_29163:
  {evex} vandpd zmm30{k3}{z}, zmm9, zmm21
evex_29164:
  {evex} vandpd zmm31{k3}{z}, zmm10, zmm28
evex_29165:
  {evex} vandnps xmm0{k3}{z}, xmm11, xmm3
evex_29166:
  {evex} vandnps xmm7{k3}{z}, xmm18, xmm20
evex_29167:
  {evex} vandnps xmm8{k3}{z}, xmm19, xmm27
evex_29168:
  {evex} vandnps xmm15{k3}{z}, xmm26, xmm12
evex_29169:
  {evex} vandnps xmm16{k3}{z}, xmm27, xmm19
evex_29170:
  {evex} vandnps xmm23{k3}{z}, xmm2, xmm4
evex_29171:
  {evex} vandnps xmm24{k3}{z}, xmm3, xmm11
evex_29172:
  {evex} vandnps xmm31{k3}{z}, xmm10, xmm28
evex_29173:
  {evex} vandnps ymm0{k3}{z}, ymm11, ymm3
evex_29174:
  {evex} vandnps ymm7{k3}{z}, ymm18, ymm20
evex_29175:
  {evex} vandnps ymm8{k3}{z}, ymm19, ymm27
evex_29176:
  {evex} vandnps ymm15{k3}{z}, ymm26, ymm12
evex_29177:
  {evex} vandnps ymm16{k3}{z}, ymm27, ymm19
evex_29178:
  {evex} vandnps ymm23{k3}{z}, ymm2, ymm4
evex_29179:
  {evex} vandnps ymm24{k3}{z}, ymm3, ymm11
evex_29180:
  {evex} vandnps ymm31{k3}{z}, ymm10, ymm28
evex_29181:
  {evex} vandnps zmm0{k3}{z}, zmm11, zmm3
evex_29182:
  {evex} vandnps zmm1{k3}{z}, zmm12, zmm10
evex_29183:
  {evex} vandnps zmm2{k3}{z}, zmm13, zmm17
evex_29184:
  {evex} vandnps zmm3{k3}{z}, zmm14, zmm24
evex_29185:
  {evex} vandnps zmm4{k3}{z}, zmm15, zmm31
evex_29186:
  {evex} vandnps zmm5{k3}{z}, zmm16, zmm6
evex_29187:
  {evex} vandnps zmm6{k3}{z}, zmm17, zmm13
evex_29188:
  {evex} vandnps zmm7{k3}{z}, zmm18, zmm20
evex_29189:
  {evex} vandnps zmm8{k3}{z}, zmm19, zmm27
evex_29190:
  {evex} vandnps zmm9{k3}{z}, zmm20, zmm2
evex_29191:
  {evex} vandnps zmm10{k3}{z}, zmm21, zmm9
evex_29192:
  {evex} vandnps zmm11{k3}{z}, zmm22, zmm16
evex_29193:
  {evex} vandnps zmm12{k3}{z}, zmm23, zmm23
evex_29194:
  {evex} vandnps zmm13{k3}{z}, zmm24, zmm30
evex_29195:
  {evex} vandnps zmm14{k3}{z}, zmm25, zmm5
evex_29196:
  {evex} vandnps zmm15{k3}{z}, zmm26, zmm12
evex_29197:
  {evex} vandnps zmm16{k3}{z}, zmm27, zmm19
evex_29198:
  {evex} vandnps zmm17{k3}{z}, zmm28, zmm26
evex_29199:
  {evex} vandnps zmm18{k3}{z}, zmm29, zmm1
evex_29200:
  {evex} vandnps zmm19{k3}{z}, zmm30, zmm8
evex_29201:
  {evex} vandnps zmm20{k3}{z}, zmm31, zmm15
evex_29202:
  {evex} vandnps zmm21{k3}{z}, zmm0, zmm22
evex_29203:
  {evex} vandnps zmm22{k3}{z}, zmm1, zmm29
evex_29204:
  {evex} vandnps zmm23{k3}{z}, zmm2, zmm4
evex_29205:
  {evex} vandnps zmm24{k3}{z}, zmm3, zmm11
evex_29206:
  {evex} vandnps zmm25{k3}{z}, zmm4, zmm18
evex_29207:
  {evex} vandnps zmm26{k3}{z}, zmm5, zmm25
evex_29208:
  {evex} vandnps zmm27{k3}{z}, zmm6, zmm0
evex_29209:
  {evex} vandnps zmm28{k3}{z}, zmm7, zmm7
evex_29210:
  {evex} vandnps zmm29{k3}{z}, zmm8, zmm14
evex_29211:
  {evex} vandnps zmm30{k3}{z}, zmm9, zmm21
evex_29212:
  {evex} vandnps zmm31{k3}{z}, zmm10, zmm28
evex_29213:
  {evex} vandnpd xmm0{k3}{z}, xmm11, xmm3
evex_29214:
  {evex} vandnpd xmm7{k3}{z}, xmm18, xmm20
evex_29215:
  {evex} vandnpd xmm8{k3}{z}, xmm19, xmm27
evex_29216:
  {evex} vandnpd xmm15{k3}{z}, xmm26, xmm12
evex_29217:
  {evex} vandnpd xmm16{k3}{z}, xmm27, xmm19
evex_29218:
  {evex} vandnpd xmm23{k3}{z}, xmm2, xmm4
evex_29219:
  {evex} vandnpd xmm24{k3}{z}, xmm3, xmm11
evex_29220:
  {evex} vandnpd xmm31{k3}{z}, xmm10, xmm28
evex_29221:
  {evex} vandnpd ymm0{k3}{z}, ymm11, ymm3
evex_29222:
  {evex} vandnpd ymm7{k3}{z}, ymm18, ymm20
evex_29223:
  {evex} vandnpd ymm8{k3}{z}, ymm19, ymm27
evex_29224:
  {evex} vandnpd ymm15{k3}{z}, ymm26, ymm12
evex_29225:
  {evex} vandnpd ymm16{k3}{z}, ymm27, ymm19
evex_29226:
  {evex} vandnpd ymm23{k3}{z}, ymm2, ymm4
evex_29227:
  {evex} vandnpd ymm24{k3}{z}, ymm3, ymm11
evex_29228:
  {evex} vandnpd ymm31{k3}{z}, ymm10, ymm28
evex_29229:
  {evex} vandnpd zmm0{k3}{z}, zmm11, zmm3
evex_29230:
  {evex} vandnpd zmm1{k3}{z}, zmm12, zmm10
evex_29231:
  {evex} vandnpd zmm2{k3}{z}, zmm13, zmm17
evex_29232:
  {evex} vandnpd zmm3{k3}{z}, zmm14, zmm24
evex_29233:
  {evex} vandnpd zmm4{k3}{z}, zmm15, zmm31
evex_29234:
  {evex} vandnpd zmm5{k3}{z}, zmm16, zmm6
evex_29235:
  {evex} vandnpd zmm6{k3}{z}, zmm17, zmm13
evex_29236:
  {evex} vandnpd zmm7{k3}{z}, zmm18, zmm20
evex_29237:
  {evex} vandnpd zmm8{k3}{z}, zmm19, zmm27
evex_29238:
  {evex} vandnpd zmm9{k3}{z}, zmm20, zmm2
evex_29239:
  {evex} vandnpd zmm10{k3}{z}, zmm21, zmm9
evex_29240:
  {evex} vandnpd zmm11{k3}{z}, zmm22, zmm16
evex_29241:
  {evex} vandnpd zmm12{k3}{z}, zmm23, zmm23
evex_29242:
  {evex} vandnpd zmm13{k3}{z}, zmm24, zmm30
evex_29243:
  {evex} vandnpd zmm14{k3}{z}, zmm25, zmm5
evex_29244:
  {evex} vandnpd zmm15{k3}{z}, zmm26, zmm12
evex_29245:
  {evex} vandnpd zmm16{k3}{z}, zmm27, zmm19
evex_29246:
  {evex} vandnpd zmm17{k3}{z}, zmm28, zmm26
evex_29247:
  {evex} vandnpd zmm18{k3}{z}, zmm29, zmm1
evex_29248:
  {evex} vandnpd zmm19{k3}{z}, zmm30, zmm8
evex_29249:
  {evex} vandnpd zmm20{k3}{z}, zmm31, zmm15
evex_29250:
  {evex} vandnpd zmm21{k3}{z}, zmm0, zmm22
evex_29251:
  {evex} vandnpd zmm22{k3}{z}, zmm1, zmm29
evex_29252:
  {evex} vandnpd zmm23{k3}{z}, zmm2, zmm4
evex_29253:
  {evex} vandnpd zmm24{k3}{z}, zmm3, zmm11
evex_29254:
  {evex} vandnpd zmm25{k3}{z}, zmm4, zmm18
evex_29255:
  {evex} vandnpd zmm26{k3}{z}, zmm5, zmm25
evex_29256:
  {evex} vandnpd zmm27{k3}{z}, zmm6, zmm0
evex_29257:
  {evex} vandnpd zmm28{k3}{z}, zmm7, zmm7
evex_29258:
  {evex} vandnpd zmm29{k3}{z}, zmm8, zmm14
evex_29259:
  {evex} vandnpd zmm30{k3}{z}, zmm9, zmm21
evex_29260:
  {evex} vandnpd zmm31{k3}{z}, zmm10, zmm28
evex_29261:
  {evex} vorps xmm0{k3}{z}, xmm11, xmm3
evex_29262:
  {evex} vorps xmm7{k3}{z}, xmm18, xmm20
evex_29263:
  {evex} vorps xmm8{k3}{z}, xmm19, xmm27
evex_29264:
  {evex} vorps xmm15{k3}{z}, xmm26, xmm12
evex_29265:
  {evex} vorps xmm16{k3}{z}, xmm27, xmm19
evex_29266:
  {evex} vorps xmm23{k3}{z}, xmm2, xmm4
evex_29267:
  {evex} vorps xmm24{k3}{z}, xmm3, xmm11
evex_29268:
  {evex} vorps xmm31{k3}{z}, xmm10, xmm28
evex_29269:
  {evex} vorps ymm0{k3}{z}, ymm11, ymm3
evex_29270:
  {evex} vorps ymm7{k3}{z}, ymm18, ymm20
evex_29271:
  {evex} vorps ymm8{k3}{z}, ymm19, ymm27
evex_29272:
  {evex} vorps ymm15{k3}{z}, ymm26, ymm12
evex_29273:
  {evex} vorps ymm16{k3}{z}, ymm27, ymm19
evex_29274:
  {evex} vorps ymm23{k3}{z}, ymm2, ymm4
evex_29275:
  {evex} vorps ymm24{k3}{z}, ymm3, ymm11
evex_29276:
  {evex} vorps ymm31{k3}{z}, ymm10, ymm28
evex_29277:
  {evex} vorps zmm0{k3}{z}, zmm11, zmm3
evex_29278:
  {evex} vorps zmm1{k3}{z}, zmm12, zmm10
evex_29279:
  {evex} vorps zmm2{k3}{z}, zmm13, zmm17
evex_29280:
  {evex} vorps zmm3{k3}{z}, zmm14, zmm24
evex_29281:
  {evex} vorps zmm4{k3}{z}, zmm15, zmm31
evex_29282:
  {evex} vorps zmm5{k3}{z}, zmm16, zmm6
evex_29283:
  {evex} vorps zmm6{k3}{z}, zmm17, zmm13
evex_29284:
  {evex} vorps zmm7{k3}{z}, zmm18, zmm20
evex_29285:
  {evex} vorps zmm8{k3}{z}, zmm19, zmm27
evex_29286:
  {evex} vorps zmm9{k3}{z}, zmm20, zmm2
evex_29287:
  {evex} vorps zmm10{k3}{z}, zmm21, zmm9
evex_29288:
  {evex} vorps zmm11{k3}{z}, zmm22, zmm16
evex_29289:
  {evex} vorps zmm12{k3}{z}, zmm23, zmm23
evex_29290:
  {evex} vorps zmm13{k3}{z}, zmm24, zmm30
evex_29291:
  {evex} vorps zmm14{k3}{z}, zmm25, zmm5
evex_29292:
  {evex} vorps zmm15{k3}{z}, zmm26, zmm12
evex_29293:
  {evex} vorps zmm16{k3}{z}, zmm27, zmm19
evex_29294:
  {evex} vorps zmm17{k3}{z}, zmm28, zmm26
evex_29295:
  {evex} vorps zmm18{k3}{z}, zmm29, zmm1
evex_29296:
  {evex} vorps zmm19{k3}{z}, zmm30, zmm8
evex_29297:
  {evex} vorps zmm20{k3}{z}, zmm31, zmm15
evex_29298:
  {evex} vorps zmm21{k3}{z}, zmm0, zmm22
evex_29299:
  {evex} vorps zmm22{k3}{z}, zmm1, zmm29
evex_29300:
  {evex} vorps zmm23{k3}{z}, zmm2, zmm4
evex_29301:
  {evex} vorps zmm24{k3}{z}, zmm3, zmm11
evex_29302:
  {evex} vorps zmm25{k3}{z}, zmm4, zmm18
evex_29303:
  {evex} vorps zmm26{k3}{z}, zmm5, zmm25
evex_29304:
  {evex} vorps zmm27{k3}{z}, zmm6, zmm0
evex_29305:
  {evex} vorps zmm28{k3}{z}, zmm7, zmm7
evex_29306:
  {evex} vorps zmm29{k3}{z}, zmm8, zmm14
evex_29307:
  {evex} vorps zmm30{k3}{z}, zmm9, zmm21
evex_29308:
  {evex} vorps zmm31{k3}{z}, zmm10, zmm28
evex_29309:
  {evex} vorpd xmm0{k3}{z}, xmm11, xmm3
evex_29310:
  {evex} vorpd xmm7{k3}{z}, xmm18, xmm20
evex_29311:
  {evex} vorpd xmm8{k3}{z}, xmm19, xmm27
evex_29312:
  {evex} vorpd xmm15{k3}{z}, xmm26, xmm12
evex_29313:
  {evex} vorpd xmm16{k3}{z}, xmm27, xmm19
evex_29314:
  {evex} vorpd xmm23{k3}{z}, xmm2, xmm4
evex_29315:
  {evex} vorpd xmm24{k3}{z}, xmm3, xmm11
evex_29316:
  {evex} vorpd xmm31{k3}{z}, xmm10, xmm28
evex_29317:
  {evex} vorpd ymm0{k3}{z}, ymm11, ymm3
evex_29318:
  {evex} vorpd ymm7{k3}{z}, ymm18, ymm20
evex_29319:
  {evex} vorpd ymm8{k3}{z}, ymm19, ymm27
evex_29320:
  {evex} vorpd ymm15{k3}{z}, ymm26, ymm12
evex_29321:
  {evex} vorpd ymm16{k3}{z}, ymm27, ymm19
evex_29322:
  {evex} vorpd ymm23{k3}{z}, ymm2, ymm4
evex_29323:
  {evex} vorpd ymm24{k3}{z}, ymm3, ymm11
evex_29324:
  {evex} vorpd ymm31{k3}{z}, ymm10, ymm28
evex_29325:
  {evex} vorpd zmm0{k3}{z}, zmm11, zmm3
evex_29326:
  {evex} vorpd zmm1{k3}{z}, zmm12, zmm10
evex_29327:
  {evex} vorpd zmm2{k3}{z}, zmm13, zmm17
evex_29328:
  {evex} vorpd zmm3{k3}{z}, zmm14, zmm24
evex_29329:
  {evex} vorpd zmm4{k3}{z}, zmm15, zmm31
evex_29330:
  {evex} vorpd zmm5{k3}{z}, zmm16, zmm6
evex_29331:
  {evex} vorpd zmm6{k3}{z}, zmm17, zmm13
evex_29332:
  {evex} vorpd zmm7{k3}{z}, zmm18, zmm20
evex_29333:
  {evex} vorpd zmm8{k3}{z}, zmm19, zmm27
evex_29334:
  {evex} vorpd zmm9{k3}{z}, zmm20, zmm2
evex_29335:
  {evex} vorpd zmm10{k3}{z}, zmm21, zmm9
evex_29336:
  {evex} vorpd zmm11{k3}{z}, zmm22, zmm16
evex_29337:
  {evex} vorpd zmm12{k3}{z}, zmm23, zmm23
evex_29338:
  {evex} vorpd zmm13{k3}{z}, zmm24, zmm30
evex_29339:
  {evex} vorpd zmm14{k3}{z}, zmm25, zmm5
evex_29340:
  {evex} vorpd zmm15{k3}{z}, zmm26, zmm12
evex_29341:
  {evex} vorpd zmm16{k3}{z}, zmm27, zmm19
evex_29342:
  {evex} vorpd zmm17{k3}{z}, zmm28, zmm26
evex_29343:
  {evex} vorpd zmm18{k3}{z}, zmm29, zmm1
evex_29344:
  {evex} vorpd zmm19{k3}{z}, zmm30, zmm8
evex_29345:
  {evex} vorpd zmm20{k3}{z}, zmm31, zmm15
evex_29346:
  {evex} vorpd zmm21{k3}{z}, zmm0, zmm22
evex_29347:
  {evex} vorpd zmm22{k3}{z}, zmm1, zmm29
evex_29348:
  {evex} vorpd zmm23{k3}{z}, zmm2, zmm4
evex_29349:
  {evex} vorpd zmm24{k3}{z}, zmm3, zmm11
evex_29350:
  {evex} vorpd zmm25{k3}{z}, zmm4, zmm18
evex_29351:
  {evex} vorpd zmm26{k3}{z}, zmm5, zmm25
evex_29352:
  {evex} vorpd zmm27{k3}{z}, zmm6, zmm0
evex_29353:
  {evex} vorpd zmm28{k3}{z}, zmm7, zmm7
evex_29354:
  {evex} vorpd zmm29{k3}{z}, zmm8, zmm14
evex_29355:
  {evex} vorpd zmm30{k3}{z}, zmm9, zmm21
evex_29356:
  {evex} vorpd zmm31{k3}{z}, zmm10, zmm28
evex_29357:
  {evex} vxorps xmm0{k3}{z}, xmm11, xmm3
evex_29358:
  {evex} vxorps xmm7{k3}{z}, xmm18, xmm20
evex_29359:
  {evex} vxorps xmm8{k3}{z}, xmm19, xmm27
evex_29360:
  {evex} vxorps xmm15{k3}{z}, xmm26, xmm12
evex_29361:
  {evex} vxorps xmm16{k3}{z}, xmm27, xmm19
evex_29362:
  {evex} vxorps xmm23{k3}{z}, xmm2, xmm4
evex_29363:
  {evex} vxorps xmm24{k3}{z}, xmm3, xmm11
evex_29364:
  {evex} vxorps xmm31{k3}{z}, xmm10, xmm28
evex_29365:
  {evex} vxorps ymm0{k3}{z}, ymm11, ymm3
evex_29366:
  {evex} vxorps ymm7{k3}{z}, ymm18, ymm20
evex_29367:
  {evex} vxorps ymm8{k3}{z}, ymm19, ymm27
evex_29368:
  {evex} vxorps ymm15{k3}{z}, ymm26, ymm12
evex_29369:
  {evex} vxorps ymm16{k3}{z}, ymm27, ymm19
evex_29370:
  {evex} vxorps ymm23{k3}{z}, ymm2, ymm4
evex_29371:
  {evex} vxorps ymm24{k3}{z}, ymm3, ymm11
evex_29372:
  {evex} vxorps ymm31{k3}{z}, ymm10, ymm28
evex_29373:
  {evex} vxorps zmm0{k3}{z}, zmm11, zmm3
evex_29374:
  {evex} vxorps zmm1{k3}{z}, zmm12, zmm10
evex_29375:
  {evex} vxorps zmm2{k3}{z}, zmm13, zmm17
evex_29376:
  {evex} vxorps zmm3{k3}{z}, zmm14, zmm24
evex_29377:
  {evex} vxorps zmm4{k3}{z}, zmm15, zmm31
evex_29378:
  {evex} vxorps zmm5{k3}{z}, zmm16, zmm6
evex_29379:
  {evex} vxorps zmm6{k3}{z}, zmm17, zmm13
evex_29380:
  {evex} vxorps zmm7{k3}{z}, zmm18, zmm20
evex_29381:
  {evex} vxorps zmm8{k3}{z}, zmm19, zmm27
evex_29382:
  {evex} vxorps zmm9{k3}{z}, zmm20, zmm2
evex_29383:
  {evex} vxorps zmm10{k3}{z}, zmm21, zmm9
evex_29384:
  {evex} vxorps zmm11{k3}{z}, zmm22, zmm16
evex_29385:
  {evex} vxorps zmm12{k3}{z}, zmm23, zmm23
evex_29386:
  {evex} vxorps zmm13{k3}{z}, zmm24, zmm30
evex_29387:
  {evex} vxorps zmm14{k3}{z}, zmm25, zmm5
evex_29388:
  {evex} vxorps zmm15{k3}{z}, zmm26, zmm12
evex_29389:
  {evex} vxorps zmm16{k3}{z}, zmm27, zmm19
evex_29390:
  {evex} vxorps zmm17{k3}{z}, zmm28, zmm26
evex_29391:
  {evex} vxorps zmm18{k3}{z}, zmm29, zmm1
evex_29392:
  {evex} vxorps zmm19{k3}{z}, zmm30, zmm8
evex_29393:
  {evex} vxorps zmm20{k3}{z}, zmm31, zmm15
evex_29394:
  {evex} vxorps zmm21{k3}{z}, zmm0, zmm22
evex_29395:
  {evex} vxorps zmm22{k3}{z}, zmm1, zmm29
evex_29396:
  {evex} vxorps zmm23{k3}{z}, zmm2, zmm4
evex_29397:
  {evex} vxorps zmm24{k3}{z}, zmm3, zmm11
evex_29398:
  {evex} vxorps zmm25{k3}{z}, zmm4, zmm18
evex_29399:
  {evex} vxorps zmm26{k3}{z}, zmm5, zmm25
evex_29400:
  {evex} vxorps zmm27{k3}{z}, zmm6, zmm0
evex_29401:
  {evex} vxorps zmm28{k3}{z}, zmm7, zmm7
evex_29402:
  {evex} vxorps zmm29{k3}{z}, zmm8, zmm14
evex_29403:
  {evex} vxorps zmm30{k3}{z}, zmm9, zmm21
evex_29404:
  {evex} vxorps zmm31{k3}{z}, zmm10, zmm28
evex_29405:
  {evex} vxorpd xmm0{k3}{z}, xmm11, xmm3
evex_29406:
  {evex} vxorpd xmm7{k3}{z}, xmm18, xmm20
evex_29407:
  {evex} vxorpd xmm8{k3}{z}, xmm19, xmm27
evex_29408:
  {evex} vxorpd xmm15{k3}{z}, xmm26, xmm12
evex_29409:
  {evex} vxorpd xmm16{k3}{z}, xmm27, xmm19
evex_29410:
  {evex} vxorpd xmm23{k3}{z}, xmm2, xmm4
evex_29411:
  {evex} vxorpd xmm24{k3}{z}, xmm3, xmm11
evex_29412:
  {evex} vxorpd xmm31{k3}{z}, xmm10, xmm28
evex_29413:
  {evex} vxorpd ymm0{k3}{z}, ymm11, ymm3
evex_29414:
  {evex} vxorpd ymm7{k3}{z}, ymm18, ymm20
evex_29415:
  {evex} vxorpd ymm8{k3}{z}, ymm19, ymm27
evex_29416:
  {evex} vxorpd ymm15{k3}{z}, ymm26, ymm12
evex_29417:
  {evex} vxorpd ymm16{k3}{z}, ymm27, ymm19
evex_29418:
  {evex} vxorpd ymm23{k3}{z}, ymm2, ymm4
evex_29419:
  {evex} vxorpd ymm24{k3}{z}, ymm3, ymm11
evex_29420:
  {evex} vxorpd ymm31{k3}{z}, ymm10, ymm28
evex_29421:
  {evex} vxorpd zmm0{k3}{z}, zmm11, zmm3
evex_29422:
  {evex} vxorpd zmm1{k3}{z}, zmm12, zmm10
evex_29423:
  {evex} vxorpd zmm2{k3}{z}, zmm13, zmm17
evex_29424:
  {evex} vxorpd zmm3{k3}{z}, zmm14, zmm24
evex_29425:
  {evex} vxorpd zmm4{k3}{z}, zmm15, zmm31
evex_29426:
  {evex} vxorpd zmm5{k3}{z}, zmm16, zmm6
evex_29427:
  {evex} vxorpd zmm6{k3}{z}, zmm17, zmm13
evex_29428:
  {evex} vxorpd zmm7{k3}{z}, zmm18, zmm20
evex_29429:
  {evex} vxorpd zmm8{k3}{z}, zmm19, zmm27
evex_29430:
  {evex} vxorpd zmm9{k3}{z}, zmm20, zmm2
evex_29431:
  {evex} vxorpd zmm10{k3}{z}, zmm21, zmm9
evex_29432:
  {evex} vxorpd zmm11{k3}{z}, zmm22, zmm16
evex_29433:
  {evex} vxorpd zmm12{k3}{z}, zmm23, zmm23
evex_29434:
  {evex} vxorpd zmm13{k3}{z}, zmm24, zmm30
evex_29435:
  {evex} vxorpd zmm14{k3}{z}, zmm25, zmm5
evex_29436:
  {evex} vxorpd zmm15{k3}{z}, zmm26, zmm12
evex_29437:
  {evex} vxorpd zmm16{k3}{z}, zmm27, zmm19
evex_29438:
  {evex} vxorpd zmm17{k3}{z}, zmm28, zmm26
evex_29439:
  {evex} vxorpd zmm18{k3}{z}, zmm29, zmm1
evex_29440:
  {evex} vxorpd zmm19{k3}{z}, zmm30, zmm8
evex_29441:
  {evex} vxorpd zmm20{k3}{z}, zmm31, zmm15
evex_29442:
  {evex} vxorpd zmm21{k3}{z}, zmm0, zmm22
evex_29443:
  {evex} vxorpd zmm22{k3}{z}, zmm1, zmm29
evex_29444:
  {evex} vxorpd zmm23{k3}{z}, zmm2, zmm4
evex_29445:
  {evex} vxorpd zmm24{k3}{z}, zmm3, zmm11
evex_29446:
  {evex} vxorpd zmm25{k3}{z}, zmm4, zmm18
evex_29447:
  {evex} vxorpd zmm26{k3}{z}, zmm5, zmm25
evex_29448:
  {evex} vxorpd zmm27{k3}{z}, zmm6, zmm0
evex_29449:
  {evex} vxorpd zmm28{k3}{z}, zmm7, zmm7
evex_29450:
  {evex} vxorpd zmm29{k3}{z}, zmm8, zmm14
evex_29451:
  {evex} vxorpd zmm30{k3}{z}, zmm9, zmm21
evex_29452:
  {evex} vxorpd zmm31{k3}{z}, zmm10, zmm28
evex_29453:
  {evex} vpmullq xmm0{k3}{z}, xmm11, xmm3
evex_29454:
  {evex} vpmullq xmm7{k3}{z}, xmm18, xmm20
evex_29455:
  {evex} vpmullq xmm8{k3}{z}, xmm19, xmm27
evex_29456:
  {evex} vpmullq xmm15{k3}{z}, xmm26, xmm12
evex_29457:
  {evex} vpmullq xmm16{k3}{z}, xmm27, xmm19
evex_29458:
  {evex} vpmullq xmm23{k3}{z}, xmm2, xmm4
evex_29459:
  {evex} vpmullq xmm24{k3}{z}, xmm3, xmm11
evex_29460:
  {evex} vpmullq xmm31{k3}{z}, xmm10, xmm28
evex_29461:
  {evex} vpmullq ymm0{k3}{z}, ymm11, ymm3
evex_29462:
  {evex} vpmullq ymm7{k3}{z}, ymm18, ymm20
evex_29463:
  {evex} vpmullq ymm8{k3}{z}, ymm19, ymm27
evex_29464:
  {evex} vpmullq ymm15{k3}{z}, ymm26, ymm12
evex_29465:
  {evex} vpmullq ymm16{k3}{z}, ymm27, ymm19
evex_29466:
  {evex} vpmullq ymm23{k3}{z}, ymm2, ymm4
evex_29467:
  {evex} vpmullq ymm24{k3}{z}, ymm3, ymm11
evex_29468:
  {evex} vpmullq ymm31{k3}{z}, ymm10, ymm28
evex_29469:
  {evex} vpmullq zmm0{k3}{z}, zmm11, zmm3
evex_29470:
  {evex} vpmullq zmm1{k3}{z}, zmm12, zmm10
evex_29471:
  {evex} vpmullq zmm2{k3}{z}, zmm13, zmm17
evex_29472:
  {evex} vpmullq zmm3{k3}{z}, zmm14, zmm24
evex_29473:
  {evex} vpmullq zmm4{k3}{z}, zmm15, zmm31
evex_29474:
  {evex} vpmullq zmm5{k3}{z}, zmm16, zmm6
evex_29475:
  {evex} vpmullq zmm6{k3}{z}, zmm17, zmm13
evex_29476:
  {evex} vpmullq zmm7{k3}{z}, zmm18, zmm20
evex_29477:
  {evex} vpmullq zmm8{k3}{z}, zmm19, zmm27
evex_29478:
  {evex} vpmullq zmm9{k3}{z}, zmm20, zmm2
evex_29479:
  {evex} vpmullq zmm10{k3}{z}, zmm21, zmm9
evex_29480:
  {evex} vpmullq zmm11{k3}{z}, zmm22, zmm16
evex_29481:
  {evex} vpmullq zmm12{k3}{z}, zmm23, zmm23
evex_29482:
  {evex} vpmullq zmm13{k3}{z}, zmm24, zmm30
evex_29483:
  {evex} vpmullq zmm14{k3}{z}, zmm25, zmm5
evex_29484:
  {evex} vpmullq zmm15{k3}{z}, zmm26, zmm12
evex_29485:
  {evex} vpmullq zmm16{k3}{z}, zmm27, zmm19
evex_29486:
  {evex} vpmullq zmm17{k3}{z}, zmm28, zmm26
evex_29487:
  {evex} vpmullq zmm18{k3}{z}, zmm29, zmm1
evex_29488:
  {evex} vpmullq zmm19{k3}{z}, zmm30, zmm8
evex_29489:
  {evex} vpmullq zmm20{k3}{z}, zmm31, zmm15
evex_29490:
  {evex} vpmullq zmm21{k3}{z}, zmm0, zmm22
evex_29491:
  {evex} vpmullq zmm22{k3}{z}, zmm1, zmm29
evex_29492:
  {evex} vpmullq zmm23{k3}{z}, zmm2, zmm4
evex_29493:
  {evex} vpmullq zmm24{k3}{z}, zmm3, zmm11
evex_29494:
  {evex} vpmullq zmm25{k3}{z}, zmm4, zmm18
evex_29495:
  {evex} vpmullq zmm26{k3}{z}, zmm5, zmm25
evex_29496:
  {evex} vpmullq zmm27{k3}{z}, zmm6, zmm0
evex_29497:
  {evex} vpmullq zmm28{k3}{z}, zmm7, zmm7
evex_29498:
  {evex} vpmullq zmm29{k3}{z}, zmm8, zmm14
evex_29499:
  {evex} vpmullq zmm30{k3}{z}, zmm9, zmm21
evex_29500:
  {evex} vpmullq zmm31{k3}{z}, zmm10, zmm28
evex_29501:
  {evex} vandps xmm17{k1}, xmm18, xmm31
evex_29502:
  {evex} vandps xmm17{k7}, xmm18, xmm31
evex_29503:
  {evex} vandps xmm17{k1}{z}, xmm18, xmm31
evex_29504:
  {evex} vandps xmm17{k7}{z}, xmm18, xmm31
evex_29505:
  {evex} vandps xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
evex_29506:
  {evex} vandps xmm17{k7}, xmm18, xmmword ptr [r13+r12*4+64]
evex_29507:
  {evex} vandps xmm17{k1}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_29508:
  {evex} vandps xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_29509:
  {evex} vandps xmm17{k1}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_29510:
  {evex} vandps xmm17{k7}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_29511:
  {evex} vandps xmm17{k1}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_29512:
  {evex} vandps xmm17{k7}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_29513:
  {evex} vandps ymm17{k1}, ymm18, ymm31
evex_29514:
  {evex} vandps ymm17{k7}, ymm18, ymm31
evex_29515:
  {evex} vandps ymm17{k1}{z}, ymm18, ymm31
evex_29516:
  {evex} vandps ymm17{k7}{z}, ymm18, ymm31
evex_29517:
  {evex} vandps ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
evex_29518:
  {evex} vandps ymm17{k7}, ymm18, ymmword ptr [r13+r12*4+64]
evex_29519:
  {evex} vandps ymm17{k1}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_29520:
  {evex} vandps ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_29521:
  {evex} vandps ymm17{k1}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_29522:
  {evex} vandps ymm17{k7}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_29523:
  {evex} vandps ymm17{k1}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_29524:
  {evex} vandps ymm17{k7}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_29525:
  {evex} vandps zmm17{k1}, zmm18, zmm31
evex_29526:
  {evex} vandps zmm17{k7}, zmm18, zmm31
evex_29527:
  {evex} vandps zmm17{k1}{z}, zmm18, zmm31
evex_29528:
  {evex} vandps zmm17{k7}{z}, zmm18, zmm31
evex_29529:
  {evex} vandps zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
evex_29530:
  {evex} vandps zmm17{k7}, zmm18, zmmword ptr [r13+r12*4+64]
evex_29531:
  {evex} vandps zmm17{k1}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_29532:
  {evex} vandps zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_29533:
  {evex} vandps zmm17{k1}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_29534:
  {evex} vandps zmm17{k7}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_29535:
  {evex} vandps zmm17{k1}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_29536:
  {evex} vandps zmm17{k7}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_29537:
  {evex} vandpd xmm17{k1}, xmm18, xmm31
evex_29538:
  {evex} vandpd xmm17{k7}, xmm18, xmm31
evex_29539:
  {evex} vandpd xmm17{k1}{z}, xmm18, xmm31
evex_29540:
  {evex} vandpd xmm17{k7}{z}, xmm18, xmm31
evex_29541:
  {evex} vandpd xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
evex_29542:
  {evex} vandpd xmm17{k7}, xmm18, xmmword ptr [r13+r12*4+64]
evex_29543:
  {evex} vandpd xmm17{k1}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_29544:
  {evex} vandpd xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_29545:
  {evex} vandpd xmm17{k1}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_29546:
  {evex} vandpd xmm17{k7}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_29547:
  {evex} vandpd xmm17{k1}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_29548:
  {evex} vandpd xmm17{k7}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_29549:
  {evex} vandpd ymm17{k1}, ymm18, ymm31
evex_29550:
  {evex} vandpd ymm17{k7}, ymm18, ymm31
evex_29551:
  {evex} vandpd ymm17{k1}{z}, ymm18, ymm31
evex_29552:
  {evex} vandpd ymm17{k7}{z}, ymm18, ymm31
evex_29553:
  {evex} vandpd ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
evex_29554:
  {evex} vandpd ymm17{k7}, ymm18, ymmword ptr [r13+r12*4+64]
evex_29555:
  {evex} vandpd ymm17{k1}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_29556:
  {evex} vandpd ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_29557:
  {evex} vandpd ymm17{k1}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_29558:
  {evex} vandpd ymm17{k7}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_29559:
  {evex} vandpd ymm17{k1}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_29560:
  {evex} vandpd ymm17{k7}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_29561:
  {evex} vandpd zmm17{k1}, zmm18, zmm31
evex_29562:
  {evex} vandpd zmm17{k7}, zmm18, zmm31
evex_29563:
  {evex} vandpd zmm17{k1}{z}, zmm18, zmm31
evex_29564:
  {evex} vandpd zmm17{k7}{z}, zmm18, zmm31
evex_29565:
  {evex} vandpd zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
evex_29566:
  {evex} vandpd zmm17{k7}, zmm18, zmmword ptr [r13+r12*4+64]
evex_29567:
  {evex} vandpd zmm17{k1}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_29568:
  {evex} vandpd zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_29569:
  {evex} vandpd zmm17{k1}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_29570:
  {evex} vandpd zmm17{k7}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_29571:
  {evex} vandpd zmm17{k1}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_29572:
  {evex} vandpd zmm17{k7}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_29573:
  {evex} vandnps xmm17{k1}, xmm18, xmm31
evex_29574:
  {evex} vandnps xmm17{k7}, xmm18, xmm31
evex_29575:
  {evex} vandnps xmm17{k1}{z}, xmm18, xmm31
evex_29576:
  {evex} vandnps xmm17{k7}{z}, xmm18, xmm31
evex_29577:
  {evex} vandnps xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
evex_29578:
  {evex} vandnps xmm17{k7}, xmm18, xmmword ptr [r13+r12*4+64]
evex_29579:
  {evex} vandnps xmm17{k1}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_29580:
  {evex} vandnps xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_29581:
  {evex} vandnps xmm17{k1}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_29582:
  {evex} vandnps xmm17{k7}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_29583:
  {evex} vandnps xmm17{k1}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_29584:
  {evex} vandnps xmm17{k7}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_29585:
  {evex} vandnps ymm17{k1}, ymm18, ymm31
evex_29586:
  {evex} vandnps ymm17{k7}, ymm18, ymm31
evex_29587:
  {evex} vandnps ymm17{k1}{z}, ymm18, ymm31
evex_29588:
  {evex} vandnps ymm17{k7}{z}, ymm18, ymm31
evex_29589:
  {evex} vandnps ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
evex_29590:
  {evex} vandnps ymm17{k7}, ymm18, ymmword ptr [r13+r12*4+64]
evex_29591:
  {evex} vandnps ymm17{k1}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_29592:
  {evex} vandnps ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_29593:
  {evex} vandnps ymm17{k1}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_29594:
  {evex} vandnps ymm17{k7}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_29595:
  {evex} vandnps ymm17{k1}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_29596:
  {evex} vandnps ymm17{k7}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_29597:
  {evex} vandnps zmm17{k1}, zmm18, zmm31
evex_29598:
  {evex} vandnps zmm17{k7}, zmm18, zmm31
evex_29599:
  {evex} vandnps zmm17{k1}{z}, zmm18, zmm31
evex_29600:
  {evex} vandnps zmm17{k7}{z}, zmm18, zmm31
evex_29601:
  {evex} vandnps zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
evex_29602:
  {evex} vandnps zmm17{k7}, zmm18, zmmword ptr [r13+r12*4+64]
evex_29603:
  {evex} vandnps zmm17{k1}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_29604:
  {evex} vandnps zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_29605:
  {evex} vandnps zmm17{k1}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_29606:
  {evex} vandnps zmm17{k7}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_29607:
  {evex} vandnps zmm17{k1}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_29608:
  {evex} vandnps zmm17{k7}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_29609:
  {evex} vandnpd xmm17{k1}, xmm18, xmm31
evex_29610:
  {evex} vandnpd xmm17{k7}, xmm18, xmm31
evex_29611:
  {evex} vandnpd xmm17{k1}{z}, xmm18, xmm31
evex_29612:
  {evex} vandnpd xmm17{k7}{z}, xmm18, xmm31
evex_29613:
  {evex} vandnpd xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
evex_29614:
  {evex} vandnpd xmm17{k7}, xmm18, xmmword ptr [r13+r12*4+64]
evex_29615:
  {evex} vandnpd xmm17{k1}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_29616:
  {evex} vandnpd xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_29617:
  {evex} vandnpd xmm17{k1}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_29618:
  {evex} vandnpd xmm17{k7}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_29619:
  {evex} vandnpd xmm17{k1}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_29620:
  {evex} vandnpd xmm17{k7}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_29621:
  {evex} vandnpd ymm17{k1}, ymm18, ymm31
evex_29622:
  {evex} vandnpd ymm17{k7}, ymm18, ymm31
evex_29623:
  {evex} vandnpd ymm17{k1}{z}, ymm18, ymm31
evex_29624:
  {evex} vandnpd ymm17{k7}{z}, ymm18, ymm31
evex_29625:
  {evex} vandnpd ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
evex_29626:
  {evex} vandnpd ymm17{k7}, ymm18, ymmword ptr [r13+r12*4+64]
evex_29627:
  {evex} vandnpd ymm17{k1}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_29628:
  {evex} vandnpd ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_29629:
  {evex} vandnpd ymm17{k1}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_29630:
  {evex} vandnpd ymm17{k7}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_29631:
  {evex} vandnpd ymm17{k1}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_29632:
  {evex} vandnpd ymm17{k7}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_29633:
  {evex} vandnpd zmm17{k1}, zmm18, zmm31
evex_29634:
  {evex} vandnpd zmm17{k7}, zmm18, zmm31
evex_29635:
  {evex} vandnpd zmm17{k1}{z}, zmm18, zmm31
evex_29636:
  {evex} vandnpd zmm17{k7}{z}, zmm18, zmm31
evex_29637:
  {evex} vandnpd zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
evex_29638:
  {evex} vandnpd zmm17{k7}, zmm18, zmmword ptr [r13+r12*4+64]
evex_29639:
  {evex} vandnpd zmm17{k1}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_29640:
  {evex} vandnpd zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_29641:
  {evex} vandnpd zmm17{k1}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_29642:
  {evex} vandnpd zmm17{k7}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_29643:
  {evex} vandnpd zmm17{k1}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_29644:
  {evex} vandnpd zmm17{k7}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_29645:
  {evex} vorps xmm17{k1}, xmm18, xmm31
evex_29646:
  {evex} vorps xmm17{k7}, xmm18, xmm31
evex_29647:
  {evex} vorps xmm17{k1}{z}, xmm18, xmm31
evex_29648:
  {evex} vorps xmm17{k7}{z}, xmm18, xmm31
evex_29649:
  {evex} vorps xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
evex_29650:
  {evex} vorps xmm17{k7}, xmm18, xmmword ptr [r13+r12*4+64]
evex_29651:
  {evex} vorps xmm17{k1}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_29652:
  {evex} vorps xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_29653:
  {evex} vorps xmm17{k1}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_29654:
  {evex} vorps xmm17{k7}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_29655:
  {evex} vorps xmm17{k1}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_29656:
  {evex} vorps xmm17{k7}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_29657:
  {evex} vorps ymm17{k1}, ymm18, ymm31
evex_29658:
  {evex} vorps ymm17{k7}, ymm18, ymm31
evex_29659:
  {evex} vorps ymm17{k1}{z}, ymm18, ymm31
evex_29660:
  {evex} vorps ymm17{k7}{z}, ymm18, ymm31
evex_29661:
  {evex} vorps ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
evex_29662:
  {evex} vorps ymm17{k7}, ymm18, ymmword ptr [r13+r12*4+64]
evex_29663:
  {evex} vorps ymm17{k1}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_29664:
  {evex} vorps ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_29665:
  {evex} vorps ymm17{k1}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_29666:
  {evex} vorps ymm17{k7}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_29667:
  {evex} vorps ymm17{k1}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_29668:
  {evex} vorps ymm17{k7}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_29669:
  {evex} vorps zmm17{k1}, zmm18, zmm31
evex_29670:
  {evex} vorps zmm17{k7}, zmm18, zmm31
evex_29671:
  {evex} vorps zmm17{k1}{z}, zmm18, zmm31
evex_29672:
  {evex} vorps zmm17{k7}{z}, zmm18, zmm31
evex_29673:
  {evex} vorps zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
evex_29674:
  {evex} vorps zmm17{k7}, zmm18, zmmword ptr [r13+r12*4+64]
evex_29675:
  {evex} vorps zmm17{k1}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_29676:
  {evex} vorps zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_29677:
  {evex} vorps zmm17{k1}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_29678:
  {evex} vorps zmm17{k7}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_29679:
  {evex} vorps zmm17{k1}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_29680:
  {evex} vorps zmm17{k7}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_29681:
  {evex} vorpd xmm17{k1}, xmm18, xmm31
evex_29682:
  {evex} vorpd xmm17{k7}, xmm18, xmm31
evex_29683:
  {evex} vorpd xmm17{k1}{z}, xmm18, xmm31
evex_29684:
  {evex} vorpd xmm17{k7}{z}, xmm18, xmm31
evex_29685:
  {evex} vorpd xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
evex_29686:
  {evex} vorpd xmm17{k7}, xmm18, xmmword ptr [r13+r12*4+64]
evex_29687:
  {evex} vorpd xmm17{k1}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_29688:
  {evex} vorpd xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_29689:
  {evex} vorpd xmm17{k1}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_29690:
  {evex} vorpd xmm17{k7}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_29691:
  {evex} vorpd xmm17{k1}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_29692:
  {evex} vorpd xmm17{k7}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_29693:
  {evex} vorpd ymm17{k1}, ymm18, ymm31
evex_29694:
  {evex} vorpd ymm17{k7}, ymm18, ymm31
evex_29695:
  {evex} vorpd ymm17{k1}{z}, ymm18, ymm31
evex_29696:
  {evex} vorpd ymm17{k7}{z}, ymm18, ymm31
evex_29697:
  {evex} vorpd ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
evex_29698:
  {evex} vorpd ymm17{k7}, ymm18, ymmword ptr [r13+r12*4+64]
evex_29699:
  {evex} vorpd ymm17{k1}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_29700:
  {evex} vorpd ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_29701:
  {evex} vorpd ymm17{k1}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_29702:
  {evex} vorpd ymm17{k7}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_29703:
  {evex} vorpd ymm17{k1}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_29704:
  {evex} vorpd ymm17{k7}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_29705:
  {evex} vorpd zmm17{k1}, zmm18, zmm31
evex_29706:
  {evex} vorpd zmm17{k7}, zmm18, zmm31
evex_29707:
  {evex} vorpd zmm17{k1}{z}, zmm18, zmm31
evex_29708:
  {evex} vorpd zmm17{k7}{z}, zmm18, zmm31
evex_29709:
  {evex} vorpd zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
evex_29710:
  {evex} vorpd zmm17{k7}, zmm18, zmmword ptr [r13+r12*4+64]
evex_29711:
  {evex} vorpd zmm17{k1}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_29712:
  {evex} vorpd zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_29713:
  {evex} vorpd zmm17{k1}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_29714:
  {evex} vorpd zmm17{k7}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_29715:
  {evex} vorpd zmm17{k1}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_29716:
  {evex} vorpd zmm17{k7}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_29717:
  {evex} vxorps xmm17{k1}, xmm18, xmm31
evex_29718:
  {evex} vxorps xmm17{k7}, xmm18, xmm31
evex_29719:
  {evex} vxorps xmm17{k1}{z}, xmm18, xmm31
evex_29720:
  {evex} vxorps xmm17{k7}{z}, xmm18, xmm31
evex_29721:
  {evex} vxorps xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
evex_29722:
  {evex} vxorps xmm17{k7}, xmm18, xmmword ptr [r13+r12*4+64]
evex_29723:
  {evex} vxorps xmm17{k1}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_29724:
  {evex} vxorps xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_29725:
  {evex} vxorps xmm17{k1}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_29726:
  {evex} vxorps xmm17{k7}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_29727:
  {evex} vxorps xmm17{k1}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_29728:
  {evex} vxorps xmm17{k7}{z}, xmm18, dword ptr [r13+r12*4+64]{1to4}
evex_29729:
  {evex} vxorps ymm17{k1}, ymm18, ymm31
evex_29730:
  {evex} vxorps ymm17{k7}, ymm18, ymm31
evex_29731:
  {evex} vxorps ymm17{k1}{z}, ymm18, ymm31
evex_29732:
  {evex} vxorps ymm17{k7}{z}, ymm18, ymm31
evex_29733:
  {evex} vxorps ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
evex_29734:
  {evex} vxorps ymm17{k7}, ymm18, ymmword ptr [r13+r12*4+64]
evex_29735:
  {evex} vxorps ymm17{k1}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_29736:
  {evex} vxorps ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_29737:
  {evex} vxorps ymm17{k1}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_29738:
  {evex} vxorps ymm17{k7}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_29739:
  {evex} vxorps ymm17{k1}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_29740:
  {evex} vxorps ymm17{k7}{z}, ymm18, dword ptr [r13+r12*4+64]{1to8}
evex_29741:
  {evex} vxorps zmm17{k1}, zmm18, zmm31
evex_29742:
  {evex} vxorps zmm17{k7}, zmm18, zmm31
evex_29743:
  {evex} vxorps zmm17{k1}{z}, zmm18, zmm31
evex_29744:
  {evex} vxorps zmm17{k7}{z}, zmm18, zmm31
evex_29745:
  {evex} vxorps zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
evex_29746:
  {evex} vxorps zmm17{k7}, zmm18, zmmword ptr [r13+r12*4+64]
evex_29747:
  {evex} vxorps zmm17{k1}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_29748:
  {evex} vxorps zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_29749:
  {evex} vxorps zmm17{k1}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_29750:
  {evex} vxorps zmm17{k7}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_29751:
  {evex} vxorps zmm17{k1}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_29752:
  {evex} vxorps zmm17{k7}{z}, zmm18, dword ptr [r13+r12*4+64]{1to16}
evex_29753:
  {evex} vxorpd xmm17{k1}, xmm18, xmm31
evex_29754:
  {evex} vxorpd xmm17{k7}, xmm18, xmm31
evex_29755:
  {evex} vxorpd xmm17{k1}{z}, xmm18, xmm31
evex_29756:
  {evex} vxorpd xmm17{k7}{z}, xmm18, xmm31
evex_29757:
  {evex} vxorpd xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
evex_29758:
  {evex} vxorpd xmm17{k7}, xmm18, xmmword ptr [r13+r12*4+64]
evex_29759:
  {evex} vxorpd xmm17{k1}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_29760:
  {evex} vxorpd xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_29761:
  {evex} vxorpd xmm17{k1}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_29762:
  {evex} vxorpd xmm17{k7}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_29763:
  {evex} vxorpd xmm17{k1}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_29764:
  {evex} vxorpd xmm17{k7}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_29765:
  {evex} vxorpd ymm17{k1}, ymm18, ymm31
evex_29766:
  {evex} vxorpd ymm17{k7}, ymm18, ymm31
evex_29767:
  {evex} vxorpd ymm17{k1}{z}, ymm18, ymm31
evex_29768:
  {evex} vxorpd ymm17{k7}{z}, ymm18, ymm31
evex_29769:
  {evex} vxorpd ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
evex_29770:
  {evex} vxorpd ymm17{k7}, ymm18, ymmword ptr [r13+r12*4+64]
evex_29771:
  {evex} vxorpd ymm17{k1}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_29772:
  {evex} vxorpd ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_29773:
  {evex} vxorpd ymm17{k1}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_29774:
  {evex} vxorpd ymm17{k7}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_29775:
  {evex} vxorpd ymm17{k1}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_29776:
  {evex} vxorpd ymm17{k7}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_29777:
  {evex} vxorpd zmm17{k1}, zmm18, zmm31
evex_29778:
  {evex} vxorpd zmm17{k7}, zmm18, zmm31
evex_29779:
  {evex} vxorpd zmm17{k1}{z}, zmm18, zmm31
evex_29780:
  {evex} vxorpd zmm17{k7}{z}, zmm18, zmm31
evex_29781:
  {evex} vxorpd zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
evex_29782:
  {evex} vxorpd zmm17{k7}, zmm18, zmmword ptr [r13+r12*4+64]
evex_29783:
  {evex} vxorpd zmm17{k1}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_29784:
  {evex} vxorpd zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_29785:
  {evex} vxorpd zmm17{k1}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_29786:
  {evex} vxorpd zmm17{k7}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_29787:
  {evex} vxorpd zmm17{k1}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_29788:
  {evex} vxorpd zmm17{k7}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_29789:
  {evex} vpmullq xmm17{k1}, xmm18, xmm31
evex_29790:
  {evex} vpmullq xmm17{k7}, xmm18, xmm31
evex_29791:
  {evex} vpmullq xmm17{k1}{z}, xmm18, xmm31
evex_29792:
  {evex} vpmullq xmm17{k7}{z}, xmm18, xmm31
evex_29793:
  {evex} vpmullq xmm17{k1}, xmm18, xmmword ptr [r13+r12*4+64]
evex_29794:
  {evex} vpmullq xmm17{k7}, xmm18, xmmword ptr [r13+r12*4+64]
evex_29795:
  {evex} vpmullq xmm17{k1}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_29796:
  {evex} vpmullq xmm17{k7}{z}, xmm18, xmmword ptr [r13+r12*4+64]
evex_29797:
  {evex} vpmullq xmm17{k1}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_29798:
  {evex} vpmullq xmm17{k7}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_29799:
  {evex} vpmullq xmm17{k1}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_29800:
  {evex} vpmullq xmm17{k7}{z}, xmm18, qword ptr [r13+r12*4+64]{1to2}
evex_29801:
  {evex} vpmullq ymm17{k1}, ymm18, ymm31
evex_29802:
  {evex} vpmullq ymm17{k7}, ymm18, ymm31
evex_29803:
  {evex} vpmullq ymm17{k1}{z}, ymm18, ymm31
evex_29804:
  {evex} vpmullq ymm17{k7}{z}, ymm18, ymm31
evex_29805:
  {evex} vpmullq ymm17{k1}, ymm18, ymmword ptr [r13+r12*4+64]
evex_29806:
  {evex} vpmullq ymm17{k7}, ymm18, ymmword ptr [r13+r12*4+64]
evex_29807:
  {evex} vpmullq ymm17{k1}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_29808:
  {evex} vpmullq ymm17{k7}{z}, ymm18, ymmword ptr [r13+r12*4+64]
evex_29809:
  {evex} vpmullq ymm17{k1}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_29810:
  {evex} vpmullq ymm17{k7}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_29811:
  {evex} vpmullq ymm17{k1}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_29812:
  {evex} vpmullq ymm17{k7}{z}, ymm18, qword ptr [r13+r12*4+64]{1to4}
evex_29813:
  {evex} vpmullq zmm17{k1}, zmm18, zmm31
evex_29814:
  {evex} vpmullq zmm17{k7}, zmm18, zmm31
evex_29815:
  {evex} vpmullq zmm17{k1}{z}, zmm18, zmm31
evex_29816:
  {evex} vpmullq zmm17{k7}{z}, zmm18, zmm31
evex_29817:
  {evex} vpmullq zmm17{k1}, zmm18, zmmword ptr [r13+r12*4+64]
evex_29818:
  {evex} vpmullq zmm17{k7}, zmm18, zmmword ptr [r13+r12*4+64]
evex_29819:
  {evex} vpmullq zmm17{k1}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_29820:
  {evex} vpmullq zmm17{k7}{z}, zmm18, zmmword ptr [r13+r12*4+64]
evex_29821:
  {evex} vpmullq zmm17{k1}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_29822:
  {evex} vpmullq zmm17{k7}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_29823:
  {evex} vpmullq zmm17{k1}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_29824:
  {evex} vpmullq zmm17{k7}{z}, zmm18, qword ptr [r13+r12*4+64]{1to8}
evex_29825:
  {evex} vandps xmm17{k3}{z}, xmm18, xmmword ptr [r13-2048]
evex_29826:
  {evex} vandps xmm17{k3}{z}, xmm18, xmmword ptr [r13+2032]
evex_29827:
  {evex} vandps xmm17{k3}{z}, xmm18, xmmword ptr [r13-2064]
evex_29828:
  {evex} vandps xmm17{k3}{z}, xmm18, xmmword ptr [r13+2048]
evex_29829:
  {evex} vandps xmm17{k3}{z}, xmm18, xmmword ptr [r13+17]
evex_29830:
  {evex} vandps xmm17{k3}{z}, xmm18, xmmword ptr [r13-17]
evex_29831:
  {evex} vandps xmm17{k3}{z}, xmm18, xmmword ptr [r13+0]
evex_29832:
  {evex} vandps xmm17{k3}{z}, xmm18, dword ptr [r13-512]{1to4}
evex_29833:
  {evex} vandps xmm17{k3}{z}, xmm18, dword ptr [r13+508]{1to4}
evex_29834:
  {evex} vandps xmm17{k3}{z}, xmm18, dword ptr [r13-516]{1to4}
evex_29835:
  {evex} vandps xmm17{k3}{z}, xmm18, dword ptr [r13+512]{1to4}
evex_29836:
  {evex} vandps xmm17{k3}{z}, xmm18, dword ptr [r13+5]{1to4}
evex_29837:
  {evex} vandps xmm17{k3}{z}, xmm18, dword ptr [r13-5]{1to4}
evex_29838:
  {evex} vandps xmm17{k3}{z}, xmm18, dword ptr [r13+0]{1to4}
evex_29839:
  {evex} vandps ymm17{k3}{z}, ymm18, ymmword ptr [r13-4096]
evex_29840:
  {evex} vandps ymm17{k3}{z}, ymm18, ymmword ptr [r13+4064]
evex_29841:
  {evex} vandps ymm17{k3}{z}, ymm18, ymmword ptr [r13-4128]
evex_29842:
  {evex} vandps ymm17{k3}{z}, ymm18, ymmword ptr [r13+4096]
evex_29843:
  {evex} vandps ymm17{k3}{z}, ymm18, ymmword ptr [r13+33]
evex_29844:
  {evex} vandps ymm17{k3}{z}, ymm18, ymmword ptr [r13-33]
evex_29845:
  {evex} vandps ymm17{k3}{z}, ymm18, ymmword ptr [r13+0]
evex_29846:
  {evex} vandps ymm17{k3}{z}, ymm18, dword ptr [r13-512]{1to8}
evex_29847:
  {evex} vandps ymm17{k3}{z}, ymm18, dword ptr [r13+508]{1to8}
evex_29848:
  {evex} vandps ymm17{k3}{z}, ymm18, dword ptr [r13-516]{1to8}
evex_29849:
  {evex} vandps ymm17{k3}{z}, ymm18, dword ptr [r13+512]{1to8}
evex_29850:
  {evex} vandps ymm17{k3}{z}, ymm18, dword ptr [r13+5]{1to8}
evex_29851:
  {evex} vandps ymm17{k3}{z}, ymm18, dword ptr [r13-5]{1to8}
evex_29852:
  {evex} vandps ymm17{k3}{z}, ymm18, dword ptr [r13+0]{1to8}
evex_29853:
  {evex} vandps zmm17{k3}{z}, zmm18, zmmword ptr [r13-8192]
evex_29854:
  {evex} vandps zmm17{k3}{z}, zmm18, zmmword ptr [r13+8128]
evex_29855:
  {evex} vandps zmm17{k3}{z}, zmm18, zmmword ptr [r13-8256]
evex_29856:
  {evex} vandps zmm17{k3}{z}, zmm18, zmmword ptr [r13+8192]
evex_29857:
  {evex} vandps zmm17{k3}{z}, zmm18, zmmword ptr [r13+65]
evex_29858:
  {evex} vandps zmm17{k3}{z}, zmm18, zmmword ptr [r13-65]
evex_29859:
  {evex} vandps zmm17{k3}{z}, zmm18, zmmword ptr [r13+0]
evex_29860:
  {evex} vandps zmm17{k3}{z}, zmm18, dword ptr [r13-512]{1to16}
evex_29861:
  {evex} vandps zmm17{k3}{z}, zmm18, dword ptr [r13+508]{1to16}
evex_29862:
  {evex} vandps zmm17{k3}{z}, zmm18, dword ptr [r13-516]{1to16}
evex_29863:
  {evex} vandps zmm17{k3}{z}, zmm18, dword ptr [r13+512]{1to16}
evex_29864:
  {evex} vandps zmm17{k3}{z}, zmm18, dword ptr [r13+5]{1to16}
evex_29865:
  {evex} vandps zmm17{k3}{z}, zmm18, dword ptr [r13-5]{1to16}
evex_29866:
  {evex} vandps zmm17{k3}{z}, zmm18, dword ptr [r13+0]{1to16}
evex_29867:
  {evex} vandpd xmm17{k3}{z}, xmm18, xmmword ptr [r13-2048]
evex_29868:
  {evex} vandpd xmm17{k3}{z}, xmm18, xmmword ptr [r13+2032]
evex_29869:
  {evex} vandpd xmm17{k3}{z}, xmm18, xmmword ptr [r13-2064]
evex_29870:
  {evex} vandpd xmm17{k3}{z}, xmm18, xmmword ptr [r13+2048]
evex_29871:
  {evex} vandpd xmm17{k3}{z}, xmm18, xmmword ptr [r13+17]
evex_29872:
  {evex} vandpd xmm17{k3}{z}, xmm18, xmmword ptr [r13-17]
evex_29873:
  {evex} vandpd xmm17{k3}{z}, xmm18, xmmword ptr [r13+0]
evex_29874:
  {evex} vandpd xmm17{k3}{z}, xmm18, qword ptr [r13-1024]{1to2}
evex_29875:
  {evex} vandpd xmm17{k3}{z}, xmm18, qword ptr [r13+1016]{1to2}
evex_29876:
  {evex} vandpd xmm17{k3}{z}, xmm18, qword ptr [r13-1032]{1to2}
evex_29877:
  {evex} vandpd xmm17{k3}{z}, xmm18, qword ptr [r13+1024]{1to2}
evex_29878:
  {evex} vandpd xmm17{k3}{z}, xmm18, qword ptr [r13+9]{1to2}
evex_29879:
  {evex} vandpd xmm17{k3}{z}, xmm18, qword ptr [r13-9]{1to2}
evex_29880:
  {evex} vandpd xmm17{k3}{z}, xmm18, qword ptr [r13+0]{1to2}
evex_29881:
  {evex} vandpd ymm17{k3}{z}, ymm18, ymmword ptr [r13-4096]
evex_29882:
  {evex} vandpd ymm17{k3}{z}, ymm18, ymmword ptr [r13+4064]
evex_29883:
  {evex} vandpd ymm17{k3}{z}, ymm18, ymmword ptr [r13-4128]
evex_29884:
  {evex} vandpd ymm17{k3}{z}, ymm18, ymmword ptr [r13+4096]
evex_29885:
  {evex} vandpd ymm17{k3}{z}, ymm18, ymmword ptr [r13+33]
evex_29886:
  {evex} vandpd ymm17{k3}{z}, ymm18, ymmword ptr [r13-33]
evex_29887:
  {evex} vandpd ymm17{k3}{z}, ymm18, ymmword ptr [r13+0]
evex_29888:
  {evex} vandpd ymm17{k3}{z}, ymm18, qword ptr [r13-1024]{1to4}
evex_29889:
  {evex} vandpd ymm17{k3}{z}, ymm18, qword ptr [r13+1016]{1to4}
evex_29890:
  {evex} vandpd ymm17{k3}{z}, ymm18, qword ptr [r13-1032]{1to4}
evex_29891:
  {evex} vandpd ymm17{k3}{z}, ymm18, qword ptr [r13+1024]{1to4}
evex_29892:
  {evex} vandpd ymm17{k3}{z}, ymm18, qword ptr [r13+9]{1to4}
evex_29893:
  {evex} vandpd ymm17{k3}{z}, ymm18, qword ptr [r13-9]{1to4}
evex_29894:
  {evex} vandpd ymm17{k3}{z}, ymm18, qword ptr [r13+0]{1to4}
evex_29895:
  {evex} vandpd zmm17{k3}{z}, zmm18, zmmword ptr [r13-8192]
evex_29896:
  {evex} vandpd zmm17{k3}{z}, zmm18, zmmword ptr [r13+8128]
evex_29897:
  {evex} vandpd zmm17{k3}{z}, zmm18, zmmword ptr [r13-8256]
evex_29898:
  {evex} vandpd zmm17{k3}{z}, zmm18, zmmword ptr [r13+8192]
evex_29899:
  {evex} vandpd zmm17{k3}{z}, zmm18, zmmword ptr [r13+65]
evex_29900:
  {evex} vandpd zmm17{k3}{z}, zmm18, zmmword ptr [r13-65]
evex_29901:
  {evex} vandpd zmm17{k3}{z}, zmm18, zmmword ptr [r13+0]
evex_29902:
  {evex} vandpd zmm17{k3}{z}, zmm18, qword ptr [r13-1024]{1to8}
evex_29903:
  {evex} vandpd zmm17{k3}{z}, zmm18, qword ptr [r13+1016]{1to8}
evex_29904:
  {evex} vandpd zmm17{k3}{z}, zmm18, qword ptr [r13-1032]{1to8}
evex_29905:
  {evex} vandpd zmm17{k3}{z}, zmm18, qword ptr [r13+1024]{1to8}
evex_29906:
  {evex} vandpd zmm17{k3}{z}, zmm18, qword ptr [r13+9]{1to8}
evex_29907:
  {evex} vandpd zmm17{k3}{z}, zmm18, qword ptr [r13-9]{1to8}
evex_29908:
  {evex} vandpd zmm17{k3}{z}, zmm18, qword ptr [r13+0]{1to8}
evex_29909:
  {evex} vandnps xmm17{k3}{z}, xmm18, xmmword ptr [r13-2048]
evex_29910:
  {evex} vandnps xmm17{k3}{z}, xmm18, xmmword ptr [r13+2032]
evex_29911:
  {evex} vandnps xmm17{k3}{z}, xmm18, xmmword ptr [r13-2064]
evex_29912:
  {evex} vandnps xmm17{k3}{z}, xmm18, xmmword ptr [r13+2048]
evex_29913:
  {evex} vandnps xmm17{k3}{z}, xmm18, xmmword ptr [r13+17]
evex_29914:
  {evex} vandnps xmm17{k3}{z}, xmm18, xmmword ptr [r13-17]
evex_29915:
  {evex} vandnps xmm17{k3}{z}, xmm18, xmmword ptr [r13+0]
evex_29916:
  {evex} vandnps xmm17{k3}{z}, xmm18, dword ptr [r13-512]{1to4}
evex_29917:
  {evex} vandnps xmm17{k3}{z}, xmm18, dword ptr [r13+508]{1to4}
evex_29918:
  {evex} vandnps xmm17{k3}{z}, xmm18, dword ptr [r13-516]{1to4}
evex_29919:
  {evex} vandnps xmm17{k3}{z}, xmm18, dword ptr [r13+512]{1to4}
evex_29920:
  {evex} vandnps xmm17{k3}{z}, xmm18, dword ptr [r13+5]{1to4}
evex_29921:
  {evex} vandnps xmm17{k3}{z}, xmm18, dword ptr [r13-5]{1to4}
evex_29922:
  {evex} vandnps xmm17{k3}{z}, xmm18, dword ptr [r13+0]{1to4}
evex_29923:
  {evex} vandnps ymm17{k3}{z}, ymm18, ymmword ptr [r13-4096]
evex_29924:
  {evex} vandnps ymm17{k3}{z}, ymm18, ymmword ptr [r13+4064]
evex_29925:
  {evex} vandnps ymm17{k3}{z}, ymm18, ymmword ptr [r13-4128]
evex_29926:
  {evex} vandnps ymm17{k3}{z}, ymm18, ymmword ptr [r13+4096]
evex_29927:
  {evex} vandnps ymm17{k3}{z}, ymm18, ymmword ptr [r13+33]
evex_29928:
  {evex} vandnps ymm17{k3}{z}, ymm18, ymmword ptr [r13-33]
evex_29929:
  {evex} vandnps ymm17{k3}{z}, ymm18, ymmword ptr [r13+0]
evex_29930:
  {evex} vandnps ymm17{k3}{z}, ymm18, dword ptr [r13-512]{1to8}
evex_29931:
  {evex} vandnps ymm17{k3}{z}, ymm18, dword ptr [r13+508]{1to8}
evex_29932:
  {evex} vandnps ymm17{k3}{z}, ymm18, dword ptr [r13-516]{1to8}
evex_29933:
  {evex} vandnps ymm17{k3}{z}, ymm18, dword ptr [r13+512]{1to8}
evex_29934:
  {evex} vandnps ymm17{k3}{z}, ymm18, dword ptr [r13+5]{1to8}
evex_29935:
  {evex} vandnps ymm17{k3}{z}, ymm18, dword ptr [r13-5]{1to8}
evex_29936:
  {evex} vandnps ymm17{k3}{z}, ymm18, dword ptr [r13+0]{1to8}
evex_29937:
  {evex} vandnps zmm17{k3}{z}, zmm18, zmmword ptr [r13-8192]
evex_29938:
  {evex} vandnps zmm17{k3}{z}, zmm18, zmmword ptr [r13+8128]
evex_29939:
  {evex} vandnps zmm17{k3}{z}, zmm18, zmmword ptr [r13-8256]
evex_29940:
  {evex} vandnps zmm17{k3}{z}, zmm18, zmmword ptr [r13+8192]
evex_29941:
  {evex} vandnps zmm17{k3}{z}, zmm18, zmmword ptr [r13+65]
evex_29942:
  {evex} vandnps zmm17{k3}{z}, zmm18, zmmword ptr [r13-65]
evex_29943:
  {evex} vandnps zmm17{k3}{z}, zmm18, zmmword ptr [r13+0]
evex_29944:
  {evex} vandnps zmm17{k3}{z}, zmm18, dword ptr [r13-512]{1to16}
evex_29945:
  {evex} vandnps zmm17{k3}{z}, zmm18, dword ptr [r13+508]{1to16}
evex_29946:
  {evex} vandnps zmm17{k3}{z}, zmm18, dword ptr [r13-516]{1to16}
evex_29947:
  {evex} vandnps zmm17{k3}{z}, zmm18, dword ptr [r13+512]{1to16}
evex_29948:
  {evex} vandnps zmm17{k3}{z}, zmm18, dword ptr [r13+5]{1to16}
evex_29949:
  {evex} vandnps zmm17{k3}{z}, zmm18, dword ptr [r13-5]{1to16}
evex_29950:
  {evex} vandnps zmm17{k3}{z}, zmm18, dword ptr [r13+0]{1to16}
evex_29951:
  {evex} vandnpd xmm17{k3}{z}, xmm18, xmmword ptr [r13-2048]
evex_29952:
  {evex} vandnpd xmm17{k3}{z}, xmm18, xmmword ptr [r13+2032]
evex_29953:
  {evex} vandnpd xmm17{k3}{z}, xmm18, xmmword ptr [r13-2064]
evex_29954:
  {evex} vandnpd xmm17{k3}{z}, xmm18, xmmword ptr [r13+2048]
evex_29955:
  {evex} vandnpd xmm17{k3}{z}, xmm18, xmmword ptr [r13+17]
evex_29956:
  {evex} vandnpd xmm17{k3}{z}, xmm18, xmmword ptr [r13-17]
evex_29957:
  {evex} vandnpd xmm17{k3}{z}, xmm18, xmmword ptr [r13+0]
evex_29958:
  {evex} vandnpd xmm17{k3}{z}, xmm18, qword ptr [r13-1024]{1to2}
evex_29959:
  {evex} vandnpd xmm17{k3}{z}, xmm18, qword ptr [r13+1016]{1to2}
evex_29960:
  {evex} vandnpd xmm17{k3}{z}, xmm18, qword ptr [r13-1032]{1to2}
evex_29961:
  {evex} vandnpd xmm17{k3}{z}, xmm18, qword ptr [r13+1024]{1to2}
evex_29962:
  {evex} vandnpd xmm17{k3}{z}, xmm18, qword ptr [r13+9]{1to2}
evex_29963:
  {evex} vandnpd xmm17{k3}{z}, xmm18, qword ptr [r13-9]{1to2}
evex_29964:
  {evex} vandnpd xmm17{k3}{z}, xmm18, qword ptr [r13+0]{1to2}
evex_29965:
  {evex} vandnpd ymm17{k3}{z}, ymm18, ymmword ptr [r13-4096]
evex_29966:
  {evex} vandnpd ymm17{k3}{z}, ymm18, ymmword ptr [r13+4064]
evex_29967:
  {evex} vandnpd ymm17{k3}{z}, ymm18, ymmword ptr [r13-4128]
evex_29968:
  {evex} vandnpd ymm17{k3}{z}, ymm18, ymmword ptr [r13+4096]
evex_29969:
  {evex} vandnpd ymm17{k3}{z}, ymm18, ymmword ptr [r13+33]
evex_29970:
  {evex} vandnpd ymm17{k3}{z}, ymm18, ymmword ptr [r13-33]
evex_29971:
  {evex} vandnpd ymm17{k3}{z}, ymm18, ymmword ptr [r13+0]
evex_29972:
  {evex} vandnpd ymm17{k3}{z}, ymm18, qword ptr [r13-1024]{1to4}
evex_29973:
  {evex} vandnpd ymm17{k3}{z}, ymm18, qword ptr [r13+1016]{1to4}
evex_29974:
  {evex} vandnpd ymm17{k3}{z}, ymm18, qword ptr [r13-1032]{1to4}
evex_29975:
  {evex} vandnpd ymm17{k3}{z}, ymm18, qword ptr [r13+1024]{1to4}
evex_29976:
  {evex} vandnpd ymm17{k3}{z}, ymm18, qword ptr [r13+9]{1to4}
evex_29977:
  {evex} vandnpd ymm17{k3}{z}, ymm18, qword ptr [r13-9]{1to4}
evex_29978:
  {evex} vandnpd ymm17{k3}{z}, ymm18, qword ptr [r13+0]{1to4}
evex_29979:
  {evex} vandnpd zmm17{k3}{z}, zmm18, zmmword ptr [r13-8192]
evex_29980:
  {evex} vandnpd zmm17{k3}{z}, zmm18, zmmword ptr [r13+8128]
evex_29981:
  {evex} vandnpd zmm17{k3}{z}, zmm18, zmmword ptr [r13-8256]
evex_29982:
  {evex} vandnpd zmm17{k3}{z}, zmm18, zmmword ptr [r13+8192]
evex_29983:
  {evex} vandnpd zmm17{k3}{z}, zmm18, zmmword ptr [r13+65]
evex_29984:
  {evex} vandnpd zmm17{k3}{z}, zmm18, zmmword ptr [r13-65]
evex_29985:
  {evex} vandnpd zmm17{k3}{z}, zmm18, zmmword ptr [r13+0]
evex_29986:
  {evex} vandnpd zmm17{k3}{z}, zmm18, qword ptr [r13-1024]{1to8}
evex_29987:
  {evex} vandnpd zmm17{k3}{z}, zmm18, qword ptr [r13+1016]{1to8}
evex_29988:
  {evex} vandnpd zmm17{k3}{z}, zmm18, qword ptr [r13-1032]{1to8}
evex_29989:
  {evex} vandnpd zmm17{k3}{z}, zmm18, qword ptr [r13+1024]{1to8}
evex_29990:
  {evex} vandnpd zmm17{k3}{z}, zmm18, qword ptr [r13+9]{1to8}
evex_29991:
  {evex} vandnpd zmm17{k3}{z}, zmm18, qword ptr [r13-9]{1to8}
evex_29992:
  {evex} vandnpd zmm17{k3}{z}, zmm18, qword ptr [r13+0]{1to8}
evex_29993:
  {evex} vorps xmm17{k3}{z}, xmm18, xmmword ptr [r13-2048]
evex_29994:
  {evex} vorps xmm17{k3}{z}, xmm18, xmmword ptr [r13+2032]
evex_29995:
  {evex} vorps xmm17{k3}{z}, xmm18, xmmword ptr [r13-2064]
evex_29996:
  {evex} vorps xmm17{k3}{z}, xmm18, xmmword ptr [r13+2048]
evex_29997:
  {evex} vorps xmm17{k3}{z}, xmm18, xmmword ptr [r13+17]
evex_29998:
  {evex} vorps xmm17{k3}{z}, xmm18, xmmword ptr [r13-17]
evex_29999:
  {evex} vorps xmm17{k3}{z}, xmm18, xmmword ptr [r13+0]
evex_30000:
  {evex} vorps xmm17{k3}{z}, xmm18, dword ptr [r13-512]{1to4}
evex_30001:
  {evex} vorps xmm17{k3}{z}, xmm18, dword ptr [r13+508]{1to4}
evex_30002:
  {evex} vorps xmm17{k3}{z}, xmm18, dword ptr [r13-516]{1to4}
evex_30003:
  {evex} vorps xmm17{k3}{z}, xmm18, dword ptr [r13+512]{1to4}
evex_30004:
  {evex} vorps xmm17{k3}{z}, xmm18, dword ptr [r13+5]{1to4}
evex_30005:
  {evex} vorps xmm17{k3}{z}, xmm18, dword ptr [r13-5]{1to4}
evex_30006:
  {evex} vorps xmm17{k3}{z}, xmm18, dword ptr [r13+0]{1to4}
evex_30007:
  {evex} vorps ymm17{k3}{z}, ymm18, ymmword ptr [r13-4096]
evex_30008:
  {evex} vorps ymm17{k3}{z}, ymm18, ymmword ptr [r13+4064]
evex_30009:
  {evex} vorps ymm17{k3}{z}, ymm18, ymmword ptr [r13-4128]
evex_30010:
  {evex} vorps ymm17{k3}{z}, ymm18, ymmword ptr [r13+4096]
evex_30011:
  {evex} vorps ymm17{k3}{z}, ymm18, ymmword ptr [r13+33]
evex_30012:
  {evex} vorps ymm17{k3}{z}, ymm18, ymmword ptr [r13-33]
evex_30013:
  {evex} vorps ymm17{k3}{z}, ymm18, ymmword ptr [r13+0]
evex_30014:
  {evex} vorps ymm17{k3}{z}, ymm18, dword ptr [r13-512]{1to8}
evex_30015:
  {evex} vorps ymm17{k3}{z}, ymm18, dword ptr [r13+508]{1to8}
evex_30016:
  {evex} vorps ymm17{k3}{z}, ymm18, dword ptr [r13-516]{1to8}
evex_30017:
  {evex} vorps ymm17{k3}{z}, ymm18, dword ptr [r13+512]{1to8}
evex_30018:
  {evex} vorps ymm17{k3}{z}, ymm18, dword ptr [r13+5]{1to8}
evex_30019:
  {evex} vorps ymm17{k3}{z}, ymm18, dword ptr [r13-5]{1to8}
evex_30020:
  {evex} vorps ymm17{k3}{z}, ymm18, dword ptr [r13+0]{1to8}
evex_30021:
  {evex} vorps zmm17{k3}{z}, zmm18, zmmword ptr [r13-8192]
evex_30022:
  {evex} vorps zmm17{k3}{z}, zmm18, zmmword ptr [r13+8128]
evex_30023:
  {evex} vorps zmm17{k3}{z}, zmm18, zmmword ptr [r13-8256]
evex_30024:
  {evex} vorps zmm17{k3}{z}, zmm18, zmmword ptr [r13+8192]
evex_30025:
  {evex} vorps zmm17{k3}{z}, zmm18, zmmword ptr [r13+65]
evex_30026:
  {evex} vorps zmm17{k3}{z}, zmm18, zmmword ptr [r13-65]
evex_30027:
  {evex} vorps zmm17{k3}{z}, zmm18, zmmword ptr [r13+0]
evex_30028:
  {evex} vorps zmm17{k3}{z}, zmm18, dword ptr [r13-512]{1to16}
evex_30029:
  {evex} vorps zmm17{k3}{z}, zmm18, dword ptr [r13+508]{1to16}
evex_30030:
  {evex} vorps zmm17{k3}{z}, zmm18, dword ptr [r13-516]{1to16}
evex_30031:
  {evex} vorps zmm17{k3}{z}, zmm18, dword ptr [r13+512]{1to16}
evex_30032:
  {evex} vorps zmm17{k3}{z}, zmm18, dword ptr [r13+5]{1to16}
evex_30033:
  {evex} vorps zmm17{k3}{z}, zmm18, dword ptr [r13-5]{1to16}
evex_30034:
  {evex} vorps zmm17{k3}{z}, zmm18, dword ptr [r13+0]{1to16}
evex_30035:
  {evex} vorpd xmm17{k3}{z}, xmm18, xmmword ptr [r13-2048]
evex_30036:
  {evex} vorpd xmm17{k3}{z}, xmm18, xmmword ptr [r13+2032]
evex_30037:
  {evex} vorpd xmm17{k3}{z}, xmm18, xmmword ptr [r13-2064]
evex_30038:
  {evex} vorpd xmm17{k3}{z}, xmm18, xmmword ptr [r13+2048]
evex_30039:
  {evex} vorpd xmm17{k3}{z}, xmm18, xmmword ptr [r13+17]
evex_30040:
  {evex} vorpd xmm17{k3}{z}, xmm18, xmmword ptr [r13-17]
evex_30041:
  {evex} vorpd xmm17{k3}{z}, xmm18, xmmword ptr [r13+0]
evex_30042:
  {evex} vorpd xmm17{k3}{z}, xmm18, qword ptr [r13-1024]{1to2}
evex_30043:
  {evex} vorpd xmm17{k3}{z}, xmm18, qword ptr [r13+1016]{1to2}
evex_30044:
  {evex} vorpd xmm17{k3}{z}, xmm18, qword ptr [r13-1032]{1to2}
evex_30045:
  {evex} vorpd xmm17{k3}{z}, xmm18, qword ptr [r13+1024]{1to2}
evex_30046:
  {evex} vorpd xmm17{k3}{z}, xmm18, qword ptr [r13+9]{1to2}
evex_30047:
  {evex} vorpd xmm17{k3}{z}, xmm18, qword ptr [r13-9]{1to2}
evex_30048:
  {evex} vorpd xmm17{k3}{z}, xmm18, qword ptr [r13+0]{1to2}
evex_30049:
  {evex} vorpd ymm17{k3}{z}, ymm18, ymmword ptr [r13-4096]
evex_30050:
  {evex} vorpd ymm17{k3}{z}, ymm18, ymmword ptr [r13+4064]
evex_30051:
  {evex} vorpd ymm17{k3}{z}, ymm18, ymmword ptr [r13-4128]
evex_30052:
  {evex} vorpd ymm17{k3}{z}, ymm18, ymmword ptr [r13+4096]
evex_30053:
  {evex} vorpd ymm17{k3}{z}, ymm18, ymmword ptr [r13+33]
evex_30054:
  {evex} vorpd ymm17{k3}{z}, ymm18, ymmword ptr [r13-33]
evex_30055:
  {evex} vorpd ymm17{k3}{z}, ymm18, ymmword ptr [r13+0]
evex_30056:
  {evex} vorpd ymm17{k3}{z}, ymm18, qword ptr [r13-1024]{1to4}
evex_30057:
  {evex} vorpd ymm17{k3}{z}, ymm18, qword ptr [r13+1016]{1to4}
evex_30058:
  {evex} vorpd ymm17{k3}{z}, ymm18, qword ptr [r13-1032]{1to4}
evex_30059:
  {evex} vorpd ymm17{k3}{z}, ymm18, qword ptr [r13+1024]{1to4}
evex_30060:
  {evex} vorpd ymm17{k3}{z}, ymm18, qword ptr [r13+9]{1to4}
evex_30061:
  {evex} vorpd ymm17{k3}{z}, ymm18, qword ptr [r13-9]{1to4}
evex_30062:
  {evex} vorpd ymm17{k3}{z}, ymm18, qword ptr [r13+0]{1to4}
evex_30063:
  {evex} vorpd zmm17{k3}{z}, zmm18, zmmword ptr [r13-8192]
evex_30064:
  {evex} vorpd zmm17{k3}{z}, zmm18, zmmword ptr [r13+8128]
evex_30065:
  {evex} vorpd zmm17{k3}{z}, zmm18, zmmword ptr [r13-8256]
evex_30066:
  {evex} vorpd zmm17{k3}{z}, zmm18, zmmword ptr [r13+8192]
evex_30067:
  {evex} vorpd zmm17{k3}{z}, zmm18, zmmword ptr [r13+65]
evex_30068:
  {evex} vorpd zmm17{k3}{z}, zmm18, zmmword ptr [r13-65]
evex_30069:
  {evex} vorpd zmm17{k3}{z}, zmm18, zmmword ptr [r13+0]
evex_30070:
  {evex} vorpd zmm17{k3}{z}, zmm18, qword ptr [r13-1024]{1to8}
evex_30071:
  {evex} vorpd zmm17{k3}{z}, zmm18, qword ptr [r13+1016]{1to8}
evex_30072:
  {evex} vorpd zmm17{k3}{z}, zmm18, qword ptr [r13-1032]{1to8}
evex_30073:
  {evex} vorpd zmm17{k3}{z}, zmm18, qword ptr [r13+1024]{1to8}
evex_30074:
  {evex} vorpd zmm17{k3}{z}, zmm18, qword ptr [r13+9]{1to8}
evex_30075:
  {evex} vorpd zmm17{k3}{z}, zmm18, qword ptr [r13-9]{1to8}
evex_30076:
  {evex} vorpd zmm17{k3}{z}, zmm18, qword ptr [r13+0]{1to8}
evex_30077:
  {evex} vxorps xmm17{k3}{z}, xmm18, xmmword ptr [r13-2048]
evex_30078:
  {evex} vxorps xmm17{k3}{z}, xmm18, xmmword ptr [r13+2032]
evex_30079:
  {evex} vxorps xmm17{k3}{z}, xmm18, xmmword ptr [r13-2064]
evex_30080:
  {evex} vxorps xmm17{k3}{z}, xmm18, xmmword ptr [r13+2048]
evex_30081:
  {evex} vxorps xmm17{k3}{z}, xmm18, xmmword ptr [r13+17]
evex_30082:
  {evex} vxorps xmm17{k3}{z}, xmm18, xmmword ptr [r13-17]
evex_30083:
  {evex} vxorps xmm17{k3}{z}, xmm18, xmmword ptr [r13+0]
evex_30084:
  {evex} vxorps xmm17{k3}{z}, xmm18, dword ptr [r13-512]{1to4}
evex_30085:
  {evex} vxorps xmm17{k3}{z}, xmm18, dword ptr [r13+508]{1to4}
evex_30086:
  {evex} vxorps xmm17{k3}{z}, xmm18, dword ptr [r13-516]{1to4}
evex_30087:
  {evex} vxorps xmm17{k3}{z}, xmm18, dword ptr [r13+512]{1to4}
evex_30088:
  {evex} vxorps xmm17{k3}{z}, xmm18, dword ptr [r13+5]{1to4}
evex_30089:
  {evex} vxorps xmm17{k3}{z}, xmm18, dword ptr [r13-5]{1to4}
evex_30090:
  {evex} vxorps xmm17{k3}{z}, xmm18, dword ptr [r13+0]{1to4}
evex_30091:
  {evex} vxorps ymm17{k3}{z}, ymm18, ymmword ptr [r13-4096]
evex_30092:
  {evex} vxorps ymm17{k3}{z}, ymm18, ymmword ptr [r13+4064]
evex_30093:
  {evex} vxorps ymm17{k3}{z}, ymm18, ymmword ptr [r13-4128]
evex_30094:
  {evex} vxorps ymm17{k3}{z}, ymm18, ymmword ptr [r13+4096]
evex_30095:
  {evex} vxorps ymm17{k3}{z}, ymm18, ymmword ptr [r13+33]
evex_30096:
  {evex} vxorps ymm17{k3}{z}, ymm18, ymmword ptr [r13-33]
evex_30097:
  {evex} vxorps ymm17{k3}{z}, ymm18, ymmword ptr [r13+0]
evex_30098:
  {evex} vxorps ymm17{k3}{z}, ymm18, dword ptr [r13-512]{1to8}
evex_30099:
  {evex} vxorps ymm17{k3}{z}, ymm18, dword ptr [r13+508]{1to8}
evex_30100:
  {evex} vxorps ymm17{k3}{z}, ymm18, dword ptr [r13-516]{1to8}
evex_30101:
  {evex} vxorps ymm17{k3}{z}, ymm18, dword ptr [r13+512]{1to8}
evex_30102:
  {evex} vxorps ymm17{k3}{z}, ymm18, dword ptr [r13+5]{1to8}
evex_30103:
  {evex} vxorps ymm17{k3}{z}, ymm18, dword ptr [r13-5]{1to8}
evex_30104:
  {evex} vxorps ymm17{k3}{z}, ymm18, dword ptr [r13+0]{1to8}
evex_30105:
  {evex} vxorps zmm17{k3}{z}, zmm18, zmmword ptr [r13-8192]
evex_30106:
  {evex} vxorps zmm17{k3}{z}, zmm18, zmmword ptr [r13+8128]
evex_30107:
  {evex} vxorps zmm17{k3}{z}, zmm18, zmmword ptr [r13-8256]
evex_30108:
  {evex} vxorps zmm17{k3}{z}, zmm18, zmmword ptr [r13+8192]
evex_30109:
  {evex} vxorps zmm17{k3}{z}, zmm18, zmmword ptr [r13+65]
evex_30110:
  {evex} vxorps zmm17{k3}{z}, zmm18, zmmword ptr [r13-65]
evex_30111:
  {evex} vxorps zmm17{k3}{z}, zmm18, zmmword ptr [r13+0]
evex_30112:
  {evex} vxorps zmm17{k3}{z}, zmm18, dword ptr [r13-512]{1to16}
evex_30113:
  {evex} vxorps zmm17{k3}{z}, zmm18, dword ptr [r13+508]{1to16}
evex_30114:
  {evex} vxorps zmm17{k3}{z}, zmm18, dword ptr [r13-516]{1to16}
evex_30115:
  {evex} vxorps zmm17{k3}{z}, zmm18, dword ptr [r13+512]{1to16}
evex_30116:
  {evex} vxorps zmm17{k3}{z}, zmm18, dword ptr [r13+5]{1to16}
evex_30117:
  {evex} vxorps zmm17{k3}{z}, zmm18, dword ptr [r13-5]{1to16}
evex_30118:
  {evex} vxorps zmm17{k3}{z}, zmm18, dword ptr [r13+0]{1to16}
evex_30119:
  {evex} vxorpd xmm17{k3}{z}, xmm18, xmmword ptr [r13-2048]
evex_30120:
  {evex} vxorpd xmm17{k3}{z}, xmm18, xmmword ptr [r13+2032]
evex_30121:
  {evex} vxorpd xmm17{k3}{z}, xmm18, xmmword ptr [r13-2064]
evex_30122:
  {evex} vxorpd xmm17{k3}{z}, xmm18, xmmword ptr [r13+2048]
evex_30123:
  {evex} vxorpd xmm17{k3}{z}, xmm18, xmmword ptr [r13+17]
evex_30124:
  {evex} vxorpd xmm17{k3}{z}, xmm18, xmmword ptr [r13-17]
evex_30125:
  {evex} vxorpd xmm17{k3}{z}, xmm18, xmmword ptr [r13+0]
evex_30126:
  {evex} vxorpd xmm17{k3}{z}, xmm18, qword ptr [r13-1024]{1to2}
evex_30127:
  {evex} vxorpd xmm17{k3}{z}, xmm18, qword ptr [r13+1016]{1to2}
evex_30128:
  {evex} vxorpd xmm17{k3}{z}, xmm18, qword ptr [r13-1032]{1to2}
evex_30129:
  {evex} vxorpd xmm17{k3}{z}, xmm18, qword ptr [r13+1024]{1to2}
evex_30130:
  {evex} vxorpd xmm17{k3}{z}, xmm18, qword ptr [r13+9]{1to2}
evex_30131:
  {evex} vxorpd xmm17{k3}{z}, xmm18, qword ptr [r13-9]{1to2}
evex_30132:
  {evex} vxorpd xmm17{k3}{z}, xmm18, qword ptr [r13+0]{1to2}
evex_30133:
  {evex} vxorpd ymm17{k3}{z}, ymm18, ymmword ptr [r13-4096]
evex_30134:
  {evex} vxorpd ymm17{k3}{z}, ymm18, ymmword ptr [r13+4064]
evex_30135:
  {evex} vxorpd ymm17{k3}{z}, ymm18, ymmword ptr [r13-4128]
evex_30136:
  {evex} vxorpd ymm17{k3}{z}, ymm18, ymmword ptr [r13+4096]
evex_30137:
  {evex} vxorpd ymm17{k3}{z}, ymm18, ymmword ptr [r13+33]
evex_30138:
  {evex} vxorpd ymm17{k3}{z}, ymm18, ymmword ptr [r13-33]
evex_30139:
  {evex} vxorpd ymm17{k3}{z}, ymm18, ymmword ptr [r13+0]
evex_30140:
  {evex} vxorpd ymm17{k3}{z}, ymm18, qword ptr [r13-1024]{1to4}
evex_30141:
  {evex} vxorpd ymm17{k3}{z}, ymm18, qword ptr [r13+1016]{1to4}
evex_30142:
  {evex} vxorpd ymm17{k3}{z}, ymm18, qword ptr [r13-1032]{1to4}
evex_30143:
  {evex} vxorpd ymm17{k3}{z}, ymm18, qword ptr [r13+1024]{1to4}
evex_30144:
  {evex} vxorpd ymm17{k3}{z}, ymm18, qword ptr [r13+9]{1to4}
evex_30145:
  {evex} vxorpd ymm17{k3}{z}, ymm18, qword ptr [r13-9]{1to4}
evex_30146:
  {evex} vxorpd ymm17{k3}{z}, ymm18, qword ptr [r13+0]{1to4}
evex_30147:
  {evex} vxorpd zmm17{k3}{z}, zmm18, zmmword ptr [r13-8192]
evex_30148:
  {evex} vxorpd zmm17{k3}{z}, zmm18, zmmword ptr [r13+8128]
evex_30149:
  {evex} vxorpd zmm17{k3}{z}, zmm18, zmmword ptr [r13-8256]
evex_30150:
  {evex} vxorpd zmm17{k3}{z}, zmm18, zmmword ptr [r13+8192]
evex_30151:
  {evex} vxorpd zmm17{k3}{z}, zmm18, zmmword ptr [r13+65]
evex_30152:
  {evex} vxorpd zmm17{k3}{z}, zmm18, zmmword ptr [r13-65]
evex_30153:
  {evex} vxorpd zmm17{k3}{z}, zmm18, zmmword ptr [r13+0]
evex_30154:
  {evex} vxorpd zmm17{k3}{z}, zmm18, qword ptr [r13-1024]{1to8}
evex_30155:
  {evex} vxorpd zmm17{k3}{z}, zmm18, qword ptr [r13+1016]{1to8}
evex_30156:
  {evex} vxorpd zmm17{k3}{z}, zmm18, qword ptr [r13-1032]{1to8}
evex_30157:
  {evex} vxorpd zmm17{k3}{z}, zmm18, qword ptr [r13+1024]{1to8}
evex_30158:
  {evex} vxorpd zmm17{k3}{z}, zmm18, qword ptr [r13+9]{1to8}
evex_30159:
  {evex} vxorpd zmm17{k3}{z}, zmm18, qword ptr [r13-9]{1to8}
evex_30160:
  {evex} vxorpd zmm17{k3}{z}, zmm18, qword ptr [r13+0]{1to8}
evex_30161:
  {evex} vpmullq xmm17{k3}{z}, xmm18, xmmword ptr [r13-2048]
evex_30162:
  {evex} vpmullq xmm17{k3}{z}, xmm18, xmmword ptr [r13+2032]
evex_30163:
  {evex} vpmullq xmm17{k3}{z}, xmm18, xmmword ptr [r13-2064]
evex_30164:
  {evex} vpmullq xmm17{k3}{z}, xmm18, xmmword ptr [r13+2048]
evex_30165:
  {evex} vpmullq xmm17{k3}{z}, xmm18, xmmword ptr [r13+17]
evex_30166:
  {evex} vpmullq xmm17{k3}{z}, xmm18, xmmword ptr [r13-17]
evex_30167:
  {evex} vpmullq xmm17{k3}{z}, xmm18, xmmword ptr [r13+0]
evex_30168:
  {evex} vpmullq xmm17{k3}{z}, xmm18, qword ptr [r13-1024]{1to2}
evex_30169:
  {evex} vpmullq xmm17{k3}{z}, xmm18, qword ptr [r13+1016]{1to2}
evex_30170:
  {evex} vpmullq xmm17{k3}{z}, xmm18, qword ptr [r13-1032]{1to2}
evex_30171:
  {evex} vpmullq xmm17{k3}{z}, xmm18, qword ptr [r13+1024]{1to2}
evex_30172:
  {evex} vpmullq xmm17{k3}{z}, xmm18, qword ptr [r13+9]{1to2}
evex_30173:
  {evex} vpmullq xmm17{k3}{z}, xmm18, qword ptr [r13-9]{1to2}
evex_30174:
  {evex} vpmullq xmm17{k3}{z}, xmm18, qword ptr [r13+0]{1to2}
evex_30175:
  {evex} vpmullq ymm17{k3}{z}, ymm18, ymmword ptr [r13-4096]
evex_30176:
  {evex} vpmullq ymm17{k3}{z}, ymm18, ymmword ptr [r13+4064]
evex_30177:
  {evex} vpmullq ymm17{k3}{z}, ymm18, ymmword ptr [r13-4128]
evex_30178:
  {evex} vpmullq ymm17{k3}{z}, ymm18, ymmword ptr [r13+4096]
evex_30179:
  {evex} vpmullq ymm17{k3}{z}, ymm18, ymmword ptr [r13+33]
evex_30180:
  {evex} vpmullq ymm17{k3}{z}, ymm18, ymmword ptr [r13-33]
evex_30181:
  {evex} vpmullq ymm17{k3}{z}, ymm18, ymmword ptr [r13+0]
evex_30182:
  {evex} vpmullq ymm17{k3}{z}, ymm18, qword ptr [r13-1024]{1to4}
evex_30183:
  {evex} vpmullq ymm17{k3}{z}, ymm18, qword ptr [r13+1016]{1to4}
evex_30184:
  {evex} vpmullq ymm17{k3}{z}, ymm18, qword ptr [r13-1032]{1to4}
evex_30185:
  {evex} vpmullq ymm17{k3}{z}, ymm18, qword ptr [r13+1024]{1to4}
evex_30186:
  {evex} vpmullq ymm17{k3}{z}, ymm18, qword ptr [r13+9]{1to4}
evex_30187:
  {evex} vpmullq ymm17{k3}{z}, ymm18, qword ptr [r13-9]{1to4}
evex_30188:
  {evex} vpmullq ymm17{k3}{z}, ymm18, qword ptr [r13+0]{1to4}
evex_30189:
  {evex} vpmullq zmm17{k3}{z}, zmm18, zmmword ptr [r13-8192]
evex_30190:
  {evex} vpmullq zmm17{k3}{z}, zmm18, zmmword ptr [r13+8128]
evex_30191:
  {evex} vpmullq zmm17{k3}{z}, zmm18, zmmword ptr [r13-8256]
evex_30192:
  {evex} vpmullq zmm17{k3}{z}, zmm18, zmmword ptr [r13+8192]
evex_30193:
  {evex} vpmullq zmm17{k3}{z}, zmm18, zmmword ptr [r13+65]
evex_30194:
  {evex} vpmullq zmm17{k3}{z}, zmm18, zmmword ptr [r13-65]
evex_30195:
  {evex} vpmullq zmm17{k3}{z}, zmm18, zmmword ptr [r13+0]
evex_30196:
  {evex} vpmullq zmm17{k3}{z}, zmm18, qword ptr [r13-1024]{1to8}
evex_30197:
  {evex} vpmullq zmm17{k3}{z}, zmm18, qword ptr [r13+1016]{1to8}
evex_30198:
  {evex} vpmullq zmm17{k3}{z}, zmm18, qword ptr [r13-1032]{1to8}
evex_30199:
  {evex} vpmullq zmm17{k3}{z}, zmm18, qword ptr [r13+1024]{1to8}
evex_30200:
  {evex} vpmullq zmm17{k3}{z}, zmm18, qword ptr [r13+9]{1to8}
evex_30201:
  {evex} vpmullq zmm17{k3}{z}, zmm18, qword ptr [r13-9]{1to8}
evex_30202:
  {evex} vpmullq zmm17{k3}{z}, zmm18, qword ptr [r13+0]{1to8}
evex_30203:
  {evex} vandps zmm17{k7}, zmm18, zmmword ptr [rip+64]
evex_30204:
  {evex} vandps zmm17{k7}, zmm18, zmmword ptr [rip-128]
evex_30205:
  {evex} vandps zmm17{k7}, zmm18, zmmword ptr [r12*4+64]
evex_30206:
  {evex} vandps zmm17{k7}, zmm18, zmmword ptr [64]
evex_30207:
  {evex} vandps zmm17{k7}, zmm18, zmmword ptr [2147483647]
evex_30208:
  {evex} vandps zmm17{k7}, zmm18, zmmword ptr [-2147483648]
evex_30209:
  addr32 {evex} vandps zmm17{k7}, zmm18, zmmword ptr [4294967295]
evex_30210:
  {evex} vandps zmm17{k7}, zmm18, zmmword ptr [r13d+r12d*8+508]
evex_30211:
  {evex} vandps zmm17{k7}, zmm18, zmmword ptr [r12d*4+64]
evex_30212:
  {evex} vandps zmm17{k7}, zmm18, zmmword ptr [rsp]
evex_30213:
  {evex} vandps zmm17{k7}, zmm18, zmmword ptr [rbp]
evex_30214:
  {evex} vandps zmm17{k7}, zmm18, zmmword ptr [r8+r9*2-123]
evex_30215:
  {evex} vandpd zmm17{k7}, zmm18, zmmword ptr [rip+64]
evex_30216:
  {evex} vandpd zmm17{k7}, zmm18, zmmword ptr [rip-128]
evex_30217:
  {evex} vandpd zmm17{k7}, zmm18, zmmword ptr [r12*4+64]
evex_30218:
  {evex} vandpd zmm17{k7}, zmm18, zmmword ptr [64]
evex_30219:
  {evex} vandpd zmm17{k7}, zmm18, zmmword ptr [2147483647]
evex_30220:
  {evex} vandpd zmm17{k7}, zmm18, zmmword ptr [-2147483648]
evex_30221:
  addr32 {evex} vandpd zmm17{k7}, zmm18, zmmword ptr [4294967295]
evex_30222:
  {evex} vandpd zmm17{k7}, zmm18, zmmword ptr [r13d+r12d*8+508]
evex_30223:
  {evex} vandpd zmm17{k7}, zmm18, zmmword ptr [r12d*4+64]
evex_30224:
  {evex} vandpd zmm17{k7}, zmm18, zmmword ptr [rsp]
evex_30225:
  {evex} vandpd zmm17{k7}, zmm18, zmmword ptr [rbp]
evex_30226:
  {evex} vandpd zmm17{k7}, zmm18, zmmword ptr [r8+r9*2-123]
evex_30227:
  {evex} vandnps zmm17{k7}, zmm18, zmmword ptr [rip+64]
evex_30228:
  {evex} vandnps zmm17{k7}, zmm18, zmmword ptr [rip-128]
evex_30229:
  {evex} vandnps zmm17{k7}, zmm18, zmmword ptr [r12*4+64]
evex_30230:
  {evex} vandnps zmm17{k7}, zmm18, zmmword ptr [64]
evex_30231:
  {evex} vandnps zmm17{k7}, zmm18, zmmword ptr [2147483647]
evex_30232:
  {evex} vandnps zmm17{k7}, zmm18, zmmword ptr [-2147483648]
evex_30233:
  addr32 {evex} vandnps zmm17{k7}, zmm18, zmmword ptr [4294967295]
evex_30234:
  {evex} vandnps zmm17{k7}, zmm18, zmmword ptr [r13d+r12d*8+508]
evex_30235:
  {evex} vandnps zmm17{k7}, zmm18, zmmword ptr [r12d*4+64]
evex_30236:
  {evex} vandnps zmm17{k7}, zmm18, zmmword ptr [rsp]
evex_30237:
  {evex} vandnps zmm17{k7}, zmm18, zmmword ptr [rbp]
evex_30238:
  {evex} vandnps zmm17{k7}, zmm18, zmmword ptr [r8+r9*2-123]
evex_30239:
  {evex} vandnpd zmm17{k7}, zmm18, zmmword ptr [rip+64]
evex_30240:
  {evex} vandnpd zmm17{k7}, zmm18, zmmword ptr [rip-128]
evex_30241:
  {evex} vandnpd zmm17{k7}, zmm18, zmmword ptr [r12*4+64]
evex_30242:
  {evex} vandnpd zmm17{k7}, zmm18, zmmword ptr [64]
evex_30243:
  {evex} vandnpd zmm17{k7}, zmm18, zmmword ptr [2147483647]
evex_30244:
  {evex} vandnpd zmm17{k7}, zmm18, zmmword ptr [-2147483648]
evex_30245:
  addr32 {evex} vandnpd zmm17{k7}, zmm18, zmmword ptr [4294967295]
evex_30246:
  {evex} vandnpd zmm17{k7}, zmm18, zmmword ptr [r13d+r12d*8+508]
evex_30247:
  {evex} vandnpd zmm17{k7}, zmm18, zmmword ptr [r12d*4+64]
evex_30248:
  {evex} vandnpd zmm17{k7}, zmm18, zmmword ptr [rsp]
evex_30249:
  {evex} vandnpd zmm17{k7}, zmm18, zmmword ptr [rbp]
evex_30250:
  {evex} vandnpd zmm17{k7}, zmm18, zmmword ptr [r8+r9*2-123]
evex_30251:
  {evex} vorps zmm17{k7}, zmm18, zmmword ptr [rip+64]
evex_30252:
  {evex} vorps zmm17{k7}, zmm18, zmmword ptr [rip-128]
evex_30253:
  {evex} vorps zmm17{k7}, zmm18, zmmword ptr [r12*4+64]
evex_30254:
  {evex} vorps zmm17{k7}, zmm18, zmmword ptr [64]
evex_30255:
  {evex} vorps zmm17{k7}, zmm18, zmmword ptr [2147483647]
evex_30256:
  {evex} vorps zmm17{k7}, zmm18, zmmword ptr [-2147483648]
evex_30257:
  addr32 {evex} vorps zmm17{k7}, zmm18, zmmword ptr [4294967295]
evex_30258:
  {evex} vorps zmm17{k7}, zmm18, zmmword ptr [r13d+r12d*8+508]
evex_30259:
  {evex} vorps zmm17{k7}, zmm18, zmmword ptr [r12d*4+64]
evex_30260:
  {evex} vorps zmm17{k7}, zmm18, zmmword ptr [rsp]
evex_30261:
  {evex} vorps zmm17{k7}, zmm18, zmmword ptr [rbp]
evex_30262:
  {evex} vorps zmm17{k7}, zmm18, zmmword ptr [r8+r9*2-123]
evex_30263:
  {evex} vorpd zmm17{k7}, zmm18, zmmword ptr [rip+64]
evex_30264:
  {evex} vorpd zmm17{k7}, zmm18, zmmword ptr [rip-128]
evex_30265:
  {evex} vorpd zmm17{k7}, zmm18, zmmword ptr [r12*4+64]
evex_30266:
  {evex} vorpd zmm17{k7}, zmm18, zmmword ptr [64]
evex_30267:
  {evex} vorpd zmm17{k7}, zmm18, zmmword ptr [2147483647]
evex_30268:
  {evex} vorpd zmm17{k7}, zmm18, zmmword ptr [-2147483648]
evex_30269:
  addr32 {evex} vorpd zmm17{k7}, zmm18, zmmword ptr [4294967295]
evex_30270:
  {evex} vorpd zmm17{k7}, zmm18, zmmword ptr [r13d+r12d*8+508]
evex_30271:
  {evex} vorpd zmm17{k7}, zmm18, zmmword ptr [r12d*4+64]
evex_30272:
  {evex} vorpd zmm17{k7}, zmm18, zmmword ptr [rsp]
evex_30273:
  {evex} vorpd zmm17{k7}, zmm18, zmmword ptr [rbp]
evex_30274:
  {evex} vorpd zmm17{k7}, zmm18, zmmword ptr [r8+r9*2-123]
evex_30275:
  {evex} vxorps zmm17{k7}, zmm18, zmmword ptr [rip+64]
evex_30276:
  {evex} vxorps zmm17{k7}, zmm18, zmmword ptr [rip-128]
evex_30277:
  {evex} vxorps zmm17{k7}, zmm18, zmmword ptr [r12*4+64]
evex_30278:
  {evex} vxorps zmm17{k7}, zmm18, zmmword ptr [64]
evex_30279:
  {evex} vxorps zmm17{k7}, zmm18, zmmword ptr [2147483647]
evex_30280:
  {evex} vxorps zmm17{k7}, zmm18, zmmword ptr [-2147483648]
evex_30281:
  addr32 {evex} vxorps zmm17{k7}, zmm18, zmmword ptr [4294967295]
evex_30282:
  {evex} vxorps zmm17{k7}, zmm18, zmmword ptr [r13d+r12d*8+508]
evex_30283:
  {evex} vxorps zmm17{k7}, zmm18, zmmword ptr [r12d*4+64]
evex_30284:
  {evex} vxorps zmm17{k7}, zmm18, zmmword ptr [rsp]
evex_30285:
  {evex} vxorps zmm17{k7}, zmm18, zmmword ptr [rbp]
evex_30286:
  {evex} vxorps zmm17{k7}, zmm18, zmmword ptr [r8+r9*2-123]
evex_30287:
  {evex} vxorpd zmm17{k7}, zmm18, zmmword ptr [rip+64]
evex_30288:
  {evex} vxorpd zmm17{k7}, zmm18, zmmword ptr [rip-128]
evex_30289:
  {evex} vxorpd zmm17{k7}, zmm18, zmmword ptr [r12*4+64]
evex_30290:
  {evex} vxorpd zmm17{k7}, zmm18, zmmword ptr [64]
evex_30291:
  {evex} vxorpd zmm17{k7}, zmm18, zmmword ptr [2147483647]
evex_30292:
  {evex} vxorpd zmm17{k7}, zmm18, zmmword ptr [-2147483648]
evex_30293:
  addr32 {evex} vxorpd zmm17{k7}, zmm18, zmmword ptr [4294967295]
evex_30294:
  {evex} vxorpd zmm17{k7}, zmm18, zmmword ptr [r13d+r12d*8+508]
evex_30295:
  {evex} vxorpd zmm17{k7}, zmm18, zmmword ptr [r12d*4+64]
evex_30296:
  {evex} vxorpd zmm17{k7}, zmm18, zmmword ptr [rsp]
evex_30297:
  {evex} vxorpd zmm17{k7}, zmm18, zmmword ptr [rbp]
evex_30298:
  {evex} vxorpd zmm17{k7}, zmm18, zmmword ptr [r8+r9*2-123]
evex_30299:
  {evex} vpmullq zmm17{k7}, zmm18, zmmword ptr [rip+64]
evex_30300:
  {evex} vpmullq zmm17{k7}, zmm18, zmmword ptr [rip-128]
evex_30301:
  {evex} vpmullq zmm17{k7}, zmm18, zmmword ptr [r12*4+64]
evex_30302:
  {evex} vpmullq zmm17{k7}, zmm18, zmmword ptr [64]
evex_30303:
  {evex} vpmullq zmm17{k7}, zmm18, zmmword ptr [2147483647]
evex_30304:
  {evex} vpmullq zmm17{k7}, zmm18, zmmword ptr [-2147483648]
evex_30305:
  addr32 {evex} vpmullq zmm17{k7}, zmm18, zmmword ptr [4294967295]
evex_30306:
  {evex} vpmullq zmm17{k7}, zmm18, zmmword ptr [r13d+r12d*8+508]
evex_30307:
  {evex} vpmullq zmm17{k7}, zmm18, zmmword ptr [r12d*4+64]
evex_30308:
  {evex} vpmullq zmm17{k7}, zmm18, zmmword ptr [rsp]
evex_30309:
  {evex} vpmullq zmm17{k7}, zmm18, zmmword ptr [rbp]
evex_30310:
  {evex} vpmullq zmm17{k7}, zmm18, zmmword ptr [r8+r9*2-123]
evex_30311:
  {evex} vandps xmm0{k1}, xmm0, xmm0
evex_30312:
  {evex} vandps xmm31{k1}, xmm31, xmm31
evex_30313:
  {evex} vandps xmm17{k1}, xmm17, xmm2
evex_30314:
  {evex} vandps xmm17{k1}, xmm2, xmm17
evex_30315:
  {evex} vandps xmm2{k1}, xmm17, xmm17
evex_30316:
  {evex} vandps ymm0{k1}, ymm0, ymm0
evex_30317:
  {evex} vandps ymm31{k1}, ymm31, ymm31
evex_30318:
  {evex} vandps ymm17{k1}, ymm17, ymm2
evex_30319:
  {evex} vandps ymm17{k1}, ymm2, ymm17
evex_30320:
  {evex} vandps ymm2{k1}, ymm17, ymm17
evex_30321:
  {evex} vandps zmm0{k1}, zmm0, zmm0
evex_30322:
  {evex} vandps zmm31{k1}, zmm31, zmm31
evex_30323:
  {evex} vandps zmm17{k1}, zmm17, zmm2
evex_30324:
  {evex} vandps zmm17{k1}, zmm2, zmm17
evex_30325:
  {evex} vandps zmm2{k1}, zmm17, zmm17
evex_30326:
  {evex} vandpd xmm0{k1}, xmm0, xmm0
evex_30327:
  {evex} vandpd xmm31{k1}, xmm31, xmm31
evex_30328:
  {evex} vandpd xmm17{k1}, xmm17, xmm2
evex_30329:
  {evex} vandpd xmm17{k1}, xmm2, xmm17
evex_30330:
  {evex} vandpd xmm2{k1}, xmm17, xmm17
evex_30331:
  {evex} vandpd ymm0{k1}, ymm0, ymm0
evex_30332:
  {evex} vandpd ymm31{k1}, ymm31, ymm31
evex_30333:
  {evex} vandpd ymm17{k1}, ymm17, ymm2
evex_30334:
  {evex} vandpd ymm17{k1}, ymm2, ymm17
evex_30335:
  {evex} vandpd ymm2{k1}, ymm17, ymm17
evex_30336:
  {evex} vandpd zmm0{k1}, zmm0, zmm0
evex_30337:
  {evex} vandpd zmm31{k1}, zmm31, zmm31
evex_30338:
  {evex} vandpd zmm17{k1}, zmm17, zmm2
evex_30339:
  {evex} vandpd zmm17{k1}, zmm2, zmm17
evex_30340:
  {evex} vandpd zmm2{k1}, zmm17, zmm17
evex_30341:
  {evex} vandnps xmm0{k1}, xmm0, xmm0
evex_30342:
  {evex} vandnps xmm31{k1}, xmm31, xmm31
evex_30343:
  {evex} vandnps xmm17{k1}, xmm17, xmm2
evex_30344:
  {evex} vandnps xmm17{k1}, xmm2, xmm17
evex_30345:
  {evex} vandnps xmm2{k1}, xmm17, xmm17
evex_30346:
  {evex} vandnps ymm0{k1}, ymm0, ymm0
evex_30347:
  {evex} vandnps ymm31{k1}, ymm31, ymm31
evex_30348:
  {evex} vandnps ymm17{k1}, ymm17, ymm2
evex_30349:
  {evex} vandnps ymm17{k1}, ymm2, ymm17
evex_30350:
  {evex} vandnps ymm2{k1}, ymm17, ymm17
evex_30351:
  {evex} vandnps zmm0{k1}, zmm0, zmm0
evex_30352:
  {evex} vandnps zmm31{k1}, zmm31, zmm31
evex_30353:
  {evex} vandnps zmm17{k1}, zmm17, zmm2
evex_30354:
  {evex} vandnps zmm17{k1}, zmm2, zmm17
evex_30355:
  {evex} vandnps zmm2{k1}, zmm17, zmm17
evex_30356:
  {evex} vandnpd xmm0{k1}, xmm0, xmm0
evex_30357:
  {evex} vandnpd xmm31{k1}, xmm31, xmm31
evex_30358:
  {evex} vandnpd xmm17{k1}, xmm17, xmm2
evex_30359:
  {evex} vandnpd xmm17{k1}, xmm2, xmm17
evex_30360:
  {evex} vandnpd xmm2{k1}, xmm17, xmm17
evex_30361:
  {evex} vandnpd ymm0{k1}, ymm0, ymm0
evex_30362:
  {evex} vandnpd ymm31{k1}, ymm31, ymm31
evex_30363:
  {evex} vandnpd ymm17{k1}, ymm17, ymm2
evex_30364:
  {evex} vandnpd ymm17{k1}, ymm2, ymm17
evex_30365:
  {evex} vandnpd ymm2{k1}, ymm17, ymm17
evex_30366:
  {evex} vandnpd zmm0{k1}, zmm0, zmm0
evex_30367:
  {evex} vandnpd zmm31{k1}, zmm31, zmm31
evex_30368:
  {evex} vandnpd zmm17{k1}, zmm17, zmm2
evex_30369:
  {evex} vandnpd zmm17{k1}, zmm2, zmm17
evex_30370:
  {evex} vandnpd zmm2{k1}, zmm17, zmm17
evex_30371:
  {evex} vorps xmm0{k1}, xmm0, xmm0
evex_30372:
  {evex} vorps xmm31{k1}, xmm31, xmm31
evex_30373:
  {evex} vorps xmm17{k1}, xmm17, xmm2
evex_30374:
  {evex} vorps xmm17{k1}, xmm2, xmm17
evex_30375:
  {evex} vorps xmm2{k1}, xmm17, xmm17
evex_30376:
  {evex} vorps ymm0{k1}, ymm0, ymm0
evex_30377:
  {evex} vorps ymm31{k1}, ymm31, ymm31
evex_30378:
  {evex} vorps ymm17{k1}, ymm17, ymm2
evex_30379:
  {evex} vorps ymm17{k1}, ymm2, ymm17
evex_30380:
  {evex} vorps ymm2{k1}, ymm17, ymm17
evex_30381:
  {evex} vorps zmm0{k1}, zmm0, zmm0
evex_30382:
  {evex} vorps zmm31{k1}, zmm31, zmm31
evex_30383:
  {evex} vorps zmm17{k1}, zmm17, zmm2
evex_30384:
  {evex} vorps zmm17{k1}, zmm2, zmm17
evex_30385:
  {evex} vorps zmm2{k1}, zmm17, zmm17
evex_30386:
  {evex} vorpd xmm0{k1}, xmm0, xmm0
evex_30387:
  {evex} vorpd xmm31{k1}, xmm31, xmm31
evex_30388:
  {evex} vorpd xmm17{k1}, xmm17, xmm2
evex_30389:
  {evex} vorpd xmm17{k1}, xmm2, xmm17
evex_30390:
  {evex} vorpd xmm2{k1}, xmm17, xmm17
evex_30391:
  {evex} vorpd ymm0{k1}, ymm0, ymm0
evex_30392:
  {evex} vorpd ymm31{k1}, ymm31, ymm31
evex_30393:
  {evex} vorpd ymm17{k1}, ymm17, ymm2
evex_30394:
  {evex} vorpd ymm17{k1}, ymm2, ymm17
evex_30395:
  {evex} vorpd ymm2{k1}, ymm17, ymm17
evex_30396:
  {evex} vorpd zmm0{k1}, zmm0, zmm0
evex_30397:
  {evex} vorpd zmm31{k1}, zmm31, zmm31
evex_30398:
  {evex} vorpd zmm17{k1}, zmm17, zmm2
evex_30399:
  {evex} vorpd zmm17{k1}, zmm2, zmm17
evex_30400:
  {evex} vorpd zmm2{k1}, zmm17, zmm17
evex_30401:
  {evex} vxorps xmm0{k1}, xmm0, xmm0
evex_30402:
  {evex} vxorps xmm31{k1}, xmm31, xmm31
evex_30403:
  {evex} vxorps xmm17{k1}, xmm17, xmm2
evex_30404:
  {evex} vxorps xmm17{k1}, xmm2, xmm17
evex_30405:
  {evex} vxorps xmm2{k1}, xmm17, xmm17
evex_30406:
  {evex} vxorps ymm0{k1}, ymm0, ymm0
evex_30407:
  {evex} vxorps ymm31{k1}, ymm31, ymm31
evex_30408:
  {evex} vxorps ymm17{k1}, ymm17, ymm2
evex_30409:
  {evex} vxorps ymm17{k1}, ymm2, ymm17
evex_30410:
  {evex} vxorps ymm2{k1}, ymm17, ymm17
evex_30411:
  {evex} vxorps zmm0{k1}, zmm0, zmm0
evex_30412:
  {evex} vxorps zmm31{k1}, zmm31, zmm31
evex_30413:
  {evex} vxorps zmm17{k1}, zmm17, zmm2
evex_30414:
  {evex} vxorps zmm17{k1}, zmm2, zmm17
evex_30415:
  {evex} vxorps zmm2{k1}, zmm17, zmm17
evex_30416:
  {evex} vxorpd xmm0{k1}, xmm0, xmm0
evex_30417:
  {evex} vxorpd xmm31{k1}, xmm31, xmm31
evex_30418:
  {evex} vxorpd xmm17{k1}, xmm17, xmm2
evex_30419:
  {evex} vxorpd xmm17{k1}, xmm2, xmm17
evex_30420:
  {evex} vxorpd xmm2{k1}, xmm17, xmm17
evex_30421:
  {evex} vxorpd ymm0{k1}, ymm0, ymm0
evex_30422:
  {evex} vxorpd ymm31{k1}, ymm31, ymm31
evex_30423:
  {evex} vxorpd ymm17{k1}, ymm17, ymm2
evex_30424:
  {evex} vxorpd ymm17{k1}, ymm2, ymm17
evex_30425:
  {evex} vxorpd ymm2{k1}, ymm17, ymm17
evex_30426:
  {evex} vxorpd zmm0{k1}, zmm0, zmm0
evex_30427:
  {evex} vxorpd zmm31{k1}, zmm31, zmm31
evex_30428:
  {evex} vxorpd zmm17{k1}, zmm17, zmm2
evex_30429:
  {evex} vxorpd zmm17{k1}, zmm2, zmm17
evex_30430:
  {evex} vxorpd zmm2{k1}, zmm17, zmm17
evex_30431:
  {evex} vpmullq xmm0{k1}, xmm0, xmm0
evex_30432:
  {evex} vpmullq xmm31{k1}, xmm31, xmm31
evex_30433:
  {evex} vpmullq xmm17{k1}, xmm17, xmm2
evex_30434:
  {evex} vpmullq xmm17{k1}, xmm2, xmm17
evex_30435:
  {evex} vpmullq xmm2{k1}, xmm17, xmm17
evex_30436:
  {evex} vpmullq ymm0{k1}, ymm0, ymm0
evex_30437:
  {evex} vpmullq ymm31{k1}, ymm31, ymm31
evex_30438:
  {evex} vpmullq ymm17{k1}, ymm17, ymm2
evex_30439:
  {evex} vpmullq ymm17{k1}, ymm2, ymm17
evex_30440:
  {evex} vpmullq ymm2{k1}, ymm17, ymm17
evex_30441:
  {evex} vpmullq zmm0{k1}, zmm0, zmm0
evex_30442:
  {evex} vpmullq zmm31{k1}, zmm31, zmm31
evex_30443:
  {evex} vpmullq zmm17{k1}, zmm17, zmm2
evex_30444:
  {evex} vpmullq zmm17{k1}, zmm2, zmm17
evex_30445:
  {evex} vpmullq zmm2{k1}, zmm17, zmm17
evex_30446:
  {evex} vinsertf64x2 ymm5{k1}, ymm17, xmm31, 1
evex_30447:
  {evex} vinsertf64x2 ymm5{k1}, ymm17, xmmword ptr [r13+r12*4+64], 1
evex_30448:
  {evex} vinsertf64x2 zmm5{k1}, zmm17, xmm31, 1
evex_30449:
  {evex} vinsertf64x2 zmm5{k1}, zmm17, xmmword ptr [r13+r12*4+64], 1
evex_30450:
  {evex} vinsertf32x8 zmm5{k1}, zmm17, ymm31, 1
evex_30451:
  {evex} vinsertf32x8 zmm5{k1}, zmm17, ymmword ptr [r13+r12*4+64], 1
evex_30452:
  {evex} vinserti64x2 ymm5{k1}, ymm17, xmm31, 1
evex_30453:
  {evex} vinserti64x2 ymm5{k1}, ymm17, xmmword ptr [r13+r12*4+64], 1
evex_30454:
  {evex} vinserti64x2 zmm5{k1}, zmm17, xmm31, 1
evex_30455:
  {evex} vinserti64x2 zmm5{k1}, zmm17, xmmword ptr [r13+r12*4+64], 1
evex_30456:
  {evex} vinserti32x8 zmm5{k1}, zmm17, ymm31, 1
evex_30457:
  {evex} vinserti32x8 zmm5{k1}, zmm17, ymmword ptr [r13+r12*4+64], 1
evex_30458:
  {evex} vextractf64x2 xmm5{k1}, ymm17, 1
evex_30459:
  {evex} vextractf64x2 xmmword ptr [r13+r12*4+64]{k1}, ymm17, 1
evex_30460:
  {evex} vextractf64x2 xmm5{k1}, zmm17, 1
evex_30461:
  {evex} vextractf64x2 xmmword ptr [r13+r12*4+64]{k1}, zmm17, 1
evex_30462:
  {evex} vextractf32x8 ymm5{k1}, zmm17, 1
evex_30463:
  {evex} vextractf32x8 ymmword ptr [r13+r12*4+64]{k1}, zmm17, 1
evex_30464:
  {evex} vextracti64x2 xmm5{k1}, ymm17, 1
evex_30465:
  {evex} vextracti64x2 xmmword ptr [r13+r12*4+64]{k1}, ymm17, 1
evex_30466:
  {evex} vextracti64x2 xmm5{k1}, zmm17, 1
evex_30467:
  {evex} vextracti64x2 xmmword ptr [r13+r12*4+64]{k1}, zmm17, 1
evex_30468:
  {evex} vextracti32x8 ymm5{k1}, zmm17, 1
evex_30469:
  {evex} vextracti32x8 ymmword ptr [r13+r12*4+64]{k1}, zmm17, 1
evex_30470:
  {evex} vinsertf64x2 ymm0{k1}, ymm1, xmm2, 1
evex_30471:
  {evex} vinsertf64x2 ymm7{k1}, ymm15, xmm14, 1
evex_30472:
  {evex} vinsertf64x2 ymm16{k1}, ymm31, xmm30, 1
evex_30473:
  {evex} vinsertf64x2 ymm31{k1}, ymm16, xmm17, 1
evex_30474:
  {evex} vinsertf64x2 zmm0{k1}, zmm1, xmm2, 1
evex_30475:
  {evex} vinsertf64x2 zmm7{k1}, zmm15, xmm14, 1
evex_30476:
  {evex} vinsertf64x2 zmm16{k1}, zmm31, xmm30, 1
evex_30477:
  {evex} vinsertf64x2 zmm31{k1}, zmm16, xmm17, 1
evex_30478:
  {evex} vinsertf32x8 zmm0{k1}, zmm1, ymm2, 1
evex_30479:
  {evex} vinsertf32x8 zmm7{k1}, zmm15, ymm14, 1
evex_30480:
  {evex} vinsertf32x8 zmm16{k1}, zmm31, ymm30, 1
evex_30481:
  {evex} vinsertf32x8 zmm31{k1}, zmm16, ymm17, 1
evex_30482:
  {evex} vinserti64x2 ymm0{k1}, ymm1, xmm2, 1
evex_30483:
  {evex} vinserti64x2 ymm7{k1}, ymm15, xmm14, 1
evex_30484:
  {evex} vinserti64x2 ymm16{k1}, ymm31, xmm30, 1
evex_30485:
  {evex} vinserti64x2 ymm31{k1}, ymm16, xmm17, 1
evex_30486:
  {evex} vinserti64x2 zmm0{k1}, zmm1, xmm2, 1
evex_30487:
  {evex} vinserti64x2 zmm7{k1}, zmm15, xmm14, 1
evex_30488:
  {evex} vinserti64x2 zmm16{k1}, zmm31, xmm30, 1
evex_30489:
  {evex} vinserti64x2 zmm31{k1}, zmm16, xmm17, 1
evex_30490:
  {evex} vinserti32x8 zmm0{k1}, zmm1, ymm2, 1
evex_30491:
  {evex} vinserti32x8 zmm7{k1}, zmm15, ymm14, 1
evex_30492:
  {evex} vinserti32x8 zmm16{k1}, zmm31, ymm30, 1
evex_30493:
  {evex} vinserti32x8 zmm31{k1}, zmm16, ymm17, 1
evex_30494:
  {evex} vextractf64x2 xmm0{k1}, ymm1, 1
evex_30495:
  {evex} vextractf64x2 xmm7{k1}, ymm15, 1
evex_30496:
  {evex} vextractf64x2 xmm16{k1}, ymm31, 1
evex_30497:
  {evex} vextractf64x2 xmm31{k1}, ymm16, 1
evex_30498:
  {evex} vextractf64x2 xmm0{k1}, zmm1, 1
evex_30499:
  {evex} vextractf64x2 xmm7{k1}, zmm15, 1
evex_30500:
  {evex} vextractf64x2 xmm16{k1}, zmm31, 1
evex_30501:
  {evex} vextractf64x2 xmm31{k1}, zmm16, 1
evex_30502:
  {evex} vextractf32x8 ymm0{k1}, zmm1, 1
evex_30503:
  {evex} vextractf32x8 ymm7{k1}, zmm15, 1
evex_30504:
  {evex} vextractf32x8 ymm16{k1}, zmm31, 1
evex_30505:
  {evex} vextractf32x8 ymm31{k1}, zmm16, 1
evex_30506:
  {evex} vextracti64x2 xmm0{k1}, ymm1, 1
evex_30507:
  {evex} vextracti64x2 xmm7{k1}, ymm15, 1
evex_30508:
  {evex} vextracti64x2 xmm16{k1}, ymm31, 1
evex_30509:
  {evex} vextracti64x2 xmm31{k1}, ymm16, 1
evex_30510:
  {evex} vextracti64x2 xmm0{k1}, zmm1, 1
evex_30511:
  {evex} vextracti64x2 xmm7{k1}, zmm15, 1
evex_30512:
  {evex} vextracti64x2 xmm16{k1}, zmm31, 1
evex_30513:
  {evex} vextracti64x2 xmm31{k1}, zmm16, 1
evex_30514:
  {evex} vextracti32x8 ymm0{k1}, zmm1, 1
evex_30515:
  {evex} vextracti32x8 ymm7{k1}, zmm15, 1
evex_30516:
  {evex} vextracti32x8 ymm16{k1}, zmm31, 1
evex_30517:
  {evex} vextracti32x8 ymm31{k1}, zmm16, 1
evex_30518:
  {evex} vinsertf64x2 ymm5, ymm17, xmm31, 2
evex_30519:
  {evex} vinsertf64x2 ymm5, ymm17, xmmword ptr [r13+r12*4+64], 2
evex_30520:
  {evex} vinsertf64x2 ymm5{k1}, ymm17, xmm31, 2
evex_30521:
  {evex} vinsertf64x2 ymm5{k1}, ymm17, xmmword ptr [r13+r12*4+64], 2
evex_30522:
  {evex} vinsertf64x2 ymm5{k7}, ymm17, xmm31, 2
evex_30523:
  {evex} vinsertf64x2 ymm5{k7}, ymm17, xmmword ptr [r13+r12*4+64], 2
evex_30524:
  {evex} vinsertf64x2 ymm5{k1}{z}, ymm17, xmm31, 2
evex_30525:
  {evex} vinsertf64x2 ymm5{k1}{z}, ymm17, xmmword ptr [r13+r12*4+64], 2
evex_30526:
  {evex} vinsertf64x2 ymm5{k7}{z}, ymm17, xmm31, 2
evex_30527:
  {evex} vinsertf64x2 ymm5{k7}{z}, ymm17, xmmword ptr [r13+r12*4+64], 2
evex_30528:
  {evex} vinsertf64x2 zmm5, zmm17, xmm31, 2
evex_30529:
  {evex} vinsertf64x2 zmm5, zmm17, xmmword ptr [r13+r12*4+64], 2
evex_30530:
  {evex} vinsertf64x2 zmm5{k1}, zmm17, xmm31, 2
evex_30531:
  {evex} vinsertf64x2 zmm5{k1}, zmm17, xmmword ptr [r13+r12*4+64], 2
evex_30532:
  {evex} vinsertf64x2 zmm5{k7}, zmm17, xmm31, 2
evex_30533:
  {evex} vinsertf64x2 zmm5{k7}, zmm17, xmmword ptr [r13+r12*4+64], 2
evex_30534:
  {evex} vinsertf64x2 zmm5{k1}{z}, zmm17, xmm31, 2
evex_30535:
  {evex} vinsertf64x2 zmm5{k1}{z}, zmm17, xmmword ptr [r13+r12*4+64], 2
evex_30536:
  {evex} vinsertf64x2 zmm5{k7}{z}, zmm17, xmm31, 2
evex_30537:
  {evex} vinsertf64x2 zmm5{k7}{z}, zmm17, xmmword ptr [r13+r12*4+64], 2
evex_30538:
  {evex} vinsertf32x8 zmm5, zmm17, ymm31, 2
evex_30539:
  {evex} vinsertf32x8 zmm5, zmm17, ymmword ptr [r13+r12*4+64], 2
evex_30540:
  {evex} vinsertf32x8 zmm5{k1}, zmm17, ymm31, 2
evex_30541:
  {evex} vinsertf32x8 zmm5{k1}, zmm17, ymmword ptr [r13+r12*4+64], 2
evex_30542:
  {evex} vinsertf32x8 zmm5{k7}, zmm17, ymm31, 2
evex_30543:
  {evex} vinsertf32x8 zmm5{k7}, zmm17, ymmword ptr [r13+r12*4+64], 2
evex_30544:
  {evex} vinsertf32x8 zmm5{k1}{z}, zmm17, ymm31, 2
evex_30545:
  {evex} vinsertf32x8 zmm5{k1}{z}, zmm17, ymmword ptr [r13+r12*4+64], 2
evex_30546:
  {evex} vinsertf32x8 zmm5{k7}{z}, zmm17, ymm31, 2
evex_30547:
  {evex} vinsertf32x8 zmm5{k7}{z}, zmm17, ymmword ptr [r13+r12*4+64], 2
evex_30548:
  {evex} vinserti64x2 ymm5, ymm17, xmm31, 2
evex_30549:
  {evex} vinserti64x2 ymm5, ymm17, xmmword ptr [r13+r12*4+64], 2
evex_30550:
  {evex} vinserti64x2 ymm5{k1}, ymm17, xmm31, 2
evex_30551:
  {evex} vinserti64x2 ymm5{k1}, ymm17, xmmword ptr [r13+r12*4+64], 2
evex_30552:
  {evex} vinserti64x2 ymm5{k7}, ymm17, xmm31, 2
evex_30553:
  {evex} vinserti64x2 ymm5{k7}, ymm17, xmmword ptr [r13+r12*4+64], 2
evex_30554:
  {evex} vinserti64x2 ymm5{k1}{z}, ymm17, xmm31, 2
evex_30555:
  {evex} vinserti64x2 ymm5{k1}{z}, ymm17, xmmword ptr [r13+r12*4+64], 2
evex_30556:
  {evex} vinserti64x2 ymm5{k7}{z}, ymm17, xmm31, 2
evex_30557:
  {evex} vinserti64x2 ymm5{k7}{z}, ymm17, xmmword ptr [r13+r12*4+64], 2
evex_30558:
  {evex} vinserti64x2 zmm5, zmm17, xmm31, 2
evex_30559:
  {evex} vinserti64x2 zmm5, zmm17, xmmword ptr [r13+r12*4+64], 2
evex_30560:
  {evex} vinserti64x2 zmm5{k1}, zmm17, xmm31, 2
evex_30561:
  {evex} vinserti64x2 zmm5{k1}, zmm17, xmmword ptr [r13+r12*4+64], 2
evex_30562:
  {evex} vinserti64x2 zmm5{k7}, zmm17, xmm31, 2
evex_30563:
  {evex} vinserti64x2 zmm5{k7}, zmm17, xmmword ptr [r13+r12*4+64], 2
evex_30564:
  {evex} vinserti64x2 zmm5{k1}{z}, zmm17, xmm31, 2
evex_30565:
  {evex} vinserti64x2 zmm5{k1}{z}, zmm17, xmmword ptr [r13+r12*4+64], 2
evex_30566:
  {evex} vinserti64x2 zmm5{k7}{z}, zmm17, xmm31, 2
evex_30567:
  {evex} vinserti64x2 zmm5{k7}{z}, zmm17, xmmword ptr [r13+r12*4+64], 2
evex_30568:
  {evex} vinserti32x8 zmm5, zmm17, ymm31, 2
evex_30569:
  {evex} vinserti32x8 zmm5, zmm17, ymmword ptr [r13+r12*4+64], 2
evex_30570:
  {evex} vinserti32x8 zmm5{k1}, zmm17, ymm31, 2
evex_30571:
  {evex} vinserti32x8 zmm5{k1}, zmm17, ymmword ptr [r13+r12*4+64], 2
evex_30572:
  {evex} vinserti32x8 zmm5{k7}, zmm17, ymm31, 2
evex_30573:
  {evex} vinserti32x8 zmm5{k7}, zmm17, ymmword ptr [r13+r12*4+64], 2
evex_30574:
  {evex} vinserti32x8 zmm5{k1}{z}, zmm17, ymm31, 2
evex_30575:
  {evex} vinserti32x8 zmm5{k1}{z}, zmm17, ymmword ptr [r13+r12*4+64], 2
evex_30576:
  {evex} vinserti32x8 zmm5{k7}{z}, zmm17, ymm31, 2
evex_30577:
  {evex} vinserti32x8 zmm5{k7}{z}, zmm17, ymmword ptr [r13+r12*4+64], 2
evex_30578:
  {evex} vextractf64x2 xmm5, ymm17, 2
evex_30579:
  {evex} vextractf64x2 xmm5{k1}, ymm17, 2
evex_30580:
  {evex} vextractf64x2 xmm5{k7}, ymm17, 2
evex_30581:
  {evex} vextractf64x2 xmm5{k1}{z}, ymm17, 2
evex_30582:
  {evex} vextractf64x2 xmm5{k7}{z}, ymm17, 2
evex_30583:
  {evex} vextractf64x2 xmmword ptr [r13+r12*4+64], ymm17, 2
evex_30584:
  {evex} vextractf64x2 xmmword ptr [r13+r12*4+64]{k1}, ymm17, 2
evex_30585:
  {evex} vextractf64x2 xmmword ptr [r13+r12*4+64]{k7}, ymm17, 2
evex_30586:
  {evex} vextractf64x2 xmm5, zmm17, 2
evex_30587:
  {evex} vextractf64x2 xmm5{k1}, zmm17, 2
evex_30588:
  {evex} vextractf64x2 xmm5{k7}, zmm17, 2
evex_30589:
  {evex} vextractf64x2 xmm5{k1}{z}, zmm17, 2
evex_30590:
  {evex} vextractf64x2 xmm5{k7}{z}, zmm17, 2
evex_30591:
  {evex} vextractf64x2 xmmword ptr [r13+r12*4+64], zmm17, 2
evex_30592:
  {evex} vextractf64x2 xmmword ptr [r13+r12*4+64]{k1}, zmm17, 2
evex_30593:
  {evex} vextractf64x2 xmmword ptr [r13+r12*4+64]{k7}, zmm17, 2
evex_30594:
  {evex} vextractf32x8 ymm5, zmm17, 2
evex_30595:
  {evex} vextractf32x8 ymm5{k1}, zmm17, 2
evex_30596:
  {evex} vextractf32x8 ymm5{k7}, zmm17, 2
evex_30597:
  {evex} vextractf32x8 ymm5{k1}{z}, zmm17, 2
evex_30598:
  {evex} vextractf32x8 ymm5{k7}{z}, zmm17, 2
evex_30599:
  {evex} vextractf32x8 ymmword ptr [r13+r12*4+64], zmm17, 2
evex_30600:
  {evex} vextractf32x8 ymmword ptr [r13+r12*4+64]{k1}, zmm17, 2
evex_30601:
  {evex} vextractf32x8 ymmword ptr [r13+r12*4+64]{k7}, zmm17, 2
evex_30602:
  {evex} vextracti64x2 xmm5, ymm17, 2
evex_30603:
  {evex} vextracti64x2 xmm5{k1}, ymm17, 2
evex_30604:
  {evex} vextracti64x2 xmm5{k7}, ymm17, 2
evex_30605:
  {evex} vextracti64x2 xmm5{k1}{z}, ymm17, 2
evex_30606:
  {evex} vextracti64x2 xmm5{k7}{z}, ymm17, 2
evex_30607:
  {evex} vextracti64x2 xmmword ptr [r13+r12*4+64], ymm17, 2
evex_30608:
  {evex} vextracti64x2 xmmword ptr [r13+r12*4+64]{k1}, ymm17, 2
evex_30609:
  {evex} vextracti64x2 xmmword ptr [r13+r12*4+64]{k7}, ymm17, 2
evex_30610:
  {evex} vextracti64x2 xmm5, zmm17, 2
evex_30611:
  {evex} vextracti64x2 xmm5{k1}, zmm17, 2
evex_30612:
  {evex} vextracti64x2 xmm5{k7}, zmm17, 2
evex_30613:
  {evex} vextracti64x2 xmm5{k1}{z}, zmm17, 2
evex_30614:
  {evex} vextracti64x2 xmm5{k7}{z}, zmm17, 2
evex_30615:
  {evex} vextracti64x2 xmmword ptr [r13+r12*4+64], zmm17, 2
evex_30616:
  {evex} vextracti64x2 xmmword ptr [r13+r12*4+64]{k1}, zmm17, 2
evex_30617:
  {evex} vextracti64x2 xmmword ptr [r13+r12*4+64]{k7}, zmm17, 2
evex_30618:
  {evex} vextracti32x8 ymm5, zmm17, 2
evex_30619:
  {evex} vextracti32x8 ymm5{k1}, zmm17, 2
evex_30620:
  {evex} vextracti32x8 ymm5{k7}, zmm17, 2
evex_30621:
  {evex} vextracti32x8 ymm5{k1}{z}, zmm17, 2
evex_30622:
  {evex} vextracti32x8 ymm5{k7}{z}, zmm17, 2
evex_30623:
  {evex} vextracti32x8 ymmword ptr [r13+r12*4+64], zmm17, 2
evex_30624:
  {evex} vextracti32x8 ymmword ptr [r13+r12*4+64]{k1}, zmm17, 2
evex_30625:
  {evex} vextracti32x8 ymmword ptr [r13+r12*4+64]{k7}, zmm17, 2
evex_30626:
  {evex} vinsertf64x2 ymm5{k1}, ymm17, xmm31, 0
evex_30627:
  {evex} vinsertf64x2 ymm5{k1}, ymm17, xmm31, 1
evex_30628:
  {evex} vinsertf64x2 ymm5{k1}, ymm17, xmm31, 2
evex_30629:
  {evex} vinsertf64x2 ymm5{k1}, ymm17, xmm31, 3
evex_30630:
  {evex} vinsertf64x2 ymm5{k1}, ymm17, xmm31, 127
evex_30631:
  {evex} vinsertf64x2 ymm5{k1}, ymm17, xmm31, 128
evex_30632:
  {evex} vinsertf64x2 ymm5{k1}, ymm17, xmm31, 255
evex_30633:
  {evex} vinsertf64x2 zmm5{k1}, zmm17, xmm31, 0
evex_30634:
  {evex} vinsertf64x2 zmm5{k1}, zmm17, xmm31, 1
evex_30635:
  {evex} vinsertf64x2 zmm5{k1}, zmm17, xmm31, 2
evex_30636:
  {evex} vinsertf64x2 zmm5{k1}, zmm17, xmm31, 3
evex_30637:
  {evex} vinsertf64x2 zmm5{k1}, zmm17, xmm31, 127
evex_30638:
  {evex} vinsertf64x2 zmm5{k1}, zmm17, xmm31, 128
evex_30639:
  {evex} vinsertf64x2 zmm5{k1}, zmm17, xmm31, 255
evex_30640:
  {evex} vinsertf32x8 zmm5{k1}, zmm17, ymm31, 0
evex_30641:
  {evex} vinsertf32x8 zmm5{k1}, zmm17, ymm31, 1
evex_30642:
  {evex} vinsertf32x8 zmm5{k1}, zmm17, ymm31, 2
evex_30643:
  {evex} vinsertf32x8 zmm5{k1}, zmm17, ymm31, 3
evex_30644:
  {evex} vinsertf32x8 zmm5{k1}, zmm17, ymm31, 127
evex_30645:
  {evex} vinsertf32x8 zmm5{k1}, zmm17, ymm31, 128
evex_30646:
  {evex} vinsertf32x8 zmm5{k1}, zmm17, ymm31, 255
evex_30647:
  {evex} vinserti64x2 ymm5{k1}, ymm17, xmm31, 0
evex_30648:
  {evex} vinserti64x2 ymm5{k1}, ymm17, xmm31, 1
evex_30649:
  {evex} vinserti64x2 ymm5{k1}, ymm17, xmm31, 2
evex_30650:
  {evex} vinserti64x2 ymm5{k1}, ymm17, xmm31, 3
evex_30651:
  {evex} vinserti64x2 ymm5{k1}, ymm17, xmm31, 127
evex_30652:
  {evex} vinserti64x2 ymm5{k1}, ymm17, xmm31, 128
evex_30653:
  {evex} vinserti64x2 ymm5{k1}, ymm17, xmm31, 255
evex_30654:
  {evex} vinserti64x2 zmm5{k1}, zmm17, xmm31, 0
evex_30655:
  {evex} vinserti64x2 zmm5{k1}, zmm17, xmm31, 1
evex_30656:
  {evex} vinserti64x2 zmm5{k1}, zmm17, xmm31, 2
evex_30657:
  {evex} vinserti64x2 zmm5{k1}, zmm17, xmm31, 3
evex_30658:
  {evex} vinserti64x2 zmm5{k1}, zmm17, xmm31, 127
evex_30659:
  {evex} vinserti64x2 zmm5{k1}, zmm17, xmm31, 128
evex_30660:
  {evex} vinserti64x2 zmm5{k1}, zmm17, xmm31, 255
evex_30661:
  {evex} vinserti32x8 zmm5{k1}, zmm17, ymm31, 0
evex_30662:
  {evex} vinserti32x8 zmm5{k1}, zmm17, ymm31, 1
evex_30663:
  {evex} vinserti32x8 zmm5{k1}, zmm17, ymm31, 2
evex_30664:
  {evex} vinserti32x8 zmm5{k1}, zmm17, ymm31, 3
evex_30665:
  {evex} vinserti32x8 zmm5{k1}, zmm17, ymm31, 127
evex_30666:
  {evex} vinserti32x8 zmm5{k1}, zmm17, ymm31, 128
evex_30667:
  {evex} vinserti32x8 zmm5{k1}, zmm17, ymm31, 255
evex_30668:
  {evex} vextractf64x2 xmm5{k1}, ymm17, 0
evex_30669:
  {evex} vextractf64x2 xmm5{k1}, ymm17, 1
evex_30670:
  {evex} vextractf64x2 xmm5{k1}, ymm17, 2
evex_30671:
  {evex} vextractf64x2 xmm5{k1}, ymm17, 3
evex_30672:
  {evex} vextractf64x2 xmm5{k1}, ymm17, 127
evex_30673:
  {evex} vextractf64x2 xmm5{k1}, ymm17, 128
evex_30674:
  {evex} vextractf64x2 xmm5{k1}, ymm17, 255
evex_30675:
  {evex} vextractf64x2 xmm5{k1}, zmm17, 0
evex_30676:
  {evex} vextractf64x2 xmm5{k1}, zmm17, 1
evex_30677:
  {evex} vextractf64x2 xmm5{k1}, zmm17, 2
evex_30678:
  {evex} vextractf64x2 xmm5{k1}, zmm17, 3
evex_30679:
  {evex} vextractf64x2 xmm5{k1}, zmm17, 127
evex_30680:
  {evex} vextractf64x2 xmm5{k1}, zmm17, 128
evex_30681:
  {evex} vextractf64x2 xmm5{k1}, zmm17, 255
evex_30682:
  {evex} vextractf32x8 ymm5{k1}, zmm17, 0
evex_30683:
  {evex} vextractf32x8 ymm5{k1}, zmm17, 1
evex_30684:
  {evex} vextractf32x8 ymm5{k1}, zmm17, 2
evex_30685:
  {evex} vextractf32x8 ymm5{k1}, zmm17, 3
evex_30686:
  {evex} vextractf32x8 ymm5{k1}, zmm17, 127
evex_30687:
  {evex} vextractf32x8 ymm5{k1}, zmm17, 128
evex_30688:
  {evex} vextractf32x8 ymm5{k1}, zmm17, 255
evex_30689:
  {evex} vextracti64x2 xmm5{k1}, ymm17, 0
evex_30690:
  {evex} vextracti64x2 xmm5{k1}, ymm17, 1
evex_30691:
  {evex} vextracti64x2 xmm5{k1}, ymm17, 2
evex_30692:
  {evex} vextracti64x2 xmm5{k1}, ymm17, 3
evex_30693:
  {evex} vextracti64x2 xmm5{k1}, ymm17, 127
evex_30694:
  {evex} vextracti64x2 xmm5{k1}, ymm17, 128
evex_30695:
  {evex} vextracti64x2 xmm5{k1}, ymm17, 255
evex_30696:
  {evex} vextracti64x2 xmm5{k1}, zmm17, 0
evex_30697:
  {evex} vextracti64x2 xmm5{k1}, zmm17, 1
evex_30698:
  {evex} vextracti64x2 xmm5{k1}, zmm17, 2
evex_30699:
  {evex} vextracti64x2 xmm5{k1}, zmm17, 3
evex_30700:
  {evex} vextracti64x2 xmm5{k1}, zmm17, 127
evex_30701:
  {evex} vextracti64x2 xmm5{k1}, zmm17, 128
evex_30702:
  {evex} vextracti64x2 xmm5{k1}, zmm17, 255
evex_30703:
  {evex} vextracti32x8 ymm5{k1}, zmm17, 0
evex_30704:
  {evex} vextracti32x8 ymm5{k1}, zmm17, 1
evex_30705:
  {evex} vextracti32x8 ymm5{k1}, zmm17, 2
evex_30706:
  {evex} vextracti32x8 ymm5{k1}, zmm17, 3
evex_30707:
  {evex} vextracti32x8 ymm5{k1}, zmm17, 127
evex_30708:
  {evex} vextracti32x8 ymm5{k1}, zmm17, 128
evex_30709:
  {evex} vextracti32x8 ymm5{k1}, zmm17, 255
evex_30710:
  {evex} vinsertf64x2 ymm5{k1}, ymm17, xmmword ptr [r13+2032], 1
evex_30711:
  {evex} vinsertf64x2 ymm5{k1}, ymm17, xmmword ptr [r13+2048], 1
evex_30712:
  {evex} vinsertf64x2 ymm5{k1}, ymm17, xmmword ptr [r13-2048], 1
evex_30713:
  {evex} vinsertf64x2 ymm5{k1}, ymm17, xmmword ptr [r13-2064], 1
evex_30714:
  {evex} vinsertf64x2 ymm5{k1}, ymm17, xmmword ptr [r13+17], 1
evex_30715:
  {evex} vinsertf64x2 ymm5{k1}, ymm17, xmmword ptr [r13-17], 1
evex_30716:
  {evex} vinsertf64x2 zmm5{k1}, zmm17, xmmword ptr [r13+2032], 1
evex_30717:
  {evex} vinsertf64x2 zmm5{k1}, zmm17, xmmword ptr [r13+2048], 1
evex_30718:
  {evex} vinsertf64x2 zmm5{k1}, zmm17, xmmword ptr [r13-2048], 1
evex_30719:
  {evex} vinsertf64x2 zmm5{k1}, zmm17, xmmword ptr [r13-2064], 1
evex_30720:
  {evex} vinsertf64x2 zmm5{k1}, zmm17, xmmword ptr [r13+17], 1
evex_30721:
  {evex} vinsertf64x2 zmm5{k1}, zmm17, xmmword ptr [r13-17], 1
evex_30722:
  {evex} vinsertf32x8 zmm5{k1}, zmm17, ymmword ptr [r13+4064], 1
evex_30723:
  {evex} vinsertf32x8 zmm5{k1}, zmm17, ymmword ptr [r13+4096], 1
evex_30724:
  {evex} vinsertf32x8 zmm5{k1}, zmm17, ymmword ptr [r13-4096], 1
evex_30725:
  {evex} vinsertf32x8 zmm5{k1}, zmm17, ymmword ptr [r13-4128], 1
evex_30726:
  {evex} vinsertf32x8 zmm5{k1}, zmm17, ymmword ptr [r13+33], 1
evex_30727:
  {evex} vinsertf32x8 zmm5{k1}, zmm17, ymmword ptr [r13-33], 1
evex_30728:
  {evex} vinserti64x2 ymm5{k1}, ymm17, xmmword ptr [r13+2032], 1
evex_30729:
  {evex} vinserti64x2 ymm5{k1}, ymm17, xmmword ptr [r13+2048], 1
evex_30730:
  {evex} vinserti64x2 ymm5{k1}, ymm17, xmmword ptr [r13-2048], 1
evex_30731:
  {evex} vinserti64x2 ymm5{k1}, ymm17, xmmword ptr [r13-2064], 1
evex_30732:
  {evex} vinserti64x2 ymm5{k1}, ymm17, xmmword ptr [r13+17], 1
evex_30733:
  {evex} vinserti64x2 ymm5{k1}, ymm17, xmmword ptr [r13-17], 1
evex_30734:
  {evex} vinserti64x2 zmm5{k1}, zmm17, xmmword ptr [r13+2032], 1
evex_30735:
  {evex} vinserti64x2 zmm5{k1}, zmm17, xmmword ptr [r13+2048], 1
evex_30736:
  {evex} vinserti64x2 zmm5{k1}, zmm17, xmmword ptr [r13-2048], 1
evex_30737:
  {evex} vinserti64x2 zmm5{k1}, zmm17, xmmword ptr [r13-2064], 1
evex_30738:
  {evex} vinserti64x2 zmm5{k1}, zmm17, xmmword ptr [r13+17], 1
evex_30739:
  {evex} vinserti64x2 zmm5{k1}, zmm17, xmmword ptr [r13-17], 1
evex_30740:
  {evex} vinserti32x8 zmm5{k1}, zmm17, ymmword ptr [r13+4064], 1
evex_30741:
  {evex} vinserti32x8 zmm5{k1}, zmm17, ymmword ptr [r13+4096], 1
evex_30742:
  {evex} vinserti32x8 zmm5{k1}, zmm17, ymmword ptr [r13-4096], 1
evex_30743:
  {evex} vinserti32x8 zmm5{k1}, zmm17, ymmword ptr [r13-4128], 1
evex_30744:
  {evex} vinserti32x8 zmm5{k1}, zmm17, ymmword ptr [r13+33], 1
evex_30745:
  {evex} vinserti32x8 zmm5{k1}, zmm17, ymmword ptr [r13-33], 1
evex_30746:
  {evex} vextractf64x2 xmmword ptr [r13+2032]{k1}, ymm17, 1
evex_30747:
  {evex} vextractf64x2 xmmword ptr [r13+2048]{k1}, ymm17, 1
evex_30748:
  {evex} vextractf64x2 xmmword ptr [r13-2048]{k1}, ymm17, 1
evex_30749:
  {evex} vextractf64x2 xmmword ptr [r13-2064]{k1}, ymm17, 1
evex_30750:
  {evex} vextractf64x2 xmmword ptr [r13+17]{k1}, ymm17, 1
evex_30751:
  {evex} vextractf64x2 xmmword ptr [r13-17]{k1}, ymm17, 1
evex_30752:
  {evex} vextractf64x2 xmmword ptr [r13+2032]{k1}, zmm17, 1
evex_30753:
  {evex} vextractf64x2 xmmword ptr [r13+2048]{k1}, zmm17, 1
evex_30754:
  {evex} vextractf64x2 xmmword ptr [r13-2048]{k1}, zmm17, 1
evex_30755:
  {evex} vextractf64x2 xmmword ptr [r13-2064]{k1}, zmm17, 1
evex_30756:
  {evex} vextractf64x2 xmmword ptr [r13+17]{k1}, zmm17, 1
evex_30757:
  {evex} vextractf64x2 xmmword ptr [r13-17]{k1}, zmm17, 1
evex_30758:
  {evex} vextractf32x8 ymmword ptr [r13+4064]{k1}, zmm17, 1
evex_30759:
  {evex} vextractf32x8 ymmword ptr [r13+4096]{k1}, zmm17, 1
evex_30760:
  {evex} vextractf32x8 ymmword ptr [r13-4096]{k1}, zmm17, 1
evex_30761:
  {evex} vextractf32x8 ymmword ptr [r13-4128]{k1}, zmm17, 1
evex_30762:
  {evex} vextractf32x8 ymmword ptr [r13+33]{k1}, zmm17, 1
evex_30763:
  {evex} vextractf32x8 ymmword ptr [r13-33]{k1}, zmm17, 1
evex_30764:
  {evex} vextracti64x2 xmmword ptr [r13+2032]{k1}, ymm17, 1
evex_30765:
  {evex} vextracti64x2 xmmword ptr [r13+2048]{k1}, ymm17, 1
evex_30766:
  {evex} vextracti64x2 xmmword ptr [r13-2048]{k1}, ymm17, 1
evex_30767:
  {evex} vextracti64x2 xmmword ptr [r13-2064]{k1}, ymm17, 1
evex_30768:
  {evex} vextracti64x2 xmmword ptr [r13+17]{k1}, ymm17, 1
evex_30769:
  {evex} vextracti64x2 xmmword ptr [r13-17]{k1}, ymm17, 1
evex_30770:
  {evex} vextracti64x2 xmmword ptr [r13+2032]{k1}, zmm17, 1
evex_30771:
  {evex} vextracti64x2 xmmword ptr [r13+2048]{k1}, zmm17, 1
evex_30772:
  {evex} vextracti64x2 xmmword ptr [r13-2048]{k1}, zmm17, 1
evex_30773:
  {evex} vextracti64x2 xmmword ptr [r13-2064]{k1}, zmm17, 1
evex_30774:
  {evex} vextracti64x2 xmmword ptr [r13+17]{k1}, zmm17, 1
evex_30775:
  {evex} vextracti64x2 xmmword ptr [r13-17]{k1}, zmm17, 1
evex_30776:
  {evex} vextracti32x8 ymmword ptr [r13+4064]{k1}, zmm17, 1
evex_30777:
  {evex} vextracti32x8 ymmword ptr [r13+4096]{k1}, zmm17, 1
evex_30778:
  {evex} vextracti32x8 ymmword ptr [r13-4096]{k1}, zmm17, 1
evex_30779:
  {evex} vextracti32x8 ymmword ptr [r13-4128]{k1}, zmm17, 1
evex_30780:
  {evex} vextracti32x8 ymmword ptr [r13+33]{k1}, zmm17, 1
evex_30781:
  {evex} vextracti32x8 ymmword ptr [r13-33]{k1}, zmm17, 1
evex_30782:
  {evex} vinsertf64x2 ymm5{k1}, ymm17, xmmword ptr [rax], 1
evex_30783:
  {evex} vinsertf64x2 ymm5{k1}, ymm17, xmmword ptr [r13+r12*4+64], 1
evex_30784:
  {evex} vinsertf64x2 ymm5{k1}, ymm17, xmmword ptr [r12*8+4660], 1
evex_30785:
  {evex} vinsertf64x2 ymm5{k1}, ymm17, xmmword ptr [rip+256], 1
evex_30786:
  {evex} vinsertf64x2 zmm5{k1}, zmm17, xmmword ptr [rax], 1
evex_30787:
  {evex} vinsertf64x2 zmm5{k1}, zmm17, xmmword ptr [r13+r12*4+64], 1
evex_30788:
  {evex} vinsertf64x2 zmm5{k1}, zmm17, xmmword ptr [r12*8+4660], 1
evex_30789:
  {evex} vinsertf64x2 zmm5{k1}, zmm17, xmmword ptr [rip+256], 1
evex_30790:
  {evex} vinsertf32x8 zmm5{k1}, zmm17, ymmword ptr [rax], 1
evex_30791:
  {evex} vinsertf32x8 zmm5{k1}, zmm17, ymmword ptr [r13+r12*4+64], 1
evex_30792:
  {evex} vinsertf32x8 zmm5{k1}, zmm17, ymmword ptr [r12*8+4660], 1
evex_30793:
  {evex} vinsertf32x8 zmm5{k1}, zmm17, ymmword ptr [rip+256], 1
evex_30794:
  {evex} vinserti64x2 ymm5{k1}, ymm17, xmmword ptr [rax], 1
evex_30795:
  {evex} vinserti64x2 ymm5{k1}, ymm17, xmmword ptr [r13+r12*4+64], 1
evex_30796:
  {evex} vinserti64x2 ymm5{k1}, ymm17, xmmword ptr [r12*8+4660], 1
evex_30797:
  {evex} vinserti64x2 ymm5{k1}, ymm17, xmmword ptr [rip+256], 1
evex_30798:
  {evex} vinserti64x2 zmm5{k1}, zmm17, xmmword ptr [rax], 1
evex_30799:
  {evex} vinserti64x2 zmm5{k1}, zmm17, xmmword ptr [r13+r12*4+64], 1
evex_30800:
  {evex} vinserti64x2 zmm5{k1}, zmm17, xmmword ptr [r12*8+4660], 1
evex_30801:
  {evex} vinserti64x2 zmm5{k1}, zmm17, xmmword ptr [rip+256], 1
evex_30802:
  {evex} vinserti32x8 zmm5{k1}, zmm17, ymmword ptr [rax], 1
evex_30803:
  {evex} vinserti32x8 zmm5{k1}, zmm17, ymmword ptr [r13+r12*4+64], 1
evex_30804:
  {evex} vinserti32x8 zmm5{k1}, zmm17, ymmword ptr [r12*8+4660], 1
evex_30805:
  {evex} vinserti32x8 zmm5{k1}, zmm17, ymmword ptr [rip+256], 1
evex_30806:
  {evex} vextractf64x2 xmmword ptr [rax]{k1}, ymm17, 1
evex_30807:
  {evex} vextractf64x2 xmmword ptr [r13+r12*4+64]{k1}, ymm17, 1
evex_30808:
  {evex} vextractf64x2 xmmword ptr [r12*8+4660]{k1}, ymm17, 1
evex_30809:
  {evex} vextractf64x2 xmmword ptr [rip+256]{k1}, ymm17, 1
evex_30810:
  {evex} vextractf64x2 xmmword ptr [rax]{k1}, zmm17, 1
evex_30811:
  {evex} vextractf64x2 xmmword ptr [r13+r12*4+64]{k1}, zmm17, 1
evex_30812:
  {evex} vextractf64x2 xmmword ptr [r12*8+4660]{k1}, zmm17, 1
evex_30813:
  {evex} vextractf64x2 xmmword ptr [rip+256]{k1}, zmm17, 1
evex_30814:
  {evex} vextractf32x8 ymmword ptr [rax]{k1}, zmm17, 1
evex_30815:
  {evex} vextractf32x8 ymmword ptr [r13+r12*4+64]{k1}, zmm17, 1
evex_30816:
  {evex} vextractf32x8 ymmword ptr [r12*8+4660]{k1}, zmm17, 1
evex_30817:
  {evex} vextractf32x8 ymmword ptr [rip+256]{k1}, zmm17, 1
evex_30818:
  {evex} vextracti64x2 xmmword ptr [rax]{k1}, ymm17, 1
evex_30819:
  {evex} vextracti64x2 xmmword ptr [r13+r12*4+64]{k1}, ymm17, 1
evex_30820:
  {evex} vextracti64x2 xmmword ptr [r12*8+4660]{k1}, ymm17, 1
evex_30821:
  {evex} vextracti64x2 xmmword ptr [rip+256]{k1}, ymm17, 1
evex_30822:
  {evex} vextracti64x2 xmmword ptr [rax]{k1}, zmm17, 1
evex_30823:
  {evex} vextracti64x2 xmmword ptr [r13+r12*4+64]{k1}, zmm17, 1
evex_30824:
  {evex} vextracti64x2 xmmword ptr [r12*8+4660]{k1}, zmm17, 1
evex_30825:
  {evex} vextracti64x2 xmmword ptr [rip+256]{k1}, zmm17, 1
evex_30826:
  {evex} vextracti32x8 ymmword ptr [rax]{k1}, zmm17, 1
evex_30827:
  {evex} vextracti32x8 ymmword ptr [r13+r12*4+64]{k1}, zmm17, 1
evex_30828:
  {evex} vextracti32x8 ymmword ptr [r12*8+4660]{k1}, zmm17, 1
evex_30829:
  {evex} vextracti32x8 ymmword ptr [rip+256]{k1}, zmm17, 1
evex_30830:
  {evex} vinsertf64x2 ymm17{k1}, ymm17, xmm17, 1
evex_30831:
  {evex} vinsertf64x2 zmm17{k1}, zmm17, xmm17, 1
evex_30832:
  {evex} vinsertf32x8 zmm17{k1}, zmm17, ymm17, 1
evex_30833:
  {evex} vinserti64x2 ymm17{k1}, ymm17, xmm17, 1
evex_30834:
  {evex} vinserti64x2 zmm17{k1}, zmm17, xmm17, 1
evex_30835:
  {evex} vinserti32x8 zmm17{k1}, zmm17, ymm17, 1
evex_30836:
  {evex} vextractf64x2 xmm17{k1}, ymm17, 1
evex_30837:
  {evex} vextractf64x2 xmm17{k1}, zmm17, 1
evex_30838:
  {evex} vextractf32x8 ymm17{k1}, zmm17, 1
evex_30839:
  {evex} vextracti64x2 xmm17{k1}, ymm17, 1
evex_30840:
  {evex} vextracti64x2 xmm17{k1}, zmm17, 1
evex_30841:
  {evex} vextracti32x8 ymm17{k1}, zmm17, 1
