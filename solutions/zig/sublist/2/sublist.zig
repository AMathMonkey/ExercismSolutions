const std = @import("std");

pub const Relation = enum {
    equal,
    sublist,
    superlist,
    unequal,
};

pub fn compare(list_one: []const i32, list_two: []const i32) Relation {
    const superlist = list_two.len < list_one.len;
    var shorter = list_one;
    var longer = list_two;
    if (superlist) {
        shorter = list_two;
        longer = list_one;
    }
    for (0 .. longer.len - shorter.len + 1) |start| {
        if (std.mem.eql(i32, shorter, longer[start .. start + shorter.len])) return
            if (list_one.len == list_two.len) .equal 
            else if (superlist) .superlist 
            else .sublist;
    }
    return .unequal;
}
