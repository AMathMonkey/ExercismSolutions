#include "robot_simulator.h"

static void advance(robot_status_t *robot) {
    switch (robot->direction) {
        case DIRECTION_NORTH:
            ++(robot->position.y);
            break;
        case DIRECTION_EAST:
            ++(robot->position.x);
            break;
        case DIRECTION_SOUTH:
            --(robot->position.y);
            break;
        case DIRECTION_WEST:
            --(robot->position.x);
            break;
        default:
            break;
    }
}

static void rotate(robot_status_t *robot, char dir) {
    robot->direction = (robot->direction + (dir == 'R' ? 1 : -1)) % DIRECTION_MAX;
}

robot_status_t robot_create(robot_direction_t direction, int x, int y) {
    return (robot_status_t){direction, (robot_position_t){x, y}};
}

void robot_move(robot_status_t *robot, const char *commands) {
    char *tmp = (char *) commands;
    while (*tmp) {
        if (*tmp == 'A') advance(robot);
        else rotate(robot, *tmp);
        ++tmp;
    }
}
