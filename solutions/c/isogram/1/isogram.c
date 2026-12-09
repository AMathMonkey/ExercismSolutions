#include "isogram.h"

bool is_isogram(const char phrase[]) {
    if (!phrase) return false;
    size_t len = strlen(phrase);
    bool letter_set[26] = {false};
    for (size_t i = 0; i < len; ++i) {
        char c = phrase[i];
        if (c >= 'A' && c <= 'Z') c -= 'A';
        else if (c >= 'a' && c <= 'z') c -= 'a';
        else continue;
        
        if (letter_set[(size_t) c]) return false;
        letter_set[(size_t) c] = true;
    }
    return true;
}
