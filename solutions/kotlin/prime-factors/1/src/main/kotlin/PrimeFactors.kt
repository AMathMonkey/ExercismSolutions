object PrimeFactorCalculator {

    fun primeFactors(int: Int): List<Int> =
        primeFactors(int.toLong()).map(Long::toInt)

    fun primeFactors(long: Long): List<Long> = buildList {
        var n = long
        while (n > 1) {
            for (i in 2 .. n) {
                if (n % i == 0L) {
                    n /= i
                    add(i)
                    break
                }
            }
        }
    }
}
