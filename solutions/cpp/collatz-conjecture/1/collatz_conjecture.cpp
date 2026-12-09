#include "collatz_conjecture.h"

namespace collatz_conjecture {

int steps(int n) {
    if (n < 1) throw std::domain_error("Input must be positive");
    int res{};
    while (n > 1) {
        if (n % 2 == 0) n /= 2;
        else n = n * 3 + 1;
        ++res;
    }
    return res;
}

}  // namespace collatz_conjecture
