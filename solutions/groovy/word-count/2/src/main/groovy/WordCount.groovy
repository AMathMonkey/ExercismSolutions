@groovy.transform.TupleConstructor
class WordCount {
    String sentence

    def countWords() {
        (sentence.toLowerCase() =~ /\w(?:'?\w)*/)
            .findAll()
            .countBy {it}
    }
}