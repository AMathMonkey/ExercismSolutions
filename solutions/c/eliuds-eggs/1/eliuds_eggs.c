#include "eliuds_eggs.h"

int egg_count(int n) {
    int res = 0;
    for (; n > 0; n >>= 1) res += n & 1;
    return res;
}