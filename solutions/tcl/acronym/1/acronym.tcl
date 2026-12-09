proc abbreviate {phrase} {
    join [lmap word [split $phrase {- }] {
        string toupper [string index [regexp -inline {[A-Za-z]+} $word] 0]
    }] {}
}
