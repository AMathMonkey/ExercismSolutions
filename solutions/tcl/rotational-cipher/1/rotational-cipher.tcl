proc rotate {text shift} {
    set result {}
    for {set i 0; set len [string length $text]} {$i < $len} {incr i} {
        append result [rotateOne [string index $text $i] $shift]
    }
    return $result
}

proc rotateOne {char shift} {
    if {[string is lower $char]} {
        scan a %c base
    } elseif {[string is upper $char]} {
        scan A %c base
    } else {
        return $char
    }
    format %c [expr {(([scan $char %c] - $base) + $shift) % 26 + $base}]
}
