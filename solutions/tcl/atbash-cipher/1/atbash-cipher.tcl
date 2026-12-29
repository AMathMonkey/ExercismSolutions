namespace eval atbash {
    namespace export encode decode
    namespace ensemble create

    proc flipChar {c} {
        if {[string is lower $c]} {
            format %c [expr {[scan z %c] - [scan $c %c] + [scan a %c]}]
        } else {
            return $c
        }
    }

    proc encode {str} {
        set lst [lmap c [split [string tolower $str] {}] {
            if {[string is alnum $c]} {flipChar $c} else continue
        }]
        string trimright [regsub -all {.{1,5}} [join $lst {}] {& }]
    }

    proc decode {str} {
        set res {}
        for {set i 0; set len [string length $str]} {$i < $len} {incr i} {
            set c [string index $str $i]
            if {[string is alnum $c]} {
                append res [flipChar $c]
            }
        }
        return $res
    }
}
