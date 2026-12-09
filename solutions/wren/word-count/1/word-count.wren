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
    for (word in words.map { |x| x.join() }) result[word] = (result[word] || 0) + 1
    return result
  }

  static trimAndMaybeAdd(words, word) {
    while (true) {
      if (word.isEmpty) return
      if (word[0] == "'") {
        word.removeAt(0)
        continue
      }
      if (word[-1] == "'") {
        word.removeAt(-1)
        continue
      }
      break
    }
    words.add(word)
  }
}
