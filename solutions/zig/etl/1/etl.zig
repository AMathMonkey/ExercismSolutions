const std = @import("std");
const mem = std.mem;
const ascii = std.ascii;

pub fn transform(allocator: mem.Allocator, legacy: std.AutoHashMap(i5, []const u8)) mem.Allocator.Error!std.AutoHashMap(u8, i5) {
    var res = std.AutoHashMap(u8, i5).init(allocator);
    var iter = legacy.iterator();
    while (iter.next()) |entry| {
        const i = entry.key_ptr.*;
        const letters = entry.value_ptr.*;
        for (letters) |c| {
            try res.put(ascii.toLower(c), i);
        }
    }
    return res;
}
