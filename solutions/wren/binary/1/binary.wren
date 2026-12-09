class Binary {
  construct new(number) {
    _bits = []
    var i = number.count - 1
    while (i >= 0) {
      if (number[i] == "0") {
        _bits.add(false)
      } else if (number[i] == "1") {
        _bits.add(true)
      } else {
        _bits = null
        break
      }
      i = i - 1
    }
  }
  toDecimal {
    if (!_bits) return _bits
    var result = 0
    var place = 1
    for (bit in _bits) {
      if (bit) result = result + place
      place = place * 2
    }
    return result
  }
}
