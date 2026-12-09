USING: kernel accessors assocs assocs.extras sorting sequences math.order ;
IN: grade-school

TUPLE: school students ;

: <school> ( -- school )
    H{ } clone school boa ;

: add-student ( school name grade -- ? )
    rot students>> swapd ?set-once-at nip ;

: roster ( school -- names )
    students>> >alist
    [
        2dup [ second ] compare
        [ +eq+ = ] [ drop [ first ] compare ] [ 2nip ] 1if 
    ] sort-with keys ;

: grade ( school n -- names )
    swap students>> [ = ] with filter-values keys sort ;
