const std = @import("std");

pub fn modifier(score: u8) i8 {
    return @truncate(@divFloor(@as(i16, score) - 10, 2));
}

pub fn ability(random: std.Random) u8 {
    var sum: u8 = 0;
    var min: u8 = std.math.maxInt(u8);
    for (0..4) |_| {
        const roll = random.intRangeAtMost(u8, 1, 6);
        if (roll < min) min = roll;
        sum += roll;
    }
    return sum - min;
}

pub const Character = struct {
    strength: u8,
    dexterity: u8,
    constitution: u8,
    intelligence: u8,
    wisdom: u8,
    charisma: u8,
    hitpoints: u8,

    pub fn init(random: std.Random) Character {
        const constitution = ability(random);
        return Character {
            .strength = ability(random),
            .dexterity = ability(random),
            .constitution = constitution,
            .intelligence = ability(random),
            .wisdom = ability(random),
            .charisma = ability(random),
            .hitpoints = @intCast(10 + modifier(constitution)),
        };
    }
};
