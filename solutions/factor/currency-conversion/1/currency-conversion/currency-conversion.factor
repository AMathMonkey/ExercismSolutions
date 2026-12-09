USING: kernel math math.functions math.order ;
IN: currency-conversion

: exchange-money ( budget exchange-rate -- exchanged )
    /f 100 * round 100 /f ;

: get-change ( budget exchanging-value -- change )
    - ;

: value-of-bills ( denomination number-of-bills -- value )
    * ;

: number-of-bills ( amount denomination -- bills )
    /i ;

: leftover-of-bills ( amount denomination -- leftover )
    mod ;

: exchangeable-value ( denomination budget spread exchange-rate -- value )
    swap 100 + 100 /f * exchange-money over number-of-bills value-of-bills ;

: safe-change ( budget exchanging-value -- change )
    get-change 0 max ;

: cap-spend ( budget price -- spend )
    min ;
