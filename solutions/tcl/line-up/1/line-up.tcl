proc ordinal {n} {
    set nMod100 [expr {$n % 100}]
    if {$nMod100 >= 11 && $nMod100 <= 13} {
        return th
    }
    switch [expr {$n % 10}] {
        1 {return st}
        2 {return nd}
        3 {return rd}
        default {return th}
    }
}

proc formatTicket {name number} {
    return "$name, you are the $number[ordinal $number] customer we serve today. Thank you!"
}
