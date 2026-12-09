const std = @import("std");
const mem = std.mem;
const ascii = std.ascii;

pub fn abbreviate(allocator: mem.Allocator, words: []const u8) mem.Allocator.Error![]u8 {
    var result = std.ArrayList(u8).init(allocator);
    for (0..words.len) |i| {
        if (!ascii.isAlphabetic(words[i])) continue;
        if (i == 0) try result.append(words[i])
        else {
            const prev = words[i - 1];
            if (prev != '\'' and !ascii.isAlphabetic(prev)) 
              try result.append(ascii.toUpper(words[i]));
        }
    }
    return result.toOwnedSlice();
}
