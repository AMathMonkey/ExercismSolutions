class RobotSimulator {
    int x, y
    String dir

    private static directions = ['north', 'east', 'south', 'west']
    
    RobotSimulator(int pos_x, int pos_y, String direction) {
        x = pos_x
        y = pos_y
        dir = direction
    }

    void move(String commands) {
        for (c in commands) {
            switch (c) {
                case ['L', 'R']: turn(c); break
                case 'A': advance()
            }
        }
    }

    private void advance() {
        switch (dir) {
            case 'north': ++y; break
            case 'east': ++x; break
            case 'south': --y; break
            case 'west': --x
        }
    }

    private void turn(String way) {
        dir = directions[Math.floorMod(directions.indexOf(dir) + (way == 'L' ? -1 : 1), 4)]
    }
}
