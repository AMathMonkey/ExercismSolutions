from enum import Enum, auto

class Direction(Enum):
    NORTH = auto()
    EAST = auto()
    SOUTH = auto()
    WEST = auto()

NORTH = Direction.NORTH
EAST = Direction.EAST
SOUTH = Direction.SOUTH
WEST = Direction.WEST

class Robot:
    def __init__(self, direction=NORTH, x_pos=0, y_pos=0):
        self.direction = direction
        self.coordinates = (x_pos, y_pos)

    def _turn(self, way):
        match self.direction:
            case Direction.NORTH: self.direction = EAST if way == 'R' else WEST
            case Direction.EAST: self.direction = SOUTH if way == 'R' else NORTH
            case Direction.SOUTH: self.direction = WEST if way == 'R' else EAST
            case Direction.WEST: self.direction = NORTH if way == 'R' else SOUTH

    def _advance(self):
        c = self.coordinates
        match self.direction:
            case Direction.NORTH: self.coordinates = (c[0], c[1] + 1)
            case Direction.EAST: self.coordinates = (c[0] + 1, c[1])
            case Direction.SOUTH: self.coordinates = (c[0], c[1] - 1)
            case Direction.WEST: self.coordinates = (c[0] - 1, c[1])

    def move(self, commands):
        for c in commands:
            match c:
                case 'L' | 'R': self._turn(c)
                case _: self._advance()
