class Luhn {
  static valid(number) {
    var sum = 0
    var digits = 0
    var i = number.count - 1
    var even = false
    while (i >= 0) {
      // Num.fromString(" ") returns 0 instead of null
      // so it can't be used to identify digit chars unless you rule out spaces beforehand
      if (number[i] != " ") {
        var d = Num.fromString(number[i])
        if (!d) return false
        digits = digits + 1
        if (even) {
          d = d * 2
          if (d > 9) d = d - 9
        }
        sum = sum + d
        even = !even
      }
      i = i - 1
    }
    return digits > 1 && sum % 10 == 0
  }
}
