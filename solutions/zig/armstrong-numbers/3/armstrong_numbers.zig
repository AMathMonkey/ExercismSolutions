const std = @import("std");
const fmt = std.fmt;
const math = std.math;

pub fn isArmstrongNumber(num: u128) bool {
    var result: u128 = 0;
    var buf: [39]u8 = undefined;
    const num_str = fmt.bufPrint(&buf, "{d}", .{num}) catch unreachable;
    for (num_str) |digit| {
        result += math.pow(u128, digit - '0', num_str.len);
    }
    return result == num;
}
