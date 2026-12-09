USING: kernel math arrays sequences ranges ;
IN: sieve

:: primes ( limit -- primes )
    limit 2 < [ V{ } clone ] [ 
      limit 1 + f <array> :> marks
      2 limit [a..b] [| n |
        n marks nth [
          n 2 * [ dup limit > ] [ dup t swap marks set-nth n + ] until drop
        ] unless
      ] each 
      2 limit [a..b] [ marks nth not ] filter
    ] if ;
