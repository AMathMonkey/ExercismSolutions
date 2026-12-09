const std = @import("std");
const ascii = std.ascii;
const mem = std.mem;

pub fn rotate(allocator: mem.Allocator, text: []const u8, shiftKey: u5) mem.Allocator.Error![]u8 {
    var result = std.ArrayList(u8).init(allocator);
    for (text) |c| {
        var skip = false;
        var base: u8 = 'A';
        if (ascii.isLower(c)) base = 'a'
        else if (!ascii.isUpper(c)) skip = true;
        try result.append(if (skip) c else (c - base + shiftKey) % 26 + base);
    }
    return result.toOwnedSlice();
}
