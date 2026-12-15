const std = @import("std");
const mem = std.mem;

pub fn rows(allocator: mem.Allocator, count: usize) mem.Allocator.Error![][]u128 {
    const res = try allocator.alloc([]u128, count);
    errdefer allocator.free(res);
    if (count == 0) return res;
    var prev = try allocator.alloc(u128, 1);
    prev[0] = 1;
    res[0] = prev;
    for (1..count) |i| {
        errdefer for (0..i) |j| allocator.free(res[j]);
        var next = try allocator.alloc(u128, prev.len + 1);
        res[i] = next;
        for (0 .. prev.len + 1) |j| {
            next[j] = (if (j > 0) prev[j - 1] else 0) + (if (j < prev.len) prev[j] else 0);
        }
        prev = next;
    }
    return res;
}
