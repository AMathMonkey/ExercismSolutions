USING: kernel assocs sequences unicode arrays ;
IN: etl

: transform ( legacy -- new )
    [| score letters |
      letters [ >lower score 2array ] map
    ] { } assoc>map assoc-union-all ;
