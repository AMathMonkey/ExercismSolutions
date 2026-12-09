class PerfectNumbers {

    static int aliquotSum(int num) {
        int result = 0
        for (int i = 1; i < num; ++i) if (num % i == 0) result += i
        result
    }

    static Classification classify(int num) {
        if (num < 1) throw new ArithmeticException()
        switch(num <=> aliquotSum(num)) {
            case -1: Classification.ABUNDANT; break
            case 1: Classification.DEFICIENT; break
            default: Classification.PERFECT
        }
    }
}