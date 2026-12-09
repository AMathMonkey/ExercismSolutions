proc heyBob {input} {
    set s [string trim $input]
    if {[string length $s] == 0} {return {Fine. Be that way!}}
    set yelling [expr {[regexp {[A-Z]} $s] && ![regexp {[a-z]} $s]}]
    set question [regexp {\?$} $s]
    if {$yelling && $question} {return {Calm down, I know what I'm doing!}}
    if {$yelling} {return {Whoa, chill out!}}
    if {$question} {return {Sure.}}
    return {Whatever.}
}
