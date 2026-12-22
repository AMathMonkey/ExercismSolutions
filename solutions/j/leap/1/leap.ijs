require 'general/unittest'

leap_year=: monad define
  'a b c'=. (y|~4 100 400)=0
  a*.b=c
)
