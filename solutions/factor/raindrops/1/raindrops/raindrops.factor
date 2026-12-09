USING: kernel math.functions assocs sequences math.parser ;
IN: raindrops

: convert ( n -- str )
    dup
    { 
      { 3 "Pling" } 
      { 5 "Plang" } 
      { 7 "Plong" } 
    } 
    [ drop swap divisor? ] with assoc-filter
    values [ number>string ] [ concat nip ] if-empty ;
