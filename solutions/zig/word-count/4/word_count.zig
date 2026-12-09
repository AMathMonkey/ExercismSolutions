const std = @import("std");
const mem = std.mem;
const ascii = std.ascii;

fn processWord(allocator: mem.Allocator, hash_map: *std.StringHashMap(u32), word: []const u8) !void {
    const left_bound = for (0..word.len) |i| {
        if (ascii.isAlphanumeric(word[i])) break i;
    } else return;
    const right_bound = for (0..word.len) |i| {
        const j = word.len - 1 - i;
        if (ascii.isAlphanumeric(word[j])) break j;
    } else return;
    const trimmed = try ascii.allocLowerString(allocator, word[left_bound..right_bound + 1]);
    errdefer allocator.free(trimmed);
    if (hash_map.get(trimmed)) |i| {
        try hash_map.put(trimmed, i + 1); // Pointer to key is not updated
        allocator.free(trimmed); // Key was already present, free this dup allocation
    } else try hash_map.put(trimmed, 1);
}

/// Returns the counts of the words in `s`.
/// Caller owns the returned memory.
pub fn countWords(allocator: mem.Allocator, s: []const u8) !std.StringHashMap(u32) {
    var result = std.StringHashMap(u32).init(allocator);
    errdefer {
        var iter = result.keyIterator();
        while (iter.next()) |key_ptr| allocator.free(key_ptr.*);
        result.deinit();
    }
    var wordsIterator = mem.splitAny(u8, s, &(ascii.whitespace ++ [_]u8{','}));
    while (wordsIterator.next()) |word| try processWord(allocator, &result, word);
    return result;
}
