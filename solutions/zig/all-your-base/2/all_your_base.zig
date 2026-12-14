const std = @import("std");
const mem = std.mem;

pub const ConversionError = error {
    InvalidInputBase,
    InvalidOutputBase,
    InvalidDigit,
};

fn normalizeInput(digits: []const u32, base: u32) ConversionError!u32 {
    if (base <= 1) return error.InvalidInputBase;
    var normalized: u32 = 0;
    for (0..digits.len) |i| {
        const digit = digits[digits.len - 1 - i];
        if (digit < 0 or digit >= base) return error.InvalidDigit;
        normalized += digit * std.math.pow(u32, base, @as(u32, @truncate(i)));
    }
    return normalized;
}

fn numOfDigitsNeeded(n: u32, base: u32) ConversionError!u32 {
    if (base <= 1) return error.InvalidOutputBase;
    var base_power: u32 = 1;
    var i: u32 = 1;
    return while (base_power <= n) {
        base_power *= base; 
        i += 1;
    } else i - 1;
}

/// Converts `digits` from `input_base` to `output_base`, returning a slice of digits.
/// Caller owns the returned memory.
pub fn convert(
    allocator: mem.Allocator,
    digits: []const u32,
    input_base: u32,
    output_base: u32,
) (mem.Allocator.Error || ConversionError)![]u32 {
    var normalized = try normalizeInput(digits, input_base);
    const digits_needed = try numOfDigitsNeeded(normalized, output_base);
    var result: std.ArrayList(u32) = .empty;
    for (0..digits_needed) |i| {
        const factor = std.math.pow(u32, output_base, digits_needed - 1 - @as(u32, @truncate(i)));
        try result.append(allocator, @divFloor(normalized, factor));
        normalized = @rem(normalized, factor);
    }
    if (result.items.len == 0) try result.append(allocator, 0);
    return result.toOwnedSlice(allocator);
}
