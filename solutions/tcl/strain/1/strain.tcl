  
proc keep {varname list condition} {
    set result [list]
    foreach item $list {
        set $varname $item
        if {[eval $condition]} {
            lappend result $item
        }
    }
    return $result
}

proc discard {varname list condition} {
    set result [list]
    foreach item $list {
        set $varname $item
        if {![eval $condition]} {
            lappend result $item
        }
    }
    return $result
}
