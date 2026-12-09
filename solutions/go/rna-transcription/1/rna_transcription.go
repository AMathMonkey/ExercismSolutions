package strand

import "strings"

func mapping(r rune) rune {
    switch r {
    	case 'G': return 'C'
        case 'C': return 'G'
        case 'T': return 'A'
        case 'A': return 'U'
    }
    panic("Invalid input")
}

func ToRNA(dna string) string {
	result := strings.Builder{}
    for _, r := range dna {
    	result.WriteRune(mapping(r))
    }
    return result.String()
}
