const std = @import("std");
const fmt = std.fmt;
const ascii = std.ascii;

pub fn isValidIsbn10(s: []const u8) bool {
    var counted: usize = 0;
    var checksum: usize = 0;
    for (s) |c| {
        if (ascii.isDigit(c) or counted == 9 and c == 'X') {
            checksum += if (c == 'X') 10 else (fmt.charToDigit(c, 10) catch unreachable) * (10 - counted);
            counted += 1;
        } else if (c != '-') return false;
    }
    return counted == 10 and checksum % 11 == 0;
}
