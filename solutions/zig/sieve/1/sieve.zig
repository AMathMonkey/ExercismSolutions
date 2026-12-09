const max_limit = 10000;

fn trueIndices(bools: []bool, out: []u32) []u32 {
    var buf_ptr: usize = 0;
    for (0..bools.len) |i| if (bools[i]) {
        out[buf_ptr] = @intCast(i);
        buf_ptr += 1;
    };
    return out[0..buf_ptr];
}

pub fn primes(buffer: []u32, limit: u32) []u32 {
    var is_prime_backing_arr: [max_limit + 1]bool = undefined;
    var is_prime = is_prime_backing_arr[0..limit + 1];
    for (0..is_prime.len) |i| is_prime[i] = true;
    is_prime[0] = false;
    is_prime[1] = false;
    var prime: u32 = 2;
    while (prime <= limit) {
        var multiple = prime * 2;
        while (multiple <= limit) : (multiple += prime) is_prime[multiple] = false;
        prime += 1;
        while (prime <= limit and !is_prime[prime]) prime += 1;
    }
    return trueIndices(is_prime, buffer);
}
