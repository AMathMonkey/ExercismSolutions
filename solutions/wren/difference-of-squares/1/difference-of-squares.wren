class Squares {
  static squareOfSum(n) { (n * (n + 1) / 2).pow(2) }
  static sumOfSquares(n) { n * (n + 1) * (2 * n + 1) / 6 }
  static differenceOfSquares(n) { squareOfSum(n) - sumOfSquares(n) }
}
