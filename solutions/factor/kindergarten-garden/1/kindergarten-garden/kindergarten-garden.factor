USING: kernel math pair-rocket assocs sequences sequences.extras splitting ;
IN: kindergarten-garden

: lookup ( letter -- plant )
    { 
      CHAR: C => "clover"
      CHAR: G => "grass"
      CHAR: R => "radishes"
      CHAR: V => "violets"
    } at ;

: student>index ( student -- n )
    first CHAR: A -  2 * ;

: plants ( diagram student -- plants )
    student>index dup 2 + rot "\n" split 
    [ [ 2dup ] dip <slice> [ lookup ] { } map-as ] map-concat 2nip ;
