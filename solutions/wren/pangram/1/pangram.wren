class Pangram {
  static isPangram(sentence) {
    var counts = {}
    for (b in sentence.bytes) {
      var upper = b >= 65 && b <= 90
      var lower = !upper && b >= 97 && b <= 122
      if (upper || lower) counts[lower ? b - 32 : b] = true
    }
    return counts.count == 26
  }
}
