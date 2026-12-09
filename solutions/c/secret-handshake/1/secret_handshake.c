#include "secret_handshake.h"

const char **commands(size_t number) {
    char** result = calloc(4, sizeof(char *));
    size_t ptr = 0;
    if (number & 1) result[ptr++] = "wink";
    if (number & (1 << 1)) result[ptr++] = "double blink";
    if (number & (1 << 2)) result[ptr++] = "close your eyes";
    if (number & (1 << 3)) result[ptr++] = "jump";
    if (number & (1 << 4)) {
        for (size_t i = 0; i < ptr / 2; ++i) {
            char *tmp = result[i];
            result[i] = result[ptr - 1 - i];
            result[ptr - 1 - i] = tmp;
        }
    }
    return (const char **) result;
}
