proc isArmstrongNumber {number} {
    set len [string length $number]
    set sum 0
    for {set i 0} {$i < $len} {incr i} {
        set digit [string index $number $i]
        incr sum [expr {$digit ** $len}]
    }
    expr {$sum == $number}
}
