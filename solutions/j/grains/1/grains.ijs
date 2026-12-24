require 'general/unittest'

square=: 0"_`([: 2x&^ <:) @. ((<&65)*.(>&0))"0
total =: (([: +/ [: square [: >: i.) 64)"_
