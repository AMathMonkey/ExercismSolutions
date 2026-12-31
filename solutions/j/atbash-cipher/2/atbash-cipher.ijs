require 'general/unittest'

LOWER =: 26{.(i.&'a'}.])a.
DIGITS =: 10{.(i.&'0'}.])a.

flip =: [ ((LOWER {~ 25 - ])`[ @. ((#LOWER)=])) (LOWER i. ])

sigchars =: (#~((LOWER e.~ ])+.(DIGITS e.~ ])))

encode =: [: ; [: (;@[,' ',;@])/ _5 <\ [: flip [: sigchars tolower
decode=: [: flip sigchars
