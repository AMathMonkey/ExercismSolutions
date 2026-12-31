require 'general/unittest'

LOWER =: 26{.(i.&'a'}.])a.
DIGITS =: 10{.(i.&'0'}.])a.

flip =: (monad define)"0
  i =. LOWER i. y
  if. i = #LOWER do. y return. end.
  LOWER {~ 25 - i
)

sigchars =: (#~((LOWER e.~ ])+.(DIGITS e.~ ])))

encode =: [: ; [: (;@[,' ',;@])/ _5 <\ [: flip [: sigchars tolower
decode=: [: flip sigchars
