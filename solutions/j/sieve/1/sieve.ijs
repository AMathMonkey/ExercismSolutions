require 'general/unittest'

primes =: monad define
  marks =. 0 $~ 1 + y
  for_item. 1 }. 1 + i. y do.
    if. -. item { marks do.
      try. 
        multiples =. [ F: (item+][_2&Z:@(y<])) item 
        marks =. marks +. y((1+[) $!.0 I.inv@])multiples
      catch. end.
    end.
  end.
  2 }. I. -. marks
)
