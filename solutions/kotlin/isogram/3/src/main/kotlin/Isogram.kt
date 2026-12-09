object Isogram {

    fun isIsogram(input: String): Boolean =
        input.filter(Char::isLetter).map(Char::toLowerCase).let {
            it.size == it.toSet().size
        }
}
