proc luhn {digits} {
    set doubleIt false
    set sum 0
    set length 0
    for {set i [expr {[string length $digits] - 1}]} {$i >= 0} {incr i -1} {
        set c [string index $digits $i]
        if {![string is digit $c]} {
            if {$c != { }} {return false}
            continue
        }
        if {$doubleIt} {
            set d [expr {$c * 2}]
            incr sum [expr {$d - ($d > 9 ? 9 : 0)}]
        } else {
            incr sum $c
        }
        set doubleIt [expr {!$doubleIt}]
        incr length
    }
    expr {$length > 1 && $sum % 10 == 0}
}
