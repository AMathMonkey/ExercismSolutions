USING: kernel sets sequences combinators ;
IN: matching-brackets

: paired? ( str -- ? )
    V{ } clone swap 
    [
      {
        { [ dup CHAR: ] = ] [ drop dup [ f ] [ pop CHAR: [ = ] if-empty ] }
        { [ dup CHAR: ) = ] [ drop dup [ f ] [ pop CHAR: ( = ] if-empty ] }
        { [ dup CHAR: } = ] [ drop dup [ f ] [ pop CHAR: { = ] if-empty ] }
        { [ dup "{[(" in? ] [ over push t ] }
        [ drop t ]
      } cond
    ] all? [ empty? ] dip and
 ;
