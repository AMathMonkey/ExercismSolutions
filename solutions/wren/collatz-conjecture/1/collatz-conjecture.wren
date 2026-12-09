class Collatz {
  static steps(n) {
    if (n <= 0 || !n.isInteger) Fiber.abort("Only positive integers are allowed")
    var steps = 0
    while (n != 1) {
      steps = steps + 1
      n = (n % 2 == 0) ? n / 2 : 3 * n + 1
    }
    return steps
  }
}
