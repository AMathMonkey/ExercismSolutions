class CollatzConjecture {

    static int steps(int number) {
        if (number <= 0) throw new ArithmeticException()
        int step = 0
        while (number != 1) {
            number = number % 2 == 0 ? number / 2 : number * 3 + 1
            ++step
        }
        step
    }
}