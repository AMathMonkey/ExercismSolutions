USING: kernel math sequences ;
IN: sublist

SYMBOLS: equal sublist superlist unequal ;

: relation ( list-one list-two -- result )
    [ = ] [ 2drop equal ] [
      [ [ length ] bi@ < ] [ sublist ] [ swap superlist ] 2if -rot
      subseq? [ drop unequal ] unless
    ] 2if ;
