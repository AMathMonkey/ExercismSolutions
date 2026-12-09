USING: kernel math math.matrices math.functions math.parser splitting sequences ranges ;
IN: ocr-numbers

<PRIVATE

CONSTANT: flattened-nums {
    " _ | ||_|"
    "     |  |"
    " _  _||_ "
    " _  _| _|"
    "   |_|  |"
    " _ |_  _|"
    " _ |_ |_|"
    " _   |  |"
    " _ |_||_|"
    " _ |_| _|"
}

: read-one-number ( rows i j -- n )
    [ dup 2 + [a..b] swap rows ] dip dup 2 + [a..b] swap [ nths ] with map "" join 
    flattened-nums index [ CHAR: 0 + ] [ CHAR: ? ] if* ;

: check-dimensions ( n m -- )
    [ 4 divisor? [ "Number of input lines is not a multiple of four" throw ] unless ]
    [ 3 divisor? [ "Number of input columns is not a multiple of three" throw ] unless ]
    bi* ;
    
PRIVATE>

: convert ( rows -- str )
    dup dimension first2 [ check-dimensions ] 2keep
    [ 1 - 0 swap ] bi@ [ 4 <range> ] [ 3 <range> ] 2bi*
    [ [ read-one-number ] 2with map ] curry with map "," join ;
