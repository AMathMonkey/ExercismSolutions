END {
    mappings["G"] = "C"
    mappings["C"] = "G"
    mappings["T"] = "A"
    mappings["A"] = "U"

    split($0, chars, "")
    for (i in chars) {
        mapping = mappings[chars[i]]
        if (!mapping) {
            print "Invalid nucleotide detected."
            exit 1
        }
        result = (result mappings[chars[i]])
    }
    print result
}
