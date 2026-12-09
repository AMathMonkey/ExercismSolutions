USING: kernel math sequences circular strings ranges arrays ;
IN: rail-fence-cipher

: get-rail-indices ( rails -- indices )
    [0..b) dup reverse rest but-last append <circular> ;

:: write-on-rails ( msg rails -- rail-array )
    rails [ V{ } clone ] replicate :> rail-array
    rails get-rail-indices :> rail-indices
    msg [
        rail-indices nth rail-array nth push
    ] each-index
    rail-array ;

: encode ( msg rails -- cipher )
    write-on-rails concat >string ;

:: decode ( msg rails -- plain )
    msg rails write-on-rails [ length ] map
    { { } msg } [ [ first2 ] dip cut [ suffix ] dip 2array ] reduce first :> rail-array
    "" :> res!
    rails get-rail-indices :> rail-indices
    msg length [ 
        rail-indices nth rail-array [ unclip res swap suffix res! ] change-nth
    ] each-integer 
    res ;
