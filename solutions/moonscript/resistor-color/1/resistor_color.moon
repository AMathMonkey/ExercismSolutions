colors = ->
  {'black', 'brown', 'red', 'orange', 'yellow', 'green', 'blue', 'violet', 'grey', 'white'}

color_code = (color) ->
  for i, c in ipairs(colors!)
    return i - 1 if c == color

{ :colors, :color_code }
