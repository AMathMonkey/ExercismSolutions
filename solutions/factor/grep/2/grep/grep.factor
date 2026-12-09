USING: kernel math math.parser io.encodings.utf8 io.files sequences sequences.extras unicode sets ;
IN: grep

<PRIVATE

: filter-files ( files pred -- files' )
    '[ utf8 file-lines _ any? ] filter ; inline

: format-match ( line i file -- str )
    [ [ 1 + number>string ":" rot 3append ] when* ] dip
    [ ":" rot 3append ] when* ;

: line-matches? ( line pattern case-insensitive entire -- ? )
    [ [ [ >case-fold ] bi@ ] when ] dip
    [ = ] [ subseq-of? ] if ;

PRIVATE>

:: grep ( pattern flags files -- lines )
    "-n" flags in? :> prepend-n
    "-l" flags in? :> only-names
    "-i" flags in? :> case-insensitive
    "-v" flags in? :> invert
    "-x" flags in? :> entire
    files length 1 > :> prepend-file
    [ pattern case-insensitive entire line-matches? ] :> pred
    files
    only-names [ pred filter-files ] [
        [| file |
            file utf8 file-lines [| line i |
                line pred curry call invert xor
                [ line prepend-n i and prepend-file file and format-match ] [ f ] if                
            ] map-index sift         
        ] map-concat
    ] if ;
