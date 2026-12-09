package scrabble

import "strings"

var mappings = make(map[rune]int)

func init() {
    insert := func (letters string, value int) {
        for _, r := range letters {
        	mappings[r] = value
    	}
    }
    insert("AEIOULNRST", 1)
    insert("DG", 2)
    insert("BCMP", 3)
    insert("FHVWY", 4)
    insert("K", 5)
    insert("JX", 8)
    insert("QZ", 10)
}

func Score(word string) (result int) {
	for _, r := range strings.ToUpper(word) {
        result += mappings[r]
    }
    return
}
