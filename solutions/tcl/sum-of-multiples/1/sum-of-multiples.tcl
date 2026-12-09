proc sumOfMultiples {factors limit} {
    set resultList [list]
    foreach factor $factors {
        if {$factor > 0} {
            for {set i $factor} {$i < $limit} {incr i $factor} {
                lappend resultList $i
            }
        }
    }
    set result 0
    foreach i [lsort -unique -integer $resultList] {
        incr result $i
    }
    return $result
}
