class Luhn
  constructor: (str) ->
    sum = 0
    digits = 0
    odd = false
    for i in [str.length - 1 .. 0]
      d = str[i]
      if '0' <= d <= '9'
        digits += 1
        d = +d
        sum += d
        if odd
          sum += d
          sum -= 9 if d >= 5
        odd = not odd
      else unless d is ' '
        @valid_ = false
        return
    @valid_ = digits > 1 and sum % 10 is 0

  valid: -> @valid_

module.exports = Luhn
