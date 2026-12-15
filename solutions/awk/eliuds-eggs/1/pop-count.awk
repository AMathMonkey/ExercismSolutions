{
    res = 0
    while ($0 > 0) {
        res += $0 % 2
        $0 = int($0 / 2)
    }
    print res
}
