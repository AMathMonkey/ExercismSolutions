proc isIsogram {input} {
    set seen [dict create]
    foreach c [split [string tolower $input] {}] {
        if {[string is alpha $c]} {
            if {[dict exists $seen $c]} {return false}
            dict set seen $c {}
        }
    }
    return true
}
