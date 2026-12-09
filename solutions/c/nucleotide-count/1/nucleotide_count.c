#include "nucleotide_count.h"

char *count(const char *dna_strand) {
    size_t a = 0;
    size_t c = 0;
    size_t g = 0;
    size_t t = 0;
    char* res = calloc(100, sizeof(char));
    while (*dna_strand) {
        switch (*dna_strand) {
            case 'A':
                ++a;
                break;
            case 'C':
                ++c;
                break;
            case 'G':
                ++g;
                break;
            case 'T':
                ++t;
                break;
            default:
                return realloc(res, 1 * sizeof(char));
        }
        ++dna_strand;
    }
    size_t size = sprintf(res, "A:%zu C:%zu G:%zu T:%zu", a, c, g, t);
    return realloc(res, (size + 1) * sizeof(char));
}
