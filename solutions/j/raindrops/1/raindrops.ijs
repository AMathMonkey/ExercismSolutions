require 'general/unittest'

SOUNDS =: 'Pling'; 'Plang'; 'Plong'
FACTORS =: 3 5 7

getstr =: [: ;@#&SOUNDS [: =&0 FACTORS&|
convert=: [ (]`(":@[) @. (=&0@#@])) getstr
