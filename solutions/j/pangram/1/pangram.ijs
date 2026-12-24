require 'general/unittest'

alphabet =: 26 {. (a. i. 'a') }. a.

is_pangram=: [: =&26 [: +/ [: e.&alphabet [: ~. tolower
