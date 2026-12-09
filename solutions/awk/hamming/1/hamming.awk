NR == 1 {a = $0}
NR == 2 {b = $0}
END {
    len = length(a)
    if (len != length(b)) {
        print "strands must be of equal length"
        exit 1
    }
    result = 0
    for (i = 1; i <= len; ++i) {
        if (substr(a, i, 1) != substr(b, i, 1)) ++result
    }
    print result
}
