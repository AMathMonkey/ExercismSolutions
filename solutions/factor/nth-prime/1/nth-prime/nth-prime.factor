USING: kernel typed math lists lists.lazy math.primes sequences ;
IN: nth-prime

TYPED:: nth-prime ( n: integer -- prime: integer )
    n 1 < [ "there is no zeroth prime" throw ] when
    2 lfrom [ prime? ] lfilter n 1 - swap lnth ;
