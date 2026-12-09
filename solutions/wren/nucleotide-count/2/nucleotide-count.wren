class Nucleotide {
  static count(strand) {
    var result = {"A": 0, "C": 0, "T": 0, "G": 0}
    for (n in strand) {
      if (!result.containsKey(n)) Fiber.abort("Invalid nucleotide in strand")
      result[n] = result[n] + 1
    }
    return result
  }
}
