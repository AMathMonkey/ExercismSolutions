const math = @import("std").math;
pub const ChessboardError = error {IndexOutOfBounds};

pub fn square(index: usize) ChessboardError!u64 {
    return 
      if (index < 1 or index > 64) ChessboardError.IndexOutOfBounds 
      else math.pow(u64, 2, index - 1);
}

pub fn total() u64 {
    var result: u64 = 0;
    for (1..65) |i| result += square(i) catch unreachable;
    return result;
}
