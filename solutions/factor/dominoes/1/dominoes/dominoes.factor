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
        [ [ -4 shift ] keep [ 4 bits ] bi@ 2array ] map 
        dup :> remaining
        [
            [ [ first ] [ second ] [ remaining remove-first ] tri (can-chain?) ] => 
            [ [ second ] [ first ] [ remaining remove-first ] tri (can-chain?) ] 1||
        ] any?
    ] if-empty ;
