class Series(digitsStr: String) {
    val digits: List<Int>

    init {
        try {
            digits = digitsStr.map(Char::digitToInt).toList()
        } catch (e: Exception) {
            throw IllegalArgumentException(e)
        }
    }
    
    fun getLargestProduct(span: Int): Long {
        if (span > digits.size || span < 0) throw IllegalArgumentException()
        var max = 0L
        for (i in 0 .. digits.size - span) {
            val prod = digits.subList(i, i + span).fold(1L) {acc, it -> acc * it}
            if (prod > max) max = prod
        }
        return max
    }
}
