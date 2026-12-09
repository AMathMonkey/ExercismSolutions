USING: kernel namespaces random ranges sequences accessors sets generalizations ;
IN: robot-name

SYMBOL: used-names

HS{ } clone used-names set-global

TUPLE: robot name ;

<PRIVATE
: random-name ( -- name )
    2 CHAR: A CHAR: Z 
    3 CHAR: 0 CHAR: 9
    [ [a..b] [ random ] curry replicate ] 3 2 mnapply
    "" append-as ;

: unique-name ( -- name )
    [ random-name [ used-names get-global in? ] 1check ] [ drop ] while
    [ used-names get-global adjoin ] keep ;
PRIVATE>

: <robot> ( -- robot )
     unique-name robot boa ;

: reset-name ( robot -- )
    [ name>> used-names get-global delete ] [ unique-name swap name<< ] bi ;
