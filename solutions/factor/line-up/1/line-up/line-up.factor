USING: kernel math math.order math.parser formatting combinators sequences ;
IN: line-up

:: ordinal-suffix ( number -- str )
    number 10 mod :> n-mod-10
    { 
      { [ number 100 mod 11 13 between? ] [ "th" ] } 
      { [ n-mod-10 1 = ] [ "st" ] } 
      { [ n-mod-10 2 = ] [ "nd" ] } 
      { [ n-mod-10 3 = ] [ "rd" ] } 
      [ "th" ] 
    } cond ;

: format ( name number -- str )
    dup ordinal-suffix 
    "%s, you are the %d%s customer we serve today. Thank you!" sprintf ;
