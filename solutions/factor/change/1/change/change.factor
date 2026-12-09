USING: kernel sequences sequences.extras sorting math sets ;
IN: change

ERROR: cannot-make-change ;

MEMO:: (find-fewest-coins) ( coins target -- result )
    target 0 = [ { } ] [         
        coins [ target > ] drop-while
        [ f ] [| new-coins |
            new-coins [| coin |
                new-coins target coin - (find-fewest-coins) [ coin suffix ] [ f ] if*
            ] map sift
            [ f ] [ shortest ] if-empty 
        ] if-empty
    ] if ;

: find-fewest-coins ( coins target -- result )
    [ members inv-sort ] dip (find-fewest-coins) [ cannot-make-change ] unless* ;
