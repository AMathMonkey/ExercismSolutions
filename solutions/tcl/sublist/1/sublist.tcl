proc sublist {list1 list2} {
    set len1 [llength $list1]
    set len2 [llength $list2]
    if {$len1 == $len2} {
        return [expr {$list1 == $list2 ? {equal} : {unequal}}]
    }
    if {$len1 < $len2} {
        set result sublist
        lassign [list $len1 $len2] len2 len1
        lassign [list $list1 $list2] list2 list1
    } else {
        set result superlist
    }
    for {set i 0} {$i <= $len1 - $len2} {incr i} {
        if {[lrange $list1 $i [expr {$i + $len2 - 1}]] == $list2} {return $result}
    }
    return unequal
}
