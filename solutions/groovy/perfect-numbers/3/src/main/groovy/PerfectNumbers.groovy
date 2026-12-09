class PerfectNumbers {

    static int aliquotSum(int num) {
        if (num < 1) throw new ArithmeticException()
        HashSet factors = []
        (1..Math.sqrt(num)).each {if (num % it == 0) factors.addAll(it, num.intdiv(it))}
        (factors - num).sum(0)
    }

    static Classification classify(int num) {
        switch(num <=> aliquotSum(num)) {
            case -1: Classification.ABUNDANT; break
            case 1: Classification.DEFICIENT; break
            default: Classification.PERFECT
        }
    }
}