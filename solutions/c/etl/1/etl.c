#include "etl.h"

int convert(const legacy_map *input, const size_t input_len, new_map **output) {
    int mappings[26] = {0};
    for (size_t i = 0; i < input_len; ++i) {
        const int value = input[i].value;
        const char *keys = input[i].keys;
        size_t len = strlen(keys);
        for (size_t j = 0; j < len; ++j) mappings[keys[j] - 'A'] = value;
    }
    size_t size = 0;
    for (size_t i = 0; i < 26; ++i) if (mappings[i]) ++size;
    size_t output_len = 0;
    *output = calloc(size, sizeof(new_map));
    for (size_t i = 0; i < 26; ++i) if (mappings[i])
        (*output)[output_len++] = (new_map){i + 'a', mappings[i]};
    return output_len;
}
