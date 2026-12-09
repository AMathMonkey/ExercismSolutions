package luhn

import "unicode"

func getDigits(id string) (digits []int, valid bool) {
    digits = make([]int, 0, len(id))
	for _, r := range id {
        if unicode.IsDigit(r) {
            digits = append(digits, int(r - '0'))
        } else if r != ' ' {
            valid = false
            return
        }
    }
    valid = true
    return
}

func getSum(digits []int) int {
    sum := 0
    even := true
    for i := len(digits) - 1; i >= 0; i-- {
        digit := digits[i]
        sum += digit
        if !even {
            sum += digit
            if digit >= 5 {
                sum -= 9
            }
        }
        even = !even
    }
    return sum
}

func Valid(id string) bool {
	digits, ok := getDigits(id)
    if !ok || len(digits) <= 1 {
        return false
    }
    return getSum(digits) % 10 == 0
}
