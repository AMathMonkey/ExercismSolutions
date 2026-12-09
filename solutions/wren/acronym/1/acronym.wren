class Acronym {
  static getFirstLetter(word) {
    for (b in word.bytes) {
      if (b >= 65 && b <= 90) return String.fromByte(b)
      if (b >= 97 && b <= 122) return String.fromByte(b - 32)
    }
  }
  
  static parse(phrase) {
    var words = phrase.replace("-", " ").split(" ")
    var result = []
    for (word in words) {
      var letter = getFirstLetter(word)
      if (letter) result.add(letter)
    }
    return result.join()
  }
}