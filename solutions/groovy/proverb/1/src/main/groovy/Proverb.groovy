class Proverb {
    static recite(strings) {
        [strings, strings.drop(1)].transpose().collect { a, b ->
            "For want of a $a the $b was lost."
        }.with {
            if (strings) plus("And all for the want of a ${strings[0]}.") else it
        }.join("\n") 
    }
}
