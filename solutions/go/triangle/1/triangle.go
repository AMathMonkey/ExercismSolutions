// Package triangle contains a utility to determine the type of a triangle.
package triangle

type Kind int

const (
    NaT Kind = iota // not a triangle
    Equ // equilateral
    Iso // isosceles
    Sca // scalene
)

// validTriangle returns whether the 3 side lengths provided can form a triangle.
func validTriangle(a, b, c float64) bool {
    return a > 0 && b > 0 && c > 0 && a + b >= c && a + c >= b && b + c >= a
}

// KindFromSides returns the kind of triangle that is formed by the 3 sides provided.
func KindFromSides(a, b, c float64) Kind {
	if !validTriangle(a, b, c) {
        return NaT
    }
    if a == b && b == c {
        return Equ
    }
    if a == b || b == c || a == c {
        return Iso
    }
    return Sca
}
