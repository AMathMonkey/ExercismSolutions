object ETL {
    fun transform(source: Map<Int, Collection<Char>>): Map<Char, Int> =
        source.flatMap { e ->
            e.value.map {it.toLowerCase() to e.key}   
        }.toMap()
}
