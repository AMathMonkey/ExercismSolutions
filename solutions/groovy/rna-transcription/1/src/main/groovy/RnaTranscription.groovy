class RnaTranscription {

    static mappings = [
        G: 'C',
        C: 'G',
        T: 'A',
        A: 'U',
    ]

    static String toRna(String strand) {
        strand.collect{mappings[it]}.join()
    }
}
