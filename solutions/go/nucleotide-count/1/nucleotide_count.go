package dna

import "fmt"

// Histogram is a mapping from nucleotide to its count in given DNA.
// Choose a suitable data type.
type Histogram map[rune]int

// DNA is a list of nucleotides
type DNA string

// Counts generates a histogram of valid nucleotides in the given DNA.
// Returns an error if d contains an invalid nucleotide.
func (d DNA) Counts() (hist Histogram, err error) {
	hist = Histogram {
        'A': 0,
        'C': 0,
        'G': 0,
        'T': 0,
    }
    for _, r := range d {
        if _, ok := hist[r]; !ok {
            err = fmt.Errorf("invalid nucleotide %c", r)
            return
        }
        hist[r]++
    }
	return
}
