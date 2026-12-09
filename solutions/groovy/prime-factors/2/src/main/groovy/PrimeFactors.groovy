class PrimeFactors {

    static factors(value) {
        List result = []
        for (def i = 2; value > 1; ++i) {
            while (value > 1 && value % i == 0) {
                result << i
                value = value.intdiv(i)
            }
        }
        return result
    }
}