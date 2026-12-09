#!/usr/bin/env tclsh

proc isPangram {text} {
    set chars [split [string tolower $text] {}]
    set letters [lmap c $chars {
        expr {[string is alpha $c] ? $c : [continue]}
    }]
    expr {[llength [lsort -unique $letters]] == 26}
}
