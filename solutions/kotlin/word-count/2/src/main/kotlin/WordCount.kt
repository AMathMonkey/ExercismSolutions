object WordCount {
    fun phrase(phrase: String): Map<String, Int> = 
        phrase.toLowerCase().split(Regex("[^a-zA-Z0-9']"))
            .map {it.trim().trim('\'')}
            .filter {it.isNotBlank()}
            .groupingBy {it}
            .eachCount()
}
