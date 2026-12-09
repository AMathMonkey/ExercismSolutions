package sieve

func Sieve(limit int) []int {
	marks := make([]bool, limit + 1)
	for i := 2; i <= limit; i++ {
        if marks[i] {continue}
        for j := i * 2; j <= limit; j += i {
            marks[j] = true
        }
    }
    result := []int{}
    for i := 2; i <= limit; i++ {
        if !marks[i] {
            result = append(result, i)
        }
    }
    return result
}
