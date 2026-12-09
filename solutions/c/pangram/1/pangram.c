#include "pangram.h"

bool is_pangram(const char *sentence) {
    if (!sentence) return false;
    int len = strlen(sentence);
    bool flags[26] = {false};
    for (int i = 0; i < len; ++i) {
        char c = sentence[i];
        if (c >= 'a' && c <= 'z') flags[c - 'a'] = true;
        else if (c >= 'A' && c <= 'Z') flags[c - 'A'] = true;
    }
    for (int i = 0; i < 26; ++i) if (!flags[i]) return false;
    return true;
}