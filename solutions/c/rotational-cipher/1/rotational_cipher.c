#include "rotational_cipher.h"

char *rotate(const char *text, int shift_key) {
    size_t len = strlen(text);
    char *result = calloc(len + 1, sizeof(char));
    size_t result_p = 0;
    for (size_t i = 0; i < len; ++i) {
        const char c = text[i];
        bool upper = c >= 'A' && c <= 'Z';
        bool lower = !upper && c >= 'a' && c <= 'z';
        if (upper || lower) {
            char base = upper ? 'A' : 'a';
            result[result_p++] = (c - base + shift_key) % 26 + base;
        } else result[result_p++] = c;
    }
    return result;
}
