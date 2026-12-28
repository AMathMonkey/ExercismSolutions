const mappings [dict create \
    1000 M \
    900 CM \
    500 D \
    400 CD \
    100 C \
    90 XC \
    50 L \
    40 XL \
    10 X \
    9 IX \
    5 V \
    4 IV \
    1 I \
]

proc toroman {n} {
    global mappings
    set res {}
    while {$n > 0} {
        dict for {m s} $mappings {
            if {$n >= $m} {
                append res $s
                incr n -$m
                break
            }
        }
    }
    return $res
}
