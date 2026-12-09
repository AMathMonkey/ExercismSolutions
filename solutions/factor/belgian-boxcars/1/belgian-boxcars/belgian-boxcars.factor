USING: kernel grouping splitting splitting.monotonic sets ;
IN: belgian-boxcars

: couple ( cars n -- trains )
    group ;

: peek-couplings ( cars -- pairs )
    2 clump ;

: split-at-junctions ( cars junctions -- legs )
    swap [ over in? ] split-when nip ;

: coalesce-cargo ( cars -- runs )
    [ = ] monotonic-split ;
