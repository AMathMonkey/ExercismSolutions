const unicode = @import("std").unicode;

/// Writes a reversed copy of `s` to `buffer`.
pub fn reverse(buffer: []u8, s: []const u8) []u8 {
    var i = s.len;
    var it = (unicode.Utf8View.init(s) catch unreachable).iterator();
    while (it.nextCodepointSlice()) |slice| {
        i -= slice.len;
        for (slice, 0..) |c, offset| buffer[i + offset] = c;
    }
    return buffer[0..s.len];
}
