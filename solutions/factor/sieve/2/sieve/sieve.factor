USING: kernel math arrays sequences ranges ;
IN: sieve

:: primes ( limit -- primes )
    limit 1 + f <array> :> marks
    2 limit 1 <range> [| n |
      n marks nth [
        n 2 * [ dup limit > ] [ dup t swap marks set-nth n + ] until drop
      ] unless
    ] each 
    2 limit 1 <range> [ marks nth not ] filter ;
