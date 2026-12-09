USING: kernel math math.bitwise arrays sequences sequences.extras combinators.short-circuit sets pair-rocket lazy ;
IN: dominoes

:: (can-chain?) ( first* prev remaining -- ? )
    remaining members [ prev first* = ] [
        [
            dup [ remaining remove-first ] curry <lazy> :> new-remaining
            [
                [ first prev = ] => 
                [ first* swap second new-remaining force (can-chain?) ] 
                1&&
            ] =>
            [
                [ second prev = ] => 
                [ first* swap first new-remaining force (can-chain?) ]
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
