require 'general/unittest'

valid=: monad define
  lookup =. '0123456789 '
  digits =. lookup i. y
  if. (#lookup) e. digits do. 0 return. end.
  digits =. |. digits -. (#lookup) - 1
  if. 2 > #digits do. 0 return. end.
  doubled =. digits * (#digits) $ 1 2
  0 = 10 | +/ doubled - 9 * doubled > 9
)
