package raindrops

import (
    "strconv"
    "strings"
)

type divisorStr struct {
    divisor int
    str string
}

var mappings = [3]divisorStr{
    divisorStr{divisor: 3, str: "Pling"},
    divisorStr{divisor: 5, str: "Plang"},
    divisorStr{divisor: 7, str: "Plong"},
}

func Convert(number int) string {
	result := strings.Builder{}
    for _, d := range mappings {
        if number % d.divisor == 0 {
            result.WriteString(d.str)
        }
    }
    if result.Len() == 0 {
        return strconv.Itoa(number)
    }
    return result.String()
}
