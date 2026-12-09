USING: kernel math math.bitwise arrays sequences sequences.extras combinators.short-circuit sets pair-rocket ;
IN: dominoes

:: (can-chain?) ( first* prev remaining -- ? )
    remaining members [ prev first* = ] [
        [
            [
                [ first prev = ] => 
                [ [ second ] [ remaining remove-first ] bi first* -rot (can-chain?) ] 
                1&&
            ] =>
            [
                [ second prev = ] => 
                [ [ first ] [ remaining remove-first ] bi first* -rot (can-chain?) ]
                1&&
            ] 1||
        ] any?
    ] if-empty ;

:: can-chain? ( dominoes -- ? )
    dominoes [ t ] [
        [ [ -4 shift ] keep [ 4 bits ] bi@ 2array ] map dup
        [
            swap remove-nth
            [ [ first2 ] dip (can-chain?) ] => 
            [ [ first2 swap ] dip (can-chain?) ] 2||
        ] with find-index nip >boolean
    ] if-empty ;
