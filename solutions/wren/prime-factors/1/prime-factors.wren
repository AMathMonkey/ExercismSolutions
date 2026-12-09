class PrimeFactors {
  static factors(value) {
    var result = []
    while (value > 1) {
      for (i in 2..value) {
        if (value % i == 0) {
          value = value / i
          result.add(i)
          break
        }
      }
    }
    return result
  }
}
