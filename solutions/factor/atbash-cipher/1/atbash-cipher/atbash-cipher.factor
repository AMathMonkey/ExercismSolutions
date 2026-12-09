USING: kernel ascii sequences math grouping splitting ;
IN: atbash-cipher

: decode ( phrase -- str )
    [ alpha? ] filter 
    [ [ letter? ] [ CHAR: a - CHAR: z swap - ] 1when ] map ;

: encode ( phrase -- str )
    >lower decode 5 group join-words ;
