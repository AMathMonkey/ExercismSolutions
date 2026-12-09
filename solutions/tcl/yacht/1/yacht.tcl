proc straight {type dice} {
    set pattern [expr {$type eq {little straight} ? [list 1 2 3 4 5] : [list 2 3 4 5 6]}]
    expr {[lsort -integer $dice] eq $pattern ? 30 : 0}
}

proc sum {dice} {
    set result 0
    foreach d $dice {incr result $d}
    return $result
}

proc score {dice category} {
    switch $category {
        {full house} {
            set dice [lsort -integer $dice]
            lassign $dice a b c d e
            expr {($a == $b && $b == $c && $c != $d && $d == $e) ||
                  ($a == $b && $b != $c && $c == $d && $d == $e)
                  ? [sum $dice] : 0}
        }
        {little straight} - {big straight} {
            straight $category $dice
        }
        {four of a kind} {
            set dice [lsort -integer $dice]
            lassign $dice a b c d e
            expr {$a eq $d ? $a * 4 : $b eq $e ? $b * 4 : 0}
        }
        yacht {
            expr {[llength [lsort -unique -integer $dice]] == 1 ? 50 : 0}
        }
        choice {
            sum $dice
        }
        default {
            set i [expr {[lsearch -exact [list ones twos threes fours fives sixes] $category] + 1}]
            if {$i == 0} {error {Invalid category}}
            sum [lsearch -all -inline -exact $dice $i]
        }
    }
}
