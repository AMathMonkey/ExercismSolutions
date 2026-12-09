USING: kernel qw sequences math math.functions math.parser combinators pair-rocket english ;
IN: resistor-color-trio

: unit-prefixed ( n -- new-n suffix )
    {
        [ dup 9 10^ >= ] => [ 9 10^ / "giga" ]
        [ dup 6 10^ >= ] => [ 6 10^ / "mega" ]
        [ dup 3 10^ >= ] => [ 3 10^ / "kilo" ]
        [ "" ]
    } cond 
    [ [ integer? ] [ >float ] 1unless ] dip ;

: label ( colors -- str )
    first3
    [ qw{ black brown red orange yellow green blue violet grey white } index ] tri@
    [ swap 10 * + ] dip 10^ * unit-prefixed "ohm" append count-of-things ;
