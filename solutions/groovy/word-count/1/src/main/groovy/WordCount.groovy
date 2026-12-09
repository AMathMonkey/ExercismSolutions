class WordCount {

    String sentence

    WordCount(s) {
        sentence = s
    }

    def countWords() {
        (sentence.toLowerCase() =~ /\b[\p{L}\d']+\b/)
            .findAll()
            .inject([:]){acc, w -> acc + [(w): (acc[w] ?: 0) + 1]}
    }
}