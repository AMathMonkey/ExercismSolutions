proc bracketsMatch {input} {
    set len [string length $input]
    set stack [list]
    for {set i 0} {$i < $len} {incr i} {
        set c [string index $input $i]
        switch $c {
            \{ { lappend stack \} }
            \[ { lappend stack \] }
            \( { lappend stack \) }
            \} - \) - \] {
                if {[llength $stack] == 0 || [lpop stack] ne $c} {
                    return false
                }
            }
        }
    }
    expr {[llength $stack] == 0}
}
