require 'general/unittest'

UPPER =: (26{.('A'i.~])}.])a.
PLANTS =: 'clover';'grass';'radishes';'violets'
LOOKUP =: 'CGRV'

stoi =: [: ([,>:) 2 * UPPER i.{.

plants =: PLANTS {~ LOOKUP I. ,@(stoi@]{"1[)
