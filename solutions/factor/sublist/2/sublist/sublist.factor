USING: kernel math sequences ;
IN: sublist

SYMBOLS: equal sublist superlist unequal ;

: relation ( list-one list-two -- result )
    [ = ] [ 2drop equal ] [
      [ [ length ] bi@ < ] [ sublist -rot ] [ swap superlist -rot ] 2if
      subseq? [ drop unequal ] unless
    ] 2if ;
