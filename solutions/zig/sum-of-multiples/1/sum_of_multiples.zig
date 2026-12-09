const std = @import("std");
const mem = std.mem;

pub fn sum(allocator: mem.Allocator, factors: []const u32, limit: u32) !u64 {
    var factor_set = try std.DynamicBitSet.initEmpty(allocator, limit + 1);
    defer factor_set.deinit();
    for (factors) |factor| if (factor > 0) {
        var multiple = factor;
        while (multiple < limit) : (multiple += factor) factor_set.set(multiple);
    };
    var result: u64 = 0;
    var it = factor_set.iterator(.{});
    while (it.next()) |i| result += i;
    return result;
}
