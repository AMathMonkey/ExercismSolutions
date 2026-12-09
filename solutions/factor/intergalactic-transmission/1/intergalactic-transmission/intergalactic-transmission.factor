USING: kernel math.bits sequences sequences.extras math grouping combinators.short-circuit ;
IN: intergalactic-transmission

: transmit-sequence ( message -- sequence )
    [ 8 <bits> reverse ] map-concat 7 group
    [ reverse 7 f pad-head [ [ ] count ] [ swap even? not prefix ] bi bits>number ] map ;

: decode-message ( sequence -- message )
    [ 
        8 <bits>
        [ [ ] count even? ] [ "wrong parity" throw ] 1unless
        rest reverse
    ] map-concat 8 group 
    [ reverse 8 f pad-head bits>number ] map
    dup { [ length 1 > ] [ last 0 = ] } 1&& [ but-last ] when ;
