const std = @import("std");
const mem = std.mem;

pub fn factors(allocator: mem.Allocator, value: u64) mem.Allocator.Error![]u64 {
    var result = std.ArrayList(u64).init(allocator);
    var n = value;
    var i: u64 = 2;
    while (i * i <= n) : (i += 1)
        while (n % i == 0) {
            n /= i;
            try result.append(i);
        };
    if (n > 1) try result.append(n);
    return result.toOwnedSlice();
}
