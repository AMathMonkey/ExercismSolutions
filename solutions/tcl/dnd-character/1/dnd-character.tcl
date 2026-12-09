namespace eval dnd {
    namespace export character ability modifier
    namespace ensemble create

    proc diceRoll {} {
        expr {int(rand() * 6) + 1}
    }

    proc modifier {score} {
        expr {int(($score - 10) / 2)}
    }

    proc ability {} {
        for {set i 0} {$i < 4} {incr i} {lappend rolls [diceRoll]}
        foreach roll [lrange [lsort -integer $rolls] 1 end] {incr sum $roll}
        return $sum
    }

    proc character {} {
        set constitution [ability]
        dict create \
            strength [ability] \
            dexterity [ability] \
            constitution $constitution \
            intelligence [ability] \
            wisdom [ability] \
            charisma [ability] \
            hitpoints [expr {10 + [modifier $constitution]}]
    }
}
