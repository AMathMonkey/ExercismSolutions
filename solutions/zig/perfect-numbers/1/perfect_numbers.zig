const math = @import("std").math;

pub const Classification = enum {
    deficient,
    perfect,
    abundant,
};

fn aliquotSum(n: u64) u64 {
    var sum: u64 = 0;
    for (1 .. math.sqrt(n) + 1) |i| {
        if (n % i == 0) {
            const otherFactor = n / i;
            if (i != n) sum += i;
            if (otherFactor != i and i != 1) sum += otherFactor;
        }
    }
    return sum;
}

/// Asserts that `n` is nonzero.
pub fn classify(n: u64) Classification {
    const s = aliquotSum(n);
    return 
      if (s == n) .perfect
      else if (s > n) .abundant
      else .deficient;
}
