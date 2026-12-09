class ListOps {

    static append(list1, list2) {
        def result = []
        list1.each {result << it}
        list2.each {result << it}
        result
    }

    static concatenate(lists) {
        def result = []
        lists.each {list -> list.each {result << it}}
        result
    }

    static filter(list, fn) {
        def result = []
        list.each {if (fn(it)) result << it}
        result
    }

    static length(list) {
        def result = 0
        list.each {++result}
        result
    }

    static map(list, fn) {
        def result = []
        list.each {result << fn(it)}
        result
    }

    static foldl(list, fn, initial) {
        def result = initial
        list.each {result = fn(result, it)}
        result
    }

    static foldr(list, fn, initial) {
        def result = initial
        for (int i = length(list) - 1; i >= 0; --i) result = fn(result, list[i])
        result
    }

    static reverse(list) {
        def len = length(list)
        def result = new ArrayList(len)
        for (int i = len - 1; i >= 0; --i) result << list[i]
        result
    }

}
