proc toBase10 {digits base} {
    set res 0
    foreach digit $digits {
        if {$digit >= $base || $digit < 0} {
            error {all digits must satisfy 0 <= d < input base}
        }
        set res [expr {$res * $base + $digit}]
    }
    return $res
}

proc toBaseN {num base} {
    set res [list]
    while {$num > 0} {
        lappend res [expr {$num % $base}]
        set num [expr {int($num / $base)}]
    }
    if {![llength $res]} {
        lappend res 0
    }
    lreverse $res
}

proc rebase {inputBase digits outputBase} {
    if {$inputBase < 2} {
        error {input base must be >= 2}
    }
    if {$outputBase < 2} {
        error {output base must be >= 2}
    }
    toBaseN [toBase10 $digits $inputBase] $outputBase
}
