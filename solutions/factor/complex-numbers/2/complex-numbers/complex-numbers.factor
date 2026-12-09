USING: kernel math math.functions math.constants arrays accessors sequences combinators ;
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
    [ real>> ] [ imaginary>> ] bi [ neg ] bi@ <cmplx> c+ ;
: c* ( a b -- c )
    {
      [ [ real>> ] bi@ * ]
      [ [ imaginary>> ] bi@ * - ]
      [ [ imaginary>> ] [ real>> ] bi* * ]
      [ [ real>> ] [ imaginary>> ] bi* * + ] 
    } 2cleave <cmplx> ; 
: c/ ( a b -- c )
    [ real>> ] [ imaginary>> ] bi
    [ [ sq ] bi@ + ] 2keep
    { [ drop swap / ] [ nip swap / neg ] } 3cleave
    <cmplx> c* ;

: c-abs ( a -- |a| )
    [ real>> ] [ imaginary>> ] bi [ sq ] bi@ + sqrt ;
: c-conj ( a -- a* )
    [ neg ] change-imaginary ;
: c-exp ( z -- e^z )
    [ real>> e^ ] [ imaginary>> [ cos ] [ sin ] bi ] bi 
    { [ drop * ] [ nip * ] } 3cleave
    <cmplx> ;
