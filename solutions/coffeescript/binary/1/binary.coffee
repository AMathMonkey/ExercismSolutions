# This is a stub file for the CoffeeScript track

class Binary
  constructor: (@bin) ->

  toDecimal: ->
    acc = 0
    for c from @bin
      acc *= 2
      acc += 1 if c is '1'
    acc

module.exports = Binary
