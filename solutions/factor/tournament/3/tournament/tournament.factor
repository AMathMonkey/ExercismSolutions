USING: kernel math math.order splitting sequences assocs generalizations 
    pair-rocket accessors combinators combinators.short-circuit 
    sorting sequences.generalizations formatting ;
IN: tournament

TUPLE: team { wins integer } { draws integer } { losses integer } ;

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

MEMO: header ( -- s )
    "Team" "MP" "W" "D" "L" "P" 
    "%-30s | %2s | %2s | %2s | %2s | %2s" sprintf ;

: tally ( rows -- lines )
    H{ } clone swap
    [
      ";" split first3
      4 npick [ [ drop team new ] cache ] curry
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
      { 
        [ [ 5 swap nth ] bi@ >=< [ +eq+ = not ] 1guard ]
        [ [ first ] bi@ <=> ]
      } 2|| 
    ] sort-with
    [ "%-30s | %2d | %2d | %2d | %2d | %2d" vsprintf ] map 
    header prefix ;
