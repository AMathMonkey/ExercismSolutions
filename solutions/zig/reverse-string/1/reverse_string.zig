const mem = @import("std").mem;

/// Writes a reversed copy of `s` to `buffer`.
pub fn reverse(buffer: []u8, s: []const u8) []u8 {
    mem.copyForwards(u8, buffer, s);
    mem.reverse(u8, buffer);
    return buffer;
}
