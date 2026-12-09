USING: kernel math sequences ranges math.parser arrays combinators.smart ;
IN: flower-field

:: annotate ( garden -- annotated )
    garden length :> rows
    garden [ 0 ] [ first length ] if-empty :> cols
    garden [ clone ] map :> res
    rows [0..b) [| i |
      cols [0..b) [| j |
        j i garden nth nth CHAR: * = [
          i 1 - i i 1 + 3array 
          [ 
            garden ?nth 
            [| row | j 1 - j j 1 + 3array [ row ?nth CHAR: * = ] count ] 
            [ 0 ] 
            if* 
          ] map-sum
          [ 0 = ] [ drop CHAR: space ] [ >digit ] 1if 
          j i res nth set-nth
        ] unless
      ] each
    ] each
    res ;
