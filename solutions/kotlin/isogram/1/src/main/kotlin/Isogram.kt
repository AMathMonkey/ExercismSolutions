object Isogram {

    fun isIsogram(input: String): Boolean {
        val set = mutableSetOf<Char>()
        for (c in input) {
            if (!c.isLetter()) continue
            c.toLowerCase().let {
                if (it in set) return false
                set.add(it)
            }
        }
        return true
    }
}
