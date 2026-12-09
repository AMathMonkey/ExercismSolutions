#include "raindrops.h"

void convert(char result[], int drops) {
    size_t len = 0;
    if (drops % 3 == 0) {
        sprintf(result, "%s", "Pling");
        len += 5;
    }
    if (drops % 5 == 0) {
        sprintf(result + len, "%s", "Plang");
        len += 5;
    }
    if (drops % 7 == 0) {
        sprintf(result + len, "%s", "Plong");
        len += 5;
    }
    if (len == 0) {
        sprintf(result, "%d", drops);
    }
}
