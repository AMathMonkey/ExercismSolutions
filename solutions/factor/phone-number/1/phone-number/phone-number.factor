USING: kernel sequences math splitting combinators.short-circuit ascii ;
IN: phone-number

ERROR: invalid-phone-number ;

: clean ( phrase -- digits )
    [ digit? ] filter
    [ length 11 = ] [ "1" ?head drop ] 1when 
    { [ length 10 = ] [ { 0 3 } swap nths [ CHAR: 2 >= ] all? ] [ ] } 1&& 
    [ invalid-phone-number ] unless* ;
