USING: kernel math math.functions math.constants arrays accessors sequences ;
IN: complex-numbers

TUPLE: cmplx real imaginary ;

: <cmplx> ( real imag -- cmplx )
    cmplx boa ;
: >cmplx ( pair -- cmplx )
    first2 <cmplx> ;
: cmplx>pair ( cmplx -- pair )
    [ real>> ] [ imaginary>> ] bi 2array ;

: c+ ( a b -- c )
    [ [ real>> ] [ imaginary>> ] bi ] bi@ swapd [ + ] 2bi@ <cmplx> ;
: c- ( a b -- c )
    cmplx>pair [ neg ] map >cmplx c+ ;
: c* ( a b -- c )
    [ [ real>> ] bi@ * ] 2keep 
    [ [ imaginary>> ] bi@ * - ] 2keep
    [ [ imaginary>> ] [ real>> ] bi* * ] 2keep
    [ real>> ] [ imaginary>> ] bi* * + 
    <cmplx> ; 
: c/ ( a b -- c )
    [ real>> ] [ imaginary>> ] bi 
    [ [ sq ] bi@ + ] 2keep 
    [ drop swap / ] 3keep 
    nip swap / neg 
    <cmplx> 
    c* ;

: c-abs ( a -- |a| )
    [ real>> ] [ imaginary>> ] bi [ sq ] bi@ + sqrt ;
: c-conj ( a -- a* )
    [ neg ] change-imaginary ;
: c-exp ( z -- e^z )
    [ real>> ] [ imaginary>> ] bi 
    [ cos ] [ sin ] bi
    [ e^ ] 2dip
    [ drop * ] 3keep nip *
    <cmplx> ;
