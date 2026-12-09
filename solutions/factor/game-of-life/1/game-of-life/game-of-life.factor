USING: kernel math math.bitwise math.order combinators.short-circuit sequences ranges arrays ;
IN: game-of-life

:: tick ( matrix cols -- matrix' )
    matrix length :> rows
    rows 0 <array> :> matrix'
    rows [0..b) [| i |
      cols [0..b) [| j |
        i matrix nth j bit?
        i [ ] [ 1 - ] [ 1 + ] tri 3array
        [ matrix ?nth 
          [| row | 
            j [ ] [ 1 - ] [ 1 + ] tri 3array
            [ { [ 0 cols 1 - between? ] [ row swap bit? ] } 1&& ] count 
          ]
          [ 0 ] if* 
        ] map-sum 
        [ drop ] [ 1 - ] 2when  
        [ 2 3 between? and ] [ 3 = [ not ] dip and ] 2bi or 
        [ i matrix' [ j set-bit ] change-nth ] when
      ] each
    ] each 
    matrix' ;
