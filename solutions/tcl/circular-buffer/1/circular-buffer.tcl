oo::class create CircularBuffer {
    variable list
    variable start
    variable end
    variable len
    
    constructor {cap} {
        set len $cap
        my clear
    }

    method empty? {} {
        expr {$start == $end && ![my full?]}
    }

    method full? {} {
        expr {[lindex $list $end] ne {}}
    }

    method read {} {
        if {[my empty?]} {
            error {buffer is empty}
        }
        set ret [lindex $list $start]
        lset list $start {}
        my incrMod start
        return $ret
    }

    method write {value} {
        if {[my full?]} {
            error {buffer is full}
        }
        my overwrite $value
    }

    method overwrite {value} {
        if {[my full?]} {
            my incrMod start
        }
        lset list $end $value
        my incrMod end
        puts $list
    }

    method clear {} {
        set list [lrepeat $len {}]
        set start 0
        set end 0
        return
    }

    private method incrMod {varName} {
        upvar $varName x
        set x [expr {($x + 1) % $len}]
    }
}
