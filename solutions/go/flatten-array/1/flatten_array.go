package flatten

func Flatten(nested any) []any {
	result := []any{}
    for _, elem := range nested.([]any) {
        if elem == nil {continue}
        if slice, ok := elem.([]any); ok {
            result = append(result, Flatten(slice)...)
        } else {
            result = append(result, elem)
        }
    }
    return result
}