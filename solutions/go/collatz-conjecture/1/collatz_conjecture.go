package collatzconjecture

import "errors"

func CollatzConjecture(n int) (int, error) {
	if n < 1 {
        return -1, errors.New("n must be a positive integer")
    }
    result := 0
    for n > 1 {
        if n % 2 == 0 {
            n /= 2
        } else {
            n = 3 * n + 1
        }
        result++
    }
    return result, nil
}
