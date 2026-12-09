#include "reverse_string.h"

namespace reverse_string {
    string reverse_string(string s) {
        return string(s.rbegin(), s.rend());
    }
}
