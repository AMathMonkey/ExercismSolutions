package strand

func mapping(r rune) rune {
    switch r {
    	case 'G': return 'C'
        case 'C': return 'G'
        case 'T': return 'A'
        case 'A': return 'U'
    }
    panic("Invalid input " + string(r))
}

func ToRNA(dna string) string {
	result := make([]rune, len(dna))
    for i, r := range dna {
    	result[i] = mapping(r)
    }
    return string(result)
}
