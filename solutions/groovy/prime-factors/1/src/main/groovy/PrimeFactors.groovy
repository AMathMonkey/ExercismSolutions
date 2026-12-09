class PrimeFactors {

    static factors(value) {
        List result = []
        for (def i = 2G; value > 1; ++i) {
            if (!i.isProbablePrime(5)) continue
            while (value > 1 && value % i == 0) {
                result << i
                value = value.intdiv(i)
            }
        }
        return result
    }
}