package letter

// FreqMap records the frequency of each rune in a given text.
type FreqMap map[rune]int

// Frequency counts the frequency of each rune in a given text and returns this
// data as a FreqMap.
func Frequency(text string) FreqMap {
	frequencies := FreqMap{}
	for _, r := range text {
		frequencies[r]++
	}
	return frequencies
}

// ConcurrentFrequency counts the frequency of each rune in the given strings,
// by making use of concurrency.
func ConcurrentFrequency(texts []string) FreqMap {
    result := make(FreqMap)
    c := make(chan FreqMap)
	for _, s := range texts {
        go func(s string) {
            c <- Frequency(s)
        }(s)
    }
	for i := 0; i < len(texts); i++ {
        freq := <- c
        for k, v := range freq {
            result[k] += v
        }
    }
	return result
}
