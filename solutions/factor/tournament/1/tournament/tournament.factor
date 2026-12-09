USING: kernel math math.order splitting sequences assocs generalizations 
    pair-rocket accessors combinators sorting sequences.generalizations formatting ;
IN: tournament

TUPLE: team wins draws losses ;
C: <team> team

: points ( team -- n )
    [ wins>> 3 * ] [ draws>> ] bi + ;

: played ( team -- n )
    [ wins>> ] [ losses>> ] [ draws>> ] tri + + ;

: won ( team -- )
    [ 1 + ] change-wins drop ;

: lost ( team -- )
    [ 1 + ] change-losses drop ;

: drew ( team -- )
    [ 1 + ] change-draws drop ;
    
: tally ( rows -- lines )
    H{ } clone swap
    [
      ";" split first3
      4 npick [ [ drop 0 0 0 <team> ] cache ] curry
      swap [ bi@ ] dip
      {
        "draw" => [ [ drew ] bi@ ]
        "win" => [ [ won ] [ lost ] bi* ]
        "loss" => [ [ lost ] [ won ] bi* ]
      } case
    ] each
    [ 
      { [ played ] [ wins>> ] [ draws>> ] [ losses>> ] [ points ] } cleave
      6 narray
    ] { } assoc>map 
    [ 
      2dup [ 5 swap nth ] bi@ >=< 
      [ +eq+ = ] [ drop [ first ] bi@ <=> ] [ 2nip ] 1if 
    ] sort-with
    [ "%-30s | %2d | %2d | %2d | %2d | %2d" vsprintf ] map 
    "Team" "MP" "W" "D" "L" "P" 
    "%-30s | %2s | %2s | %2s | %2s | %2s" sprintf prefix ;
