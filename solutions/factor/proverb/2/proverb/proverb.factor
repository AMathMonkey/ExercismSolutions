USING: kernel sequences formatting grouping ;
IN: proverb

: recite ( strings -- lines )
    [ { } ] [
       [ dup rest-slice [ "For want of a %s the %s was lost." sprintf ] 2map ]
       [ first "And all for the want of a " "." surround ]
       bi suffix  
    ] if-empty ;
