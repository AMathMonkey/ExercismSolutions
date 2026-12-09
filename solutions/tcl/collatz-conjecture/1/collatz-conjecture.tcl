proc steps {n} {
    if {$n < 1} {error {Only positive integers are allowed}}
    set result 0
    while {$n > 1} {
        set n [expr {$n % 2 == 0 ? $n / 2 : 3 * $n + 1}]
        incr result
    }
    return $result
}
