USING: kernel math math.parser math.order ranges sequences pair-rocket arrays combinators combinators.short-circuit ;
IN: palindrome-products

: palindrome? ( n -- ? )
    number>string dup reverse = ;

:: solve ( mn mx comp -- res factors )
    mn mx <= [ "min must be <= max" throw ] unless
    f V{ } clone :> ( res! facs )
    mn mx [a..b] [
        dup mx [a..b] [
            2dup :> ( i j )
            * :> prod
            {
                [ prod res = ] => [ i j 2array facs push ]
                [ [ res [ prod swap <=> comp eq? ] [ t ] if* ] => [ prod palindrome? ] 0&& ] => [ 
                    prod res!
                    facs delete-all 
                    i j 2array facs push 
                ]
                [ ]
            } cond
        ] with each
    ] each
    res facs >array ;

: smallest ( mn mx -- value factors )
    +lt+ solve ;

: largest ( mn mx -- value factors )
    +gt+ solve ;
