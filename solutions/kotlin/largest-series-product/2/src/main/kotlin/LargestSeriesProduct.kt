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
        require (span <= digits.size && span >= 0)
        return (0 .. digits.size - span).maxOf {
            digits.subList(it, it + span).fold(1L) {acc, d -> acc * d}
        }
    }
}
