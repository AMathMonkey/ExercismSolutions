class CollatzCalculator {

    int computeStepCount(int n) {
        if (n < 1) throw new IllegalArgumentException("Only positive integers are allowed");
        int result = 0;
        while (n > 1) {
            n = (n % 2 == 0) ? n / 2 : 3 * n + 1;
            ++result;
        }
        return result;
    }

}
