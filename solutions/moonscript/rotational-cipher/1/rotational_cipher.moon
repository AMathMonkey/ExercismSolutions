rotate_char = (char, key) ->
  base = if char\find '[A-Z]' 
    'A'\byte!
  else if char\find '[a-z]'
    'a'\byte!
  return char unless base
  utf8.char ((char\byte! - base + key) % 26 + base) 

rotate: (text, shift_key) ->
  table.concat [rotate_char (text\sub i, i), shift_key for i = 1, #text]
