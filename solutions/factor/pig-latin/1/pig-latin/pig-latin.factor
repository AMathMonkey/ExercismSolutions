USING: kernel math sequences splitting strings sequences.extras arrays sets namespaces prettyprint ;
IN: pig-latin

SYMBOLS: vowels-and-y rule-1-prefixes ;

"aeiou" dup
fast-set CHAR: y over adjoin vowels-and-y set-global
[ 1string ] { } map-as { "xr" "yt" } append rule-1-prefixes set-global

: consonant-cluster-len ( word -- n )
    [ vowels-and-y get-global [ in? ] curry 1 -rot find-from drop ] keep
    [ [ [ 1 - ] [ 1 + ] bi ] dip safe-subseq "qu" = ] keepd swap [ 1 + ] when ;

: translate-one ( word -- result )
    [ rule-1-prefixes get-global [ ?head nip ] with any? ]
    [ "ay" append ]
    [ dup consonant-cluster-len cut swap "ay" 3append ]
    1if ;

: translate ( phrase -- result )
    split-words [ translate-one ] map join-words ;
