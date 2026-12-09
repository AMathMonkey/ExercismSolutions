package listops

// IntList is an abstraction of a list of integers which we can define methods on
type IntList []int

func (s IntList) Foldl(fn func(int, int) int, initial int) int {
	for _, n := range s {
        initial = fn(initial, n)
    }
    return initial
}

func (s IntList) Foldr(fn func(int, int) int, initial int) int {
	for i := s.Length() - 1; i >= 0; i-- {
        initial = fn(s[i], initial)
    }
    return initial
}

func (s IntList) Filter(fn func(int) bool) IntList {
	result := IntList{}
    for _, i := range s {
        if fn(i) {
            result = append(result, i)
        }
    }
    return result
}

func (s IntList) Length() int {
	return len(s)
}

func (s IntList) Map(fn func(int) int) IntList {
	length := s.Length()
    result := make(IntList, length)
    for i, n := range s {
        result[i] = fn(n)
    }
    return result
}

func (s IntList) Reverse() IntList {
    length := s.Length()
	result := make(IntList, length)
    for i, n := range s {
        result[length - 1 - i] = n
    }
    return result
}

func (s IntList) Append(lst IntList) IntList {
	return append(s, lst...)
}

func (s IntList) Concat(lists []IntList) IntList {
    for _, li := range lists {
        for _, i := range li {
            s = append(s, i)
        }
    }
    return s
}
