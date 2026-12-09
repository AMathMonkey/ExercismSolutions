USING: kernel math sequences ;
IN: sublist

SYMBOLS: equal sublist superlist unequal ;

: relation ( list-one list-two -- result )
    [ = ] [ 2drop equal ] [
      [ [ length ] bi@ < ] [ swap sublist -rot ] [ superlist -rot ] 2if
      subseq-of? [ drop unequal ] unless
    ] 2if ;
