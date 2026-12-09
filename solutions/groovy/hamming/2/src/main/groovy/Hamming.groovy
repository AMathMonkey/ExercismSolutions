class Hamming {

    def distance(strand1, strand2) {
        def len = strand1.length()
        if (len != strand2.length()) throw new ArithmeticException()
        (0 ..< len).count{ strand1[it] != strand2[it] }
    }

}