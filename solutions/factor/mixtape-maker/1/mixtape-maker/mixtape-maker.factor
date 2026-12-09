USING: kernel math.combinatorics sequences arrays ;
IN: mixtape-maker

: count-combinations ( n k -- count )
    nCk ;

: count-permutations ( n k -- count )
    nPk ;

: list-combinations ( seq k -- combinations )
    all-combinations ;

: list-permutations ( seq -- permutations )
    all-permutations ;

: combinations-summing-to ( seq k target -- combinations )
    [ swap sum = ] curry filter-combinations >array ;
