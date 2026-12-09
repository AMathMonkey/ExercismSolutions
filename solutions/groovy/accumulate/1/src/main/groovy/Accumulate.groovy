class Accumulate {

    static accumulate(Collection collection, Closure func) {
        def result = new ArrayList(collection.size)
        collection.eachWithIndex {e, i -> result[i] = func(e)}
        result
    }

}