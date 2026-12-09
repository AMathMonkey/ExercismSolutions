class PascalsTriangle {
    
    static rows(count) {
        def prev = null
        def result = []
        count.times {
            prev = !prev ? [1] : [[0, *prev], [*prev, 0]].transpose()*.sum()
            result << prev
        }
        result
    }
}
