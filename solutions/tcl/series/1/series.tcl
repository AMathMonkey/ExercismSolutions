proc slices {series length} {
    set totalLength [string length $series]
    if {$totalLength < 1} {error {series cannot be empty}}
    if {$length > $totalLength} {error {slice length cannot be greater than series length}}
    if {$length < 1} {error {slice length cannot be less than one}}
    for {set i 0} {$i + $length - 1 < $totalLength} {incr i} {
        lappend result [string range $series $i [expr {$i + $length - 1}]]
    }
    return $result
}
