class PerfectNumbers {

    static int aliquotSum(int num) {
        int result = 0
        for (int i = 1; i < num; ++i) if (num % i == 0) result += i
        result
    }

    static Classification classify(int num) {
        if (num < 1) throw new ArithmeticException()
        switch(aliquotSum(num)) {
            case {num < it}: Classification.ABUNDANT; break
            case {num > it}: Classification.DEFICIENT; break
            default: Classification.PERFECT
        }
    }
}