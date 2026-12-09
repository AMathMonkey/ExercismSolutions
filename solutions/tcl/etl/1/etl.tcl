proc transform {input} {
    set result [dict create]
    if {[catch {
        dict for {score letters} $input {
            foreach letter $letters {
                dict set result [string tolower $letter] $score
            }
        }
    }]} {
        error {invalid input}
    }
    return $result
}
