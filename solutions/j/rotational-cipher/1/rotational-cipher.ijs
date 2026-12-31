require 'general/unittest'

UPPER =: (26{.i.&'A'}.])a.
LOWER =: (26{.i.&'a'}.])a.

rotate =: (dyad define)"0
  ui =. UPPER i. y
  li =. LOWER i. y
  if. (ui = #UPPER)*.(li = #LOWER) do. y return. end.
  if. ui = #UPPER do. 
   li { x |. LOWER 
  else. 
   ui { x |. UPPER
  end.
)
