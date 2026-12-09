class Words {
  static count(sentence) {
    var word = []
    var words = []
    for (c in sentence.bytes) {
      if (c >= "A".bytes[0] && c <= "Z".bytes[0]) {
        word.add(String.fromByte(c + 32))
      } else if (c >= "a".bytes[0] && c <= "z".bytes[0] ||
                 c >= "0".bytes[0] && c <= "9".bytes[0] ||
                 c == "'".bytes[0]) {
        word.add(String.fromByte(c))
      } else {
        trimAndMaybeAdd(words, word)
        word = []
      }
    }
    trimAndMaybeAdd(words, word)
    var result = {}
    for (word in words) result[word] = (result[word] || 0) + 1
    return result
  }

  static trimAndMaybeAdd(words, word) {
    var wordStr = word.join().trim("'")
    if (!word.isEmpty) words.add(wordStr)
  }
}
