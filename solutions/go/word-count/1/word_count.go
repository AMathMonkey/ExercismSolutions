package wordcount

import (
    "strings"
    "regexp"
)

type Frequency map[string]int

var words = regexp.MustCompile(`[[:alnum:]](?:[[:alnum:]']*[[:alnum:]])?`)

func WordCount(phrase string) Frequency {
	result := make(Frequency)
    for _, s := range words.FindAllString(strings.ToLower(phrase), -1) {
        result[s]++
    }
    return result
}
