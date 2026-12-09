package pangram

import "strings"

func IsPangram(input string) bool {
	charmap := make(map[rune]any)
    for _, r := range strings.ToLower(input) {
        if r >= 'a' && r <= 'z' {
            charmap[r] = nil
        }
    }
	return len(charmap) == 26
}
