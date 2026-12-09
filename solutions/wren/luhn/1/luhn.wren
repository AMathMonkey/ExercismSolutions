class Luhn {
  static valid(number) {
    var sum = 0
    var digits = 0
    var i = number.count - 1
    var even = false
    while (i >= 0) {
      var d = number[i].bytes[0] - "0".bytes[0]
      if (d >= 0 && d <= 9) {
        digits = digits + 1
        if (even) {
          d = d * 2
          if (d > 9) d = d - 9
        }
        sum = sum + d
        even = !even
      } else if (number[i] != " ") return false
      i = i - 1
    }
    return digits > 1 && sum % 10 == 0
  }
}