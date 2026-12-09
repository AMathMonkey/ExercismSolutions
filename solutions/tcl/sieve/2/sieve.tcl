proc primes {limit} {
    set result [list]
    for {set i 2} {$i <= $limit} {incr i} {
        if {[info exists marked($i)]} {continue}
        lappend result $i
        for {set j [expr {$i * 2}]} {$j <= $limit} {incr j $i} {
            set marked($j) {}
        }
    }
    return $result
}
