package lineup

import "fmt"

func Format(name string, number int) string {
	var suffix string
    nMod100 := number % 100
    nMod10 := number % 10
    if nMod100 >= 11 && nMod100 <= 13 {
        suffix = "th"
    } else if nMod10 == 1 {
        suffix = "st"
    } else if nMod10 == 2 {
        suffix = "nd"
    } else if nMod10 == 3 {
        suffix = "rd"
    } else {
        suffix = "th"
    }
    return fmt.Sprintf("%s, you are the %d%s customer we serve today. Thank you!", name, number, suffix)
}
