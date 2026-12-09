USING: kernel math math.order sequences ;
IN: grains

: square ( n -- grains )
    [ 1 64 between? not ] [ "square must be between 1 and 64" throw ] 1when
    1 - 1 swap shift ;

: total ( -- grains )
    64 <iota> [ 1 + square ] map-sum ;
