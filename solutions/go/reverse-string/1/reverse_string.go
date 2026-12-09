package reverse

func Reverse(input string) string {
    inRunes := []rune(input)
    length := len(inRunes)
	result := make([]rune, length)
    for i, r := range inRunes {
        result[length - i - 1] = r
    }
    return string(result)
}
