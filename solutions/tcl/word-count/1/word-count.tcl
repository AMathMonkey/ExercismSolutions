proc countWords {sentence} {
    set counts [dict create]
    foreach word [regexp -all -inline -- {[A-Za-z0-9']+} $sentence] {
        set word [string tolower [string trim $word ']]
        if {[string length $word] > 0} {dict incr counts $word}
    }
    return $counts
}
