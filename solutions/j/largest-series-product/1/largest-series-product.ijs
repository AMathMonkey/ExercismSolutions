require 'general/unittest'

DIGITS =: 10{.(i.&'0'}.])a.

largest_product =: [: >./ [ */\ DIGITS i. ]
