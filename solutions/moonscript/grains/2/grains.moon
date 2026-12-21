square = (n) -> 
  error! unless n >= 1 and n <= 64
  2 ^ (n - 1)

{
  :square

  total: ->
    res = 0
    for i = 1, 64 do res += square i
    res
}
