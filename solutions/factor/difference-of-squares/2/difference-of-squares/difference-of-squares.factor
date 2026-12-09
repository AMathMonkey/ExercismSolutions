USING: kernel math ;
IN: difference-of-squares

: square-of-sum ( n -- m )
    [ ] [ 1 + ] bi * 
    2 /i sq ;

: sum-of-squares ( n -- m )
    [ ] [ 1 + ] [ 2 * 1 + ] tri * *
    6 /i ;

: difference-of-squares ( n -- m )
    [ square-of-sum ] [ sum-of-squares ] bi - ;
