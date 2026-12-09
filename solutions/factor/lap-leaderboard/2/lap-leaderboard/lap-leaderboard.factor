USING: kernel sequences math arrays formatting ;
IN: lap-leaderboard

: assign-bibs ( names -- pairs )
    [ swap 2array ] map-index ;

: lane-labels ( names -- labels )
    [ swap "Lane %d: %s" sprintf ] map-index ;

: tag-racers ( names tag -- tagged )
    '[ _ spin "%s/%d: %s" sprintf ] map-index ;

:: record-finishes ( names ledger -- )
    names [ swap "%d: %s" sprintf ledger push ] each-index ;

:: lap-bells ( laps -- str )
   "" laps [ "ding " append ] times ;
