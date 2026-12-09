#include "binary.h"

int convert(const char *input) {
    if (!input) return INVALID;
    size_t len = strlen(input);
    int result = 0;
    for (size_t i = 0; i < len; ++i) {
        result <<= 1;
        switch (input[i]) {
            case '0':
                break;
            case '1':
                result |= 1;
                break;
            default:
                return INVALID;
        }
    }
    return result;
}
