# These variables are initialized on the command line (using '-v'):
# - len

{
    inputLen = length($0)
    if (inputLen == 0) {
        print "series cannot be empty"
        exit 1
    }
    if (len > inputLen || len <= 0) {
        print "invalid length"
        exit 1
    }
    res = ""
    for (i = 1; i <= inputLen - len + 1; ++i) {
        toConcat = substr($0, i, len)
        res = length(res) ? res " " toConcat : toConcat
    }
    print res
}
