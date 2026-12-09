#include "dnd_character.h"

int ability(void) {
    int min = 6;
    int sum = 0;
    for (int i = 0; i < 4; ++i) {
        int roll = 1 + (rand() % 6);
        if (roll < min) min = roll;
        sum += roll;
    }
    return sum - min;
}

int modifier(int score) {
    return floor((score - 10) / 2.0);
}

dnd_character_t make_dnd_character(void) {
    int constitution = ability();
    return (dnd_character_t){
       .strength = ability(),
       .dexterity = ability(),
       .constitution = constitution,
       .intelligence = ability(),
       .wisdom = ability(),
       .charisma = ability(),
       .hitpoints = 10 + modifier(constitution),
    };
}
