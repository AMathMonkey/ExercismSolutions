proc flatten {input} {
    set result {}
    foreach item $input {
        if {[llength $item] == 0} {continue}
        if {[lindex $item 0] ne $item} {
            foreach recItem [flatten $item] {lappend result $recItem}
        } else {
            lappend result $item
        }
    }
    return $result
}
