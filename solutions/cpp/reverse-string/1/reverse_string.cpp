#include "reverse_string.h"

namespace reverse_string {
    string reverse_string(string s) {
        string result;
        for (auto it = s.rbegin(); it != s.rend(); ++it) result.push_back(*it);
        return result;
    }
}
