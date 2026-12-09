USING: kernel sequences assocs ;
IN: hamming

: distance ( strand1 strand2 -- n )
    [ [ length ] bi@ = ] 
    [ "strands must be of equal length" throw ] 
    2unless 
    zip [ first2 = not ] count ;
