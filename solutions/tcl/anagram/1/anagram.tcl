proc findAnagrams {subject candidates} {
    set lower [string tolower $subject]
    set sorted [lsort [split $lower {}]]
    lmap c $candidates {
        set lowerC [string tolower $c]
        expr {$lower ne $lowerC && ($sorted eq [lsort [split $lowerC {}]]) ? $c : [continue]}
    }
}
