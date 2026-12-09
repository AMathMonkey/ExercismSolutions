object Acronym {
    fun generate(phrase: String): String = buildString {
        for (word in phrase.split(' ', '-')) {
            word.find {it.isLetter()}?.let {
                append(it.toUpperCase())
            }
        }
    }
}
