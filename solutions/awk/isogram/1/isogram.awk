{
    patsplit(tolower($0), letters, /[A-Za-z]/)
    for (i in letters) {
        if (seen[letters[i]]) {
            print "false"
            next
        }
        seen[letters[i]] = 1
    }
    print "true"
}
