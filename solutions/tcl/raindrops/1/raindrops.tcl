set mappings [dict create 3 Pling 5 Plang 7 Plong]

proc raindrops {number} {
    global mappings
    set result {}
    dict for {k v} $mappings {
        if {$number % $k == 0} {append result $v}
    }
    expr {$result eq {} ? $number : $result}
}
