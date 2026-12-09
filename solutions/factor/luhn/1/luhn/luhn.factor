USING: kernel math math.functions math.order sequences continuations combinators.smart ;
IN: luhn

:: valid? ( value -- ? )
    0 :> digits!
    [
      value reverse 
      [| d |
        d CHAR: 0 -
        [ 0 9 between? ] 
        [
          digits even? [ 2 * [ 9 > ] [ 9 - ] 1when ] unless
          digits 1 + digits!
        ] 
        [ drop d CHAR: space = [ 0 ] [ "invalid char" throw ] if ] 
        smart-if
      ] map-sum 
      10 divisor? digits 1 > and
    ] 
    [ drop f ] 
    recover ;
