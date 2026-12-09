package romannumerals

import (
    "errors"
    "strings"
)

var mappings = []struct {x int; s string} {
    {1000, "M"},
    {900, "CM"},
    {500, "D"},
    {400, "CD"},
    {100, "C"},
    {90, "XC"},
    {50, "L"},
    {40, "XL"},
    {10, "X"},
    {9, "IX"},
    {5, "V"},
    {4, "IV"},
    {1, "I"},
}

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
    for _, st := range mappings {
        check(st.x, st.s)
    }
    return result.String(), nil
}
