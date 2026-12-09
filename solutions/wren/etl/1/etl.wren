class Etl {
  static toLower(letter) {
    return String.fromByte("a".bytes[0] + letter.bytes[0] - "A".bytes[0])
  }
  
  static transform(legacy) {
    var new = Map.new()
    for (mapping in legacy) {
      for (letter in mapping.value) new[toLower(letter)] = mapping.key
    }
    return new
  }
}
