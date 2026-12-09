USING: kernel math math.functions sequences strings ranges ;
IN: bunting-bonanza

: alphabet-bunting ( n -- str )
    <iota> [ CHAR: a + ] map >string ;

: counting-bunting ( n -- str )
    <iota> [ 10 mod CHAR: 0 + ] map >string ;

: stripe-bunting ( n -- str )
    <iota> [ even? [ CHAR: * ] [ CHAR: - ] if ] map >string ;

: marker-bunting ( n -- str )
    <iota> [ 5 divisor? [ CHAR: | ] [ CHAR: . ] if ] map >string ;

: valley-bunting ( -- str )
    0 5 [ swap [a..b] ] [ (a..b) ] 2bi
    append
    [ CHAR: 0 + ] map >string ;
