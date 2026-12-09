oo::class create SimpleCipher {
    variable key

    constructor {{_key {}}} {
        set key $_key
        if {$key ne {}} {return}
        for {set i 0} {$i < 100} {incr i} {
            append key [format %c [expr {[scan a %c] + int(rand() * 26)}]]
        }
    }

    method key {} {
        return $key
    }

    private method encDec {phrase {dec false}} {
        set result {}
        set iKey 0
        set base [scan a %c]
        set op [expr {$dec ? {-} : {+}}]
        set expr [list {([scan $c %c] - $base} $op {([scan $cKey %c] - $base)) % 26 + $base}]
        for {set i 0; set iKey 0; set len [string length $phrase]} {$i < $len} {incr i; set iKey [expr {($iKey + 1) % [string length $key]}]} {
            set c [string index $phrase $i]
            set cKey [string index $key $iKey]
            append result [format %c [expr {*}$expr]]
        }
        return $result
    }

    method encode {phrase} {
        return [my encDec $phrase false]
    }

    method decode {phrase} {
        return [my encDec $phrase true]
    }
}
