func append<T>(_ list1: [T], _ list2: [T]) -> [T] {
    var result = [T]()
    for i in list1 { result.append(i) }
    for i in list2 { result.append(i) }
    return result
}

func concat<T>(_ lists: [T]...) -> [T] {
    var result = [T]()
    for list in lists {
        for i in list { result.append(i) }
    }
    return result
}

func length<T>(_ list: [T]) -> Int {
    var result = 0
    for _ in list { result += 1 }
    return result
}

func reverse<T>(_ list: [T]) -> [T] {
    var result = [T]()
    var i = length(list) - 1
    while i >= 0 {
        result.append(list[i])
        i -= 1
    }
    return result
}

func map<T>(_ list: [T], _ f: (T) -> T) -> [T] {
    var result = [T]()
    for i in list { result.append(f(i)) }
    return result
}

func filter<T>(_ list: [T], _ f: (T) -> Bool) -> [T] {
    var result = [T]()
    for i in list {
        if f(i) { result.append(i) }
    }
    return result
}

func foldLeft<T>(_ list: [T], accumulated: T, combine: (T, T) -> T) -> T {
    var result = accumulated
    for i in list {
        result = combine(result, i)
    }
    return result
}

func foldRight<T>(_ list: [T], accumulated: T, combine: (T, T) -> T) -> T {
    return foldLeft(reverse(list), accumulated: accumulated, combine: { combine($1, $0) })
}
