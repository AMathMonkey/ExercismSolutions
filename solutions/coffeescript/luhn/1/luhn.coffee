class Luhn
  constructor: (str) ->
    if /[^\d ]/.test(str)
      @valid_ = false
      return
    digits = str.match(/\d/g)
    unless digits.length > 1
      @valid_ = false
      return
    even = true
    sum = 0
    for d in digits.reverse()
      d = +d
      sum += d
      unless even
        sum += d
        sum -= 9 if d >= 5
      even = not even
    @valid_ = sum % 10 is 0

  valid: -> @valid_

module.exports = Luhn
