USING: kernel math grouping unicode sequences math.parser math.order sequences.extras continuations ;
IN: largest-series-product

ERROR: invalid-input ;

: largest-product ( digits span -- product )
    [ 0 < ] [ invalid-input ] 1when
    [ [ length ] dip < ] [ invalid-input ] 2when
    [ zero? ] [ 2drop 1 ] [
      clump [ >graphemes [ string>number [ invalid-input ] unless* ] map-product ] map-maximum
    ] 1if ;
