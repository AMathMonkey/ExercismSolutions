require 'general/unittest'

toBase10 =: dyad define
  if. +/ (y<0)+.(-. y<x) do. throw. end.
  +/ y*(x^|.i.#y)
)
toBaseN =: dyad define
  step  =. <.@(%&x)@>@{. ; (x&|)@>@{.
  stop =. _2&Z:@1:
  try.
    |. (>@{:) F: ((stop`step) @. (0 < >@{.)) (y ; 0)
  catch. ,:0 end.
)

rebase =: monad define
  ('in';'digits';'out') =. y
  if. (in < 2)+.(out < 2) do. '' return. end.
  try.
    out toBaseN (in toBase10 digits)
  catcht.
    ''
  end.
)
