const std = @import("std");
const fmt = std.fmt;
const mem = std.mem;

pub fn recite(allocator: mem.Allocator, words: []const []const u8) mem.Allocator.Error![][]u8 {
    var result = try std.ArrayList([]u8).initCapacity(allocator, words.len);
    errdefer {
        for (result.items) |word| allocator.free(word);
        result.deinit(allocator);
    }
    if (words.len > 0) {
        for (words[0..words.len - 1], words[1..words.len]) |word, next| try result.append(
            allocator,
            try fmt.allocPrint(allocator, "For want of a {s} the {s} was lost.\n", .{word, next})
        );
        try result.append(
            allocator,
            try fmt.allocPrint(allocator, "And all for the want of a {s}.\n", .{words[0]})
        );
    }
    return result.toOwnedSlice(allocator); 
}
