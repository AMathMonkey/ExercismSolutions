package foodchain

import "strings"

var animals = []string{"fly", "spider", "bird", "cat", "dog", "goat", "cow", "horse"}

var rhymes = []string{
    "I don't know why she swallowed the fly. Perhaps she'll die.",
    "It wriggled and jiggled and tickled inside her.",
    "How absurd to swallow a bird!",
    "Imagine that, to swallow a cat!",
    "What a hog, to swallow a dog!",
    "Just opened her throat and swallowed a goat!",
    "I don't know how she swallowed a cow!",
    "She's dead, of course!",
}

func Verse(v int) string {
	firstAnimal := animals[v - 1]
    result := []string{
        "I know an old lady who swallowed a " + firstAnimal + ".",
        rhymes[v - 1],
    }
    if v != 1 && v != 8 {
        for i := v - 1; i >= 1; i-- {
            a1 := animals[i]
            a2 := animals[i - 1]
            if a2 == "spider" {
                a2 += " that wriggled and jiggled and tickled inside her"
            }
            result = append(result, "She swallowed the " + a1 + " to catch the " + a2 + ".")
        }
        result = append(result, rhymes[0])
    }
    return strings.Join(result, "\n")
}

func Verses(start, end int) string {
	s := make([]string, end - start + 1)
    for i := range s {
        s[i] = Verse(start + i)
    }
    return strings.Join(s, "\n\n")
}

func Song() string {
	return Verses(1, 8)
}
