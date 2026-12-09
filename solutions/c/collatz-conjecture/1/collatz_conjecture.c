#include "collatz_conjecture.h"

int steps(int start) {
    if (start <= 0) return -1;
    int res = 0;
    for (; start > 1; ++res) {
        if (start % 2 == 0) start /= 2;
        else start = start * 3 + 1;
    }
    return res;
}