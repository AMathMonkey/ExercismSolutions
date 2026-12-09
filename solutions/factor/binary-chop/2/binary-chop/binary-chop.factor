USING: kernel math math.order combinators sequences pair-rocket ;
IN: binary-chop

ERROR: value-not-in-array ;

:: (find) ( array value start end -- index )
    start end > [ value-not-in-array ] when
    end start - 2 /i start +
    dup array nth value <=>
    { 
      +lt+ => [ 1 + end [ array value ] 2dip (find) ]
      +gt+ => [ 1 - start swap [ array value ] 2dip (find) ]
      +eq+ => [ ]
    } case ;

: find ( array value -- index )
    0 pick length 1 - (find) ;
