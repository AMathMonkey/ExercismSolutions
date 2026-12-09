class Flatten {
  static flatten(list) {
    var result = []
    for (elem in list) {
      if (elem.type == Num) {
        result.add(elem)
      } else if (elem != null) {
        for (elem1 in flatten(elem)) result.add(elem1)
      }
    }
    return result
  }
}