package flatten

func Flatten(nested any) []any {
	result := []any{}
    for _, elem := range nested.([]any) {
        switch elem.(type) {
            case []any: result = append(result, Flatten(elem)...)
            case any: result = append(result, elem)
        }
    }
    return result
}
