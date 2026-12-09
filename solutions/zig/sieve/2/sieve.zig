const std = @import("std");

pub fn primes(buffer: []u32, comptime limit: u32) []u32 {
    var is_prime = std.StaticBitSet(limit + 1).initFull();
    is_prime.unset(0);
    is_prime.unset(1);
    var prime: u32 = 2;
    while (prime <= limit) {
        var multiple = prime * 2;
        while (multiple <= limit) : (multiple += prime) is_prime.unset(multiple);
        prime += 1;
        while (prime <= limit and !is_prime.isSet(prime)) prime += 1;
    }
    var buf_ptr: usize = 0;
    var it = is_prime.iterator(.{});
    while (it.next()) |set_i| {
        buffer[buf_ptr] = @intCast(set_i);
        buf_ptr += 1;
    }
    return buffer[0..buf_ptr];
}
