const unicode = @import("std").unicode;

pub fn truncate(phrase: []const u8) []const u8 {
    var iter = (unicode.Utf8View.init(phrase) catch unreachable).iterator();
    return iter.peek(5);
}
