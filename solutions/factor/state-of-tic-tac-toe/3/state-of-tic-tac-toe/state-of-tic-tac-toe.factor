USING: kernel sequences math math.matrices math.statistics arrays continuations assocs combinators.short-circuit ;
IN: state-of-tic-tac-toe

:: who-won ( board -- str )
    board ! rows
    board flip ! cols
    3 <iota> [ dup [ 2 swap - ] 2keep [ 2array ] 2bi@ 2array board matrix-nths ] map flip ! the two diagonals
    3array concat ! array of all possible winning lines
    "XO" [ swap [ [ = ] with all? ] with any? ] with filter ;

:: gamestate ( board -- state )
    board concat histogram :> counts
    CHAR: X CHAR: O [ counts at 0 or ] bi@ :> ( xs os )
    xs os - 1 > [ "Wrong turn order: X went twice" throw ] when
    os xs - 1 > [ "Wrong turn order: O went twice" throw ] when
    xs 1 + os = [ "Wrong turn order: O started" throw ] when
    
    board who-won
    dup {
        [ length 1 > ]
        [ "X" = xs 1 - os = not and ]
        [ "O" = xs os = not and ] 
    } 1|| 
    [ "Impossible board: game should have ended after the game was won" throw ] when
    
    [ CHAR: space counts at [ "ongoing" ] [ "draw" ] if ] 
    [
        ! " wins" append ! This would say who won, which would be nice
        drop "win" 
    ] if-empty ;
