#include "queen_attack.h"

static bool valid(position_t queen) {
    return queen.row < 8 && queen.column < 8; 
}

attack_status_t can_attack(position_t queen_1, position_t queen_2) {
    if (!valid(queen_1) || !valid(queen_2)) return INVALID_POSITION;
    bool same_row = queen_1.row == queen_2.row;
    bool same_col = queen_1.column == queen_2.column;
    if (same_row && same_col) return INVALID_POSITION;
    return same_row || same_col || 
        abs(queen_1.row - queen_2.row) == abs(queen_1.column - queen_2.column) ?
        CAN_ATTACK : CAN_NOT_ATTACK;
}
