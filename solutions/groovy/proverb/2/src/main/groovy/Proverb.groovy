class Proverb {
    static recite(strings) {
        strings.collate(2, 1, false).collect { a, b ->
            "For want of a $a the $b was lost."
        }.with {
            if (strings) plus("And all for the want of a ${strings[0]}.") else it
        }.join("\n") 
    }
}
