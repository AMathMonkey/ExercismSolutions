#include "kindergarten_garden.h"

static plant_t mapping(char letter) {
    switch (letter) {
        case 'C': return CLOVER;
        case 'G': return GRASS;
        case 'R': return RADISHES;
        default: return VIOLETS;
    }
}

plants_t plants(const char *diagram, const char *name) {
    char offset = name[0] - 'A';
    int line2 = strcspn(diagram, "\n") + 1;
    plants_t result;
    for (int i = 0; i < 4; ++i)
        result.plants[i] = mapping(diagram[(i > 1 ? line2 : 0) + offset * 2 + i % 2]);
    return result;
}
