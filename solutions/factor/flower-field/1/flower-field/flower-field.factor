USING: kernel math sequences ranges math.parser ;
IN: flower-field

:: annotate ( garden -- annotated )
    garden length :> rows
    garden [ 0 ] [ first length ] if-empty :> cols
    garden [ clone ] map :> res
    rows [0..b) [| i |
      cols [0..b) [| j |
        0 :> flowers!
        j i garden nth nth CHAR: * = [
        
            i 1 - garden ?nth [| row |
              j 1 - row ?nth CHAR: * = [ flowers 1 + flowers! ] when
              j row ?nth CHAR: * = [ flowers 1 + flowers! ] when
              j 1 + row ?nth CHAR: * = [ flowers 1 + flowers! ] when
            ] when*
            i garden ?nth [| row |
              j 1 - row ?nth CHAR: * = [ flowers 1 + flowers! ] when
              j row ?nth CHAR: * = [ flowers 1 + flowers! ] when
              j 1 + row ?nth CHAR: * = [ flowers 1 + flowers! ] when
            ] when*
            i 1 + garden ?nth [| row |
              j 1 - row ?nth CHAR: * = [ flowers 1 + flowers! ] when
              j row ?nth CHAR: * = [ flowers 1 + flowers! ] when
              j 1 + row ?nth CHAR: * = [ flowers 1 + flowers! ] when
            ] when*
            flowers [ 0 = ] [ drop CHAR: space ] [ >digit ] 1if j i res nth set-nth
        ] unless
      ] each
    ] each
    res ;
