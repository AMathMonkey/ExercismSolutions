class LargestSeriesProduct {
    static largestProduct(digits, span) {
        try {
            digits = digits.collect {it as int}
        } catch (NumberFormatException e) {
            throw new IllegalArgumentException("digits input must only contain digits")
        }
        if (span < 0) 
            throw new IllegalArgumentException("span must not be negative")
        if (span > digits.size())
            throw new IllegalArgumentException("span must be smaller than string length")
        (0 .. digits.size() - span).collect {
            digits[it ..< it + span].inject(1) {acc, x -> acc * x}
        }.max() ?: 0
    }
}