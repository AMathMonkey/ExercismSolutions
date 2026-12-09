object Isogram {

    fun isIsogram(input: String): Boolean {
        val normalized = input.filter(Char::isLetter).map(Char::toLowerCase)
        return normalized.toSet().size == normalized.size
    }
}
