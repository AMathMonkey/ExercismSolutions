#include "luhn.h"

bool luhn(const char *num) {
    bool even = false;
    size_t len = strlen(num);
    uint32_t sum = 0;
    uint32_t digits = 0;
    for (size_t i = 0; i < len; ++i) {
        size_t i1 = len - 1 - i;
        char c = num[i1];
        if (c >= '0' && c <= '9') {
            char val = (c - '0') * (even ? 2 : 1);
            sum += val - (val > 9 ? 9 : 0);
            even = !even;
            ++digits;
        } else if (c != ' ') return false;
    }
    return digits > 1 && sum % 10 == 0;
}
