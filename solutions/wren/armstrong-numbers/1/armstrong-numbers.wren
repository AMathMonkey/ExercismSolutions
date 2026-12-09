class Number {
  static isArmstrong(n) {
    if (n == 0) return true
    var length = 0
    var nCopy = n
    while (nCopy > 0) {
      nCopy = (nCopy / 10).floor
      length = length + 1
    }
    nCopy = n
    var sum = 0
    while (nCopy > 0) {
      sum = sum + (nCopy % 10).pow(length)
      nCopy = (nCopy / 10).floor
    }
    return sum == n
  }
}