class Isogram {
    static boolean isIsogram(String phrase) {
        def letters = phrase.toLowerCase().grep(~/\p{L}/)
        letters.size() == letters.unique().size()
    }
}