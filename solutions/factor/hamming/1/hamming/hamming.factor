USING: kernel sequences assocs ;
IN: hamming

: distance ( strand1 strand2 -- n )
    [ [ length ] bi@ = [ "strands must be of equal length" throw ] unless ] 2keep 
    zip [ first2 = not ] count ;
