{
  is_valid: (input) ->
    even = true
    digits = 0
    sum = 0
    for i = #input, 1, -1
      c = input\sub(i, i)
      continue if c == " "
      d = math.tointeger(c)
      return false unless d
      unless even
        d *= 2
        d -= 9 if d > 9
      sum += d
      digits += 1
      even = not even
    digits > 1 and sum % 10 == 0
}
