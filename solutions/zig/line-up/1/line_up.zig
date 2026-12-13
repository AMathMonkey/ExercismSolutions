const std = @import("std");
const mem = std.mem;

fn ordinal(n: u10) []const u8 {
    const nMod100 = n % 100;
    if (nMod100 >= 11 and nMod100 <= 13) return "th";
    return switch (n % 10) {
        1 => "st",
        2 => "nd",
        3 => "rd",
        else => "th",
    };
}

pub fn format(allocator: mem.Allocator, name: []const u8, number: u10) ![]u8 {
    return mem.Allocator.print(allocator, "{s}, you are the {}{s} customer we serve today. Thank you!", .{name, number, ordinal(number)});
}
