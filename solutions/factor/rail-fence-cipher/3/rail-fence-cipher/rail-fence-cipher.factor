USING: kernel math math.statistics sequences circular strings ranges arrays splitting ;
IN: rail-fence-cipher

: get-rail-indices ( rails -- indices )
    [0..b) dup reverse rest but-last append <circular> ;

:: write-on-rails ( msg rails -- rail-array )
    rails { } <array> :> rail-array
    rails get-rail-indices :> rail-indices
    msg [ rail-indices nth rail-array [ swap suffix ] change-nth ] each-index
    rail-array ;

: encode ( msg rails -- cipher )
    write-on-rails concat >string ;

:: decode ( msg rails -- plain )
    msg dup rails write-on-rails [ length ] map cum-sum
    split-indices :> rail-array
    rails get-rail-indices :> rail-indices
    msg length <iota> "" [ 
        rail-indices nth rail-array [ unclip swap ] change-nth suffix
    ] reduce ;
