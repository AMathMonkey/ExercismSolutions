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
      dup cardinality :> prev
      dup members [ relay-map at over adjoin-all ] each 
      [ cardinality prev = not ] 1check
    ] loop ;
