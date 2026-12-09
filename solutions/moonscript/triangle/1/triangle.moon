is_valid = (a, b, c) ->
  a > 0 and b > 0 and c > 0 and a + b >= c and a + c >= b and b + c >= a

is_equilateral = (a, b, c) ->
  (is_valid a, b, c) and a == b and b == c

is_isosceles = (a, b, c) ->
  (is_valid a, b, c) and (a == b or a == c or b == c)

is_scalene = (a, b, c) ->
  (is_valid a, b, c) and a != b and b != c and a != c

{ :is_equilateral, :is_isosceles, :is_scalene }
