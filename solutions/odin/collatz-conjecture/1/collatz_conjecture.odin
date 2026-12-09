package collatz_conjecture

// Returns the number of steps to get to a value of 1.
steps :: proc(start: int) -> (result: int, ok: bool) {
    if start < 1 {
	    return 0, false
    }
    res := 0
    for n := start; n > 1; res += 1 {
        if n % 2 == 0 {
            n /= 2
        } else {
            n = n * 3 + 1
        }
    }
    return res, true
}
