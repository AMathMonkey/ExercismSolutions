object CollatzCalculator {
    fun computeStepCount(start: Int): Int {
        require(start >= 1) {"start must be a positive integer"}
        var n = start
        var res = 0
        while (n > 1) {
            n = if (n % 2 == 0) n / 2 else 3 * n + 1
            res += 1
        }
        return res
    }
}
