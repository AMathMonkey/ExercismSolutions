USING: kernel math accessors sequences concurrency.combinators threads concurrency.promises concurrency.locks ;
IN: quayside-crew

: weigh-crate ( crate -- weight )
    sum ;

: weigh-all ( crates -- weights )
    [ weigh-crate ] parallel-map ;

TUPLE: crane lock tonnage ;

: <crane> ( -- crane )
    crane new <lock> >>lock 0 >>tonnage ;

: hoist-crate ( weight crane -- )
    dup lock>> [ [ + ] with change-tonnage drop ] with-lock ;

: crane-tonnage ( crane -- tonnage )
    dup lock>> [ tonnage>> ] with-lock ;

: load-cargo ( crates crane -- )
    swap [
      <promise> [
        [ [ weigh-crate swap hoist-crate f ] dip fulfill ] 3curry "" spawn drop 
      ] keep
    ] with map [ ?promise drop ] each ;
