const std = @import("std");
const mem = std.mem;

pub const Item = struct {
    weight: usize,
    value: usize,
    
    pub fn init(weight: usize, value: usize) Item {
        return Item {
            .weight = weight,
            .value = value,
        };
    }
};

pub fn maximumValue(allocator: mem.Allocator, maximumWeight: usize, items: []const Item) !usize {
    _ = allocator;
    return helper(0, maximumWeight, 0, 0, items);
}

fn helper(currWeight: usize, maxWeight: usize, currValue: usize, i: usize, items: []const Item) usize {
    if (currWeight > maxWeight) return 0;
    if (i == items.len) return currValue;
    return @max(
        helper(currWeight + items[i].weight, maxWeight, currValue + items[i].value, i + 1, items), 
        helper(currWeight, maxWeight, currValue, i + 1, items));    
}
