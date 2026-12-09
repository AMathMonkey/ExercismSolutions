class ScrabbleScore {

    static mappings = [:]
    static {
        'aeioulnrst'.each {mappings[it] = 1}
        'dg'.each {mappings[it] = 2}
        'bcmp'.each {mappings[it] = 3}
        'fhvwy'.each {mappings[it] = 4}
        mappings.k = 5
        'jx'.each {mappings[it] = 8}
        'qz'.each {mappings[it] = 10}
    }
    
    static scoreWord(String word) {
        word.toLowerCase().inject(0){acc, c -> acc + mappings[c]}
    }

}
