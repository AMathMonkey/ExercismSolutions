import "essentials" for Strings

class Anagram {
  static listEqual(list1, list2) {
    if (list1.count != list2.count) return false
    for (i in 0...list1.count) {
      if (list1[i] != list2[i]) return false
    }
    return true
  }
  
  static sort(word) { word.codePoints.toList.sort() }
  
  static find(word, list) {
    var lower = Strings.downcase(word)
    var lowerSorted = sort(lower)
    return list.reduce([]) {|acc, w|
      var wLo = Strings.downcase(w)
      return (wLo != lower && listEqual(sort(wLo), lowerSorted)) ? acc + [w] : acc
    }
  }
}