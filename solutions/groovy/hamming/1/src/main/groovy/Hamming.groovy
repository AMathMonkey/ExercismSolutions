class Hamming {

    def distance(strand1, strand2) {
        def len = strand1.length()
        if (len != strand2.length()) throw new ArithmeticException()
        def result = 0
        len.times {
            if (strand1[it] != strand2[it]) ++result
        }
        result
    }

}