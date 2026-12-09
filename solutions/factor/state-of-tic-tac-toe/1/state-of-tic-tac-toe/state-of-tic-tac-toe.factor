USING: kernel sequences math math.matrices math.statistics arrays strings continuations assocs combinators.short-circuit ;
IN: state-of-tic-tac-toe

:: who-won ( board -- str )
    board
    board flip [ >string ] map
    3 [ dup 2array ] map-integers board matrix-nths >string 1array
    3 [ dup 2 swap - 2array ] map-integers board matrix-nths >string 1array
    4array concat :> win-lines
    "XO" [ win-lines [ [ = ] with all? ] with any? ] filter ;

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
    [ CHAR: space counts at [ "ongoing" ] [ "draw" ] if ] [ drop "win" ] if-empty ;
