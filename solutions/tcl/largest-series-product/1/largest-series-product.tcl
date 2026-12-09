proc largestSeriesProduct {digits span} {
    if {![string is digit $digits]} {error {digits input must only contain digits}}
    if {$span < 0} {error {span must not be negative}}
    set numDigits [string length $digits]
    if {$span > $numDigits} {error {span must be smaller than string length}}
    set max 0
    for {set i 0} {$i <= $numDigits - $span} {incr i} {
        set prod 1
        for {set j $i} {$j < $i + $span} {incr j} {
            set prod [expr {$prod * [string index $digits $j]}]
        }
        if {$prod > $max} {set max $prod}
    }
    return $max
}
