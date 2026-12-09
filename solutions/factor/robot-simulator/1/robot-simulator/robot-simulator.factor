USING: kernel math sequences assocs sets accessors combinators pair-rocket ;
IN: robot-simulator

SYMBOLS: north east south west ;
TUPLE: robot { x integer } { y integer } { direction initial: north } ;
C: <robot> robot

: rotate ( robot way -- robot )
    {
      CHAR: L => [ { north => west east => north south => east west => south } ]
      CHAR: R => [ { north => east east => south south => west west => north } ]
    } case swap [ of ] change-direction ;

: advance ( robot -- robot )
    dup direction>> {
      north => [ [ 1 + ] change-y ]
      east => [ [ 1 + ] change-x ]
      south => [ [ 1 - ] change-y ]
      west => [ [ 1 - ] change-x ]
    } case ;

: move ( robot instructions -- robot )
    [ [ "LR" in? ] [ rotate ] [ drop advance ] 1if ] each ;
