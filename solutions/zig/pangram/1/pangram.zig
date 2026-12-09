const std = @import("std");
const ascii = std.ascii;
const LetterSet = std.bit_set.IntegerBitSet(26);

pub fn isPangram(str: []const u8) bool {
    var letterSet = LetterSet.initEmpty();
    for (str) |c| {
        if (ascii.isAlphabetic(c)) letterSet.set(ascii.toLower(c) - 'a');
    }
    return letterSet.count() == letterSet.capacity();
}
