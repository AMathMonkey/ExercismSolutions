proc heyBob {input} {
    set s [string trim $input]
    if {[string length $s] == 0} {return {Fine. Be that way!}}
    set yelling [expr {[string match {*[A-Z]*} $s] && ![string match {*[a-z]*} $s]}]
    set question [string match {*\?} $s]
    if {$yelling && $question} {return {Calm down, I know what I'm doing!}}
    if {$yelling} {return {Whoa, chill out!}}
    if {$question} {return {Sure.}}
    return {Whatever.}
}
