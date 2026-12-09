class Strain {
  static keep(list, predicate) {
    var result = []
    for (e in list) {
      if (predicate.call(e)) result.add(e)
    }
    return result
  }

  static discard(list, predicate) {
    return keep(list) {|e| !predicate.call(e)}
  }
}
