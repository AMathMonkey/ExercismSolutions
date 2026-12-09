class Grains {

    static validRange = 1..64
    
    static square(num) {
        if (num !in validRange) throw new ArithmeticException()
        2 ** (num - 1)
    }

    static total() {
        validRange.sum(this.&square)
    }
}
