class NucleotideCount {

    static initial = 'ACTG'.toList().collectEntries { [it, 0] }
    
    static count(strand) {
        strand.inject(initial) { acc, e ->
            def old = acc[e]
            if (old == null) throw new Exception()
            acc + [(e): old + 1]
        }
    }
}