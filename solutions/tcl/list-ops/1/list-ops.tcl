namespace eval listOps {
    proc append {listname values} {
        upvar $listname list1
        foreach v $values {lappend list1 $v}
    }

    proc concat {listOfLists} {
        set result [list]
        foreach l $listOfLists {
            foreach v $l {lappend result $v}
        }
        return $result
    }

    proc filter {list1 func} {
        set result [list]
        foreach v $list1 {
            if {[apply $func $v]} {lappend result $v}
        }
        return $result
    }

    proc length {list} {
        set result 0
        foreach v $list {incr result}
        return $result
    }

    proc map {list1 func} {
        set result [list]
        foreach v $list1 {
            lappend result [apply $func $v]
        }
        return $result
    }

    proc foldl {list1 accumulator func} {
        foreach v $list1 {
            set accumulator [apply $func $accumulator $v]
        }
        return $accumulator
    }

    proc foldr {list1 accumulator func} {
        for {set i [expr {[length $list1] - 1}]} {$i >= 0} {incr i -1} {
            set accumulator [apply $func [lindex $list1 $i] $accumulator]
        }
        return $accumulator
    }

    proc reverse {list1} {
        set result [list]
        for {set i [expr {[length $list1] - 1}]} {$i >= 0} {incr i -1} {
            lappend result [lindex $list1 $i]
        }
        return $result
    }
}
