namespace eval ::resistorColor {
    const LOOKUP [list black brown red orange yellow green blue violet grey white]
    const PREFIXES [dict create 1e9 giga 1e6 mega 1e3 kilo]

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
        lassign [lmap c [lrange $args 0 2] {lsearch -exact $LOOKUP $c}] tens ones zeroes
        lassign [getPrefix [expr {(10 * $tens + $ones) * 10 ** $zeroes}]] prefix divided
        format {%g %sohm%s} $divided $prefix [expr {$divided == 1 ? {} : {s}}] 
    }
}
