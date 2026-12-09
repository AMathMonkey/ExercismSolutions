package hamming

import "errors"

func Distance(a, b string) (result int, err error) {
    length := len(a)
	if length != len(b) {
        err = errors.New("strands must be of equal length")
        return
    }
    for i := 0; i < length; i++ {
        if a[i] != b[i] {
            result++
        }
    }
    return
}
