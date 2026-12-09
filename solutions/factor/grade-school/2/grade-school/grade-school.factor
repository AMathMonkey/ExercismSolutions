USING: kernel accessors assocs assocs.extras sorting arrays sequences ;
IN: grade-school

TUPLE: school students ;

: <school> ( -- school )
    H{ } clone school boa ;

: add-student ( school name grade -- ? )
    rot students>> swapd ?set-once-at nip ;

: roster ( school -- names )
    students>> >alist
    [ first2 swap 2array ] sort-by keys ;

: grade ( school n -- names )
    swap students>> [ = ] with filter-values keys sort ;
