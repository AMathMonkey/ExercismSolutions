USING: kernel combinators math sequences pair-rocket ;
IN: roman-numerals

: roman ( n -- str )
    {
        [ dup 1000 >= ] => [ 1000 - roman "M" prepend ]
        [ dup 900 >= ] => [ 900 - roman "CM" prepend ]
        [ dup 500 >= ] => [ 500 - roman "D" prepend ]
        [ dup 400 >= ] => [ 400 - roman "CD" prepend ]
        [ dup 100 >= ] => [ 100 - roman "C" prepend ]
        [ dup 90 >= ] => [ 90 - roman "XC" prepend ]
        [ dup 50 >= ] => [ 50 - roman "L" prepend ]
        [ dup 40 >= ] => [ 40 - roman "XL" prepend ]
        [ dup 10 >= ] => [ 10 - roman "X" prepend ]
        [ dup 9 >= ] => [ 9 - roman "IX" prepend ]
        [ dup 5 >= ] => [ 5 - roman "V" prepend ]
        [ dup 4 >= ] => [ 4 - roman "IV" prepend ]
        [ dup 1 >= ] => [ 1 - roman "I" prepend ]
        [ drop "" ]
    } cond ;
