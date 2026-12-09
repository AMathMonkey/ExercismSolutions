#include "darts.h"

uint8_t score(coordinate_t pos) {
    float dist = hypotf(pos.x, pos.y);
    if (dist > 10.0F) return 0;
    if (dist > 5.0F) return 1;
    if (dist > 1.0F) return 5;
    return 10;
}
