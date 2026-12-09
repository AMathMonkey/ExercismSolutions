const std = @import("std");
const sort = std.sort;
const mem = std.mem;

pub const Category = enum {
    ones,
    twos,
    threes,
    fours,
    fives,
    sixes,
    full_house,
    four_of_a_kind,
    little_straight,
    big_straight,
    choice,
    yacht,
};

pub fn score(dice_unsorted: [5]u3, category: Category) u32 {
    var dice: [5]u3 = undefined;
    mem.copy(u3, &dice, &dice_unsorted);
    mem.sort(u3, &dice, {}, sort.asc(u3));
    switch (category) {
        .ones, .twos, .threes, .fours, .fives, .sixes => {
            const val = @as(u3, @truncate(@intFromEnum(category))) + 1;
            return @truncate(val * mem.count(u3, &dice, &[_]u3{val}));
        },
        .yacht => return if (mem.containsAtLeast(u3, &dice, 5, &[_]u3{dice[0]})) 50 else 0,
        .full_house, .four_of_a_kind => {
            const low = mem.count(u3, &dice, &[_]u3{dice[0]});
            const high = mem.count(u3, &dice, &[_]u3{dice[4]});
            return switch (category) {
                .full_house => 
                      if (low == 2 and high == 3 or low == 3 and high == 2) 
                          @truncate(low * dice[0] + high * dice[4])
                          else 0,
                .four_of_a_kind => 
                    if (low >= 4) 4 * @as(u32, dice[0])
                    else if (high >= 4) 4 * @as(u32, dice[4])
                    else 0,
                else => unreachable,
            };
        },
        .little_straight, .big_straight => {
            const target = switch (category) {
                .little_straight => [_]u3{1, 2, 3, 4, 5},
                .big_straight => [_]u3{2, 3, 4, 5, 6},
                else => unreachable,
            };
            return if (mem.eql(u3, &dice, &target)) 30 else 0;
        },
        .choice => {
            var result: u32 = 0;
            for (dice) |d| result += d;
            return result;
        }
    }
}
