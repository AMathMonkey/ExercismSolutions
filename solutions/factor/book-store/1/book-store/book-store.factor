USING: kernel math math.statistics math.combinatorics combinators sequences pair-rocket ranges assocs ;
IN: book-store

<PRIVATE

CONSTANT: discount-factors { 5 => [ 0.75 ] 4 => [ 0.8 ] 3 => [ 0.9 ] 2 => [ 0.95 ] 1 => [ 1 ] }

MEMO: index-combinations ( -- arr )
    5 [1..b] all-subsets harvest ;

MEMO: price ( n-books -- cents )
    [ 800 * ] [ discount-factors case ] bi * >integer ;

MEMO: (total) ( histogram -- cents )
    [ [ zero? ] all-values? ] [ drop 0 ] [
        index-combinations [
            swap
            [ extract-keys [ zero? ] any-value? not ] [
                [ drop length price ] [ clone swap [ over -1 -rot at+ ] each ] 2bi (total) +
            ] [ 2drop f ] 2if
        ] with map sift minimum
    ] 1if ;

PRIVATE>

: total ( basket -- cents )
    5 [1..b] [ drop 0 ] H{ } zip-with-as swap histogram!
    (total) ;
