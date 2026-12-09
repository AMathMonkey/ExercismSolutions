const std = @import("std");
const EnumSet = std.EnumSet;

pub const Allergen = enum {
    eggs,
    peanuts,
    shellfish,
    strawberries,
    tomatoes,
    chocolate,
    pollen,
    cats,
};

pub fn isAllergicTo(score: u8, allergen: Allergen) bool {
    return score >> @intFromEnum(allergen) & 1 == 1;
}

pub fn initAllergenSet(score: usize) EnumSet(Allergen) {
    var result = EnumSet(Allergen).initEmpty();
    for (std.enums.values(Allergen)) |a| 
        if (isAllergicTo(@truncate(score), a)) result.insert(a);
    return result;
}
