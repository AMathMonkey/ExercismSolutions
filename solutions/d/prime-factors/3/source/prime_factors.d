module prime_factors;

pure int[] factors(long value) {
    import std.range : iota;
    int[] result = [];
    while (value > 1) {
        foreach (i; iota(2, value + 1)) {
            if (value % i == 0) {
                value /= i;
                result ~= cast(int)i;
                break;
            }
        }
    }
    return result;
}

unittest {
    immutable int allTestsEnabled = 0;

    // No factors
    assert(factors(1) == []);

    static if (allTestsEnabled) {
        // Prime number
        assert(factors(2) == [2]);

        // Square of a prime
        assert(factors(9) == [3, 3]);

        // Cube of a prime
        assert(factors(8) == [2, 2, 2]);

        // Product of primes and non-primes
        assert(factors(12) == [2, 2, 3]);

        // Product of primes
        assert(factors(901_255) == [5, 17, 23, 461]);

        // Factors include a large prime
        assert(factors(93_819_012_551) == [11, 9539, 894_119]);
    }
}
