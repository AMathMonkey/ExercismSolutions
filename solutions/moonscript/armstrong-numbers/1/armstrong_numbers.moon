is_armstrong = (num) ->
  n1 = num
  digits = while n1 > 0
    temp = n1 % 10
    n1 = math.floor(n1 / 10)
    temp
  sum = 0
  for d in *digits do sum += d ^ #digits
  sum == num

{ :is_armstrong }
