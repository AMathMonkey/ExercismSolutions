class NthPrime {

    static boolean isPrime(x) {
        def range = 2 .. (Math.sqrt(x) as int)
        range.reverse || range.every {n -> x % n != 0}
    }

    static nth(int n) {
        if (n <= 0) throw new ArithmeticException('n must be a positive integer')
        def count = 0
        for (i in 2 .. Double.POSITIVE_INFINITY) {
            if (isPrime(i)) {
                ++count
                if (count == n) return i
            }
        }
    }

}