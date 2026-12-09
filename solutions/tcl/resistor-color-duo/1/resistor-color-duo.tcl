namespace eval ::resistorColor {
    variable lookup {black brown red orange yellow green blue violet grey white}

    proc value {args} {
        variable lookup
        lassign [lmap arg $args {
          set result [lsearch -exact $lookup $arg]
          if {$result == -1} {error {Invalid color}}
          expr {$result}
        }] vTens vOnes
        expr {$vTens * 10 + $vOnes}
    }
}
