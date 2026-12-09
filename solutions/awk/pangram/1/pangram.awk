END {
    patsplit(tolower($0), chars, /[a-z]/)
    for (i in chars) letterSet[chars[i]] = ""
    print length(letterSet) == 26 ? "true" : "false"
}
