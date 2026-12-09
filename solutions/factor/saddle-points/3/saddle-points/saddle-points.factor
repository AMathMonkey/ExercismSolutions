USING: kernel sequences math math.vectors math.matrices ranges sets combinators.short-circuit ;
IN: saddle-points

: saddle-points ( matrix -- points )
    [ dimension [ 0 = ] any? ] [ drop { } ]
    [
        [ [ [ maximum ] [ indices ] bi ] map ]
        [ flip [ [ minimum ] [ indices ] bi ] map ]
        [ 
            dimension first2 [ [0..b) ] bi@ cartesian-product concat 
            [ 
                {
                    [ [ nip first swap nth ] [ second swap in? ] bi ]
                    [ [ nipd second swap nth ] [ first swap in? ] bi ] 
                } 3&& 
            ] 2with filter 
            [ 1 v+n ] map
        ]
        tri
    ] 1if ;
