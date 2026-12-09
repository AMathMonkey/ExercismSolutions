colors = {'black', 'brown', 'red', 'orange', 'yellow', 'green', 'blue', 'violet', 'grey', 'white'}
lookup = (color) ->
  for i, c in ipairs colors
    return i - 1 if c == color

{
  value: (c1, c2) -> 10 * (lookup c1) + lookup c2
}
