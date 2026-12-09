steps = (number) ->
  error 'Only positive integers are allowed' unless number >= 1
  res = 0
  while number > 1
    number = if number % 2 == 0 then number / 2 else number * 3 + 1
    res += 1
  res

{ :steps }
