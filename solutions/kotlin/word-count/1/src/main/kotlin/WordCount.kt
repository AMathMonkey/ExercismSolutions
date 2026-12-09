object WordCount {

    fun phrase(phrase: String): Map<String, Int> = buildMap {
        for (word in phrase.toLowerCase().split(Regex("[^a-zA-Z0-9']"))) {
            word.trim().trim('\'').let {
                if (it.isNotBlank()) put(it, getOrElse(it, {0}) + 1)    
            }
        }
    }
}
