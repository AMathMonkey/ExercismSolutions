package strain

func Keep[T any](in []T, pred func(T) bool) []T {
    result := make([]T, 0, len(in))
    for _, v := range in {
        if pred(v) {
            result = append(result, v)
        }
    }
    return result
}

func Discard[T any](in []T, pred func(T) bool) []T {
    return Keep(in, func(v T) bool {
        return !pred(v)
    })
}
