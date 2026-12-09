USING: kernel math math.vectors sequences ;
IN: pascals-triangle

: next-row ( row -- row' )
  [ 0 prefix ] [ 0 suffix ] bi v+ ;

: rows ( count -- triangle )
    [ 0 = ] [ drop { } ] [
        { { 1 } } swap
        1 -
        [ [ ] [ last next-row ] bi suffix ] times
    ] 1if ;
