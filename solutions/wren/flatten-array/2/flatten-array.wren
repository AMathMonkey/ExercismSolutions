class Flatten {
  static flatten(list) {
    var result = []
    for (elem in list) {
      if (elem.type == Num) {
        result.add(elem)
      } else if (elem != null) {
        result.addAll(flatten(elem))
      }
    }
    return result
  }
}