class PascalsTriangle {
    
    static rows(count) {
        def prev = null
        def result = []
        count.times {result << (prev = prev ? [[0, *prev], [*prev, 0]].transpose()*.sum() : [1])}
        result
    }
}
