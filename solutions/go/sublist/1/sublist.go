package sublist

func Sublist(l1, l2 []int) Relation {
	len1, len2 := len(l1), len(l2)
    if len1 == len2 {
		if equal(l1, l2) {
            return RelationEqual
        }
        return RelationUnequal
    }
    if len1 > len2 {
        if sublist(l2, l1) {
            return RelationSuperlist
        }
    } else {
        if sublist(l1, l2) {
            return RelationSublist
        }
    }
    return RelationUnequal
}

func equal(l1, l2 []int) bool {
    for i, v := range l1 {
    	if l2[i] != v {
        	return false
        }
    }
    return true
}

func sublist(l1, l2 []int) bool {
    len1, len2 := len(l1), len(l2)
    outer: for i := 0; i <= len2 - len1; i++ {
        for j, v := range l1 {
            if l2[i + j] != v {
                continue outer
            }
        }
        return true
    }
    return false
}
