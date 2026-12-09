USING: kernel math math.parser io.encodings.utf8 io.files sequences sequences.extras unicode sets ;
IN: grep

:: line-matches? ( line pattern case-insensitive entire -- ? )
    pattern line 
    case-insensitive [ [ >case-fold ] bi@ ] when
    entire [ = ] [ subseq? ] if ;

:: grep ( pattern flags files -- lines )
    "-n" flags in? :> prepend-n
    "-l" flags in? :> only-names
    "-i" flags in? :> case-insensitive
    "-v" flags in? :> invert
    "-x" flags in? :> entire
    files length 1 > :> prepend-file
    only-names [
        files [
            utf8 file-lines [ pattern case-insensitive entire line-matches? ] any?
        ] filter
    ] [
        files [| file |
            file utf8 file-lines [| line i |
                line pattern case-insensitive entire line-matches? invert [ not ] when
                [ 
                    line 
                    prepend-n [ i 1 + number>string ":" rot 3append ] when
                    prepend-file [ file ":" rot 3append ] when
                ] [ f ] if
            ] map-index sift         
        ] map-concat
    ] if ;
