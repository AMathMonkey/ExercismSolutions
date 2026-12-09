(str) ->
  chars = [utf8.char(code) for _, code in utf8.codes(str)]
  table.concat [chars[i] for i = #chars, 1, -1]
