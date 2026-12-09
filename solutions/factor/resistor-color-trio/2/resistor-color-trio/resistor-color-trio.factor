USING: kernel qw sequences math math.functions math.parser combinators pair-rocket english ;
IN: resistor-color-trio

<PRIVATE
: unit-prefixed ( n -- new-n prefix )
    dup log10
    {
        [ dup 9 >= ] => [ drop 9 10^ / "giga" ]
        [ dup 6 >= ] => [ drop 6 10^ / "mega" ]
        [ dup 3 >= ] => [ drop 3 10^ / "kilo" ]
        [ drop "" ]
    } cond 
    [ [ integer? ] [ >float ] 1unless ] dip ;
PRIVATE>

: label ( colors -- str )
    first3
    [ qw{ black brown red orange yellow green blue violet grey white } index ] tri@
    [ swap 10 * + ] dip 10^ * unit-prefixed "ohm" append count-of-things ;
