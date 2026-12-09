USING: kernel math sequences ranges math.parser arrays ;
IN: flower-field

:: annotate ( garden -- annotated )
    garden length :> rows
    garden [ 0 ] [ first length ] if-empty :> cols
    garden [ clone ] map :> res
    rows [0..b) [| i |
      cols [0..b) [| j |
        0 :> flowers!
        [| row |
          j 1 - j j 1 + 3array [ row ?nth CHAR: * = [ flowers 1 + flowers! ] when ] each
        ] :> row-checker
        j i garden nth nth CHAR: * = [
          i 1 - i i 1 + 3array [ garden ?nth row-checker when* ] each
          flowers [ 0 = ] [ drop CHAR: space ] [ >digit ] 1if j i res nth set-nth
        ] unless
      ] each
    ] each
    res ;
