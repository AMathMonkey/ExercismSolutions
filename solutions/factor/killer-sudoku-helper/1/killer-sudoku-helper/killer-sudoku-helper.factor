USING: kernel ranges sets math.combinatorics sequences arrays ;
IN: killer-sudoku-helper

: combinations ( sum size exclude -- combos )
    9 [1..b] swap without spin [ [ sum ] dip = ] curry filter-combinations [ >array ] { } map-as ;
