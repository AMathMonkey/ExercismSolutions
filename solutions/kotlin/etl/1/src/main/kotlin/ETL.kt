object ETL {
    fun transform(source: Map<Int, Collection<Char>>): Map<Char, Int> {
        val result = mutableMapOf<Char, Int>()
        for ((i, list) in source) {
            for (c in list) result[c.toLowerCase()] = i
        }
        return result
    }
}
