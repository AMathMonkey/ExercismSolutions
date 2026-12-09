proc isValid {isbn} {
    set mult 10
    set sum 0
    for {set i 0; set len [string length $isbn]} {$i < $len} {incr i} {
        set c [string index $isbn $i]
        if {$c eq {-}} {continue}
        set ten [expr {$mult == 1 && $c eq {X}}]
        if {![string is int $c] && !$ten} {return false}
        incr sum [expr {($ten ? 10 : $c) * $mult}]
        incr mult -1
    }
    expr {$mult == 0 && $sum % 11 == 0}
}
