class Sieve {

    static primes(int limit) {
        def range = (2 .. limit)
        if (range.reverse) return []
        BitSet marked = []
        for (i in range) {
            if (marked.get(i)) continue 
            def stepRange = (i * 2 .. limit).by(i) 
            if (!stepRange.reverse) stepRange.each(marked.&set)
        }
        range.findAll {!marked.get(it)}
    }

}
