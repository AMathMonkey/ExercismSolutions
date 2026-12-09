USING: kernel math grouping sequences ;
IN: series

: slices ( series length -- slices )
    [ drop length 1 < ] [ "series cannot be empty" throw ] 2when
    [ [ length ] dip < ] [ "slice length cannot be greater than series length" throw ] 2when
    [ 0 < ] [ "slice length cannot be negative" throw ] 1when
    [ 0 = ] [ "slice length cannot be zero" throw ] 1when
    clump ;
