USING: kernel math math.order math.parser 
  splitting.monotonic sequences sequences.extras sequences.repeating unicode ;
IN: run-length-encoding

: encode ( str -- encoded )
    [ = ] monotonic-split 
    [ 
      [ length [ 1 > ] [ number>string ] [ drop "" ] 1if ]
      [ 1 head ] bi append
    ] "" map-concat-as ;

: decode ( str -- decoded )
    [ 
      [ [ digit? ] both? ] 
      [ [ digit? ] bi@ not and ] 
      2bi or
    ] monotonic-split
    [ 
      [ digit? not ] cut-when swap
      [ 1 ] [ string>number ] if-empty repeat
    ] "" map-concat-as ;
