USING: kernel math ranges sequences sequences.extras formatting ;
IN: twelve-days

CONSTANT: ordinals { "first" "second" "third" "fourth" "fifth" "sixth" "seventh" "eighth" "ninth" "tenth" "eleventh" "twelfth" }
CONSTANT: items { 
    "a Partridge in a Pear Tree"
    "two Turtle Doves"
    "three French Hens"
    "four Calling Birds"
    "five Gold Rings"
    "six Geese-a-Laying"
    "seven Swans-a-Swimming"
    "eight Maids-a-Milking"
    "nine Ladies Dancing"
    "ten Lords-a-Leaping"
    "eleven Pipers Piping"
    "twelve Drummers Drumming"
}

: verse ( n -- line )
    1 -
    [ ordinals nth "On the " " day of Christmas my true love gave to me: " surround ]
    [ 
        [0..b] reverse [ items nth ] map 
        [ length 1 > ] [ [ [ "and " prepend ] change-last ] keep ] 1when
        ", " join "." 3append
    ] bi ;

: recite ( start end -- lines )
    [a..b] [ verse ] map ;
