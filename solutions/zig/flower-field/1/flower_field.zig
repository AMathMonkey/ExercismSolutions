const std = @import("std");
const mem = std.mem;

fn countFlowers(garden: []const []const u8, rows: usize, cols: usize, i: usize, j: usize) u8 {
    var res: u8 = 0;
    if (i > 0 and j > 0 and garden[i - 1][j - 1] == '*') res += 1;
    if (i > 0 and garden[i - 1][j] == '*') res += 1;
    if (j > 0 and garden[i][j - 1] == '*') res += 1;
    if (i > 0 and j + 1 < cols and garden[i - 1][j + 1] == '*') res += 1;
    if (i + 1 < rows and j > 0 and garden[i + 1][j - 1] == '*') res += 1;
    if (i + 1 < rows and garden[i + 1][j] == '*') res += 1;
    if (j + 1 < cols and garden[i][j + 1] == '*') res += 1;
    if (i + 1 < rows and j + 1 < cols and garden[i + 1][j + 1] == '*') res += 1;
    return res;
}

pub fn annotate(allocator: mem.Allocator, garden: []const []const u8) mem.Allocator.Error![][]u8 {
    const rows = garden.len;
    var allocatedRows: usize = 0;
    const res = try allocator.alloc([]u8, rows);
    errdefer {
        for (0..allocatedRows) |i| allocator.free(res[i]);
        allocator.free(res);
    }
    if (rows == 0) return res;
    const cols = garden[0].len;
    for (0..rows) |i| {
        res[i] = try allocator.alloc(u8, cols);
        allocatedRows += 1;
        for (0..cols) |j| {
            if (garden[i][j] == '*') {
                res[i][j] = '*';
            } else {
                const flowers = countFlowers(garden, rows, cols, i, j);
                res[i][j] = if (flowers == 0) ' ' else flowers + '0';
            }
        }
    }
    return res;
}
