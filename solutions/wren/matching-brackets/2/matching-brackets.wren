var MAPPINGS = {"[": "]", "(": ")", "{": "}"}

class Brackets {
  static isPaired(s) {
    var stack = []
    for (c in s) {
      if (MAPPINGS[c] != null) { 
        stack.add(c)
      } else if (MAPPINGS.values.contains(c)) {
        if (stack.isEmpty || c != MAPPINGS[stack.removeAt(-1)]) return false
      }
    }
    return stack.isEmpty
  }
}