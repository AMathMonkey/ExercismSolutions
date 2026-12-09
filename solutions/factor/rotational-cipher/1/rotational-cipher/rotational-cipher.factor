USING: kernel math sequences unicode pair-rocket combinators ;
IN: rotational-cipher

: rotate ( text key -- cipher )
    swap [ 
      { 
        [ dup LETTER? ] => [ CHAR: A ]
        [ dup letter? ] => [ CHAR: a ]
        [ f ]
      } cond
      [ [ - over + 26 mod ] [ + ] bi ] when*
    ] map nip ;
