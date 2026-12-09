const unicode = @import("std").unicode;

pub fn truncate(phrase: []const u8) []const u8 {
    var res: usize = 0;
    var bytes: usize = 0;
    var iter = (unicode.Utf8View.init(phrase) catch unreachable).iterator();
    while (iter.nextCodepointSlice()) |s| {
        res += 1;
        bytes += s.len;
        if (res == 5) return phrase[0..bytes];
    }
    return phrase;
}
