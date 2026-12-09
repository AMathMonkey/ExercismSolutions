proc matrixFrom {inputString} {
    split $inputString \n
}

proc row {matrix n} {
    lindex $matrix $n-1
}

proc column {matrix n} {
    foreach row $matrix {
        lappend result [lindex $row $n-1]
    }
    return $result
}
