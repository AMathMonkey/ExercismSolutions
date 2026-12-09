proc hammingDistance {left right} {
    if {[string length $left] != [string length $right]} {error {strands must be of equal length}}
    set result 0
    foreach c1 [split $left {}] c2 [split $right {}] {
        if {$c1 != $c2} {incr result}
    }
    return $result
}
