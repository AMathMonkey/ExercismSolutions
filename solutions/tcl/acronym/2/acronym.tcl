proc abbreviate {phrase} {
    foreach word [split $phrase {- }] {
        set letter [string index [regexp -inline {[A-Za-z]+} $word] 0]
        append result [string toupper $letter]
    }
    return $result
}
