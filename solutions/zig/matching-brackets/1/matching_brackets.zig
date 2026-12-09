const std = @import("std");
const mem = std.mem;
const CharList = std.ArrayList(u8);

fn isOpening(c: u8) bool {
    return c == '[' or c == '{' or c == '(';
}

fn mapper(closing: u8) ?u8 {
    return switch (closing) {
        '}' => '{',
        ']' => '[',
        ')' => '(',
        else => null,
    };
}

pub fn isBalanced(allocator: mem.Allocator, s: []const u8) !bool {
    var stack = CharList.init(allocator);
    defer stack.deinit();
    for (s) |c| {
        if (isOpening(c)) try stack.append(c)
        else if (mapper(c)) |c1| {
            if (stack.items.len == 0 or stack.pop() != c1) return false;
        }
    }
    return stack.items.len == 0;
}
