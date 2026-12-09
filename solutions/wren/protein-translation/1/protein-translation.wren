var MAPPING = {
  "AUG": "Methionine",
  "UUU": "Phenylalanine",
  "UUC": "Phenylalanine",
  "UUA": "Leucine",
  "UUG": "Leucine",
  "UCU": "Serine",
  "UCC": "Serine",
  "UCA": "Serine",
  "UCG": "Serine",
  "UAU": "Tyrosine",
  "UAC": "Tyrosine",
  "UGU": "Cysteine",
  "UGC": "Cysteine",
  "UGG": "Tryptophan",
  "UAA": "STOP",
  "UAG": "STOP",
  "UGA": "STOP",
}

class Tools {
  static translate() { translate("") }
  static translate(strand) {
    var len = strand.count
    var result = []
    var i = 0
    while (i < len) {
      if (i + 2 >= len) Fiber.abort("Invalid codon")
      var codon = MAPPING[strand[i..i+2]]
      if (codon == "STOP") return result
      if (codon == null) Fiber.abort("Invalid codon")
      result.add(codon)
      i = i + 3
    }
    return result
  }
}
