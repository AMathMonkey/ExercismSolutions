require 'general/unittest'

valid=: monad define
  ascii =. (a. i. y) - (a. i. '0')
  invalidi =. (<&0+.>&9)ascii
  if. +/ _16 ~: invalidi#ascii do. 0 else.
    digits =. |. (-.invalidi) # ascii
    if. (#digits) < 2 do. 0 else.
      doublei =. I. (#digits)$0 1
      doubler =. ((-&9)@(*&2) ` (*&2)) @. (<&5)
      0 = 10 | +/(doubler(doublei { digits)) doublei} digits
    end.
  end.
)
