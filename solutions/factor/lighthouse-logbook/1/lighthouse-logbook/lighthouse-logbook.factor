USING: kernel sets hash-sets assocs sequences ;
IN: lighthouse-logbook

: empty-log ( -- log )
    HS{ } clone ;

: sight ( log callsign -- )
    swap adjoin ;

: seen? ( log callsign -- ? )
    swap in? ;

: forget-sighting ( log callsign -- )
    swap delete ;

: unique-count ( log -- n )
    cardinality ;

:: reachable ( start relay-map -- visited )
    empty-log start over adjoin
    [ 
      dup :> prev
      members [ [ relay-map at ] keep swap >hash-set [ adjoin ] keep ] map union-all
      dup prev set= not
    ] loop ;
