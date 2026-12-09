USING: kernel math math.functions combinators ;
IN: darts

: score ( x y -- n )
    dup * swap dup * + sqrt 
    {
      { [ dup 10 > ] [ drop 0 ] }
      { [ dup 5 > ] [ drop 1 ] }
      { [ dup 1 > ] [ drop 5 ] }
      [ drop 10 ]
    } cond ;
