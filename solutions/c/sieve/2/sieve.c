#include "sieve.h"

uint32_t sieve(uint32_t limit, uint32_t *primes, size_t max_primes) {
    bool flags[limit + 1];
    memset(flags, false, limit + 1);
    size_t n_primes = 0;
    for (uint32_t i = 2; i <= limit; ++i) {
        if (flags[i]) continue;
        *primes++ = i;
        ++n_primes;
        if (n_primes >= max_primes) return n_primes;
        for (uint32_t i1 = i * 2; i1 <= limit; i1 += i) {
            flags[i1] = true;
        }
    }
    return n_primes;
}
