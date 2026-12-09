const std = @import("std");
const mem = std.mem;
const ascii = std.ascii;

/// Returns the counts of the words in `s`.
/// Caller owns the returned memory.
pub fn countWords(allocator: mem.Allocator, s: []const u8) !std.StringHashMap(u32) {
    var result = std.StringHashMap(u32).init(allocator);
    var wordsIterator = mem.splitAny(u8, s, &(ascii.whitespace ++ [_]u8{','}));
    while (wordsIterator.next()) |word| {
        const left_bound = for (0..word.len) |i| {
            if (ascii.isAlphanumeric(word[i])) break i;
        } else continue;
        const right_bound = for (0..word.len) |i| {
            const j = word.len - 1 - i;
            if (ascii.isAlphanumeric(word[j])) break j;
        } else continue;
        var trimmed = try allocator.alloc(u8, right_bound + 1 - left_bound);
        for (left_bound .. right_bound + 1, 0..) |i, j| trimmed[j] = ascii.toLower(word[i]);
        if (result.get(trimmed)) |i| {
            try result.put(trimmed, i + 1);
            allocator.free(trimmed);
        }
        else try result.put(trimmed, 1);
    }
    return result;
}
