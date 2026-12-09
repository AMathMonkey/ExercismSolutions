namespace eval grains {
    namespace export square total

    # This turns the namespace name "grains" into
    # the _command_ "grains", with subcommands
    # "square" and "total":
    namespace ensemble create

    proc square {square} {
        if {$square < 1 || $square > 64} {error {square must be between 1 and 64}}
        expr {2 ** ($square - 1)}
    }

    proc total {} {
        set sum 0
        for {set i 1} {$i <= 64} {incr i} {
            incr sum [square $i]
        }
        return $sum
    }
}
