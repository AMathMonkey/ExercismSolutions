import math

def score(x, y):
    match math.hypot(x, y):
        case d if d > 10:
            return 0
        case d if d > 5:
            return 1
        case d if d > 1:
            return 5
        case _:
            return 10
