USING: kernel assocs sequences unicode ;
IN: etl

: transform ( legacy -- new )
    [| score letters |
      letters [ >lower score ] H{ } map>assoc
    ] { } assoc>map assoc-union-all ;
