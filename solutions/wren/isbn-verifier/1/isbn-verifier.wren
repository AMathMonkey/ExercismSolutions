class ISBN {
  construct new(s) {
    _digits = List.new()
    for (c in s) {
      if (c == "X") {
        _digits.add(10)
      } else {
        var d = Num.fromString(c)
        if (c != " " && d) {
          _digits.add(d)
        } else if (c != "-") {
          _digits = null
          break
        }
      }
    }
  }
  isValid {
    if (_digits && _digits.count == 10) {
      var sum = 0
      var mult = 10
      for (d in _digits) {
        if (mult <= 0 || d == 10 && mult != 1) return false
        sum = sum + d * mult        
        mult = mult - 1
      }
      return sum % 11 == 0
    }
    return false
  }
}
