const std = @import("std");
const ascii = std.ascii;
const fmt = std.fmt;

fn processDigit(c: u8, double: bool) usize {
    const d: usize = fmt.charToDigit(c, 10) catch unreachable;
    if (double) {
        const d2 = d * 2;
        return if (d2 > 9) d2 - 9 else d2;
    } 
    return d;
}

pub fn isValid(s: []const u8) bool {
    var sum: usize = 0;
    var digits: usize = 0;
    var double = false;
    var i = s.len;
    return while (i > 0) {
        i -= 1;
        const c = s[i];
        if (!ascii.isDigit(c)) {
            if (c != ' ') return false;
            continue;
        }
        digits += 1;
        sum += processDigit(c, double);
        double = !double;
    } else digits > 1 and sum % 10 == 0;
}
