package romannumerals

import (
    "errors"
    "strings"
)

func ToRomanNumeral(input int) (string, error) {
	if input < 1 || input > 3999 {
        return "", errors.New("Input out of valid range")
    }
    result := strings.Builder{}
    check := func (x int, s string) {
        for input >= x {
            result.WriteString(s)
            input -= x
        }
    }
    for input > 0 {
        check(1000, "M")
        check(900, "CM")
        check(500, "D")
        check(400, "CD")
        check(100, "C")
        check(90, "XC")
        check(50, "L")
        check(40, "XL")
        check(10, "X")
        check(9, "IX")
        check(5, "V")
        check(4, "IV")
        check(1, "I")
    }
    return result.String(), nil
}
