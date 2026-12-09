const std = @import("std");
const mem = std.mem;
const CharList = std.ArrayList(u8);

pub fn toRna(allocator: mem.Allocator, dna: []const u8) mem.Allocator.Error![]const u8 {
    var result = CharList.init(allocator);
    for (dna) |c| try result.append(
        switch (c) {
            'G' => 'C',
            'C' => 'G',
            'T' => 'A',
            'A' => 'U',
            else => unreachable,
        }
    );
    return result.toOwnedSlice();
}
