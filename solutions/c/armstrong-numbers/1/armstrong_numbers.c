#include "armstrong_numbers.h"

bool is_armstrong_number(const int candidate) {
    size_t digits = 0;
    int temp = candidate;
    while (temp > 0) {
        temp /= 10;
        ++digits;
    }
    int sum = 0;
    temp = candidate;
    while (temp > 0) {
        int digit = temp % 10;
        int pow = 1;
        for (size_t i = 0; i < digits; ++i) pow *= digit;
        sum += pow;
        temp /= 10;
    }
    return sum == candidate;
}
