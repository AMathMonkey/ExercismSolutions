class Isogram {
  static isIsogram(string) {
    var set = {}
    for (c in normalize(string)) {
      if (set.containsKey(c)) return false
      set[c] = null
    }
    return true
  }

  static normalize(string) {
    var result = []
    for (c in string.bytes) {
      if (c >= "A".bytes[0] && c <= "Z".bytes[0]) {
        result.add(String.fromByte(c + 32))
      } else if (c >= "a".bytes[0] && c <= "z".bytes[0]) {
        result.add(String.fromByte(c))
      }
    }
    return result.join()
  }
}
