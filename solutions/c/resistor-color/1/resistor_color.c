#include "resistor_color.h"

resistor_band_t *colors() {
    resistor_band_t *res = malloc(10 * sizeof(resistor_band_t));
    for (int i = 0; i < 10; ++i) {
        res[i] = i;
    }
    return res;
}

uint16_t color_code(resistor_band_t color) {
    return color;
}
