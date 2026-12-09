proc nucleotideCounts {strand} {
    set result [dict create A 0 C 0 G 0 T 0]
    foreach c [split $strand {}] {
        if {![dict exists $result $c]} {error {Invalid nucleotide in strand}}
        dict incr result $c
    }
    return $result
}
