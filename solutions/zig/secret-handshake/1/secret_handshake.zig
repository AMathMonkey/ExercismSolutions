const std = @import("std");
const mem = std.mem;

pub const Signal = enum {
    wink,
    double_blink,
    close_your_eyes,
    jump,
};

pub fn calculateHandshake(allocator: mem.Allocator, number: u5) mem.Allocator.Error![]const Signal {
    var result = std.ArrayList(Signal).init(allocator);
    if (number & 1 == 1) try result.append(.wink);
    if (number >> 1 & 1 == 1) try result.append(.double_blink);
    if (number >> 2 & 1 == 1) try result.append(.close_your_eyes);
    if (number >> 3 & 1 == 1) try result.append(.jump);
    if (number >> 4 & 1 == 1) std.mem.reverse(Signal, result.items);
    return result.toOwnedSlice();
}
