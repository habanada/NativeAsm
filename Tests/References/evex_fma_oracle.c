#include <fenv.h>
#include <inttypes.h>
#include <math.h>
#include <stdint.h>
#include <stdio.h>
#include <string.h>
#include <xmmintrin.h>

int main(void) {
    unsigned size, rc;
    uint64_t a, b, c;
    unsigned saved = _mm_getcsr();
    while (scanf("%u %u %" SCNx64 " %" SCNx64 " %" SCNx64, &size, &rc, &a, &b, &c) == 5) {
        if ((size != 4 && size != 8) || rc > 3) return 2;
        _mm_setcsr(0x1f80u | (rc << 13));
        uint64_t value = 0;
        if (size == 4) {
            uint32_t av=(uint32_t)a, bv=(uint32_t)b, cv=(uint32_t)c, out;
            float x, y, z, result;
            memcpy(&x,&av,4); memcpy(&y,&bv,4); memcpy(&z,&cv,4);
            result = fmaf(x,y,z);
            memcpy(&out,&result,4);
            value=out;
        } else {
            double x, y, z, result;
            memcpy(&x,&a,8); memcpy(&y,&b,8); memcpy(&z,&c,8);
            result=fma(x,y,z);
            memcpy(&value,&result,8);
        }
        unsigned raised=_mm_getcsr() & 0x3fu;
        _mm_setcsr(saved);
        printf("%016" PRIx64 " %02x\n",value,raised);
    }
    _mm_setcsr(saved);
    return ferror(stdin) ? 3 : 0;
}
