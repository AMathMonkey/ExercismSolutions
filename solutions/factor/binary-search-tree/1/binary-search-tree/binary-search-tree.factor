USING: kernel accessors sequences arrays math.order ;
IN: binary-search-tree

SYMBOLS: +left+ +right+ ;

TUPLE: bst ;
TUPLE: leaf < bst ;
TUPLE: branch < bst data left right ;

<PRIVATE

: <branch> ( data -- branch )
    leaf new dup branch boa ;

: find-insertion-point ( data tree -- branch side )
    [ data>> before=? ] [
        [ nip left>> leaf? ] 
        [ nip +left+ ] 
        [ left>> find-insertion-point ] 2if
    ] [
        [ nip right>> leaf? ] 
        [ nip +right+ ] 
        [ right>> find-insertion-point ] 2if
    ] 2if ;

PRIVATE>

: <bst> ( data-seq -- tree )
    [ leaf new ] [
        unclip <branch>
        [ 
            [
                over <branch> -rot
                find-insertion-point
                +left+ eq? [ left<< ] [ right<< ] if
            ] curry each
        ] keep
    ] if-empty ;

GENERIC: sorted-data ( tree -- seq )

M: leaf sorted-data
    drop { } ;

M: branch sorted-data
    [ left>> sorted-data ] 
    [ data>> 1array ] 
    [ right>> sorted-data ]
    tri 3append ;
