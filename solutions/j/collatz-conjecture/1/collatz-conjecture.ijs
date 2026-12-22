require 'general/unittest'

steps=: monad define
  if. y < 1 do. _1 return. end.
  if. y = 1 do. 0 return. end.
  1 + steps (((+&1)@(*&3)) ` (%&2) @. ((=&0)@(|~&2)))y
)
