USING: kernel sequences math math.vectors math.matrices ranges sets ;
IN: saddle-points

: saddle-points ( matrix -- points )
    [ dimension [ 0 = ] any? ] [ drop { } ]
    [
        [ [ [ maximum ] [ indices ] bi ] map ]
        [ flip [ [ minimum ] [ indices ] bi ] map ]
        [ 
            dimension first2 [ [0..b) ] bi@ cartesian-product concat 
            [ 
                [ [ first rot nth ] [ second swap in? ] bi ]
                [ [ second rot nth ] [ first swap in? ] bi ] 
                bi and 
            ] 2with filter 
            [ 1 v+n ] map
        ]
        tri
    ] 1if ;
