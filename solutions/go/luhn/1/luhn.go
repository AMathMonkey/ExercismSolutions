package luhn

import "unicode"

func Valid(id string) bool {
    digits := make([]rune, 0, len(id))
	for _, r := range id {
        if unicode.IsDigit(r) {
            digits = append(digits, r)
        } else if r != ' ' {
            return false
        }
    }
    length := len(digits)
    if length <= 1 {
        return false
    }
    sum := 0
    even := true
    for i := length - 1; i >= 0; i-- {
        digit := int(digits[i] - '0')
        if even {
            sum += digit
        } else {
            sum += digit * 2
            if digit >= 5 {
                sum -= 9
            }
        }
        even = !even
    }
    return sum % 10 == 0
}
