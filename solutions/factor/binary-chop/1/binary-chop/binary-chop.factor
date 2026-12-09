USING: kernel math math.order combinators sequences pair-rocket ;
IN: binary-chop

ERROR: value-not-in-array ;

:: (find) ( array value start end -- start end index/f )
    start end > [ value-not-in-array ] when
    end start - 2 /i start +
    dup array nth value <=>
    { 
      +lt+ => [ 1 + end f ]
      +gt+ => [ 1 - start swap f ]
      +eq+ => [ f f rot ]
    } case ;

:: find ( array value -- index )
    0 array length 1 -
    f :> res!
    [ [ array value ] 2dip (find) dup res! not ] loop
    2drop res ;
