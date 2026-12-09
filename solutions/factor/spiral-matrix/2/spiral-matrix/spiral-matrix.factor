USING: kernel math math.matrices sequences combinators pair-rocket ranges ;
IN: spiral-matrix

: ?matrix-nth ( pair matrix -- elem/f )
    [ [ second ] [ first ] bi ] dip ?nth [ ?nth ] [ drop f ] if* ;

: advance ( grid pos facing -- pos' t/f )
    {
       0 => [ unclip-last 1 + suffix ]
       1 => [ unclip 1 + prefix ]
       2 => [ unclip-last 1 - suffix ]
       3 => [ unclip 1 - prefix ]
    } case
    dup rot ?matrix-nth 0 = ;

:: spiral-matrix ( n -- matrix )
    n <zero-square-matrix> :> res
    0 :> facing!
    { 0 0 } :> pos!
    1 n sq 1 <range> [
        pos res matrix-set-nth
        res pos facing advance
        [
            drop
            facing 1 + 4 rem facing!
            res pos facing advance drop
        ] unless
        pos!
    ] each
    res ;
