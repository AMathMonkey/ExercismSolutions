class DifferenceOfSquares {

    final int num

    DifferenceOfSquares(num) {
        this.num = num
    }

    def squareOfSum() {
        (num * (num + 1) / 2) ** 2
    }

    def sumOfSquares() {
        num * (num + 1) * (2 * num + 1) / 6
    }

    def difference() {
        squareOfSum() - sumOfSquares()
    }

}
