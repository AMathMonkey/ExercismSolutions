var MAPPINGS = {}
for (c in "AEIOULNRST") MAPPINGS[c] = 1
for (c in "DG") MAPPINGS[c] = 2
for (c in "BCMP") MAPPINGS[c] = 3
for (c in "FHVWY") MAPPINGS[c] = 4
MAPPINGS["K"] = 5
for (c in "JX") MAPPINGS[c] = 8
for (c in "QZ") MAPPINGS[c] = 10

class Scrabble {
  static score(word) {
    return word.bytes.reduce(0) {|acc, b| acc + MAPPINGS[String.fromByte(b > 90 ? b - 32 : b)] }
  }
}
