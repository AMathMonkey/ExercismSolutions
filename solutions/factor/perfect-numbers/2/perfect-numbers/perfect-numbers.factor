USING: kernel math math.order sequences combinators pair-rocket math.primes.factors ;
IN: perfect-numbers

: classify ( n -- str )
    [ 0 <= ] [ "Classification is only possible for positive integers." throw ] 1when
    [ divisors but-last-slice sum ] keep <=> { 
      +gt+ => [ "abundant" ]
      +lt+ => [ "deficient" ]
      +eq+ => [ "perfect" ]
    } case ;
