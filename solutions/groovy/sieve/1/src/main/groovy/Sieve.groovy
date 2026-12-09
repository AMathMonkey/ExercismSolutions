class Sieve {

    static primes(int limit) {
        if (limit < 2) return []
        BitSet marked = []
        for (i in 2 .. limit) {
            if (marked.get(i)) continue
            def range = (i * 2 .. limit).by(i) 
            if (!range.reverse) range.each(marked.&set)
        }
        (2 .. limit).findAll {!marked.get(it)}
    }

}
