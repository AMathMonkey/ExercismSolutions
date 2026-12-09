package armstrong

import "strconv"

func IsNumber(n int) bool {
	digits := []rune(strconv.Itoa(n))
    numDigits := len(digits)
    var sum int
    for _, d := range digits {
        di, _ := strconv.Atoi(string(d))
        prod := 1
        for i := 0; i < numDigits; i++ {
            prod *= di
        }
        sum += prod
    }
    return sum == n
}
