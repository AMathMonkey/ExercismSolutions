#include "rna_transcription.h"

char *to_rna(const char *dna) {
    size_t len = strlen(dna);
    char *res = calloc(len + 1, sizeof(char));
    char *tmp = res;
    for (size_t i = 0; i < len; ++i) {
        char c = 0;
        switch (dna[i]) {
            case 'G':
                c = 'C';
                break;
            case 'C':
                c = 'G';
                break;
            case 'T':
                c = 'A';
                break;
            case 'A':
                c = 'U';
                break;
        }
        *tmp++ = c;
    }
    return res;
}
