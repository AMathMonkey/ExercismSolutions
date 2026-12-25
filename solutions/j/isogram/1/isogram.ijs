require 'general/unittest'

lower =: 26 {. (a. i. 'a') }. a.

is_isogram=: [: (-:~.) [: (e.&lower#]) tolower
