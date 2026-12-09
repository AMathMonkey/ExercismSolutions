USING: kernel sequences formatting grouping ;
IN: proverb

: recite ( strings -- lines )
    [ { } ] [
       [ 2 clump [ first2 "For want of a %s the %s was lost." sprintf ] map ]
       [ first "And all for the want of a " "." surround ]
       bi suffix  
    ] if-empty ;
