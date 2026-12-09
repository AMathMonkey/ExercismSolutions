proc hammingDistance {left right} {
    set len [string length $left]
    if {$len != [string length $right]} {error {strands must be of equal length}}
    set result 0
    for {set i 0} {$i < $len} {incr i} {
        if {[string index $left $i] != [string index $right $i]} {incr result}
    }
    return $result
}
