const std = @import("std");
const fmt = std.fmt;
const mem = std.mem;
const math = std.math;

pub fn isArmstrongNumber(num: u128) bool {
    var buf: [39]u8 = undefined;
    var result: u128 = 0;
    var num_str = fmt.bufPrint(&buf, "{d}", .{num}) catch unreachable;
    for (num_str) |digit| {
        result += math.pow(u128, @as(u128, fmt.charToDigit(digit, 10) catch unreachable), num_str.len);
    }
    return result == num;
}
