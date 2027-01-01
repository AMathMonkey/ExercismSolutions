require 'general/unittest'

ORDER =: <;._1 ' black brown red orange yellow green blue violet grey white'

PREFIXES =: <;._1 ' giga mega kilo'
SIZES =: 1e9 1e6 1e3

label =: monad define
  n =. ( [: ([: +/ 10 1*}:*10^{:) ORDER i.]) 3$y
  i =. {.!.a: I. n -.@< SIZES
  ('prefix';'newN') =. (('';n)"_`(;@(PREFIXES {~ ]) ; (n % SIZES {~ ])) @. (a:~:])) i
  newN;(prefix,'ohm', ('s'$~1~:newN))
)
