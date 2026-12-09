USING: kernel math math.statistics concurrency.combinators sequences assocs.extras unicode ;
IN: parallel-letter-frequency

: calculate-frequencies ( texts -- counts )
    [ >lower [ Letter? ] filter histogram ] parallel-map 
    H{ } clone [ [ + ] assoc-merge! ] reduce ;
