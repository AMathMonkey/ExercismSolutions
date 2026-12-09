proc eggCount {number} {
    set result 0
    while {$number > 0} {
        incr result [expr {$number & 1}]
        set number [expr {$number >> 1}]
    }
    return $result
}
