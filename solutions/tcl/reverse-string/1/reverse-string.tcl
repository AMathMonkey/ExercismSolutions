proc reverse {input} {
    set len [string length $input]
    set result {}
    for {set i 0} {$i < $len} {incr i} {
        append result [string index $input end-$i]
    }
    return $result
}
