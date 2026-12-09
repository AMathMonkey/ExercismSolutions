USING: kernel math math.parser math.order math.functions sequences combinators pair-rocket ranges ;
IN: perfect-numbers

: classify ( n -- str )
    [ 0 <= ] [ "Classification is only possible for positive integers." throw ] 1when
    [ dup [1..b) [ dupd divisor? ] filter sum nip ] keep <=> { 
      +gt+ => [ "abundant" ]
      +lt+ => [ "deficient" ]
      +eq+ => [ "perfect" ]
    } case ;
