const std = @import("std");
const mem = std.mem;

pub const ColorBand = enum {
    black,
    brown,
    red,
    orange,
    yellow,
    green,
    blue,
    violet,
    grey,
    white,
};

fn prefix(n: u64) struct {[]const u8, f64} {
    if (n >= 1e9) return .{"giga", @as(f64, @floatFromInt(n)) / 1e9};
    if (n >= 1e6) return .{"mega", @as(f64, @floatFromInt(n)) / 1e6};
    if (n >= 1e3) return .{"kilo", @as(f64, @floatFromInt(n)) / 1e3};
    return .{"", @as(f64, @floatFromInt(n))};
}

pub fn label(allocator: mem.Allocator, colors: []const ColorBand) mem.Allocator.Error![]u8 {
    const tens: u64 = @intFromEnum(colors[0]);
    const ones: u64 = @intFromEnum(colors[1]);
    const zeroes: u64 = @intFromEnum(colors[2]);
    const res = prefix((tens * 10 + ones) * std.math.pow(u64, 10, zeroes));
    return try mem.Allocator.print(allocator, "{} {s}ohm{s}", .{res[1], res[0], if (res[1] == 1.0) "" else "s"});
}
