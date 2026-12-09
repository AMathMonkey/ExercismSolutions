class Hamming {
  static compute(first, second) {
    var len = first.count
    if (len != second.count) Fiber.abort("strands must be of equal length")
    var result = 0
    for (i in 0...len) if (first[i] != second[i]) result = result + 1
    return result
  }
}
