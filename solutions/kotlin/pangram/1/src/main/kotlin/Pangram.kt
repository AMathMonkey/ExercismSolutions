object Pangram {

    fun isPangram(input: String): Boolean =
        input.filter{it.isLetter()}.map{it.toLowerCase()}.toSet().size == 26
}
