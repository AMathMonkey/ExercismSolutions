const fmt = @import("std").fmt;

fn ensureValid(s: []const u8) bool {
    var digits: usize = 0;
    for (s) |c| {
        if (!(c >= '0' and c <= '9')) {
            if (c != ' ') return false;
        } else digits += 1;
    }
    return digits > 1;
}

fn processDigit(c: u8, double: bool) error{InvalidCharacter}!usize {
    const d: usize = try fmt.charToDigit(c, 10);
    if (double) {
        const d2 = d * 2;
        return if (d2 > 9) d2 - 9 else d2;
    } 
    return d;
}

pub fn isValid(s: []const u8) bool {
    if (!ensureValid(s)) return false;
    var sum: usize = 0;
    var double = false;
    for (0 .. s.len) |i| {
        const c = s[s.len - 1 - i];
        sum += processDigit(c, double) catch continue;
        double = !double;
    }
    return sum % 10 == 0;
}
