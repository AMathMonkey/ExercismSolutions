package resistorcolorduo

var colors = []string{
    "black",
    "brown",
    "red",
    "orange",
    "yellow",
    "green",
    "blue",
    "violet",
    "grey",
    "white",
}

func lookup(in string) int {
    for i, s := range colors {
        if s == in {
            return i
        }
    }
    return -1
}

// Value should return the resistance value of a resistor with a given colors.
func Value(colors []string) (result int) {
	for i, s := range colors[:2] {
        switch i {
            case 0: result += lookup(s) * 10
            case 1: result += lookup(s) 
        }
    }
    return
}
