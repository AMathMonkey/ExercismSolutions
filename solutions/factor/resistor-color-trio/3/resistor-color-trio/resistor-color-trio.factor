USING: kernel qw sequences math math.functions math.parser assocs pair-rocket english prettyprint ;
IN: resistor-color-trio

<PRIVATE
: unit-prefixed ( n -- new-n prefix )
    [
        log10 { 
            9 => "giga"
            6 => "mega"
            3 => "kilo"
        } [ drop <= ] with assoc-find [ 2drop 0 "" ] unless
    ] [ rot 10^ / [ integer? ] [ >float ] 1unless ] bi swap ;
PRIVATE>

: label ( colors -- str )
    first3
    [ qw{ black brown red orange yellow green blue violet grey white } index ] tri@
    [ swap 10 * + ] dip 10^ * unit-prefixed "ohm" append count-of-things ;
