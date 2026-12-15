BEGIN {
    LOOKUP["black"] = 0
    LOOKUP["brown"] = 1
    LOOKUP["red"] = 2
    LOOKUP["orange"] = 3
    LOOKUP["yellow"] = 4
    LOOKUP["green"] = 5
    LOOKUP["blue"] = 6
    LOOKUP["violet"] = 7
    LOOKUP["grey"] = 8
    LOOKUP["white"] = 9
}
{
    if (!($1 in LOOKUP && $2 in LOOKUP)) {
        print "invalid color"
        exit 1
    }
    print 10 * LOOKUP[$1] + LOOKUP[$2]
}
