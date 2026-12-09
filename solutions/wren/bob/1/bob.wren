import "essentials" for Strings

class Bob {
  static hey(message) {
    var norm = message.trim()
    if (norm.bytes.count == 0) return "Fine. Be that way!"
    var yelling = Strings.globMatch(norm, "*[A-Z]*") && !Strings.globMatch(norm, "*[a-z]*")
    var question = norm.endsWith("?")
    if (yelling && question) return "Calm down, I know what I'm doing!"
    if (yelling) return "Whoa, chill out!"
    if (question) return "Sure."
    return "Whatever."
  }
}
