USING: kernel math sequences ;
IN: prime-factors

:: factors ( n -- factors )
    n :> n!
    { } clone
    [ n 1 > ] [
      2 
      [ n over mod zero? ] [ 1 + ] until 
      [ suffix ] keep 
      n swap / n! 
    ] while ;
