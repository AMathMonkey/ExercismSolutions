#include "reverse_string.h"

char *reverse(const char *value) {
    size_t len = strlen(value);
    char *result = calloc(len + 1, sizeof(char));
    for (size_t i = 0; i < len; ++i)
        result[i] = value[len - 1 - i];
    return result;
}
