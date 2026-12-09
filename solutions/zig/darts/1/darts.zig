const math = @import("std").math;

pub const Coordinate = struct {
    const Self = @This();
    x: f32,
    y: f32,
    pub fn init(x_coord: f32, y_coord: f32) Self {
        return Self {
            .x = x_coord,
            .y = y_coord,
        };
    }
    pub fn score(self: Coordinate) usize {
        const radius = math.sqrt(math.pow(f32, self.x, 2) + math.pow(f32, self.y, 2));
        return 
          if (radius <= 1) 10
          else if (radius <= 5) 5
          else if (radius <= 10) 1
          else 0;
    }
};
