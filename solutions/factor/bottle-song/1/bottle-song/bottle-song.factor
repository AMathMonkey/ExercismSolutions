USING: kernel math english unicode sequences ranges arrays ;
IN: bottle-song

<PRIVATE
: n-green-bottles ( number -- phrase )
    [ { "no" "one" "two" "three" "four" "five" "six" "seven" "eight" "nine" "ten" } nth ] keep
    " green " "bottle"
    rot 1 = [ pluralize ] unless
    3append ;

:: verse ( number -- lines )
    number n-green-bottles capitalize " hanging on the wall," append dup
    "And if one green bottle should accidentally fall,"
    number 1 - n-green-bottles "There'll be " " hanging on the wall." surround
    4array ;
PRIVATE>

: recite ( start take -- lines )
    dupd - [a..b) [ verse ] map { "" } join ;
