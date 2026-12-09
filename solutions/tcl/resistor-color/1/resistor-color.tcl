namespace eval resistorColor {
    proc colorCode {color} {
        set result [lsearch -exact [colors] $color]
        if {$result == -1} {error "Invalid color: $color"} 
        return $result
    }

    proc colors {} {
        list black brown red orange yellow green blue violet grey white
    }
}
