#include "all_your_base.h"

namespace all_your_base {
    std::vector<unsigned int> convert(unsigned int in_base, std::vector<unsigned int> in_digits, unsigned int out_base) {
        unsigned int value = 0;
        {
            if (in_base <= 1) throw std::invalid_argument("");
            unsigned int place = 1;
            for (auto it = in_digits.rbegin(); it != in_digits.rend(); ++it) {
                if (*it >= in_base) throw std::invalid_argument("");
                value += *it * place;
                place *= in_base;
            }
        }

        if (out_base <= 1) throw std::invalid_argument("");
        std::vector<unsigned int> digits;
        unsigned int place = 1;

        while (place <= value) place *= out_base;
        place /= out_base;

        while (place > 0) {
            digits.push_back(value / place);
            value %= place;
            place /= out_base;
        }
        return digits;
    }
}  // namespace all_your_base
