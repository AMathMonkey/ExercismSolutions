const std = @import("std");
const ascii = std.ascii;
const LetterSet = std.bit_set.IntegerBitSet(26);

pub fn isIsogram(str: []const u8) bool {
    var letterSet = LetterSet.initEmpty();
    for (str) |c| {
        if (!ascii.isAlphabetic(c)) continue;
        const c1 = ascii.toLower(c) - 'a';
        if (letterSet.isSet(c1)) return false;
        letterSet.set(c1);
    }
    return true;
}
