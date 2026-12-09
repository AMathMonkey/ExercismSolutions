package raindrops

import "strconv"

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
	var result string
    for _, d := range mappings {
        if number % d.divisor == 0 {
            result += d.str
        }
    }
    if len(result) == 0 {
        return strconv.Itoa(number)
    }
    return result
}
