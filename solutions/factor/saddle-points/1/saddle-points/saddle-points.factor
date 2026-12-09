USING: kernel sequences math arrays math.vectors math.matrices ranges sets combinators prettyprint ;
IN: saddle-points

: saddle-points ( matrix -- points )
    [ dimension [ 0 = ] any? ] [ drop { } ]
    [
        [ [ [ maximum ] [ indices ] bi ] map ]
        [ flip [ [ minimum ] [ indices ] bi ] map ]
        [ 
            dimension first2 [ [0..b) ] bi@ cartesian-product concat 
            [ { [ first rot nth ] [ second rot nth ] [ second rot in? ] [ first rot in? ] } cleave and ] 2with filter 
            [ 1 v+n ] map
        ]
        tri
    ] 1if ;
