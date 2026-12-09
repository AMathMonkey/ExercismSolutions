set mappings [dict create]
foreach c [split {AEIOULNRST} {}] {dict set mappings $c 1}
foreach c [split {DG} {}] {dict set mappings $c 2}
foreach c [split {BCMP} {}] {dict set mappings $c 3}
foreach c [split {FHVWY} {}] {dict set mappings $c 4}
dict set mappings K 5
foreach c [split {JX} {}] {dict set mappings $c 8}
foreach c [split {QZ} {}] {dict set mappings $c 10}

proc scrabbleScore {word} {
    global mappings
    set result 0
    foreach c [split [string toupper $word] {}] {
        incr result [dict get $mappings $c]
    }
    return $result
}
