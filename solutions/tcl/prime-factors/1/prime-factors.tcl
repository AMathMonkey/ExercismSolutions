#!/usr/bin/env tclsh

proc factors {n} {
    set res {}
    while {$n > 1} {
        set i 2
        while {$n % $i} {incr i}
        lappend res $i
        set n [expr {$n / $i}]
    }
    return $res
}
