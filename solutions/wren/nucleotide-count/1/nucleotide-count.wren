var VALID_NUCLEOTIDES = "ACTG"

class Nucleotide {
  static count(strand) {
    var result = {}
    for (n in VALID_NUCLEOTIDES) result[n] = 0
    for (n in strand) {
      if (!result.containsKey(n)) Fiber.abort("Invalid nucleotide in strand")
      result[n] = result[n] + 1
    }
    return result
  }
}
