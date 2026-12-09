scan A %c base

proc diamond {letter} {
    scan $letter %c max
    set max [expr {$max - $::base}]
    set result {}
    for {set rowNum 0} {$rowNum <= $max} {incr rowNum} {
        lappend result [getRow $rowNum $max]
    }
    join [list {*}$result {*}[lreverse [lrange $result 0 end-1]]] "\n"
}

proc getRow {rowNum max} {
    set right {}
    for {set i 0} {$i <= $max} {incr i} {
        append right [expr {$i == $rowNum ? [format %c [expr {$i + $::base}]] : { }}]
    }
    set result [string reverse [string range $right 1 end]]
    append result $right
}
