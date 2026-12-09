proc primes {limit} {
    for {set i 2} {$i <= $limit} {incr i} {
        if {[info exists marked($i)]} {continue}
        for {set j [expr {$i * 2}]} {$j <= $limit} {incr j $i} {
            set marked($j) {}
        }
    }
    set result [list]
    for {set i 2} {$i <= $limit} {incr i} {
        if {![info exists marked($i)]} {lappend result $i}
    }
    return $result
}
