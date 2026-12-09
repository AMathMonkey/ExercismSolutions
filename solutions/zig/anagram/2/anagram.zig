const std = @import("std");
const mem = std.mem;

/// Returns the set of strings in `candidates` that are anagrams of `word`.
/// Caller owns the returned memory.
pub fn detectAnagrams(
    allocator: mem.Allocator,
    word: []const u8,
    candidates: []const []const u8,
) !std.BufSet {
    var result = std.BufSet.init(allocator);
    errdefer result.deinit();
    const word_lower = try std.ascii.allocLowerString(allocator, word);
    defer allocator.free(word_lower);
    const word_sorted = try allocator.dupe(u8, word_lower);
    defer allocator.free(word_sorted);
    mem.sort(u8, word_sorted, {}, std.sort.asc(u8));
    for (candidates) |cword| {
        const cword1 = try std.ascii.allocLowerString(allocator, cword);
        defer allocator.free(cword1);
        if (!mem.eql(u8, word_lower, cword1)) {
            mem.sort(u8, cword1, {}, std.sort.asc(u8));
            if (mem.eql(u8, cword1, word_sorted)) try result.insert(cword);
        }
    }
    return result; 
}
