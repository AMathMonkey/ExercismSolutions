USING: kernel math math.matrices sequences sequences.extras arrays combinators.short-circuit assocs ranges ;
IN: word-search

<PRIVATE

: 2pair-array ( i1 j1 i2 j2 -- arr )
    [ [ 1 + ] bi@ swap 2array ] 2bi@ 2array ;

:: make-position-array ( i j word op -- arr )
     i j 2dup word length 1 - op call 2pair-array ; inline

:: search-rows ( grid word -- pair/f )
    grid [| row i |
        {
            [ row word subseq-index [| j | i j word [ + ] make-position-array ] [ f ] if* ]
            [ row reverse word subseq-index [| j | i row length 1 - j - word [ - ] make-position-array ] [ f ] if* ]
        } 0||
    ] map-find-index 2drop ;

: search-cols ( grid word -- pair/f )
    [ flip ] dip search-rows
    [ [ reverse ] map ] [ f ] if* ;

:: positive-diagonal ( grid i! j! -- seq )
    V{ } clone :> res
    [ i grid length < j 0 grid nth length < and ] [
        i j 2array grid matrix-nth res push
        i 1 + i!
        j 1 + j!
    ] while
    res ;

:: negative-diagonal ( grid i! j! -- seq )
    V{ } clone :> res
    [ i grid length < j 0 >= and ] [
        i j 2array grid matrix-nth res push
        i 1 + i!
        j 1 - j!
    ] while
    res ;

:: search-pos-diags ( grid word -- pair/f )
    grid length [0..b) [ 0 2array ] map
    0 grid nth length [1..b) [ 0 swap 2array ] map
    append
    [ first2 :> ( i j )
        grid i j positive-diagonal :> diag
        {
            [
                diag word subseq-index
                [| offset | i j [ offset + ] bi@ 2dup [ word length 1 - + ] bi@ 2pair-array ]
                [ f ]
                if*
            ]
            [
                diag reverse word subseq-index
                [| offset* | i j [ diag length 1 - + offset* - ] bi@ 2dup [ word length 1 - - ] bi@ 2pair-array ]
                [ f ]
                if*
            ]
        } 0||
    ] map-find drop ;

: add-sub ( a b c -- a+b a-c )
    [ nip + ] [ nipd - ] 3bi ;

:: search-neg-diags ( grid word -- pair/f )
    0 grid nth length :> ncols
    grid length [0..b) [ ncols 1 - 2array ] map
    ncols 1 - [0..b) [ 0 swap 2array ] map
    append
    [ first2 :> ( i j )
        grid i j negative-diagonal :> diag
        {
            [
                diag word subseq-index
                [| offset | i j offset add-sub 2dup word length 1 - add-sub 2pair-array ]
                [ f ]
                if*
            ]
            [
                diag reverse word subseq-index
                [| offset* | i j diag length 1 - offset* - add-sub 2dup word length 1 - neg add-sub 2pair-array ]
                [ f ]
                if*
            ]
        } 0||
    ] map-find drop ;

PRIVATE>

: search ( grid words -- results )
    [
        tuck
        { [ search-rows ] [ search-cols ] [ search-pos-diags ] [ search-neg-diags ] } 2||
    ] with H{ } map>assoc ;
