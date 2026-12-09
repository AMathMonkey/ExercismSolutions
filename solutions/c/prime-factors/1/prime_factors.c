#include "prime_factors.h"

size_t find_factors(uint64_t n, uint64_t factors[static MAXFACTORS]) {
    size_t out_len = 0;
    while (n > 1) {
        for (uint64_t i = 2;; ++i) {
            if (n % i == 0) {
                n /= i;
                factors[out_len++] = i;
                break;
            }
        }
    }
    return out_len;
}
