class NaturalNumber {
    private Classification classification;
    
    NaturalNumber(int number) {
        if (number < 1) throw new IllegalArgumentException("You must supply a natural number (positive integer)");
        int sum = aliquotSum(number);
        classification = 
            number < sum ? Classification.ABUNDANT :
            number > sum ? Classification.DEFICIENT :
            Classification.PERFECT;
    }

    private static int aliquotSum(int number) {
        int limit = number / 2;
        int sum = 0;
        for (int i = 1; i <= limit; ++i)
            if (number % i == 0) sum += i;
        return sum;
    }

    Classification getClassification() {
        return classification;
    }
}
