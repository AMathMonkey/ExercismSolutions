class NucleotideCount {

    static valid = 'ACTG'.toSet()
    
    static count(strand) {
        def result = valid.collectEntries { [it, 0] }
        strand.each {
            if (it !in valid) throw new Exception()
            ++result[it]
        }
        result
    }
}