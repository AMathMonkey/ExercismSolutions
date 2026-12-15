namespace eval ::resistorColor {
    const LOOKUP [list black brown red orange yellow green blue violet grey white]
    const PREFIXES [dict create \
        [expr {pow(10, 9)}] giga \
        [expr {pow(10, 6)}] mega \
        [expr {pow(10, 3)}] kilo \
    ]

    namespace export label
    
    proc getPrefix {n} {
        variable PREFIXES
        dict for {v prefix} $PREFIXES {
            if {$n >= $v} {
                return [list $prefix [expr {$n / $v}]]
            }
        }
        list {} $n
    }
    
    proc label {args} {
        variable LOOKUP
        lassign [lmap c [lrange $args 0 2] {lsearch $LOOKUP $c}] tens ones zeroes
        lassign [getPrefix [expr {(10 * $tens + $ones) * pow(10, $zeroes)}]] prefix divided
        format {%g %sohm%s} $divided $prefix [expr {$divided == 1 ? {} : {s}}] 
    }
}
