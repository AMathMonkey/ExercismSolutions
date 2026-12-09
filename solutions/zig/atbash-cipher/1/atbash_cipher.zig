const std = @import("std");
const mem = std.mem;
const CharList = std.ArrayList(u8);
const ascii = std.ascii;

fn normalize(allocator: mem.Allocator, s: []const u8) mem.Allocator.Error![]u8 {
    var result = CharList.init(allocator);
    for (s) |c| if (ascii.isAlphanumeric(c)) try result.append(ascii.toLower(c));
    return result.toOwnedSlice();
}

fn encodeLowerLetter(c: u8) u8 {
    return 'a' + 25 - (c - 'a');
}

/// Encodes `s` using the Atbash cipher. Caller owns the returned memory.
pub fn encode(allocator: mem.Allocator, s: []const u8) mem.Allocator.Error![]u8 {
    var result = CharList.init(allocator);
    const normalized = try normalize(allocator, s);
    defer allocator.free(normalized);
    for (normalized, 1..) |c, i| {
        try result.append(if (ascii.isAlphabetic(c)) encodeLowerLetter(c) else c);
        if (i < normalized.len and i % 5 == 0) try result.append(' ');
    }
    return result.toOwnedSlice();
}

/// Decodes `s` using the Atbash cipher. Caller owns the returned memory.
pub fn decode(allocator: mem.Allocator, s: []const u8) mem.Allocator.Error![]u8 {
    var result = CharList.init(allocator);
    for (s) |c| if (ascii.isAlphanumeric(c))
        try result.append(if (ascii.isAlphabetic(c)) encodeLowerLetter(c) else c);
    return result.toOwnedSlice();
}
