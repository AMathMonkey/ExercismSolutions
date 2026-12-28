oo::class create ComplexNumber {
    self {
        method ensureComplex {n} {
            if {![info object isa typeof $n ComplexNumber]} {
                ComplexNumber new $n 0
            } else {
                return $n
            }
        }
    }
    
    constructor {real imag} {
        upvar [my varname real] myReal
        upvar [my varname imag] myImag
        set myReal $real
        set myImag $imag
    }

    method real {} {
        my variable real
        return $real
    }

    method imag {} {
        my variable imag
        return $imag
    }

    method toList {} {
        my variable real imag
        list $real $imag
    }

    method add {other} {
        my variable real imag
        ComplexNumber new [expr {$real + [$other real]}] [expr {$imag + [$other imag]}]
    }

    method sub {other} {
        my add [ComplexNumber new [expr {-[$other real]}] [expr {-[$other imag]}]]
    }

    method mul {other} {
        upvar [my varname real] a
        upvar [my varname imag] b
        set c [$other real]
        set d [$other imag]
        ComplexNumber new [expr {$a * $c - $b * $d}] [expr {$a * $d + $b * $c}]
    }

    method recip {} {
        my variable real imag
        set denom [expr {$real ** 2 + $imag ** 2}]
        ComplexNumber new [expr {double($real) / $denom}] [expr {-double($imag) / $denom}]
    }

    method div {other} {
        my mul [$other recip]
    }

    method abs {} {
        my variable real imag
        expr {sqrt($real ** 2 + $imag ** 2)}
    }

    method conj {} {
        my variable real imag
        ComplexNumber new $real [expr {-$imag}]
    }

    method exp {} {
        my variable real imag
        set ea [expr {exp($real)}]
        ComplexNumber new [expr {$ea * cos($imag)}] [expr {$ea * sin($imag)}]
    }
}

namespace eval ::tcl::mathfunc {
    proc cr_add {n1 n2} {
        foreach varname {n1 n2} {
            set $varname [ComplexNumber ensureComplex [set $varname]]
        }
        $n1 add $n2
    }

    proc cr_mul {n1 n2} {
        foreach varname {n1 n2} {
            set $varname [ComplexNumber ensureComplex [set $varname]]
        }
        $n1 mul $n2
    }

    proc cr_sub {n1 n2} {
        foreach varname {n1 n2} {
            set $varname [ComplexNumber ensureComplex [set $varname]]
        }
        $n1 sub $n2
    }

    proc cr_div {n1 n2} {
        foreach varname {n1 n2} {
            set $varname [ComplexNumber ensureComplex [set $varname]]
        }
        $n1 div $n2
    }
}
