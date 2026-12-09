END {
    add("AEIOULNRST", 1)
    add("DG", 2)
    add("BCMP", 3)
    add("FHVWY", 4)
    add("K", 5)
    add("JX", 8)
    add("QZ", 10)

    len = length($0)
    s = toupper($0)
    result = 0
    for (i = 1; i <= len; ++i) result += mappings[substr(s, i, 1)]
    print s "," result
}

function add(string, value, _len) {
    _len = length(string)
    for (i = 1; i <= _len; ++i) mappings[substr(string, i, 1)] = value
}