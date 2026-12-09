package summultiples

func SumMultiples(limit int, divisors ...int) (result int) {
    factors := make(map[int]any)
	for _, d := range divisors {
        if d < 1 {
            continue
        }
        for d1 := d; d1 < limit; d1 += d {
            factors[d1] = nil
        }
    }
    for f := range factors {
        result += f
    }
    return
}
