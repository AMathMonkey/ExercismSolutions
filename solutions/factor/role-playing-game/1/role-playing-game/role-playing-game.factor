USING: kernel math math.order accessors ;
IN: role-playing-game

TUPLE: player
  name
  { level initial: 0 }
  { health initial: 100 }
  mana ;

: introduce ( player -- string )
    name>> "Mighty Magician" or ;

: revive ( player -- player' )
    [ health>> zero? ] 1check 
    [ clone 100 >>health 100 >>mana ] [ drop f ] if ;

: take-damage ( player damage -- player' )
    [ [-] ] curry change-health ;
