#include "sum_of_multiples.h"

unsigned int sum(
    const unsigned int *factors,
    const size_t number_of_factors,
    const unsigned int limit
) {
    unsigned int seen[limit];
    for (size_t i = 0; i < limit; ++i) seen[i] = 0;
    for (size_t i = 0; i < number_of_factors; ++i) {
        unsigned int factor = factors[i];
        if (!factor) continue;
        for (unsigned int f = factor; f < limit; f += factor) seen[f] = 1;
    }
    unsigned int sum = 0;
    for (unsigned int i = 0; i < limit; ++i) if (seen[i]) sum += i;
    return sum;
}