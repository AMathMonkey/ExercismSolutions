class Binary
  constructor: (binStr) -> @bin = Array.from(binStr)

  toDecimal: ->
    @bin.reduce(
      (acc, c) -> acc * 2 + (c is '1')
      0
    )

module.exports = Binary
