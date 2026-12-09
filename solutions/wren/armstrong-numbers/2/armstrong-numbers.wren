class Number {
  static length(n) {
    var length = 0
    while (n > 0) {
      n = (n / 10).floor
      length = length + 1
    }
    return length
  }
  static digits(n) {
    var digits = []
    while (n > 0) {
      digits.add(n % 10)
      n = (n / 10).floor
    }
    return digits
  }
  static isArmstrong(n) {
    var length = length(n)
    return n == digits(n).reduce(0) {|acc, d| acc + d.pow(length) }
  }
}
