const std = @import("std");
const ascii = std.ascii;
const math = std.math;

pub const SeriesError = error {
    InvalidCharacter,
    NegativeSpan,
    InsufficientDigits,
};

pub fn largestProduct(digits: []const u8, span: i32) SeriesError!u64 {
    if (span > digits.len) return SeriesError.InsufficientDigits;
    if (span < 0) return SeriesError.NegativeSpan;
    for (digits) |c| if (!ascii.isDigit(c)) return SeriesError.InvalidCharacter;
    var max: u32 = 0;
    const span1 = math.cast(usize, span).?;
    for (0 .. digits.len - span1 + 1) |i| {
        var prod: u32 = 1;
        for (i .. i + span1) |j| prod *= digits[j] - '0';
        if (prod > max) max = prod;
    }
    return max;
}
