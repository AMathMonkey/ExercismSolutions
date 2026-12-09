object Raindrops {

    val mappings = listOf(
        3 to "Pling",
        5 to "Plang",
        7 to "Plong",
    )

    fun convert(n: Int): String = buildString {
        for ((num, s) in mappings) if (n % num == 0) append(s)
    }.let {
        if (it.isEmpty()) n.toString()
        else it
    }
}
