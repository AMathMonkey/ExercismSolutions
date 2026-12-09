class LargestSeriesProductCalculator {
    private final String n;
    private final int len;
    
    LargestSeriesProductCalculator(String inputNumber) {
        n = inputNumber;
        len = n.length();
        if (!inputNumber.chars().allMatch(Character::isDigit)) 
            throw new IllegalArgumentException("String to search may only contain digits.");
    }

    long calculateLargestProductForSeriesLength(int numberOfDigits) {
        if (numberOfDigits < 0) 
            throw new IllegalArgumentException("Series length must be non-negative.");
        if (numberOfDigits > len) 
            throw new IllegalArgumentException("Series length must be less than or equal to the length of the string to search.");
        long max = 0;
        for (int i = 0; i <= len - numberOfDigits; ++i) {
            long prod = digitProduct(i, i + numberOfDigits);
            if (prod > max) max = prod;
        }
        return max;
    }

    private long digitProduct(int start, int end) {
        long result = 1;
        for (char c : n.substring(start, end).toCharArray()) result *= c - '0';
        return result;
    }
    
}
