USING: kernel math sequences ranges formatting arrays ;
IN: food-chain

CONSTANT: animals {
    "fly"
    "spider"
    "bird"
    "cat"
    "dog"
    "goat"
    "cow"
    "horse"
}

CONSTANT: phrases {
    "I don't know why she swallowed the fly. Perhaps she'll die."
    "It wriggled and jiggled and tickled inside her."
    "How absurd to swallow a bird!"
    "Imagine that, to swallow a cat!"
    "What a hog, to swallow a dog!"
    "Just opened her throat and swallowed a goat!"
    "I don't know how she swallowed a cow!"
    "She's dead, of course!"
}

<PRIVATE

: verse ( n -- lines )
    1 -
    [ animals nth "I know an old lady who swallowed a " "." surround ]
    [ phrases nth 2array ]
    [
        [ [ animals length 1 - = ] [ zero? ] bi or ]
        [ drop { } ]
        [
            1 [a..b] [
                [ animals nth ]
                [ 1 - animals nth [ "spider" sequence= ] [ " that wriggled and jiggled and tickled inside her" append ] 1when ]
                bi
                "She swallowed the %s to catch the %s." sprintf
            ] map
            0 phrases nth suffix
        ] 1if
    ] tri append ;

PRIVATE>

: food-chain ( start end -- lines )
    [a..b] [ verse ] map { "" } join ;
