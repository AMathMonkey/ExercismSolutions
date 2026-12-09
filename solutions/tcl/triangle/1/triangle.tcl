namespace eval triangle {
    proc is {type sides} {
        lassign $sides a b c
        if {$a <= 0 || $b <= 0 || $c <= 0 || $a + $b < $c || $a + $c < $b || $b + $c < $a} {
            return false
        }
        switch $type {
            equilateral {
                expr {$a == $b && $b == $c}
            }
            isosceles {
                expr {$a == $b || $b == $c || $a == $c}
            }
            scalene {
                expr {$a != $b && $b != $c && $a != $c}
            }
        }
    }
}
